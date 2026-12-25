// =====================================================================
// 图 2.4 —— γ 射线在物质中的相互作用：康普顿电子径迹与光电子径迹
// 原图：fig_2.4.png（617×518 px）
// 纯 CeTZ 手绘：蓝色/紫色波浪光子、相互作用点、编号 1–5 径迹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 518
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#1f4e9c")
#let purple = rgb("#6a2f86")
#let dotc = rgb("#8fc3e8")

// 生成波浪线点列：从 (x0,y0) 到 (x1,y1)，振幅 amp，波长 wl
#let wave(x0, y0, x1, y1, wl: 18, amp: 6, n: 90) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let pts = ()
  for i in range(n + 1) {
    let s = i / n * len
    let off = calc.sin(s / wl * 2 * calc.pi) * amp
    pts.push(P(x0 + ux * s + nx * off, y0 + uy * s + ny * off))
  }
  pts
}
#let draw-wave(pts, color, th: 2pt) = {
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: (paint: color, thickness: th))
  }
}
// 画实心箭头（沿最后一段方向）
#let arrow-head(p1, p2, color, size) = {
  let (x1, y1) = p1
  let (x2, y2) = p2
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let bx = x1 * u
  let by = -y1 * u
  // 在屏幕坐标中折回：用像素点计算更方便
  let px = x2
  let py = y2
  let ax = px - ux * size
  let ay = py - uy * size
  draw.line(P(ax - uy * size * 0.5, ay + ux * size * 0.5), P(px, py), stroke: (paint: color, thickness: 2pt))
  draw.line(P(ax + uy * size * 0.5, ay - ux * size * 0.5), P(px, py), stroke: (paint: color, thickness: 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // --- 光子 1：顶部进入，向右下到点 1 ---
  let p1 = wave(20, 10, 36, 185, wl: 14, amp: 6)
  draw-wave(p1, blue)
  arrow-head((25, 140), (36, 185), blue, 9)
  draw.circle(P(38, 190), radius: 7 * u, fill: dotc, stroke: none)
  // 点 1 之后偏转（浅蓝点继续向下）
  draw.circle(P(40, 196), radius: 6 * u, fill: dotc, stroke: none)

  // --- 光子 2：从点 1 向右下到点 2 ---
  let p2 = wave(44, 200, 278, 305, wl: 17, amp: 7)
  draw-wave(p2, blue)
  arrow-head((260, 296), (278, 305), blue, 9)
  draw.circle(P(282, 309), radius: 7 * u, fill: dotc, stroke: none)

  // --- 光子 3：点 2 向下到点 3 ---
  let p3 = wave(285, 315, 275, 425, wl: 15, amp: 7)
  draw-wave(p3, blue)
  arrow-head((276, 405), (275, 425), blue, 9)
  draw.circle(P(278, 430), radius: 7 * u, fill: dotc, stroke: none)

  // --- 光子 4：点 3 向右下到点 4 ---
  let p4 = wave(280, 438, 470, 505, wl: 17, amp: 7)
  draw-wave(p4, blue)
  arrow-head((455, 500), (470, 505), blue, 9)

  // --- 光子 5：点 4 向右上（紫色，光电子径迹） ---
  let p5 = wave(480, 510, 587, 420, wl: 14, amp: 5)
  draw-wave(p5, purple)
  arrow-head((575, 428), (587, 420), purple, 9)

  // --- 编号圆圈 1–4（蓝） ---
  let nums = ((102, 90, "1"), (176, 216, "2"), (296, 370, "3"), (310, 478, "4"))
  for (x, y, s) in nums {
    draw.circle(P(x, y), radius: 18 * u, stroke: (paint: blue, thickness: 1.4pt), fill: white)
    draw.content(P(x, y), text(fill: blue, size: 12pt)[#s], anchor: "center")
  }
  // --- 编号 5（紫） ---
  draw.circle(P(512, 520), radius: 17 * u, stroke: (paint: purple, thickness: 1.4pt), fill: white)
  draw.content(P(512, 520), text(fill: purple, size: 12pt)[5], anchor: "center")

  // --- 右侧图例 ---
  // γ-rays 蓝波浪
  let w1 = wave(375, 48, 445, 48, wl: 12, amp: 4, n: 40)
  draw-wave(w1, blue, th: 1.4pt)
  arrow-head((432, 48), (447, 48), blue, 7)
  draw.content(P(460, 48), text(size: 11pt)[γ 射线], anchor: "west")
  // 另一条紫色波浪
  let w2 = wave(375, 78, 445, 78, wl: 12, amp: 4, n: 40)
  draw-wave(w2, purple, th: 1.4pt)
  arrow-head((432, 78), (447, 78), purple, 7)
  // 相互作用点
  draw.circle(P(385, 142), radius: 6 * u, fill: dotc, stroke: none)
  draw.content(P(400, 141), text(size: 11pt)[相互作用点], anchor: "west")
  // 康普顿电子径迹图例
  draw.circle(P(395, 205), radius: 18 * u, stroke: (paint: blue, thickness: 1.4pt), fill: white)
  draw.content(P(395, 205), text(fill: blue, size: 11pt)[1], anchor: "center")
  draw.content(P(430, 205), text(size: 11pt)[–], anchor: "west")
  draw.circle(P(455, 205), radius: 18 * u, stroke: (paint: blue, thickness: 1.4pt), fill: white)
  draw.content(P(455, 205), text(fill: blue, size: 11pt)[4], anchor: "center")
  draw.content(P(478, 205), text(size: 11pt)[康普顿电子], anchor: "west")
  draw.content(P(478, 226), text(size: 11pt)[径迹], anchor: "west")
  // 光电子径迹图例
  draw.circle(P(410, 292), radius: 18 * u, stroke: (paint: purple, thickness: 1.4pt), fill: white)
  draw.content(P(410, 292), text(fill: purple, size: 11pt)[5], anchor: "center")
  draw.content(P(440, 285), text(size: 11pt)[光电子], anchor: "west")
  draw.content(P(440, 307), text(size: 11pt)[径迹], anchor: "west")
})
