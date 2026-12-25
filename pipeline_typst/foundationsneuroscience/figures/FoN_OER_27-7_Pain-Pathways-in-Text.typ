// ============================================================
//  图：痛觉通路流程图（FoN_OER_27-7_Pain-Pathways-in-Text，1281x~600）
//  上排：躯体与颈部（背根神经节 → 背角 → 丘脑腹后外侧核 → 皮层）；
//  下排：面部与头部（三叉神经节 → 三叉神经脊束核 → 丘脑腹后内侧核 → 皮层）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let arr(x1, y, x2) = {
  draw.line(P(x1, y), P(x2, y), stroke: 1.6pt + black)
  draw.line(..(P(x2 - 8, y - 5), P(x2, y), P(x2 - 8, y + 5)), close: true, fill: black, stroke: none)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // ================= 上排：躯体与颈部 =================
  T(P(55, 130), [外周], size: 10pt)
  T(P(55, 158), [身体与颈部], size: 10pt)
  arr(120, 150, 155)
  T(P(95, 40), [经脊髓], size: 10pt)
  T(P(95, 68), [神经], size: 10pt)
  ARR(P(135, 85), P(185, 140), stroke: 1.6pt + black, scale: 0.4)
  T(P(420, 40), [经脊髓丘脑], size: 10pt)
  T(P(420, 68), [束], size: 10pt)
  ARR(P(480, 85), P(470, 140), stroke: 1.6pt + black, scale: 0.4)

  T(P(230, 150), [背根神经节], size: 10.5pt)
  arr(360, 150, 420)
  T(P(490, 150), [背角], size: 10.5pt)
  arr(580, 150, 650)
  T(P(760, 135), [腹后], size: 10.5pt)
  T(P(760, 163), [外侧核], size: 10.5pt)
  arr(880, 150, 950)
  T(P(1085, 150), [初级躯体感觉皮层], size: 10.5pt)

  // 下方解剖分区标签
  T(P(260, 200), [脊髓], size: 10.5pt)
  T(P(510, 200), [脊髓], size: 10.5pt)
  T(P(760, 200), [丘脑], size: 10.5pt)
  T(P(1085, 200), [顶叶], size: 10.5pt)
  T(P(1085, 228), [大脑皮层], size: 10.5pt)

  // ================= 下排：面部与头部 =================
  T(P(55, 390), [外周], size: 10pt)
  T(P(55, 418), [面部与头部], size: 10pt)
  arr(120, 410, 155)
  T(P(155, 290), [经脑神经], size: 10pt)
  T(P(155, 318), [神经 V], size: 10pt)
  ARR(P(180, 335), P(195, 395), stroke: 1.6pt + black, scale: 0.4)

  T(P(255, 410), [三叉神经节], size: 10.5pt)
  arr(370, 410, 430)
  T(P(520, 395), [脊髓三叉], size: 10.5pt)
  T(P(520, 423), [核团], size: 10.5pt)
  arr(640, 410, 700)
  T(P(810, 380), [腹后], size: 10.5pt)
  T(P(810, 408), [内侧核], size: 10.5pt)
  arr(920, 410, 990)
  T(P(1085, 410), [初级躯体感觉皮层], size: 10.5pt)

  // 下方标签与脑干括号
  T(P(520, 470), [脑干], size: 10.5pt)
  T(P(810, 460), [丘脑], size: 10.5pt)
  T(P(1085, 470), [顶叶], size: 10.5pt)
  T(P(1085, 498), [大脑皮层], size: 10.5pt)
  draw.line(P(170, 435), P(170, 460), stroke: 1.4pt + black)
  draw.line(P(170, 460), P(650, 460), stroke: 1.4pt + black)
  draw.line(P(650, 460), P(650, 435), stroke: 1.4pt + black)
})
