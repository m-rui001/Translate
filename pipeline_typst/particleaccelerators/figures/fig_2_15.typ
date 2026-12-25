// 图 2.15  低能静电存储环（多转飞行时间质谱仪）晶格布局
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 4.30cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5pt)
#let W = 1358
#let H = 417
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let gray = rgb("#6e6e6e")
#let black = rgb("#111111")
// 45° 倾斜的偏转磁铁块
#let magnet(cx, cy, label) = {
  draw.line(P(cx - 80, cy + 14), P(cx - 14, cy - 52), P(cx + 84, cy - 52), P(cx + 84, cy + 14), P(cx - 80, cy + 14),
    fill: gray, stroke: none)
  draw.line(P(cx - 80, cy + 14), P(cx + 84, cy + 14), stroke: (paint: rgb("#c8c8c8"), thickness: 0.6pt))
  draw.line(P(cx - 22, cy - 48), P(cx - 22, cy + 14), stroke: (paint: rgb("#c8c8c8"), thickness: 0.6pt))
  draw.content(P(cx, cy - 70), anchor: "center", text(5pt, weight: "bold")[#label])
}
// 黑色六极透镜块（两块并排）
#let lens(cx, cy, label1, label2) = {
  draw.rect(P(cx - 30, cy - 20), P(cx - 2, cy + 20), fill: black, stroke: none)
  draw.rect(P(cx + 2, cy - 20), P(cx + 30, cy + 20), fill: black, stroke: none)
  draw.content(P(cx, cy - 40), anchor: "center", text(5pt)[#label1 #label2])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 矩形环的束流轨道（四条直线段）
  draw.line(P(150, 232), P(512, 232), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  draw.line(P(800, 232), P(1150, 232), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  draw.line(P(150, 290), P(512, 290), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  draw.line(P(800, 290), P(1180, 290), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  // 左右两端竖直连接段
  draw.line(P(117, 246), P(117, 276), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  draw.line(P(1210, 246), P(1210, 276), stroke: (paint: rgb("#333"), thickness: 0.7pt))
  // 四个偏转磁铁（左上 M2B、左下 M2A、右上 M1A、右下 M1B）
  magnet(90, 238, [M2B])
  magnet(118, 342, [M2A])
  magnet(1214, 238, [M1A])
  magnet(1198, 342, [M1B])
  // 磁铁内的弧线（束流弯转）
  draw.line(P(58, 258), P(94, 244), P(130, 236), stroke: (paint: rgb("#c8c8c8"), thickness: 0.5pt))
  draw.line(P(140, 300), P(130, 292), P(120, 286), stroke: (paint: rgb("#c8c8c8"), thickness: 0.5pt))
  // 四组透镜
  lens(380, 232, [LH4], [LV4])
  lens(380, 290, [LH3], [LV3])
  lens(956, 232, [LV1], [LH1])
  lens(956, 290, [LV2], [LH2])
  // 虚线（LH 水平聚焦元件）
  for k in range(3) {
    draw.line(P(300 + k * 5, 226), P(320 + k * 5, 226), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
    draw.line(P(300 + k * 5, 296), P(320 + k * 5, 296), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
    draw.line(P(1000 + k * 5, 226), P(1020 + k * 5, 226), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
    draw.line(P(1000 + k * 5, 296), P(1020 + k * 5, 296), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
  }
  // s = 0 标记与坐标系
  draw.line(P(678, 210), P(678, 240), stroke: (paint: rgb("#333"), thickness: 0.6pt))
  draw.content(P(678, 250), anchor: "center", text(5pt)[s = 0])
  draw.line(P(650, 288), P(750, 288), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(755, 288), anchor: "west", text(5pt)[s])
  draw.line(P(678, 326), P(678, 252), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(678, 240), anchor: "center", text(5pt)[x])
  // 数字标注与尺寸线
  draw.content(P(956, 250), anchor: "center", text(5pt)[338.5])
  draw.content(P(1020, 250), anchor: "center", text(5pt)[413.5])
  draw.content(P(1150, 250), anchor: "center", text(5pt)[561])
  draw.line(P(956, 232), P(956, 272), stroke: (paint: rgb("#333"), thickness: 0.4pt))
  draw.line(P(1000, 232), P(1000, 272), stroke: (paint: rgb("#333"), thickness: 0.4pt))
  draw.line(P(1240, 238), P(1240, 244), stroke: 0.4pt)
  draw.line(P(1236, 230), P(1236, 256), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  draw.line(P(1244, 230), P(1244, 256), stroke: (paint: rgb("#333"), thickness: 0.5pt))
  draw.content(P(1236, 268), anchor: "center", text(5pt)[82.7])
})
