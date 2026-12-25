// ============================================================
//  图：触觉通路流程图（FoN_OER_26-6_Touch-Pathways-in-Text，1281x~600）
//  上排：躯体与颈部（脊髓 → 背柱核 → 丘脑腹后外侧核 → 躯体感觉皮层）；
//  下排：面部与头部（三叉神经节 → 三叉神经核 → 丘脑腹后内侧核 → 皮层）。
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
  // 三个下行输入箭头汇入背根神经节
  T(P(95, 40), [经脊髓], size: 10pt)
  T(P(95, 68), [神经], size: 10pt)
  ARR(P(135, 85), P(185, 140), stroke: 1.6pt + black, scale: 0.4)
  T(P(230, 40), [经背侧], size: 10pt)
  T(P(230, 68), [索], size: 10pt)
  ARR(P(270, 85), P(240, 140), stroke: 1.6pt + black, scale: 0.4)
  T(P(390, 40), [经内侧], size: 10pt)
  T(P(390, 68), [丘系], size: 10pt)
  ARR(P(430, 85), P(400, 140), stroke: 1.6pt + black, scale: 0.4)

  T(P(225, 150), [背根神经节], size: 10.5pt)
  arr(360, 150, 440)
  T(P(505, 150), [背索核], size: 10.5pt)
  arr(640, 150, 720)
  T(P(810, 135), [腹后], size: 10.5pt)
  T(P(810, 163), [外侧核], size: 10.5pt)
  arr(920, 150, 990)
  T(P(1085, 150), [初级躯体感觉皮层], size: 10.5pt)

  // 下方解剖分区标签
  T(P(225, 200), [脊髓], size: 10.5pt)
  T(P(505, 200), [脑干], size: 10.5pt)
  T(P(810, 200), [丘脑], size: 10.5pt)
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
  arr(370, 410, 440)
  T(P(520, 410), [三叉神经核], size: 10.5pt)
  arr(650, 410, 720)
  T(P(810, 380), [腹后], size: 10.5pt)
  T(P(810, 408), [内侧核], size: 10.5pt)
  arr(920, 410, 990)
  T(P(1085, 410), [初级躯体感觉皮层], size: 10.5pt)

  // 下方解剖分区标签与括号
  T(P(520, 470), [脑干], size: 10.5pt)
  T(P(810, 460), [丘脑], size: 10.5pt)
  T(P(1085, 470), [顶叶], size: 10.5pt)
  T(P(1085, 498), [大脑皮层], size: 10.5pt)
  // 脑干括号（覆盖三叉神经节至三叉神经核）
  draw.line(P(170, 435), P(170, 460), stroke: 1.4pt + black)
  draw.line(P(170, 460), P(650, 460), stroke: 1.4pt + black)
  draw.line(P(650, 460), P(650, 435), stroke: 1.4pt + black)
})
