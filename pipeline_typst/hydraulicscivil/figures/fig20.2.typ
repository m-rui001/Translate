// =====================================================================
// 图 20.2 —— 抽水蓄能/输水系统纵剖面：PS1、PS2 泵站与 junction
// 原图：figures/fig20.2.png（1155×329）
// 地形曲线自左泵站 PS1 降至谷底，再升至 PS2，经有压管道/明渠（junction）至右端尾部。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1155
#let H = 329
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, curve, u) = (k.P, k.txt, k.curve, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot = (5pt, 3pt)
// 带圈编号
#let numlab(x, y, n) = {
  draw.circle(P(x, y), radius: 18 * u, stroke: st(ink, 1.3pt))
  txt(x, y, n, size: 13pt)
}

// 地形曲线（自 PS1 底部经谷底、PS2 升至顶端）
#let ground = ((61, 258), (72, 276), (88, 292), (108, 300), (130, 301),
  (155, 292), (180, 278), (205, 262), (225, 240), (235, 213), (248, 196),
  (275, 180), (305, 166), (340, 155), (360, 165), (378, 180), (405, 176),
  (440, 152), (480, 128), (520, 106), (548, 96), (565, 94), (585, 104),
  (620, 128), (660, 155), (700, 184), (740, 190), (780, 178), (815, 152),
  (845, 115), (868, 80), (886, 52), (895, 45))

// 右侧 penstock 双线（含中点虚线）与尾部曲线
#let pen-top = ((892, 43), (1000, 77), (1128, 131))
#let pen-bot = ((902, 57), (1010, 92), (1128, 131))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 地形
  curve(ground, stroke: st(ink, 1.7pt))

  // PS1 泵站圆
  draw.circle(P(64, 221), radius: 38 * u, stroke: st(ink, 1.7pt))
  txt(64, 221, [PS1], size: 13pt)
  // PS2 泵站圆
  draw.circle(P(902, 104), radius: 33 * u, stroke: st(ink, 1.7pt))
  txt(902, 104, [PS2], size: 13pt)

  // 有压管道（双线 + 中线虚线）
  draw.line(P(892, 43), P(1128, 131), stroke: st(ink, 1.5pt))
  draw.line(P(902, 57), P(1128, 131), stroke: st(ink, 1.5pt))
  draw.line(P(897, 50), P(1124, 129), stroke: st(ink, 1.2pt, dash: dot))

  // junction 标注与箭头
  txt(990, 42, [交汇点], size: 14pt)
  draw.line(P(1015, 62), P(1100, 113), stroke: st(ink, 1.3pt),
    mark: (end: "stealth", scale: 0.8, fill: ink))

  // 右端尾部曲线与小弯折
  curve(((1128, 131), (1120, 145), (1106, 170), (1096, 192), (1090, 212),
    (1087, 235), (1085, 262)), stroke: st(ink, 1.5pt))
  curve(((1106, 165), (1116, 172), (1112, 184), (1100, 192)),
    stroke: st(ink, 1.5pt))

  // 带圈编号
  numlab(557, 87, [1])
  numlab(999, 120, [2])
  numlab(1118, 228, [3])
})
