// =====================================================================
// 图 6.2 —— 彩陶器（61-27-68、61-27-549、61-27-65）
// 原图：figures/fig_6.2.jpg（871×743）
// 说明：四幅彩陶照片的矢量示意：左上/左下为 61-27-68（圆盘残片与敞口碗，
//       黑褐色带纹与锯齿纹）；右上 61-27-549（大罐，菱形格与暗蓝/红褐块）；
//       右下 61-27-65（杯，交叉带纹与暗蓝点带）；底部 0–10 cm 比例尺。
//       陶色以米黄底 + 灰褐斑驳示意，纹样按原图位置与颜色描摹。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 743
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let ink = rgb("#1d1a18")
#let clay = rgb("#d9c8a8")
#let clay2 = rgb("#e2d4b6")
#let brown = rgb("#6b5a44")
#let darkblue = rgb("#2e3552")
#let redbrown = rgb("#8c5c46")
#let ln = (paint: ink, thickness: 0.7pt)

// 器物编号文字
#let tag(x, y, s) = draw.content(P(x, y), text(size: 11pt)[#s], anchor: "north-west")

// 椭圆近似折线
#let ell(cx, cy, rx, ry, n: 48, fill: clay, stroke: ink) = {
  let pts = ()
  for k in range(n) { let a = k * 360deg / n; pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))) }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// 斑驳陶色纹理（低对比度浅褐斑点）
#let mottle(x0, y0, x1, y1, n: 90) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + 0.21)
    let fy = calc.fract(i * 0.7548776 + 0.49)
    let x = x0 + (x1 - x0) * fx
    let y = y0 + (y1 - y0) * fy
    draw.circle(P(x, y), radius: 3 * u, fill: rgb("#c8b795"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：61-27-68 圆盘残片 =================
  tag(8, 6, "61-27-68")
  ell(200, 252, 176, 192)
  mottle(40, 80, 360, 420)
  // 上弧黑带（两道）
  for (r, w) in ((150, 5), (128, 4)) {
    let pts = ()
    for k in range(25) { let a = (200 + k * 3.2) * 1deg; pts.push(P(200 + r * calc.cos(a), 270 + r * calc.sin(a))) }
    draw.line(..pts, stroke: (paint: ink, thickness: w * 1pt))
  }
  // 下部两道人字/弧带
  for k in range(3) {
    let yy = 380 + k * 16
    let pts = ()
    for j in range(16) {
      let x = 60 + j * 18
      let y = yy - 24 * calc.sin((x - 60) / 280 * 180deg) * 0.35
      pts.push(P(x, y + if calc.even(j) { -8 } else { 6 }))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: 3pt))
  }
  // 中央圆环（浅褐线）与标签
  ell(200, 232, 52, 56, fill: none, stroke: rgb("#8a7758"))
  ell(202, 258, 36, 40, fill: none, stroke: rgb("#7a6a50"))
  draw.content(P(200, 256), text(size: 6pt, fill: rgb("#4a4032"))[61-27-68], anchor: "center")
  draw.content(P(200, 270), text(size: 5pt, fill: rgb("#4a4032"))[70-26-5], anchor: "center")
  // 底部锯齿黑纹
  for k in range(9) {
    let x = 84 + k * 22
    draw.line(P(x, 412), P(x + 11, 376), P(x + 22, 412), stroke: (paint: ink, thickness: 3pt))
  }
  // 口沿缺口与裂线
  draw.line(P(40, 310), P(96, 336), P(150, 330), stroke: rgb("#6f6048"))
  draw.line(P(250, 90), P(300, 180), stroke: rgb("#6f6048"))
  draw.line(P(330, 260), P(368, 330), stroke: rgb("#6f6048"))
  draw.line(P(150, 420), P(190, 448), stroke: rgb("#6f6048"))

  // ================= 右上：61-27-549 大罐 =================
  tag(478, 4, "61-27-549")
  // 罐轮廓（口沿略残）
  let jar = ((512, 44), (560, 36), (640, 34), (736, 38), (792, 48), (812, 110),
    (826, 190), (836, 270), (824, 340), (796, 392), (740, 418), (660, 426), (584, 416),
    (536, 392), (512, 340), (504, 270), (506, 190), (510, 110))
  draw.line(..jar.map(p => P(p.at(0), p.at(1))), close: true, fill: clay2, stroke: rgb("#7a6a52"))
  // 菱形网格纹（淡色带 + 暗蓝/红褐块）
  let gridcol = rgb("#c8b394")
  for k in range(-4, 7) {
    // 斜线 1
    let x0 = 500 + k * 62
    draw.line(P(x0, 46), P(x0 + 240, 420), stroke: (paint: gridcol, thickness: 4pt))
    // 斜线 2
    let x1 = 520 + k * 62
    draw.line(P(x1 + 250, 44), P(x1 - 10, 420), stroke: (paint: gridcol, thickness: 4pt))
  }
  // 暗蓝/红褐斑块（示意沿菱形分布）
  for (cx, cy, w, h, col) in (
    (650, 96, 46, 40, darkblue), (740, 120, 40, 44, darkblue),
    (590, 180, 44, 46, redbrown), (700, 210, 52, 40, darkblue),
    (790, 220, 34, 46, redbrown), (550, 280, 36, 40, darkblue),
    (640, 300, 48, 44, redbrown), (740, 318, 46, 40, darkblue),
    (600, 380, 40, 30, darkblue), (710, 392, 44, 28, redbrown),
    (660, 140, 34, 30, redbrown), (810, 150, 26, 40, darkblue),
  ) {
    draw.line(P(cx - w / 2, cy), P(cx, cy - h / 2), P(cx + w / 2, cy), P(cx, cy + h / 2),
      close: true, fill: col, stroke: none)
  }
  // 高光与残破色块
  draw.line(P(540, 60), P(600, 50), P(612, 100), P(548, 120), close: true, fill: rgb("#eadfca"), stroke: none)
  draw.line(P(730, 380), P(770, 386), P(760, 412), P(716, 410), close: true, fill: rgb("#eadfca"), stroke: none)
  // 口沿裂纹
  draw.line(P(700, 36), P(690, 90), P(706, 130), stroke: rgb("#5a4c3a"))
  draw.line(P(760, 40), P(772, 84), stroke: rgb("#5a4c3a"))

  // ================= 左下：61-27-68 敞口碗 =================
  tag(6, 520, "61-27-68")
  // 碗体：上宽下窄的浅盆
  let bowl = ((8, 560), (150, 548), (300, 560), (390, 574), (386, 600), (340, 650),
    (260, 688), (170, 700), (84, 690), (30, 650), (8, 600))
  draw.line(..bowl.map(p => P(p.at(0), p.at(1))), close: true, fill: clay2, stroke: rgb("#7a6a52"))
  mottle(20, 570, 380, 690, n: 50)
  // 口沿线
  draw.line(P(8, 560), P(150, 548), P(300, 560), P(390, 574), stroke: rgb("#4a4034"), thickness: 1.4pt)
  // 碗内壁锯齿纹（尖朝下）
  for k in range(7) {
    let x = 80 + k * 30
    draw.line(P(x, 610), P(x + 15, 578 + calc.rem(k, 2) * 6), P(x + 30, 608), stroke: (paint: ink, thickness: 3.2pt))
  }
  draw.line(P(46, 592), P(360, 604), stroke: (paint: ink, thickness: 2.2pt))
  // 外壁底弧线
  draw.line(P(50, 664), P(150, 692), P(260, 684), P(340, 650), stroke: rgb("#4a4034"), thickness: 1.2pt)
  // 裂线
  draw.line(P(180, 550), P(196, 640), stroke: rgb("#6b5c44"))
  draw.line(P(288, 560), P(270, 660), stroke: rgb("#6b5c44"))

  // ================= 右下：61-27-65 杯 =================
  tag(462, 504, "61-27-65")
  let cup = ((590, 560), (640, 548), (700, 548), (760, 560), (782, 600), (790, 660),
    (776, 712), (740, 738), (660, 742), (612, 726), (588, 680), (582, 616))
  draw.line(..cup.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e6dbc4"), stroke: rgb("#7a6a52"))
  // 交叉橙褐带（X 形）
  draw.line(P(604, 566), P(764, 724), stroke: (paint: rgb("#c4875c"), thickness: 4pt))
  draw.line(P(770, 562), P(598, 720), stroke: (paint: rgb("#c4875c"), thickness: 4pt))
  draw.line(P(640, 558), P(700, 720), stroke: (paint: rgb("#c4875c"), thickness: 2.5pt))
  // 上部暗蓝/红褐点带与网格
  for k in range(7) {
    let x = 598 + k * 26
    draw.line(P(x, 572), P(x + 12, 618), stroke: (paint: darkblue, thickness: 3pt))
    draw.line(P(x + 26, 570), P(x + 14, 616), stroke: (paint: redbrown, thickness: 3pt))
  }
  // 口沿与底部暗色带
  draw.line(P(586, 560), P(640, 550), P(760, 560), stroke: (paint: rgb("#8a6a50"), thickness: 2pt))
  draw.line(P(590, 700), P(660, 736), P(740, 734), P(780, 700), stroke: (paint: rgb("#8a6a50"), thickness: 4pt))
  // 点纹
  for k in range(5) { draw.circle(P(614 + k * 34, 702), radius: 3.5 * u, fill: darkblue, stroke: none) }

  // ================= 比例尺 0–10 cm =================
  let sx0 = 380
  let sy = 712
  let seg = 21
  for k in range(7) {
    draw.rect(P(sx0 + k * seg, sy), P(sx0 + (k + 1) * seg, sy + 8),
      fill: if calc.even(k) { ink } else { white }, stroke: (paint: ink, thickness: 0.6pt))
  }
  draw.content(P(sx0 - 12, sy + 2), text(size: 11pt)[0], anchor: "center")
  draw.content(P(sx0 + 6 * seg + 16, sy + 2), text(size: 11pt)[10 cm], anchor: "center")

  // 右上与右下之间的细连接线（原图为分幅拼接线）
  draw.line(P(712, 428), P(712, 502), stroke: rgb("#c8bfae"), thickness: 0.4pt)
})
