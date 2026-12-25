// =====================================================================
// 图 6.100 —— 增材制造黑色端盖（矢量示意）
// 原图：figures/fig6.100.jpg（510×477）。圆形黑色盖板，外圈有 6 个
// 沉头螺钉孔，中央为菱形网格纹理区，斜向凸台上有 “DUAL” 字样及
// 若干加强筋。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 477
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let black = rgb("#252525")
#let dgrey = rgb("#3a3a3a")
#let mgrey = rgb("#4e4e4e")
#let lgrey = rgb("#6a6a6a")
#let bg = rgb("#f2f2f2")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 底部投影
  ell(256, 262, 208, 198, fill: rgb("#d8d8d6"), stroke: none)

  // 外圈盖板
  ell(252, 246, 204, 194, fill: black, stroke: st(rgb("#151515"), 1.0pt))
  // 外缘倒角高光
  ell(252, 246, 198, 188, fill: none, stroke: st(rgb("#4a4a4a"), 2.2pt))

  // 内凹网格区（深灰椭圆）
  ell(252, 246, 134, 118, fill: rgb("#1e1e1e"), stroke: st(rgb("#404040"), 1.2pt))
  // 网格纹理：在椭圆内画水平/垂直细线（按椭圆边界截断）
  let rx = 132
  let ry = 116
  for k in range(-18, 19) {
    let y = 246 + k * 6.4
    let dy = y - 246
    let f = calc.sqrt(calc.max(0, 1 - (dy / ry) * (dy / ry)))
    if f > 0.05 {
      ln((252 - rx * f, y), (252 + rx * f, y), stroke: st(rgb("#3e3e3e"), 0.35pt))
    }
  }
  for k in range(-20, 21) {
    let x = 252 + k * 6.4
    let dx = x - 252
    let f = calc.sqrt(calc.max(0, 1 - (dx / rx) * (dx / rx)))
    if f > 0.05 {
      ln((x, 246 - ry * f), (x, 246 + ry * f), stroke: st(rgb("#3e3e3e"), 0.35pt))
    }
  }

  // 斜向凸台（左下到右上的宽条带 + 中央块）
  pl(((150, 290), (330, 130), (376, 164), (196, 324)), close: true, fill: rgb("#363636"), stroke: st(rgb("#5a5a5a"), 0.8pt))
  // 中央凸台（网格覆盖的矩形块）
  pl(((258, 300), (368, 202), (410, 244), (300, 342)), close: true, fill: rgb("#3e3e3e"), stroke: st(rgb("#5c5c5c"), 0.8pt))
  // 凸台表面小网格
  for k in range(10) {
    ln((270 + k * 6, 300 - k * 5.2), (312 + k * 6, 342 - k * 5.2), stroke: st(rgb("#555555"), 0.35pt))
    ln((264 + k * 7, 342 - k * 7.5), (306 + k * 7, 384 - k * 7.5), stroke: st(rgb("#555555"), 0.35pt))
  }

  // “DUAL” 凸起字样（沿斜向旋转）
  for (i, ch) in ([D], [U], [A], [L]).enumerate() {
    txt(264 + i * 17, 226 - i * 15, ch, size: 11pt, fill: rgb("#5a5a5a"), weight: "bold", angle: -40deg)
  }
  // 字样上方的三条短加强筋
  for k in range(3) {
    ln((300 + k * 6, 172 - k * 5), (322 + k * 6, 152 - k * 5), stroke: st(rgb("#555555"), 1.4pt))
  }

  // 6 个沉头螺钉孔
  for (hx, hy, r) in ((230, 62, 15), (114, 168, 14), (392, 132, 15), (430, 306, 15), (270, 410, 15), (104, 332, 14)) {
    circle(hx, hy, r + 4, fill: rgb("#3c3c3c"), stroke: st(rgb("#181818"), 0.8pt))
    circle(hx, hy, r - 4, fill: rgb("#111111"), stroke: st(rgb("#444444"), 0.6pt))
    // 孔内高光
    ell(hx - 2, hy - 2, r * 0.35, r * 0.2, ang: -30, fill: rgb("#2a2a2a"), stroke: none)
  }
})
