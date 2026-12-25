// =====================================================================
// 图 13.16  焦面 (X,Y) 弯曲平面内的足迹（方形）与相对中心动量轴的角度
//            （圆点，右轴）；下方为对应的 gnuplot 脚本
// 原图：fig_13_21.png（293×259 px，含下方脚本）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(293, 259, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 293, 259, fill: white, stroke: none)
  let x0 = 46
  let x1 = 280
  let y0 = 16
  let y1 = 150
  let X(x) = x0 + (x + 150) / 230 * (x1 - x0)
  let Y(y) = y1 - (y + 60) / 120 * (y1 - y0)
  let RA(a) = y1 - a / 80 * (y1 - y0)
  // 网格与坐标轴
  rect(x0, y0, x1, y1, fill: none, stroke: 0.6pt)
  for (x, l) in ((-150, [-150]), (-100, [-100]), (-50, [-50]), (0, [0]), (50, [50])) {
    ln((X(x), y0), (X(x), y1), stroke: st(rgb("#dddddd"), 0.3pt))
    txt(X(x), y1 + 8, l, size: 4.5pt)
  }
  for y in range(-60, 61).filter(v => calc.rem(v + 60, 20) == 0) {
    ln((x0, Y(y)), (x1, Y(y)), stroke: st(rgb("#dddddd"), 0.3pt))
    txt(x0 - 3, Y(y), str(y), size: 4.5pt, anchor: "right")
  }
  for a in range(0, 81).filter(v => calc.rem(v, 20) == 0) {
    txt(x1 + 4, RA(a), str(a), size: 4.5pt, anchor: "left")
  }
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(ink, 0.6pt))
  // 焦面足迹：紫色方块（近似沿曲线分布）
  for i in range(0, 30) {
    let t = i / 29
    let x = -148 + t * 208
    let y = -55 + t * 105 + 6 * calc.sin(t * 4)
    rect(X(x) - 1.4, Y(y) - 1.4, X(x) + 1.4, Y(y) + 1.4, fill: rgb("#7030a0"), stroke: none)
  }
  // 中心动量：绿色圆点（角度曲线）
  for i in range(0, 20) {
    let t = i / 19
    let x = -145 + 60 * t
    let y = -25 + 4 * calc.sin(t * 6) + 3 * t
    circle(X(x), Y(y), 1.5, fill: rgb("#1a9a6a"), stroke: none)
    let x2 = -28 + 58 * t
    let ang = 26 + 10 * calc.exp(-((t - 0.15) * (t - 0.15)) / 0.08) + 8 * t
    circle(X(x2), RA(ang), 1.5, fill: rgb("#1a9a6a"), stroke: none)
  }
  txt(X(18), Y(44), [焦点], size: 5.5pt, fill: rgb("#7030a0"), angle: 26deg)
  txt(X(-128), Y(4), [中心动量], size: 5pt, anchor: "left")
  // 图例
  rect(x0 + 6, y0 + 6, x0 + 92, y0 + 30, fill: rgb("#f4f4f4"), stroke: st(gray, 0.3pt))
  txt(x0 + 12, y0 + 13, ["focal.out" u ($11):($18)], size: 4pt, anchor: "left")
  txt(x0 + 12, y0 + 24, ["focal.out" u ($11):($16)], size: 4pt, anchor: "left")
  // 轴标签
  txt((x0 + x1) / 2, y1 + 19, [X (cm)], size: 5.5pt)
  txt(8, 82, [Y (cm)], size: 5.5pt, angle: -90deg)
  txt(x1 + 10, 82, [角度], size: 5pt, angle: -90deg)
  // gnuplot 脚本
  mono(4, 172, (
    "# A gnuplot script to produce Fig. 13.15, reading data from zgoubi.res execution listing:",
    "set term pngcairo size 800,600",
    "set ytics (\"-60\" -60, \"-40\" -40, \"-20\" -20, \"0\" 0, \"20\" 20, \"40\" 40, \"60\" 60)",
    "set mytics 1; set xrange [-150:80]; set yrange [-60:60]; set xlabel \"X (cm)\"; set ylabel \"Y (cm)\"",
    "set label \"central momentum\" at -140, -5",
    "set y2tics 0, 20, 80; set y2label \"angle (deg)\"",
    "plot \"focal.out\" u ($11):($18) w p pt 7, \"focal.out\" u ($11):($16) axis x1y2 w p pt 7",
  ), size: 4.2pt, lh: 11.2)
})
