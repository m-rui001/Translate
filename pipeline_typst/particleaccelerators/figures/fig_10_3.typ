// 图 10.4  聚焦（左：正弯转、会聚扇形）与散焦（右：负弯转、发散扇形）FFAG 扇形几何
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 4.27cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt)
#let W = 1355
#let H = 386
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let arrow(a, b, lab, lx, ly, fill: black) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: fill, thickness: 0.9pt), mark: (end: "stealth", fill: fill, scale: 0.6))
  draw.content(P(lx, ly), anchor: "center", text(10pt, weight: "bold")[#lab])
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：正弯转、会聚扇形 =================
  draw.content(P(370, 16), anchor: "center", text(11pt)[正偏转,\
    converging 扇形,\
    vertically diverging.])
  // 扇形边界：左宽右窄（会聚）
  draw.line(P(190, 115), P(245, 55), P(300, 22), P(380, 52), P(425, 88), P(520, 96), P(650, 88), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(190, 320), P(250, 300), P(330, 300), P(410, 278), P(500, 258), P(650, 252), stroke: (paint: black, thickness: 0.9pt))
  // 右端弧线（出口边界）
  draw.line(P(400, 84), P(408, 160), P(404, 240), P(412, 286), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(420, 88), P(432, 160), P(424, 240), P(430, 276), stroke: (paint: black, thickness: 0.8pt))
  // 水平参考线（束流中心）与向左箭头
  draw.line(P(0, 204), P(650, 218), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(175, 204), P(88, 204), stroke: (paint: black, thickness: 0.8pt), mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(10, 168), anchor: "north-west", text(10.5pt)[朝向\
    中心\
    的 ring])
  // 力与磁场矢量（I 处）
  arrow((214, 130), (252, 24), [B], 236, 18)
  arrow((214, 130), (105, 95), [F], 122, 84)
  draw.content(P(212, 128), anchor: "center", text(9pt)[I])
  // 间隙与场注释
  draw.content(P(190, 250), anchor: "center", text(10pt)[大间隙,\
    低场,\
    低能.])
  draw.content(P(590, 172), anchor: "center", text(10pt)[小间隙,\
    强场,\
    高能.])

  // ================= 右：负弯转、发散扇形 =================
  draw.content(P(1110, 16), anchor: "center", text(11pt)[负偏转,\
    diverging 扇形,\
    vertically converging.])
  // 扇形边界：左窄右宽之后上翘
  draw.line(P(880, 250), P(950, 230), P(1030, 220), P(1120, 240), P(1200, 285), P(1290, 345), P(1355, 385), stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(880, 130), P(950, 88), P(1020, 70), P(1110, 82), P(1210, 100), P(1355, 95), stroke: (paint: black, thickness: 0.9pt))
  // 左端弧线（入口边界）
  draw.line(P(885, 134), P(890, 190), P(886, 248), stroke: (paint: black, thickness: 0.8pt))
  // 水平参考线
  draw.line(P(770, 204), P(1355, 204), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(856, 204), P(775, 204), stroke: (paint: black, thickness: 0.8pt), mark: (end: "stealth", fill: black, scale: 0.55))
  draw.content(P(792, 168), anchor: "north-west", text(10.5pt)[朝向\
    中心\
    的 ring])
  // 力与磁场矢量（I 处）
  arrow((940, 132), (1055, 162), [F], 1064, 150)
  arrow((940, 132), (905, 258), [B], 892, 270)
  draw.content(P(934, 130), anchor: "center", text(9pt)[I])
  // 间隙与场注释
  draw.content(P(1030, 248), anchor: "center", text(10pt)[大间隙,\
    低场,\
    低能.])
  draw.content(P(1290, 158), anchor: "center", text(10pt)[小间隙,\
    强场,\
    高能.])
})
