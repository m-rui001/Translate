// =====================================================================
// 图 ch15_fig10 —— 航行速度对舰船尺寸估计误差的影响
// 原图 924×894：a MAE；b MAPE；红虚线=长度，蓝实线=宽度；底部含原图英文图注
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 894
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#2a5aa8")
#let cats = ("(0,1]", "(1,5]", "(5,10]", "(10,15]", "(15,20]")

#let panel(x0, y0, pw, ph, y标签, ymin, ymax, ytick, rv, bv, rlab, blab, sub) = {
  let gx0 = x0 + 40; let gx1 = x0 + pw - 8; let gy0 = y0 + 8; let gy1 = y0 + ph - 30
  rect(gx0, gy0, gx1, gy1, fill: white, stroke: 0.7pt)
  let n = calc.round((ymax - ymin) / ytick)
  for i in range(int(calc.round(n)) + 1) {
    let v = ymin + i * ytick
    let y = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
    txt(gx0 - 4, y, str(v), size: 5.8pt, anchor: "east")
  }
  let xs(i) = gx0 + (i + 0.5) * (gx1 - gx0) / 5
  let ys(v) = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
  for i in range(5) { txt(xs(i), gy1 + 10, cats.at(i), size: 5.8pt) }
  txt((gx0 + gx1) / 2, gy1 + 22, [航行速度（kn）], size: 6.5pt, weight: "bold")
  draw.content(P(x0 + 10, (gy0 + gy1) / 2), anchor: "center", text(size: 6.5pt, weight: "bold", rotate(-90deg, reflow: true)[y标签]))
  // 红线（长度）
  let rpts = ()
  for i in range(5) { rpts.push((xs(i), ys(rv.at(i)))) }
  ln(rpts, stroke: (paint: red, thickness: 0.9pt), dash: "dashed")
  for p in rpts { circ(p.at(0), p.at(1), 2.2, fill: red, stroke: none) }
  // 蓝线（宽度）
  let bpts = ()
  for i in range(5) { bpts.push((xs(i), ys(bv.at(i)))) }
  ln(bpts, stroke: (paint: blue, thickness: 0.9pt))
  for p in bpts { circ(p.at(0), p.at(1), 2.2, fill: blue, stroke: none) }
  // 数值标注
  for i in range(5) {
    txt(xs(i), ys(rv.at(i)) + 9, str(rv.at(i)), size: 5.8pt)
    txt(xs(i) + 4, ys(bv.at(i)) - 9, str(bv.at(i)), size: 5.8pt)
  }
  // 图例
  rect(gx0 + 4, gy0 + 4, gx0 + 130, gy0 + 34, fill: white, stroke: 0.4pt)
  circ(gx0 + 14, gy0 + 14, 2.2, fill: red, stroke: none)
  txt(gx0 + 22, gy0 + 14, rlab, size: 5.8pt, anchor: "west")
  circ(gx0 + 14, gy0 + 27, 2.2, fill: blue, stroke: none)
  txt(gx0 + 22, gy0 + 27, blab, size: 5.8pt, anchor: "west")
  txt(x0 + pw / 2, gy1 + 36, sub, size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let pw = 432
  let ph = 350
  // a MAE：长度（红）7.72,7.62,8.95,6.95,19.04；宽度（蓝）2.26,2.54,1.96,1.78,4.71
  panel(26, 6, pw, ph, "MAE（m）", 0, 20, 2.5, (7.72, 7.62, 8.95, 6.95, 19.04), (2.26, 2.54, 1.96, 1.78, 4.71), "长度 MAE", "宽度 MAE", "a")
  // b MAPE：长度 5.11,8.17,9.22,5.42,8.14；宽度 8.60,10.97,12.86,7.67,11.22
  panel(476, 6, pw, ph, "MAPE（%）", 0, 16, 2.0, (5.11, 8.17, 9.22, 5.42, 8.14), (8.60, 10.97, 12.86, 7.67, 11.22), "长度 MAPE", "宽度 MAPE", "b")

  // 原图内嵌英文图注
  txt(20, 420, [Fig. 10  Figure 10. The trend of errors with respect to the travel speed. a  The trend of MAE; b  MAPE 趋势], size: 8pt, anchor: "west")
  txt(20, 440, [MAPE 趋势], size: 8pt, anchor: "west")
})
