// =====================================================================
// 图 14.1 —— 声源/观察点相对非线性层（NONLINEAR LAYER）的坐标示意
// 原图：figures/fig_14.1.png（718×353 px）
//   坐标系 x（向上）、y（向右下）、z（向左）；非线性层位于 y-z 网格面内
//   标注 O、观察点 (x', y', z')、声源 S₁、S₂
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 718
#let H = 353
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  // z 轴：向左
  draw.line(P(565, 180), P(15, 180), stroke: 1.6pt)
  draw.line(P(15, 180), P(30, 174), stroke: 1.6pt)
  draw.line(P(15, 180), P(30, 186), stroke: 1.6pt)
  draw.content(P(8, 180), text(size: 11pt, weight: "bold")[z], anchor: "east")
  // x 轴：向上
  draw.line(P(565, 180), P(565, 15), stroke: 1.6pt)
  draw.line(P(565, 15), P(559, 30), stroke: 1.6pt)
  draw.line(P(565, 15), P(571, 30), stroke: 1.6pt)
  draw.content(P(565, 8), text(size: 11pt, weight: "bold")[x], anchor: "center")
  // y 轴：向右下
  draw.line(P(565, 180), P(700, 325), stroke: 1.6pt)
  draw.line(P(700, 325), P(685, 320), stroke: 1.6pt)
  draw.line(P(700, 325), P(692, 311), stroke: 1.6pt)
  draw.content(P(712, 336), text(size: 11pt, weight: "bold")[y], anchor: "center")
  // O 点
  draw.content(P(545, 205), text(size: 11pt, weight: "bold")[O], anchor: "center")

  // 非线性层网格（在 y–z 面内，透视斜网格）
  // 左边（沿 x 方向竖线）：x 565, y 180→30 顶部到 180→120 底部
  // 网格由两组平行线构成：一组竖直（x 方向），一组斜向（y 方向）
  let gx0 = 565
  let gy0 = 180
  let nx = 6
  let ny = 7
  let dx = 6.0 // 每列沿 y 方向的水平/竖直位移
  let sx = 18 // 列宽
  for i in range(0, nx + 1) {
    // 竖线：从底部 (565 + i*18, 180 + i*?) 到顶部
    let xb = 565 + i * 19
    let yb = 180 + i * 16 - 0
    let xt = xb
    let yt = 30 + i * 16
    draw.line(P(xb, yb), P(xt, yt), stroke: 1.2pt)
  }
  for j in range(0, ny + 1) {
    // 斜线：从左边 (565, 30 + j*20) 到右边 (565 + 114, 30 + j*20 + 96)
    let y0 = 30 + j * 19
    draw.line(P(565, y0), P(565 + 114, y0 + 96), stroke: 1.2pt)
  }

  // 观察点（黑点）与箭头
  draw.circle(P(455, 110), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(470, 130), text(size: 11pt)[(x', y', z')], anchor: "west")
  draw.content(P(330, 55), text(size: 11pt, weight: "bold")[观测], anchor: "center")
  draw.content(P(330, 78), text(size: 11pt, weight: "bold")[点], anchor: "center")
  draw.line(P(405, 98), P(430, 106), stroke: 1.6pt)
  draw.line(P(430, 106), P(416, 101), stroke: 1.6pt)
  draw.line(P(430, 106), P(419, 113), stroke: 1.6pt)

  // 声源 S1、S2
  draw.circle(P(130, 135), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(100, 125), text(size: 11pt, weight: "bold")[S#sub[1]], anchor: "center")
  draw.circle(P(295, 180), radius: 3.6 * u, fill: black, stroke: none)
  draw.content(P(286, 200), text(size: 11pt, weight: "bold")[S#sub[2]], anchor: "center")

  // 非线性层标注 + 箭头
  draw.content(P(350, 260), text(size: 11pt, weight: "bold")[非线性层], anchor: "center")
  draw.line(P(470, 252), P(540, 250), stroke: 1.6pt)
  draw.line(P(540, 250), P(526, 245), stroke: 1.6pt)
  draw.line(P(540, 250), P(528, 258), stroke: 1.6pt)
})
