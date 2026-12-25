// 图 10.4 —— 生成性/预防性因果归纳的响应曲面（原图 1141×677，3D 曲面定性重绘）
#import "_kit.typ": *
#let W = 1141
#let H = 677
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let panel(x0, title, colA, colB) = {
      // 3D 网格底面
      let cx = x0 + 220; let cy = 520
      (K.pl)(((cx - 190, cy), (cx + 60, cy + 80), (cx + 250, cy - 30), (cx, cy - 100)), stroke: st(rgb("#888888"), 0.7pt), close: true)
      // 网格线
      for i in range(1, 6) {
        let t = i / 6
        ln((cx - 190 + t * 190, cy + t * 0), (cx + 60 + t * 190, cy + 80 - t * 0), stroke: st(rgb("#b0b0b0"), 0.5pt))
      }
      // 曲面：由网格条带组成（前高后低/前低后高）
      let colors = (colA, colB)
      for j in range(8) {
        let t = j / 8.0
        let yy = 420 + t * 110
        let pts = range(0, 20).map(i => {
          let s = i / 19.0
          let x = cx - 170 + s * 400
          let z = 130 * calc.exp(-calc.pow((s - 0.5) / 0.32, 2)) * (0.4 + 0.6 * t)
          (x, yy - z)
        })
        if calc.rem(j, 2) == 0 {
          draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(colors.at(if j < 4 { 0 } else { 1 }), 1.0pt))
        }
      }
      // 轴与标签
      ln((cx - 190, cy), (cx - 250, cy - 120), stroke: st(ink, 0.9pt))
      ln((cx - 190, cy), (cx - 80, cy + 40), stroke: st(ink, 0.9pt))
      ln((cx - 190, cy), (cx - 190, cy - 150), stroke: st(ink, 0.9pt))
      txt(cx - 40, cy + 90, [$P(D|C)$], size: 9pt)
      txt(cx - 270, cy - 150, [$P(C)$], size: 9pt)
      txt(cx - 120, cy - 170, [原因], size: 8pt)
      txt(cx + 30, cy - 160, [效应], size: 8pt)
      txt(cx - 270, cy + 20, [生成], size: 8pt)
      txt(cx + 40, cy + 100, title, size: 9pt)
    }
    panel(50, [预防性], rgb("#d06020"), rgb("#f0c040"))
    panel(570, [预防性], rgb("#d06020"), rgb("#f0c040"))
    txt(52, 46, [$P(D|C)$], size: 9pt)
    txt(576, 46, [$P(D|-C)$], size: 9pt)
  })
}
