// =====================================================================
// 图 7.1 —— 平底一维浅水方程示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.1.png（799×337 px）
//
// 画面要素：
//   * 蓝线：自由表面（Free surface），在 x 处形成波峰；虚线为未扰动面；
//   * 底部：洋底/大气底界（Bottom of ocean or atmosphere），带双向箭头标出 H；
//   * h 为局地水深，dh/dt 为自由表面升降速率；
//   * 红色 x 与 x+Δx 两处给出水平速度 u(x)、u(x+Δx)。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 799
#let H = 337
#let u = 12.5 / W
#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let rtext(angle, body) = text(rotate(angle, reflow: true, body))

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")

#let surf = (
    (48, 128), (60, 131), (72, 134), (84, 137), (96, 140), (108, 140),
    (120, 140), (132, 139), (144, 138), (156, 136), (168, 134), (180, 132),
    (192, 131), (204, 129), (216, 127), (228, 124), (240, 122), (252, 120),
    (264, 118), (276, 116), (288, 114), (300, 112), (312, 110), (396, 98),
    (408, 97), (420, 96), (432, 94), (444, 94), (456, 94), (468, 94),
    (480, 94), (492, 96), (504, 98), (552, 109), (588, 116), (600, 120),
    (612, 122), (624, 126), (636, 128), (648, 130), (660, 131), (672, 132),
    (684, 133), (696, 134), (708, 134), (720, 133), (732, 130), (744, 128),
    (756, 126), (768, 124), (780, 116),
)

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(47, 300), P(47, 28), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.line(P(0, 300), P(795, 300), stroke: 1.2pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))

  // ---- 未扰动自由表面（蓝色虚线） ----
  draw.line(P(45, 104), P(795, 104), stroke: (paint: c-blue, thickness: 1.2pt, dash: (array: (5pt, 4pt))))

  // ---- 自由表面波形（蓝色曲线） ----
  draw.line(..surf.map(((x, y)) => P(x, y)), stroke: 1.6pt + c-blue)

  // ---- dh/dt 空心箭头 ----
  let ar1 = ((458, 98), (478, 98), (478, 66), (488, 66), (468, 44), (448, 66), (458, 66))
  draw.line(..ar1.map(((x, y)) => P(x, y)), fill: white, stroke: 1.3pt + c-blue, close: true)
  draw.content(P(468, 22), text(size: 10pt, fill: c-blue)[$frac(d h, d t)$], anchor: "south")

  // ---- x 与 x+Δx 处的红色虚线 ----
  draw.line(P(360, 112), P(360, 300), stroke: (paint: c-red, thickness: 1.1pt, dash: (array: (3pt, 3pt))))
  draw.line(P(495, 112), P(495, 300), stroke: (paint: c-red, thickness: 1.1pt, dash: (array: (3pt, 3pt))))

  // ---- 红色速度箭头（空心粗箭头） ----
  let ar2 = ((320, 180), (390, 180), (390, 173), (406, 186), (390, 199), (390, 192), (320, 192))
  draw.line(..ar2.map(((x, y)) => P(x, y)), fill: white, stroke: 1.2pt + c-red, close: true)
  let ar3 = ((468, 180), (497, 180), (497, 173), (512, 186), (497, 199), (497, 192), (468, 192))
  draw.line(..ar3.map(((x, y)) => P(x, y)), fill: white, stroke: 1.2pt + c-red, close: true)

  // ---- H、h 双向箭头 ----
  draw.line(P(95, 108), P(95, 298), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))
  draw.line(P(152, 140), P(152, 298), stroke: 1.1pt + c-ink,
    mark: (start: (symbol: ">", fill: c-ink), end: (symbol: ">", fill: c-ink)))

  // ---- 文字 ----
  draw.content(P(44, 22), text(size: 12pt)[$z$], anchor: "south")
  draw.content(P(20, 170), rtext(-90deg, text(size: 9.5pt)[深度/高度]))
  draw.content(P(112, 205), text(size: 13pt)[$H$])
  draw.content(P(166, 205), text(size: 13pt)[$h$])
  draw.content(P(50, 320), text(size: 9.5pt)[海洋或大气底部], anchor: "west")
  draw.content(P(792, 320), text(size: 9.5pt)[$x$])
  draw.content(P(360, 320), text(size: 10pt)[$x$])
  draw.content(P(545, 320), text(size: 10pt)[$x + Delta x$])
  draw.content(P(572, 276), text(size: 10pt)[$Delta x$])
  draw.content(P(352, 165), text(size: 10pt, fill: c-red)[$u(x)$])
  draw.content(P(535, 165), text(size: 10pt, fill: c-red)[$u(x + Delta x)$])
  draw.content(P(490, 66), rtext(-18deg, text(size: 9.5pt, fill: c-blue)[自由表面]))
})
