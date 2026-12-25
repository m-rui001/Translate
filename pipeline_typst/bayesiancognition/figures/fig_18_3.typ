// 图 18.3 —— 反事实眼跳率与一致性判断（原图 1040×818）
#import "_kit.typ": *
#let W = 1040
#let H = 818
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for p in range(2) {
      let x0 = 80 + p * 470; let y0 = 80; let w = 390; let h = 260
      txt(x0 + w / 2, y0 - 26, if p == 0 { [眼跳频率] } else { [一致性带有因果 statement] }, size: 10pt)
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for t in (0, 25, 50, 75, 100) { let yy = y0 + h - t / 100 * h; txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      for g in range(3) {
        for k in range(2) {
          let hh = (if g == 0 { 88 } else if g == 1 { 70 } else { 28 }) / 100 * h * (1 - k * 0.2)
          rect(x0 + 44 + g * 112 + k * 34, y0 + h - hh, x0 + 72 + g * 112 + k * 34, y0 + h, fill: if k == 0 { rgb("#b0b0b0") } else { ink }, stroke: none)
        }
        txt(x0 + 74 + g * 112, y0 + h + 18, str(g + 1), size: 8pt)
      }
      txt(x0 + w / 2, y0 + h + 40, [试次类型], size: 8.5pt)
    }
  })
}
