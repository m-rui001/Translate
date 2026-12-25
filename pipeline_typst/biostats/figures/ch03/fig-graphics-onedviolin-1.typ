// 图 3.23 —— 四个基因表达值的小提琴图（原图 560×480，ggplot 风格）
// 小提琴轮廓按基因着色（Fgf4 红、Gata4 绿、Gata6 青、Sox2 紫），黑色描边。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 480
#let u = 8.5 / W
#let genes = (("Fgf4", rgb("#F8766D")), ("Gata4", rgb("#7CAF00")), ("Gata6", rgb("#00BFC4")), ("Sox2", rgb("#C77CFF")))

// 小提琴宽度函数：value -> 半宽（像素）
#let vw(g, v) = {
  if g == 0 { 11 * calc.exp(-0.5 * calc.pow((v - 2.9) / 0.5, 2)) + 4 * calc.exp(-0.5 * calc.pow((v - 6.5) / 1.2, 2)) + 2.5 * calc.exp(-0.5 * calc.pow((v - 10.5) / 1.4, 2)) }
  else if g == 1 { 33 * calc.exp(-0.5 * calc.pow((v - 4.4) / 0.65, 2)) + 4 * calc.exp(-0.5 * calc.pow((v - 8.8) / 1.5, 2)) }
  else if g == 2 { 38 * calc.exp(-0.5 * calc.pow((v - 4.6) / 0.6, 2)) + 3 * calc.exp(-0.5 * calc.pow((v - 7.5) / 1.1, 2)) }
  else { 11 * calc.exp(-0.5 * calc.pow((v - 2.2) / 0.6, 2)) + 3 * calc.exp(-0.5 * calc.pow((v - 6.0) / 1.5, 2)) + 13 * calc.exp(-0.5 * calc.pow((v - 11.5) / 0.8, 2)) }
}

#fig(W, H, u, P => {
  let px0 = 72
  let px1 = 438
  let py0 = 22
  let py1 = 415
  let xc(i) = 130 + i * 78
  let y(v) = py1 - (v - 1.5) / 11.5 * (py1 - py0)
  gpanel(P, px0, py0, px1, py1, xg: (xc(0), xc(1), xc(2), xc(3)), yg: (y(2.5), y(5.0), y(7.5), y(10.0), y(12.5)))
  for i in range(4) {
    let (lab, col) = genes.at(i)
    let cx = xc(i)
    let left = ()
    let right = ()
    for k in range(0, 81) {
      let v = 1.8 + k * 10.8 / 80
      let w = vw(i, v)
      left.push((cx - w, y(v)))
      right.push((cx + w, y(v)))
    }
    let poly = left + right.rev()
    ln(P, poly, closed: true, fill: col, paint: black, sw: 1.4pt)
    t(P, cx, py1 + 22, lab, size: 9pt, anchor: "center")
  }
  for v in (2.5, 5.0, 7.5, 10.0, 12.5) { t(P, px0 - 8, y(v), str(v), size: 9pt, anchor: "end") }
  t(P, 255, 455, "基因", size: 11pt, anchor: "center")
  t(P, 20, 220, "值", size: 11pt, anchor: "center", rot: 90deg)
  // 图例
  let lx = 470
  let ly = 180
  t(P, lx + 30, ly - 22, "基因", size: 10pt, anchor: "center")
  for (i, (lab, col)) in genes.enumerate() {
    let yy = ly + i * 42
    box(P, lx, yy, lx + 44, yy + 34, fill: col, paint: black, sw: 1.2pt)
    t(P, lx + 54, yy + 23, lab, size: 9pt, anchor: "start")
  }
}, size: 8pt)
