// =====================================================================
// 图 7.10 —— 网格尺寸之比为 3:1 的嵌套 C 网格（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig7.10.png（909×890 px）
//
// 粗网格（黑色实线，4×4 单元）中，浅蓝色方框内为 3:1 嵌套的细 C 网格
// （黑色虚线，8×8 单元）。浅蓝色线为细网格与粗网格的边界，可视为
// 细网格的开放边界。绿色圆点为 h，红色水平箭头为 u，蓝色竖直箭头为 v；
// 较大的半透明箭头表示粗网格上的通量，较小的箭头为细网格上的通量。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 909
#let H = 890
#let u = 12.6 / W
#set page(width: 12.6cm + 1pt, height: H * u * 1cm + 1pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-red = rgb("#d62728")
#let c-blue = rgb("#2f5597")
#let c-dot = rgb("#2e8b3d")
#let c-cyan = rgb("#7fd4e8")
#let c-blue-l = rgb("#9bb7e8")
#let c-red-l = rgb("#f2a5a5")
#let c-dot-l = rgb("#a8d8b0")

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 工具：水平/竖直双向箭头
  let harrow(x, y, half, col, wt: 1.5pt) = draw.line(P(x - half, y), P(x + half, y), stroke: wt + col,
    mark: (start: (symbol: ">", fill: col), end: (symbol: ">", fill: col)))
  let varrow(x, y, half, col, wt: 1.5pt) = draw.line(P(x, y - half), P(x, y + half), stroke: wt + col,
    mark: (start: (symbol: ">", fill: col), end: (symbol: ">", fill: col)))

  // ---- 粗网格（4×4 单元） ----
  for k in range(0, 5) {
    let x = 62 + 195 * k
    let y = 45 + 195.25 * k
    draw.line(P(x, 45), P(x, 826), stroke: 1.9pt + c-ink)
    draw.line(P(62, y), P(842, y), stroke: 1.9pt + c-ink)
  }

  // ---- 细网格（8×8，虚线）与浅蓝边界 ----
  let fx0 = 258
  let fy0 = 240
  let fw = 47.5
  let fh = 48.25
  for k in range(0, 9) {
    let x = fx0 + fw * k
    let y = fy0 + fh * k
    draw.line(P(x, fy0), P(x, fy0 + fh * 8), stroke: (paint: c-ink, thickness: 1.4pt, dash: (array: (4pt, 4pt))))
    draw.line(P(fx0, y), P(fx0 + fw * 8, y), stroke: (paint: c-ink, thickness: 1.4pt, dash: (array: (4pt, 4pt))))
  }
  draw.rect(P(fx0, fy0), P(fx0 + fw * 8, fy0 + fh * 8), stroke: 2.4pt + c-cyan)

  // ---- 粗网格：半透明大箭头 ----
  for x in (62, 257, 452, 647, 842) {
    for y in (142, 338, 533, 728) {
      harrow(x, y, 26, c-red-l, wt: 5pt)
    }
  }
  for y in (45, 240, 436, 631, 826) {
    for x in (159, 354, 549, 744) {
      varrow(x, y, 26, c-blue-l, wt: 5pt)
    }
  }

  // ---- 细网格：小箭头（红：水平；蓝：竖直） ----
  for r in range(0, 8) {
    let yc = fy0 + fh * (r + 0.5)
    for j in range(0, 9) {
      let x = fx0 + fw * j
      harrow(x, yc, 13, c-red, wt: 1.1pt)
    }
  }
  for c in range(0, 8) {
    let xc = fx0 + fw * (c + 0.5)
    for j in range(0, 9) {
      let y = fy0 + fh * j
      varrow(xc, y, 13, c-blue, wt: 1.1pt)
    }
  }
  // 粗网格上被细网格覆盖的 2 个粗单元面（红色高亮大箭头）
  for x in (452, 647) {
    harrow(x, 533, 30, c-red-l, wt: 8pt)
  }
  for y in (436, 631) {
    for x in (354, 549) {
      varrow(x, y, 30, c-blue-l, wt: 8pt)
    }
  }

  // ---- 绿色圆点：粗网格中心 ----
  for r in range(0, 4) {
    for c in range(0, 4) {
      let xc = 62 + 195 * (c + 0.5)
      let yc = 45 + 195.25 * (r + 0.5)
      draw.circle(P(xc, yc), radius: 12 * u, fill: c-dot, stroke: none)
      // 近岸单元中心加浅绿光环
      if (r == 1 or r == 2) and (c == 1 or c == 2) {
        draw.circle(P(xc, yc), radius: 16 * u, fill: none, stroke: 3pt + c-dot-l)
      }
    }
  }
  // ---- 细网格：绿色小圆点 ----
  for r in range(0, 8) {
    for c in range(0, 8) {
      let xc = fx0 + fw * (c + 0.5)
      let yc = fy0 + fh * (r + 0.5)
      draw.circle(P(xc, yc), radius: 4.5 * u, fill: c-dot, stroke: none)
    }
  }
  // 细网格中 2 个浅绿大点
  for p in ((fx0 + fw * 2.5, fy0 + fh * 2.5), (fx0 + fw * 6.5, fy0 + fh * 2.5)) {
    draw.circle(P(..p), radius: 10 * u, fill: c-dot-l, stroke: none)
  }

  // ---- u、h、v 标注 ----
  draw.content(P(40, 770), text(size: 24pt, fill: c-red)[u])
  draw.content(P(140, 760), text(size: 24pt, fill: c-dot)[h])
  draw.content(P(140, 860), text(size: 24pt, fill: c-blue)[v])
})
