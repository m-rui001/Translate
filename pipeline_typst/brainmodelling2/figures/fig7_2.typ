// 图 7.2  FEM 方法优化过程中 L² 误差、D 与 r 的行为（9 次迭代后收敛停止）
// 原图：figures/fig7_2.png（三面板折线图，x 轴 Iteration 1–9）
#set page(width: 13cm, height: 3.10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 1015
#let PXH = 242
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)

// 三次优化运行中记录到的量（对应原图三面板）
#let l2 = (2.00, 1.98, 1.97, 1.70, 1.70, 1.70, 1.70, 1.70, 1.70)
#let dv = (1.30, 1.40, 1.50, 1.30, 2.20, 2.15, 2.08, 1.88, 1.88)
#let rv = (0.0, 0.4, 0.8, 9.8, 10.0, 10.0, 9.7, 8.3, 8.9)

#let panel(x0, ytop, ybot, vals, ymin, ymax, yticks, title) = {
  let x1 = x0 + 270
  let sx(i) = x0 + 12 + (i - 1) / 8 * (x1 - x0 - 24)
  let sy(v) = ybot - (v - ymin) / (ymax - ymin) * (ybot - ytop)
  // 坐标轴
  draw.line(P(x0, ybot), P(x0, ytop), stroke: (paint: black, thickness: 0.7pt))
  draw.line(P(x0, ytop), P(x1, ytop), stroke: (paint: black, thickness: 0.55pt))
  // 纵轴刻度
  for (v, lab) in yticks {
    let y = sy(v)
    draw.line(P(x0 - 5, y), P(x0, y), stroke: (paint: black, thickness: 0.55pt))
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 5.8pt)[#lab])
  }
  // 横轴刻度（显示 1、3、5、7、9 次迭代）
  for i in (1, 3, 5, 7, 9) {
    let x = sx(i)
    draw.line(P(x, ybot), P(x, ybot + 5), stroke: (paint: black, thickness: 0.55pt))
    draw.content(P(x, ybot + 15), text(size: 5.8pt)[#i])
  }
  // 数据折线（注意 enumerate 返回 (index, value)）
  let pts = vals.enumerate().map(((i, v)) => P(sx(i + 1), sy(v)))
  draw.line(..pts, stroke: (paint: rgb("#1f5fa8"), thickness: 1.1pt))
  // 面板标题与横轴标题
  draw.content(P(x0, ytop - 10), anchor: "west", text(size: 6.5pt)[#title])
  draw.content(P((x0 + x1) / 2, ybot + 38), text(size: 6.5pt)[Iteration])
}

#context canvas({
  draw.rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)
  panel(55, 34, 188, l2, 1.65, 2.05, ((1.8, "1.8"), (2.0, "2.0")), [L²-error ×10⁻²])
  panel(390, 34, 188, dv, 1.2, 2.3, ((1.5, "1.5"), (2.0, "2.0")), [D（×10⁻⁴ mm²/s）])
  panel(725, 34, 188, rv, 0.0, 10.5, ((0, "0"), (5, "5"), (10, "10")), [r（×10⁻⁶ s⁻¹）])
})
