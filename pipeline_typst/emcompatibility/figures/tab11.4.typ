// 表 11.4 导体、电阻器、电容器、电感器、铁氧体磁珠和共模扼流圈的高频响应汇总
// 全部用 CeTZ 手绘：表格线、低频/高频等效电路、右侧频率响应曲线，均为纯矢量。
#import "./_kit.typ": *

#fig(623, 690, 14.5, u => {
  let col = (2, 143, 255, 474, 621)
  let hy = 76
  let ry = (78, 165, 252, 339, 426, 513, 600, 688)
  let sc = rgb("#222222")
  let hdr = rgb("#d9d9d9")
  // 单元格矩形
  let cell(x0, y0, x1, y1, fill: white) = rect(u, x0, y0, x1, y1, fill: fill, stroke: 0.7pt + sc)
  let lab(x, y, body, size: 7.2pt, fill: ink, weight: "regular") = txt(u, x, y, body, size: size, fill: fill, weight: weight)
  // 电阻：白底黑框，中心标签
  let res(x, y, w: 34, h: 12, label: "R", size: 5.8pt) = {
    rect(u, x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: white, stroke: 0.9pt + sc)
    lab(x, y, label, size: size)
  }
  // 电感：黑底白字
  let ind(x, y, w: 34, h: 12, label: "L", size: 5.8pt) = {
    rect(u, x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: rgb("#111111"), stroke: 0.9pt + sc)
    lab(x, y, label, size: size, fill: white)
  }
  // 电容（竖直两板）：x,y 为交点中心
  let capv(x, y, label, dy: 12, size: 5.8pt) = {
    ln(u, (x - 3, y - dy / 2), (x - 3, y + dy / 2), stroke: 1.1pt + sc)
    ln(u, (x + 3, y - dy / 2), (x + 3, y + dy / 2), stroke: 1.1pt + sc)
    if label != none { lab(x + 2, y - dy / 2 - 6, label, size: size) }
  }
  let wire(a, b) = ln(u, a, b, stroke: 0.9pt + sc)
  let poly(pts) = for i in range(pts.len() - 1) { wire((pts.at(i), pts.at(i + 1))) }
  let node(x, y) = circ(u, x, y, 2.2, fill: sc)
  // 响应图坐标轴（统一位置）
  let rax(y0) = {
    let ax = 497.0
    let bx = 614.0
    let ya = y0 + 34.0
    let yt = y0 - 34.0
    draw.line(P(u, ax, ya), P(u, ax, yt), stroke: 0.9pt + sc, mark: (end: "stealth", scale: 0.45, fill: sc))
    draw.line(P(u, ax, ya), P(u, bx, ya), stroke: 0.9pt + sc, mark: (end: "stealth", scale: 0.45, fill: sc))
    lab(ax + 2, yt + 3, [|Z|/Ω], size: 6.2pt)
    lab(bx + 18, ya, [频率/赫兹], size: 6.2pt)
  }

  // ---------- 表头与网格 ----------
  cell(col.at(0), 2, col.at(4), hy, fill: hdr)
  for i in range(4) { ln(u, (col.at(i), 2), (col.at(i), 688), stroke: 0.7pt + sc) }
  for i in range(4) { if i > 0 { ln(u, (col.at(i), 2), (col.at(i), 688), stroke: 0.7pt + sc) } }
  ln(u, (col.at(4), 2), (col.at(4), 688), stroke: 0.7pt + sc)
  for y in ry { ln(u, (2, y), (621, y), stroke: 0.7pt + sc) }
  lab(70, 36, [设备], size: 7.5pt, weight: "bold")
  lab(199, 22, [低频], size: 7.2pt, weight: "bold")
  lab(199, 50, [（例如小于 10 kHz）], size: 7pt)
  lab(365, 22, [高频], size: 7.2pt, weight: "bold")
  lab(365, 50, [（例如大于 10 MHz）], size: 7pt)
  lab(548, 36, [频率响应], size: 7.2pt, weight: "bold")

  // ---------- 第 1 行：单导体 / 单根导线 ----------
  lab(70, 122, [单导体\单线], size: 7.2pt)
  // 低频：R
  wire((158, 122), (170, 122)); res(187, 122); wire((204, 122), (240, 122))
  // 高频：R + L
  wire((265, 122), (292, 122)); res(309, 122); wire((326, 122), (345, 122)); ind(362, 122); wire((379, 122), (405, 122))
  rax(124)
  // 响应：平坦后三个谐振峰
  curve(u, ((500, 143), (520, 143), (532, 143), (543, 143), (548, 122), (553, 120), (559, 134), (566, 124), (573, 135), (580, 125), (590, 135)), stroke: 1.1pt + sc)

  // ---------- 第 2 行：Resistor ----------
  lab(70, 209, [电阻器], size: 7.2pt)
  wire((158, 209), (170, 209)); res(187, 209); wire((204, 209), (240, 209))
  // 高频：上下两路并联
  node(283, 209); wire((283, 209), (283, 183)); wire((283, 183), (356, 183))
  capv(352, 183, "C_p", dy: 12)
  wire((362, 183), (441, 183)); wire((441, 183), (441, 209)); node(441, 209)
  wire((265, 209), (283, 209)); wire((283, 209), (301, 209)); res(318, 209); wire((335, 209), (354, 209)); ind(371, 209); wire((388, 209), (441, 209)); wire((441, 209), (458, 209))
  rax(211)
  // 响应：平坦后虚线凸起、实线下降
  curve(u, ((500, 211), (535, 211), (548, 213), (560, 225), (575, 236), (595, 240), (606, 238)), stroke: 1.1pt + sc)
  draw.line(P(u, 542, 211), P(u, 552, 199), P(u, 566, 198), P(u, 585, 215), P(u, 600, 226), stroke: (paint: sc, thickness: 0.9pt, dash: (3pt, 2.5pt)))

  // ---------- 第 3 行：Capacitor ----------
  lab(70, 296, [电容器], size: 7.2pt)
  wire((168, 296), (184, 296)); capv(187, 296, "C", dy: 22); wire((190, 296), (240, 296))
  // 高频：R_s 串联，C 与 R_p 并联，再串 L_s
  wire((265, 296), (280, 296)); res(297, 296, w: 30, label: "R_s", size: 5.5pt); wire((314, 296), (325, 296)); node(325, 296)
  wire((325, 296), (325, 272)); wire((325, 272), (337, 272)); res(359, 272, label: "R_p", size: 5.5pt); wire((381, 272), (398, 272)); wire((398, 272), (398, 296)); node(398, 296)
  wire((325, 296), (345, 296)); capv(353, 296, "C", dy: 20); wire((360, 296), (398, 296)); wire((398, 296), (412, 296))
  ind(429, 296, w: 32, label: "L_s", size: 5.5pt); wire((446, 296), (462, 296))
  rax(298)
  // 响应：下降后谷底再上升
  curve(u, ((503, 262), (520, 276), (535, 292), (547, 306), (555, 308), (565, 300), (578, 288)), stroke: 1.1pt + sc)

  // ---------- 第 4 行：Inductor ----------
  lab(70, 383, [电感器], size: 7.2pt)
  wire((158, 383), (170, 383)); ind(187, 383); wire((204, 383), (240, 383))
  // 高频：上支路 C_p，中间 R_p + L，下支路 R_s
  node(278, 383); wire((265, 383), (278, 383)); wire((278, 383), (278, 348)); wire((278, 348), (353, 348))
  capv(353, 348, "C_p", dy: 12); wire((358, 348), (438, 348)); wire((438, 348), (438, 383)); node(438, 383)
  wire((278, 383), (295, 383)); res(315, 383, label: "R_p", size: 5.5pt); wire((335, 383), (351, 383)); ind(373, 383, label: "L", size: 6pt); wire((391, 383), (438, 383))
  wire((438, 383), (452, 383)); wire((438, 383), (438, 417)); wire((438, 417), (380, 417)); res(360, 417, label: "R_s", size: 5.5pt); wire((340, 417), (278, 417)); wire((278, 417), (278, 383)); wire((278, 383), (265, 383))
  rax(385)
  // 响应：谐振尖峰
  curve(u, ((505, 410), (520, 393), (534, 374), (546, 358), (552, 354), (558, 360), (570, 378), (585, 397)), stroke: 1.1pt + sc)

  // ---------- 第 5 行：Chip Ferrite Beads ----------
  lab(70, 470, [片式\铁氧体磁珠], size: 7.2pt)
  wire((158, 470), (170, 470)); ind(187, 470); wire((204, 470), (240, 470))
  // 高频：R_DC 串入，L 与 C_p、R_AC 并联
  wire((265, 470), (288, 470)); res(307, 470, w: 32, label: "R_DC", size: 5.2pt); wire((323, 470), (345, 470)); node(345, 470)
  wire((345, 470), (345, 435)); wire((345, 435), (372, 435)); capv(375, 435, "C_p", dy: 12); wire((380, 435), (410, 435)); wire((410, 435), (410, 470)); node(410, 470)
  wire((345, 470), (362, 470)); ind(381, 470, w: 34, label: "L", size: 6pt); wire((399, 470), (410, 470))
  wire((410, 470), (424, 470)); wire((410, 470), (410, 505)); wire((410, 505), (399, 505)); res(382, 505, w: 30, label: "R_AC", size: 5.2pt); wire((367, 505), (345, 505)); wire((345, 505), (345, 470)); wire((410, 470), (462, 470))
  rax(472)
  // 响应：上升后下降
  curve(u, ((506, 489), (525, 474), (545, 458), (560, 452), (572, 456), (585, 466), (597, 479)), stroke: 1.1pt + sc)

  // ---------- 第 6 行：Cable Mount Ferrite Beads ----------
  lab(70, 557, [电缆安装\铁氧体磁珠], size: 7.2pt)
  wire((158, 557), (170, 557)); ind(187, 557); wire((204, 557), (240, 557))
  wire((265, 557), (285, 557)); res(308, 557); wire((326, 557), (345, 557)); ind(365, 557); wire((382, 557), (405, 557))
  rax(559)
  // 响应：上升趋缓
  curve(u, ((509, 581), (526, 566), (545, 552), (563, 542), (581, 538), (600, 541)), stroke: 1.1pt + sc)

  // ---------- 第 7 行：Common-Mode Chokes ----------
  lab(70, 644, [共模\扼流圈], size: 7.2pt)
  // 低频：两个耦合电感
  wire((158, 632), (170, 632)); ind(187, 632); wire((204, 632), (240, 632))
  wire((158, 657), (170, 657)); ind(187, 657); wire((204, 657), (240, 657))
  // 高频：两线四端网络
  let xL = 300.0
  let xR = 438.0
  // 输入/输出引线
  wire((265, 632), (xL, 632)); wire((265, 657), (xL, 657))
  wire((xR, 632), (462, 632)); wire((xR, 657), (462, 657))
  // 左/右竖线
  wire((xL, 610), (xL, 678)); wire((xR, 610), (xR, 678))
  // 上支路（线 1）
  wire((xL, 632), (xL, 610)); wire((xL, 610), (365, 610)); capv(368, 610, "C_{p1}", dy: 10, size: 4.4pt); wire((373, 610), (xR, 610)); wire((xR, 610), (xR, 632))
  // 线 1：R_s1 / L_1 || M_1
  wire((xL, 632), (310, 632)); res(328, 632, w: 28, label: "R_{s1}", size: 4.4pt); wire((342, 632), (352, 632)); ind(370, 632, w: 28, label: "L_1", size: 4.8pt); wire((384, 632), (398, 632)); ind(417, 632, w: 28, label: "M_1", size: 4.8pt); wire((431, 632), (xR, 632))
  // 线 2：R_s2 / L_2 || M_2
  wire((xL, 657), (310, 657)); res(328, 657, w: 28, label: "R_{s2}", size: 4.4pt); wire((342, 657), (352, 657)); ind(370, 657, w: 28, label: "L_2", size: 4.8pt); wire((384, 657), (398, 657)); ind(417, 657, w: 28, label: "M_2", size: 4.8pt); wire((431, 657), (xR, 657))
  // 中间耦合电容 C_12 与 C_g2
  draw.line(P(u, 286, 632), P(u, 286, 657), stroke: 0.9pt + sc)
  rect(u, 282, 641, 290, 648, fill: rgb("#888888"), stroke: none)
  lab(270, 644, "C_{12}", size: 4.4pt)
  // C_g2（右侧中点竖板）
  ln(u, (xR - 3, 638), (xR - 3, 650), stroke: 1pt + sc)
  ln(u, (xR + 3, 638), (xR + 3, 650), stroke: 1pt + sc)
  wire((xR, 644), (455, 644))
  lab(453, 636, "C_{g2}", size: 4.4pt)
  // 下方支路 R_p2 与底边 C_p2
  wire((xL, 657), (xL, 678)); wire((xL, 678), (365, 678)); capv(368, 678, "C_{p2}", dy: 10, size: 4.4pt); wire((373, 678), (xR, 678)); wire((xR, 678), (xR, 657))
  // 上/下支路 R_p1、R_p2 交叉连接
  wire((xL, 620), (350, 620)); res(368, 620, w: 34, label: "R_{p1}", size: 4.4pt); wire((385, 620), (xR, 620))
  wire((xL, 668), (350, 668)); res(368, 668, w: 34, label: "R_{p2}", size: 4.4pt); wire((385, 668), (xR, 668))
  rax(646)
  // 响应：共模（实线上升）与差模（虚线先升后缓）
  curve(u, ((507, 668), (530, 650), (555, 632), (578, 622), (600, 616)), stroke: 1.1pt + sc)
  draw.line(P(u, 530, 664), P(u, 555, 652), P(u, 580, 642), P(u, 600, 632), stroke: (paint: sc, thickness: 0.9pt, dash: (3pt, 2.5pt)))
  lab(566, 611, "共模", size: 5.2pt)
  lab(566, 643, "差模", size: 5.2pt)
})
