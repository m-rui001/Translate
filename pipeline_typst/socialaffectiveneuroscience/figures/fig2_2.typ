// =====================================================================
// 图 2.2 —— Sato 等（2016）研究：食物与马赛克阈下启动
// 原图：fig2_2.png（597×551 px）
// 上：Food（汉堡照片，矢量示意）vs Mosaic 刺激；
// 左下：阈下 Food/Mosaic 偏好柱状图；右下：偏好差与外部进食倾向散点图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 597
#let PH = 551
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部：Food / Mosaic ----------
  draw.content(P(160, 18), text(size: 14pt)[食物], anchor: "center")
  draw.content(P(430, 18), text(size: 14pt)[马赛克], anchor: "center")
  // Food 照片（汉堡矢量示意）
  draw.rect(P(73, 36), P(249, 211), fill: rgb("#f4ede1"), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  draw.circle(P(161, 164), radius: (66 * u, 18 * u), fill: rgb("#e8e4dc"), stroke: (paint: rgb("#b8b2a8"), thickness: 1pt)) // 盘子
  // 下层面包
  draw.line(P(104, 168), P(218, 168), P(210, 190), P(112, 190), close: true, fill: rgb("#d79a45"), stroke: none)
  // 肉饼
  draw.line(P(100, 152), P(222, 152), P(216, 171), P(106, 171), close: true, fill: rgb("#6b3f22"), stroke: none)
  // 生菜与芝士
  draw.line(P(96, 140), P(226, 140), P(214, 155), P(108, 155), close: true, fill: rgb("#7aa832"), stroke: none)
  draw.line(P(108, 136), P(214, 136), P(204, 151), P(118, 151), close: true, fill: rgb("#f2c230"), stroke: none)
  // 上层面包（半圆顶 + 芝麻）
  draw.bezier(P(100, 136), P(104, 86), P(120, 132), P(130, 108), stroke: none)
  draw.line(P(100, 136), P(104, 112), P(120, 92), P(162, 82), P(202, 94), P(220, 114), P(226, 136),
    close: true, fill: rgb("#e0a552"), stroke: none)
  for (sx, sy) in ((130, 106), (148, 98), (168, 95), (188, 101), (204, 112), (124, 120), (152, 110), (178, 108)) {
    draw.circle(P(sx, sy), radius: 2.2 * u, fill: rgb("#f7e3b6"), stroke: none)
  }

  // Mosaic 马赛克方块阵（16×12 的确定性色块）
  draw.rect(P(299, 36), P(478, 211), fill: rgb("#f7f5ef"), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  let palette = (rgb("#5a4324"), rgb("#7b5b2e"), rgb("#a98a46"), rgb("#c9ad62"), rgb("#e0cf9a"),
    rgb("#f3ecd8"), rgb("#8b9a4a"), rgb("#b7a05a"), rgb("#d8c07a"), rgb("#39301f"))
  let k = 3
  for i in range(0, 15) {
    for j in range(0, 12) {
      k = calc.rem(k * 7 + 5, 101)
      let c = palette.at(calc.rem(k, palette.len()))
      draw.rect(P(301 + i * 11.7, 38 + j * 14.2), P(301 + (i + 1) * 11.7, 38 + (j + 1) * 14.2), fill: c, stroke: none)
    }
  }
  draw.content(P(273, 126), text(size: 11pt, weight: "bold")[对比], anchor: "center")

  // ---------- 左下：阈下偏好柱状图 ----------
  draw.content(P(120, 246), text(size: 13pt, weight: "bold")[阈下], anchor: "center")
  let vy(v) = 500 - (v - 4.0) / 0.8 * 250
  draw.line(P(32, 250), P(32, 500), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(32, 500), P(268, 500), stroke: (paint: black, thickness: 1.2pt))
  for (v, y) in ((4.0, 500), (4.2, 437.5), (4.4, 375), (4.6, 312.5), (4.8, 250)) {
    draw.line(P(32, y), P(42, y), stroke: (paint: black, thickness: 1pt))
    draw.content(P(26, y), text(size: 9pt)[#v], anchor: "east")
  }
  draw.content(P(14, 380), rotate(-90deg, reflow: true, text(size: 10pt)[偏好]), anchor: "center")
  // 柱与误差棒
  let bar(cx, v, err, fill) = {
    let y = vy(v)
    draw.rect(P(cx - 18, y), P(cx + 18, 500), fill: fill, stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx, vy(v + err)), P(cx, vy(v - err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 7, vy(v + err)), P(cx + 7, vy(v + err)), stroke: (paint: black, thickness: 1pt))
    draw.line(P(cx - 7, vy(v - err)), P(cx + 7, vy(v - err)), stroke: (paint: black, thickness: 1pt))
  }
  bar(106, 4.48, 0.13, rgb("#8a8a8a"))
  bar(158, 4.38, 0.11, white)
  draw.line(P(104, 292), P(104, 274), P(154, 274), P(154, 292), stroke: (paint: black, thickness: 1pt))
  draw.content(P(128, 262), text(size: 12pt, weight: "bold")[\*], anchor: "center")
  draw.content(P(106, 531), text(size: 10pt)[食物], anchor: "center")
  draw.content(P(158, 531), text(size: 10pt)[马赛克], anchor: "center")
  // 图例
  draw.rect(P(182, 250), P(258, 302), fill: white, stroke: (paint: black, thickness: 1pt))
  draw.rect(P(190, 260), P(204, 274), fill: rgb("#8a8a8a"), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(210, 267), text(size: 9pt)[食物], anchor: "west")
  draw.rect(P(190, 282), P(204, 296), fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(210, 289), text(size: 9pt)[马赛克], anchor: "west")

  // ---------- 右下：散点图 ----------
  draw.line(P(326, 250), P(326, 500), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(326, 500), P(563, 500), stroke: (paint: black, thickness: 1.2pt))
  for v in (1, 2, 3, 4, 5) {
    let y = 500 - (v - 1) * 62.5
    draw.line(P(326, y), P(334, y), stroke: (paint: black, thickness: 1pt))
    draw.content(P(320, y), text(size: 9pt)[#v], anchor: "east")
  }
  for (x, v) in ((326, -0.5), (390, 0), (454, 0.5), (518, 1)) {
    draw.line(P(x, 500), P(x, 492), stroke: (paint: black, thickness: 1pt))
    draw.content(P(x, 516), text(size: 9pt)[#v], anchor: "center")
  }
  draw.content(P(304, 375), rotate(-90deg, reflow: true, text(size: 10pt)[外食]), anchor: "center")
  draw.content(P(445, 532), text(size: 10pt)[潜意识偏好差异], anchor: "center")
  // 散点（按原图像素坐标量取）
  let pts = ((381,392),(388,340),(394,369),(398,317),(401,335),(401,410),(404,300),(407,323),
    (413,323),(414,340),(414,369),(414,381),(423,306),(423,323),(426,300),(427,323),(427,358),
    (431,352),(443,306),(446,410),(449,300),(459,392),(465,335),(468,300),(468,340),(470,352),
    (471,311),(478,352),(481,306),(504,271),(517,307),(517,310))
  for (x, y) in pts {
    draw.circle(P(x, y), radius: 3.0 * u, fill: black, stroke: none)
  }
  // 回归线
  draw.line(P(368, 392), P(532, 314), stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(530, 298), text(size: 14pt, weight: "bold")[\*], anchor: "center")
})
