// =====================================================================
// 图 8.4 —— 通过控制孔隙分布百分比实现的密度变化
// 原图：figures/fig8.4.jpg（780×426）
// 结构：上方灰度渐变条（左黑高密度 → 右白低密度），两侧箭头与 High/Low
//       密度 标注；下方三个方框分别表示 95% / 56% / 10% 密度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 780
#let H = 426
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 灰度渐变条
  let x0 = 122
  let x1 = 654
  let y0 = 8
  let y1 = 200
  for k in range(0, 160) {
    let t = k / 159.0
    let g = luma(t * 100%)
    draw.rect(P(x0 + t * (x1 - x0), y0), P(x0 + (t + 0.007) * (x1 - x0), y1), fill: g, stroke: none)
  }
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt + luma(120))

  // 两侧箭头与文字
  pl(((84, 86), (84, 112), (112, 112), (112, 130), (132, 99), (112, 68), (112, 86)), close: true, fill: luma(20), stroke: none)
  txt(2, 88, [高], size: 10pt, fill: black, anchor: "west")
  txt(2, 110, [密度], size: 10pt, fill: black, anchor: "west")
  pl(((686, 88), (686, 112), (660, 112), (660, 130), (640, 99), (660, 68), (660, 88)), close: true, fill: luma(20), stroke: none)
  txt(778, 88, [低], size: 10pt, fill: black, anchor: "east")
  txt(778, 110, [密度], size: 10pt, fill: black, anchor: "east")

  // 三个密度方框：由花括号分别连到渐变条
  let boxes = (
    (x0: 128, fill: 0.95, label: [95% 密度]),
    (x0: 310, fill: 0.56, label: [56% 密度]),
    (x0: 486, fill: 0.10, label: [10% 密度]),
  )
  for (bi, b) in boxes.enumerate() {
    let bx = b.x0
    let by = 243
    let bw = 152
    let bh = 152
    rect(bx, by, bx + bw, by + bh, fill: white, stroke: 0.7pt + luma(130))
    // 上方花括号/刻度
    ln(((bx + bx + bw) / 2, 204), ((bx + bx + bw) / 2, 216), stroke: st(luma(60), 0.8pt))
    ln((bx + 4, 204), (bx + bw - 4, 204), stroke: st(luma(60), 0.8pt))
    // 颗粒：8x8 网格按密度填充
    let n = 8
    let cell = bw / n
    for r in range(n) {
      for c in range(n) {
        let idx = r * n + c
        let keep = calc.rem(idx * 0.6180339887, 1) < b.fill
        if keep {
          circle(bx + (c + 0.5) * cell, by + (r + 0.5) * cell, cell * 0.30, fill: luma(20), stroke: none)
        }
      }
    }
    txt(bx + bw / 2, by + bh + 20, b.label, size: 12pt, fill: black)
  }
})
