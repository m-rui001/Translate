// =====================================================================
// 图 9.46 —— 泥塑/石雕人形与动物形小像（1–23）
// 原图：figures/fig_9.46.jpg（1055×654）
// 23 件小像：1–3 双人/动物首形，4–5 立人，6–14 有臂/无臂人形，
// 15–19 十字形/丁字形，20–23 小型人像。每件多附背面或侧面图；
// 左下为 0–3 cm 比例尺。细部以点描/排线示意，轮廓与编号保持原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1055
#let H = 654
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#d8d8d8")
#let stipple = rgb("#b0b0b0")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 1.0pt)

// 点描填充（确定性伪随机点）
#let dots(x1, y1, x2, y2, n: 40, seed: 1) = {
  let st = seed
  for i in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fy = calc.rem(st, 1000) / 1000
    draw.circle(P(x1 + (x2 - x1) * fx, y1 + (y2 - y1) * fy), radius: 1.1 * u, fill: stipple, stroke: none)
  }
}
// 人形小像：kind = a(双人首) / b(立人) / c(有臂) / d(十字) / e(小像)
#let idol(cx, y, w, h, kind: "b", n: 1, front: true) = {
  let hw = w / 2
  if kind == "a" {
    // 双侧圆头 + 躯干
    draw.circle(P(cx - hw * 0.55, y + h * 0.2), radius: w * 0.28 * u, fill: gray, stroke: lw)
    draw.circle(P(cx + hw * 0.55, y + h * 0.2), radius: w * 0.28 * u, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.45, y + h * 0.38), P(cx - hw * 0.55, y + h * 0.72), P(cx - hw * 0.35, y + h), P(cx + hw * 0.35, y + h), P(cx + hw * 0.55, y + h * 0.72), P(cx + hw * 0.45, y + h * 0.38), stroke: lw, fill: rgb("#f4f4f4"), close: true)
    draw.line(P(cx, y + h * 0.36), P(cx, y + h * 0.96), stroke: thin)
    if front { dots(cx - hw * 0.4, y + h * 0.5, cx + hw * 0.4, y + h * 0.9, n: 26, seed: n) }
  } else if kind == "c" {
    // 圆头 + 双耳/短臂 + 梯形身
    draw.circle(P(cx, y + h * 0.14), radius: w * 0.3 * u, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.45, y + h * 0.08), P(cx - hw * 0.75, y + h * 0.18), P(cx - hw * 0.5, y + h * 0.28), stroke: lw)
    draw.line(P(cx + hw * 0.45, y + h * 0.08), P(cx + hw * 0.75, y + h * 0.18), P(cx + hw * 0.5, y + h * 0.28), stroke: lw)
    draw.line(P(cx - hw * 0.45, y + h * 0.3), P(cx - hw * 0.7, y + h * 0.62), P(cx - hw * 0.58, y + h), P(cx + hw * 0.58, y + h), P(cx + hw * 0.7, y + h * 0.62), P(cx + hw * 0.45, y + h * 0.3), stroke: lw, fill: rgb("#f4f4f4"), close: true)
    if front { dots(cx - hw * 0.45, y + h * 0.55, cx + hw * 0.45, y + h * 0.94, n: 24, seed: n) }
  } else if kind == "d" {
    // 十字形（头+横臂+长身）
    draw.circle(P(cx, y + h * 0.12), radius: w * 0.26 * u, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.95, y + h * 0.32), P(cx - hw * 0.2, y + h * 0.36), P(cx - hw * 0.22, y + h * 0.5), P(cx - hw * 0.95, y + h * 0.44), close: true, fill: gray, stroke: lw)
    draw.line(P(cx + hw * 0.95, y + h * 0.32), P(cx + hw * 0.2, y + h * 0.36), P(cx + hw * 0.22, y + h * 0.5), P(cx + hw * 0.95, y + h * 0.44), close: true, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.3, y + h * 0.45), P(cx - hw * 0.38, y + h * 0.9), P(cx - hw * 0.15, y + h), P(cx + hw * 0.15, y + h), P(cx + hw * 0.38, y + h * 0.9), P(cx + hw * 0.3, y + h * 0.45), stroke: lw, fill: rgb("#f4f4f4"), close: true)
  } else if kind == "e" {
    // 小型像：凸顶 + 小躯干
    draw.circle(P(cx, y + h * 0.18), radius: w * 0.3 * u, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.45, y + h * 0.34), P(cx - hw * 0.55, y + h * 0.7), P(cx - hw * 0.3, y + h), P(cx + hw * 0.3, y + h), P(cx + hw * 0.55, y + h * 0.7), P(cx + hw * 0.45, y + h * 0.34), stroke: lw, fill: rgb("#f4f4f4"), close: true)
    dots(cx - hw * 0.3, y + h * 0.55, cx + hw * 0.3, y + h * 0.9, n: 14, seed: n)
  } else {
    // 立人（长身、无臂或短臂）
    draw.circle(P(cx, y + h * 0.12), radius: w * 0.28 * u, fill: gray, stroke: lw)
    draw.line(P(cx - hw * 0.38, y + h * 0.26), P(cx - hw * 0.6, y + h * 0.55), P(cx - hw * 0.5, y + h), P(cx + hw * 0.5, y + h), P(cx + hw * 0.6, y + h * 0.55), P(cx + hw * 0.38, y + h * 0.26), stroke: lw, fill: rgb("#f4f4f4"), close: true)
    if front { dots(cx - hw * 0.35, y + h * 0.45, cx + hw * 0.35, y + h * 0.92, n: 20, seed: n) }
  }
}
#let num(x, y, s) = draw.content(P(x, y), text(size: 6.8pt)[#s], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 排：1, 2, 3 =================
  idol(55, 20, 76, 110, kind: "a", n: 1); idol(135, 20, 76, 110, kind: "a", n: 2, front: false); num(96, 148, "1")
  idol(310, 18, 78, 112, kind: "a", n: 3); idol(392, 18, 78, 112, kind: "a", n: 4, front: false); num(350, 148, "2")
  idol(585, 18, 76, 112, kind: "c", n: 5); idol(668, 18, 76, 112, kind: "c", n: 6, front: false); num(626, 148, "3")

  // ================= 第 2 排：4, 5, 6, 7 =================
  idol(110, 190, 90, 120, kind: "c", n: 7); idol(210, 190, 90, 120, kind: "c", n: 8, front: false); num(160, 330, "4")
  // 5：高立人（两片）
  draw.line(P(360, 190), P(330, 200), P(328, 300), P(350, 316), P(384, 316), P(396, 294), P(388, 204), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  draw.line(P(430, 190), P(460, 200), P(466, 300), P(448, 316), P(416, 316), P(402, 294), P(410, 204), close: true, fill: rgb("#f4f4f4"), stroke: lw)
  num(395, 330, "5")
  // 6
  idol(575, 188, 88, 116, kind: "c", n: 9); idol(665, 188, 88, 116, kind: "c", n: 10, front: false); num(620, 322, "6")
  // 7
  idol(805, 188, 74, 112, kind: "b", n: 11); idol(880, 188, 74, 112, kind: "b", n: 12, front: false); num(840, 318, "7")

  // ================= 第 3 排：8–14 =================
  // 8
  idol(55, 372, 74, 106, kind: "b", n: 13); idol(125, 372, 74, 106, kind: "b", n: 14, front: false); num(90, 496, "8")
  // 9：带座人形
  idol(285, 356, 84, 100, kind: "b", n: 15)
  // 底座
  draw.line(P(250, 456), P(320, 456), P(326, 480), P(244, 480), close: true, fill: gray, stroke: lw)
  for i in range(4) { draw.line(P(254 + i * 18, 460), P(258 + i * 18, 476), stroke: thin) }
  idol(360, 356, 74, 118, kind: "c", n: 16, front: false); num(285, 514, "9")
  // 10
  idol(475, 372, 84, 106, kind: "b", n: 17); idol(555, 372, 84, 106, kind: "b", n: 18, front: false); num(515, 496, "10")
  // 11, 12
  idol(705, 366, 70, 94, kind: "b", n: 19); idol(770, 366, 70, 94, kind: "b", n: 20, front: false); num(735, 476, "11")
  idol(865, 366, 70, 94, kind: "e", n: 21); idol(930, 366, 70, 94, kind: "e", n: 22, front: false); num(895, 476, "12")
  // 13, 14
  idol(680, 486, 56, 86, kind: "e", n: 23); idol(730, 486, 56, 86, kind: "e", n: 24, front: false); num(705, 590, "13")
  idol(830, 486, 60, 86, kind: "e", n: 25); idol(888, 486, 60, 86, kind: "e", n: 26, front: false); num(858, 590, "14")

  // ================= 第 4 排：15–19 =================
  idol(68, 510, 70, 96, kind: "d", n: 27); idol(148, 510, 70, 96, kind: "d", n: 28, front: false); num(108, 628, "15")
  // 16：细长带环
  draw.line(P(230, 520), P(250, 506), P(262, 520), P(258, 560), P(248, 580), P(232, 574), close: true, fill: gray, stroke: lw)
  draw.line(P(240, 580), P(236, 620), P(246, 636), P(256, 620), P(252, 580), stroke: lw)
  draw.circle(P(246, 584), radius: 7 * u, stroke: lw)
  num(245, 650, "16")
  // 17
  idol(345, 510, 64, 96, kind: "d", n: 29); idol(410, 510, 64, 96, kind: "d", n: 30, front: false); num(378, 628, "17")
  // 18
  idol(510, 500, 82, 92, kind: "d", n: 31); idol(590, 500, 82, 92, kind: "d", n: 32, front: false); num(550, 616, "18")
  // 19
  idol(730, 500, 96, 112, kind: "d", n: 33); idol(845, 500, 96, 112, kind: "d", n: 34, front: false); num(785, 636, "19")

  // ================= 底部：20–23 =================
  idol(350, 592, 70, 74, kind: "e", n: 35); idol(420, 592, 60, 74, kind: "e", n: 36, front: false); num(385, 672, "20")
  // 21：大型侧面头像/动物形
  draw.line(P(510, 590), P(560, 578), P(610, 590), P(630, 620), P(620, 654), P(570, 668), P(520, 650), close: true, fill: rgb("#ededed"), stroke: lw)
  draw.line(P(530, 600), P(560, 610), P(590, 600), stroke: thin); draw.circle(P(590, 620), radius: 4 * u, stroke: thin)
  num(570, 680, "21")
  // 22
  idol(720, 600, 50, 72, kind: "e", n: 37); idol(765, 600, 50, 72, kind: "e", n: 38, front: false); num(742, 684, "22")
  // 23
  idol(880, 606, 56, 68, kind: "e", n: 39); idol(930, 606, 56, 68, kind: "e", n: 40, front: false); num(905, 686, "23")

  // 比例尺 0–3 cm
  draw.line(P(70, 650), P(160, 650), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(70, 644), P(70, 656), stroke: thin); draw.line(P(160, 644), P(160, 656), stroke: thin)
  draw.content(P(70, 636), text(size: 6.0pt)[0], anchor: "center")
  draw.content(P(160, 636), text(size: 6.0pt)[3 cm], anchor: "center")
})