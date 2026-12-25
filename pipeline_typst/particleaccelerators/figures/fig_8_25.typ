// 图 8.25  FFAG 加速器与直线加速器注入/引出平面布置示意（束线、隔板、轨道扭曲磁铁、中心楼）
// 原图 1181×897 px，黑白工程示意图
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 11.4cm, margin: 0pt)
#set text(font: ("Helvetica", "Arial", "Noto Sans SC"), size: 7.9pt)
#let W = 1181
#let H = 897
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#let circ(cx, cy, r, n: 100) = range(n + 1).map(i => {
  let t = 2 * calc.pi * i / n
  P(cx + r * calc.cos(t), cy + r * calc.sin(t))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 600
  let cy = 460
  // 同心圆：中心楼、磁环、真空室、外环
  draw.line(..circ(cx, cy, 125), stroke: 2.2pt)
  draw.line(..circ(cx, cy, 198), stroke: 1.6pt)
  draw.line(..circ(cx, cy, 225), stroke: 1.6pt)
  draw.line(..circ(cx, cy, 255), stroke: 1.6pt)
  draw.line(..circ(cx, cy, 300), stroke: 1.2pt)
  draw.line(..circ(cx, cy, 330), stroke: 1.2pt)
  draw.content(P(cx, cy - 18), anchor: "center", text(size: 9.5pt, weight: "bold")[中心])
  draw.content(P(cx, cy + 28), anchor: "center", text(size: 9.5pt, weight: "bold")[建筑])
  // 八个扇区磁铁块（环上小梯形/矩形）
  for i in range(0, 8) {
    let a = (22.5 + i * 45) * calc.pi / 180
    let r = 285
    let bx = cx + r * calc.cos(a)
    let by = cy + r * calc.sin(a)
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    // 沿切向的小矩形
    let pts = (
      P(bx - 26 * ca - 16 * sa, by - 26 * sa + 16 * ca),
      P(bx + 26 * ca - 16 * sa, by + 26 * sa + 16 * ca),
      P(bx + 26 * ca + 16 * sa, by + 26 * sa - 16 * ca),
      P(bx - 26 * ca + 16 * sa, by - 26 * sa - 16 * ca),
    )
    draw.line(..pts, P(bx - 26 * ca - 16 * sa, by - 26 * sa + 16 * ca), stroke: 1.8pt, fill: white)
    // 两端黑色楔块（隔板/septum）
    draw.rect(P(bx - 6, by - 6), P(bx + 6, by + 6), fill: blk, stroke: none)
  }
  // 轨道标签 S1..S4, L1..L4
  draw.content(P(cx + 55, cy - 150), anchor: "center", text(size: 8.5pt)[S1])
  draw.content(P(cx + 120, cy - 20), anchor: "center", text(size: 8.5pt)[S2])
  draw.content(P(cx - 20, cy + 130), anchor: "center", text(size: 8.5pt)[S3])
  draw.content(P(cx - 110, cy - 30), anchor: "center", text(size: 8.5pt)[S4])
  draw.content(P(cx - 30, cy - 150), anchor: "center", text(size: 8.5pt)[L1])
  draw.content(P(cx + 120, cy - 95), anchor: "center", text(size: 8.5pt)[L2])
  draw.content(P(cx + 25, cy + 150), anchor: "center", text(size: 8.5pt)[L3])
  draw.content(P(cx - 140, cy + 30), anchor: "center", text(size: 8.5pt)[L4])
  // 顶部 LINAC 与其注入通道
  draw.rect(P(435, 5), P(520, 62), stroke: 1.8pt, fill: white)
  draw.rect(P(460, 62), P(495, 100), stroke: 1.8pt, fill: white)
  draw.rect(P(462, 105), P(490, 130), stroke: 1.6pt, fill: white)
  draw.rect(P(462, 140), P(490, 165), stroke: 1.6pt, fill: white)
  draw.line(P(470, 165), P(500, 190), stroke: 1.8pt)
  draw.line(P(480, 165), P(510, 190), stroke: 1.8pt)
  draw.content(P(476, 2), anchor: "north", text(size: 9.5pt, weight: "bold")[直线加速器])
  draw.line(P(520, 80), P(560, 160), stroke: (paint: blk, thickness: 1.4pt, dash: "dashed"))
  // 右上厚隔板
  for i in range(0, 3) {
    draw.line(P(850, 95), P(900, 150), stroke: 2.4pt)
    draw.rect(P(850 + i * 16, 100 + i * 20), P(862 + i * 16, 112 + i * 20), fill: blk, stroke: none)
  }
  draw.line(P(770, 170), P(840, 240), stroke: 2.2pt)
  // 左侧薄隔板与外部质子束 II
  draw.line(P(215, 275), P(260, 330), stroke: 2.0pt)
  draw.line(P(260, 330), P(330, 300), stroke: 2.0pt)
  draw.line(P(160, 215), P(230, 300), stroke: 1.6pt, mark: (start: "stealth", fill: blk, scale: 0.45))
  draw.content(P(140, 150), anchor: "west", text(size: 8pt, weight: "bold")[外部质子束 II])
  // 右侧与右下外部质子束 I
  draw.line(P(900, 300), P(1030, 210), stroke: 1.6pt, mark: (start: "stealth", fill: blk, scale: 0.45))
  draw.line(P(1000, 420), P(1130, 340), stroke: 1.6pt)
  draw.line(P(900, 700), P(1040, 780), stroke: 1.6pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(1120, 820), anchor: "east", text(size: 8pt, weight: "bold")[外部质子束 I])
  // 底部支撑与阴影块
  draw.rect(P(300, 745), P(360, 795), fill: blk, stroke: none)
  draw.rect(P(650, 740), P(770, 795), fill: blk, stroke: none)
  draw.rect(P(170, 780), P(960, 800), stroke: 1.8pt, fill: white)
  // 标注文字与引线
  // 轨道扭曲磁铁（顶部空白区）
  draw.content(P(330, 118), anchor: "west", text(size: 7.4pt, weight: "bold")[轨道扭曲磁铁])
  draw.line(P(445, 130), P(505, 190), stroke: 1.0pt)
  // 厚切割磁铁（右上空白区）
  draw.content(P(900, 68), anchor: "west", text(size: 7.4pt, weight: "bold")[厚切割磁铁])
  draw.line(P(895, 80), P(840, 132), stroke: 1.0pt)
  // 薄切割磁铁（左上空白区）
  draw.content(P(95, 235), anchor: "west", text(size: 7.4pt, weight: "bold")[薄切割磁铁])
  draw.line(P(205, 242), P(270, 300), stroke: 1.0pt)
  // 最终引出磁铁（右上空白区）
  draw.content(P(940, 330), anchor: "west", text(size: 7.4pt, weight: "bold")[最终引出磁铁])
  draw.line(P(935, 340), P(800, 360), stroke: 1.0pt)
  // 共振引出磁铁（右下空白区）
  draw.content(P(945, 520), anchor: "west", text(size: 7.4pt, weight: "bold")[共振引出磁铁])
  draw.line(P(940, 526), P(800, 510), stroke: 1.0pt)
  // 薄切割磁铁（右下空白区）
  draw.content(P(910, 680), anchor: "west", text(size: 7.4pt, weight: "bold")[薄切割磁铁])
  draw.line(P(905, 672), P(770, 610), stroke: 1.0pt)
  // 最终引出磁铁（左下空白区）
  draw.content(P(25, 560), anchor: "west", text(size: 7.4pt, weight: "bold")[最终引出磁铁])
  draw.line(P(150, 566), P(300, 550), stroke: 1.0pt)
  // 共振引出磁铁（左下空白区）
  draw.content(P(25, 655), anchor: "west", text(size: 7.4pt, weight: "bold")[共振引出磁铁])
  draw.line(P(150, 660), P(360, 600), stroke: 1.0pt)
  // 厚切割磁铁（底部）
  draw.content(P(430, 850), anchor: "west", text(size: 7.4pt, weight: "bold")[厚切割磁铁])
  draw.line(P(435, 840), P(490, 795), stroke: 1.0pt)
  // 轨道弯曲磁铁（底部）
  draw.content(P(650, 866), anchor: "west", text(size: 7.4pt, weight: "bold")[轨道弯曲磁铁])
  draw.line(P(648, 856), P(666, 800), stroke: 1.0pt)
})
