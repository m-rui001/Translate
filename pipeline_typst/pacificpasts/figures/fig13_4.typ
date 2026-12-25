// 图 13.4　女子树皮布的登记标签（大英博物馆 Oc1901,0723.44，原图 948×376 px）
// 语义：19 世纪博物馆藏品登记卡：左栏购入信息，中栏产地与采集者，右栏编号、
// 树皮布纹样/蜥蜴图案手绘及尺寸。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 9.48cm, height: 3.76cm, margin: 0pt)
#set text(font: ("Segoe Script", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#let W = 948
#let H = 376
#let u = 0.01cm
#let P(x, y) = (x * u, -y * u)

#let paper = rgb(247, 245, 233)
#let brown = rgb(86, 52, 28)
#let sepia = rgb(140, 96, 48)
#let fox = rgb(200, 150, 78)

#let hand(x, y, s, sz: 6.6pt, col: brown, anchor: "west", angle: 0deg) = {
  let body = text(font: "Segoe Script", size: sz, fill: col, s)
  if angle != 0deg { body = rotate(angle, reflow: true, body) }
  draw.content(P(x, y), body, anchor: anchor)
}

// 纸张陈旧斑点
#let specks = {
  for i in range(60) {
    let h = calc.sin(i * 12.9898) * 43758.5453
    let f = h - calc.floor(h)
    let g = calc.sin(i * 7.233 + 1.7) * 43758.5453
    let f2 = g - calc.floor(g)
    let x = 300 + f * 640
    let y = 20 + f2 * 330
    let r = 0.8 + f * 2.4
    draw.circle(P(x, y), radius: r * u, fill: fox.transparentize(60%), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: paper, stroke: none)
  specks

  // 分栏竖线
  draw.line(P(305, 0), P(305, 376), stroke: (paint: rgb(150, 140, 120), thickness: 0.5pt))
  draw.line(P(860, 0), P(860, 376), stroke: (paint: rgb(150, 140, 120), thickness: 0.5pt))

  // 左栏：购入信息
  hand(205, 172, "购得", sz: 8.0pt, anchor: "center")
  hand(205, 207, "1901", sz: 7.4pt, anchor: "center")
  hand(202, 243, "Rev. W. H. Abbott", sz: 7.2pt, anchor: "center")

  // 中栏：产地、品名、采集地与编号
  hand(365, 28, "英属新几内亚", sz: 7.2pt)
  hand(370, 82, "一条树皮布", sz: 8.0pt)
  hand(880, 28, "1901", sz: 7.0pt, anchor: "center")
  hand(880, 62, "7-23", sz: 7.0pt, anchor: "center")
  hand(880, 98, "44", sz: 7.4pt, anchor: "center")
  hand(345, 315, "W. G. Lawes", sz: 6.6pt)
  hand(385, 348, "科林伍德湾", sz: 7.2pt)

  // 右栏：纹样与蜥蜴的手绘图（细墨线框）
  draw.line(P(600, 125), P(832, 122), stroke: (paint: brown, thickness: 0.8pt))
  draw.line(P(832, 122), P(834, 335), stroke: (paint: brown, thickness: 0.8pt))
  draw.line(P(834, 335), P(600, 335), stroke: (paint: brown, thickness: 0.8pt))
  draw.line(P(600, 335), P(600, 125), stroke: (paint: brown, thickness: 0.8pt))

  // 蜥蜴：身体、头、四肢与趾
  draw.line(
    P(662, 142), P(672, 136), P(683, 143), P(686, 160), P(690, 185), P(694, 215),
    P(692, 245), P(688, 276), P(685, 310), P(678, 330), P(672, 310), P(668, 285),
    P(665, 260), P(660, 230), P(655, 200), P(650, 170), P(650, 152), close: true,
    fill: sepia, stroke: (paint: brown, thickness: 1.0pt),
  )
  draw.line(P(672, 138), P(672, 330), stroke: (paint: brown, thickness: 1.5pt))
  // 四肢
  for (a, b, c, d) in (
    (652, 165, 626, 158), (650, 180, 628, 196), (692, 160, 720, 150), (694, 180, 718, 196),
    (658, 252, 628, 266), (656, 270, 636, 282), (688, 248, 716, 260), (688, 265, 712, 280),
  ) {
    draw.line(P(a, b), P(c, d), stroke: (paint: sepia, thickness: 2.4pt))
    // 趾爪
    draw.line(P(c, d), P(c - 6, d - 5), stroke: (paint: brown, thickness: 1.0pt))
    draw.line(P(c, d), P(c - 2, d - 8), stroke: (paint: brown, thickness: 1.0pt))
    draw.line(P(c, d), P(c + 6, d - 6), stroke: (paint: brown, thickness: 1.0pt))
  }
  // 体表斑点
  for (x, y) in ((668, 175), (678, 190), (665, 205), (672, 220), (680, 235), (670, 248), (676, 262), (668, 150)) {
    draw.circle(P(x, y), radius: 1.8 * u, fill: brown, stroke: none)
  }

  // 右侧一列小纹样：圆圈放射纹、菱形纹、涡纹、扇形纹
  // 圆形放射纹
  draw.circle(P(738, 143), radius: 11 * u, fill: none, stroke: (paint: brown, thickness: 0.8pt))
  for i in range(0, 8) {
    let a = i * 45deg
    draw.line(P(738 + 3 * calc.cos(a), 143 + 3 * calc.sin(a)), P(738 + 10 * calc.cos(a), 143 + 10 * calc.sin(a)), stroke: (paint: brown, thickness: 0.7pt))
  }
  // 菱形纹（上下两个）
  for (cx, cy) in ((732, 180), (742, 236)) {
    draw.line(P(cx, cy - 12), P(cx + 12, cy), P(cx, cy + 12), P(cx - 12, cy), close: true, fill: sepia.transparentize(30%), stroke: (paint: brown, thickness: 0.9pt))
    draw.line(P(cx - 7, cy), P(cx, cy - 7), P(cx + 7, cy), P(cx, cy + 7), close: true, stroke: (paint: brown, thickness: 0.7pt))
  }
  // 涡纹/团花
  for k in range(0, 4) {
    let a = k * 90deg
    draw.line(P(738, 212), P(738 + 12 * calc.cos(a), 212 + 12 * calc.sin(a)), stroke: (paint: brown, thickness: 3.0pt))
  }
  draw.circle(P(738, 212), radius: 4 * u, fill: brown, stroke: none)
  // 扇形纹（下方两枚）
  for (cx, cy) in ((752, 272), (748, 306)) {
    for k in range(-3, 4) {
      draw.line(P(cx, cy + 10), P(cx + k * 4, cy - 8 + calc.abs(k) * 1.2), stroke: (paint: brown, thickness: 1.4pt))
    }
  }

  // 尺寸标注
  hand(637, 360, "46\"×25\"", sz: 5.6pt, col: rgb(30, 30, 30))
})
