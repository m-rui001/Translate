// =====================================================================
// 图 8.39 —— 滚筒印章及其印痕（a–i，灰阶照片矢量示意）
// 原图：figures/fig_8.39.jpg（736×382）
// 说明：横长方形为印痕（滚印展开），旁附短小柱状/方形印章实物：
//   a 植物叶枝纹带；b 棕榈树、有角动物（羱羊）与人物；c 圆柱印章 +
//   动物与棕榈；d 翼兽/狮鹫与树；e 两块长方印章（动物交缠）；
//   f 圆柱印章 + 人物与列兽/棕榈；g 叶枝纹带；h 圆柱印章 + 有角
//   动物与人物；i 圆柱印章 + 神庙立面/成排建筑。各印痕下有 a–i 标号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 736
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let g1 = rgb("#a4a4a0")
#let g2 = rgb("#c0c0bc")
#let gd = rgb("#5a5a56")
#let ln = (paint: rgb("#3a3a36"), thickness: 0.55pt)

// 印痕底板（灰阶，带上下边框）
#let scene(x0, y0, x1, y1, body) = {
  let h = y1 - y0
  draw.rect(P(x0, y0), P(x1, y1), fill: g2, stroke: (paint: gd, thickness: 0.6pt), radius: 1.5 * u)
  draw.line(P(x0, y0), P(x1, y0), stroke: (paint: gd, thickness: 1pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: (paint: gd, thickness: 1pt))
  body(x0, y0, x1, y1)
}
// 圆柱印章实物（短竖柱，顶端略圆）
#let cyl(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#b8b8b4"), stroke: (paint: gd, thickness: 0.6pt), radius: 2 * u)
  draw.line(P(x0 + 2, y0 + 3), P(x1 - 2, y0 + 3), stroke: (paint: rgb("#e2e2de"), thickness: 1.2pt))
  for k in range(3) { draw.line(P(x0 + 3 + k * 4, y0 + 10 + k * 12), P(x1 - 3 - k * 2, y0 + 16 + k * 12), stroke: (paint: gd, thickness: 0.5pt)) }
}
// 竖直植物/叶枝
#let frond(x, y, s: 1, dir: 1) = {
  draw.line(P(x, y), P(x, y - 26 * s), stroke: (paint: gd, thickness: 0.9pt))
  for k in range(4) {
    let yy = y - 4 * s - k * 6 * s
    draw.line(P(x, yy), P(x + dir * 7 * s, yy - 5 * s), stroke: (paint: gd, thickness: 0.7pt))
    draw.line(P(x, yy), P(x - dir * 7 * s, yy - 5 * s), stroke: (paint: gd, thickness: 0.7pt))
  }
}
// 棕榈树
#let palm(x, y, s: 1) = {
  draw.line(P(x, y), P(x, y - 30 * s), stroke: (paint: gd, thickness: 1pt))
  for k in range(5) {
    let ang = (-72 + k * 36) * 1deg
    draw.line(P(x, y - 30 * s), P(x + 13 * s * calc.cos(ang), y - 30 * s - 11 * s * calc.sin(ang) - 3 * s),
      stroke: (paint: gd, thickness: 0.8pt))
  }
}
// 有角动物（羱羊/鹿，侧视，简笔）
#let ibex(x, y, s: 1, dir: 1) = {
  let c = rgb("#6a6a66")
  draw.line(P(x - 10 * s, y), P(x, y - 6 * s), P(x + 8 * s, y - 2 * s), P(x + 8 * s, y + 5 * s),
    P(x - 6 * s, y + 4 * s), close: true, fill: c, stroke: none)
  // 腿
  for dx in (-7, -3, 4, 7) { draw.line(P(x + dx * s, y + 3 * s), P(x + dx * s, y + 13 * s), stroke: (paint: c, thickness: 1.1pt)) }
  // 头与长角
  draw.line(P(x + 7 * s, y - 3 * s), P(x + 12 * s, y - 8 * s), stroke: (paint: c, thickness: 1.4pt))
  draw.line(P(x + 13 * s, y - 9 * s), P(x + 9 * s, y - 16 * s), P(x + 2 * s, y - 16 * s), stroke: (paint: c, thickness: 0.9pt))
}
// 站立人物（长袍、侧立）
#let person(x, y, s: 1, dark: false) = {
  let c = if dark { rgb("#3e3e3a") } else { rgb("#6e6e6a") }
  draw.line(P(x - 3 * s, y - 6 * s), P(x + 3 * s, y - 6 * s), P(x + 3 * s, y + 10 * s), P(x - 3 * s, y + 10 * s), close: true,
    fill: c, stroke: none)
  draw.circle(P(x, y - 9 * s), radius: 2.6 * s * u, fill: c, stroke: none)
}
// 翼兽/狮鹫（侧视）
#let griffin(x, y, s: 1) = {
  let c = rgb("#5a5a56")
  draw.line(P(x - 14 * s, y - 2 * s), P(x - 4 * s, y - 8 * s), P(x + 12 * s, y - 4 * s), P(x + 14 * s, y + 2 * s),
    P(x + 4 * s, y + 5 * s), P(x - 12 * s, y + 4 * s), close: true, fill: c, stroke: none)
  for dx in (-10, -5, 6, 11) { draw.line(P(x + dx * s, y + 4 * s), P(x + dx * s, y + 14 * s), stroke: (paint: c, thickness: 1.1pt)) }
  // 抬头/鸟首
  draw.line(P(x + 4 * s, y - 6 * s), P(x + 12 * s, y - 12 * s), P(x + 18 * s, y - 10 * s), stroke: (paint: c, thickness: 1.4pt))
  // 翼
  draw.line(P(x - 6 * s, y - 7 * s), P(x + 2 * s, y - 18 * s), P(x + 8 * s, y - 8 * s), close: true, fill: rgb("#7a7a76"), stroke: none)
  draw.line(P(x - 4 * s, y - 8 * s), P(x + 2 * s, y - 15 * s), stroke: (paint: rgb("#c8c8c4"), thickness: 0.6pt))
}
// 文字标号 a–i
#let lab(x, y, s) = draw.content(P(x, y), text(size: 9.5pt)[#s], anchor: "west")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第一行：a、b、c =================
  // a：植物叶枝纹带
  scene(4, 8, 200, 62, (x0, y0, x1, y1) => {
    for k in range(8) { frond(x0 + 16 + k * 24, y1 - 6, s: 1.05, dir: if calc.even(k) { 1 } else { -1 }) }
    // 上缘横线纹
    draw.line(P(x0, y0 + 8), P(x1, y0 + 8), stroke: (paint: gd, thickness: 1.2pt))
  })
  lab(14, 74, "a")

  // b：棕榈 + 人物 + 有角动物
  scene(202, 8, 400, 62, (x0, y0, x1, y1) => {
    palm(x0 + 30, y1 - 4, s: 1.2)
    palm(x0 + 110, y1 - 4, s: 1.2)
    palm(x0 + 172, y1 - 4, s: 1.1)
    person(x0 + 58, y0 + 34, s: 1.0)
    person(x0 + 78, y0 + 34, s: 1.0)
    ibex(x0 + 92, y0 + 32, s: 1.0)
    ibex(x0 + 138, y0 + 32, s: 1.0)
    ibex(x0 + 148, y0 + 48, s: 0.9)
  })
  lab(214, 74, "b")

  // c：圆柱印章 + 动物与棕榈
  cyl(412, 12, 438, 62)
  scene(446, 8, 580, 62, (x0, y0, x1, y1) => {
    palm(x0 + 14, y1 - 4, s: 1.0)
    ibex(x0 + 40, y0 + 36, s: 0.95)
    ibex(x0 + 72, y0 + 34, s: 0.95)
    person(x0 + 96, y0 + 34, s: 0.95)
    ibex(x0 + 118, y0 + 36, s: 0.95)
  })
  lab(500, 74, "c")

  // ================= 第二行：d、e、f =================
  // d：翼兽与树（两对）
  scene(4, 76, 200, 130, (x0, y0, x1, y1) => {
    frond(x0 + 100, y1 - 10, s: 0.9, dir: 1)
    griffin(x0 + 34, y0 + 32, s: 0.95)
    griffin(x0 + 70, y0 + 34, s: 0.95)
    griffin(x0 + 134, y0 + 34, s: 0.95)
    griffin(x0 + 170, y0 + 32, s: 0.95)
  })
  lab(14, 142, "d")

  // e：两块长方印章（动物交缠）
  for bx in (216, 306) {
    draw.rect(P(bx, 78), P(bx + 88, 130), fill: rgb("#b0b0ac"), stroke: (paint: gd, thickness: 0.8pt), radius: 1.5 * u)
    draw.rect(P(bx + 3, 81), P(bx + 85, 127), fill: rgb("#9e9e9a"), stroke: (paint: gd, thickness: 0.5pt))
    // 交缠的角兽
    ibex(bx + 24, 104, s: 1.0)
    ibex(bx + 62, 108, s: 0.95)
    draw.line(P(bx + 10, 92), P(bx + 42, 116), P(bx + 78, 92), stroke: (paint: gd, thickness: 1.2pt))
    draw.line(P(bx + 10, 116), P(bx + 42, 96), P(bx + 78, 116), stroke: (paint: gd, thickness: 1.2pt))
    person(bx + 44, 92, s: 0.85, dark: true)
  }
  lab(260, 142, "e")

  // f：圆柱印章 + 人物与列兽/棕榈
  cyl(420, 80, 444, 130)
  scene(450, 76, 644, 130, (x0, y0, x1, y1) => {
    person(x0 + 14, y0 + 34, s: 0.95, dark: true)
    palm(x0 + 32, y1 - 4, s: 0.85)
    ibex(x0 + 52, y0 + 36, s: 0.9)
    ibex(x0 + 78, y0 + 34, s: 0.9)
    ibex(x0 + 104, y0 + 36, s: 0.9)
    ibex(x0 + 130, y0 + 34, s: 0.9)
    person(x0 + 154, y0 + 34, s: 0.95, dark: true)
    palm(x0 + 174, y1 - 4, s: 0.85)
  })
  lab(462, 146, "f")

  // ================= 第三行：g、h、i =================
  // g：叶枝纹带
  scene(4, 142, 200, 192, (x0, y0, x1, y1) => {
    for k in range(9) { frond(x0 + 14 + k * 21, y1 - 5, s: 0.95, dir: if calc.even(k) { 1 } else { -1 }) }
  })
  lab(14, 204, "g")

  // h：圆柱印章 + 有角动物 + 人物
  cyl(212, 146, 236, 192)
  scene(242, 142, 412, 192, (x0, y0, x1, y1) => {
    ibex(x0 + 22, y0 + 34, s: 0.9)
    person(x0 + 52, y0 + 32, s: 0.95)
    ibex(x0 + 80, y0 + 34, s: 0.9)
    ibex(x0 + 112, y0 + 34, s: 0.9)
    person(x0 + 142, y0 + 32, s: 0.95)
    ibex(x0 + 162, y0 + 34, s: 0.85)
  })
  lab(272, 204, "h")

  // i：圆柱印章 + 神庙立面/成排建筑
  cyl(440, 146, 466, 192)
  scene(472, 142, 656, 192, (x0, y0, x1, y1) => {
    // 成排柱廊/门神立面
    for k in range(7) {
      let bx = x0 + 10 + k * 24
      draw.rect(P(bx, y0 + 10), P(bx + 16, y1 - 10), fill: rgb("#8e8e8a"), stroke: (paint: gd, thickness: 0.6pt))
      draw.line(P(bx + 3, y0 + 12), P(bx + 3, y1 - 12), stroke: (paint: rgb("#d8d8d4"), thickness: 1.1pt))
      draw.line(P(bx + 13, y0 + 12), P(bx + 13, y1 - 12), stroke: (paint: gd, thickness: 1pt))
      draw.rect(P(bx - 2, y0 + 6), P(bx + 18, y0 + 11), fill: rgb("#6e6e6a"), stroke: none)
    }
    draw.line(P(x0, y0 + 40), P(x1, y0 + 40), stroke: (paint: gd, thickness: 1pt))
  })
  lab(524, 204, "i")
})
