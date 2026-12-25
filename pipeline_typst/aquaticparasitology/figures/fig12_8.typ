// 图 12.8 不同寄生虫传播/生态特征谱上的生境排序（a–d 四幅渐变楔形图）
// 每幅图用由红（短/低/小）到蓝（长/高/大）的水平渐变楔形表示各生境在特征谱上的相对位置，
// 生境名称通过引线与楔形上的黑点相连。
//   a：寄生虫传播窗口长度（Short ↔ Long）
//   b：非生物因子的时间稳定性（Low ↔ High）
//   c：宿主密度（Low ↔ High）
//   d：生境大小（Small ↔ Large）
// 楔形端点、半高、梯度色标与各引线端点均按原图像素逐点量取。
#set page(width: 12.0cm, height: 18.56cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1933
#let u = 12.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8.2pt, weight: "bold", anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor,
)
#let TC(x, y, body, size: 8.2pt, fill: black) = draw.content(
  P(x, y), text(size: size, weight: "bold", fill: fill, body), anchor: "center",
)

// 渐变关键色（t = 0..1，取自原图像素）
#let stops = (
  (0.00, 190, 24, 42),
  (0.17, 184, 36, 64),
  (0.33, 168, 58, 101),
  (0.50, 138, 84, 142),
  (0.66, 112, 96, 166),
  (0.83, 72, 107, 178),
  (1.00, 44, 110, 180),
)
#let grad-col(t) = {
  for i in range(0, stops.len() - 1) {
    let s0 = stops.at(i)
    let s1 = stops.at(i + 1)
    if t <= s1.at(0) {
      let f = calc.max(0.0, calc.min(1.0, (t - s0.at(0)) / (s1.at(0) - s0.at(0))))
      return rgb(
        int(calc.round(s0.at(1) + (s1.at(1) - s0.at(1)) * f)),
        int(calc.round(s0.at(2) + (s1.at(2) - s0.at(2)) * f)),
        int(calc.round(s0.at(3) + (s1.at(3) - s0.at(3)) * f)),
      )
    }
  }
  rgb(stops.at(-1).at(1), stops.at(-1).at(2), stops.at(-1).at(3))
}

#context canvas({
  draw.rect((0pt, 0pt), (12.0cm, -18.56cm), fill: white, stroke: none)

  // 渐变楔形：xL→xR，中心线 yc，右端最大半高 hmax（按 t^0.85 渐宽）
  let wedge(xL, xR, yc, hmax) = {
    let x = xL
    while x < xR {
      let t = (x - xL) / (xR - xL)
      let h = hmax * calc.pow(t, 0.85)
      draw.rect(P(x, yc - h), P(x + 3, yc + h), fill: grad-col(t), stroke: none)
      x += 3
    }
  }

  // 黑点 + 引线
  let dot(x, y) = draw.circle(P(x, y), radius: 5 * u, fill: rgb(20, 18, 20), stroke: none)
  let lead(x0, y0, x1, y1) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: rgb(20, 18, 20), thickness: 0.8pt))
    dot(x1, y1)
  }
  // 两行居中标签
  let L2(x, y1, y2, a, b) = {
    T(x, y1, a, size: 8.2pt)
    T(x, y2, b, size: 8.2pt)
  }
  // 面板字母（大号粗体）
  let panel_letter(x, y, ch) = T(x, y, ch, size: 21pt)
  // 渐变两端特征词
  let side(y, left, right) = {
    TC(100, y, left, size: 11pt, fill: rgb(196, 104, 104))
    TC(1165, y, right, size: 11pt, fill: rgb(54, 117, 179))
  }

  // ======================= 面板 a =======================
  panel_letter(27, 47, [a])
  wedge(212, 1118, 128.5, 28.5)
  side(196, [短], [长])
  // 顶部标签
  T(214, 40, [沙漠], size: 8.2pt)
  L2(438, 22, 57, [极地], [淡水])
  L2(646, 22, 57, [极地], [海洋])
  L2(878, 22, 57, [地下], [系统])
  L2(1119, 22, 57, [热液], [喷口])
  // 底部标签
  L2(513, 201, 237, [高盐], [湖泊])
  L2(736, 201, 237, [潮间带], [系统])
  L2(989, 201, 237, [深海], [])
  // 引线
  lead(224, 72, 211, 129)      // Desert
  lead(462, 72, 477, 126)      // Polar freshwaters
  lead(672, 86, 878, 129)      // Polar marine（长斜线）
  lead(895, 78, 889, 128)      // Subsurface systems
  lead(1042, 80, 1094, 128)    // Hydrothermal vents
  lead(589, 182, 677, 134)     // Hypersaline lakes
  lead(696, 180, 677, 134)     // Intertidal systems
  lead(987, 186, 987, 130)     // Deep Sea

  // 标题
  L2(663, 326, 377, [寄生虫传播], [窗口长度])

  // ======================= 面板 b =======================
  panel_letter(30, 566, [b])
  wedge(207, 1094, 656.5, 27.5)
  side(715, [低], [高])
  T(205, 588, [沙漠], size: 8.2pt)
  L2(425, 548, 585, [极地], [淡水])
  L2(642, 548, 585, [极地], [海洋])
  L2(865, 548, 585, [地下], [系统])
  L2(1092, 548, 585, [热液], [喷口])
  L2(327, 735, 772, [潮间带], [系统])
  L2(716, 735, 772, [高盐], [湖泊])
  L2(922, 735, 772, [深海], [])
  lead(207, 608, 199, 656)     // Desert
  lead(375, 612, 357, 655)     // Polar freshwaters
  lead(657, 608, 676, 655)     // Polar marine
  lead(820, 610, 950, 657)     // Subsurface systems
  lead(1093, 605, 1093, 655)   // Hydrothermal vents
  lead(295, 705, 199, 656)     // Intertidal systems
  lead(785, 707, 826, 659)     // Hypersaline lakes
  lead(945, 710, 980, 659)     // Deep Sea
  L2(663, 870, 916, [非生物因子的], [时间稳定性])

  // ======================= 面板 c =======================
  panel_letter(25, 1142, [c])
  wedge(205, 1098, 1211.5, 27.5)
  side(1284, [低], [高])
  L2(196, 1097, 1134, [深海], [])
  L2(391, 1097, 1134, [极地], [海洋])
  L2(626, 1097, 1134, [极地], [淡水])
  L2(865, 1097, 1134, [地下], [系统])
  L2(1093, 1097, 1134, [热液], [喷口])
  L2(633, 1295, 1332, [高盐], [湖泊])
  L2(867, 1295, 1332, [潮间带], [系统])
  T(1034, 1295, [沙漠], size: 8.2pt)
  lead(204, 1178, 197, 1211)   // Deep Sea
  lead(448, 1152, 585, 1212)   // Polar marine
  lead(642, 1155, 680, 1212)   // Polar freshwaters
  lead(870, 1160, 913, 1214)   // Subsurface systems
  lead(1091, 1160, 1095, 1214) // Hydrothermal vents
  lead(770, 1265, 901, 1214)   // Hypersaline lakes
  lead(847, 1262, 901, 1214)   // Intertidal systems
  lead(993, 1265, 983, 1214)   // Desert
  T(666, 1428, [宿主密度], size: 10pt)

  // ======================= 面板 d =======================
  panel_letter(27, 1653, [d])
  wedge(210, 1098, 1701, 31)
  side(1772, [小], [大])
  T(203, 1626, [沙漠], size: 8.2pt)
  L2(357, 1598, 1635, [地下], [系统#super[1]])
  L2(599, 1598, 1635, [极地], [淡水])
  L2(838, 1598, 1635, [极地], [海洋])
  L2(1139, 1598, 1635, [深海], [])
  L2(324, 1772, 1809, [热液], [喷口])
  L2(580, 1772, 1809, [高盐], [湖泊])
  L2(785, 1772, 1809, [潮间带], [系统])
  lead(220, 1658, 209, 1701)   // Desert
  lead(367, 1650, 444, 1697)   // Subsurface systems¹
  lead(522, 1650, 495, 1698)   // Polar freshwaters
  lead(825, 1655, 846, 1699)   // Polar marine
  lead(1119, 1660, 1100, 1698) // Deep Sea
  lead(272, 1742, 209, 1701)   // Hydrothermal vents
  lead(518, 1745, 505, 1701)   // Hypersaline lakes
  lead(735, 1742, 607, 1701)   // Intertidal systems
  T(667, 1913, [生境大小], size: 10pt)
})
