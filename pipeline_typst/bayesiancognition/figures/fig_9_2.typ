// 图 9.2 —— 四种因果结构（I–IV）下的特征学习曲线（原图 1040×658）
#import "_kit.typ": *
#let W = 1040
#let H = 658
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, arr) = (K.rect, K.txt, K.ln, K.circle, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 四个结构图（上排）：每个是一棵小树/层级
    let titles = ([I], [II], [III], [IV])
    let labels = ([类型 I], [类型 II], [类型 III], [类型 IV])
    for t in range(4) {
      let x0 = 26 + t * 256
      txt(x0 + 110, 28, labels.at(t), size: 9pt)
      // 结构小图：底层 3 个对象节点，上层特征节点
      let cols = (rgb("#c8c8c8"), rgb("#9a9a9a"), rgb("#666666"), rgb("#303030"))
      for lvl in range(3) {
        let n = 2 + lvl
        for i in range(n) {
          let cx = x0 + 56 + i * 34
          let cy = 48 + lvl * 36
          circle(cx, cy, 8, fill: cols.at(calc.rem(t + lvl + i, 4)), stroke: st(ink, 0.6pt))
          if lvl > 0 { ln((cx, cy - 8), (cx, cy - 28), stroke: st(ink, 0.7pt)) }
        }
      }
      // 预测条
      arr((x0 + 110, 148), (x0 + 110, 186), col: ink, t: 0.8pt, scale: 0.35)
      for k in range(10) {
        let h = 10 + calc.rem(k * 7 + t * 5, 24)
        rect(x0 + 14 + k * 20, 222 - h, x0 + 26 + k * 20, 222, fill: cols.at(calc.rem(t * 2 + k, 4)), stroke: st(ink, 0.5pt))
      }
    }
    // 下排四个学习曲线
    for p in range(4) {
      let x0 = 56 + p * 246; let y0 = 330; let w = 186; let h = 250
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.8pt))
      ln((x0, y0 + h), (x0, y0), stroke: st(ink, 0.8pt))
      for t in (0, 0.5, 1) { txt(x0 - 8, y0 + h - t * h, str(t), size: 6.5pt, anchor: "east") }
      for t in (0, 0.5, 1) { txt(x0 + t * w, y0 + h + 14, str(t), size: 6.5pt) }
      txt(x0 + w / 2, y0 + h + 30, [Train], size: 7pt)
      txt(x0 - 34, y0 + h / 2, [概率], size: 7pt, angle: -90deg)
      for c in range(4) {
        let pts = range(0, 31).map(i => {
          let x = i / 30.0
          let y = calc.min(1, 1 - calc.exp(-x * (3.5 + c * 1.8)))
          (x0 + x * w, y0 + h - y * h)
        })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(ink, 1.0pt))
      }
    }
  })
}
