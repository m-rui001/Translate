// =====================================================================
// 图 14.2  直流微网控制框图：下垂电阻、控制参数、电力电子参数
// 原图：fig_14_2.png（931×377 px）。上方三个椭圆参数组；中间三个功能
// 方块（下垂特性曲线、控制增益曲线、全桥开关）；I_set 比较点与反馈回路；
// 底部三组大括号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 931
#let H = 377
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let teal = rgb("#189a8a")

#canvas({
  draw.rect(P(0, 0), P(931, 377), fill: white, stroke: none)
  // 顶部参数标签（原图上缘被裁切，可见部分为 Drop Resistance / Parameters / Power Electronics）
  draw.content(P(150, 8), text(size: 9pt)[压降电阻], anchor: "center")
  draw.content(P(452, 8), text(size: 9pt)[参数], anchor: "center")
  draw.content(P(750, 8), text(size: 9pt)[电力电子], anchor: "center")
  // 三个椭圆
  let oval(cx, cy, rx, ry, t) = {
    let pts = ()
    for i in range(25) {
      let a = 2 * calc.pi * i / 24
      pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#eaf7f2"), stroke: 1.4pt + teal)
    draw.content(P(cx, cy), text(size: 13pt, style: "italic", t), anchor: "center")
  }
  oval(158, 96, 76, 34, [$k_("光伏")$])
  oval(462, 96, 78, 34, [$K, T_i, T_d, T$])
  oval(748, 96, 76, 34, [$f_("sw"), L, C$])
  // 方块 1：下垂特性
  draw.rect(P(98, 150), P(228, 280), fill: white, stroke: 1.2pt + black)
  draw.line(P(122, 250), P(198, 250), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
  draw.line(P(122, 250), P(122, 176), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
  draw.line(P(122, 196), P(144, 196), P(174, 240), P(196, 240), stroke: 1.4pt + black)
  draw.content(P(118, 172), text(size: 11pt, style: "italic")[$I$], anchor: "center")
  draw.content(P(206, 246), text(size: 11pt, style: "italic")[$V$], anchor: "center")
  // 方块 2：控制
  draw.rect(P(408, 152), P(536, 280), fill: white, stroke: 1.2pt + black)
  draw.line(P(430, 252), P(510, 252), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
  draw.line(P(430, 252), P(430, 178), stroke: 1pt + black, mark: (end: ">", fill: black, scale: 0.4))
  draw.line(P(432, 246), P(462, 232), P(494, 196), P(508, 180), stroke: 1.4pt + black)
  // 方块 3：全桥开关
  draw.rect(P(628, 150), P(760, 282), fill: white, stroke: 1.2pt + black)
  draw.line(P(650, 176), P(744, 176), stroke: 0.8pt + black)
  draw.line(P(650, 200), P(744, 200), stroke: 0.8pt + black)
  draw.line(P(650, 228), P(744, 228), stroke: 0.8pt + black)
  draw.line(P(650, 252), P(744, 252), stroke: 0.8pt + black)
  draw.line(P(650, 176), P(650, 252), stroke: 0.8pt + black)
  draw.line(P(744, 176), P(744, 252), stroke: 0.8pt + black)
  for p in ((670, 176), (670, 200), (670, 228), (670, 252)) {
    draw.rect(P(p.at(0) - 7, p.at(1) - 5), P(p.at(0) + 7, p.at(1) + 5), fill: rgb("#c8e6e0"), stroke: 0.6pt + black)
  }
  for p in ((706, 176), (706, 200), (706, 228), (706, 252)) {
    draw.rect(P(p.at(0) - 7, p.at(1) - 5), P(p.at(0) + 7, p.at(1) + 5), fill: rgb("#c8e6e0"), stroke: 0.6pt + black)
  }
  draw.line(P(686, 176), P(686, 200), stroke: 0.8pt + black)
  draw.line(P(686, 228), P(686, 252), stroke: 0.8pt + black)
  // 反馈比较点
  draw.circle(P(320, 218), radius: 9 * u, fill: white, stroke: 1.2pt + black)
  draw.content(P(320, 218), text(size: 10pt)[$+$], anchor: "center")
  // 主信号箭头：AC/源 → 方块 1 → 比较 → 方块 2 → 方块 3 → 输出
  let arr(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 1.4pt + black, mark: (end: ">", fill: black, scale: 0.5))
  arr(10, 122, 98, 122)
  draw.line(P(10, 122), P(10, 218), P(98, 218), stroke: 1.4pt + black)
  arr(228, 218, 310, 218)
  draw.content(P(262, 198), text(size: 11pt, style: "italic")[$I_("set")$], anchor: "center")
  arr(330, 218, 408, 218)
  arr(536, 218, 628, 218)
  draw.content(P(580, 198), text(size: 11pt, style: "italic")[$d$], anchor: "center")
  arr(760, 176, 926, 176)
  arr(760, 252, 926, 252)
  draw.content(P(850, 200), text(size: 11pt, style: "italic")[$V_("DC")$], anchor: "center")
  draw.content(P(850, 280), text(size: 11pt, style: "italic")[$I$], anchor: "center")
  // 反馈线：输出 I 与 V 回到控制器/比较点
  draw.line(P(900, 252), P(900, 360), P(320, 360), P(320, 232), stroke: 1.2pt + black, mark: (end: ">", fill: black, scale: 0.45))
  draw.line(P(900, 176), P(900, 380), P(40, 380), P(40, 280), P(98, 280), stroke: 1.2pt + black)
  draw.line(P(900, 176), P(900, 176), stroke: 1.2pt + black)
  draw.circle(P(900, 176), radius: 4 * u, fill: black, stroke: none)
  draw.circle(P(900, 252), radius: 4 * u, fill: black, stroke: none)
  // 比较点负极
  draw.content(P(320, 248), text(size: 11pt)[$-$], anchor: "center")
  // 底部大括号（3 组）
  let brace(x1, x2, y) = {
    let xm = (x1 + x2) / 2
    draw.line(P(x1, y), P(x1 + 10, y + 8), P(xm - 10, y + 8), P(xm, y + 18), P(xm + 10, y + 8), P(x2 - 10, y + 8), P(x2, y), stroke: 1.2pt + black)
  }
  brace(84, 250, 340)
  brace(388, 560, 340)
  brace(624, 860, 340)
})
