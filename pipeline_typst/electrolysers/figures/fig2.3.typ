// 图 2.3：势阱 φ(x) 中的粒子群：外力 F 使分布向右侧偏移，右侧粒子在扩散作用下向左输运
// 原图 1117 × 455 px；浅蓝/深蓝圆表示不同高度（势能）处的粒子
#set page(width: 10cm, height: 10 * 455 / 1117 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1117
#let H = 455
#let CW = 10
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#6ea6ce")
#let c-blue-l = rgb("#bcd6ed")
#let c-edge = rgb("#1b5d8e")

// 实心箭头
#let _arrow(a, b, thickness: 1.5pt, scale: 1.2) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

// 单个粒子（半径 22 px）
#let _particle(x, y, dark: false) = {
  draw.circle(P(x, y), radius: 22 * u,
    fill: if dark { c-blue } else { c-blue-l }, stroke: 0.8pt + c-edge)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 势阱曲线 φ(x)
  let bowl = ((74, 190), (110, 217), (160, 245), (210, 270), (260, 292),
    (310, 312), (360, 329), (410, 345), (460, 354), (510, 360),
    (560, 366), (610, 367), (660, 362), (710, 353), (760, 342),
    (810, 325), (860, 308), (910, 290), (960, 266), (1010, 236),
    (1060, 204), (1077, 192))
  draw.line(..bowl.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-blue)

  // 粒子群（自下而上绘制，上方粒子覆盖下方粒子）
  _particle(646, 290)
  _particle(536, 266)
  _particle(604, 248, dark: true)
  _particle(498, 238)
  _particle(344, 232, dark: true)
  _particle(732, 224)
  _particle(494, 222)
  _particle(386, 214)
  _particle(688, 212, dark: true)
  _particle(562, 206, dark: true)
  _particle(232, 206)
  _particle(624, 202)
  _particle(946, 198, dark: true)
  _particle(456, 196)
  _particle(302, 190)
  _particle(606, 188, dark: true)
  _particle(690, 182)
  _particle(466, 176, dark: true)
  _particle(646, 174, dark: true)
  _particle(834, 172, dark: true)
  _particle(716, 170)
  _particle(494, 164, dark: true)
  _particle(542, 164)
  _particle(384, 160)
  _particle(904, 156, dark: true)
  _particle(354, 152)
  _particle(774, 150)
  _particle(602, 148)
  _particle(74, 146)
  _particle(562, 144, dark: true)
  _particle(424, 136, dark: true)
  _particle(672, 132)
  _particle(986, 124, dark: true)
  _particle(646, 114, dark: true)
  _particle(508, 104)
  _particle(758, 100)

  // 力 F 及其箭头（左侧粒子受向右推力）
  draw.content(P(53, 44), text(size: 12pt)[$F$], anchor: "center")
  _arrow(P(95, 146), P(164, 146))

  // 右侧粒子受向左的扩散“推力”（箭头指向左）
  draw.line(P(966, 121), P(908, 121), stroke: 1.5pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.2)))

  // 势函数符号、原点与坐标轴
  draw.content(P(1054, 254), text(size: 12pt)[$phi.alt$], anchor: "center")
  draw.content(P(591, 404), text(size: 12pt)[0], anchor: "center")
  _arrow(P(625, 405), P(863, 405))
  draw.content(P(897, 409), text(size: 12pt)[$x$], anchor: "center")
})
