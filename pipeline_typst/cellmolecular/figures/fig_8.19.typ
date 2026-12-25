// =====================================================================
// 图 8.19 —— 大肠杆菌接合（E. coli conjugation）：F+ 与 F- 单链转移
// 原图：figures/fig_8.19.png（1160×491）
// 六个黄色菌体：F+ 供体、F+ 受体；接合管；F 质粒单链线性化并按 5'→3'
// 转移到受体，另一条链留在供体中作为复制模板。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1160
#let H = 491
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.91pt, lang: "zh", region: "cn")

#let yellow = rgb("#f7ec5a")
#let redc = rgb("#e02020")

#let cell(x0, y0, w, h, cx, cy) = {
  rect(x0, y0, x0 + w, y0 + h, fill: yellow, stroke: st(ink, 1.6pt), radius: 18pt)
  rect(x0 + 6, y0 + 6, x0 + w - 6, y0 + h - 6, fill: none, stroke: st(ink, 0.9pt), radius: 14pt)
  // 染色体（双圈）
  circle(cx, cy, 48, fill: none, stroke: st(ink, 1.8pt))
  circle(cx, cy, 36, fill: none, stroke: st(ink, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 菌体 ----------------
  cell(10, 115, 155, 285, 88, 200)
  cell(172, 115, 148, 285, 246, 200)
  cell(400, 115, 148, 285, 474, 200)
  cell(562, 115, 148, 285, 636, 200)
  cell(820, 115, 145, 285, 892, 200)
  cell(985, 115, 145, 285, 1058, 200)

  // ---------------- 质粒 ----------------
  // cell1: 两个质粒
  circle(88, 288, 18, fill: none, stroke: st(ink, 1.8pt))
  circle(88, 288, 11, fill: none, stroke: st(redc, 1.6pt))
  // cell2: 受体无质粒
  // cell3: 供体含质粒
  circle(474, 288, 18, fill: none, stroke: st(ink, 1.8pt))
  circle(474, 288, 11, fill: none, stroke: st(redc, 1.6pt))
  // 接合管中转移的线性单链
  ln((505, 282), (640, 282), stroke: st(redc, 2.6pt))
  txt(560, 262, [5′], size: 7.81pt, weight: "bold")
  txt(628, 295, [3′], size: 7.81pt, weight: "bold")
  // cell5: 一个环状 + 一条单链正在复制
  circle(892, 288, 18, fill: none, stroke: st(ink, 1.8pt))
  circle(892, 288, 11, fill: none, stroke: st(redc, 1.6pt))
  ln((910, 282), (915, 282), stroke: st(redc, 2.6pt))
  circle(930, 288, 11, fill: none, stroke: st(redc, 1.6pt))
  // cell6: 新质粒
  circle(1058, 288, 18, fill: none, stroke: st(ink, 1.8pt))
  circle(1058, 288, 11, fill: none, stroke: st(redc, 1.6pt))

  // ---------------- 标签 ----------------
  txt(155, 88, [F+和F−交配菌株相遇], size: 8.3pt, weight: "bold", style: "italic")
  draw.content(P(560, 72), anchor: "center", text(size: 8.3pt, weight: "bold", style: "italic")[
    conjugation tube (mating bridge) \ forms
  ])
  arr((560, 122), (560, 165), t: 2.4pt, scale: 0.55)
  draw.content(P(960, 40), anchor: "center", text(size: 8.3pt, weight: "bold", style: "italic")[
    One F plasmid strand linearizes, \ begins transfer through tube...
  ])

  txt(70, 176, [染色体], size: 7.33pt, weight: "bold")
  ln((112, 185), (125, 190), stroke: st(ink, 1.2pt))
  txt(68, 318, [F质粒], size: 7.33pt, weight: "bold", fill: redc)
  txt(85, 385, [F+供体细胞], size: 7.33pt, weight: "bold", style: "italic")
  txt(250, 376, [F+受体\细胞], size: 7.33pt, weight: "bold", style: "italic")

  // 接合箭头
  ln((335, 262), (390, 262), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  ln((728, 262), (808, 262), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 0.7, fill: ink))

  // 底部文字
  txt(560, 428, [接合], size: 14.65pt, weight: "bold")
  draw.content(P(135, 425), anchor: "north", text(size: 7.33pt, weight: "bold", style: "italic")[
    Sex pili bind F+ to F− \ (mating strains)
  ])
  draw.content(P(960, 432), anchor: "north", text(size: 7.81pt, weight: "bold")[
    ... while the other strand stays in \ the F+ cell to be a template for \ replication
  ])
})
