// =====================================================================
// 图 8.2 —— 二阶导数作为导数的导数（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig8.2.png（1065×474 px）
//
// 在 x 轴上标出 j-1、j-1/2、j、j+1/2、j+1 等点；
// 蓝色公式给出半格点 j±1/2 处的一阶中心差分，棕色椭圆强调；
// 棕色虚线箭头把两个一阶差分引向底部红色公式，即 j 处的二阶差分。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1065
#let H = 474
#let u = 13.2 / W
#set page(width: 13.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#222222")
#let c-blue = rgb("#2f5597")
#let c-red = rgb("#d62728")
#let c-brown = rgb("#8c5a2b")

// 旋转椭圆轮廓点（棕色圈出公式）
#let oval(cx, cy, rx, ry, rot: 0deg) = {
  let pts = ()
  for i in range(0, 48) {
    let a = 2 * calc.pi * i / 47
    let x0 = rx * calc.cos(a)
    let y0 = ry * calc.sin(a)
    pts.push(P(cx + x0 * calc.cos(rot) - y0 * calc.sin(rot), cy + x0 * calc.sin(rot) + y0 * calc.cos(rot)))
  }
  pts
}

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 横轴 x 与刻度 ----
  draw.line(P(20, 238), P(1050, 238), stroke: 1.4pt + c-ink, mark: (end: (symbol: ">", fill: c-ink)))
  draw.content(P(985, 270), text(size: 15pt)[$x$])
  for x in (175, 475, 770) {
    draw.line(P(x, 228), P(x, 248), stroke: 1.2pt + c-ink)
  }
  draw.line(P(330, 232), P(330, 244), stroke: 1.1pt + c-blue)
  draw.line(P(618, 232), P(618, 244), stroke: 1.1pt + c-blue)
  draw.content(P(324, 272), text(size: 11pt, fill: c-blue)[$j - 1/2$])
  draw.content(P(612, 272), text(size: 11pt, fill: c-blue)[$j + 1/2$])
  draw.content(P(150, 272), text(size: 11pt)[$j - 1$])
  draw.content(P(450, 272), text(size: 11pt, fill: c-red)[$j$])
  draw.content(P(750, 272), text(size: 11pt)[$j + 1$])

  // ---- 顶部一阶中心差分公式（蓝） ----
  draw.content(P(322, 68), text(size: 10.5pt, fill: c-blue)[
    $ (upright("d") u \/ upright("d") x)_(j - 1\/2) approx (u_j - u_(j-1)) \/ (Delta x) $
  ])
  draw.content(P(745, 66), text(size: 10.5pt, fill: c-blue)[
    $ (upright("d") u \/ upright("d") x)_(j + 1\/2) approx (u_(j+1) - u_j) \/ (Delta x) $
  ])
  // 棕色椭圆强调右端一阶差分
  draw.line(..oval(365, 65, 100, 48, rot: -6deg), stroke: 1.5pt + c-brown)
  draw.line(..oval(743, 62, 98, 46, rot: 4deg), stroke: 1.5pt + c-brown)

  // ---- 蓝色竖直箭头与 Δx 双箭头 ----
  draw.line(P(328, 120), P(328, 232), stroke: 1.3pt + c-blue, mark: (end: (symbol: ">", fill: c-blue)))
  draw.line(P(620, 120), P(620, 232), stroke: 1.3pt + c-blue, mark: (end: (symbol: ">", fill: c-blue)))
  draw.line(P(328, 188), P(620, 188), stroke: 1.2pt + c-blue,
    mark: (start: (symbol: ">", fill: c-blue), end: (symbol: ">", fill: c-blue)))
  draw.content(P(430, 168), text(size: 14pt, fill: c-blue)[$Delta x$])

  // ---- 棕色虚线箭头：把半格点差分引向二阶差分公式 ----
  let bd = (paint: c-brown, thickness: 1.3pt, dash: (array: (3pt, 3pt)))
  draw.line(P(432, 110), P(565, 392), stroke: bd, mark: (end: (symbol: ">", fill: c-brown)))
  draw.line(P(683, 112), P(495, 405), stroke: bd, mark: (end: (symbol: ">", fill: c-brown)))

  // ---- 红色向上箭头指向 j 点 ----
  draw.line(P(465, 370), P(465, 300), stroke: 1.3pt + c-red, mark: (end: (symbol: ">", fill: c-red)))

  // ---- 底部二阶差分公式（红） ----
  draw.content(P(535, 420), text(size: 10pt, fill: c-red)[
    $ (upright("d")^2 u \/ upright("d") x^2)_j = upright("d") \/ (upright("d") x) ((upright("d") u) \/ (upright("d") x)) approx ((u_(j+1) - u_j) \/ (Delta x) - (u_j - u_(j-1)) \/ (Delta x)) \/ (Delta x) = (u_(j+1) - 2 u_j + u_(j-1)) \/ ((Delta x)^2) $
  ])
})
