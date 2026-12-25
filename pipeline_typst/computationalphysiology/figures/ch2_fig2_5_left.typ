// ============================================================
//  ch2_fig2_5_left —— 图 2.5（左）固定时间步长下关于网格尺寸的收敛性：电势误差 $e_u$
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

#let c-c0 = ((157,32),(291,132),(427,231),(563,333),(698,435))
#let c-c1 = ((157,32),(291,132),(427,231),(563,333),(698,435))
#let c-c2 = ((157,32),(291,132),(427,231),(563,333),(698,435))
#let c-c3 = ((157,32),(291,132),(427,231),(563,333),(698,435))
#let c-c4 = ((157,32),(291,132),(427,231),(563,333),(698,435))
#let c-c5 = ((157,32),(291,132),(427,231),(563,333),(698,435))

#canvas({
  p-rect(u, 0, 0, W, H, fill: white)
  // 全框坐标轴
  p-frame(u, 129, 11, 725, 456, boxed: true)
  // x 轴刻度（对数主/次刻度）
  p-xticks(u, (200.5,280.0,335.5,379.0,415.5,445.5,471.0,495.0,514.5,649.5), ([],[],[],[],[],[],[],[],[10#super[2]],[]), 456, fs: 14pt, len: 5.5, lw: 1.0pt)
  p-yticks(u, (51.5,59.5,67.5,78.5,89.5,102.5,139.0,169.5,220.5,228.5,236.0,245.5,256.5,271.5,287.5,338.0,389.5,405.0,414.5,426.0,440.0), ([10#super[−2]],[],[],[],[],[],[],[],[10#super[−3]],[],[],[],[],[],[],[],[10#super[−4]],[],[],[],[]), 129, fs: 14pt, len: 5.5, lw: 1.0pt)
  // 曲线
  p-line(u, c-c0, color: rgb("#1f77b4"), thickness: 1.2pt, dash: none)
  p-line(u, c-c1, color: rgb("#ff7f0e"), thickness: 1.2pt, dash: (3.2pt, 1.8pt))
  p-line(u, c-c2, color: rgb("#2ca02c"), thickness: 1.2pt, dash: (4pt, 1.8pt, 1.3pt, 1.8pt))
  p-line(u, c-c3, color: rgb("#d62728"), thickness: 1.2pt, dash: (1.1pt, 1.6pt))
  p-line(u, c-c4, color: rgb("#9467bd"), thickness: 1.2pt, dash: none)
  p-line(u, c-c5, color: rgb("#8c564b"), thickness: 1.2pt, dash: (1.1pt, 1.6pt))
  // 圆形标记
  p-circle(u, 157, 32, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 291, 132, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 427, 231, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 563, 333, 5.2, fill: rgb("#9467bd"), stroke: none)
  p-circle(u, 698, 435, 5.2, fill: rgb("#9467bd"), stroke: none)
  // × 形标记
  p-line(u, ((152.2,27.2),(161.8,36.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((152.2,36.8),(161.8,27.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((286.2,127.2),(295.8,136.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((286.2,136.8),(295.8,127.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((422.2,226.2),(431.8,235.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((422.2,235.8),(431.8,226.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((558.2,328.2),(567.8,337.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((558.2,337.8),(567.8,328.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((693.2,430.2),(702.8,439.8)), color: rgb("#8c564b"), thickness: 1.25pt)
  p-line(u, ((693.2,439.8),(702.8,430.2)), color: rgb("#8c564b"), thickness: 1.25pt)
  // 图例
  p-legend(u, (559,23,716,252), ((rgb("#1f77b4"), none, [EE]),(rgb("#ff7f0e"), (3.2pt, 1.8pt), [EMP]),(rgb("#2ca02c"), (4pt, 1.8pt, 1.3pt, 1.8pt), [RK4]),(rgb("#d62728"), (1.1pt, 1.6pt), [IE]),(rgb("#9467bd"), none, [TPR]),(rgb("#8c564b"), (1.1pt, 1.6pt), [EF])), fs: 13.2pt, swatch: 30, lw: 1.4pt)
  p-text(u, 427.0, 503, [$bold(N)$：空间网格分辨率参数], size: 15.5pt, anchor: "center")
  p-text(u, 32, 233.5, [$L^2$ 误差： $e_u$], size: 15.5pt, anchor: "center", angle: -90deg)
})
