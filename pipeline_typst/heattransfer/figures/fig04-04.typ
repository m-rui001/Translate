// =====================================================================
// 图 4.4 —— 带自由液面的容器与底部排液管（重力 g、液位 H、流速 v）
// 原图：figures/fig04-04.png（1027×889 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let Hpx = 889
#let u = W / 1027
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1027, 889), fill: white, stroke: none)

  // 容器（U 形厚壁）
  let xl = 150
  let xr = 660
  let yt = 200
  let yb = 760
  draw.line(P(xl, yt), P(xl, yb), stroke: 6pt)
  draw.line(P(xl, yb), P(xr, yb), stroke: 6pt)
  draw.line(P(xr, yb), P(xr, 500), stroke: 6pt)
  // 出口小台阶
  draw.line(P(xr, 500), P(720, 500), stroke: 6pt)
  draw.line(P(xr, 565), P(760, 565), stroke: 6pt)

  // 自由液面
  let wl = 250
  draw.line(..(P(xl + 5, wl), P(xl + 60, wl - 8), P(xl + 130, wl + 4), P(xr - 5, wl + 2)), curve: "catmull-rom", stroke: 2.2pt)
  // 液面符号（倒三角 + 短横线）
  draw.line(P(470, 230), P(490, 260), P(510, 230), P(470, 230), stroke: 2pt)
  for i in range(4) {
    let w = 50 - i * 10
    draw.line(P(490 - w / 2, 270 + i * 10), P(490 + w / 2, 270 + i * 10), stroke: 1.6pt)
  }

  // 底部液面波动小符号
  for i in range(4) {
    let w = 70 - i * 12
    draw.line(P(490 - w / 2, 610 + i * 10), P(490 + w / 2, 610 + i * 10), stroke: 1.4pt)
  }

  // 重力 g 箭头
  draw.line(P(460, 80), P(460, 500), stroke: 2.2pt)
  draw.line(P(460, 500), P(451, 478), stroke: 2.2pt)
  draw.line(P(460, 500), P(469, 478), stroke: 2.2pt)
  draw.content(P(485, 100), text(size: fs(28))[$g$], anchor: "west")

  // 高度 H 尺寸线
  draw.line(P(800, wl), P(800, 500), stroke: 1.6pt)
  draw.line(P(800, wl), P(792, wl + 20), stroke: 1.6pt)
  draw.line(P(800, wl), P(808, wl + 20), stroke: 1.6pt)
  draw.line(P(800, 500), P(792, 480), stroke: 1.6pt)
  draw.line(P(800, 500), P(808, 480), stroke: 1.6pt)
  draw.line(P(680, wl), P(815, wl), stroke: 1.2pt)
  draw.line(P(730, 500), P(815, 500), stroke: 1.2pt)
  draw.content(P(820, 375), text(size: fs(26))[$H$], anchor: "west")

  // 出口管与流速 v
  draw.line(P(760, 520), P(960, 520), stroke: 2pt)
  draw.line(P(760, 550), P(960, 550), stroke: 2pt)
  // 管内箭头
  draw.line(P(940, 535), P(1000, 535), stroke: 2.2pt)
  draw.line(P(1000, 535), P(978, 526), stroke: 2.2pt)
  draw.line(P(1000, 535), P(978, 544), stroke: 2.2pt)
  draw.content(P(1010, 510), text(size: fs(26))[$v$], anchor: "center")
  // 出口中心线
  draw.line(P(620, 535), P(975, 535), stroke: (paint: black, thickness: 1.2pt, dash: "dash-dotted"))
})
