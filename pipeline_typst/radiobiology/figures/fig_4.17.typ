// =====================================================================
// 图 4.16 —— 受照物体（Irradiated object）与其中的靶体积（Target）
// 原图：pipeline_typst/radiobiology/figures/fig_4.16.png（934×665 px）
// 紫色不规则团块代表受照物体，内部深紫色月牙形区域为体积 v 的靶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 934
#set page(width: W * 1cm, height: 665 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 15pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(160, 100, 170)
#let c-dark = rgb(100, 50, 120)
#let c-txt = rgb(105, 55, 130)
#let c-red = rgb(190, 70, 70)

#let squiggle(x0, x1, y) = {
  let pts = ()
  let n = int((x1 - x0) / 10)
  for i in range(n + 1) {
    pts.push(P(x0 + (x1 - x0) * i / n, y + 4 * calc.sin(i * 150deg)))
  }
  draw.line(..pts, stroke: 2pt + c-red)
}

#context canvas({
  draw.rect(P(0, 0), P(934, 665), fill: white, stroke: none)

  // ---------- 受照物体（多个椭圆叠加形成不规则团块） ----------
  let body = (
    (250, 200, 240, 190, 10deg), (480, 120, 310, 105, -8deg), (600, 200, 180, 130, 15deg),
    (150, 350, 130, 160, -10deg), (300, 470, 180, 150, 5deg), (480, 440, 90, 100, 20deg),
    (680, 300, 90, 60, -20deg),
  )
  for (cx, cy, rx, ry, ang) in body {
    draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: c-purp, stroke: none, angle: ang)
  }
  // ---------- 靶体积（深紫色月牙，用旋转椭圆 + 局部挖切近似） ----------
  draw.circle(P(430, 220), radius: (160 * u, 48 * u), fill: c-dark, stroke: none, angle: -12deg)
  // 右侧尖端
  draw.line(P(555, 185), P(600, 200), P(555, 215), fill: c-dark, stroke: none, close: true)

  // ---------- 标签 ----------
  // 引线：靶 → 文字
  draw.line(P(590, 225), P(782, 292), stroke: 1.5pt + c-txt)
  draw.content(P(790, 300), text(size: 15pt, fill: c-txt)[靶（体积 v）], anchor: "mid-west")
  squiggle(790, 890, 322)
  draw.content(P(790, 420), text(size: 15pt, fill: c-txt)[受照物体], anchor: "mid-west")
  squiggle(790, 870, 442)
})
