// 图 8.3 —— 典型性与类别结构（原图 1038×482）：
// (a) 5 个刺激在颜色/形状/大小特征上的描述；(b) 两个类别中刺激的典型性评分。
#import "_kit.typ": *
#let W = 1038
#let H = 482
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(30, 30, [(一只)], size: 10pt)
    // 表格 5 行 × 几张图片列 + 4 特征列
    let rows = 5
    let hy = 64
    txt(162, hy, [刺激], size: 8pt)
    txt(330, hy, [颜色], size: 8pt); txt(430, hy, [形状], size: 8pt); txt(520, hy, [大小], size: 8pt); txt(610, hy, [Texture], size: 8pt)
    ln((86, hy + 12), (720, hy + 12), stroke: st(ink, 0.8pt))
    let shapes = ("circle", "方形", "三角形", "star", "hexagon")
    for r in range(rows) {
      let y = 96 + r * 32
      txt(96, y, str(r + 1), size: 7pt)
      circle(170, y, 9, fill: rgb("#888888"), stroke: st(ink, 0.8pt))
      txt(330, y, "颜色 " + str(r + 1), size: 7pt)
      txt(430, y, shapes.at(r), size: 7pt)
      txt(520, y, "大小 " + str(calc.rem(r, 3) + 1), size: 7pt)
      txt(610, y, "tex " + str(calc.rem(r * 2, 3) + 1), size: 7pt)
    }
    // (b) 两组柱状图（典型性评分）
    txt(30, 290, [(b)], size: 10pt)
    let panel(x0, title, vals) = {
      txt(x0 + 180, 286, title, size: 8.5pt)
      ln((x0, 410), (x0 + 360, 410), stroke: st(ink, 0.8pt))
      ln((x0, 410), (x0, 320), stroke: st(ink, 0.8pt))
      for (i, v) in vals.enumerate() {
        let bx = x0 + 40 + i * 60
        rect(bx, 410 - v * 100, bx + 38, 410, fill: rgb("#333333"), stroke: none)
      }
    }
    panel(90, [类别一只], (0.85, 0.78, 0.62, 0.30, 0.18))
    panel(570, [类别 B], (0.20, 0.32, 0.65, 0.80, 0.88))
  })
}
