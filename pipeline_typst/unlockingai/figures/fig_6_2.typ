// =====================================================================
// 图 6.2  订单处理流程的流程树（process tree）
// 原图：fig_6_2.png（1087×353 px）。四种操作符节点：
//   ×（排他选择）、+（顺序）、→（箭头）、圆（起点 / 终点）。
// 活动框：寄存器请求、仔细审查、粗略审查、查验车票、决定、
//         拒绝请求、重新发起请求、支付赔偿。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1087
#let H = 353
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let blue-fill = rgb("#dbe7f6")
#let blue-stroke = rgb("#2f5d8c")
#let tan-fill = rgb("#f7ecd4")
#let tan-stroke = rgb("#b58b3a")

#canvas({
  draw.rect(P(0, 0), P(1087, 353), fill: white, stroke: none)
  // 活动框（圆角矩形）
  let act(x1, y1, x2, y2, t) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: blue-fill, stroke: 1.1pt + blue-stroke, radius: 3pt)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: 8.4pt, t), anchor: "center")
  }
  // 菱形操作符
  let dia(cx, cy, t, r: 24) = {
    draw.line(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true, fill: tan-fill, stroke: 1.1pt + tan-stroke)
    draw.content(P(cx, cy), text(size: 11pt, weight: "bold", t), anchor: "center")
  }
  // 圆（起点 / 终点）
  let circ(cx, cy, col) = draw.circle(P(cx, cy), radius: 16 * u, fill: white, stroke: 2pt + col)
  // 箭头
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.9pt + black, mark: (end: ">", fill: black, scale: 0.4))
  // 活动框位置
  act(10, 270, 185, 310, [登记请求])
  act(325, 10, 500, 52, [彻底检查])
  act(325, 100, 500, 142, [因果检查])
  act(325, 192, 480, 234, [核对票据])
  act(550, 192, 705, 234, [核对票据])
  act(548, 262, 700, 304, [决定])
  act(730, 52, 880, 94, [拒绝请求])
  act(795, 150, 950, 192, [支付补偿])
  act(325, 316, 495, 353, [重新发起请求])
  // 菱形位置
  dia(240, 58, [X])
  dia(562, 58, [X])
  dia(240, 212, [+])
  dia(562, 212, [+])
  dia(730, 76, [X])
  dia(920, 76, [X])
  dia(795, 172, [X])
  dia(240, 288, [X])
  dia(738, 282, [X])
  // 圆
  circ(98, 180, rgb("#5a9a55"))
  circ(1012, 76, rgb("#d7a642"))
  // 连线
  arr(98, 196, 98, 266)
  arr(185, 290, 214, 288)
  arr(240, 262, 240, 238)
  arr(262, 212, 322, 212)
  arr(480, 212, 536, 212)
  arr(240, 78, 240, 274)
  arr(240, 34, 240, 40)
  arr(262, 42, 322, 32)
  arr(262, 72, 322, 120)
  arr(500, 32, 538, 54)
  arr(500, 120, 538, 62)
  arr(562, 84, 562, 186)
  arr(562, 234, 562, 258)
  arr(562, 234, 588, 260)
  arr(700, 282, 714, 282)
  arr(762, 282, 746, 294)
  arr(738, 258, 738, 190)
  arr(738, 154, 738, 104)
  arr(738, 154, 772, 166)
  arr(820, 172, 900, 78)
  arr(860, 76, 896, 76)
  arr(940, 76, 994, 76)
  arr(894, 84, 900, 92)
  arr(950, 170, 920, 100)
  arr(495, 334, 300, 320)
  // 顶部分支：排他选择 → 仔细/粗略审查
  arr(244, 58, 260, 46)
  arr(240, 118, 470, 308)
})
