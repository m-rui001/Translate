// 图 9.11  组合功能偶极子中的束流聚焦：上为会聚扇形（CONVERGING SECTOR），下为发散扇形
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10.2cm, height: 12.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.3pt)
#let W = 709
#let H = 886
#let u = 10.2 / W
#let P(x, y) = (x * u, -y * u)
// 粗体 S/N 磁极标记
#let SN(x, y, s) = draw.content(P(x, y), anchor: "center", text(14pt, weight: "bold")[#s])
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================== 上图：会聚扇形 ==================
  draw.content(P(545, 48), anchor: "center", text(11pt)[CONVERGING 扇形])
  // 磁极面（向右收拢的上下曲线）
  draw.line(P(180, 120), P(280, 175), P(430, 200), P(580, 210), P(709, 232), stroke: (paint: black, thickness: 1pt))
  draw.line(P(210, 360), P(320, 320), P(450, 275), P(580, 255), P(709, 250), stroke: (paint: black, thickness: 1pt))
  // 真空管道圆（束流通道）
  draw.circle(P(288, 228), radius: 115 * u, stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 参考束流轨道（穿过圆的直线）与中心线
  draw.line(P(200, 235), P(709, 270), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(0, 262), P(190, 262), stroke: (paint: black, thickness: 0.8pt))
  // "Toward center of ring" 左向箭头
  draw.line(P(160, 262), P(100, 262), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(104, 240), anchor: "center", text(8.8pt)[朝向\
    中心\
    的 ring])
  // F 与 B 矢量
  draw.line(P(288, 150), P(228, 108), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(300, 150), P(360, 68), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(208, 100), anchor: "east", text(11pt)[$bold(F)$])
  draw.content(P(370, 42), anchor: "center", text(11pt)[$bold(B)$])
  draw.content(P(292, 152), anchor: "west", text(10pt)[$bold(I)$])
  // S/N 极性与注释
  SN(615, 138, [S])
  SN(615, 352, [N])
  draw.content(P(680, 224), anchor: "center", text(8.8pt)[较小间隙,\
    stronger 磁场,\
    stronger 曲率])
  draw.line(P(624, 266), P(628, 246), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(270, 340), anchor: "center", text(8.8pt)[较大间隙,\
    下 磁场,\
    weaker 曲率])
  draw.line(P(430, 314), P(480, 338), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(545, 435), anchor: "center", text(8.8pt)[真空管道])
  draw.line(P(470, 398), P(405, 340), stroke: (paint: black, thickness: 0.8pt))

  // ================== 下图：发散扇形 ==================
  draw.content(P(255, 505), anchor: "center", text(11pt)[DIVERGING 扇形])
  // 磁极面（向右张开的上下曲线）
  draw.line(P(130, 600), P(260, 588), P(420, 590), P(560, 560), P(700, 505), stroke: (paint: black, thickness: 1pt))
  draw.line(P(130, 725), P(300, 745), P(460, 760), P(620, 760), P(709, 750), stroke: (paint: black, thickness: 1pt))
  // 真空管道圆
  draw.circle(P(475, 640), radius: 118 * u, stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 参考轨道与中心线
  draw.line(P(385, 678), P(709, 702), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(0, 678), P(420, 678), stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(130, 678), P(72, 678), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(66, 656), anchor: "center", text(8.8pt)[朝向\
    中心\
    的 ring])
  // F 与 B 矢量
  draw.line(P(480, 610), P(405, 642), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(480, 610), P(478, 522), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(392, 654), anchor: "east", text(11pt)[$bold(F)$])
  draw.content(P(490, 500), anchor: "center", text(11pt)[$bold(B)$])
  draw.content(P(492, 612), anchor: "west", text(10pt)[$bold(I)$])
  SN(375, 540, [S])
  SN(355, 780, [N])
})
