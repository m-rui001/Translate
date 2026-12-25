// ============================================================
//  图：腹侧流（FoN_OER_23-12_Ventral-Stream，1281x601）
//  大脑外侧面：绿色颞叶、粉色顶叶、橙色枕叶；虚线框标出 V4、
//  梭状回（Fusiform gyrus）与下颞叶（Inferior temporal）；箭头示腹侧流。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  brain-lat(u, hl: none)
  // 顶叶粉色
  draw.line(..(P(490, 115), P(590, 102), P(700, 106), P(800, 124), P(890, 158), P(900, 280), P(860, 380), P(840, 400), P(740, 430), P(620, 400), P(520, 300), P(515, 240)), close: true, fill: rgb("#ec7aa3"), stroke: none)
  // 枕叶橙色
  draw.line(..(P(890, 158), P(960, 206), P(1015, 270), P(1048, 345), P(1050, 410), P(1020, 462), P(960, 486), P(900, 470), P(860, 380), P(860, 280)), close: true, fill: rgb("#e8892e"), stroke: none)
  // 颞叶绿色
  draw.line(..(P(440, 445), P(520, 380), P(640, 400), P(740, 430), P(840, 450), P(880, 510), P(790, 548), P(700, 556), P(620, 548), P(540, 528), P(470, 505), P(410, 480)), close: true, fill: rgb("#37a55f"), stroke: none)
  // 小脑白色带线
  draw.circle(P(950, 545), radius: (118 * u, 72 * u), fill: white, stroke: 2pt + black)
  for i in range(10) {
    let y = 495 + i * 11
    draw.bezier(P(845, y + 8), P(950, y - 10), P(890, y - 2), P(950, y - 12), stroke: 0.8pt + black)
    draw.bezier(P(950, y - 12), P(1055, y + 6), P(995, y - 8), P(1045, y), stroke: 0.8pt + black)
  }
  // 轮廓与脑沟
  let outline = (
    P(170, 365), P(185, 300), P(225, 230), P(290, 170), P(380, 125), P(480, 105),
    P(590, 98), P(700, 102), P(800, 120), P(890, 155), P(960, 205), P(1015, 270),
    P(1048, 345), P(1050, 410), P(1020, 462), P(960, 486), P(900, 500), P(870, 520),
    P(790, 552), P(700, 560), P(620, 552), P(540, 532), P(470, 508), P(390, 495),
    P(310, 475), P(245, 440), P(195, 405),
  )
  draw.line(..outline, close: true, fill: none, stroke: 2.4pt + black)
  let gyri = (
    ((260, 300), (330, 330), (300, 320), (360, 340)),
    ((300, 230), (380, 260), (340, 250), (400, 270)),
    ((400, 180), (470, 220), (430, 200), (500, 230)),
    ((520, 150), (590, 180), (550, 165), (620, 190)),
    ((640, 140), (710, 170), (670, 155), (740, 180)),
    ((760, 160), (840, 200), (790, 180), (870, 210)),
    ((860, 240), (940, 280), (890, 255), (970, 290)),
    ((330, 420), (420, 440), (360, 430), (450, 450)),
    ((480, 330), (560, 350), (510, 340), (590, 365)),
    ((620, 310), (700, 340), (650, 325), (730, 350)),
    ((760, 300), (840, 330), (790, 315), (870, 340)),
    ((560, 460), (650, 480), (600, 470), (690, 490)),
    ((720, 470), (800, 490), (750, 480), (830, 500)),
    ((900, 380), (990, 400), (940, 390), (1010, 410)),
  )
  for g in gyri {
    draw.bezier(P(g.at(0).at(0), g.at(0).at(1)), P(g.at(1).at(0), g.at(1).at(1)),
                P(g.at(2).at(0), g.at(2).at(1)), P(g.at(3).at(0), g.at(3).at(1)), stroke: 1.2pt + black)
  }
  // V4（枕颞交界处的虚线区域）
  draw.circle(P(860, 430), radius: 0.24, fill: none, stroke: (paint: white, thickness: 2pt, dash: (3pt, 3pt)))
  // 梭状回（下颞叶底部的深绿色虚线带）
  draw.bezier(P(520, 515), P(700, 545), P(600, 535), P(760, 540), stroke: 10pt + rgb("#2a7a45"))
  draw.bezier(P(520, 505), P(700, 535), P(600, 525), P(760, 530), stroke: (paint: white, thickness: 1.6pt, dash: (3pt, 3pt)))
  // 下颞叶（虚线框）
  draw.line(..(P(480, 480), P(760, 500), P(760, 540), P(480, 515)), close: true, stroke: (paint: white, thickness: 2pt, dash: (3pt, 3pt)))

  // 标签
  T(P(150, 430), [腹侧流至], size: 10.5pt, anchor: "end")
  T(P(150, 460), [颞叶], size: 10.5pt, anchor: "end")
  ARR(P(155, 450), P(430, 470), stroke: 0.9pt + black, scale: 0.45)
  T(P(520, 575), [下颞], size: 10.5pt)
  ARR(P(560, 560), P(575, 535), stroke: 0.9pt + black, scale: 0.45)
  T(P(760, 575), [梭状回], size: 10.5pt)
  ARR(P(750, 560), P(690, 540), stroke: 0.9pt + black, scale: 0.45)
  T(P(870, 495), [V4], size: 10.5pt, anchor: "start")
  ARR(P(865, 490), P(862, 445), stroke: 0.9pt + black, scale: 0.45)
})
