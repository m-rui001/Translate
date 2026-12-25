// =====================================================================
// 图 8.5 —— 活塞-声腔耦合：腔内声压谐波激励与活塞位移响应
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_5.png（741×149 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 741
#let Hp = 149
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "en")

#let ink = luma(15)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 腔体（上下厚黑壁 + 右侧灰色活塞）
  draw.line(P(10, 22), P(425, 22), stroke: 3.2pt + ink)
  draw.line(P(10, 128), P(425, 128), stroke: 3.2pt + ink)
  draw.line(P(10, 22), P(10, 128), stroke: 3.2pt + ink)
  // 活塞
  draw.rect(P(392, 20), P(442, 130), stroke: 1.2pt + ink, fill: luma(150))
  draw.line(P(442, 22), P(442, 128), stroke: 1.4pt + ink)

  // 腔内声压公式
  draw.content(P(216, 76), text(size: 15pt)[$p_m + ℜ e [hat(bold(p)) e^(j omega t)]$], anchor: "center")

  // 双向箭头
  draw.line(P(456, 76), P(500, 76), stroke: 1.6pt + ink)
  draw.line(P(456, 76), P(470, 68), stroke: 1.6pt + ink)
  draw.line(P(456, 76), P(470, 84), stroke: 1.6pt + ink)
  draw.line(P(500, 76), P(486, 68), stroke: 1.6pt + ink)
  draw.line(P(500, 76), P(486, 84), stroke: 1.6pt + ink)

  // 右侧位移响应
  draw.content(P(506, 76), text(size: 11pt)[$x_1 (t) = ℜ e [hat(bold(x)) e^(j omega t)]$], anchor: "west")
})
