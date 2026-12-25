// =====================================================================
// 图 9.3 —— 容器侧壁孔口出流：h'、h_B、h_T 与出流速度曲线 v(h')
// 原图：figures/fig9.3.png（404×423）
// 顶部自由液面，右侧竖直壁带孔口（上下蓝曲线）；右图为 v(h') 曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 404
#let H = 423
#let k = kit(W, H, wcm: 8.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 8.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 自由液面
  draw.line(P(0, 40), P(404, 40), stroke: st(blue, 3.2pt))
  draw.line(P(120, 28), P(150, 28), P(135, 48), close: true, stroke: st(blue, 2.4pt))
  draw.line(P(122, 52), P(148, 52), stroke: st(blue, 2.4pt))
  draw.line(P(127, 58), P(143, 58), stroke: st(blue, 2.4pt))

  // 容器壁与底部
  draw.line(P(190, 10), P(190, 392), stroke: st(ink, 3.4pt))
  draw.line(P(0, 392), P(190, 392), stroke: st(ink, 3.4pt))
  // 孔口上下缘的蓝色出流曲线
  draw.line(..range(10).map(i => {
    let t = i / 9
    P(190 + 85 * t, 220 - 8 * t * t)
  }), stroke: st(blue, 3.0pt))
  draw.line(..range(10).map(i => {
    let t = i / 9
    P(190 + 85 * t, 332 - 7 * t)
  }), stroke: st(blue, 3.0pt))

  // h' 箭头
  draw.line(P(35, 42), P(35, 92), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.2, fill: ink))
  txt(72, 92, [$h'$], size: 26pt)

  // 虚线（孔口中心线）
  draw.line(P(25, 278), P(265, 278), stroke: st(ink, 2.6pt, dash: (8pt, 6pt)))

  // h_B 尺寸
  draw.line(P(72, 42), P(72, 346), stroke: st(ink, 2.8pt))
  draw.line(P(57, 47), P(87, 32), stroke: st(ink, 2.8pt))
  draw.line(P(57, 350), P(87, 335), stroke: st(ink, 2.8pt))
  txt(88, 180, [$h#sub[B]$], size: 26pt)

  // h_T 尺寸
  draw.line(P(158, 42), P(158, 220), stroke: st(ink, 2.8pt))
  draw.line(P(143, 47), P(173, 32), stroke: st(ink, 2.8pt))
  draw.line(P(143, 224), P(173, 209), stroke: st(ink, 2.8pt))
  txt(135, 125, [$h#sub[T]$], size: 26pt)

  // 右图 v(h')
  draw.line(P(308, 225), P(308, 330), stroke: st(ink, 3.0pt))
  draw.line(P(308, 330), P(365, 330), stroke: st(ink, 3.0pt))
  draw.line(P(308, 225), P(355, 225), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.1, fill: ink))
  draw.line(P(308, 230), P(308, 330), stroke: st(ink, 3.0pt))
  draw.line(..range(11).map(i => {
    let t = i / 10
    P(335 + 32 * t * t, 228 + 100 * t)
  }), stroke: st(ink, 3.0pt))
  draw.line(P(360, 316), P(367, 330), stroke: st(ink, 3.0pt),
    mark: (end: "triangle", scale: 1.0, fill: ink))
  txt(358, 358, [$v(h')$], size: 26pt)
})
