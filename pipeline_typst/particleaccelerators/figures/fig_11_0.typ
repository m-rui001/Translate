// =====================================================================
// 图 11.1  1/2 F D 1/2 F 固定场 AG FODO 单元在 4 GeV 下的 TWISS 光学函数
// 原图：fig_11_0.png（1181×916 px，RS6000/AIX MAD-X 8.22 输出风格）
// 顶部为 FODO 磁铁排列示意；主图：βx（实线）、βy（点线）、Dx（虚线）。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1181, 916, wcm: 17)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "en")

#context canvas({
  rect(0, 0, 1181, 916, fill: white, stroke: none)

  // ---- 顶部 FODO 磁铁排列示意（矩形 = 磁铁，水平线 = 漂移段）----
  rect(107, 0, 207, 46, fill: white, stroke: 0.8pt)
  ln((207, 32), (337, 32), stroke: 0.8pt)
  rect(337, 0, 498, 46, fill: white, stroke: 0.8pt)
  rect(498, 0, 660, 46, fill: white, stroke: 0.8pt)
  ln((660, 32), (770, 32), stroke: 0.8pt)
  rect(770, 0, 874, 46, fill: white, stroke: 0.8pt)

  // ---- 坐标框 ----
  let x0 = 107
  let x1 = 1068
  let y0 = 83
  let y1 = 770
  rect(x0, y0, x1, y1, fill: none, stroke: 0.7pt)
  let X(s) = x0 + s / 1.6 * (x1 - x0)
  let Yb(b) = y1 - (b - 2.0) / 1.8 * (y1 - y0)
  let Yd(d) = y1 - (d - 0.27) / 0.10 * (y1 - y0)

  // 标题与版本信息
  txt(107, 66, "RS6000 - AIX version 8.22/12", size: 7.5pt, anchor: "left")
  txt(1068, 66, "01/04/99 07.04.00", size: 7.5pt, anchor: "right")
  // 图例（顶部竖排符号）
  txt(X(0.10), 102, $beta_x$, size: 9pt)
  txt(X(0.30), 102, $beta_y$, size: 9pt)
  txt(X(0.50), 102, $D_x$, size: 9pt)
  // 原图中用于标定图例的三条竖直点线
  for s in (0.12, 0.32, 0.50) {
    ln((X(s), 118), (X(s), y1 - 2), stroke: 0.4pt, dash: "densely-dotted")
  }

  // 左轴刻度（β，2.00–3.80）与右轴刻度（Dx，0.27–0.37）
  for i in range(0, 10) {
    let b = 2.0 + 0.2 * i
    let yy = Yb(b)
    ln((x0, yy), (x0 + 7, yy), stroke: 0.6pt)
    txt(x0 - 8, yy, calc.round(b, digits: 2), size: 7.5pt, anchor: "right")
    let d = 0.28 + 0.01 * i
    ln((x1, yy), (x1 - 7, yy), stroke: 0.6pt)
    txt(x1 + 8, yy, calc.round(d, digits: 2), size: 7.5pt, anchor: "left")
    ln((x0 + 2, yy), (x1 - 2, yy), stroke: 0.2pt, dash: "densely-dotted")
  }
  for i in range(0, 9) {
    let s = 0.0 + 0.2 * i
    let xx = X(s)
    ln((xx, y1), (xx, y1 - 7), stroke: 0.6pt)
    txt(xx, y1 + 12, calc.round(s, digits: 1), size: 7.5pt)
  }

  // βx 实线
  curve((
    (X(0.0), Yb(3.67)), (X(0.10), Yb(3.52)), (X(0.22), Yb(3.30)), (X(0.32), Yb(3.10)),
    (X(0.42), Yb(2.85)), (X(0.50), Yb(2.58)), (X(0.65), Yb(2.33)), (X(0.80), Yb(2.05)),
    (X(0.95), Yb(2.30)), (X(1.10), Yb(2.58)), (X(1.20), Yb(2.85)), (X(1.30), Yb(3.10)),
    (X(1.40), Yb(3.34)), (X(1.50), Yb(3.55)), (X(1.60), Yb(3.67)),
  ), stroke: st(ink, 1.1pt))
  // βy 点线
  curve((
    (X(0.0), Yb(3.75)), (X(0.10), Yb(3.60)), (X(0.22), Yb(3.38)), (X(0.32), Yb(3.16)),
    (X(0.42), Yb(2.88)), (X(0.50), Yb(2.58)), (X(0.65), Yb(2.30)), (X(0.80), Yb(2.08)),
    (X(0.95), Yb(2.28)), (X(1.10), Yb(2.50)), (X(1.20), Yb(2.78)), (X(1.30), Yb(3.05)),
    (X(1.40), Yb(3.30)), (X(1.50), Yb(3.52)), (X(1.60), Yb(3.70)),
  ), stroke: st(ink, 0.6pt, dash: "densely-dotted"))
  // Dx 虚线
  curve((
    (X(0.0), Yd(0.279)), (X(0.10), Yd(0.286)), (X(0.22), Yd(0.297)), (X(0.30), Yd(0.309)),
    (X(0.42), Yd(0.334)), (X(0.50), Yd(0.336)), (X(0.65), Yd(0.351)), (X(0.80), Yd(0.365)),
    (X(0.95), Yd(0.350)), (X(1.10), Yd(0.335)), (X(1.20), Yd(0.324)), (X(1.30), Yd(0.303)),
    (X(1.40), Yd(0.291)), (X(1.50), Yd(0.283)), (X(1.60), Yd(0.279)),
  ), stroke: st(ink, 1.1pt, dash: "dashed"))

  // 轴标题
  txt((x0 + x1) / 2, 806, [s (m)], size: 9pt)
  txt(38, (y0 + y1) / 2, [$beta$ (m)], size: 9pt, angle: -90deg)
  txt(x0, 862, [$delta p \/ p_0 = 0.$], size: 8pt, anchor: "left")
  txt(x0, 898, [表名 = TWISS], size: 8pt, anchor: "left")
})
