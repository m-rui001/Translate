// 图 K.24 ESD 桌面设备测试装置（IEC 61000-4-2，透视示意）
// CeTZ 手绘：接地参考平面、绝缘桌、水平/垂直耦合平面、EUT 与 AE、ESD 发生器及直接/间接放电标注。
#import "./_kit.typ": *

#fig(635, 669, 12.5, u => {
  let bl = rgb("#1f5fa8")
  // 接地参考平面（地板大平行四边形）
  let floor = ((40, 610), (110, 560), (620, 560), (590, 630))
  draw.line(..floor.map(p => P(u, p.at(0), p.at(1))), close: true, stroke: 1.4pt + rgb("#333333"), fill: rgb("#ededed"))
  // 绝缘桌（上平面 + 桌腿）
  let top = ((140, 330), (215, 285), (555, 285), (580, 335))
  draw.line(..top.map(p => P(u, p.at(0), p.at(1))), close: true, stroke: 1.2pt + rgb("#333333"), fill: rgb("#f5f5f5"))
  draw.line(P(u, 160, 330), P(u, 160, 560), stroke: 1.2pt + rgb("#333333"))
  draw.line(P(u, 560, 330), P(u, 560, 560), stroke: 1.2pt + rgb("#333333"))
  // 水平耦合平面 HCP（桌面下金属板）
  let hcp = ((175, 370), (235, 340), (545, 340), (570, 380))
  draw.line(..hcp.map(p => P(u, p.at(0), p.at(1))), close: true, stroke: 1.1pt + rgb("#555555"), fill: rgb("#d8d8d8"))
  txt(u, 360, 360, [HCP], size: 8pt)
  // 垂直耦合平面 VCP（右侧竖直金属板）
  let vcp = ((575, 200), (610, 215), (610, 410), (575, 395))
  draw.line(..vcp.map(p => P(u, p.at(0), p.at(1))), close: true, stroke: 1.1pt + rgb("#555555"), fill: rgb("#d8d8d8"))
  txt(u, 592, 300, [VCP], size: 8pt)
  // EUT（蓝色箱体）
  let box(x, y, w, h, dx, dy, name, col) = {
    draw.line(P(u, x, y), P(u, x + w, y), P(u, x + w, y + h), P(u, x, y + h), close: true, stroke: 1.4pt + col, fill: white)
    draw.line(P(u, x, y), P(u, x + dx, y - dy), P(u, x + w + dx, y - dy), P(u, x + w, y), stroke: 1.2pt + col)
    draw.line(P(u, x + w, y), P(u, x + w + dx, y - dy), P(u, x + w + dx, y + h - dy), P(u, x + w, y + h), stroke: 1.2pt + col)
    txt(u, x + w / 2, y + h / 2, name, size: 9pt, fill: col)
  }
  box(250, 200, 110, 90, 18, 16, [EUT], bl)
  box(400, 215, 90, 70, 16, 14, [AE], rgb("#333333"))
  // 电缆
  curve(u, ((390, 282), (420, 310), (450, 330), (500, 320)), stroke: 1.6pt + black)
  // ESD 发生器（圆筒 + 枪头）
  draw.line(P(u, 160, 150), P(u, 245, 245), stroke: 2.2pt + rgb("#444444"))
  circ(u, 160, 150, 11, fill: rgb("#dddddd"), stroke: 1.2pt + rgb("#444444"))
  txt(u, 120, 120, [ESD], size: 9pt)
  txt(u, 120, 133, [模拟器], size: 9pt)
  // 直接放电（指向 EUT）
  draw.line(P(u, 250, 250), P(u, 278, 224), stroke: 1.2pt + ink, mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(u, 180, 195, [直接放电], size: 8pt, anchor: "left")
  // 间接放电（指向 HCP/VCP）
  draw.line(P(u, 200, 270), P(u, 230, 355), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(u, 105, 395, [间接], size: 8pt, anchor: "left")
  txt(u, 105, 407, [放电], size: 8pt, anchor: "left")
  // 绝缘支座
  txt(u, 165, 545, [绝缘支架], size: 8pt)
  draw.line(P(u, 180, 530), P(u, 175, 360), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
  // 接地参考平面标签与接地线
  txt(u, 90, 600, [接地参考平面 (GRP)], size: 8pt, anchor: "left")
  draw.line(P(u, 580, 585), P(u, 600, 555), stroke: 0.8pt + ink)
  draw.line(P(u, 592, 555), P(u, 608, 555), stroke: 0.8pt + ink)
  draw.line(P(u, 595, 561), P(u, 605, 561), stroke: 0.8pt + ink)
  // 耦合平面标签
  txt(u, 320, 430, [水平耦合面（HCP）], size: 8pt)
  draw.line(P(u, 390, 420), P(u, 420, 380), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(u, 505, 425, [垂直耦合平面], size: 8pt, anchor: "left")
  txt(u, 505, 437, [（VCP）], size: 8pt, anchor: "left")
  draw.line(P(u, 560, 420), P(u, 588, 390), stroke: 0.7pt + ink, mark: (end: "stealth", scale: 0.35, fill: ink))
  // 顶部说明
  txt(u, 317, 25, [适用于台式 EUT 的 IEC 61000-4-2 ESD 测试装置], size: 10pt)
})
