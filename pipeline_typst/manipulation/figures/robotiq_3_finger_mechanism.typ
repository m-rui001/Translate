// =====================================================================
// robotiq_3_finger_mechanism —— Robotiq 三指自适应手指机构三视图（线稿近似）
// 原图：pipeline_typst/manipulation/figures/robotiq_3_finger_mechanism.jpeg（1028×449 px）
// 三幅子图分别标出各铰链/连杆坐标系（C.S.）与 X+/Y+ 轴；
// 复杂轮廓以简化连杆多边形 + 铰点圆 + 齿轮齿近似，保留全部文字与坐标轴标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let u = W / 1028
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 449 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "en")

#let lw = 1.2pt
#let joint(x, y) = {
  draw.circle(P(x, y), radius: 8 * u * 1cm, fill: white, stroke: lw)
  draw.circle(P(x, y), radius: 3.5 * u * 1cm, fill: white, stroke: 1pt)
}
#let bar(a, b, w: 14) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: w * u * 1cm))
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: white, thickness: (w - 4) * u * 1cm))
}
#let gear(cx, cy, r, a0, a1) = {
  let n = 10
  for i in range(n) {
    let a = (a0 + (a1 - a0) * i / (n - 1)) * 1deg
    draw.circle(P(cx + r * calc.cos(a), cy + r * calc.sin(a)), radius: 5 * u * 1cm, fill: white, stroke: 1pt)
  }
}
#let axes(x, y, sx: 1, sy: -1) = {
  let col = rgb("#3d2b85")
  draw.line(P(x, y), P(x + 26 * sx, y), stroke: (paint: col, thickness: 1.2pt))
  draw.line(P(x + 26 * sx, y), P(x + 18 * sx, y - 4), stroke: (paint: col, thickness: 1.2pt))
  draw.line(P(x + 26 * sx, y), P(x + 18 * sx, y + 4), stroke: (paint: col, thickness: 1.2pt))
  draw.line(P(x, y), P(x, y + 26 * sy), stroke: (paint: col, thickness: 1.2pt))
  draw.line(P(x, y + 26 * sy), P(x - 4, y + 18 * sy), stroke: (paint: col, thickness: 1.2pt))
  draw.line(P(x, y + 26 * sy), P(x + 4, y + 18 * sy), stroke: (paint: col, thickness: 1.2pt))
  draw.content(P(x + 30 * sx, y), text(size: 6.8pt)[X+], anchor: "center")
  draw.content(P(x, y + 32 * sy), text(size: 6.8pt)[Y+], anchor: "center")
}
// 每个子图共用的平移闭包
#let panel(dx, body) = {
  let Q(x, y) = P(x + dx, y)
  body(Q)
}

#context canvas({
  draw.rect(P(0, 0), P(1028, 449), fill: white, stroke: none)

  // ================= 子图 1（左）：执行指 =================
  gear(80, 400, 38, 40, 150)
  draw.circle(P(60, 400), radius: 18 * u * 1cm, fill: white, stroke: lw)
  draw.circle(P(60, 400), radius: 6 * u * 1cm, fill: white, stroke: 1pt)
  bar((60, 400), (205, 218), w: 18)
  bar((60, 400), (175, 408), w: 14)
  bar((205, 218), (275, 100), w: 18)
  bar((175, 408), (205, 218), w: 16)
  bar((275, 100), (295, 60), w: 16)
  draw.line(P(268, 52), P(302, 40), P(320, 78), P(300, 95), close: true, fill: white, stroke: lw)
  draw.line(P(275, 100), P(315, 122), P(300, 145), close: true, fill: white, stroke: lw)
  for (x, y) in ((60, 400), (175, 408), (205, 218), (248, 240), (275, 100), (285, 130)) { joint(x, y) }
  axes(282, 100, sx: 1, sy: -1)
  axes(228, 250, sx: 1, sy: -1)
  axes(232, 215, sx: 1, sy: -1)
  axes(120, 350, sx: 1, sy: -1)
  axes(200, 400, sx: 1, sy: -1)
  draw.line(P(214, 105), P(244, 122), stroke: 0.8pt)
  draw.content(P(175, 82), [远节指骨 \ 坐标系], anchor: "center")
  draw.line(P(150, 214), P(208, 238), stroke: 0.8pt)
  draw.content(P(110, 212), [中驱动铰链 \ 坐标系], anchor: "center")
  draw.line(P(72, 340), P(92, 388), stroke: 0.8pt)
  draw.content(P(82, 318), [近驱动铰链 \ 坐标系], anchor: "center")
  draw.line(P(300, 250), P(278, 245), stroke: 0.8pt)
  draw.content(P(318, 255), [中杆 \ 坐标系], anchor: "center")
  draw.line(P(230, 400), P(185, 412), stroke: 0.8pt)
  draw.content(P(248, 398), [近驱动杆 \ 坐标系], anchor: "center")

  // ================= 子图 2（中）：从动指（整体右移 343 px） =================
  let dx = 0
  let Q(x, y) = P(x + dx, y)
  joint(452 + dx, 392)
  gear(452 + dx, 390, 38, 30, 140)
  draw.circle(Q(452, 390), radius: 18 * u * 1cm, fill: white, stroke: lw)
  draw.circle(Q(452, 390), radius: 6 * u * 1cm, fill: white, stroke: 1pt)
  bar((452 + dx, 390), (430 + dx, 220), w: 18)
  bar((452 + dx, 390), (475 + dx, 225), w: 16)
  bar((430 + dx, 220), (465 + dx, 150), w: 18)
  bar((475 + dx, 225), (455 + dx, 150), w: 14)
  bar((465 + dx, 150), (470 + dx, 60), w: 16)
  draw.line(Q(465, 55), Q(505, 45), Q(520, 80), Q(500, 98), close: true, fill: white, stroke: lw)
  for (x, y) in ((452, 392), (430, 220), (475, 225), (465, 150), (470, 100)) { joint(x + dx, y) }
  axes(470 + dx, 95, sx: 1, sy: -1)
  axes(420 + dx, 150, sx: -1, sy: -1)
  axes(450 + dx, 230, sx: 1, sy: -1)
  axes(510 + dx, 250, sx: 1, sy: -1)
  axes(450 + dx, 360, sx: 1, sy: -1)
  draw.line(Q(482, 112), Q(530, 118), stroke: 0.8pt)
  draw.content(Q(545, 118), [旁远铰链 \ 坐标系], anchor: "center")
  draw.line(Q(495, 232), Q(530, 232), stroke: 0.8pt)
  draw.content(Q(600, 216), [旁中铰链 \ 坐标系], anchor: "center")
  draw.line(Q(480, 300), Q(520, 312), stroke: 0.8pt)
  draw.content(Q(620, 308), [旁近铰链 \ 坐标系], anchor: "center")
  draw.line(Q(450, 400), Q(480, 410), stroke: 0.8pt)
  draw.content(Q(448, 412), [旁近杆 \ 坐标系], anchor: "center")

  // ================= 子图 3（右）：中间指节（整体右移 686 px） =================
  let dx3 = 0
  gear(922 + dx3, 385, 38, 30, 140)
  draw.circle(P(922 + dx3, 385), radius: 18 * u * 1cm, fill: white, stroke: lw)
  draw.circle(P(922 + dx3, 385), radius: 6 * u * 1cm, fill: white, stroke: 1pt)
  bar((922 + dx3, 385), (800 + dx3, 210), w: 18)
  bar((922 + dx3, 385), (860 + dx3, 350), w: 16)
  bar((800 + dx3, 210), (760 + dx3, 110), w: 18)
  bar((860 + dx3, 350), (930 + dx3, 300), w: 14)
  bar((800 + dx3, 210), (890 + dx3, 290), w: 14)
  draw.line(P(750 + dx3, 105), P(790 + dx3, 95), P(810 + dx3, 130), P(785 + dx3, 150), close: true, fill: white, stroke: lw)
  for (x, y) in ((922, 385), (800, 210), (760, 145), (890, 285), (820, 250)) { joint(x + dx3, y) }
  axes(900 + dx3, 250, sx: 1, sy: -1)
  axes(780 + dx3, 190, sx: 1, sy: -1)
  axes(820 + dx3, 140, sx: 1, sy: -1)
  axes(880 + dx3, 380, sx: 1, sy: -1)
  draw.line(P(860 + dx3, 183), P(930 + dx3, 190), stroke: 0.8pt)
  draw.content(P(870 + dx3, 178), [中节指骨坐标系], anchor: "center")
  draw.line(P(820 + dx3, 278), P(790 + dx3, 262), stroke: 0.8pt)
  draw.content(P(735 + dx3, 250), [中杆 \ （欠驱动）坐标系], anchor: "center")
  draw.line(P(925 + dx3, 345), P(1000 + dx3, 335), stroke: 0.8pt)
  draw.content(P(945 + dx3, 328), [近节指骨 \ 坐标系], anchor: "center")
})
