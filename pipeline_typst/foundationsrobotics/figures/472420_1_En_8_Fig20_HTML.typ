// 图 8.20  示例：Kp 恒定时增大 Kd 的效果（不含积分控制）
// 原图 1358×1035
#import "_kit.typ": *
#fig(1358, 1035, wcm: 14, h => {
  let (P, rect, txt, ln, curve, pl, arr, lines) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl, h.arr, h.lines)
  let X0 = 68
  let X1 = 1336
  let Y0 = 14
  let B = 975
  let X(t) = X0 + t / 7 * (X1 - X0)
  let Y(v) = B - v / 1.4 * (B - Y0)
  for i in range(0, 8) {
    let x = X(i)
    ln((x, Y0), (x, B), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((x, B), (x, B + 16), stroke: st(ink, 1.2pt))
    txt(x, B + 40, str(i), size: 8pt, font: "Arial")
  }
  for (j, lab) in ((0, "0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1"), (6, "1.2"), (7, "1.4")) {
    let y = Y(j * 0.2)
    ln((X0, y), (X1, y), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((X0 - 14, y), (X0, y), stroke: st(ink, 1.2pt))
    txt(X0 - 20, y + 4, lab, size: 8pt, anchor: "east", font: "Arial")
  }
  pl(((X0, Y0), (X1, Y0), (X1, B), (X0, B)), stroke: st(ink, 1.4pt), close: true)
  let resp(t, F, z, w) = {
    let wd = w * calc.sqrt(1 - z * z)
    let env = calc.exp(-z * w * t) / calc.sqrt(1 - z * z)
    F * (1 - env * calc.sin(wd * t * 1rad + calc.acos(z)))
  }
  let curves = (
    (0.945, 0.32, 4.55, rgb("#e8a33d")),
    (0.94, 0.40, 4.25, rgb("#3a8fb7")),
    (0.93, 0.55, 3.4, rgb("#5bc0de")),
    (0.86, 0.62, 3.25, rgb("#9b7fc0")),
    (0.94, 0.95, 3.0, rgb("#e07a5f")),
    (0.945, 0.98, 2.6, rgb("#e0603f")),
  )
  ln((X0, Y(1.0)), (X1, Y(1.0)), stroke: st(ink, 1.2pt, dash: "dashed"))
  for (F, z, w, col) in curves {
    ln((X0, Y(F)), (X1, Y(F)), stroke: st(ink, 1.2pt, dash: "dotted"))
  }
  for (F, z, w, col) in curves {
    let pts = ()
    for i in range(0, 181) {
      let t = i / 180 * 7
      pts.push((X(t), Y(calc.max(0, resp(t, F, z, w)))))
    }
    curve(pts, stroke: st(col, 1.8pt))
  }
  // 标注
  txt(562, 138, [期望状态], size: 10pt, weight: "bold", font: "Arial")
  arr((650, 150), (610, 252), col: ink, t: 1.4pt, scale: 0.45)
  txt(1058, 190, [稳态], size: 10pt, weight: "bold", font: "Arial")
  txt(1072, 232, [误差], size: 10pt, weight: "bold", font: "Arial")
  arr((1172, 282), (1172, 330), col: ink, t: 2pt, scale: 0.6)
  lines(330, 420, ("Kd", "增大", "方向"), size: 10pt, anchor: "west")
  arr((320, 458), (96, 322), col: ink, t: 1.4pt, scale: 0.45)
  txt(28, 490, [幅值], size: 10.5pt, angle: -90deg, font: "Arial")
  txt(700, 1022, [时间（秒）], size: 10.5pt, font: "Arial")
})
