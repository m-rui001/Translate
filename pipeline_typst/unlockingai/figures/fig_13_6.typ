// =====================================================================
// 图 13.6  六种编排交通场景：(a) 左转 (b) 右转 (c) 环岛
//           (d) 高速合流 (e) 高速行驶 (f) 高速分流
// 原图：fig_13_6.png（1022×252 px）。道路/车辆均用矢量基本图形重绘，
// 彩色小车为简化的俯视车辆。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1022
#let H = 252
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let road = rgb("#8f9499")
#let edge = rgb("#e9a0a0")
#let lane-col = rgb("#c9ccd0")

// 小车：朝上或朝右的简化顶视图
#let car(cx, cy, col, vertical: false, s: 1) = {
  let w = 8 * s; let h = 15 * s
  if not vertical { (w, h) = (h, w) }
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: col, stroke: 0.5pt + luma(60), radius: 2pt)
  if vertical {
    draw.rect(P(cx - w * 0.28, cy - h * 0.28), P(cx + w * 0.28, cy - h * 0.04), fill: rgb("#d9e6f2"), stroke: none, radius: 1pt)
    draw.rect(P(cx - w * 0.28, cy + h * 0.08), P(cx + w * 0.28, cy + h * 0.3), fill: rgb("#d9e6f2"), stroke: none, radius: 1pt)
  } else {
    draw.rect(P(cx - w * 0.28, cy - h * 0.28), P(cx - w * 0.04, cy + h * 0.28), fill: rgb("#d9e6f2"), stroke: none, radius: 1pt)
    draw.rect(P(cx + w * 0.08, cy - h * 0.28), P(cx + w * 0.3, cy + h * 0.28), fill: rgb("#d9e6f2"), stroke: none, radius: 1pt)
  }
}

// 水平道路（宽 h），含白色虚线
#let hroad(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: road, stroke: none)
  let ym = (y1 + y2) / 2
  for k in range(int((x2 - x1) / 18)) {
    draw.line(P(x1 + 6 + k * 18, ym), P(x1 + 14 + k * 18, ym), stroke: 1.5pt + white)
  }
}
// 垂直道路（宽 w）
#let vroad(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: road, stroke: none)
  let xm = (x1 + x2) / 2
  for k in range(int((y2 - y1) / 18)) {
    draw.line(P(xm, y1 + 6 + k * 18), P(xm, y1 + 14 + k * 18), stroke: 1.5pt + white)
  }
}

#canvas({
  draw.rect(P(0, 0), P(1022, 252), fill: white, stroke: none)
  // ---------- (a) 左转 ----------
  hroad(6, 92, 258, 162)
  vroad(112, 4, 154, 246)
  // 红色路缘
  draw.rect(P(6, 88), P(112, 92), fill: edge, stroke: none); draw.rect(P(154, 88), P(258, 92), fill: edge, stroke: none)
  draw.rect(P(6, 162), P(112, 166), fill: edge, stroke: none); draw.rect(P(154, 162), P(258, 166), fill: edge, stroke: none)
  draw.rect(P(108, 4), P(112, 92), fill: edge, stroke: none); draw.rect(P(154, 4), P(158, 92), fill: edge, stroke: none)
  draw.rect(P(108, 162), P(112, 246), fill: edge, stroke: none); draw.rect(P(154, 162), P(158, 246), fill: edge, stroke: none)
  // 左转绿色路径弧
  draw.line(P(214, 128), P(180, 128), P(150, 116), P(133, 86), stroke: 1.6pt + rgb("#5aa84f"))
  draw.line(P(160, 196), P(125, 196), P(96, 184), P(74, 154), stroke: 1.6pt + rgb("#5aa84f"))
  car(206, 110, rgb("#d95fa0"), vertical: false, s: 0.8)
  car(130, 62, rgb("#c22e2e"), vertical: true, s: 0.8)
  car(130, 196, rgb("#e0a020"), vertical: true, s: 0.8)
  car(214, 144, rgb("#7a3fa0"), vertical: false, s: 0.8)
  car(72, 144, rgb("#b33a3a"), vertical: false, s: 0.8)
  car(130, 222, rgb("#d0c030"), vertical: true, s: 0.8)
  draw.content(P(132, 242), text(size: 9pt)[（a）左转], anchor: "center")
  // ---------- (b) 右转 ----------
  hroad(272, 92, 532, 162)
  vroad(384, 4, 426, 246)
  draw.line(P(290, 128), P(340, 128), P(380, 140), P(416, 166), stroke: 1.6pt + rgb("#5aa84f"))
  car(360, 112, rgb("#7a5fb0"), vertical: false, s: 0.8)
  car(450, 112, rgb("#d95fa0"), vertical: true, s: 0.8)
  car(410, 62, rgb("#3a9a5a"), vertical: false, s: 0.8)
  car(412, 128, rgb("#5a9fd0"), vertical: false, s: 0.8)
  car(490, 144, rgb("#c8c030"), vertical: false, s: 0.8)
  car(410, 190, rgb("#e0a020"), vertical: true, s: 0.8)
  car(410, 226, rgb("#c22e2e"), vertical: true, s: 0.8)
  draw.content(P(402, 242), text(size: 9pt)[（b）右转], anchor: "center")
  // ---------- (c) 环岛 ----------
  let cx = 652; let cy = 108
  draw.circle(P(cx, cy), radius: 78 * u, fill: road, stroke: none)
  draw.circle(P(cx, cy), radius: 38 * u, fill: white, stroke: 0.8pt + luma(120))
  hroad(552, 92, 764, 124); hroad(552, 158, 764, 190)
  vroad(616, 8, 648, 60); vroad(670, 8, 702, 60)
  vroad(616, 180, 648, 236); vroad(670, 180, 702, 236)
  // 环绕虚线
  for k in range(16) {
    let a0 = k * calc.pi / 8
    let a1 = a0 + 0.18
    draw.line(P(cx + 58 * calc.cos(a0), cy + 58 * calc.sin(a0)), P(cx + 58 * calc.cos(a1), cy + 58 * calc.sin(a1)), stroke: 1.2pt + white)
  }
  // 绿色出环路径
  draw.line(P(650, 160), P(676, 168), P(710, 150), stroke: 1.6pt + rgb("#5aa84f"))
  car(688, 42, rgb("#5a9a3a"), vertical: true, s: 0.75)
  car(704, 84, rgb("#c22e2e"), vertical: true, s: 0.75)
  car(646, 92, rgb("#c22e2e"), vertical: true, s: 0.75)
  car(618, 108, rgb("#c22e2e"), vertical: false, s: 0.75)
  car(684, 106, rgb("#c22e2e"), vertical: true, s: 0.75)
  car(722, 104, rgb("#d0c030"), vertical: true, s: 0.75)
  car(600, 132, rgb("#7a5fb0"), vertical: false, s: 0.75)
  car(596, 174, rgb("#e0a020"), vertical: false, s: 0.75)
  car(650, 202, rgb("#7a5fb0"), vertical: true, s: 0.75)
  draw.content(P(652, 242), text(size: 9pt)[（c）环岛], anchor: "center")
  // ---------- (d) 合流 ----------
  let xr = 780
  // 主线两车道
  draw.rect(P(xr, 14), P(1018, 42), fill: road, stroke: none)
  draw.rect(P(xr, 46), P(1018, 74), fill: road, stroke: none)
  draw.line(P(xr, 44), P(1018, 44), stroke: 0.8pt + white)
  // 汇入匝道（弯）
  draw.line(P(xr, 74), P(xr + 90, 74), P(xr + 150, 44), P(xr + 200, 44), stroke: 18pt + road)
  draw.line(P(xr, 74), P(xr + 90, 74), P(xr + 150, 44), stroke: 0.8pt + white)
  car(905, 30, rgb("#c22e2e"), s: 0.7)
  car(975, 30, rgb("#c22e2e"), s: 0.7)
  car(830, 58, rgb("#5a9a3a"), s: 0.7)
  car(960, 58, rgb("#c22e2e"), s: 0.7)
  draw.content(P(905, 92), text(size: 9pt)[（d）高速汇入], anchor: "center")
  // ---------- (e) 高速行驶 ----------
  draw.rect(P(780, 102), P(1018, 130), fill: road, stroke: none)
  draw.rect(P(780, 134), P(1018, 162), fill: road, stroke: none)
  draw.line(P(780, 132), P(1018, 132), stroke: 0.8pt + white)
  for (x, y, col) in ((820, 116, rgb("#c22e2e")), (880, 116, rgb("#c22e2e")), (955, 146, rgb("#c22e2e")), (1010, 116, rgb("#c22e2e")), (905, 146, rgb("#5a9a3a")), (985, 146, rgb("#7a5fb0"))) {
    car(x, y, col, s: 0.7)
  }
  draw.content(P(900, 176), text(size: 9pt)[（e）高速行驶], anchor: "center")
  // ---------- (f) 分流 ----------
  draw.rect(P(780, 196), P(1018, 224), fill: road, stroke: none)
  draw.rect(P(780, 228), P(1018, 246), fill: road, stroke: none)
  draw.line(P(780, 226), P(1018, 226), stroke: 0.8pt + white)
  draw.line(P(1018, 196), P(950, 196), P(910, 224), P(840, 244), stroke: 18pt + road)
  draw.line(P(1018, 224), P(950, 224), P(910, 236), stroke: 0.8pt + white)
  for (x, y, col) in ((850, 210, rgb("#c22e2e")), (920, 200, rgb("#c22e2e")), (990, 210, rgb("#c22e2e")), (820, 238, rgb("#5a9a3a")), (900, 238, rgb("#c22e2e"))) {
    car(x, y, col, s: 0.7)
  }
  draw.content(P(900, 242), text(size: 9pt)[（f）高速分流], anchor: "center")
})
