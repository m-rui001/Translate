// 图 3.25 —— 使用 Times 字体的 ECDF 图（原图 640×480，ggplot 风格）
// 曲线与图 3.24 相同，但字体换成 Times 衬线体；x=value，y=ecdf。
#import "/figures/_vec_common.typ": *
#let W = 640
#let H = 480
#let u = 8.5 / W
#let genes = (("Fgf4", rgb("#F8766D")), ("Gata4", rgb("#7CAF00")), ("Gata6", rgb("#00BFC4")), ("Sox2", rgb("#C77CFF")))
#let curves = (
  ((2.2, 0.0), (2.6, 0.05), (2.8, 0.35), (3.1, 0.42), (3.4, 0.50), (3.9, 0.53), (4.6, 0.56), (5.2, 0.60), (6.5, 0.64), (7.6, 0.67), (8.8, 0.72), (9.4, 0.80), (10.0, 0.85), (10.6, 0.92), (11.0, 0.97), (11.5, 1.0), (12.5, 1.0)),
  ((2.6, 0.0), (3.2, 0.02), (3.6, 0.10), (3.9, 0.42), (4.2, 0.60), (4.6, 0.68), (5.4, 0.76), (6.2, 0.82), (7.2, 0.86), (8.2, 0.91), (9.0, 0.95), (10.0, 0.98), (11.2, 1.0), (12.5, 1.0)),
  ((3.0, 0.0), (3.4, 0.02), (3.8, 0.15), (4.2, 0.55), (4.6, 0.82), (5.0, 0.88), (5.8, 0.92), (6.6, 0.96), (7.4, 1.0), (12.5, 1.0)),
  ((2.0, 0.0), (2.4, 0.06), (3.0, 0.14), (3.4, 0.17), (4.6, 0.20), (5.8, 0.23), (6.8, 0.27), (7.8, 0.31), (8.6, 0.36), (9.2, 0.45), (9.8, 0.55), (10.4, 0.70), (10.9, 0.85), (11.4, 0.95), (12.0, 1.0), (12.5, 1.0)),
)

#fig(W, H, u, P => {
  let px0 = 72
  let px1 = 520
  let py0 = 24
  let py1 = 435
  let x(v) = px0 + (v - 1.5) / 11.5 * (px1 - px0)
  let y(v) = py1 - v * (py1 - py0 - 14)
  gpanel(P, px0, py0, px1, py1, xg: (x(2.5), x(5.0), x(7.5), x(10.0), x(12.5)), yg: (y(0), y(0.25), y(0.5), y(0.75), y(1.0)))
  for (ci, pts) in curves.enumerate() {
    ln(P, pts.map(((v, d)) => (x(v), y(d))), paint: genes.at(ci).at(1), sw: 1.4pt)
  }
  for v in (2.5, 5.0, 7.5, 10.0, 12.5) { t(P, x(v), py1 + 16, str(v), size: 9pt, anchor: "center") }
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { t(P, px0 - 8, y(v), if v == 0 { "0.00" } else { str(v) }, size: 9pt, anchor: "end") }
  t(P, 295, 465, "值", size: 11pt, anchor: "center")
  t(P, 22, 235, "ecdf", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 548
  let ly = 195
  t(P, lx + 26, ly - 18, "基因", size: 9.5pt, anchor: "center")
  for (i, (lab, col)) in genes.enumerate() {
    let yy = ly + i * 38
    box(P, lx, yy, lx + 44, yy + 34, fill: rgb("#F7F7F7"), paint: rgb("#E0E0E0"), sw: 0.7pt)
    seg(P, lx + 4, yy + 17, lx + 40, yy + 17, paint: col, sw: 1.2pt)
    t(P, lx + 50, yy + 22, lab, size: 8pt, anchor: "start")
  }
}, size: 8pt, font: ("Times New Roman", "Noto Serif SC"))
