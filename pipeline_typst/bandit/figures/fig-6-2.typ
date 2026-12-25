// =====================================================================
// 图 6.2 —— ETC 在高斯赌博机上的期望遗憾（n = 10^5）
// 原图：figures/fig-6-2.png（615×516，R 风格绘图）
// 高斯赌博机（μ1 = 0，μ2 = −1/10）；横轴为探索轮数（0..400），
// 纵轴为期望遗憾（50..150）：先降后升的 U 形曲线。
// 曲线按原图像素逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 615
#let H = 516
#let WCM = 11.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let pts = (
  (62, 67), (65, 64), (90, 171), (115, 248), (140, 297), (165, 343), (190, 381),
  (215, 405), (240, 420), (265, 436), (290, 449), (315, 457), (340, 458),
  (365, 456), (390, 456), (415, 452), (440, 442), (465, 436), (490, 424),
  (515, 412), (540, 401), (550, 396), (552, 395),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.0pt))

  // 外框
  rect(16, 16, 598, 499, fill: none, stroke: st(ink, 1.1pt))

  // 坐标刻度（朝内）
  for (x, lab) in ((39, "0"), (167, "100"), (294, "200"), (422, "300"), (550, "400")) {
    ln((x, 499), (x, 489), stroke: st(ink, 1pt))
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    txt(x, 514, lab, size: 10pt)
  }
  for (y, lab) in ((388, "50"), (259, "100"), (129, "150")) {
    ln((16, y), (26, y), stroke: st(ink, 1pt))
    ln((598, y), (588, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 10pt, anchor: "east")
  }
})
