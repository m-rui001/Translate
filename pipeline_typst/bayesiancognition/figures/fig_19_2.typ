// 图 19.2 —— 不同条件/通道的时域响应曲线阵列（原图 1039×1065）
#import "_kit.typ": *
#let W = 1039
#let H = 1065
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 6 行 × 4 列小图（示意 ERP/时域波形）
    for r in range(5) {
      for c in range(4) {
        let x0 = 84 + c * 232; let y0 = 60 + r * 196; let w = 190; let h = 130
        rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(rgb("#bbb"), 0.7pt))
        for k in range(3) {
          let off = (k - 1) * 34
          let pts = range(0, 41).map(i => {
            let t = i / 40.0
            let v = calc.exp(-calc.pow((t - 0.42 - k * 0.05) / 0.12, 2)) * (34 - k * 6) * (if calc.rem(r + c + k, 2) == 0 { 1 } else { -1 })
            (x0 + 8 + t * (w - 16), y0 + h / 2 + off - v * 0.8)
          })
          draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 0.8pt))
        }
        if r == 0 { txt(x0 + w / 2, y0 - 12, ("一只","B","C","D").at(c), size: 8pt) }
      }
    }
    txt(30, 500, [反应], size: 9pt, angle: -90deg)
    txt(520, 1046, [时间], size: 9pt)
  })
}
