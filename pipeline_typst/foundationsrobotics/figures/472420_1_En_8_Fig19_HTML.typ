// 图 8.19  示例：增大 Kp 的效果（上升时间缩短、振荡增强）
// 原图 1358×1049
#import "_kit.typ": *
#fig(1358, 1049, wcm: 14, h => {
  let (P, rect, txt, ln, curve, pl, arr, lines) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl, h.arr, h.lines)
  let gray = rgb("#b0b0b0")
  // 坐标框：x 0..7，y 0..1.4
  let X0 = 68
  let X1 = 1336
  let Y0 = 14
  let B = 985
  let X(t) = X0 + t / 7 * (X1 - X0)
  let Y(v) = B - v / 1.4 * (B - Y0)
  // 网格与刻度
  for i in range(0, 8) {
    let x = X(i)
    ln((x, Y0), (x, B), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((x, B), (x, B + 16), stroke: st(ink, 1.2pt))
    txt(x, B + 42, str(i), size: 8pt, font: "Arial")
  }
  for (j, lab) in ((0, "0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1"), (6, "1.2"), (7, "1.4")) {
    let y = Y(j * 0.2)
    ln((X0, y), (X1, y), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((X0 - 14, y), (X0, y), stroke: st(ink, 1.2pt))
    txt(X0 - 20, y + 4, lab, size: 8pt, anchor: "east", font: "Arial")
  }
  // 坐标轴外框
  pl(((X0, Y0), (X1, Y0), (X1, B), (X0, B)), stroke: st(ink, 1.4pt), close: true)
  // 曲线定义
  let resp(t, F, z, w) = {
    let wd = w * calc.sqrt(1 - z * z)
    let env = calc.exp(-z * w * t) / calc.sqrt(1 - z * z)
    F * (1 - env * calc.sin(wd * t * 1rad + calc.acos(z)))
  }
  // (F, zeta, omega, 颜色)
  let curves = (
    (0.96, 0.34, 4.55, rgb("#e8a33d")),
    (0.95, 0.38, 4.30, rgb("#3a8fb7")),
    (0.925, 0.49, 3.55, rgb("#5bc0de")),
    (0.84, 0.65, 3.15, rgb("#9b7fc0")),
    (0.76, 0.86, 2.55, rgb("#e07a5f")),
    (0.505, 0.95, 1.45, rgb("#e0603f")),
  )
  // 稳态虚线（期望状态 1.0 及各自稳态值）
  ln((X0, Y(1.0)), (X1, Y(1.0)), stroke: st(ink, 1.2pt, dash: "dashed"))
  for (F, z, w, col) in curves {
    ln((X0, Y(F)), (X1, Y(F)), stroke: st(ink, 1.2pt, dash: "dotted"))
  }
  // 绘制曲线
  for (F, z, w, col) in curves {
    let pts = ()
    for i in range(0, 181) {
      let t = i / 180 * 7
      let val = resp(t, F, z, w)
      // 起始 (0,0)
      pts.push((X(t), Y(calc.max(0, val))))
    }
    curve(pts, stroke: st(col, 1.8pt))
  }
  // 标注：Desired State
  txt(562, 138, [期望状态], size: 10pt, weight: "bold", font: "Arial")
  arr((650, 150), (610, 252), col: ink, t: 1.4pt, scale: 0.45)
  // 标注：Steady-state error
  lines(880, 430, ("稳态", "误差"), size: 10pt, anchor: "west")
  arr((1262, 225), (1262, 290), col: ink, t: 1.8pt, scale: 0.55)
  arr((1262, 300), (1262, 375), col: ink, t: 1.8pt, scale: 0.55)
  // 标注：Kp increasing direction
  lines(350, 430, ("Kp", "增大", "方向"), size: 10pt, anchor: "west")
  arr((338, 468), (96, 322), col: ink, t: 1.4pt, scale: 0.45)
  // 轴标题
  txt(28, 500, [幅值], size: 10.5pt, angle: -90deg, font: "Arial")
  txt(700, 1038, [时间（秒）], size: 10.5pt, font: "Arial")
})
