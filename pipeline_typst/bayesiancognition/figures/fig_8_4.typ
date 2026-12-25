// 图 8.4 —— 因果图式学习：类型 I–IV 的层级树与特征预测（原图 1033×521）
#import "_kit.typ": *
#let W = 1033
#let H = 521
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 四个类型：每个小面板 (a) Type I...
    let types = ([类型 I], [类型 II], [类型 III], [类型 IV])
    for t in range(4) {
      let x0 = 48 + t * 248
      txt(x0, 26, types.at(t), size: 8.5pt)
      // 浅灰背景圆节点与层级
      let cols = (rgb("#c8c8c8"), rgb("#a0a0a0"), rgb("#787878"), rgb("#303030"))
      for lvl in range(3) {
        let n = 2 + lvl
        for i in range(n) {
          let cx = x0 + 30 + i * 34 + (2 - lvl) * 8
          let cy = 60 + lvl * 30
          circle(cx, cy, 7, fill: cols.at(calc.rem(t + lvl + i, 4)), stroke: st(ink, 0.6pt))
        }
      }
      // 下方彩条（特征）与箭头
      arr((x0 + 110, 152), (x0 + 110, 204), col: ink, t: 0.8pt, scale: 0.35)
      for k in range(10) {
        let h = 16 + calc.rem(k * 7 + t * 5, 19)
        rect(x0 + 16 + k * 19, 216 + 22 - h, x0 + 28 + k * 19, 238, fill: cols.at(calc.rem(t * 2 + k, 4)), stroke: st(ink, 0.5pt))
      }
      txt(x0 + 110, 262, [特征], size: 6.8pt)
    }
    // (b) 三个图：纵轴正确率 0..100
    for p in range(3) {
      let x0 = 80 + p * 318; let y0 = 316; let w = 256; let h = 148
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.8pt))
      ln((x0, y0 + h), (x0, y0), stroke: st(ink, 0.8pt))
      for t in (0, 50, 100) { let yy = y0 + h - t / 100 * h; txt(x0 - 8, yy, str(t), size: 6.5pt, anchor: "east") }
      // 4 条曲线
      for c in range(4) {
        let pts = range(0, 31).map(i => {
          let x = i / 30.0
          let y = 0.95 - calc.exp(-x * (6 + c * 2.5)) * (0.25 + c * 0.1)
          (x0 + x * w, y0 + h - calc.min(1, y) * h)
        })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(ink, 1.0pt))
      }
      txt(x0 + w / 2, y0 + h + 20, [Training], size: 7pt)
      txt(48, y0 + 60, [准确率 [%]], size: 7.5pt, angle: -90deg)
    }
  })
}
