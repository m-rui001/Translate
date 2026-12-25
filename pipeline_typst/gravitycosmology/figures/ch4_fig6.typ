// 图 4.6：单位质量 Schwarzschild 黑洞的光线追踪与三种发射
#set page(width: 15cm, height: (15 * 614 / 1236) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vec.typ": *
#let W = 1236
#let H = 614
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 光线追踪示意：右屏观测，中心黑洞、黄色虚线光子球
  let cx = 480
  let cy = 330
  let x0 = 200
  let x1 = 900
  let y0 = 60
  let y1 = 600
  // 坐标轴
  draw.line(P(x0, cy), P(x1, cy), stroke: 0.6pt + ink)
  draw.line(P(cx, y0), P(cx, y1), stroke: 0.6pt + ink)
  // 背景光线族：绿色（直接）、橙色（透镜化）、红色（光子环）
  for k in range(0, 17) {
    let yy = y0 + 20 + k * 32
    draw.catmull(P(x0, yy), P(390, yy + 6), P(430, cy + (yy - cy) * 0.6), P(445, cy + (yy - cy) * 0.35), P(475, cy + (yy - cy) * 0.25), P(510, cy + (yy - cy) * 0.18), P(900, yy), stroke: 0.55pt + (if k < 6 { green } else if k < 11 { orange } else { red }))
  }
  // 下半部橙色曲线
  for k in range(0, 10) {
    let xx = 240 + k * 45
    draw.catmull(P(xx, y1), P(xx + 12, 520), P(xx + 26, 450), P(480 + k * 4, 390), P(540, 320), P(620, 280), P(900, 240), stroke: 0.55pt + orange)
  }
  // 中央黑洞与光子球
  draw.circle(P(cx, cy), radius: 52 * u, fill: ink)
  draw.circle(P(cx, cy), radius: 70 * u, stroke: (paint: rgb("#d4a017"), thickness: 1.1pt, dash: "dashed"))
  // 右侧屏幕与彩色线段（局部）
  draw.line(P(670, 100), P(670, 580), stroke: 1pt + ink)
  draw.content(P(690, 100), anchor: "west", text(size: 7pt)[观测者屏幕])
  // 图例
  let lx = 760
  let ly = 540
  draw.content(P(lx, ly - 24), anchor: "west", text(size: 6.5pt)[绿色：直接　橙色：透镜化　红色：光子环])
  draw.content(P(lx, ly - 8), anchor: "west", text(size: 6.5pt)[青色/紫色/蓝色：$b < b_c$ 发射])
  draw.content(P(lx, ly + 8), anchor: "west", text(size: 6.5pt)[黄色虚线：光子球　黑色圆：视界])
})
