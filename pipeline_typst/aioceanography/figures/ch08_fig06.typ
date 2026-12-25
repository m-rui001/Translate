// =====================================================================
// 图 ch08_fig06 —— 不同台风/气旋类别的最大似然估计误差 MLE(km)
// 原图 802×425：8 根黑色柱（NC/TD/TS/H1~H5），纵轴 0~80 km
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 802
#let H = 425
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 坐标区
#let x0 = 108
#let x1 = 778
#let y0 = 16
#let y1 = 352
#let Y(v) = y1 - v / 80 * (y1 - y0)

// 柱数据
#let cats = ("NC(17)", "TD(193)", "TS(276)", "H1(89)", "H2(42)", "H3(32)", "H4(18)", "H5(3)")
#let vals = (70, 53, 37, 32, 25, 28, 21, 15)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 边框与刻度
  rect(x0, y0, x1, y1, fill: white, stroke: 0.7pt)
  for i in range(9) {
    let v = i * 10
    let y = Y(v)
    ln(((x0, y), (x0 + 5, y)), stroke: 0.6pt)
    ln(((x1 - 5, y), (x1, y)), stroke: 0.6pt)
    txt(x0 - 8, y, str(v), size: 10pt, anchor: "east")
  }
  draw.content(P(30, (y0 + y1) / 2), anchor: "center", text(size: 12pt, rotate(-90deg, reflow: true)[MLE (km)]))

  // 柱子与类别标签、顶部刻度
  let step = (x1 - x0) / 8
  for i in range(8) {
    let cx = x0 + (i + 0.5) * step
    let bw = step * 0.62
    let top = Y(vals.at(i))
    rect(cx - bw / 2, top, cx + bw / 2, y1, fill: black, stroke: none)
    txt(cx, y1 + 16, cats.at(i), size: 10.5pt)
    // 顶部刻度
    ln(((cx, y0), (cx, y0 + 5)), stroke: 0.6pt)
  }
})
