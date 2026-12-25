// 图 15.2：状态 x 处转移概率为以 x 为均值、单位协方差正态的 Markov 链前 10 步样本（RR^2 中轨迹）。
// 原图为截图：顶部含上一行文字残片 "realization of this chain."，按要求原样保留。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (615, 525) 同比例
#let W = 10.0
#let H = 10.0 * 525 / 615
#let u = W / 615
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let blue = rgb("#009ee3")
#let red = rgb("#e30000")
#let ink = rgb("#1c1c1b")

// 坐标轴像素位置与刻度
#let ax-x = 2.0         // 纵轴 x（原图 col 1..3）
#let ax-y = 474.0       // 横轴 y（原图 row 473..475）
#let tx0 = 3.0          // x 刻度起点（值 -5）
#let tdx = 76.57        // 每个单位像素宽度
#let ty0 = 474.0        // y 刻度起点（值 0）
#let tdy = 73.0         // 每个单位像素高度（约）

// Markov 链样本点（原图像素坐标，共 11 个点）
#let pts = (
  (386.2, 105.5), (370.1, 210.8), (522.2, 244.8), (447.1, 284.2),
  (309.6, 309.6), (395.8, 259.2), (291.8, 272.8), (256.0, 262.0),
  (128.2, 343.2), (219.8, 388.8), (233.0, 456.9),
)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(615, 525), fill: white, stroke: none)

  // 顶部文字残片
  draw.content(P(3, -2), text(size: 13pt, fill: ink, font: "Times New Roman")[realization of this chain.], anchor: "north-west")

  // 坐标轴
  draw.line(P(ax-x, 98), P(ax-x, ax-y), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(ax-x, ax-y), P(544, ax-y), stroke: (paint: ink, thickness: 1.6pt))
  // x 轴刻度（朝上）与标签 -4..2
  for k in range(0, 8) {
    let x = tx0 + k * tdx
    draw.line(P(x, ax-y), P(x, ax-y - 9), stroke: (paint: ink, thickness: 1.5pt))
    if k >= 1 {
      draw.content(P(x, ax-y + 26), text(size: 11pt, fill: ink, font: "Times New Roman")[#(k - 5)], anchor: "center")
    }
  }
  // y 轴刻度（朝右），无数字标签
  for k in range(0, 6) {
    let y = ty0 - k * tdy
    draw.line(P(ax-x, y), P(ax-x + 9, y), stroke: (paint: ink, thickness: 1.5pt))
  }

  // 红色转移箭头：从第 i 点到第 i+1 点，两端让出圆点半径
  for i in range(0, 10) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ex = dx / len
    let ey = dy / len
    let s0 = (a.at(0) + 10 * ex, a.at(1) + 10 * ey)
    let s1 = (b.at(0) - 12 * ex, b.at(1) - 12 * ey)
    draw.line(P(s0.at(0), s0.at(1)), P(s1.at(0), s1.at(1)),
      stroke: (paint: red, thickness: 1.9pt),
      mark: (end: "stealth", scale: 0.62, fill: red, stroke: red))
  }

  // 蓝色样本点（半径约 6.6px）
  for p in pts {
    draw.circle(P(p.at(0), p.at(1)), radius: 6.6 * u * 1cm, fill: blue, stroke: none)
  }
})
