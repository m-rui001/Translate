// 图 7.1：RMSE 随 ntree 变化的调优曲线（左：0–100；右：0–1000）
#set page(width: 14cm, height: 14cm * 639 / 1409, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1409
#let H = 639
#let u = 14cm / W

#let panel(x0, x1, y0, y1, xt, yt, xlab, pts) = {
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = y1 - (v - 0.475) / 0.30 * (y1 - y0)
  rect(u, x0, y0, x1, y1, fill: white, color: ink, thick: 1.1pt)
  spline(u, pts.map(p => (X(p.at(0)), Y(p.at(1)))), color: ink, thick: 1.0pt)
  for (v, s) in xt { seg(u, X(v), y1, X(v), y1 + 12, color: ink, thick: 1.1pt); lbl(u, X(v), y1 + 38, s, size: 10pt) }
  for (v, s) in yt { seg(u, x0 - 12, Y(v), x0, Y(v), color: ink, thick: 1.1pt); lbl(u, x0 - 20, Y(v), s, size: 10pt, rot: -90deg) }
  lbl(u, (x0 + x1) / 2, y1 + 82, xlab, size: 11pt)
  lbl(u, x0 - 70, (y0 + y1) / 2, [RMSE], size: 11pt, rot: -90deg)
}

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)
  panel(135, 690, 60, 520, ((0.0, "0"), (0.2, "20"), (0.4, "40"), (0.6, "60"), (0.8, "80"), (1.0, "100")), ((0.50, "0.50"), (0.55, "0.55"), (0.60, "0.60"), (0.65, "0.65"), (0.70, "0.70"), (0.75, "0.75")), [ntree],
    ((0.02, 0.77), (0.03, 0.70), (0.05, 0.63), (0.07, 0.57), (0.10, 0.54), (0.15, 0.525), (0.25, 0.505), (0.40, 0.493), (0.60, 0.487), (0.80, 0.484), (1.0, 0.482)))
  panel(800, 1370, 60, 520, ((0.0, "0"), (0.2, "200"), (0.4, "400"), (0.6, "600"), (0.8, "800"), (1.0, "1000")), ((0.50, "0.50"), (0.55, "0.55"), (0.60, "0.60"), (0.65, "0.65"), (0.70, "0.70"), (0.75, "0.75")), [ntree],
    ((0.005, 0.77), (0.012, 0.70), (0.02, 0.62), (0.03, 0.55), (0.04, 0.51), (0.06, 0.498), (0.10, 0.49), (0.15, 0.483), (0.25, 0.481), (0.50, 0.482), (0.75, 0.483), (1.0, 0.483)))
})
