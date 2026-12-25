// =====================================================================
// 图 5.23 —— 相对密度 D 的实验测量图 (a) 与有限元模拟云图 (b)
// 原图：figures/fig05-23.png（787×422）
// 说明：(a) 以灰度方格近似原像素化密度分布；(b) 以网格 + 灰度云带示意；
//       右侧为 1.00→0.88 的灰度色标与“相对密度 D”标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 787
#let H = 422
#let wcm = 12.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)

// 确定性伪随机（复现原图斑驳纹理的示意）
#let hash(i, j) = calc.fract(calc.sin(i * 12.9898 + j * 78.233) * 43758.5453)
// 灰度色标（相对密度 → 颜色）
#let dens-color(v) = {
  let t = calc.clamp((v - 0.88) / 0.12, 0, 1)
  let g = int(30 + t * 205)
  rgb(g, g, g)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 实验/离散照片（像素块近似）============
  // 外框与白色边
  draw.rect(P(8, 10), P(300, 378), fill: white, stroke: st(0.5pt, rgb("#cccccc")))
  // 内部块区：x 12..282, y 14..372
  let nx = 26
  let ny = 34
  let cw = 270 / nx
  let ch = 358 / ny
  for j in range(ny) {
    for i in range(nx) {
      let fx = i / nx
      let fy = j / ny
      // 密度场：右下/左下深，右上浅，叠加颗粒噪声
      let base = 0.80 + 0.16 * fx + 0.06 * (1 - fy) - 0.07 * calc.exp(-((fx - 0.5) * 2.2) * ((fx - 0.5) * 2.2)) * fy
      let v = base + (hash(i, j) - 0.5) * 0.10
      draw.rect(P(12 + i * cw, 14 + j * ch), P(12 + (i + 1) * cw + 0.4, 14 + (j + 1) * ch + 0.4),
        fill: dens-color(v), stroke: none)
    }
  }
  // 左上黑块与右上白色区域（原图局部缺失/亮区）
  draw.rect(P(12, 14), P(28, 66), fill: rgb("#111111"), stroke: none)
  draw.line(P(24, 58), P(30, 51), stroke: st(2pt, rgb("#111111")))
  draw.line(P(30, 51), P(39, 47), stroke: st(2pt, rgb("#111111")))
  draw.line(P(20, 62), P(24, 58), stroke: st(2pt, rgb("#111111")))
  // 右上白色楔形（大块高亮）
  draw.line(P(150, 14), P(270, 14), P(270, 96), P(255, 74), P(228, 52), P(196, 30), close: true,
    fill: rgb("#f2f2f2"), stroke: none)
  // 顶部虚线曲线（原图上部黑色虚点）
  let dash = ((250, 14), (255, 30), (258, 44), (262, 52))
  for k in range(3) {
    draw.line(P(dash.at(k).at(0), dash.at(k).at(1)), P(dash.at(k + 1).at(0), dash.at(k + 1).at(1)),
      stroke: st(3pt, black))
  }
  // 黑框阴影（底部/右侧边）
  draw.rect(P(12, 374), P(284, 380), fill: rgb("#333333"), stroke: none)
  draw.line(P(284, 14), P(284, 380), stroke: st(2.5pt, rgb("#333333")))

  // ============ (b) 有限元网格 + 云图 ============
  // 左侧边界（圆滑凸起）与右侧深色区
  draw.line(
    P(322, 68), P(338, 46), P(356, 30), P(372, 22), P(414, 16),
    P(580, 16), P(580, 356), P(322, 356), close: true,
    fill: rgb("#e8e8e8"), stroke: st(0.6pt, rgb("#555555")),
  )
  // 云图灰度带：从左上的浅灰到右侧的深灰
  let bands = (
    (0.92, ((322, 70),), 100),
  )
  // 用多边形叠加模拟弯曲等值带
  draw.line(
    P(330, 356), P(330, 150), P(348, 116), P(380, 86), P(420, 60), P(470, 36), P(520, 22),
    P(580, 16), P(580, 356), close: true, fill: rgb("#b8b8b8"), stroke: none,
  )
  draw.line(
    P(352, 356), P(352, 190), P(378, 146), P(416, 112), P(462, 84), P(512, 58),
    P(560, 36), P(580, 28), P(580, 356), close: true, fill: rgb("#9a9a9a"), stroke: none,
  )
  draw.line(
    P(388, 356), P(388, 230), P(420, 184), P(466, 144), P(520, 108), P(580, 76),
    P(580, 356), close: true, fill: rgb("#7c7c7c"), stroke: none,
  )
  draw.line(
    P(432, 356), P(432, 270), P(476, 216), P(530, 164), P(580, 124),
    P(580, 356), close: true, fill: rgb("#5e5e5e"), stroke: none,
  )
  draw.line(
    P(486, 356), P(486, 300), P(540, 236), P(580, 196), P(580, 356), close: true,
    fill: rgb("#404040"), stroke: none,
  )
  // 网格线（竖向 + 横向，带弯曲）
  for i in range(1, 20) {
    let x = 322 + i * 12.8
    let bend = 8 * calc.sin(i / 20 * 3.14)
    draw.line(P(x, 16 + bend), P(x - 6 * calc.sin(i / 20 * 3.14), 356), stroke: st(0.3pt, rgb("#333333")))
  }
  for j in range(1, 26) {
    let y = 16 + j * 13.4
    let curve = 6 * calc.sin(j / 26 * 3.14)
    draw.line(P(322, y), P(520, y + curve), P(580, y + curve * 0.4), stroke: st(0.3pt, rgb("#333333")))
  }
  // 网格外轮廓提亮
  draw.line(P(322, 68), P(338, 46), P(356, 30), P(372, 22), P(414, 16), P(580, 16), stroke: st(0.7pt, rgb("#333333")))
  draw.line(P(322, 68), P(322, 356), stroke: st(0.7pt, rgb("#333333")))
  draw.line(P(322, 356), P(580, 356), stroke: st(0.7pt, rgb("#333333")))

  // ============ 右侧灰度色标 ============
  let bx0 = 626
  let bx1 = 654
  let by0 = 22
  let by1 = 314
  let ticks = (1.00, 0.98, 0.96, 0.94, 0.92, 0.90, 0.88)
  // 7 级离散色块
  for k in range(6) {
    let ya = by0 + k * (by1 - by0) / 6
    let yb = by0 + (k + 1) * (by1 - by0) / 6
    let g = int(30 + (1 - k / 6) * 205)
    draw.rect(P(bx0, ya), P(bx1, yb), fill: rgb(g, g, g), stroke: none)
  }
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: st(0.5pt, rgb("#666666")))
  for (k, v) in ticks.enumerate() {
    let yy = by0 + k * (by1 - by0) / 6
    txt(bx1 + 12, yy, if k == 6 { "0.88" } else { str(v) + "0" }, size: 8.5pt, anchor: "west")
  }
  // 色标标题
  txt(636, 350, [相对密度], size: 10pt)
  txt(742, 350, [$D$], size: 11pt, style: "italic")

  // ============ 子图标签 ============
  txt(158, 406, [(a)], size: 11pt)
  txt(452, 406, [(b)], size: 11pt)
})
