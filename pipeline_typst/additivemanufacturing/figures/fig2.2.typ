// =====================================================================
// 图 2.2 —— 三件增材制造的夹具块（矢量示意）
// 原图：figures/fig2.2.jpg（778×298）。三块灰色矩形夹具并排摆放，
// 表面可见明显的逐层堆积纹路，顶部带螺孔/沉孔。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 298
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let bg = rgb("#ededeb")
#let grey = rgb("#9a9a9a")
#let lgrey = rgb("#bcbcbc")
#let dgrey = rgb("#6c6c6c")

// 一块带层纹的夹具：左上角 (x0,y0)，宽 w、高 h，顶面斜切
#let block(x0, y0, w, h, top: 34) = {
  // 正面
  rect(x0, y0 + top, x0 + w, y0 + h, fill: grey, stroke: st(dgrey, 0.9pt))
  // 顶面（浅灰）
  pl(((x0, y0 + top), (x0 + 22, y0), (x0 + w + 22, y0), (x0 + w, y0 + top)), close: true, fill: lgrey, stroke: st(dgrey, 0.8pt))
  // 层纹（水平细线）
  for k in range(1, 12) {
    let yy = y0 + top + k * (h - top) / 12
    ln((x0 + 1, yy), (x0 + w - 1, yy), stroke: st(rgb("#7c7c7c"), 0.35pt))
  }
  // 顶面沉孔
  for k in range(3) {
    let cx = x0 + 46 + k * (w - 92) / 2
    ell(cx, y0 + top * 0.5, 12, 5, fill: dgrey, stroke: st(rgb("#4a4a4a"), 0.5pt))
  }
  // 正面的圆孔
  for k in range(2) {
    circle(x0 + 34 + k * (w - 68), y0 + top + (h - top) * 0.55, 11, fill: dgrey, stroke: st(rgb("#4a4a4a"), 0.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 桌面接触阴影
  ell(150, 286, 130, 12, fill: rgb("#d4d4d2"), stroke: none)
  ell(400, 282, 150, 12, fill: rgb("#d4d4d2"), stroke: none)
  ell(650, 270, 130, 12, fill: rgb("#d4d4d2"), stroke: none)

  block(6, 108, 235, 170)
  block(250, 40, 270, 228)
  block(526, 78, 246, 190)
})
