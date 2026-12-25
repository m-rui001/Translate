// =====================================================================
// 图 6.3 —— ETC 在高斯赌博机上的遗憾标准差（n = 10^5）
// 原图：figures/fig-6-3.png（616×515，R 风格绘图）
// 高斯赌博机（μ1 = 0，μ2 = −1/10）；横轴为探索轮数（0..400），
// 纵轴为遗憾标准差（50..200）：随探索轮数单调下降。
// 曲线按原图像素逐点量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 616
#let H = 515
#let WCM = 11.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let pts = (
  (62, 58), (65, 58), (90, 86), (115, 116), (140, 142), (165, 169), (190, 196),
  (215, 220), (240, 241), (265, 265), (290, 287), (315, 308), (340, 326),
  (365, 344), (390, 363), (415, 380), (440, 394), (465, 411), (490, 425),
  (515, 438), (540, 452), (560, 459), (595, 464),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.0pt))

  // 外框
  rect(16, 16, 599, 498, fill: none, stroke: st(ink, 1.1pt))

  // 坐标刻度（朝内）
  for (x, lab) in ((39, "0"), (167, "100"), (295, "200"), (422, "300"), (550, "400")) {
    ln((x, 498), (x, 488), stroke: st(ink, 1pt))
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    txt(x, 513, lab, size: 10pt)
  }
  for (y, lab) in ((408, "50"), (280, "100"), (152, "150"), (23, "200")) {
    ln((16, y), (26, y), stroke: st(ink, 1pt))
    ln((599, y), (589, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 10pt, anchor: "east")
  }
})
