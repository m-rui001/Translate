// =====================================================================
// 图 6.10 —— 按刺激内容、效价与观看者性别在右侧顶部记录的 ERP
// 原图：fig6_10.png（461×615 px）
// 上：HUMANS（人物场景）+ P2 波形（POS./NEG. × women/men 四色曲线）；
// 下：SCENES（无生命场景）+ P2 波形（四色曲线）；
// 两幅场景照片以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 461
#let PH = 615
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 通用 ERP 波形：基线 y0，时间 0–800 ms 映射到 x0..x1
#let wave(x0, x1, y0, pts, col, thick: 1.5pt) = {
  let path = ()
  for (t, v) in pts {
    let x = x0 + (x1 - x0) * t / 800
    path.push(P(x, y0 + v))
  }
  draw.catmull(..path, stroke: (paint: col, thickness: thick))
}

// 坐标轴：P2 标签、基线、时间刻度
#let axes(x0, x1, y0, label) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 1pt))
  draw.line(P(x0, y0 - 48), P(x0, y0 + 52), stroke: (paint: black, thickness: 1pt))
  for (i, v) in (4, 2, 0, -2, -4).enumerate() {
    let y = y0 - 40 + i * 20
    draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x0 - 6, y), text(size: 5.6pt)[#v], anchor: "east")
  }
  for (t, lab) in ((0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800")) {
    let x = x0 + (x1 - x0) * t / 800
    draw.line(P(x, y0), P(x, y0 + 5), stroke: (paint: black, thickness: 0.8pt))
    draw.content(P(x, y0 + 13), text(size: 5.8pt)[#lab], anchor: "center")
  }
  draw.content(P(x0 + 35, y0 - 45), text(size: 9.6pt)[P2], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 上半：HUMANS =================
  draw.content(P(20, 18), text(size: 12pt, weight: "bold")[人类], anchor: "west")
  axes(40, 245, 132, "人类")

  // 四组波形（POS. women 粉、POS. men 红、NEG. women 深蓝、NEG. men 黑）
  let hpos = ((0,2),(80,-6),(150,-18),(210,-46),(270,-10),(330,18),(400,22),(500,18),(600,22),(700,12),(800,0))
  let hneg = ((0,2),(80,6),(150,4),(240,32),(320,48),(400,42),(480,34),(560,26),(640,18),(720,8),(800,0))
  // 粉色 POS women（早期峰最高）
  wave(40, 245, 132, ((0,0),(80,-4),(150,-12),(210,-54),(270,-20),(330,4),(400,8),(480,10),(560,4),(640,-6),(720,-16),(800,-22)), rgb("#e83e8c"))
  wave(40, 245, 132, ((0,2),(80,2),(150,-10),(210,-42),(270,-8),(330,12),(400,16),(480,14),(560,10),(640,2),(720,-6),(800,-12)), rgb("#c00000"))
  // 深蓝 NEG women
  wave(40, 245, 132, ((0,0),(80,0),(150,-4),(210,6),(270,42),(330,58),(400,62),(480,56),(560,50),(640,38),(720,26),(800,14)), rgb("#1f2f8a"))
  // 黑色 NEG men
  wave(40, 245, 132, ((0,0),(80,4),(150,8),(210,28),(270,50),(330,66),(400,70),(480,64),(560,52),(640,38),(720,24),(800,10)), black)

  // 顶部人物照片（情侣，矢量示意）
  draw.rect(P(172, 20), P(300, 118), fill: rgb("#d9d2c4"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.circle(P(212, 62), radius: (22 * u, 24 * u), fill: rgb("#e8c3a2"), stroke: none)
  draw.line(P(190, 56), P(200, 36), P(228, 34), P(238, 52), P(226, 46), P(204, 46), close: true, fill: rgb("#c9a25e"), stroke: none)
  draw.circle(P(255, 56), radius: (20 * u, 22 * u), fill: rgb("#dcb896"), stroke: none)
  draw.line(P(236, 48), P(244, 30), P(270, 30), P(278, 46), P(264, 40), P(246, 40), close: true, fill: rgb("#6b4a2e"), stroke: none)
  draw.line(P(194, 88), P(232, 80), P(236, 118), P(186, 118), close: true, fill: rgb("#4f6a94"), stroke: none)
  draw.line(P(240, 84), P(270, 84), P(276, 118), P(238, 118), close: true, fill: rgb("#e3e3e3"), stroke: none)

  // 图例
  draw.line(P(310, 92), P(345, 92), stroke: (paint: rgb("#e83e8c"), thickness: 1.8pt))
  draw.content(P(352, 92), text(size: 9pt)[正性女性], anchor: "west")
  draw.line(P(310, 116), P(345, 116), stroke: (paint: rgb("#c00000"), thickness: 1.8pt))
  draw.content(P(352, 116), text(size: 9pt)[正性男性], anchor: "west")
  draw.line(P(310, 160), P(345, 160), stroke: (paint: rgb("#1f2f8a"), thickness: 1.8pt))
  draw.content(P(352, 160), text(size: 9pt)[负性女性], anchor: "west")
  draw.line(P(310, 184), P(345, 184), stroke: (paint: black, thickness: 1.8pt))
  draw.content(P(352, 184), text(size: 9pt)[负性男性], anchor: "west")

  // ================= 下半：SCENES =================
  draw.content(P(20, 292), text(size: 12pt, weight: "bold")[场景], anchor: "west")
  axes(40, 245, 420, "场景")

  let spt_pos = ((0,0),(80,-2),(150,-6),(200,-10),(260,8),(330,24),(400,30),(480,26),(560,20),(640,14),(720,8),(800,2))
  let spt_neg = ((0,0),(80,2),(150,8),(200,22),(260,42),(330,56),(400,64),(480,60),(560,48),(640,36),(720,24),(800,12))
  wave(40, 245, 420, ((0,0),(80,-4),(150,-12),(200,-16),(260,2),(330,16),(400,20),(480,18),(560,12),(640,6),(720,0),(800,-4)), rgb("#e07b1a"))
  wave(40, 245, 420, ((0,0),(80,-2),(150,-8),(200,-10),(260,8),(330,22),(400,26),(480,22),(560,16),(640,10),(720,4),(800,0)), rgb("#1e8a3a"))
  wave(40, 245, 420, ((0,0),(80,2),(150,10),(200,30),(260,54),(330,72),(400,78),(480,74),(560,62),(640,48),(720,34),(800,20)), rgb("#9a9a9a"))
  wave(40, 245, 420, ((0,0),(80,4),(150,10),(200,26),(260,46),(330,60),(400,66),(480,60),(560,48),(640,34),(720,22),(800,10)), rgb("#1f2f8a"))

  // 场景照片（大笑的两名女性，矢量示意）
  draw.rect(P(198, 288), P(328, 384), fill: rgb("#c9d8c0"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.circle(P(240, 325), radius: (20 * u, 22 * u), fill: rgb("#7a4a2e"), stroke: none)
  draw.circle(P(238, 332), radius: (14 * u, 16 * u), fill: rgb("#5a3a22"), stroke: none)
  draw.circle(P(285, 340), radius: (20 * u, 22 * u), fill: rgb("#6b3f26"), stroke: none)
  draw.circle(P(283, 346), radius: (14 * u, 16 * u), fill: rgb("#c98a5a"), stroke: none)
  draw.line(P(205, 365), P(255, 355), P(265, 384), P(200, 384), close: true, fill: rgb("#3f6a8a"), stroke: none)
  draw.line(P(258, 366), P(320, 372), P(324, 384), P(256, 384), close: true, fill: rgb("#2d4f6a"), stroke: none)

  // 图例
  draw.line(P(310, 408), P(345, 408), stroke: (paint: rgb("#e07b1a"), thickness: 1.8pt))
  draw.content(P(352, 408), text(size: 9pt)[正性女性], anchor: "west")
  draw.line(P(310, 432), P(345, 432), stroke: (paint: rgb("#1e8a3a"), thickness: 1.8pt))
  draw.content(P(352, 432), text(size: 9pt)[正性男性], anchor: "west")
  draw.line(P(310, 476), P(345, 476), stroke: (paint: rgb("#9a9a9a"), thickness: 1.8pt))
  draw.content(P(352, 476), text(size: 9pt)[负性女性], anchor: "west")
  draw.line(P(310, 500), P(345, 500), stroke: (paint: rgb("#1f2f8a"), thickness: 1.8pt))
  draw.content(P(352, 500), text(size: 9pt)[负性男性], anchor: "west")
})
