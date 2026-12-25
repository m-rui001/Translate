// 图 23.11：MPC 的四种执行（真实/理想、带平凡模拟器）及安全视图区域
#set page(width: 14cm, height: 14 * 901 / 756 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 756.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label, fs: 13pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
}
#let line(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.1pt))
#let dashed-box(x1, y1, x2, y2) = draw.rect(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt, dash: "dashed"), fill: none)
// 云朵 π：黑圆并集 + 白圆内缩形成轮廓
#let cloud(cx, cy, sc: 1) = {
  let circles = ((-18, -18, 24), (19, -16, 23), (-31, 8, 22), (33, 8, 20), (-8, 20, 22), (22, 20, 20), (0, 2, 26))
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx * sc, cy + dy * sc), radius: (r * sc + 2) * u, fill: black, stroke: none)
  }
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx * sc, cy + dy * sc), radius: (r * sc - 1.5) * u, fill: white, stroke: none)
  }
  draw.content(P(cx, cy), text(size: 15pt)[$Pi$], anchor: "center")
}
// 曲线引线（连接视图区域标注与虚线框）
#let squiggle(x1, y1, x2, y2, amp: 9) = {
  let pts = ()
  for i in range(0, 21) {
    let t = i / 20
    let mx = x1 + (x2 - x1) * t
    let my = y1 + (y2 - y1) * t
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    let off = amp * calc.sin(2 * calc.pi * t) * calc.sin(calc.pi * t)
    pts.push((mx - dy / len * off, my + dx / len * off))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.1pt))
}

#canvas({
  draw.rect(P(0, 0), P(756, 901), fill: white, stroke: none)

  // ============ (a) Exec[Π, A, Z] ============
  box(63, 89, 316, 161, $Z$, fs: 14pt)
  line(127, 161, 127, 200)
  line(278, 161, 278, 229)
  cloud(113, 232)
  line(160, 249, 240, 249)
  line(113, 270, 113, 322)
  box(240, 229, 316, 362, $cal(A)$, fs: 14pt)
  box(82, 322, 158, 362, $cal(C)$, fs: 13pt)
  line(158, 341, 240, 341)
  draw.content(P(190, 403), text(size: 10.5pt)[Exec[$Pi, cal(A), Z$]], anchor: "center")

  // ============ (b) Exec[Π, A_triv, A|Z] ============
  dashed-box(365, 56, 598, 356)
  box(375, 70, 684, 143, $Z$, fs: 14pt)
  line(437, 143, 437, 185)
  line(645, 143, 645, 210)
  cloud(427, 217)
  line(472, 235, 501, 235)
  box(501, 210, 577, 343, $A_"triv"$, fs: 12pt)
  box(608, 210, 684, 343, $cal(A)$, fs: 14pt)
  line(577, 235, 608, 235)
  line(577, 322, 608, 322)
  line(425, 258, 425, 303)
  box(395, 303, 471, 343, $cal(C)$, fs: 13pt)
  line(471, 322, 501, 322)
  draw.content(P(440, 30), text(size: 11pt)[$cal(A) | Z$], anchor: "center")
  squiggle(476, 34, 516, 56)
  draw.content(P(500, 403), text(size: 10.5pt)[Exec[$Pi, A_"triv", cal(A) | Z$]], anchor: "center")

  // ============ (c) Exec[F, S_triv, A|Z] ============
  dashed-box(21, 491, 259, 806)
  box(37, 504, 345, 577, $Z$, fs: 14pt)
  line(78, 577, 78, 685)
  line(303, 577, 303, 645)
  box(53, 685, 128, 758, $cal(F)$, fs: 13pt)
  line(128, 722, 163, 722)
  box(163, 645, 238, 778, $S_"triv"$, fs: 12pt)
  box(269, 645, 345, 778, $cal(A)$, fs: 14pt)
  line(238, 690, 269, 690)
  line(238, 758, 269, 758)
  draw.content(P(105, 467), text(size: 11pt)[$cal(A) | Z$], anchor: "center")
  squiggle(132, 472, 170, 491)
  draw.content(P(190, 856), text(size: 10.5pt)[Exec[$cal(F), S_"triv", cal(A) | Z$]], anchor: "center")

  // ============ (d) Exec[F, S_triv|A, Z] ============
  dashed-box(531, 635, 736, 799)
  box(412, 504, 721, 577, $Z$, fs: 14pt)
  line(462, 577, 462, 685)
  line(679, 577, 679, 645)
  box(429, 685, 504, 758, $cal(F)$, fs: 13pt)
  line(504, 722, 539, 722)
  box(539, 645, 614, 778, $S_"triv"$, fs: 12pt)
  box(645, 645, 721, 778, $cal(A)$, fs: 14pt)
  line(614, 690, 645, 690)
  line(614, 758, 645, 758)
  draw.content(P(448, 792), text(size: 11pt)[$S_"triv" | cal(A)$], anchor: "center")
  squiggle(505, 795, 531, 797)
  draw.content(P(520, 856), text(size: 10.5pt)[Exec[$cal(F), S_"triv" | cal(A), Z$]], anchor: "center")
})
