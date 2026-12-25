// 图 13.3 不同介壳虫科在马尾松等 4 种树种上的物种数（3D 分组柱状图示意）
// 原图 1198×1491 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198
#let PH = 1491
#let W = 13cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 8 个介壳虫科、4 个树种的数据（物种数；自原图近似读取）
#let families = ("盾蚧科", "蜡蚧科", "毡蚧科", "绛蚧科", "松干蚧科", "绵蚧科", "旋蚧科", "粉蚧科")
#let series = (
  ("松属", rgb("#5B9BD5")),
  ("栎属", rgb("#E0662E")),
  ("桉属", rgb("#A6A6A6")),
  ("金合欢属", rgb("#F2B632")),
)
// 数据矩阵 [family][tree]
#let data = (
  (86, 150, 34, 148),
  (30, 74, 94, 110),
  (16, 22, 54, 60),
  (0, 96, 142, 56),
  (52, 0, 42, 24),
  (44, 24, 16, 76),
  (14, 20, 34, 48),
  (46, 30, 54, 130),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 3D 投影参数
  let baseX = 130
  let baseY = 1180
  let dx = 112       // 每组在 x 方向的间距
  let dyBase = -20   // x 方向基线轻微上斜
  let ddx = 52       // 深度方向（树种）向右上的偏移
  let ddy = -30
  let bw = 46        // 柱宽
  let bd = 22        // 柱深（前后面偏移）
  let scaleY = 4.2   // 每单位物种数像素

  // 背景网格面板（左侧和后方斜面，浅灰线）
  // 左侧竖轴与刻度
  draw.line(P(105, 330), P(105, 1165), stroke: 1.6pt + rgb("#333333"))
  draw.line(P(105, 1165), P(1320, 1270), stroke: 1.6pt + rgb("#333333"))
  for v in range(0, 141, step: 20) {
    let y = 1165 - v * scaleY - 30
    draw.line(P(98, y), P(105, y), stroke: 1.2pt + rgb("#333333"))
    draw.content(P(88, y), anchor: "east", text(size: 15pt)[#v])
  }
  // 后方网格线（淡灰）
  for v in range(0, 141, step: 20) {
    let y = 1165 - v * scaleY - 30
    draw.line(P(120, y - 10), P(1290, y + 105), stroke: 0.7pt + rgb("#DDDDDD"))
  }
  for k in range(0, 9) {
    let x = baseX + k * dx
    let y = baseY + k * dyBase
    draw.line(P(x, y), P(x + 40, 340 + k * 10), stroke: 0.7pt + rgb("#DDDDDD"))
  }

  // 绘制 3D 柱：按深度从后往前绘制（先金合欢，再桉、栎、松）
  for d in range(4) {
    let dd = 3 - d
    let (name, col) = series.at(dd)
    for (fi, fname) in families.enumerate() {
      let h = data.at(fi).at(dd)
      if h <= 0 { continue }
      let x = baseX + fi * dx + dd * ddx
      let yb = baseY + fi * dyBase + dd * ddy
      let yt = yb - h * scaleY
      // 正面（面向观察者）
      draw.line(P(x, yb), P(x + bw, yb), P(x + bw, yt), P(x, yt), close: true,
        fill: col.darken(12%), stroke: 0.8pt + rgb("#555555"))
      // 顶面
      let top = rgb(col.lighten(18%))
      draw.line(P(x, yt), P(x + bw, yt), P(x + bw + bd / 2, yt - bd / 2), P(x + bd / 2, yt - bd / 2), close: true,
        fill: top, stroke: 0.8pt + rgb("#555555"))
      // 侧面（右侧）
      draw.line(P(x + bw, yb), P(x + bw + bd / 2, yb - bd / 2), P(x + bw + bd / 2, yt - bd / 2), P(x + bw, yt), close: true,
        fill: col.darken(28%), stroke: 0.8pt + rgb("#555555"))
    }
  }
  // 零值占位空心小方块（在绛蚧科/松属、松干蚧科/栎属）
  for (fi, d) in ((3, 0), (4, 1)) {
    let x = baseX + fi * dx + d * ddx + 4
    let yb = baseY + fi * dyBase + d * ddy - 6
    draw.line(P(x, yb), P(x + bw, yb), P(x + bw + bd / 2, yb - bd / 2), P(x + bd / 2, yb - bd / 2), close: true,
      fill: white, stroke: 0.9pt + rgb("#777777"))
  }

  // x 轴类别标签
  for (fi, fname) in families.enumerate() {
    let x = baseX + fi * dx + bw / 2 + 40
    let y = baseY + fi * dyBase + 30
    draw.content(P(x, y), anchor: "north", text(size: 10pt)[#rotate(-10deg, reflow: true)[#fname]])
  }
  draw.content(P(600, 1430), anchor: "center", text(size: 16pt)[所检查的介壳虫科])
  draw.content(P(40, 730), anchor: "center",
    text(size: 16pt)[#rotate(-90deg, reflow: true)[物种数]])

  // 右侧深度轴标签（树属）
  for (i, (name, col)) in series.enumerate() {
    let d = 3 - i
    let x = 1205 + d * ddx
    let y = 955 + d * ddy
    draw.content(P(x, y), anchor: "west", text(size: 8.5pt)[#rotate(-30deg, reflow: true)[#name]])
  }
  draw.content(P(1190, 1005), anchor: "west", text(size: 11pt)[树属])

  // 顶部图例
  let lx = 280
  let ly = 36
  let offsets = (0, 110, 215, 330)
  for (i, (name, col)) in series.enumerate() {
    draw.rect(P(lx + offsets.at(i), ly), P(lx + offsets.at(i) + 14, ly + 20), fill: col, stroke: none)
    draw.content(P(lx + offsets.at(i) + 22, ly + 10), anchor: "west", text(size: 12pt)[#name])
  }
})
