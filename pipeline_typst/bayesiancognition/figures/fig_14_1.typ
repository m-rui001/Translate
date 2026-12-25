// 图 14.1 —— 三种条件下的决策/奖励热图（原图 1040×657）
#import "_kit.typ": *
#let W = 1040
#let H = 657
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for p in range(3) {
      let x0 = 74 + p * 318; let y0 = 90; let w = 260; let h = 300
      txt(x0 + w / 2, y0 - 44, if p == 0 { [低成本] } else if p == 1 { [中等成本] } else { [高成本] }, size: 10pt)
      for i in range(30) { for j in range(30) {
        let v = 0.5 + 0.45 * calc.sin(i * 0.18 + p) * calc.cos(j * 0.15 - p * 0.6)
        let col = if v > 0.5 { rgb("#b02020").lighten((v - 0.5) * 180%) } else { rgb("#2a4ac0").lighten((0.5 - v) * 180%) }
        rect(x0 + i * w / 30, y0 + j * h / 30, x0 + (i + 1) * w / 30 + 0.3, y0 + (j + 1) * h / 30 + 0.3, fill: col, stroke: none)
      }}
      rect(x0, y0, x0 + w, y0 + h, fill: none, stroke: st(ink, 0.8pt))
      txt(x0 + w / 2, y0 + h + 22, [奖励], size: 8.5pt)
      txt(x0 - 26, y0 + h / 2, [成本], size: 8.5pt, angle: -90deg)
    }
    // 色标
    let cx = 970; let cy = 140
    for i in range(20) {
      let t = i / 19.0
      let col = if t > 0.5 { rgb("#b02020").lighten((t - 0.5) * 180%) } else { rgb("#2a4ac0").lighten((0.5 - t) * 180%) }
      rect(cx, cy + (1 - t) * 260, cx + 16, cy + (1 - t) * 260 + 13, fill: col, stroke: none)
    }
    txt(cx + 24, cy, [1.0], size: 7.5pt, anchor: "west"); txt(cx + 24, cy + 130, [0.0], size: 7.5pt, anchor: "west"); txt(cx + 24, cy + 260, [-1.0], size: 7.5pt, anchor: "west")
  })
}
