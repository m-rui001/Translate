// =====================================================================
// 图 13.27 —— 六个 Dromaeo 基准的归一化性能（2 列 × 3 行）
// 原图：figures/13.27.png（762×671）
// 黄色小提琴与黑须线；每个子图对应一个基准，纵轴 0.98~1.02。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 762
#let H = 671
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let yel = rgb("#f4e020")
  let hdr = rgb("#f0c080")
  let names = ("dromaeo_jsllib", "dromaeo_sunspider", "dromaeo_css", "dromaeo_dom", "a11y", "dromaeo_basics")
  for i in range(6) {
    let row = calc.div-euclid(i, 2)
    let col = calc.rem(i, 2)
    let x0 = 90 + col * 320
    let y0 = 30 + row * 212
    // 标题条
    rect(x0, y0, x0 + 290, y0 + 34, fill: hdr, c: ink, w: 2.0)
    txt(x0 + 145, y0 + 17, names.at(i), px: 23)
    // 绘图区
    let dy = y0 + 140
    rect(x0, y0 + 40, x0 + 290, y0 + 180, fill: rgb("#f8f8f8"), c: ink, w: 2.0)
    // 两个小提琴
    let centers = ((1.00, 1.006), (0.995, 0.988))
    for k in range(2) {
      let cx = x0 + 80 + k * 130
      let cy = y0 + 40 + (centers.at(k).at(0) - 0.98) / 0.04 * 0 + 70
      let pts = ((cx, cy - 34), (cx - 16, cy - 16), (cx - 8, cy - 4), (cx - 20, cy + 6), (cx - 8, cy + 18), (cx, cy + 34), (cx + 8, cy + 18), (cx + 20, cy + 6), (cx + 8, cy - 4), (cx + 16, cy - 16))
      line(pts, close: true, fill: yel, c: ink, w: 2.0)
      draw.line(P(cx, cy - 36), P(cx, cy - 14), stroke: st(c: ink, w: 2.0))
      draw.line(P(cx, cy + 14), P(cx, cy + 36), stroke: st(c: ink, w: 2.0))
      draw.line(P(cx - 6, cy), P(cx + 6, cy), stroke: st(c: ink, w: 2.0))
    }
    if col == 0 {
      for (v, sy) in ((1.02, "1.02"), (1.01, "1.01"), (1.00, "1.00"), (0.99, "0.99"), (0.98, "0.98")) {
        let yy = y0 + 40 + (1.02 - v) / 0.04 * 140
        draw.line(P(x0, yy), P(x0 - 8, yy), stroke: st(c: ink, w: 1.8))
        txt(x0 - 18, yy, sy, px: 20, anchor: "east")
      }
    }
    txt(x0 + 80, y0 + 196, [原始稳定版], px: 21)
    txt(x0 + 210, y0 + 196, [原始稳定版], px: 21)
  }
  draw.line(P(30, 200), P(30, 50), stroke: st(c: ink, w: 2.4))
  draw.content(P(30, 200), rotate(-90deg, text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), [归一化性能])))
})
