// =====================================================================
// 图 18.2 —— 儿童癌症患者风险适应性放疗流程
// 原图：fig18.2.png（1246×338 px）
// 10 个串联方框（首蓝、尾深蓝、中间灰）＋ 下方蓝色支线
// “Equipment and software commissioning”以向上箭头接入 Planning。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1246
#let PH = 338
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-start = rgb("#0a6794")  // 首步蓝色
#let c-grey = rgb("#9c9a98")   // 中间灰色
#let c-end = rgb("#1d2a49")    // 末步深蓝
#let c-sub = rgb("#5a94b4")    // 下方支线框
#let c-arr = rgb("#4d4d4d")    // 箭头深灰

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 主流程 10 个方框（y 9–141）
  let boxes = (
    (8, 115, "Assessment\nof patient", c-start),
    (128, 231, "Decision\nto treat", c-grey),
    (245, 356, "Prescribing\ntreatment\nprotocol", c-grey),
    (370, 490, "Positioning\nand\nImmobilization", c-grey),
    (505, 626, "Simulation,\nimaging\nand volume\ndetermination", c-grey),
    (640, 751, "Planning", c-grey),
    (766, 868, "Treatment\ninformation\ntransfer", c-grey),
    (882, 984, "Patient\nsetup", c-grey),
    (999, 1101, "Treatment\ndelivery", c-grey),
    (1114, 1237, "Treatment\nverification +\nmonitoring", c-end),
  )
  for (x1, x2, label, col) in boxes {
    draw.rect(P(x1, 9), P(x2, 141), fill: col, stroke: none)
    draw.content(P((x1 + x2) / 2, 75), text(fill: white, size: 6.9pt, align(center)[#label]), anchor: "center")
  }

  // 下方支线框：设备与软件调试
  draw.rect(P(634, 189), P(767, 316), fill: c-sub, stroke: none)
  draw.content(P(700, 252), text(fill: white, size: 7.3pt, align(center)[Equipment and software commissioning]), anchor: "center")

  // 向上箭头（从下方框顶部指向 Planning 底部）
  draw.line(P(700, 189), P(700, 167), stroke: (paint: c-arr, thickness: 2pt))
  draw.line(P(700, 147), P(691, 168), P(709, 168), fill: c-arr, stroke: none, close: true)
})
