#!/usr/bin/env python3
"""Draw the hardware charts in docs/05-hardware*.md (one SVG per chart and language).

Run from this folder: python3 make_charts.py. Every number comes from the docs it cites;
change the data here and in the docs together.
"""
from xml.sax.saxutils import escape

COLORS = {"repo": "#2563eb", "official": "#16a34a", "video": "#9333ea", "community": "#ea580c", "spec": "#64748b", "unsloth": "#0d9488"}
LEGEND = {
    "en": {"repo": "This repo", "official": "Official (vendor)", "unsloth": "Official (Unsloth)", "video": "Community (source video)", "community": "Community", "spec": "Official (spec sheet)"},
    "ko": {"repo": "이 저장소", "official": "공식 (제조사)", "unsloth": "공식 (Unsloth)", "video": "커뮤니티 (출처 영상)", "community": "커뮤니티", "spec": "공식 (사양표)"},
    "zh": {"repo": "本仓库", "official": "官方（厂商）", "unsloth": "官方（Unsloth）", "video": "社区（来源视频）", "community": "社区", "spec": "官方（规格表）"},
}
FONT = "-apple-system, 'Segoe UI', 'Helvetica Neue', 'Apple SD Gothic Neo', 'PingFang SC', 'Noto Sans CJK KR', 'Noto Sans CJK SC', sans-serif"

# (labels by language, low, high, source kind[, value text when trailing zeros matter])
DECODE = [
    ({"en": "Mac Studio M5 Ultra 96GB · Splash 1.8.1 · short prompt", "ko": "Mac Studio M5 Ultra 96GB · Splash 1.8.1 · 짧은 프롬프트", "zh": "Mac Studio M5 Ultra 96GB · Splash 1.8.1 · 短提示词"}, 378, 378, "community"),
    ({"en": "Mac M5 Max 64GB · Splash 1.7.7 · short code task", "ko": "Mac M5 Max 64GB · Splash 1.7.7 · 짧은 코드 작업", "zh": "Mac M5 Max 64GB · Splash 1.7.7 · 短代码任务"}, 270, 278, "video"),
    ({"en": "Mac M5 Pro 64GB · Splash 1.8.2 · coding prompts", "ko": "Mac M5 Pro 64GB · Splash 1.8.2 · 코딩 프롬프트", "zh": "Mac M5 Pro 64GB · Splash 1.8.2 · 编程提示词"}, 201.1, 218.1, "repo"),
    ({"en": "Mac M5 Max 64GB · Splash · 33K context", "ko": "Mac M5 Max 64GB · Splash · 33K 컨텍스트", "zh": "Mac M5 Max 64GB · Splash · 33K 上下文"}, 176, 207, "video"),
    ({"en": "Mac Studio M5 Ultra 96GB · llama.cpp b13044 + MTP", "ko": "Mac Studio M5 Ultra 96GB · llama.cpp b13044 + MTP", "zh": "Mac Studio M5 Ultra 96GB · llama.cpp b13044 + MTP"}, 162, 162, "community"),
    ({"en": "Mac M5 Pro 48GB · Splash 1.8.0 · one coding answer", "ko": "Mac M5 Pro 48GB · Splash 1.8.0 · 코딩 답변 1개", "zh": "Mac M5 Pro 48GB · Splash 1.8.0 · 单个编程回答"}, 150.6, 150.6, "community"),
    ({"en": "Mac M5 Max 128GB · llama.cpp + MTP", "ko": "Mac M5 Max 128GB · llama.cpp + MTP", "zh": "Mac M5 Max 128GB · llama.cpp + MTP"}, 118.5, 118.5, "unsloth"),
    ({"en": "Mac mini M5 Pro 24GB · llama.cpp", "ko": "Mac mini M5 Pro 24GB · llama.cpp", "zh": "Mac mini M5 Pro 24GB · llama.cpp"}, 42, 51, "community"),
    ({"en": "Mac M5 24GB · UD-IQ2_M + MTP", "ko": "Mac M5 24GB · UD-IQ2_M + MTP", "zh": "Mac M5 24GB · UD-IQ2_M + MTP"}, 40, 40, "community"),
]
BANDWIDTH = [
    ({"en": "Mac M4/M5 Max", "ko": "Mac M4/M5 Max", "zh": "Mac M4/M5 Max"}, 410, 610, "spec"),
    ({"en": "Mac M5 Pro", "ko": "Mac M5 Pro", "zh": "Mac M5 Pro"}, 307, 307, "spec"),
    ({"en": "Mac M4 Pro", "ko": "Mac M4 Pro", "zh": "Mac M4 Pro"}, 273, 273, "spec"),
]
CONTEXT = [
    ({"en": "24GB · --max-memory 16G", "ko": "24GB · --max-memory 16G", "zh": "24GB · --max-memory 16G"}, 128, 128, "repo"),
    ({"en": "32GB · --max-memory 24G", "ko": "32GB · --max-memory 24G", "zh": "32GB · --max-memory 24G"}, 200, 200, "repo"),
    ({"en": "48GB · --max-memory 34G", "ko": "48GB · --max-memory 34G", "zh": "48GB · --max-memory 34G"}, 512, 512, "repo"),
    ({"en": "64GB · --max-memory 34G", "ko": "64GB · --max-memory 34G", "zh": "64GB · --max-memory 34G"}, 976.6, 976.6, "repo", "1M"),
    ({"en": "128GB · --max-memory 64G", "ko": "128GB · --max-memory 64G", "zh": "128GB · --max-memory 64G"}, 976.6, 976.6, "repo", "1M"),
]
TITLES = {
    "decode": {"en": "Qwen4-35B-A3B decode speed, one request (tok/s)", "ko": "Qwen4-35B-A3B 디코드 속도, 요청 1개 (tok/s)", "zh": "Qwen4-35B-A3B 解码速度，单个请求（tok/s）"},
    "bandwidth": {"en": "Memory bandwidth (GB/s)", "ko": "메모리 대역폭 (GB/s)", "zh": "内存带宽（GB/s）"},
    "context": {"en": "Mac tiers: this guide's max context (K tokens)", "ko": "Mac 티어: 이 가이드의 최대 컨텍스트 (K 토큰)", "zh": "Mac 档位：本指南的最大上下文（K token）"},
}
NOTE = {
    "decode": {"en": "Different engines, quants, drafts and prompts: compare roughly. Sources: docs/05.", "ko": "엔진, 양자화, 드래프트, 프롬프트가 서로 다르므로 대략적으로만 비교하세요. 출처: docs/05.", "zh": "引擎、量化、草稿模型和提示词各不相同，只能粗略比较。来源：docs/05。"},
    "bandwidth": {"en": "Decode speed rises roughly with memory bandwidth.", "ko": "디코드 속도는 대체로 메모리 대역폭에 비례합니다.", "zh": "解码速度大致随内存带宽提高。"},
    "context": {"en": "Splash K = 1,024 tokens, 1M = 1,000,000. Settings from scripts/preflight.sh.", "ko": "Splash K = 1,024 토큰, 1M = 1,000,000. 설정은 scripts/preflight.sh 기준.", "zh": "Splash K = 1,024 token，1M = 1,000,000。设置来自 scripts/preflight.sh。"},
}

def fmt(v):
    return f"{v:,.1f}".rstrip("0").rstrip(".") if v % 1 else f"{int(v):,}"

def chart(rows, lang, key, vmax, unit_label=lambda lo, hi: fmt(lo) if lo == hi else f"{fmt(lo)} to {fmt(hi)}"):
    W, left, right, top, rowh = 1060, 500, 90, 78, 34
    kinds = []
    for r in rows:
        if r[3] not in kinds:
            kinds.append(r[3])
    H = top + rowh * len(rows) + 64
    plot = W - left - right
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" font-family="{escape(FONT)}">',
         f'<rect width="{W}" height="{H}" fill="#ffffff"/>',
         f'<text x="20" y="32" font-size="20" font-weight="600" fill="#111827">{escape(TITLES[key][lang])}</text>']
    x = 20
    for k in kinds:
        o.append(f'<rect x="{x}" y="46" width="14" height="14" rx="3" fill="{COLORS[k]}"/>')
        label = LEGEND[lang][k]
        o.append(f'<text x="{x + 20}" y="58" font-size="13" fill="#374151">{escape(label)}</text>')
        x += 40 + sum(13 if ord(c) > 0x2E80 else 7.5 for c in label)
    for i in range(0, 6):
        gx = left + plot * i / 5
        o.append(f'<line x1="{gx:.1f}" y1="{top - 6}" x2="{gx:.1f}" y2="{top + rowh * len(rows)}" stroke="#e5e7eb"/>')
        o.append(f'<text x="{gx:.1f}" y="{top + rowh * len(rows) + 18}" font-size="12" fill="#6b7280" text-anchor="middle">{fmt(vmax * i / 5)}</text>')
    for n, row in enumerate(rows):
        labels, lo, hi, kind = row[:4]
        y = top + n * rowh
        o.append(f'<text x="{left - 10}" y="{y + 21}" font-size="14" fill="#111827" text-anchor="end">{escape(labels[lang])}</text>')
        wlo, whi = plot * lo / vmax, plot * hi / vmax
        o.append(f'<rect x="{left}" y="{y + 7}" width="{whi:.1f}" height="20" rx="3" fill="{COLORS[kind]}" fill-opacity="0.35"/>')
        o.append(f'<rect x="{left}" y="{y + 7}" width="{wlo:.1f}" height="20" rx="3" fill="{COLORS[kind]}"/>')
        txt = unit_label(lo, hi)
        if lang == "ko" and lo != hi:
            txt = f"{fmt(lo)}~{fmt(hi)}"
        if lang == "zh" and lo != hi:
            txt = f"{fmt(lo)} 到 {fmt(hi)}"
        if len(row) > 4:
            txt = row[4]
        o.append(f'<text x="{left + whi + 8:.1f}" y="{y + 22}" font-size="13" fill="#111827">{escape(txt)}</text>')
    o.append(f'<text x="20" y="{H - 14}" font-size="12" fill="#6b7280">{escape(NOTE[key][lang])}</text>')
    o.append("</svg>")
    return "\n".join(o) + "\n"

for lang in ("en", "ko", "zh"):
    suffix = "" if lang == "en" else f".{lang}"
    for key, rows, vmax in (("decode", DECODE, 400), ("bandwidth", BANDWIDTH, 650), ("context", CONTEXT, 1000)):
        with open(f"hardware-{key}{suffix}.svg", "w", encoding="utf-8") as f:
            f.write(chart(rows, lang, key, vmax))
