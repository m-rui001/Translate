// 图 20.4 —— 直觉物理与直觉心理的核心原则（原图 1040×360）
#import "_kit.typ": *
#let W = 1040
#let H = 360
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, ellipse) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let blue = rgb("#a8c8e8"); let red = rgb("#e05050"); let yellow = rgb("#f0c020"); let table = rgb("#555555")
    // 左：直觉物理
    txt(24, 48, [(Intuitive 物理学)], size: 12pt, weight: "bold")
    txt(24, 72, [示例核心原则:], size: 9pt, weight: "bold")
    txt(24, 94, [“物体 don't wink 在外的 existence”], size: 9pt, style: "italic")
    txt(24, 118, [实验集合-上:], size: 9pt, weight: "bold")
    txt(24, 146, [物体移动后方], size: 8.5pt); txt(24, 162, [occluder], size: 8.5pt)
    // 桌子与蓝球
    rect(48, 220, 156, 228, fill: table); rect(60, 228, 68, 296, fill: table); rect(138, 228, 146, 296, fill: table)
    circle(64, 208, 12, fill: blue, stroke: st(rgb("#3a6a9a"), 0.8pt))
    rect(108, 178, 168, 220, fill: rgb("#c0c0c0"), stroke: st(ink, 0.8pt))
    arr((86, 202), (108, 210), col: ink, t: 0.9pt, scale: 0.4)
    // 虚线箭头与结果
    draw.line((K.P)(180, 206), (K.P)(300, 206), stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 3pt)))
    txt(230, 184, [occluder], size: 7.5pt); txt(230, 198, [移除], size: 7.5pt)
    txt(276, 156, [期望], size: 8.5pt); txt(276, 286, [意外], size: 8.5pt)
    // 两条分支
    rect(340, 174, 448, 182, fill: table); rect(350, 182, 358, 250, fill: table); rect(430, 182, 438, 250, fill: table)
    circle(394, 160, 12, fill: blue, stroke: st(rgb("#3a6a9a"), 0.8pt))
    rect(340, 292, 448, 300, fill: table); rect(350, 300, 358, 360, fill: table); rect(430, 300, 438, 360, fill: table)
    draw.line((K.P)(268, 206), (K.P)(300, 206), (K.P)(300, 166), (K.P)(336, 166), stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 3pt)), mark: (end: "stealth", scale: 0.35))
    draw.line((K.P)(300, 206), (K.P)(300, 286), (K.P)(336, 286), stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 3pt)), mark: (end: "stealth", scale: 0.35))
    // 右：直觉心理
    txt(520, 48, [(Intuitive psychology)], size: 12pt, weight: "bold")
    txt(520, 72, [示例核心原则:], size: 9pt, weight: "bold")
    txt(520, 94, [“智能体 pursue 目标在 efficient manner”], size: 9pt, style: "italic")
    txt(520, 118, [实验集合-上:], size: 9pt, weight: "bold")
    txt(520, 146, [智能体移动至目标], size: 8.5pt)
    // 智能体与障碍
    rect(552, 220, 660, 228, fill: table); rect(564, 228, 572, 296, fill: table); rect(642, 228, 650, 296, fill: table)
    circle(568, 208, 12, fill: red, stroke: st(rgb("#8a2a2a"), 0.8pt))
    // 笑脸
    circle(563, 205, 1.5, fill: ink); circle(572, 205, 1.5, fill: ink); (K.curve)(((560, 212), (568, 216), (575, 212)), stroke: st(ink, 0.8pt))
    rect(606, 180, 636, 220, fill: rgb("#b06030"), stroke: st(ink, 0.8pt))
    // 黄色目标三角
    (K.polygon)(((674, 220), (688, 194), (702, 220)), fill: yellow, stroke: st(ink, 0.8pt))
    // 路径弧线
    (K.curve)(((580, 196), (596, 164), (622, 154), (638, 166), (654, 196)), stroke: st(ink, 1.2pt))
    arr((658, 202), (676, 200), col: ink, t: 0.9pt, scale: 0.35)
    // 分支
    draw.line((K.P)(704, 204), (K.P)(824, 204), stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 3pt)))
    txt(756, 182, [Barrier], size: 7.5pt); txt(756, 196, [移除], size: 7.5pt)
    txt(800, 156, [期望], size: 8.5pt); txt(800, 286, [意外], size: 8.5pt)
    circle(858, 160, 12, fill: red); circle(853, 157, 1.5, fill: ink); circle(862, 157, 1.5, fill: ink)
    (K.polygon)(((948, 170), (962, 144), (976, 170)), fill: yellow, stroke: st(ink, 0.8pt))
    arr((874, 160), (944, 158), col: ink, t: 0.9pt, scale: 0.35)
    circle(858, 298, 12, fill: red); circle(853, 295, 1.5, fill: ink); circle(862, 295, 1.5, fill: ink)
    (K.polygon)(((948, 300), (962, 274), (976, 300)), fill: yellow, stroke: st(ink, 0.8pt))
    (K.curve)(((872, 294), (884, 262), (902, 280), (916, 292)), stroke: st(ink, 1.1pt))
    arr((920, 296), (944, 296), col: ink, t: 0.9pt, scale: 0.35)
  })
}
