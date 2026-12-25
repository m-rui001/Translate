// ============================================================
// 图 45-9（截图上沿含图 45-8）：FG 与 SSG 梯度着色的大脑体绘制对比
// 原图 ch45_fig09.png（849×516）：上排为图 45-8（FG 着色：亮青蓝，
// 深灰背景），下附两行英文图注；下排为图 45-9（SSG 着色：光线投射、
// 阴影、阴影+AO，第三幅因环境光遮蔽显著变暗），底部深绿色分隔线。
// 渲染图为矢量示意近似。
// ============================================================
#set page(width: 849pt, height: 516pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_ch45vol.typ": P, oval, brain
#let P(x, y) = (x, -y)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 516), fill: white, stroke: none)

  // ===== 上排：图 45-8（FG 梯度着色，深灰背景） =====
  for px in (50, 301, 553) {
    draw.rect(P(px, 15), P(px + 245, 153), fill: rgb(84, 84, 84), stroke: none)
  }
  brain(172, 84, 118, 124, mode: "fg")
  brain(424, 84, 118, 124, mode: "fg")
  brain(676, 84, 118, 124, mode: "fg")
  draw.line(P(14, 187), P(836, 187), stroke: 5pt + rgb(0, 71, 49))

  // 图 45-8 两行英文图注
  draw.content(P(15, 215), anchor: "west",
    text(size: 15.5pt, fill: rgb(20, 20, 20), font: ("Times New Roman", "Noto Serif SC"))[
      #text(weight: "bold")[Figure 45-8.] #emph[Brain ray traced with gradient shading with FG. From left to right: ray casting,]
    ])
  draw.content(P(15, 241), anchor: "west",
    text(size: 15.5pt, fill: rgb(20, 20, 20), font: ("Times New Roman", "Noto Serif SC"))[
      #emph[shadows, and shadows and AO.]
    ])

  // ===== 下排：图 45-9（SSG 着色，深灰背景） =====
  for px in (50, 301, 553) {
    draw.rect(P(px, 328), P(px + 246, 466), fill: rgb(84, 84, 84), stroke: none)
  }
  // 光线投射、阴影：较亮的青蓝；阴影+AO：显著变暗
  brain(172, 396, 118, 124, mode: "fg")
  brain(424, 396, 118, 124, mode: "fg")
  brain(676, 396, 118, 124, mode: "ssg")
  // 第三幅再压暗（AO 增强）
  oval(674, 408, 56, 58, rgb(14, 30, 70, 90))
  oval(674, 440, 50, 20, rgb(10, 22, 54, 120))
  draw.line(P(14, 499), P(836, 499), stroke: 5pt + rgb(0, 71, 49))
})
