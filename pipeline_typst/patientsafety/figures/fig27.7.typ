// =====================================================================
// 图 27.7 —— “Between the Flags”干预中的患者恶化滑坡（The Slippery Slope）
// 原图：fig27.7.png（1241×850 px）
// 坐标轴（Patient Condition–Time）；红色 S 形恶化曲线，末端指向 Death；
// Prevention（白）、Clinical Review（黄）、Rapid Response（红）、
// Advance Life Support（黑）四个阶段箭头；红色虚线指向 Usual Residence/
// Rehabilitation，深蓝虚线指向 High care unit/facility；底部为原图注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1241
#let PH = 850
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb("#c00000")
#let c-dblue = rgb("#1f3864")

// 粗箭头（垂直向下）：body 矩形 + 箭头三角；带描边或纯色
#let down-arrow(cx, y1, y2, w, fill: white, stroke: none) = {
  let sw = w * 0.42
  let hh = (y2 - y1) * 0.30
  let path = (
    P(cx - sw, y1), P(cx + sw, y1), P(cx + sw, y2 - hh), P(cx + w, y2 - hh),
    P(cx, y2), P(cx - w, y2 - hh), P(cx - sw, y2 - hh),
  )
  draw.line(..path, close: true, fill: fill, stroke: stroke)
}
// 小旗图标（黄/红飘带）
#let flag(x, y) = {
  draw.line(P(x, y), P(x, y + 34), stroke: (paint: rgb("#595959"), thickness: 1.4pt))
  draw.line(P(x, y + 1), P(x + 34, y + 8), P(x + 34, y + 24), P(x, y + 18),
    fill: rgb("#ffd400"), stroke: none, close: true)
  draw.line(P(x, y + 1), P(x + 18, y + 5), P(x + 18, y + 21), P(x, y + 18),
    fill: rgb("#e31a1c"), stroke: none, close: true)
}
// 虚线箭头（贝塞尔曲线或折线）
#let dashed-curve(a, c, b, col, head: 13) = {
  draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)),
    stroke: (paint: col, thickness: 1.5pt, dash: (3pt, 3pt)))
  let bx = b.at(0); let by = b.at(1)
  let dx = bx - c.at(0); let dy = by - c.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d; let uy = dy / d
  let nx = -uy; let ny = ux
  draw.line(P(bx, by), P(bx - ux * head + nx * head * 0.5, by - uy * head + ny * head * 0.5),
    P(bx - ux * head - nx * head * 0.5, by - uy * head - ny * head * 0.5),
    fill: col, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  // 纵轴（顶部箭头）
  draw.line(P(55, 712), P(55, 112), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(55, 85), P(46, 116), P(64, 116), fill: black, stroke: none, close: true)
  // 横轴（右端箭头）
  draw.line(P(55, 712), P(802, 712), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(800, 712), P(788, 703), P(788, 721), fill: black, stroke: none, close: true)
  draw.content(P(20, 410), rotate(-90deg, reflow: true, text(size: 8.2pt)[Patient Condition]), anchor: "center")
  draw.content(P(352, 748), text(size: 8.2pt)[Time], anchor: "center")
  draw.content(P(820, 748), text(size: 8.2pt)[Death], anchor: "center")

  // ---------- 红色 S 形曲线 ----------
  draw.bezier(P(66, 143), P(350, 155), P(470, 190), P(760, 700),
    stroke: (paint: c-red, thickness: 1.8pt))
  // 曲线前端箭头
  draw.line(P(760, 704), P(748, 688), P(762, 680), fill: c-red, stroke: none, close: true)

  // ---------- 阶段箭头 ----------
  down-arrow(175, 48, 140, 28, fill: white, stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(177, 18), text(size: 8.2pt)[Prevention], anchor: "center")
  down-arrow(438, 108, 200, 27, fill: rgb("#ffd400"), stroke: (paint: black, thickness: 1.2pt))
  draw.content(P(438, 45), text(size: 8.2pt)[Clinical], anchor: "center")
  draw.content(P(438, 68), text(size: 8.2pt)[Review], anchor: "center")
  down-arrow(655, 320, 412, 30, fill: rgb("#e60000"), stroke: (paint: rgb("#7a0000"), thickness: 1.2pt))
  draw.content(P(666, 255), text(size: 8.2pt)[Rapid], anchor: "center")
  draw.content(P(666, 279), text(size: 8.2pt)[Response], anchor: "center")
  down-arrow(760, 578, 670, 27, fill: black, stroke: none)
  draw.content(P(760, 522), text(size: 8.2pt)[Advance Life], anchor: "center")
  draw.content(P(760, 546), text(size: 8.2pt)[Support], anchor: "center")

  // ---------- 滑坡文字 ----------
  draw.content(P(306, 522), text(size: 11.4pt)[The Slippery Slope], anchor: "center")

  // ---------- 小旗标记 ----------
  flag(374, 232)
  flag(578, 424)

  // ---------- 红色虚线（指向 Usual Residence） ----------
  // 两条近水平虚线
  dashed-curve((205, 149), (620, 138), (990, 118), c-red, head: 16)
  dashed-curve((215, 154), (600, 170), (992, 152), c-red, head: 16)
  // 从曲线中段/快速反应引出的虚线
  dashed-curve((430, 213), (720, 228), (990, 272), c-red, head: 16)
  dashed-curve((680, 431), (900, 405), (990, 285), c-red, head: 16)

  // ---------- 右侧两个结局框 ----------
  draw.rect(P(1008, 50), P(1223, 188), fill: white, stroke: (paint: rgb("#4472c4"), thickness: 2pt))
  draw.content(P(1115, 84), text(size: 10.4pt)[Usual], anchor: "center")
  draw.content(P(1115, 114), text(size: 10.4pt)[Residence/], anchor: "center")
  draw.content(P(1115, 144), text(size: 10.4pt)[Rehabilitation], anchor: "center")
  draw.rect(P(995, 375), P(1190, 472), fill: white, stroke: (paint: rgb("#ed7d31"), thickness: 2pt))
  draw.content(P(1092, 408), text(size: 10pt)[High care], anchor: "center")
  draw.content(P(1092, 438), text(size: 10pt)[unit/facility], anchor: "center")

  // ---------- 深蓝虚线（指向 High care 与 Usual Residence） ----------
  dashed-curve((868, 610), (930, 520), (984, 455), c-dblue, head: 14)
  dashed-curve((1082, 372), (1105, 300), (1108, 215), c-dblue, head: 14)

  // ---------- 底部图注与原图说明 ----------
  flag(20, 796)
  draw.content(P(44, 812), text(size: 6.6pt)[‘Between the Flags’ intervention on the ‘Slippery Slope’ of patient deterioration.], anchor: "west")
})
