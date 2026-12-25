// 图 8.21  示例：Kp、Kd 恒定时增大 Ki 的效果
// 原图 1357×1032
#import "_kit.typ": *
#fig(1357, 1032, wcm: 14, h => {
  let (P, rect, txt, ln, curve, pl, arr, lines) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl, h.arr, h.lines)
  let X0 = 68
  let X1 = 1336
  let Y0 = 14
  let B = 970
  let X(t) = X0 + t / 7 * (X1 - X0)
  let Y(v) = B - v / 1.2 * (B - Y0)
  for i in range(0, 8) {
    let x = X(i)
    ln((x, Y0), (x, B), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((x, B), (x, B + 16), stroke: st(ink, 1.2pt))
    txt(x, B + 40, str(i), size: 8pt, font: "Arial")
  }
  for (j, lab) in ((0, "0"), (1, "0.2"), (2, "0.4"), (3, "0.6"), (4, "0.8"), (5, "1"), (6, "1.2")) {
    let y = Y(j * 0.2)
    ln((X0, y), (X1, y), stroke: st(rgb("#e6e6e6"), 0.8pt))
    ln((X0 - 14, y), (X0, y), stroke: st(ink, 1.2pt))
    txt(X0 - 20, y + 4, lab, size: 8pt, anchor: "east", font: "Arial")
  }
  pl(((X0, Y0), (X1, Y0), (X1, B), (X0, B)), stroke: st(ink, 1.4pt), close: true)
  // 近似响应：快速上升 + 二阶振荡
  let resp(t, F, z, w) = {
    let wd = w * calc.sqrt(1 - z * z)
    let env = calc.exp(-z * w * t) / calc.sqrt(1 - z * z)
    F * (1 - env * calc.sin(wd * t * 1rad + calc.acos(z)))
  }
  let curves = (
    (1.0, 0.72, 2.6, rgb("#3a8fb7")),
    (1.0, 0.98, 2.2, rgb("#9b7fc0")),
    (0.95, 0.99, 2.6, rgb("#e07a5f")),
    (0.95, 0.98, 2.1, rgb("#e8a33d")),
  )
  ln((X0, Y(1.0)), (X1, Y(1.0)), stroke: st(ink, 1.2pt, dash: "dashed"))
  ln((X0, Y(0.95)), (X1, Y(0.95)), stroke: st(ink, 1.2pt, dash: "dotted"))
  ln((X0, Y(0.5)), (X1, Y(0.5)), stroke: st(ink, 1.2pt, dash: "dotted"))
  for (F, z, w, col) in curves {
    let pts = ()
    for i in range(0, 181) {
      let t = i / 180 * 7
      pts.push((X(t), Y(calc.max(0, resp(t, F, z, w)))))
    }
    curve(pts, stroke: st(col, 1.8pt))
  }
  // 标注
  txt(748, 294, [期望状态], size: 10pt, font: "Arial")
  arr((966, 286), (1086, 202), col: ink, t: 1.4pt, scale: 0.45)
  lines(420, 350, ("Ki", "增大", "方向"), size: 10pt, anchor: "west")
  arr((410, 340), (238, 108), col: ink, t: 1.4pt, scale: 0.45)
  txt(28, 490, [幅值], size: 10.5pt, angle: -90deg, font: "Arial")
  txt(716, 1018, [时间（秒）], size: 10.5pt, weight: "bold", font: "Arial")
})
