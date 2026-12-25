// =====================================================================
// 图 20.6 —— 未感染宿主与感染宿主的污染物毒代曲线及效应时程
// 原图：figures/fig20_6.png（1222 × 2400 px）
//   · a Uninfected host：生物累积（Bioaccumulation）→ 稳态（Steady state，
//     青色矩形示暴露期 Exposure period）→ 消除（Elimination）；上/下深蓝
//     箭头示意稳态时吸收与消除通量相等；
//   · b Infected host：同样过程，但稳态浓度较低、累积/消除曲线平缓
//     （寄生虫改变毒代动力学）；
//   · c Pollutant effects over time（生理响应 Physiological response 对
//     表现时间 Manifestation time）：依次经历 complete compensation
//     （反应 reaction）→ incomplete compensation（扰动 disturbance）→
//     point of no return（不可逆点）→ injury（损伤）→ death（死亡）；
//     红色波动曲线表示随时间的响应轨迹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1222
#let H = 2400
#let u = 9.0 / W
#let S(x) = x * u * 1cm
#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(30), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(30), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#let navy = rgb("#3a4570")
// 曲线
#let curve(pts, th: 4, col: black) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i); let p2 = pts.at(i + 1)
    let p3 = if i + 2 >= n { pts.at(n - 1) } else { pts.at(i + 2) }
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  draw.svg-path(..cmds, stroke: (paint: col, thickness: S(th)), fill: none)
}
// 轴线与空心箭头
#let axis(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), stroke: (paint: black, thickness: S(4)))
  // x 端箭头
  draw.line(P(x1 + 22, y0), P(x1, y0 - 13), P(x1, y0 + 13), close: true, fill: white, stroke: (paint: black, thickness: S(4)))
  // y 端箭头
  draw.line(P(x1, y1 - 22), P(x1 - 13, y1), P(x1 + 13, y1), close: true, fill: white, stroke: (paint: black, thickness: S(4)))
}
// 粗箭头（竖直）
#let varrow(x, y0, y1, up: true) = {
  if up {
    draw.line(P(x - 12, y0), P(x - 12, y1 + 26), stroke: (paint: navy, thickness: S(10)))
    draw.line(P(x - 24, y0), P(x - 12, y1 + 26), P(x, y0), close: true, fill: navy, stroke: none)
    draw.line(P(x - 12, y0), P(x - 12, y1 + 26), stroke: (paint: navy, thickness: S(14)))
  } else {
    draw.line(P(x - 12, y0), P(x - 12, y1 - 26), stroke: (paint: navy, thickness: S(14)))
    draw.line(P(x - 24, y1), P(x - 12, y1 - 26), P(x, y1), close: true, fill: navy, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================================================
  //  a  Uninfected host
  // ============================================================
  T(41, 43, [a], size: S(48), weight: "bold")
  T(214, 46, [未感染宿主], size: S(40), anchor: "west", weight: "bold")
  axis(55, 558, 1215, 122)
  // 生物累积段
  curve(((55, 558), (92, 459), (153, 383), (230, 329), (306, 283), (390, 252), (413, 245)), th: 5)
  // 稳态平台（青绿矩形上方）
  draw.line(P(413, 245), P(745, 245), stroke: (paint: black, thickness: S(5)))
  // 消除段
  curve(((745, 245), (820, 330), (900, 400), (1000, 460), (1120, 505), (1210, 540)), th: 5)
  // 青色稳态/暴露期矩形
  draw.rect(P(395, 245), P(750, 558), fill: rgb("#4fc3b8"), stroke: none)
  draw.line(P(395, 245), P(395, 558), stroke: (paint: black, thickness: S(5)))
  draw.line(P(750, 245), P(750, 558), stroke: (paint: black, thickness: S(5)))
  // 上下通量箭头
  varrow(430, 283, 199, up: true)
  varrow(720, 140, 245, up: false)
  T(230, 176, [生物蓄积], size: S(30), weight: "bold")
  T(589, 194, [稳态], size: S(30), weight: "bold")
  T(918, 176, [消除], size: S(30), weight: "bold")
  T(31, 337, [浓度], size: S(32), ang: -90deg, weight: "bold")
  T(543, 635, [暴露期], size: S(32), weight: "bold")

  // ============================================================
  //  b  Infected host
  // ============================================================
  T(43, 740, [b], size: S(48), weight: "bold")
  T(214, 743, [感染宿主], size: S(40), anchor: "west", weight: "bold")
  axis(55, 1239, 1215, 826)
  // 生物累积段
  curve(((55, 1224), (107, 1163), (184, 1109), (275, 1079), (390, 1068), (395, 1068)), th: 5)
  draw.line(P(395, 1068), P(750, 1068), stroke: (paint: black, thickness: S(5)))
  curve(((750, 1068), (820, 1120), (900, 1160), (1000, 1190), (1120, 1210), (1210, 1225)), th: 5)
  draw.rect(P(395, 1071), P(750, 1239), fill: rgb("#4fc3b8"), stroke: none)
  draw.line(P(395, 811), P(395, 1239), stroke: (paint: black, thickness: S(5)))
  draw.line(P(750, 811), P(750, 1239), stroke: (paint: black, thickness: S(5)))
  varrow(430, 1094, 1010, up: true)
  varrow(720, 995, 1094, up: false)
  T(230, 880, [生物蓄积], size: S(30), weight: "bold")
  T(589, 1042, [稳态], size: S(30), weight: "bold")
  T(918, 876, [消除], size: S(30), weight: "bold")
  T(31, 1002, [浓度], size: S(32), ang: -90deg, weight: "bold")
  T(543, 1275, [暴露期], size: S(32), weight: "bold")

  // ============================================================
  //  c  Pollutant effects over time
  // ============================================================
  T(43, 1425, [c], size: S(48), weight: "bold")
  T(122, 1428, [污染物效应随时间变化], size: S(40), anchor: "west", weight: "bold")
  axis(68, 2115, 1080, 1490)
  // 内框与竖分隔
  draw.rect(P(68, 1580), P(1080, 2115), fill: none, stroke: (paint: black, thickness: S(5)))
  for x in (312, 554, 822) { draw.line(P(x, 1580), P(x, 2115), stroke: (paint: black, thickness: S(5))) }
  T(438, 1612, [完全], size: S(28), weight: "bold")
  T(438, 1646, [补偿], size: S(28), weight: "bold")
  T(654, 1610, [不完全], size: S(28), weight: "bold")
  T(654, 1644, [补偿], size: S(28), weight: "bold")
  T(416, 1990, [反应], size: S(28), weight: "bold")
  T(654, 1990, [失调], size: S(28), weight: "bold")
  T(930, 1990, [损伤], size: S(28), weight: "bold")
  // 红色生理响应曲线（波动）
  let pts = (
    (68, 1855), (80, 1840), (92, 1862), (104, 1838), (116, 1860), (128, 1842), (140, 1862), (152, 1840),
    (164, 1858), (176, 1842), (188, 1862), (200, 1840), (212, 1858), (224, 1840), (236, 1862), (248, 1842),
    (260, 1860), (272, 1844), (284, 1862), (296, 1840), (308, 1858), (320, 1846), (332, 1852), (344, 1838),
    (356, 1850), (368, 1840), (380, 1858), (392, 1836), (404, 1848), (416, 1832), (428, 1844), (440, 1834),
    (452, 1858), (464, 1820), (476, 1840), (488, 1824), (500, 1852), (512, 1830), (524, 1848), (536, 1818),
    (548, 1836), (560, 1808), (572, 1826), (584, 1782), (596, 1810), (608, 1790), (620, 1806), (632, 1788),
    (644, 1812), (656, 1796), (668, 1762), (680, 1788), (692, 1752), (704, 1790), (716, 1768), (728, 1742),
    (740, 1772), (752, 1750), (764, 1784), (776, 1746), (788, 1712), (800, 1740), (812, 1752), (824, 1762),
    (836, 1768), (848, 1774), (860, 1792), (872, 1838), (884, 1902), (896, 1916), (908, 1952), (920, 1938),
    (932, 1968), (944, 1952), (956, 1974), (968, 1962), (980, 1996), (992, 1986), (1004, 2014), (1016, 2004),
    (1028, 2034), (1040, 2022), (1052, 2058), (1064, 2086), (1075, 2108),
  )
  curve(pts, th: 5, col: rgb("#e87878"))
  // point of no return 标注框
  draw.rect(P(881, 1649), P(979, 1713), fill: white, stroke: (paint: black, thickness: S(3)))
  T(930, 1683, [不可逆点], size: S(20))
  draw.line(P(881, 1700), P(826, 1770), stroke: (paint: black, thickness: S(3)))
  draw.line(P(826, 1770), P(818, 1756), P(836, 1756), close: true, fill: black, stroke: none)
  // death 标注框
  draw.rect(P(860, 2050), P(985, 2105), fill: white, stroke: (paint: black, thickness: S(3)))
  T(922, 2078, [死亡], size: S(26))
  draw.line(P(985, 2090), P(1070, 2098), stroke: (paint: black, thickness: S(3)))
  draw.line(P(1070, 2098), P(1052, 2088), P(1050, 2102), close: true, fill: black, stroke: none)
  T(32, 1835, [生理响应], size: S(32), ang: -90deg, weight: "bold")
  T(650, 2150, [表现时间], size: S(32), weight: "bold")
})
