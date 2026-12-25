// 图 5.3 —— (a) 同化性错觉与 (b) 对比性错觉的刺激-感知映射（原图 868×961）
#import "_kit.typ": *
#let W = 868
#let H = 961
#let K = kit(W, H, wcm: 13.0)
#let (txt, ln, circle, pl, curve) = (K.txt, K.ln, K.circle, K.pl, K.curve)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 两组面板的公共结构
    let panel(yTop, yBot, label, wave1) = {
      txt(20, yTop - 6, label, size: 10pt)
      txt(480, yTop - 4, [实际刺激], size: 10pt)
      txt(480, yBot + 66, [感知的刺激], size: 10pt)
      // 上排实际刺激 * 号
      for i in range(32) {
        let x = 100 + i * 22.8
        txt(x, yTop + 26, [✱], size: 15pt, fill: rgb("#333333"))
      }
      // 下排感知刺激
      for i in range(32) {
        let x = 100 + i * 22.8
        let off = if wave1 { calc.sin(i / 31 * calc.pi * 2) * 28 } else { calc.sin(i / 31 * calc.pi * 2) * 22 }
        txt(x, yBot, [✱], size: 15pt, fill: rgb("#333333"))
        draw.line((K.P)(100 + i * 22.8, yTop + 34), (K.P)(x + off * 0.15, yBot - 10), stroke: st(rgb("#333333"), 0.7pt))
      }
      // 钟形曲线
      let pts = range(0, 101).map(i => {
        let u = i / 100
        let y = yTop + (yBot - yTop) * (if wave1 { 0.58 - 0.34 * calc.sin(u * calc.pi) - 0.18 * calc.sin(u * calc.pi * 2) } else { 0.58 - 0.30 * calc.sin(u * calc.pi * 2) })
        (40 + u * 800, y)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.0pt))
    }
    panel(84, 420, [(一只)], false)
    panel(544, 876, [(b)], true)
    // (b) 下排感知位置呈双峰分布，修正点位置
    txt(100, 602, [实际刺激], size: 10pt); txt(100, 470, [感知的刺激], size: 10pt)
  })
}
