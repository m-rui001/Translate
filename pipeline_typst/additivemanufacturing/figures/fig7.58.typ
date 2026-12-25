// =====================================================================
// 图 7.58 —— 不同线距试样的表面粗糙度
// 原图：figures/fig7.58.jpg（685×395）
// 结构：4 组（Ra/Rz/Rq/Rt）× 4 种扫描间距（0.11/0.13/0.15/0.17 mm）
//       柱状图，纵轴 (um) 0,00–80,00。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 685
#let H = 395
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cols = (rgb("#3a5f9a"), rgb("#c0392b"), rgb("#8fc24a"), rgb("#7a4a9a"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 16, [(um)], size: 11pt, fill: black, anchor: "west")

  let x0 = 72
  let x1 = 510
  let y0 = 340
  let y1 = 42
  let yv(v) = y0 - v / 80 * (y0 - y1)
  for k in range(0, 9) {
    let v = k * 10
    ln((x0, yv(v)), (x1, yv(v)), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(x0 - 8, yv(v), [#(v),00], size: 8.5pt, anchor: "east")
  }
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y1), (x0, y0), stroke: st(rgb("#333333"), 1pt))

  let groups = (
    (label: "Ra", vals: (10.0, 11.5, 15.0, 13.0)),
    (label: "Rz", vals: (35.0, 43.5, 54.0, 44.0)),
    (label: "Rq", vals: (12.5, 15.5, 18.5, 15.5)),
    (label: "Rt", vals: (56.0, 69.0, 76.0, 64.0)),
  )
  let gw = (x1 - x0) / 4
  let bw = 18
  for (gi, g) in groups.enumerate() {
    let gx = x0 + gw * (gi + 0.5)
    for (si, v) in g.vals.enumerate() {
      let cx = gx - 2 * bw + si * bw
      rect(cx, yv(v), cx + bw - 2, y0, fill: cols.at(si), stroke: none)
    }
    txt(gx, y0 + 16, g.label, size: 9pt)
  }
  // 图例
  let labels = ([扫描间距 0.11 mm], [扫描间距 0.13 mm], [扫描间距 0.15 mm], [扫描间距 0.17 mm])
  for (si, lab) in labels.enumerate() {
    let y = 160 + si * 30
    draw.rect(P(550, y - 6), P(562, y + 6), fill: cols.at(si), stroke: none)
    txt(568, y, lab, size: 8.4pt, anchor: "west")
  }
})
