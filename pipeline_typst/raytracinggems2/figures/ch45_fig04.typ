// ============================================================
// 图 45-4：云数据集的路径追踪结果（1 spp / 4 spp 降噪 / 32 spp 降噪）
// 原图 ch45_fig04.png（849×203）：白底上并排三幅云体绘制（宽 182、
// 高 119，位置 x=82/334/586），从左到右噪声递减、细节渐清晰；
// 云团上部棕褐、下部灰蓝，置于灰色圆台基座上。底部深绿色分隔线。
// 渲染图为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 203pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_ch45vol.typ": P, oval, cloud
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 203), fill: white, stroke: none)

  // 三幅云体绘制：1 spp（含噪声点）、4 spp（平滑）、32 spp（平滑清晰）
  cloud(173, 86, 158, 88, mode: "path")
  // 第一幅：叠加轻微采样噪声斑点
  for i in range(70) {
    let fx = calc.rem(i * 0.6180339887 + 0.03, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.11, 1)
    let x = 84 + fx * 178
    let y = 36 + fy * 112
    draw.circle(P(x, y), radius: 1.0 + 1.0 * calc.abs(calc.sin(i * 2.1)),
      fill: if calc.rem(i, 2) == 0 { rgb(120, 128, 146) } else { rgb(206, 200, 188) }, stroke: none)
  }
  cloud(425, 86, 158, 88, mode: "path")
  cloud(677, 86, 158, 88, mode: "path")

  // 底部深绿色分隔线
  draw.line(P(14, 187), P(836, 187), stroke: 5pt + rgb(0, 71, 49))
})
