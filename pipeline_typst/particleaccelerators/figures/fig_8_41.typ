// 图 8.41  Zgoubi 输入：41 粒子动量偏移采样（BORO 接近共振 G·gamma）
// 原图 1110×142 px，等宽终端文本
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.6cm, height: 2.0cm, margin: 0pt)
#let W = 1110
#let H = 142
#let u = 17 / 1327
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, sz: 7.6pt) = draw.content(P(x, y), anchor: "north-west",
  text(font: ("Courier New", "Consolas"), size: sz, raw(s)))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  L(4, 2, "'OBJET'")
  L(4, 22, "4.4393621786553803e3")
  L(860, 22, "! BORO taken as close 至 共振 G.γ as prior knowledge 的 ν_Z allows.")
  L(4, 42, "1")
  L(950, 42, "! Create a set 的 粒子.")
  L(4, 62, "1  1  1  1  1     41")
  L(950, 62, "! 41 粒子 sampling a")
  L(4, 82, "0. 0. 0. 0. 0. .00001")
  L(860, 82, "! 动量偏移, 内 -20*1e-5< D-1 < 20*1e-5.")
  L(4, 102, "0. 0. 3. 0. 0. 1.")
  L(960, 102, "! All 粒子 have 初始 Z=3cm.")
  L(4, 122, "1 1 1")
})
