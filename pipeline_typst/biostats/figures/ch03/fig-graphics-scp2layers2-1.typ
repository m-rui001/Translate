// 图 3.10 —— 散点图 + 平滑曲线（点按样本分组着色，原图 560×560，ggplot 风格）
// x=X1426642_at，y=X1418765_at；散点取自 8 个 样本组 色，叠加灰色置信带与蓝色平滑曲线。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 8.5 / W
#let cols = (rgb("#C4A5DE"), rgb("#F5B86A"), rgb("#A9C7E8"), rgb("#F0942B"), rgb("#B5D99C"), rgb("#4B8FC7"), rgb("#D73027"), rgb("#3FA34D"))
#let rnd(i, k) = {
  let s = calc.sin(i * 12.9898 + k * 78.233) * 43758.5453
  s - calc.floor(s)
}
#let smooth(x) = {
  if x < 9.5 { 13.2 - 1.9 * (x - 4.2) / 3.3 + 0.5 * calc.exp(-0.5 * calc.pow((x - 7.8) / 1.4, 2)) } else { 10.4 - 5.8 * calc.pow(calc.max(0.0, (x - 9.6) / 2.9), 1.35) }
}

#fig(W, H, u, P => {
  let px0 = 65
  let px1 = 525
  let py0 = 28
  let py1 = 510
  let x(v) = px0 + (v - 3.5) / 9.4 * (px1 - px0)
  let y(v) = py1 - (v - 3.5) / 11.0 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (x(5), x(7.5), x(10), x(12.5)), yg: (y(5), y(10)))
  let up = ()
  let dn = ()
  for k in range(0, 141) {
    let xv = 4.1 + k * 8.4 / 140
    let hw = 0.35 + 0.25 * calc.exp(-0.5 * calc.pow((xv - 10.5) / 1.2, 2)) + 0.9 * calc.pow(calc.max(0, xv - 10.0) / 2.5, 2)
    up.push((x(xv), y(smooth(xv) + hw)))
    dn.push((x(xv), y(smooth(xv) - hw)))
  }
  ln(P, up + dn.rev(), closed: true, fill: rgb("#BDBDBD"), paint: none)
  for i in range(120) {
    let xv = 4.1 + 8.3 * rnd(i, 1)
    let noise = (rnd(i, 2) + rnd(i, 3) - 1.0) * 1.15
    let yv = smooth(xv) + noise
    if yv > 3.8 and yv < 14.3 {
      draw.circle(P(x(xv), y(yv)), radius: 3.4 * u, fill: cols.at(calc.rem(i, 8)), stroke: none)
    }
  }
  let pts = ()
  for k in range(0, 141) {
    let xv = 4.1 + k * 8.4 / 140
    pts.push((x(xv), y(smooth(xv))))
  }
  ln(P, pts, paint: rgb("#3366FF"), sw: 2.4pt)
  for v in (5, 7.5, 10, 12.5) { t(P, x(v), py1 + 18, str(v), size: 9pt, anchor: "center") }
  for v in (5, 10) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 295, 540, "X1426642_at", size: 12pt, anchor: "center")
  t(P, 20, 260, "X1418765_at", size: 12pt, anchor: "center", rot: 90deg)
}, size: 8pt)
