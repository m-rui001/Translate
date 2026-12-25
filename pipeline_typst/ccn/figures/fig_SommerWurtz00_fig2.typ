// Sommer & Wurtz 2000 图 2 示意：延迟眼跳任务与五类神经元的活动
#set page(width: 13cm, height: 14.08cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, lgray, st
#let W = 872
#let H = 944
#let K = kit(W, H, wcm: 13.0)
#let (P, txt, arr, pl, dash, rect, ln) = (K.P, K.txt, K.arr, K.pl, K.dash, K.rect, K.ln)
// 一行脉冲栅格示意
#let raster(x0, y0, x1, y1, n, col: ink) = {
  ln((x0, y1), (x1, y1), stroke: st(ink, 0.5pt))
  for i in range(n) {
    let x = x0 + (x1 - x0) * (i + 0.5) / n + 2.5 * calc.sin(i * 2.1)
    ln((x, y0), (x, y1), stroke: st(col, 0.45pt))
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // ---- A：延迟眼跳任务 ----
  txt(28, 16, [A], size: 8pt)
  txt(110, 16, [延迟扫视任务], size: 8pt, anchor: "start")
  txt(28, 42, [注视点], anchor: "start")
  txt(28, 64, [目标], anchor: "start")
  txt(28, 86, [Fix / Eye], anchor: "start")
  txt(28, 112, [分析时段], anchor: "start")
  for i in range(5) {
    let y = 48 + i * 16
    rect(110, y - 10, 530, y + 6, stroke: st(lgray, 0.4pt))
    raster(114, y - 8, 526, y + 4, 22 + i * 6)
  }
  txt(360, 122, [Vis.], size: 7pt)
  txt(450, 122, [Pre.], size: 7pt)
  // ---- B：有延迟信号的神经元 ----
  txt(28, 150, [B], size: 8pt)
  txt(52, 150, [延迟信号神经元], size: 8pt, anchor: "start")
  txt(28, 172, [Mem.], anchor: "start")
  raster(90, 168, 430, 190, 70)
  txt(430, 170, [50 spikes/s], size: 5pt, anchor: "start")
  // ---- C：视觉神经元 ----
  txt(28, 220, [C], size: 8pt)
  txt(52, 220, [视觉神经元], size: 8pt, anchor: "start")
  txt(88, 240, [Vis.], size: 7pt)
  txt(150, 240, [Mem.], size: 7pt)
  txt(28, 256, [位相型细胞], anchor: "start")
  raster(90, 244, 420, 264, 26)
  txt(28, 292, [紧张型细胞], anchor: "start")
  raster(90, 280, 420, 302, 55)
  txt(430, 286, [50 spikes/s], size: 5pt, anchor: "start")
  // ---- D：运动神经元 ----
  txt(560, 32, [D], size: 8pt)
  txt(590, 32, [运动神经元], size: 8pt, anchor: "start")
  txt(560, 56, [目标出现], size: 5pt, anchor: "start")
  txt(640, 56, [移动提示], size: 5pt, anchor: "start")
  txt(740, 56, [扫视], size: 5pt, anchor: "start")
  txt(560, 84, [Vis.], anchor: "start")
  raster(590, 76, 840, 94, 12)
  txt(560, 110, [Mem.], anchor: "start")
  raster(590, 102, 840, 120, 20)
  txt(560, 150, [E.], anchor: "start")
  raster(590, 142, 840, 160, 30)
  // ---- E：视运动神经元 ----
  txt(560, 200, [E], size: 8pt)
  txt(590, 200, [视运动神经元], size: 8pt, anchor: "start")
  txt(560, 224, [目标出现], size: 5pt, anchor: "start")
  txt(640, 224, [移动提示], size: 5pt, anchor: "start")
  txt(740, 224, [扫视], size: 5pt, anchor: "start")
  txt(560, 252, [Vis.], anchor: "start")
  raster(590, 244, 840, 262, 20)
  txt(560, 280, [Mem.], anchor: "start")
  raster(590, 272, 840, 290, 48)
  txt(560, 318, [E.], anchor: "start")
  raster(590, 310, 840, 328, 65)
  for i in range(2) { txt(800 + i * 30, 340, [50 spikes/s], size: 5pt) }
  // 面板说明横线
  rect(24, 140, 500, 330, stroke: st(lgray, 0.4pt))
  rect(550, 20, 862, 340, stroke: st(lgray, 0.4pt))
})
