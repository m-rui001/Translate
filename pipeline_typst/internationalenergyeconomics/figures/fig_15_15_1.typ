// ============================================================
// 图 15.1：电转气（PtG）技术路线示意（电解与甲烷化）
// 原图 883×437 px；流程块、箭头与 H2/CH4 管网连接
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.92cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 883
#let H = 437

#canvas(length: 16cm / 883, {
  rect(0, 0, W, H, fill: white)
  let poly(pts, col) = {
    let c = pts.map(p => (p.at(0), -p.at(1)))
    draw.line(..c, close: true, fill: col, stroke: (paint: col, thickness: 0.4pt))
  }
  let grn = rgb("#70ad47")
  let ggrn = rgb("#1f9d55")
  let grey = rgb("#7f7f7f")
  let blu = rgb("#1f6ea8")
  let yel = rgb("#ffc000")
  let red = rgb("#c00000")
  let cyan = rgb("#29a8df")
  let purp = rgb("#5b2d8e")
  let nv = rgb("#1a1a1a")

  // 左侧输入箭头块
  poly(((10, 103), (238, 103), (254, 125), (238, 147), (10, 147)), grn)
  txt(124, 118, "电力", size: 12pt, fill: white, weight: "bold")
  txt(124, 137, "(风能、太阳能)", size: 9.5pt, fill: white)
  poly(((10, 284), (238, 284), (254, 306), (238, 328), (10, 328)), grey)
  txt(124, 299, "碳源", size: 11pt, fill: white, weight: "bold")
  txt(124, 318, "(生物质、工业过程)", size: 8.2pt, fill: white)

  // 电解与甲烷化主块
  rect(256, 88, 238, 77, fill: ggrn, radius: 0.12)
  txt(375, 116, "电解", size: 12pt, fill: white, weight: "bold")
  txt(375, 138, "(碱性、PEM、SOEC)", size: 10pt, fill: white)
  rect(262, 268, 228, 77, fill: blu, radius: 0.12)
  txt(376, 296, "甲烷化", size: 12pt, fill: white, weight: "bold")
  txt(376, 318, "(生物或催化)", size: 9pt, fill: white)

  // 上方：H2O 与 O2 箭头
  poly(((312, 10), (348, 10), (348, 52), (360, 52), (330, 72), (300, 52), (312, 52)), cyan)
  txt(330, 36, "H2O", size: 10pt, fill: white, weight: "bold")
  poly(((371, 70), (371, 32), (359, 32), (389, 12), (419, 32), (407, 32), (407, 70)), purp)
  txt(389, 48, "O2", size: 10pt, fill: white, weight: "bold")
  // 中间：H2 向下箭头
  poly(((333, 190), (373, 190), (373, 230), (385, 230), (353, 252), (321, 230), (333, 230)), yel)
  txt(353, 218, "H2", size: 10pt, fill: white, weight: "bold")
  // 下方：H2O 与 Heat 箭头
  poly(((300, 360), (336, 360), (336, 400), (348, 400), (318, 420), (288, 400), (300, 400)), cyan)
  txt(318, 386, "H2O", size: 10pt, fill: white, weight: "bold")
  poly(((367, 360), (403, 360), (403, 400), (415, 400), (385, 420), (355, 400), (367, 400)), red)
  txt(385, 386, "热力", size: 10pt, fill: white, weight: "bold")

  // 右侧 H2 黄色管路（上支去 GAS GRID，中支去 TRANSPORT）
  poly(((492, 90), (492, 130), (610, 130), (610, 150), (632, 110), (610, 70), (610, 90)), yel)
  poly(((508, 112), (508, 270), (610, 270), (610, 290), (632, 250), (610, 210), (610, 232), (508, 232)), yel)
  // 竖直连接段统一为黄色
  rect(508, 112, 50, 160, fill: yel)
  txt(524, 116, "H2", size: 10pt, fill: white, weight: "bold")

  // 右侧 CH4 红色管路（上支去 GAS GRID，下支去 TRANSPORT）
  rect(562, 150, 34, 165, fill: red)
  poly(((562, 155), (596, 155), (596, 145), (618, 166), (596, 187), (596, 177), (562, 177)), red)
  poly(((492, 315), (596, 315), (596, 302), (620, 324), (596, 346), (596, 333), (492, 333)), red)
  txt(562, 326, "甲烷", size: 10pt, fill: white, weight: "bold")

  // 右端用户
  rect(650, 58, 216, 130, fill: white, stroke: (paint: rgb("#2b5d9e"), thickness: 4.5pt), radius: 0.10)
  txt(758, 123, "燃气管网", size: 13pt, fill: nv, weight: "bold")
  rect(650, 250, 216, 138, fill: white, stroke: (paint: nv, thickness: 4.5pt), radius: 0.10)
  txt(758, 319, "运输", size: 13pt, fill: nv, weight: "bold")
})
