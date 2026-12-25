// ============================================================
// 图 40-2：光线与球体/区域的集合运算（849×199 像素）
// 四个面板依次为：单个球 S0；两球交叠并挖去交集；被剔除的 S0；
// 蓝/黄球分别记 R1/R2，交集记 R3，并标注外部区域 R0。
// ============================================================
#set page(width: 849pt, height: 199pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "../fighelpers.typ": *
#let gray = rgb(217, 217, 217)
#let blue = rgb(118, 134, 194)
#let yellow = rgb(255, 238, 128)
#let olap = rgb(94, 135, 116)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 199), fill: white, stroke: none)
  // 四个面板边框
  for (x0, x1) in ((25, 200), (225, 405), (428, 628), (648, 830)) {
    draw.rect(P(x0, 18), P(x1, 148), fill: none, stroke: 0.8pt + rgb(170, 170, 170))
  }

  // 面板 1：单球 S0
  draw.circle(P(120, 83), radius: 50, fill: gray, stroke: 1.2pt + black)
  draw.content(P(100, 28), anchor: "center", text(size: 12pt, style: "italic")[$S_0$])

  // 面板 2：两球挖去交集
  draw.circle(P(305, 80), radius: 50, fill: gray, stroke: 1.2pt + black)
  draw.circle(P(365, 81), radius: 50, fill: gray, stroke: 1.2pt + black)
  draw.line(..lens-path(305, 80, 50, 365, 81, 50), close: true, fill: white, stroke: none)
  // 重新描出交集边界
  draw.line(..lens-path(305, 80, 50, 365, 81, 50), close: true, fill: none, stroke: 1.2pt + black)
  // 两个小圆
  draw.circle(P(241, 132), radius: 9, fill: gray, stroke: 1.2pt + black)
  draw.circle(P(376, 90), radius: 9, fill: white, stroke: 1.2pt + black)
  draw.content(P(276, 28), anchor: "center", text(size: 12pt, style: "italic")[$S_0$])
  draw.content(P(392, 24), anchor: "center", text(size: 12pt, style: "italic")[$S_1$])

  // 面板 3：被剔除的 S0（红叉，右侧留缺口）
  let arc = ()
  for i in range(49) {
    let a = (55 + 250 * i / 48) * calc.pi / 180
    arc.push(P(520 + 50 * calc.cos(a), 82 + 50 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.2pt + black)
  draw.line(P(431, 19), P(624, 146), stroke: 1.8pt + rgb(200, 30, 40))
  draw.line(P(624, 19), P(431, 146), stroke: 1.8pt + rgb(200, 30, 40))
  draw.content(P(480, 30), anchor: "center", text(size: 12pt, style: "italic")[$S_0$])

  // 面板 4：两球与三个子区域
  draw.circle(P(700, 83), radius: 50, fill: blue, stroke: 1.2pt + black)
  draw.circle(P(749, 83), radius: 50, fill: yellow, stroke: 1.2pt + black)
  draw.line(..lens-path(700, 83, 50, 749, 83, 50), close: true, fill: olap, stroke: none)
  draw.line(..lens-path(700, 83, 50, 749, 83, 50), close: true, fill: none, stroke: 1.2pt + black)
  draw.content(P(686, 25), anchor: "center", text(size: 12pt, style: "italic")[$S_0$])
  draw.content(P(766, 25), anchor: "center", text(size: 12pt, style: "italic")[$S_1$])
  draw.content(P(671, 88), anchor: "center", text(size: 12pt, style: "italic")[$R_1$])
  draw.content(P(737, 88), anchor: "center", text(size: 12pt, style: "italic")[$R_3$])
  draw.content(P(789, 88), anchor: "center", text(size: 12pt, style: "italic")[$R_2$])
  draw.content(P(815, 130), anchor: "center", text(size: 12pt, style: "italic")[$R_0$])

  // 底部绿色分隔线
  draw.line(P(14, 180), P(836, 180), stroke: 5pt + rgb(0, 71, 49))
})
