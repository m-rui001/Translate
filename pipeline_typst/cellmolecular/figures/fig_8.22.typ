// =====================================================================
// 图 8.22 —— E. coli 染色体上特异的 F 质粒插入位点（Hfr 菌株）
// 原图：figures/fig_8.22.jpeg（856×741）
// 双圈代表 E. coli 环状 DNA，内圈以 A–Z 标注基因；外圈四个箭头
// 标出 Hfr1–Hfr4 的 F 质粒插入位点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 856
#let H = 741
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, ln, arr, poly, txt, u) = (k.P, k.circle, k.ln, k.arr, k.poly, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.6pt, lang: "zh", region: "cn")

#let bluec = rgb("#1a3a8a")
#let redc = rgb("#b01a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  draw.content(P(428, 24), anchor: "north", text(size: 12.62pt, weight: "bold")[
    Specific F Plasmid Insertion \ Sites in #text(style: "italic")[大肠杆菌] Chromosomes
  ])

  // 双圈（环状染色体）
  circle(430, 430, 225, fill: none, stroke: st(bluec, 3pt))
  circle(430, 430, 192, fill: none, stroke: st(bluec, 2.4pt))

  // 中央文字
  draw.content(P(430, 430), anchor: "center", text(size: 12.17pt, weight: "bold", fill: redc)[
    Genes A-Z \ on #text(style: "italic")[大肠杆菌] \ DNA
  ])

  // 内圈基因字母（顺时针从顶部附近开始，原图缺 I/O）
  let letters = ("Q", "P", "N", "M", "L", "K", "J", "H", "G", "F", "E", "D",
                 "C", "B", "A", "Z", "Y", "X", "W", "V", "U", "T", "S", "R")
  let n = letters.len()
  // 从顶部略偏右（约 -82°）开始顺时针排列
  let start = -80deg
  for (i, ch) in letters.enumerate() {
    let ang = start + i * 360deg / n
    let r = 160
    let x = 430 + r * calc.cos(ang)
    let y = 430 + r * calc.sin(ang)
    // 屏幕坐标 y 向下，故用 +sin
    draw.content(P(x, y), anchor: "center", text(size: 8.11pt, weight: "bold", fill: redc, ch))
  }

  // ---------------- Hfr 位点箭头 ----------------
  // Hfr3：顶部向下
  ln((430, 150), (430, 198), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.75, fill: ink))
  txt(430, 115, [Hfr3], size: 12.17pt, weight: "bold", angle: 90deg)

  // Hfr4：左上→右下（指向约 225°位置）
  arr((190, 285), (240, 338), t: 4pt, scale: 0.85)
  txt(170, 280, [Hfr4], size: 11.72pt, weight: "bold", angle: -28deg)

  // Hfr1：左下→右上（指向约 150°位置）
  arr((145, 615), (232, 588), t: 4pt, scale: 0.85)
  txt(315, 655, [Hfr1], size: 11.72pt, weight: "bold", angle: 24deg)

  // Hfr2：右下→左上
  arr((700, 600), (650, 580), t: 4pt, scale: 0.85)
  txt(705, 640, [Hfr2], size: 11.72pt, weight: "bold", angle: 24deg)
})
