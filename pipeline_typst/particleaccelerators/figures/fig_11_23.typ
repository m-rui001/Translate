// =====================================================================
// 图 11.21  扫描细胞调谐 νy（方形）与 νz（圆形）随 12 个再循环能量的变化
// 原图：fig_11_23.png（1181×803 px），eRHIC FFAG2 回路 6.622→21.164 GeV
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1181, 803, wcm: 15)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let red = rgb("#d0342c")
#let blue = rgb("#2a4da8")

#context canvas({
  rect(0, 0, 1181, 803, fill: white, stroke: none)
  let x0 = 115
  let x1 = 1166
  let y0 = 45
  let y1 = 731
  let X(e) = x0 + (e - 6) / 16 * (x1 - x0)
  let Y(n) = y1 - n / 0.4 * (y1 - y0)

  // 数据：红色方块 νy，蓝色圆圈 νz
  let nu_y = ((6.622, 0.352), (7.9, 0.280), (9.2, 0.238), (10.5, 0.210), (11.9, 0.190), (13.2, 0.170),
              (14.5, 0.157), (15.9, 0.148), (17.2, 0.140), (18.5, 0.132), (19.9, 0.127), (21.164, 0.120))
  let nu_z = ((6.622, 0.278), (7.9, 0.208), (9.2, 0.162), (10.5, 0.135), (11.9, 0.113), (13.2, 0.094),
              (14.5, 0.079), (15.9, 0.068), (17.2, 0.057), (18.5, 0.047), (19.9, 0.037), (21.164, 0.027))
  curve(nu_y.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(red, 1.1pt))
  for p in nu_y { rect(X(p.at(0)) - 7, Y(p.at(1)) - 7, X(p.at(0)) + 7, Y(p.at(1)) + 7, fill: red, stroke: none) }
  curve(nu_z.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(blue, 1.1pt))
  for p in nu_z { circle(X(p.at(0)), Y(p.at(1)), 8, fill: white, stroke: st(blue, 1.2pt)) }

  // 图例
  ln((X(17.2), Y(0.39)), (X(17.85), Y(0.39)), stroke: st(red, 1.1pt))
  rect(X(17.52) - 7, Y(0.39) - 7, X(17.52) + 7, Y(0.39) + 7, fill: red, stroke: none)
  txt(X(18.0), Y(0.39), [ν_y（垂直工作点）], size: 7pt, anchor: "left")
  ln((X(17.2), Y(0.34)), (X(17.85), Y(0.34)), stroke: st(blue, 1.1pt))
  circle(X(17.52), Y(0.34), 8, fill: white, stroke: st(blue, 1.2pt))
  txt(X(18.0), Y(0.34), [ν_z（水平工作点）], size: 7pt, anchor: "left")

  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1.1pt)
  for (e, l) in ((6, [6]), (8, [8]), (10, [10]), (12, [12]), (14, [14]), (16, [16]), (18, [18]), (20, [20]), (22, [22])) {
    ln((X(e), y1), (X(e), y1 - 10), stroke: 1pt)
    txt(X(e), y1 + 25, l, size: 11pt)
  }
  for i in range(0, 9) {
    let n = i * 0.05
    ln((x0, Y(n)), (x0 + 10, Y(n)), stroke: 1pt)
    txt(x0 - 14, Y(n), calc.round(n, digits: 2), size: 11pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 24, [工作点随能量的变化， 来自 zgoubi.MATRIX.out], size: 12pt)
  txt((x0 + x1) / 2, 785, [E [GeV]], size: 12pt)
  txt(36, (y0 + y1) / 2, [νy, νz], size: 12pt, angle: -90deg)
})
