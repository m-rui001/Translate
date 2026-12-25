// 图 3.9 —— 由 10 次抛硬币数据得到的后验几率与似然（原图 1038×304）
// (a) 不同正面数下 h1 相对 h0 的对数后验几率；(b) 三组数据的似然曲线。
#import "_kit.typ": *
#let W = 1038
#let H = 304
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 柱状图：x 0..10，y -1..5
    txt(28, 28, [(一只)], size: 9pt)
    let x0 = 118; let x1 = 842; let y0 = 110; let y1 = 200
    ln((x0, y1), (x1, y1), stroke: st(ink, 0.9pt))
    ln((x0, y0), (x0, y1 + 20), stroke: st(ink, 0.9pt))
    for t in (-1, 0, 1, 2, 3, 4, 5) {
      let yy = 200 - (t + 1) / 6 * 120
      ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.7pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east")
    }
    let vals = (4.6, 2.3, 0.7, -0.2, -0.67, -0.85, -0.67, -0.2, 0.7, 2.3, 4.6)
    for (i, v) in vals.enumerate() {
      let xx = 128 + i * 64.5
      let yy = 200 - (v + 1) / 6 * 120
      rect(xx, calc.min(yy, 200), xx + 38, calc.max(yy, 200), fill: rgb("#222222"), stroke: none)
      txt(xx + 19, 214, str(i), size: 7pt)
    }
    txt(480, 236, [数量的头 ($N_H$)], size: 8pt)
    txt(56, 140, [对数后验 odds 在 favor 的 $h_1$], size: 8pt, angle: -90deg)
    // (b) 概率曲线
    txt(86, 258, [(b)], size: 9pt)
    let bx0 = 118; let bx1 = 842; let by0 = 278; let by1 = 340
    ln((bx0, by0), (bx1, by0), stroke: st(ink, 0.9pt))
    ln((bx0, by0), (bx0, by1 - 22), stroke: st(ink, 0.9pt))
    for t in (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1) {
      let xx = bx0 + t * (bx1 - bx0)
      ln((xx, by0), (xx, by0 + 4), stroke: st(ink, 0.7pt)); txt(xx, by0 + 12, if t == 0 { [0] } else if t == 1 { [1] } else { str(t) }, size: 7pt)
    }
    for t in (0, 1, 2, 3, 4, 5, 6, 7) {
      let yy = by0 - t / 7 * 74
      ln((bx0, yy), (bx0 - 4, yy), stroke: st(ink, 0.7pt)); txt(bx0 - 8, yy, str(t), size: 7pt, anchor: "east")
    }
    txt(bx0 - 40, 295, [概率], size: 8pt, angle: -90deg)
    txt(480, 364 - 12, [$theta$], size: 9pt)
    txt(bx0 + 10, by1 - 42, [$times 10^(-3)$], size: 7pt, anchor: "west")
    // 虚线：P(d|h0) 水平线 y=1
    ln((bx0, by0 - 74 / 7), (bx1, by0 - 74 / 7), stroke: (paint: ink, thickness: 0.7pt, dash: (1pt, 3pt)))
    // 三条曲线：分别对应 60%/80%/100% 正面
    let c1 = ((0.1, 0.05), (0.2, 0.3), (0.3, 0.55), (0.4, 1.0), (0.5, 1.25), (0.6, 1.3), (0.7, 1.05), (0.8, 0.45), (0.9, 0.02))
    let c2 = ((0.2, 0.02), (0.3, 0.05), (0.4, 0.18), (0.5, 0.55), (0.6, 2.7), (0.7, 5.0), (0.8, 6.6), (0.9, 4.0), (0.97, 0.2))
    draw.line(..c1.map(q => (K.P)(bx0 + q.at(0) * (bx1 - bx0), by0 - q.at(1) / 7 * 74)), stroke: st(ink, 1.0pt))
    draw.line(..c2.map(q => (K.P)(bx0 + q.at(0) * (bx1 - bx0), by0 - q.at(1) / 7 * 74)), stroke: (paint: ink, thickness: 1.0pt, dash: (4pt, 3pt)))
    // 图例
    rect(150, 300, 512, 386, fill: white, stroke: st(ink, 0.8pt))
    ln((164, 322), (222, 322), stroke: st(ink, 0.9pt)); txt(230, 322, [$P("HHTHTTHHHT" | theta, h_1)$], size: 7.5pt, anchor: "west")
    ln((164, 344), (222, 344), stroke: st(ink, 0.9pt, dash: (4pt, 3pt))); txt(230, 344, [$P("HHTHHHTHHH" | theta, h_1)$], size: 7.5pt, anchor: "west")
    ln((164, 366), (222, 366), stroke: (paint: ink, thickness: 0.8pt, dash: (1pt, 3pt))); txt(230, 366, [$P(d | h_0)$], size: 7.5pt, anchor: "west")
  })
}
