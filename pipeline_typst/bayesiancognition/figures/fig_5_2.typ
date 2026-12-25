// 图 5.2 —— 原型、混合与样例三种类别表征的生成密度（原图 1014×321）
// 新对象位置 x 处：Prototype 单峰、Intermediate 双峰、Exemplar 多峰。
#import "_kit.typ": *
#let W = 1014
#let H = 321
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let panel(x0, title, peaks) = {
      let w = 238; let h = 130; let y0 = 196
      // 轴
      ln((x0, y0), (x0 + w, y0), stroke: st(ink, 1.0pt))
      ln((x0, y0), (x0, y0 - h - 8), stroke: st(ink, 1.0pt))
      for t in (0, 0.1, 0.2, 0.3, 0.4) {
        let yy = y0 - t / 0.4 * h
        ln((x0, yy), (x0 - 5, yy), stroke: st(ink, 0.8pt))
        txt(x0 - 9, yy, str(t), size: 8pt, anchor: "east")
      }
      txt(x0 - 42, y0 - h / 2, [概率密度], size: 8.5pt, angle: -90deg)
      txt(x0 + w / 2, y0 - h - 24, title, size: 9.5pt)
      txt(x0 + w / 2, y0 + 46, [位置的新物体], size: 9pt)
      // 位置刻度 x1..x5
      for i in range(5) {
        let xx = x0 + 26 + i * 43
        ln((xx, y0), (xx, y0 + 5), stroke: st(ink, 0.8pt))
        txt(xx, y0 + 14, [$x_#(i+1)$], size: 8pt)
        circle(xx, y0, 4, fill: ink, stroke: none)
      }
      // 曲线
      let pts = range(0, 101).map(i => {
        let x = i / 100.0
        let y = 0.0
        for p in peaks {
          y += p.at(1) * calc.exp(-calc.pow((x - p.at(0)) / 0.12, 2))
        }
        (x0 + x * w, y0 - y / 0.4 * h)
      })
      draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(rgb("#333333"), 1.2pt))
      for p in peaks {
        let xx = x0 + p.at(0) * w
        if peaks.len() > 1 {
          draw.line((K.P)(xx, y0), (K.P)(xx, y0 - 0.33 / 0.4 * h), stroke: (paint: ink, thickness: 0.7pt, dash: (3pt, 3pt)))
        } else {
          draw.line((K.P)(xx, y0), (K.P)(xx, y0 - 0.32 / 0.4 * h), stroke: (paint: ink, thickness: 0.7pt, dash: (3pt, 3pt)))
        }
      }
    }
    panel(74, [(原型)], ((0.5, 0.32),))
    panel(386, [(Intermediate)], ((0.36, 0.32), (0.70, 0.22)))
    panel(712, [(样例)], ((0.28, 0.24), (0.44, 0.24), (0.66, 0.24), (0.80, 0.24)))
  })
}
