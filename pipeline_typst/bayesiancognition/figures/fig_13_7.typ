// 图 13.7 —— 实验数据与模型预测的散点比较（原图 721×640）
#import "_kit.typ": *
#let W = 721
#let H = 640
#let K = kit(W, H, wcm: 12.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 12.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let x0 = 90; let y0 = 60; let w = 560; let h = 500
    ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
    ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
    for t in range(0, 11) {
      let xx = x0 + t / 10 * w; txt(xx, y0 + h + 16, str(t), size: 7pt)
      let yy = y0 + h - t / 10 * h; txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east")
    }
    txt(x0 + w / 2, y0 + h + 42, [模型预测], size: 9pt)
    txt(x0 - 52, y0 + h / 2, [人类判断], size: 9pt, angle: -90deg)
    // 对角虚线
    draw.line((K.P)(x0, y0 + h), (K.P)(x0 + w, y0), stroke: (paint: rgb("#999999"), thickness: 0.8pt, dash: (2pt, 3pt)))
    for i in range(40) {
      let u = calc.rem(i * 37 + 11, 101) / 101.0
      let v = calc.min(1, calc.max(0, u * 0.9 + (calc.rem(i * 53 + 7, 41) - 20) * 0.012))
      circle(x0 + (0.08 + u * 0.86) * w, y0 + h - (0.08 + v * 0.86) * h, 3, fill: ink, stroke: none)
    }
  })
}
