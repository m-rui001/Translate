// 图 K.25 ESD 落地设备测试装置（IEC 61000-4-2，透视示意）
// CeTZ 手绘：接地参考平面、绝缘支座、落地 EUT、水平/垂直耦合平面与 ESD 发生器。
#import "./_kit.typ": *

#fig(576, 659, 12, u => {
  let bl = rgb("#1f5fa8")
  // 接地参考平面
  draw.line(P(u, 25, 590), P(u, 95, 540), P(u, 560, 540), P(u, 530, 605), close: true, stroke: 1.4pt + rgb("#333333"), fill: rgb("#ededed"))
  // 绝缘支座
  rect(u, 150, 480, 470, 505, fill: rgb("#efefef"), stroke: 1pt + rgb("#555555"))
  // EUT 落地机柜（蓝色）
  let box(x, y, w, h, dx, dy, name, col) = {
    draw.line(P(u, x, y), P(u, x + w, y), P(u, x + w, y + h), P(u, x, y + h), close: true, stroke: 1.5pt + col, fill: white)
    draw.line(P(u, x, y), P(u, x + dx, y - dy), P(u, x + w + dx, y - dy), P(u, x + w, y), stroke: 1.3pt + col)
    draw.line(P(u, x + w, y), P(u, x + w + dx, y - dy), P(u, x + w + dx, y + h - dy), P(u, x + w, y + h), stroke: 1.3pt + col)
    txt(u, x + w / 2, y + h / 2, name, size: 9pt, fill: col)
  }
  box(245, 215, 120, 150, 22, 18, [EUT], bl)
  box(390, 190, 80, 80, 16, 14, [AE], rgb("#333333"))
  // 水平耦合平面 HCP
  draw.line(P(u, 150, 400), P(u, 215, 365), P(u, 500, 365), P(u, 520, 410), close: true, stroke: 1pt + rgb("#555555"), fill: rgb("#d8d8d8"))
  txt(u, 330, 386, [HCP], size: 8pt)
  // 垂直耦合平面 VCP（左侧竖板）
  draw.line(P(u, 80, 150), P(u, 112, 165), P(u, 112, 390), P(u, 80, 375), close: true, stroke: 1pt + rgb("#555555"), fill: rgb("#d8d8d8"))
  txt(u, 96, 275, [VCP], size: 8pt)
  // 电缆
  curve(u, ((365, 400), (410, 430), (430, 300), (430, 270)), stroke: 1.6pt + black)
  // ESD 发生器
  draw.line(P(u, 190, 170), P(u, 255, 235), stroke: 2.2pt + rgb("#444444"))
  circ(u, 190, 170, 11, fill: rgb("#dddddd"), stroke: 1.2pt + rgb("#444444"))
  txt(u, 145, 125, [静电放电模拟器], size: 9pt)
  txt(u, 260, 170, [直接放电], size: 8pt, anchor: "left")
  draw.line(P(u, 205, 285), P(u, 225, 360), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(u, 140, 290, [间接排放], size: 8pt, anchor: "left")
  txt(u, 250, 515, [绝缘支架], size: 8pt)
  txt(u, 100, 610, [接地参考平面 (GRP)], size: 8pt, anchor: "left")
  draw.line(P(u, 450, 595), P(u, 470, 565), stroke: 0.8pt + ink)
  txt(u, 317, 22, [适用于落地式 EUT 的 IEC 61000-4-2 ESD 测试装置], size: 10pt)
})
