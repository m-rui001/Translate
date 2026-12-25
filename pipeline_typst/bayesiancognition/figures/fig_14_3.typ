// 图 14.3 —— 模拟数据上的决策一致性热图（原图 1038×643）
#import "_kit.typ": *
#let W = 1038
#let H = 643
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 2 个大的热图面板
    for p in range(2) {
      let x0 = 70 + p * 500; let y0 = 70; let w = 400; let h = 430
      txt(x0 + w / 2, 36, if p == 0 { [含噪规划] } else { [含噪选择] }, size: 10pt)
      for i in range(26) { for j in range(26) {
        let v = 0.5 + 0.42 * calc.sin(i * 0.25 + j * 0.18 + p) * calc.cos(j * 0.2 - i * 0.12)
        let col = if v > 0.5 { rgb("#c03020").lighten((v - 0.5) * 180%) } else { rgb("#2a4ac0").lighten((0.5 - v) * 180%) }
        rect(x0 + i * w / 26, y0 + j * h / 26, x0 + (i + 1) * w / 26 + 0.3, y0 + (j + 1) * h / 26 + 0.3, fill: col, stroke: none)
      }}
      rect(x0, y0, x0 + w, y0 + h, fill: none, stroke: st(ink, 0.8pt))
      txt(x0 + w / 2, y0 + h + 28, [树深度], size: 8.5pt)
      txt(x0 - 30, y0 + h / 2, [奖励], size: 8.5pt, angle: -90deg)
    }
  })
}
