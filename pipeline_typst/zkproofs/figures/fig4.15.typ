// =====================================================================
// 图 4.15 —— 数据分片 → 子计算（Sub-Comp）→ 聚合（Aggregation）流程
// 原图：figures/fig4.15.png（686×527）
// 说明：六个 Data 方框、六个六边形子计算框、底部菱形聚合并按像素坐标重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 686
#let H = 527
#let k = kit(W, H, wcm: 12.0)
#let (P, rect, ln, arr, pl, txt) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt)

#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let lw = st(ink, 0.8pt)
  let boxfill = rgb("#f7f7f7")
  let centers = (107.5, 191.5, 282.5, 367.5, 453.5, 538.5)
  let halfw = 37.5
  for (i, cx) in centers.enumerate() {
    // Data 圆角框
    rect(cx - halfw, 60, cx + halfw, 135, fill: boxfill, stroke: lw, radius: 10pt)
    txt(cx, 98, [数据], size: 11.5pt)
    // 向下箭头
    arr((cx, 135), (cx, 174), t: 1.4pt, scale: 0.7)
    // 六边形子计算框：顶点 (cx,175)，肩部 y=205/265，底 (cx,290)
    let hw = 42
    pl(((cx, 175), (cx + hw, 205), (cx + hw, 265), (cx, 290), (cx - hw, 265), (cx - hw, 205)),
      stroke: lw, fill: boxfill, close: true)
    txt(cx, 205, [子], size: 10.5pt)
    txt(cx, 232, [计算], size: 10.5pt)
    txt(cx, 258, [C], size: 10.5pt)
    // 汇聚到聚合菱形顶点的箭头（较粗）
    arr((cx, 290), (325, 335), t: 2.2pt, scale: 0.65)
  }

  // 菱形 Aggregation
  pl(((325, 345), (465, 398), (325, 468), (185, 398)), stroke: lw, fill: boxfill, close: true)
  txt(325, 398, [聚合], size: 11.5pt)
  // 输出箭头
  arr((325, 468), (325, 515), t: 1.4pt, scale: 0.7)
})
