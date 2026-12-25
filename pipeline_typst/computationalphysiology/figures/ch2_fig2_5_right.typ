// ============================================================
//  ch2_fig2_5_right —— 图 2.5（右）固定时间步长下关于网格尺寸的收敛性：膜电位误差 $e_v$
//  原图尺寸 736×545 px，双对数坐标；坐标沿用原图像素（左上原点）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_plot.typ": *

#let W = 736
#let H = 545
#let u = 0.02215cm
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", lang: "zh", region: "cn")

// ---------- 曲线采样点（像素坐标） ----------

#let c-ee = ((157,33),(291,121),(425,221),(562,341),(697,386))
#let c-emp = ((157,33),(291,121),(425,221),(562,341),(697,386))
#let c-ie = ((157,33),(291,121),(425,221),(562,341),(697,386))
#let c-rk4 = ((157,33),(291,121),(425,221),(562,341),(697,431))
#let c-ef = ((157,33),(291,121),(425,221),(562,341),(697,436))
#let c-tpr = ((157,33),(291,121),(425,221),(562,341),(697,410))

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  // 全框坐标轴
  p-frame(u, 128, 11, 724, 456, boxed: true)
  // x 轴刻度（对数主/次刻度）
  p-xticks(u, (199.5,279.0,334.5,378.0,414.5,444.5,470.0,494.0,513.5,648.5), ([],[],[],[],[],[],[],[],[10#super[2]],[]), 456, fs: 14pt, len: 5.5, lw: 1.0pt)
  p-yticks(u, (50.5,62.0,88.0,136.0,172.5,179.0,185.0,222.0,238.0,296.5,316.0,346.0,383.0,420.5,432.0), ([10#super[−2]],[],[],[],[10#super[−3]],[],[],[],[],[10#super[−4]],[],[],[],[10#super[−5]],[]), 128, fs: 14pt, len: 5.5, lw: 1.0pt)
  // 曲线
  p-line(u, c-tpr, color: rgb("#9467bd"), thickness: 1.2pt, dash: none)
  p-line(u, c-ef, color: rgb("#8c564b"), thickness: 1.2pt, dash: (1.1pt, 1.6pt))
  p-line(u, c-ee, color: rgb("#1f77b4"), thickness: 1.2pt, dash: none)
  p-line(u, c-emp, color: rgb("#ff7f0e"), thickness: 1.2pt, dash: (3.2pt, 1.8pt))
  p-line(u, c-rk4, color: rgb("#2ca02c"), thickness: 1.2pt, dash: (4pt, 1.8pt, 1.3pt, 1.8pt))
  p-line(u, c-ie, color: rgb("#d62728"), thickness: 1.2pt, dash: (1.1pt, 1.6pt))
  // 圆形标记
  p-circle(u, 157, 33, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 291, 121, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 425, 221, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 562, 341, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 697, 410, 5.2, fill: rgb("#9467bd"), stroke: none)
  // × 形标记
  p-line(u, ((152.2,28.2),(161.8,37.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((152.2,37.8),(161.8,28.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((286.2,116.2),(295.8,125.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((286.2,125.8),(295.8,116.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((420.2,216.2),(429.8,225.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((420.2,225.8),(429.8,216.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((557.2,336.2),(566.8,345.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((557.2,345.8),(566.8,336.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((692.2,431.2),(701.8,440.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((692.2,440.8),(701.8,431.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  // 图例
  p-legend(u, (558,23,715,252), ((rgb("#1f77b4"), none, [EE]),(rgb("#ff7f0e"), (3.2pt, 1.8pt), [EMP]),(rgb("#2ca02c"), (4pt, 1.8pt, 1.3pt, 1.8pt), [RK4]),(rgb("#d62728"), (1.1pt, 1.6pt), [IE]),(rgb("#9467bd"), none, [TPR]),(rgb("#8c564b"), (1.1pt, 1.6pt), [EF])), fs: 13.2pt, swatch: 30, lw: 1.4pt)
  p-text(u, 426.0, 503, [$bold(N)$：空间网格分辨率参数], size: 15.5pt, anchor: "center")
  p-text(u, 31, 233.5, [$L^2$ 误差： $e_v$], size: 15.5pt, anchor: "center", angle: -90deg)
})
