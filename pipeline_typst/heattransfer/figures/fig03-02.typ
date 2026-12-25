// =====================================================================
// 图 3.2 —— 冷凝器中的蒸汽冷凝（不凝气排放、冷却水进出口）
// 原图：figures/fig03-02.png（1251×599 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 599
#let u = W / 1251
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1251, 599), fill: white, stroke: none)

  // 立式容器（顶部封头、底部封头）
  let xl = 430
  let xr = 720
  let yt = 130
  let yb = 500
  // 筒体
  draw.line(P(xl, yt + 45), P(xl, yb - 45), stroke: 2pt)
  draw.line(P(xr, yt + 45), P(xr, yb - 45), stroke: 2pt)
  // 顶部椭圆封头
  draw.arc(P((xl + xr) / 2, yt + 45), radius: 60 * u * 1cm, start: 0deg, stop: 180deg, stroke: 2pt)
  draw.line(P(xl, yt + 45), P((xl + xr) / 2 - 145, yt + 45), stroke: 2pt)
  // 简化：用贝塞尔曲线画顶/底封头
  draw.line(..(P(xl, yt + 45), P(xl + 20, yt + 10), P((xl + xr) / 2, yt), P(xr - 20, yt + 10), P(xr, yt + 45)), curve: "catmull-rom", stroke: 2pt)
  draw.line(..(P(xl, yb - 45), P(xl + 20, yb - 10), P((xl + xr) / 2, yb), P(xr - 20, yb - 10), P(xr, yb - 45)), curve: "catmull-rom", stroke: 2pt)

  // 水/液面（波浪线）
  let wl = 215
  draw.line(..(P(xl + 6, wl), P(xl + 60, wl - 8), P(xl + 120, wl + 5), P(xl + 180, wl - 5), P(xr - 6, wl + 2)), curve: "catmull-rom", stroke: 1.6pt)
  // 液体内的小气泡/波纹
  for i in range(12) {
    let x = xl + 40 + calc.rem(i * 53, 200)
    let y = wl + 60 + calc.rem(i * 37, 190)
    draw.circle(P(x, y), radius: (5 + calc.rem(i, 3) * 3) * u * 1cm, stroke: 1.2pt)
  }
  // 液面内虚线（右侧液位线）
  for i in range(8) {
    draw.line(P(xr - 10, wl + 20 + i * 22), P(xr - 45, wl + 20 + i * 22), stroke: 1pt)
  }

  // 顶部不凝气排放管
  draw.line(P(xl + 20, yt + 20), P(xl + 20, 80), stroke: 2pt)
  draw.line(P(xl + 20, 80), P(340, 80), stroke: 2pt)
  draw.line(P(340, 80), P(315, 72), stroke: 2pt)
  draw.line(P(340, 80), P(315, 88), stroke: 2pt)
  draw.content(P(300, 120), text(size: fs(22))[不凝气体], anchor: "east")
  draw.content(P(300, 155), text(size: fs(22))[排放], anchor: "east")

  // 右侧温水出口
  draw.line(P(xr, 250), P(900, 250), stroke: 2pt)
  draw.line(P(900, 250), P(875, 242), stroke: 2pt)
  draw.line(P(900, 250), P(875, 258), stroke: 2pt)
  draw.content(P(920, 250), text(size: fs(22))[温水], anchor: "west")

  // 左侧蒸汽入口
  draw.line(P(180, 400), P(xl, 400), stroke: 2pt)
  draw.line(P(260, 400), P(285, 392), stroke: 2pt)
  draw.line(P(260, 400), P(285, 408), stroke: 2pt)
  draw.content(P(165, 400), text(size: fs(22))[蒸汽], anchor: "east")

  // 底部冷水入口
  draw.line(P(xr, yb - 20), P(xr, 550), stroke: 2pt)
  draw.line(P(xr, 550), P(980, 550), stroke: 2pt)
  draw.line(P(980, 550), P(955, 542), stroke: 2pt)
  draw.line(P(980, 550), P(955, 558), stroke: 2pt)
  draw.content(P(1000, 550), text(size: fs(22))[冷水], anchor: "west")

  // 内部蒸汽入口管（伸入容器）
  draw.line(P(xl, 400), P(520, 400), stroke: 2pt)
  draw.line(P(520, 400), P(520, 420), stroke: 2pt)
})
