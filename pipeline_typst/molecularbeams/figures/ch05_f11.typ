// 图 5.11　爱因斯坦的三阶段斯特恩-格拉赫实验手稿草图（致埃伦费斯特的信）
// 原图 1065×313 px，手写德文标注；此处以手写风格字体 + CeTZ 线条重绘。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1065
#let H = 313
#let w-cm = 13.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Script", "Comic Sans MS", "Times New Roman"), size: 6.8pt)
#let P(x, y) = (x * u, -y * u)
#let black = rgb("#1a1a1a")
#context canvas({
  // 白色底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 下部磁极轮廓：左磁极（W）、右磁极（S），均以折线表示
  let mag = (0.9pt + black)
  // 左极面（W）上表面与两侧竖边
  draw.line(P(66, 226), P(66, 262), P(392, 250), P(392, 282), stroke: mag)
  draw.line(P(66, 226), P(392, 250), stroke: mag)
  // 右极面（S）
  draw.line(P(400, 250), P(400, 282), P(742, 264), P(742, 232), P(400, 250), stroke: mag)
  // 左极内标注 W（手写）
  draw.content(P(200, 252), text(size: 8.1pt, fill: black, font: "Segoe Script", style: "italic")[W])
  // 右极内标注 S
  draw.content(P(548, 250), text(size: 8.1pt, fill: black, font: "Segoe Script", style: "italic")[S])

  // 左侧入射分子束：水平箭头
  draw.line(P(12, 177), P(130, 177), stroke: 0.7pt + black, mark: (end: "stealth", fill: black, scale: 0.6))
  // 分子束标注 Molekülstrahl
  draw.content(P(58, 133), text(size: 7.6pt, fill: black, rotate(-3deg, reflow: true)[Molekülstrahl]))

  // 上方“Kraft”及其左右箭头：磁场力方向示意
  draw.content(P(380, 63), text(size: 8.5pt, fill: black)[Kraft])
  draw.line(P(342, 71), P(304, 71), stroke: 0.8pt + black)
  draw.line(P(304, 71), P(312, 94), stroke: 0.8pt + black, mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(454, 67), P(492, 67), stroke: 0.8pt + black)
  draw.line(P(492, 67), P(486, 92), stroke: 0.8pt + black, mark: (end: "stealth", fill: black, scale: 0.55))

  // 中间：分子束分裂为两条“Molekülbahnen”，分别向上/向下
  // 中心箭头：向上偏转（左侧路径）
  draw.line(P(322, 178), P(298, 150), P(288, 130), stroke: 0.9pt + black)
  draw.line(P(288, 130), P(300, 146), stroke: 0.9pt + black)
  draw.line(P(288, 130), P(306, 140), stroke: 0.9pt + black)
  // 向上弯的弧线：从束线中点弯向右上方
  draw.line(P(338, 168), P(380, 132), P(434, 140), P(500, 150), stroke: 1pt + black)
  // 弧线右端向下分支（指向 S 极）
  draw.line(P(478, 160), P(456, 216), stroke: 1pt + black, mark: (end: "stealth", fill: black, scale: 0.55))
  // 弧线标注 Molekülbahnen
  draw.content(P(610, 160), text(size: 7.6pt, fill: black, rotate(-4deg, reflow: true)[Molekülbahnen]))

  // 右侧标注 Kernbahnen / Magnetkräfte
  draw.content(P(868, 213), text(size: 7.6pt, fill: black, rotate(-4deg, reflow: true)[Kernbahnen]))
  draw.content(P(930, 264), text(size: 7.6pt, fill: black, rotate(-3deg, reflow: true)[Magnetkräfte]))

  // 两磁极间的细连接线与散点（原稿纸面痕迹）
  draw.line(P(120, 178), P(300, 168), stroke: 0.6pt + black)
  draw.line(P(500, 150), P(724, 158), stroke: 0.7pt + black)
})
