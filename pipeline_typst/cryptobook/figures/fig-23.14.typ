// 图 23.14：MPC 三种世界视图：(a) 真实世界；(b) 混合世界（Z1 视图）；(c) 理想世界（Z2 视图）
#set page(width: 14cm, height: 14 * 809 / 1023 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 1023.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label, fs: 13pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.1pt))
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
}
#let line(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt))
// 横条（含中间的波浪形断口）
#let bar(x1, y1, x2, y2, notch) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.1pt))
  draw.circle(P(notch, (y1 + y2) / 2), radius: 10 * u, fill: white, stroke: (paint: black, thickness: 1pt))
}
// 云朵 π
#let cloud(cx, cy) = {
  let circles = ((-18, -18, 22), (18, -17, 21), (-31, 6, 20), (32, 6, 19), (-10, 19, 20), (20, 19, 19), (0, 0, 24))
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx, cy + dy), radius: (r + 2) * u, fill: black, stroke: none)
  }
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx, cy + dy), radius: (r - 1.5) * u, fill: white, stroke: none)
  }
  draw.content(P(cx, cy), text(size: 14pt)[$Pi$], anchor: "center")
}
// 曲线引线
#let squiggle(x1, y1, x2, y2, amp: 8) = {
  let pts = ()
  let dx = x2 - x1
  let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  for i in range(0, 17) {
    let t = i / 16
    let off = amp * calc.sin(2 * calc.pi * t) * calc.sin(calc.pi * t)
    pts.push((x1 + dx * t - dy / len * off, y1 + dy * t + dx / len * off))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1pt))
}

#canvas({
  draw.rect(P(0, 0), P(1023, 809), fill: white, stroke: none)

  // ================= (a) 真实世界 =================
  box(42, 79, 461, 136, $Z$, fs: 14pt)
  bar(174, 170, 461, 191, 322)
  line(80, 136, 80, 237)
  line(317, 136, 317, 170)
  line(195, 191, 195, 255)
  line(317, 191, 317, 237)
  line(437, 136, 437, 170)
  line(437, 191, 437, 255)
  cloud(80, 272)
  cloud(322, 272)
  box(175, 255, 214, 361, $A$, fs: 12pt)
  box(417, 255, 457, 361, $A$, fs: 12pt)
  box(47, 329, 110, 361, $cal(C)$, fs: 12pt)
  box(290, 329, 352, 361, $cal(C)$, fs: 12pt)
  line(122, 273, 175, 273)
  line(365, 273, 417, 273)
  line(80, 305, 80, 329)
  line(322, 305, 322, 329)
  line(110, 345, 175, 345)
  line(352, 345, 417, 345)
  draw.content(P(255, 400), text(size: 10.5pt)[(a) 真实世界], anchor: "center")

  // ================= (b) 混合世界 =================
  let dpts = ((536, 51), (997, 51), (997, 375), (782, 375), (782, 226), (536, 226))
  draw.line(..dpts.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.content(P(665, 32), text(size: 13pt)[$Z_1$], anchor: "center")
  squiggle(695, 34, 684, 51)
  box(562, 79, 981, 136, $Z$, fs: 14pt)
  bar(695, 170, 972, 191, 837)
  line(603, 136, 603, 252)
  line(715, 191, 715, 252)
  line(837, 136, 837, 170)
  line(959, 136, 959, 170)
  line(959, 191, 959, 255)
  cloud(843, 283)
  box(571, 252, 632, 312, $cal(F)$, fs: 13pt)
  box(690, 252, 750, 312, $S_"triv"$, fs: 11pt)
  box(942, 255, 978, 360, $A$, fs: 12pt)
  box(815, 325, 875, 360, $cal(C)$, fs: 12pt)
  line(632, 282, 690, 282)
  line(887, 274, 942, 274)
  line(843, 315, 843, 325)
  line(875, 346, 942, 346)
  draw.content(P(795, 400), text(size: 10.5pt)[(b) 混合世界], anchor: "center")

  // ================= (c) 理想世界 =================
  let dpts2 = ((21, 478), (483, 478), (483, 657), (235, 657), (235, 757), (21, 757))
  draw.line(..dpts2.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.content(P(120, 450), text(size: 13pt)[$Z_2$], anchor: "center")
  squiggle(165, 455, 158, 478)
  box(37, 502, 454, 561, $Z$, fs: 14pt)
  bar(169, 594, 454, 616, 318)
  box(45, 678, 106, 736, $cal(F)$, fs: 13pt)
  box(163, 678, 224, 736, $S_"triv"$, fs: 11pt)
  box(286, 678, 346, 736, $cal(F)$, fs: 13pt)
  box(404, 678, 465, 736, $S_"triv"$, fs: 11pt)
  line(76, 561, 76, 678)
  line(312, 561, 312, 594)
  line(433, 561, 433, 594)
  line(190, 616, 190, 678)
  line(317, 616, 317, 678)
  line(434, 616, 434, 678)
  line(106, 707, 163, 707)
  line(346, 707, 404, 707)
  draw.content(P(350, 785), text(size: 10.5pt)[(c) 理想世界], anchor: "center")
})
