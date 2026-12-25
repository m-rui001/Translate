// 图 3.21 —— 四个基因表达值脊线图（山峦图，原图 560×480，ggplot 风格）
// 每个基因为一行，曲线下方填充对应颜色，黑色描边。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8.5 / W
#let genes = (("Fgf4", rgb("#F8766D")), ("Gata4", rgb("#7CAF00")), ("Gata6", rgb("#00BFC4")), ("Sox2", rgb("#C77CFF")))

// 每条脊线的密度函数（x 为 value，返回 0–1 高度）
#let dens(g, x) = {
  if g == 0 { 0.80 * calc.exp(-0.5 * calc.pow((x - 3.4) / 0.65, 2)) + 0.28 * calc.exp(-0.5 * calc.pow((x - 11.5) / 1.0, 2)) + 0.12 * calc.exp(-0.5 * calc.pow((x - 6.0) / 0.6, 2)) }
  else if g == 1 { 0.85 * calc.exp(-0.5 * calc.pow((x - 4.3) / 0.6, 2)) + 0.22 * calc.exp(-0.5 * calc.pow((x - 11.0) / 0.9, 2)) }
  else if g == 2 { 0.95 * calc.exp(-0.5 * calc.pow((x - 4.7) / 0.55, 2)) + 0.10 * calc.exp(-0.5 * calc.pow((x - 7.0) / 1.2, 2)) }
  else { 0.18 * calc.exp(-0.5 * calc.pow((x - 4.6) / 0.9, 2)) + 0.90 * calc.exp(-0.5 * calc.pow((x - 11.7) / 1.2, 2)) }
}

#fig(W, H, u, P => {
  let px0 = 170
  let px1 = 440
  let py0 = 28
  let py1 = 460
  let x(v) = px0 + v / 16.5 * (px1 - px0)
  let base(i) = 405 - i * 96
  gpanel(P, px0, py0, px1, py1, xg: (x(0), x(5), x(10), x(15)))
  // 从 Sox2 向上绘制，避免遮挡
  for i in (3, 2, 1, 0) {
    let (lab, col) = genes.at(i)
    let b = base(i)
    let pts = ()
    for k in range(0, 121) {
      let v = k * 15.0 / 120
      pts.push((x(v), b - dens(3 - i, v) * 92))
    }
    let poly = ((x(0), b),) + pts + ((x(15), b),)
    ln(P, poly, closed: true, fill: col, paint: black, sw: 1.5pt)
    t(P, px0 - 12, b - 10, lab, size: 9.5pt, anchor: "end")
  }
  for v in (0, 5, 10, 15) { t(P, x(v), py1 + 18, str(v), size: 9pt, anchor: "center") }
  t(P, 300, 466, "值", size: 11pt, anchor: "center")
  t(P, 150, 230, "基因", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 468
  let ly = 205
  t(P, lx + 30, ly - 22, "基因", size: 10pt, anchor: "center")
  for (i, (lab, col)) in genes.enumerate() {
    let yy = ly + i * 42
    box(P, lx, yy, lx + 44, yy + 34, fill: col, paint: black, sw: 1.2pt)
    t(P, lx + 54, yy + 23, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
