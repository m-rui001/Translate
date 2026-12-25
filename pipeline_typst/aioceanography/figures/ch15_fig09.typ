// =====================================================================
// 图 ch15_fig09 —— 舰船朝向区间对 SSENet 估计误差的影响（a~d）
// 原图 923×787：a MAE-长度；b MAPE-长度；c MAE-宽度；d MAPE-宽度
// 红虚线=with cosθ，蓝实线=without cosθ；横轴 船舶朝向（°）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 787
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.2pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#2a5aa8")
#let cats = ("(-90, -45]", "(-45, 0]", "(0, 45]", "(45, 90]")

// 面板：两条折线 + 数值标注
#let panel(x0, y0, pw, ph, title, y标签, ymin, ymax, ytick, red-vals, blue-vals, legend, sub) = {
  let gx0 = x0 + 40; let gx1 = x0 + pw - 8; let gy0 = y0 + 8; let gy1 = y0 + ph - 30
  rect(gx0, gy0, gx1, gy1, fill: white, stroke: 0.7pt)
  // y 刻度
  let n = calc.round((ymax - ymin) / ytick)
  for i in range(int(calc.round(n)) + 1) {
    let v = ymin + i * ytick
    let y = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
    txt(gx0 - 4, y, str(v), size: 5.8pt, anchor: "east")
  }
  // x 刻度
  for i in range(4) {
    let x = gx0 + (i + 0.5) * (gx1 - gx0) / 4
    txt(x, gy1 + 10, cats.at(i), size: 5.8pt)
  }
  txt((gx0 + gx1) / 2, gy1 + 22, [船舶朝向（°）], size: 6.5pt, weight: "bold")
  draw.content(P(x0 + 10, (gy0 + gy1) / 2), anchor: "center", text(size: 6.5pt, weight: "bold", rotate(-90deg, reflow: true)[y标签]))
  txt(x0 + pw / 2, gy0 + 10, title, size: 9pt, weight: "bold")
  // X 位置
  let xs(i) = gx0 + (i + 0.5) * (gx1 - gx0) / 4
  let ys(v) = gy1 - (v - ymin) / (ymax - ymin) * (gy1 - gy0)
  // 蓝实线
  let bpts = ()
  for i in range(4) { bpts.push((xs(i), ys(blue-vals.at(i)))) }
  ln(bpts, stroke: (paint: blue, thickness: 0.9pt))
  for p in bpts { circ(p.at(0), p.at(1), 2.2, fill: blue, stroke: none) }
  // 红虚线
  let rpts = ()
  for i in range(4) { rpts.push((xs(i), ys(red-vals.at(i)))) }
  ln(rpts, stroke: (paint: red, thickness: 0.9pt), dash: "dashed")
  for p in rpts { circ(p.at(0), p.at(1), 2.2, fill: red, stroke: none) }
  // 数值标注（蓝上、红下）
  for i in range(4) {
    txt(xs(i), ys(blue-vals.at(i)) - 9, str(blue-vals.at(i)), size: 5.8pt)
    txt(xs(i) + 12, ys(red-vals.at(i)) + 8, str(red-vals.at(i)), size: 5.8pt)
  }
  // 图例
  rect(gx0 + 4, gy0 + 4, gx0 + 128, gy0 + 34, fill: white, stroke: 0.4pt)
  circ(gx0 + 14, gy0 + 14, 2.2, fill: red, stroke: none)
  txt(gx0 + 22, gy0 + 14, legend.at(0), size: 5.8pt, anchor: "west")
  circ(gx0 + 14, gy0 + 27, 2.2, fill: blue, stroke: none)
  txt(gx0 + 22, gy0 + 27, legend.at(1), size: 5.8pt, anchor: "west")
  txt(x0 + pw / 2, gy1 + 36, sub, size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let legend = ("带 cosθ 的 MAE", "不带 cosθ 的 MAE")
  let legend-m = ("带 cosθ 的 MAPE", "不带 cosθ 的 MAPE")
  let pw = 430
  let ph = 350
  // a MAE 长度
  panel(18, 8, pw, ph, "长度", "MAE（m）", 6.0, 12.0, 1.0, (7.41, 8.12, 11.58, 7.38), (7.38, 8.57, 11.01, 7.94), legend, "a")
  // c MAE 宽度
  panel(470, 8, pw, ph, "宽度", "MAE（m）", 1.0, 4.0, 0.5, (2.10, 2.29, 3.01, 2.15), (2.01, 2.47, 3.18, 2.16), legend, "c")
  // b MAPE 长度
  panel(18, 398, pw, ph, "长度", "MAPE（%）", 2.0, 10.0, 1.0, (4.26, 7.03, 7.77, 4.65), (4.30, 7.62, 7.27, 4.94), legend-m, "b")
  // d MAPE 宽度
  panel(470, 398, pw, ph, "宽度", "MAPE（%）", 6.0, 18.0, 2.0, (8.81, 11.57, 13.46, 7.30), (6.50, 12.17, 15.92, 7.52), legend-m, "d")
})
