// 图 23.16：MPC 三种世界的组合结构：(a) 真实世界；(b) 混合世界（Z_top 与 A 的视图）；(c) 理想世界
#set page(width: 14cm, height: 14 * 945 / 806 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 806.0
#let P(x, y) = (x * u, -y * u)
#let box(x1, y1, x2, y2, label, fs: 13pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: 1.1pt))
  if label != none {
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs)[$#label$], anchor: "center")
  }
}
#let line(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1pt))
#let cloud(cx, cy, label) = {
  let circles = ((-18, -18, 22), (18, -17, 21), (-31, 6, 20), (32, 6, 19), (-10, 19, 20), (20, 19, 19), (0, 0, 24))
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx, cy + dy), radius: (r + 2) * u, fill: black, stroke: none)
  }
  for (dx, dy, r) in circles {
    draw.circle(P(cx + dx, cy + dy), radius: (r - 1.5) * u, fill: white, stroke: none)
  }
  draw.content(P(cx, cy), label, anchor: "center")
}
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
  draw.rect(P(0, 0), P(806, 945), fill: white, stroke: none)

  // ================= (a) 真实世界 =================
  box(29, 40, 282, 111, $Z$, fs: 14pt)
  cloud(87, 203, text(size: 13pt)[$Pi_"top"$])
  box(207, 182, 283, 315, none)
  box(85, 275, 160, 316, $cal(C)$, fs: 13pt)
  cloud(87, 376, text(size: 13pt)[$Pi^*$])
  box(207, 350, 283, 485, $cal(A)_"triv"^*$, fs: 12pt)
  box(85, 447, 160, 487, $cal(C)^*$, fs: 12pt)
  line(88, 111, 88, 160)       // Z → Π_top
  line(241, 111, 241, 182)     // Z → 右上框
  line(140, 199, 207, 199)     // Π_top → 右上框
  line(111, 247, 111, 275)     // Π_top → C
  line(160, 294, 207, 294)     // C → 右上框
  line(61, 240, 61, 340)       // Π_top 左侧 → Π*
  line(241, 315, 241, 350)     // 右上框 → A*_triv
  line(140, 376, 207, 376)     // Π* → A*_triv
  line(111, 420, 111, 447)     // Π* → C*
  line(160, 465, 207, 465)     // C* → A*_triv
  draw.content(P(160, 532), text(size: 10.5pt)[(a) 真实世界], anchor: "center")

  // ================= (b) 混合世界 =================
  draw.rect(P(381, 19), P(714, 340), stroke: (paint: black, thickness: 1pt, dash: "dashed"), fill: none)
  draw.rect(P(565, 162), P(705, 502), stroke: (paint: black, thickness: 1pt, dash: "dashed"), fill: none)
  draw.content(P(744, 150), text(size: 12pt)[$Z_"top"$], anchor: "center")
  squiggle(718, 132, 739, 143)
  draw.content(P(742, 440), text(size: 13pt)[$cal(A)$], anchor: "center")
  squiggle(711, 420, 735, 432)
  box(422, 41, 676, 113, $Z$, fs: 14pt)
  cloud(476, 204, text(size: 13pt)[$Pi_"top"$])
  box(599, 182, 678, 317, none)
  box(477, 275, 555, 316, $cal(C)$, fs: 13pt)
  box(440, 395, 517, 469, $cal(F)^*$, fs: 13pt)
  box(599, 355, 678, 487, $cal(S)_"triv"^*$, fs: 12pt)
  line(480, 113, 480, 160)
  line(641, 113, 641, 182)
  line(535, 203, 599, 203)
  line(503, 250, 503, 275)
  line(555, 295, 599, 295)
  line(452, 245, 452, 395)     // Π_top 左侧 → F*
  line(517, 430, 599, 430)     // F* → S*_triv
  line(641, 317, 641, 355)     // 右上框 → S*_triv
  draw.content(P(510, 532), text(size: 10.5pt)[(b) 混合世界], anchor: "center")

  // ================= (c) 理想世界 =================
  box(33, 635, 287, 708, $Z$, fs: 14pt)
  box(62, 778, 138, 850, $cal(F)$, fs: 13pt)
  box(211, 748, 286, 881, $cal(S)$, fs: 13pt)
  line(100, 708, 100, 778)
  line(248, 708, 248, 748)
  line(138, 814, 211, 814)
  draw.content(P(160, 918), text(size: 10.5pt)[(c) 理想世界], anchor: "center")
})
