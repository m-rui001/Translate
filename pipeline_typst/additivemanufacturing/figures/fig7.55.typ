// =====================================================================
// 图 7.55 —— PBF-LB/P 零件表面粗糙度评估（成形平台 6）
// 原图：figures/fig7.55.jpg（551×294）
// 结构：4 组（Ra/Rz/Rq/Rt）× 4 系列柱状图，纵轴 µm 0–100。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 551
#let H = 294
#let kit = kit(W, H, wcm: 12.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cols = (rgb("#3a5f9a"), rgb("#8fc24a"), rgb("#c0392b"), rgb("#7a4a9a"))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(276, 18, [成形平台 6], size: 15pt, fill: black, weight: "bold")

  // 绘图区：x 60..392，y 42..246（0→246，100→42）
  let x0 = 60
  let x1 = 392
  let y0 = 246
  let yv(v) = y0 - v / 100 * (y0 - 42)
  for k in range(0, 6) {
    let v = k * 20
    ln((x0, yv(v)), (x1, yv(v)), stroke: st(rgb("#c8c8c8"), 0.8pt))
    txt(x0 - 8, yv(v), str(v), size: 8.5pt, anchor: "east")
  }
  // 轴
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, 42), (x0, y0), stroke: st(rgb("#333333"), 1pt))
  draw.content(P(24, 144), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt, fill: black, weight: "bold")[µm]))
  txt(226, 272, [表面粗糙度], size: 11pt, fill: black)

  let groups = (
    (label: "Ra", vals: (11, 10, 12, 9)),
    (label: "Rz", vals: (41, 38, 40, 35)),
    (label: "Rq", vals: (13, 12, 14, 11)),
    (label: "Rt", vals: (77, 72, 75, 63)),
  )
  let gw = (x1 - x0) / 4
  let bw = 12
  for (gi, g) in groups.enumerate() {
    let gx = x0 + gw * (gi + 0.5)
    for (si, v) in g.vals.enumerate() {
      let cx = gx - 2 * bw + si * bw
      rect(cx, yv(v), cx + bw - 2, y0, fill: cols.at(si), stroke: none)
    }
    txt(gx, y0 + 16, g.label, size: 8.5pt)
  }
  // 图例
  let labels = ([朝上], [朝下], [朝上], [朝下])
  for (si, lab) in labels.enumerate() {
    let y = 118 + si * 30
    draw.rect(P(432, y - 6), P(444, y + 6), fill: cols.at(si), stroke: none)
    txt(450, y, lab, size: 9pt, anchor: "west")
  }
})
