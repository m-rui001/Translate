// =====================================================================
// 图 14.9  斑头四极双峰 QF-QD 上的水平与垂直轨迹投影：
//           第一块 QF 水平聚焦(K>0)/垂直散焦，第二块 QD 符号相反
// 原图：fig_14_8.png（213×145 px，gnuplot 输出）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 145, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 145, fill: white, stroke: none)
  let x0 = 26
  let x1 = 206
  let y0 = 16
  let y1 = 118
  let X(s) = x0 + s / 3 * (x1 - x0)
  let Y(v) = y1 - (v + 0.01) / 0.02 * (y1 - y0)
  ln((x0, Y(0)), (x1, Y(0)), stroke: st(gray, 0.4pt, dash: "dashed"))
  // 红色：水平(Y) 轨迹族；蓝色：垂直(Z) 轨迹族
  let cols = (rgb("#c02020"), rgb("#1f4fa8"))
  for c in range(0, 2) {
    for i in range(0, 7) {
      let off = (i - 3) * 0.0006
      let pts = ()
      for j in range(0, 61) {
        let s = j * 3 / 60
        let env = if c == 0 {
          // 水平：QF 后聚焦（包络收缩），QD 后散焦（包络扩张）
          0.0018 * (1 + 1.2 * s) * (if s > 0.9 { calc.exp(-(s - 0.9) * 2.4) } else { 1 }) + 0.9 * calc.exp(-(s - 2.1) * (s - 2.1) * 3)
        } else {
          // 垂直：QF 后散焦，QD 后聚焦
          0.0018 * (1 + 2.4 * s) - 0.9 * calc.exp(-(s - 2.1) * (s - 2.1) * 5) * 0.001
        }
        let sign = if calc.rem(i, 2) == 0 { 1 } else { -1 }
        pts.push((X(s), Y(sign * env * (0.35 + 0.1 * calc.abs(i - 3)) + off)))
      }
      curve(pts, stroke: st(cols.at(c), 0.45pt))
    }
  }
  // 四极位置
  rect(X(0.75), y0, X(1.05), y1, fill: none, stroke: st(gray, 0.4pt, dash: "dashed"))
  rect(X(1.90), y0, X(2.20), y1, fill: none, stroke: st(gray, 0.4pt, dash: "dashed"))
  txt(X(0.9), y0 - 6, [QF], size: 6pt)
  txt(X(2.05), y0 - 6, [QD], size: 6pt)
  // 坐标框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
  for (s, l) in ((0, [0]), (0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5]), (3.0, [3.0])) {
    ln((X(s), y1), (X(s), y1 - 3), stroke: 0.5pt)
    txt(X(s), y1 + 8, l, size: 4.5pt)
  }
  for (v, l) in ((-0.008, [-0.008]), (-0.004, [-0.004]), (0.0, [0]), (0.004, [0.004]), (0.008, [0.008])) {
    ln((x0, Y(v)), (x0 + 3, Y(v)), stroke: 0.5pt)
    txt(x0 - 2, Y(v), l, size: 4.5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 140, [s (m)], size: 5.5pt)
  txt(8, 66, [Y, Z (m)], size: 5pt, angle: -90deg)
  txt((x0 + x1) / 2, 6, [Y, Z (m) 随 s (m) 变化], size: 5.5pt)
})
