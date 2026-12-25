// =====================================================================
// 图 3.45 —— 连接蛋白与缝隙连接结构
// 连接蛋白（Connexin）→ 连接小体（Connexon，六聚体）→ 缝隙连接通道；
// 同源/异源连接小体，同型/异型通道。
// 原为 fig_3.45.png（1248×545 px），现重绘为可编辑的中文矢量图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 545 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let c-blue = rgb("#5a9ad0")
#let c-purp = rgb("#b07ac0")
#let c-edge = rgb("#2a5a7a")
#let c-head = rgb("#8fc45a")
#let c-tail = rgb("#c9d8a8")

#let capsule(x, y0, y1, col, w: 22) = {
  draw.rect(P(x - w / 2, y0), P(x + w / 2, y1), fill: col, stroke: (paint: c-edge, thickness: 1pt), radius: 8 * u)
  draw.line(P(x - w / 6, y0 + 10), P(x - w / 6, y1 - 10), stroke: (paint: rgb("#ffffff"), thickness: 2pt))
}

#let bilayer(x0, x1, yc) = {
  for i in range(int((x1 - x0) / 18)) {
    let x = x0 + i * 18
    draw.circle(P(x, yc - 11), radius: 7 * u, fill: c-head, stroke: rgb("#5a8a3a") + 0.6pt)
    draw.circle(P(x, yc + 11), radius: 7 * u, fill: c-head, stroke: rgb("#5a8a3a") + 0.6pt)
    draw.line(P(x - 3, yc - 4), P(x - 3, yc + 4), stroke: 1pt + c-tail)
    draw.line(P(x + 3, yc - 4), P(x + 3, yc + 4), stroke: 1pt + c-tail)
  }
}

#let cxn(cx, y0, y1, kind: "hom") = {
  for k in range(6) {
    let a = (k * 60 + 30) * 1deg
    let x = cx + 24 * calc.cos(a)
    let yoff = 8 * calc.sin(a)
    let col = if kind == "hom" { c-blue } else if k < 3 { c-blue } else { c-purp }
    capsule(x, y0 + yoff, y1 + yoff, col, w: 13)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 545), fill: white, stroke: none)

  // ================= A：连接蛋白单体 =================
  T(170, 38, [连接蛋白（Connexin）], size: 12pt, weight: "bold")
  bilayer(50, 300, 220)
  // 4 个跨膜螺旋
  for i in range(4) {
    capsule(120 + i * 28, 150, 300, c-blue, w: 20)
  }
  // N / C 端
  draw.line(P(120, 300), P(90, 360), P(110, 390), stroke: 1.8pt + c-blue)
  T(110, 412, [H₃N⁺], size: 9pt)
  draw.line(P(204, 150), P(240, 105), stroke: 1.6pt + c-blue)
  T(255, 106, [COO⁻], size: 9pt)
  // 细胞膜标注
  T(55, 455, [细胞膜脂双层], size: 9pt, anchor: "west", fill: rgb("#4a7a2a"))
  T(170, 510, [连接蛋白单体（4 次跨膜）], size: 10pt)

  // ================= B：连接小体 =================
  T(545, 38, [连接小体（Connexon）], size: 12pt, weight: "bold")
  bilayer(385, 710, 190)
  cxn(465, 150, 265, kind: "hom")
  cxn(625, 150, 265, kind: "het")
  T(455, 325, [同源连接小体], size: 9.5pt, weight: "bold")
  T(455, 352, [6 个相同亚基], size: 8.5pt, fill: rgb("#444444"))
  T(640, 325, [异源连接小体], size: 9.5pt, weight: "bold")
  T(640, 352, [不同亚基组成], size: 8.5pt, fill: rgb("#444444"))
  T(545, 510, [连接蛋白六聚体组装成连接小体], size: 9pt, fill: rgb("#444444"))

  // ================= C：缝隙连接通道 =================
  T(985, 38, [缝隙连接通道], size: 12pt, weight: "bold")
  // 两个细胞的膜（上、下）
  T(760, 52, [细胞 1], size: 9pt, anchor: "west", fill: rgb("#666666"))
  bilayer(750, 1225, 160)
  T(760, 432, [细胞 2], size: 9pt, anchor: "west", fill: rgb("#666666"))
  bilayer(750, 1225, 290)
  T(990, 225, [细胞间隙], size: 8.5pt, fill: rgb("#666666"))

  // 同型通道：上下均蓝色
  cxn(880, 50, 240, kind: "hom")
  cxn(880, 200, 410, kind: "hom")
  T(880, 468, [同型通道], size: 11pt, weight: "bold")
  T(880, 494, [两个相同小体对接], size: 8.5pt, fill: rgb("#444444"))

  // 异型通道：上蓝下紫
  cxn(1100, 50, 240, kind: "hom")
  cxn(1100, 200, 410, kind: "het")
  T(1100, 468, [异型通道], size: 11pt, weight: "bold")
  T(1100, 494, [两个不同小体对接], size: 8.5pt, fill: rgb("#444444"))
})
