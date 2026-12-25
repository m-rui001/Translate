// 图 14.7 —— 迷宫与推断的奖励/成本（原图 1040×465）
#import "_kit.typ": *
#let W = 1040
#let H = 465
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr) = (K.rect, K.txt, K.ln, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let x0 = 80; let y0 = 80; let cs = 54
    for r in range(4) { for c in range(8) {
      rect(x0 + c * cs, y0 + r * cs, x0 + (c + 1) * cs, y0 + r * cs + cs, fill: white, stroke: st(ink, 0.9pt))
    }}
    // 墙
    for c in range(1, 7) { rect(x0 + c * cs, y0 + 1 * cs, x0 + (c + 1) * cs + 2, y0 + 1 * cs + 8, fill: ink, stroke: none) }
    rect(x0, y0 + 2 * cs + 46, x0 + 8 * cs, y0 + 3 * cs, fill: ink, stroke: none)
    // 出口标记与箭头
    rect(x0 + 7 * cs + 4, y0 + 3 * cs + 4, x0 + 8 * cs - 4, y0 + 4 * cs - 4, fill: rgb("#f0d020"), stroke: st(ink, 0.8pt))
    txt(x0 + 7 * cs + 27, y0 + 3 * cs + 27, [Ex], size: 7pt)
    for c in range(1, 5) { txt(x0 + c * cs + 27, y0 + 3 * cs + 27, [←], size: 10pt) }
    // 右侧两个小图
    let px = 620; let py = 110
    txt(px + 140, 48, [奖励], size: 10pt)
    ln((px, py + 140), (px + 280, py + 140), stroke: st(ink, 0.9pt)); ln((px, py + 140), (px, py), stroke: st(ink, 0.9pt))
    for c in range(3) {
      let hh = 70 + c * 20
      rect(px + 34 + c * 70, py + 140 - hh, px + 70 + c * 70, py + 140, fill: rgb("#333333"), stroke: none)
    }
    let qx = 620; let qy = 330
    txt(qx + 140, 290, [成本], size: 10pt)
    ln((qx, qy + 120), (qx + 280, qy + 120), stroke: st(ink, 0.9pt)); ln((qx, qy + 120), (qx, qy), stroke: st(ink, 0.9pt))
    for c in range(3) {
      let hh = 100 - c * 22
      rect(qx + 34 + c * 70, qy + 120 - hh, qx + 70 + c * 70, qy + 120, fill: rgb("#555555"), stroke: none)
    }
  })
}
