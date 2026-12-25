// 图 13.20：球形谐振腔实验装置剖视图（真空/配气、阀组件、辐射陷阱、PRT 与 9 cm 球腔）
#set page(width: 14cm, height: 22.69cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 717
#let H = 1162
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let hatch(x0, y0, x1, y1, n: 10, step: 16) = {
  for i in range(0, n) {
    let x = x0 + i * step
    draw.line(P(x, y1), P(x + (y1 - y0) * 0.8, y0), stroke: 1pt + luma(60))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外腔体（壁厚 + 斜线阴影）
  draw.rect(P(8, 185), P(44, 1140), fill: luma(245), stroke: 1.6pt + ink)
  draw.rect(P(678, 185), P(712, 1140), fill: luma(245), stroke: 1.6pt + ink)
  draw.rect(P(8, 1140), P(712, 1160), fill: luma(245), stroke: 1.6pt + ink)
  for i in range(0, 52) {
    draw.line(P(14, 220 + i * 18), P(40, 238 + i * 18), stroke: 0.9pt + luma(70))
    draw.line(P(684, 220 + i * 18), P(708, 238 + i * 18), stroke: 0.9pt + luma(70))
  }
  for i in range(0, 36) {
    draw.line(P(40 + i * 20, 1158), P(20 + i * 20, 1142), stroke: 0.9pt + luma(70))
  }
  // 顶法兰
  draw.rect(P(20, 175), P(700, 196), fill: luma(225), stroke: 1.6pt + ink)
  for i in range(0, 34) {
    draw.line(P(36 + i * 20, 193), P(46 + i * 20, 177), stroke: 0.9pt + luma(70))
  }
  // 法兰螺栓
  for x in (25, 670) {
    draw.line(P(x, 140), P(x, 215), stroke: 2.6pt + ink)
    draw.rect(P(x - 10, 150), P(x + 10, 168), fill: luma(120), stroke: 1.2pt + ink)
    draw.rect(P(x - 10, 196), P(x + 10, 214), fill: luma(120), stroke: 1.2pt + ink)
  }

  // 顶部配气管路（Clean Gas and Vacuum）
  for x in (105, 135, 168, 190, 212, 235) {
    draw.line(P(x, 58), P(x, 176), stroke: 1.4pt + ink)
  }
  draw.line(P(105, 58), P(105, 40), P(280, 40), P(280, 58), stroke: 1.4pt + ink)
  draw.line(P(105, 40), P(105, 100), P(130, 100), P(130, 70), stroke: 1.4pt + ink)
  draw.content(P(12, 14), anchor: "west", text(size: 15pt, fill: ink)[洁净气体])
  draw.content(P(12, 44), anchor: "west", text(size: 15pt, fill: ink)[与真空])
  for x in (495, 520, 548, 575, 602, 630) {
    draw.line(P(x, 58), P(x, 176), stroke: 1.4pt + ink)
  }
  // 顶部辐射陷阱（黑色横条）
  for x in (86, 168, 492, 570) {
    draw.rect(P(x, 214), P(x + 68, 232), fill: ink, stroke: none)
  }
  draw.content(P(500, 266), anchor: "west", text(size: 14pt, fill: ink)[辐射])
  draw.content(P(585, 300), anchor: "west", text(size: 14pt, fill: ink)[陷阱])

  // 中央阀操作杆与阀体
  draw.line(P(358, 62), P(358, 400), stroke: 2pt + ink)
  draw.content(P(368, 16), anchor: "west", text(size: 14pt, fill: ink)[阀门])
  draw.content(P(368, 44), anchor: "west", text(size: 14pt, fill: ink)[执行器])
  // 顶部法兰盘
  draw.rect(P(318, 150), P(430, 168), fill: luma(220), stroke: 1.4pt + ink)
  draw.rect(P(330, 168), P(418, 196), fill: luma(220), stroke: 1.4pt + ink)
  // 侧向法兰（左）
  draw.line(P(248, 270), P(248, 340), stroke: 1.4pt + ink)
  draw.line(P(278, 270), P(278, 340), stroke: 1.4pt + ink)
  draw.line(P(240, 270), P(286, 270), stroke: 1.4pt + ink)
  draw.line(P(240, 340), P(286, 340), stroke: 1.4pt + ink)
  // 支管（Support Tube）
  draw.rect(P(350, 282), P(392, 392), fill: luma(225), stroke: 1.6pt + ink)
  for i in range(0, 5) {
    draw.line(P(356, 300 + i * 18), P(388, 312 + i * 18), stroke: 1pt + luma(70))
  }
  draw.content(P(452, 328), anchor: "west", text(size: 14pt, fill: ink)[支撑管])
  draw.line(P(396, 340), P(448, 336), stroke: 1.2pt + ink)
  // 阀组件（Valve Assembly）
  draw.rect(P(310, 356), P(400, 384), fill: luma(220), stroke: 1.4pt + ink)
  draw.rect(P(344, 384), P(380, 448), fill: luma(220), stroke: 1.4pt + ink)
  draw.content(P(460, 388), anchor: "west", text(size: 14pt, fill: ink)[阀门组件])
  draw.line(P(404, 376), P(456, 376), stroke: 1.2pt + ink)
  // 顶部 PRT 口
  draw.rect(P(400, 440), P(452, 476), stroke: 1.4pt + ink)
  draw.content(P(448, 450), anchor: "west", text(size: 14pt, fill: ink)[PRT])
  draw.line(P(444, 458), P(430, 458), stroke: 1.2pt + ink)

  // 球形谐振腔（双层壳 + 斜线阴影）
  let cx = 385
  let cy = 790
  let circle(cx, cy, r, stroke) = {
    let pts = range(0, 73).map(i => {
      let a = i * 2 * calc.pi / 72
      P(cx + r * calc.cos(a), cy + r * calc.sin(a))
    })
    draw.line(..pts, close: true, stroke: stroke)
  }
  circle(cx, cy, 258, 1.8pt + ink)
  circle(cx, cy, 208, 1.8pt + ink)
  // 壳体阴影
  for i in range(0, 70) {
    let a = i * 360deg / 70
    let r0 = 210
    let r1 = 256
    let x0 = cx + r0 * calc.cos(a)
    let y0 = cy + r0 * calc.sin(a)
    let x1 = cx + (r1 - 16) * calc.cos(a + 3deg)
    let y1 = cy + (r1 - 16) * calc.sin(a + 3deg)
    draw.line(P(x0, y0), P(x1, y1), stroke: 0.7pt + luma(70))
  }
  // 上下颈部
  draw.rect(P(352, 482), P(424, 570), fill: white, stroke: 1.6pt + ink)
  draw.rect(P(352, 500), P(424, 548), fill: luma(230), stroke: 1.2pt + ink)
  draw.rect(P(310, 1020), P(446, 1080), fill: luma(232), stroke: 1.6pt + ink)
  draw.rect(P(330, 1044), P(412, 1070), fill: white, stroke: 1.2pt + ink)
  // 左右 T 型传感器（黑色斜块）
  draw.line(P(130, 592), P(200, 548), P(222, 592), P(152, 636), close: true, fill: ink, stroke: none)
  draw.line(P(530, 548), P(592, 588), P(578, 632), P(512, 596), close: true, fill: ink, stroke: none)
  draw.content(P(140, 568), anchor: "center", text(size: 15pt, fill: ink)[T])
  draw.content(P(560, 560), anchor: "center", text(size: 15pt, fill: ink)[T])
  // 左侧细管/液柱
  draw.rect(P(66, 630), P(94, 850), stroke: 1.4pt + ink)
  draw.rect(P(70, 630), P(90, 660), fill: luma(180), stroke: 1.2pt + ink)
  draw.line(P(80, 628), P(80, 680), stroke: 1.4pt + ink)
  // 右侧 PRT 探头
  draw.rect(P(628, 558), P(656, 690), stroke: 1.4pt + ink)
  draw.line(P(642, 690), P(642, 720), P(620, 720), stroke: 1.2pt + ink)
  draw.content(P(620, 490), anchor: "center", text(size: 14pt, fill: ink)[PRT])
  draw.line(P(642, 530), P(642, 558), stroke: 1.2pt + ink)
  // 底部 PRT
  draw.rect(P(310, 1040), P(410, 1064), stroke: 1.2pt + ink)
  draw.content(P(215, 1050), anchor: "center", text(size: 14pt, fill: ink)[PRT])
  draw.line(P(260, 1052), P(330, 1052), stroke: 1.2pt + ink)
  // 球腔半径标注 9 cm
  draw.line(P(385, 790), P(575, 855), stroke: 1.2pt + ink)
  draw.line(P(575, 855), P(556, 844), stroke: 1.2pt + ink)
  draw.line(P(575, 855), P(569, 834), stroke: 1.2pt + ink)
  draw.content(P(462, 792), anchor: "center", text(size: 16pt, fill: ink, rotate(-18deg, reflow: true)[9 cm]))
})
