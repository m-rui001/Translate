// =====================================================================
// 图 5.56 —— 石器、陶片、骨器与纺轮等小件（A–F）
// 原图：figures/fig_5.56.jpg（577×757）
// 说明：A 石器坯件；B 三件砾石/石核；C 陶片照片（0–5 cm）；E 两枚骨针；
//       F 三件纺轮（7–9）；D 两件骨/角尖状器（11、12）。各附比例尺。
//       照片以灰阶矢量示意，线图按原图位置描摹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 577
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let ln = (paint: ink, thickness: 0.7pt)
#let ln2 = (paint: ink, thickness: 0.45pt)
#let grey = rgb("#bdbdbd")
#let panel(x, y, s) = draw.content(P(x, y), text(size: 11pt, weight: "bold")[#s], anchor: "north-west")

// 比例尺（黑白分段 + 0/5 cm）
#let scalebar(x0, x1, y, ticks: 5, label: "5 cm") = {
  let n = ticks
  for k in range(n) {
    draw.rect(P(x0 + (x1 - x0) * k / n, y), P(x0 + (x1 - x0) * (k + 1) / n, y + 7),
      fill: if calc.even(k) { ink } else { white }, stroke: ln2)
  }
  draw.content(P(x0, y + 16), text(size: 6pt)[0], anchor: "center")
  draw.content(P(x1, y + 16), text(size: 6.5pt)[#label], anchor: "center")
}

// 石块：不规则多边形 + 内部棱线
#let pebble(pts, fill: rgb("#d9d9d9")) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: ln)
  let cx = pts.map(p => p.at(0)).sum() / pts.len()
  let cy = pts.map(p => p.at(1)).sum() / pts.len()
  for k in range(1, 4) {
    let p = pts.at(calc.rem(k * 2, pts.len()))
    draw.line(P(cx, cy), P(p.at(0), p.at(1)), stroke: ln2)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A：两件石器/石叶坯 =================
  panel(8, 14, "A")
  pebble(((70, 52), (94, 40), (116, 46), (122, 66), (114, 88), (92, 94), (72, 84), (64, 66)))
  draw.line(P(78, 58), P(112, 50), stroke: ln2)
  draw.line(P(80, 74), P(110, 78), stroke: ln2)
  pebble(((160, 56), (180, 46), (196, 52), (198, 70), (190, 84), (172, 88), (158, 76)))
  draw.line(P(168, 62), P(192, 58), stroke: ln2)
  draw.line(P(168, 74), P(188, 76), stroke: ln2)

  // ================= B：三件砾石/石核 =================
  panel(360, 16, "B")
  pebble(((390, 44), (410, 32), (432, 36), (438, 52), (424, 64), (398, 62), (386, 54)))
  pebble(((474, 40), (494, 32), (514, 40), (518, 58), (504, 68), (482, 64), (470, 52)))
  pebble(((446, 110), (466, 100), (486, 104), (490, 120), (476, 132), (452, 126)))
  // 石核棱面线
  for k in range(3) { draw.line(P(396 + k * 10, 40), P(404 + k * 8, 60), stroke: ln2) }
  for k in range(3) { draw.line(P(480 + k * 10, 38), P(488 + k * 8, 64), stroke: ln2) }
  for k in range(2) { draw.line(P(454 + k * 10, 106), P(460 + k * 8, 126), stroke: ln2) }

  // ================= C：陶片照片（灰阶示意） =================
  panel(8, 150, "C")
  draw.rect(P(16, 168), P(296, 300), fill: rgb("#c9c9c9"), stroke: none)
  // 六块陶片：灰底浅色块 + 黑线示意
  let sherds = (
    ((34, 192), (74, 180), (96, 196), (92, 236), (60, 246), (34, 226)),
    ((112, 196), (148, 184), (160, 216), (146, 252), (112, 250), (102, 222)),
    ((170, 190), (210, 182), (226, 206), (214, 240), (178, 244), (164, 218)),
    ((236, 186), (276, 180), (288, 208), (276, 238), (244, 244), (230, 214)),
    ((128, 262), (172, 250), (192, 272), (180, 292), (140, 294), (122, 280)),
    ((214, 260), (258, 250), (274, 268), (264, 290), (228, 290), (208, 278)),
  )
  for s in sherds {
    draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dedede"), stroke: rgb("#4a4a4a"))
    // 碳化斑
    let p0 = s.at(0)
    let p2 = s.at(2)
    draw.line(P((p0.at(0) + p2.at(0)) / 2 - 6, (p0.at(1) + p2.at(1)) / 2 - 4),
      P((p0.at(0) + p2.at(0)) / 2 + 6, (p0.at(1) + p2.at(1)) / 2 + 5), stroke: rgb("#777777"))
  }
  scalebar(120, 200, 312, ticks: 5, label: "5cm")

  // ================= E：两枚骨针 =================
  panel(8, 356, "E")
  // 左针（长、略弯）
  let n1 = ((34, 380), (38, 370), (52, 372), (94, 392), (150, 416), (190, 432), (188, 440),
    (146, 424), (92, 400), (50, 384), (36, 388))
  draw.line(..n1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e4e4e4"), stroke: ln)
  draw.line(P(38, 378), P(150, 420), stroke: ln2)
  // 右针（较细）
  let n2 = ((206, 376), (212, 370), (222, 374), (262, 404), (290, 430), (286, 436),
    (256, 414), (220, 384), (210, 384))
  draw.line(..n2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e4e4e4"), stroke: ln)
  draw.line(P(210, 378), P(280, 430), stroke: ln2)
  scalebar(120, 200, 448, ticks: 5, label: "5cm")

  // ================= F：三件纺轮（7、8、9） =================
  panel(350, 300, "F")
  for (cx, cy, r, num) in ((390, 360, 34, "7"), (470, 356, 30, "8"), (536, 360, 28, "9")) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#cdcdcd"), stroke: ln)
    draw.circle(P(cx, cy), radius: (r - 8) * u, fill: none, stroke: ln2)
    draw.circle(P(cx, cy), radius: 5 * u, fill: white, stroke: ln2)
    for k in range(8) {
      let a = k * 45deg
      draw.line(P(cx + 7 * calc.cos(a), cy + 7 * calc.sin(a)),
        P(cx + (r - 10) * calc.cos(a), cy + (r - 10) * calc.sin(a)), stroke: ln2)
    }
    draw.content(P(cx, cy + r + 12), text(size: 7pt)[#num], anchor: "center")
  }
  scalebar(420, 520, 426, ticks: 5, label: "5cm")

  // ================= D：两件骨/角尖状器（11、12） =================
  panel(8, 520, "D")
  // 11：尖锥状
  let t1 = ((60, 690), (66, 676), (78, 676), (92, 690), (114, 722), (116, 730), (108, 734),
    (88, 706), (68, 692))
  draw.line(..t1.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e0e0e0"), stroke: ln)
  draw.line(P(68, 682), P(108, 730), stroke: ln2)
  draw.content(P(78, 748), text(size: 7pt)[11], anchor: "center")
  // 12：短锥状
  let t2 = ((140, 720), (148, 706), (160, 706), (172, 720), (184, 736), (180, 742),
    (164, 730), (148, 724))
  draw.line(..t2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e0e0e0"), stroke: ln)
  draw.line(P(150, 712), P(178, 738), stroke: ln2)
  draw.content(P(164, 748), text(size: 7pt)[12], anchor: "center")
  scalebar(100, 200, 730, ticks: 5, label: "5cm")

  // 左上角小标签 1（A 下方编号）
  draw.content(P(180, 108), text(size: 7pt)[1], anchor: "center")
  draw.content(P(524, 70), text(size: 7pt)[2], anchor: "center")
  draw.content(P(250, 260), text(size: 7pt)[C], anchor: "center")
})
