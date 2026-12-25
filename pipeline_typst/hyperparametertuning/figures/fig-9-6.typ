// 图 9.6：9 个超参数（alpha、colsample_bytree、…）的取值轨迹对比
#set page(width: 14cm, height: 14cm * 685 / 1201, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1201
#let H = 685
#let u = 14cm / W
#let X(v) = 130 + v * 630
#let Y(v) = 520 - v / 48 * 460

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  for v in (0.0, 0.25, 0.5, 0.75, 1.0) { seg(u, X(v), 55, X(v), 520, color: rgb("#EBEBEB"), thick: 0.6pt) }
  for v in (10.0, 20.0, 30.0, 40.0) { seg(u, 130, Y(v), 760, Y(v), color: rgb("#EBEBEB"), thick: 0.6pt) }

  let cols = (rgb("#F8766D"), rgb("#D99A00"), rgb("#A3A500"), rgb("#22B860"), rgb("#21BFA6"), rgb("#20A6DC"), rgb("#6B84C6"), rgb("#CC6CB9"), rgb("#EB6BA6"))
  let names = ("alpha", "colsample_bytree", "eta", "gamma", "lambda", "max_depth", "min_child_weight", "nrounds", "subsample")
  // 各超参数轨迹（归一化到 0..1 的横坐标，值 0..45）
  let curves = (
    (0.0, 2.2), (0.2, 2.1), (0.4, 2.2), (0.6, 2.6), (0.75, 3.1), (0.85, 4.5), (0.90, 8.0), (0.94, 15.0), (0.97, 26.0), (0.99, 38.0), (1.0, 45.0),
  )
  let mkdata(k) = {
    let pts = ()
    for (t, v) in curves {
      if k == 0 { pts.push((X(t), Y(v))) }
      else if k == 2 { pts.push((X(t), Y(2.3 + (v - 2.2) * 0.10 + (if t > 0.75 { (t - 0.75) * 8 } else { 0 })))) }
      else if k == 3 { pts.push((X(t), Y(2.2 + (if t > 0.8 { (t - 0.8) * 16 } else { 0 })))) }
      else if k == 1 { pts.push((X(t), Y(2.5 + t * 0.5))) }
      else if k == 4 { pts.push((X(t), Y(2.9 - t * 0.4))) }
      else if k == 5 { pts.push((X(t), Y(1.9 + (if t > 0.3 and t < 0.6 { 0 } else { 0.3 })))) }
      else if k == 6 { pts.push((X(t), Y(2.4 + t * 0.1))) }
      else if k == 7 { pts.push((X(t), Y(2.6 - t * 0.6))) }
      else { pts.push((X(t), Y(3.1 - t * 0.8))) }
    }
    pts
  }
  for k in range(0, 9) { spline(u, mkdata(k), color: cols.at(k), thick: 1.6pt) }
  // 端点圆点
  for k in range(0, 9) {
    let p = mkdata(k).at(0)
    circ(u, p.at(0), p.at(1), 4.8, fill: cols.at(k), color: none)
  }

  rect(u, 130, 55, 760, 520, fill: none, color: ink, thick: 1.1pt)
  for (v, s) in ((0.00, "0.00"), (0.25, "0.25"), (0.50, "0.50"), (0.75, "0.75"), (1.00, "1.00")) { seg(u, X(v), 520, X(v), 532, color: ink, thick: 1.1pt); lbl(u, X(v), 558, s, size: 10pt) }
  for (v, s) in ((0, "0"), (10, "10"), (20, "20"), (30, "30"), (40, "40")) { seg(u, 118, Y(v), 130, Y(v), color: ink, thick: 1.1pt); lbl(u, 110, Y(v) + 1, s, size: 10pt, anchor: "east") }
  lbl(u, 58, 290, [y], size: 11pt, rot: -90deg)

  lbl(u, 815, 190, [名称], size: 12pt, anchor: "west")
  for k in range(0, 9) {
    let yy = 240 + k * 36
    seg(u, 812, yy, 854, yy, color: cols.at(k), thick: 1.6pt)
    circ(u, 833, yy, 4.8, fill: cols.at(k), color: none)
    lbl(u, 868, yy, names.at(k), size: 10pt, anchor: "west")
  }
})
