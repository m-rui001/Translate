// =====================================================================
// 图 3.2 —— DNA 碱基损伤（Base Lesion）与无碱基位点（Abasic site）
// 原图：pipeline_typst/radiobiology/figures/fig_3.2.png（933×282 px）
// 左右两幅 DNA 双链示意：左图在 G 碱基处标出碱基损伤（黄色星形），
// 右图在对应位置缺少碱基（淡黄色圆），即无碱基位点。
// 标注含 5'/3' 方向、磷酸(P)、脱氧核糖、碱基字母与氢键(H-bond)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 933
#set page(width: W * 1cm, height: 282 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 磷酸基团（深灰圆 + P + 小 O）
#let phosphate(x, y) = {
  draw.circle(P(x, y), radius: 11 * u, fill: rgb(110, 110, 110), stroke: black + 0.8pt)
  draw.content(P(x, y), text(size: 7pt, fill: white, weight: "bold")[P], anchor: "center")
  draw.circle(P(x - 12, y - 10), radius: 4.5 * u, fill: rgb(200, 200, 200), stroke: black + 0.5pt)
  draw.circle(P(x + 12, y + 10), radius: 4.5 * u, fill: rgb(200, 200, 200), stroke: black + 0.5pt)
}
// 脱氧核糖（灰色五边形）
#let sugar(x, y) = {
  draw.circle(P(x, y), radius: (13 * u, 13 * u), fill: rgb(160, 160, 160), stroke: black + 0.7pt)
  draw.circle(P(x, y), radius: 5 * u, fill: rgb(100, 100, 100), stroke: none)
}
// 碱基（多边形 + 字母）
#let base(x, y, ch, fill: rgb(165, 165, 165)) = {
  draw.line(P(x - 14, y - 12), P(x + 12, y - 14), P(x + 17, y + 2), P(x + 6, y + 15), P(x - 12, y + 12),
    P(x - 18, y), fill: fill, stroke: black + 0.7pt, close: true)
  draw.content(P(x, y), text(size: 8pt)[#ch], anchor: "center")
}

// 绘制一幅 DNA 片段（xoff 为左偏移；mode: "lesion"/"abasic"）
#let dna-panel(xoff, mode) = {
  // 两条竖向灰色骨架带
  draw.rect(P(xoff + 40, 8), P(xoff + 118, 216), fill: rgb(235, 235, 235), stroke: none)
  draw.rect(P(xoff + 258, 8), P(xoff + 330, 216), fill: rgb(235, 235, 235), stroke: none)
  // 四对碱基行
  let rows = ((38, [A], [T]), (88, [G], [C]), (138, [T], [A]), (188, [G], [C]))
  for (i, (y, l, r)) in rows.enumerate() {
    let ry = if mode == "abasic" and i == 1 { 92 } else { y }
    // 左侧磷酸与糖（P 与糖交替高度，呈折线链）
    let py = ry + (if calc.rem(i, 2) == 0 { 8 } else { -12 })
    phosphate(xoff + 58, py)
    draw.line(P(xoff + 58, py), P(xoff + 108, ry), stroke: 1.6pt + rgb(80, 80, 80))
    sugar(xoff + 106, ry + 12)
    draw.line(P(xoff + 112, ry + 12), P(xoff + 138, ry), stroke: 1.2pt + rgb(100, 100, 100))
    base(xoff + 155, ry + 4, l)
    // 右侧
    base(xoff + 236, ry + 4, r)
    draw.line(P(xoff + 250, ry), P(xoff + 278, ry + 12), stroke: 1.2pt + rgb(100, 100, 100))
    sugar(xoff + 286, ry + 12)
    draw.line(P(xoff + 288, ry + 12), P(xoff + 330, py), stroke: 1.6pt + rgb(80, 80, 80))
    phosphate(xoff + 336, py)
    // 氢键（上下两排虚线）
    if not (mode == "abasic" and i == 1) {
      draw.line(P(xoff + 172, ry - 6), P(xoff + 219, ry - 6), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: "dashed"))
      draw.line(P(xoff + 172, ry + 12), P(xoff + 219, ry + 12), stroke: (paint: rgb(120, 120, 120), thickness: 0.8pt, dash: "dashed"))
    }
  }
  // H-bond 标签
  draw.line(P(xoff + 172, 218), P(xoff + 222, 218), stroke: 0.8pt + rgb(120, 120, 120))
  draw.content(P(xoff + 196, 230), text(size: 7.5pt)[氢键], anchor: "center")

  // 顶底方向标记 5' / 3'
  draw.content(P(xoff + 22, 12), text(size: 7.5pt)[5'], anchor: "center")
  draw.content(P(xoff + 346, 12), text(size: 7.5pt)[3'], anchor: "center")
  draw.line(P(xoff + 10, 24), P(xoff + 10, 196), stroke: 1pt + black)
  draw.line(P(xoff + 10, 196), P(xoff + 14, 186), stroke: 1pt + black)
  draw.line(P(xoff + 10, 196), P(xoff + 6, 186), stroke: 1pt + black)
  draw.line(P(xoff + 358, 24), P(xoff + 358, 196), stroke: 1pt + black)
  draw.line(P(xoff + 358, 24), P(xoff + 362, 34), stroke: 1pt + black)
  draw.line(P(xoff + 358, 24), P(xoff + 354, 34), stroke: 1pt + black)
  draw.content(P(xoff + 22, 208), text(size: 7.5pt)[3'], anchor: "center")
  draw.content(P(xoff + 346, 208), text(size: 7.5pt)[5'], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(933, 282), fill: white, stroke: none)

  // 左图：碱基损伤
  dna-panel(18, "lesion")
  // 黄色损伤星形（覆盖在 G 碱基上）
  let cx = 18 + 196
  let cy = 92
  let pts = ()
  for k in range(16) {
    let a = k * 22.5deg
    let rr = if calc.rem(k, 2) == 0 { 26 } else { 19 }
    pts.push(P(cx + rr * calc.sin(a), cy - rr * calc.cos(a)))
  }
  draw.line(..pts, fill: rgb(250, 215, 30), stroke: rgb(230, 60, 40) + 1.5pt, close: true)
  // 红色指示箭头
  draw.line(P(cx - 62, cy - 20), P(cx - 30, cy - 6), stroke: 2.2pt + rgb(220, 40, 40))
  draw.line(P(cx - 30, cy - 6), P(cx - 42, cy - 8), stroke: 2.2pt + rgb(220, 40, 40))
  draw.line(P(cx - 30, cy - 6), P(cx - 40, cy + 2), stroke: 2.2pt + rgb(220, 40, 40))
  draw.content(P(230, 262), text(size: 14pt)[碱基损伤], anchor: "center")

  // 右图：无碱基位点
  dna-panel(505, "abasic")
  // 淡黄色缺失位点圆
  draw.circle(P(505 + 236, 96), radius: 27 * u, fill: rgb(252, 242, 200), stroke: none)
  // 红色指示箭头
  draw.line(P(505 + 155, 76), P(505 + 196, 90), stroke: 2.2pt + rgb(220, 40, 40))
  draw.line(P(505 + 196, 90), P(505 + 184, 88), stroke: 2.2pt + rgb(220, 40, 40))
  draw.line(P(505 + 196, 90), P(505 + 186, 98), stroke: 2.2pt + rgb(220, 40, 40))
  draw.content(P(718, 262), text(size: 14pt)[无碱基位点], anchor: "center")
})
