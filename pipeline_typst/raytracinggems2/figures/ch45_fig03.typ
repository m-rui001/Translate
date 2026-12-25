// ============================================================
// 图 45-3：脑（左）与云（右）数据集及各自的传递函数
// 原图 ch45_fig03.png（849×428）：上排两块灰底体绘制面板——
// 左为蓝色半透明人头（含颅骨）体绘制，右为蓝底棕褐云团体绘制；
// 下排为各自的传递函数图（橙色不透明度曲线 + 底部彩虹色带）。
// 体绘制为矢量示意近似；底部深绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 428pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_ch45vol.typ": P, oval, blob, pedestal, cloud, brain, transfer
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 428), fill: white, stroke: none)

  // ===== 左上：脑数据集 =====
  draw.rect(P(51, 26), P(410, 241), fill: rgb(238, 238, 236), stroke: none)
  // 基座与半透明蓝色头部
  pedestal(232, 230, 82, 10)
  brain(230, 132, 122, 188, mode: "blueplain", pedestal-on: false)

  // ===== 右上：云数据集 =====
  draw.rect(P(447, 26), P(828, 241), fill: rgb(238, 238, 236), stroke: none)
  cloud(642, 128, 196, 112, mode: "path")

  // ===== 下排：传递函数图 =====
  transfer(60, 250, 345, 122, kind: "brain")
  transfer(462, 250, 350, 122, kind: "cloud")

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 412), P(836, 412), stroke: 5pt + rgb(0, 71, 49))
})
