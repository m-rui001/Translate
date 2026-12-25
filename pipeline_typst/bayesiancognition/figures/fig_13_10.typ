// 图 13.10 —— 两类模拟/实验条件下的决策偏差热图（原图 1008×882）
#import "_kit.typ": *
#let W = 1008
#let H = 882
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 2×2 热图
    let names = ([(一只) 恒定, 低成本], [(b) 恒定, 高成本], [(c) 变量, 低成本], [(d) 变量, 高成本])
    for p in range(4) {
      let c = calc.rem(p, 2); let r = calc.quo(p, 2)
      let x0 = 96 + c * 450; let y0 = 76 + r * 390
      txt(x0 + 160, y0 - 22, names.at(p), size: 9.5pt)
      let w = 330; let h = 290
      for i in range(24) { for j in range(20) {
        let v = 0.5 + 0.35 * calc.sin((i + p) * 0.3) * calc.cos((j - p) * 0.25) + 0.12 * calc.sin((i + j) * 0.5)
        let col = if v > 0.5 { rgb("#c03020").lighten((v - 0.5) * 180%) } else { rgb("#2a4ac0").lighten((0.5 - v) * 180%) }
        rect(x0 + i * w / 24, y0 + j * h / 20, x0 + (i + 1) * w / 24 + 0.3, y0 + (j + 1) * h / 20 + 0.3, fill: col, stroke: none)
      }}
      rect(x0, y0, x0 + w, y0 + h, fill: none, stroke: st(ink, 0.8pt))
      txt(x0 + w / 2, y0 + h + 20, [奖励], size: 8pt)
      txt(x0 - 26, y0 + h / 2, [成本], size: 8pt, angle: -90deg)
    }
    // 色标
    let cx = 940; let cy = 240
    for i in range(20) {
      let t = i / 19.0
      let col = if t > 0.5 { rgb("#c03020").lighten((t - 0.5) * 180%) } else { rgb("#2a4ac0").lighten((0.5 - t) * 180%) }
      rect(cx, cy + (1 - t) * 280, cx + 18, cy + (1 - t) * 280 + 14, fill: col, stroke: none)
    }
    txt(cx + 26, cy, [1.0], size: 7.5pt, anchor: "west")
    txt(cx + 26, cy + 140, [0.0], size: 7.5pt, anchor: "west")
    txt(cx + 26, cy + 280, [-1.0], size: 7.5pt, anchor: "west")
  })
}
