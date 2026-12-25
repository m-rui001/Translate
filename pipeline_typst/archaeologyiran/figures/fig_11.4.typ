// =====================================================================
// 图 11.4 —— 哈桑卢：航拍照片和标明挖掘区域的等高线图
//            （Cifarelli 2019：图 1；Danti 2013a：图 1.4）
// 原图：figures/fig_11.4.jpg（937×1494）
// 说明：上半为哈桑卢土丘的航拍照片（灰阶矢量示意：梯田状台地、房址、
//       道路、树木与天空）；下半为 1 m 等高线、11 m 方格网的测绘平面图：
//       方格列号 5–55（上、下）、行号 YYY–ZZZ–A…W（左、右），等高线标高
//       5–20，遗迹/发掘区标注 X、XA、LI、LIV、VI、II、III、IV、V、Q24、
//       RS22-23、U22-23、V31、W28、YZ27-29、CC27、BB28-29、DD30-31，
//       North Cemetery、East Cemetery、Modern Village of Hasanlu ×2、CANAL，
//       右下标题 "HASANLU TEPE / 1 Meter Contour Interval / 11 Meter Grid"。
//       照片与等高线为简化示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 937
#let H = 1494
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let grey = rgb("#8a8a8a")
#let lgrey = rgb("#c2c2c2")
#let cont = rgb("#9a9a9a")
#let skyc = rgb("#b9bcb8")

#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
#let poly(pts, fill, ..rest) = {
  // 支持 poly(pts, fill) / poly(pts, fill, col) / poly(pts, fill, col, th)
  let col = if rest.pos().len() > 0 { rest.pos().at(0) } else { none }
  let th = if rest.pos().len() > 1 { rest.pos().at(1) } else { 0.7pt }
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let blob(cx, cy, rx, ry, k: 28, seed: 0) = {
  let pts = ()
  for i in range(k) {
    let a = 2 * calc.pi * i / k
    let r = 1 + 0.06 * calc.sin(3 * a + seed) + 0.04 * calc.sin(5 * a + 2 * seed)
    pts.push((cx + rx * r * calc.cos(a), cy + ry * r * calc.sin(a)))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上半：航拍照片（简化为灰阶矢量） ====================
  // 天空（顶部窄条）
  draw.rect(P(0, 0), P(W, 70), fill: skyc, stroke: none)
  // 远景平原地带
  draw.rect(P(0, 70), P(W, 690), fill: rgb("#b2ad9e"), stroke: none)
  // 远处田野横纹
  for i in range(14) {
    let yy = 76 + i * 12
    draw.line(P(0, yy), P(W, yy + 4), stroke: (paint: rgb("#9c9788"), thickness: 1.2pt))
  }
  // 土丘主体（占据画面中下部的大台地，近圆/椭圆，带梯田台地）
  draw.circle(P(468, 420), radius: (400 * L, 270 * L), fill: rgb("#a89e88"), stroke: (paint: rgb("#7c745e"), thickness: 1.5pt))
  // 台地层（同心台地）
  draw.circle(P(468, 410), radius: (330 * L, 214 * L), fill: rgb("#9d937d"), stroke: (paint: rgb("#6e6854"), thickness: 1.2pt))
  draw.circle(P(468, 400), radius: (250 * L, 156 * L), fill: rgb("#968b74"), stroke: (paint: rgb("#6e6854"), thickness: 1.2pt))
  draw.circle(P(468, 392), radius: (170 * L, 100 * L), fill: rgb("#8d8168"), stroke: (paint: rgb("#5e5844"), thickness: 1.2pt))
  // 台地上挖掘区（深浅小矩形/条带，表示探方与房址墙基）
  for i in range(40) {
    let a = i * 0.62
    let rr = 0.25 + calc.rem(i * 13, 60) * 0.012
    let xx = 468 + 300 * rr * calc.cos(a)
    let yy = 400 + 200 * rr * calc.sin(a)
    draw.rect(P(xx, yy), P(xx + 26 - calc.rem(i, 4) * 4, yy + 10), fill: (if calc.rem(i, 2) == 0 { rgb("#d2c9b4") } else { rgb("#6a6250") }), stroke: (paint: rgb("#5e5844"), thickness: 0.6pt))
  }
  // 坡面道路（蜿蜒浅色带）
  pl(((60, 620), (180, 560), (300, 520), (420, 500), (540, 492), (660, 500), (780, 520), (890, 560)), th: 9pt, col: rgb("#c6bca6"))
  pl(((200, 680), (260, 622), (320, 560), (360, 500), (380, 440)), th: 7pt, col: rgb("#c0b69e"))
  // 坡脚房屋群（小方点）
  for i in range(60) {
    let xx = 40 + calc.rem(i * 37 + 5, 860)
    let yy = 620 + calc.rem(i * 17 + 3, 60)
    draw.rect(P(xx, yy), P(xx + 10, yy + 8), fill: rgb("#d8d0bc"), stroke: (paint: rgb("#7a725e"), thickness: 0.5pt))
  }
  // 前景树丛（深灰绿团块）
  for i in range(30) {
    let xx = 30 + calc.rem(i * 47 + 11, 880)
    let yy = 650 + calc.rem(i * 13 + 5, 34)
    draw.circle(P(xx, yy), radius: (12 + calc.rem(i, 4) * 4) * L, fill: (if calc.rem(i, 2) == 0 { rgb("#5e6450") } else { rgb("#737a62") }), stroke: none)
  }
  // 照片与平面分界线
  draw.line(P(0, 690), P(W, 690), stroke: (paint: ink, thickness: 1.0pt))

  // ==================== 下半：等高线平面图 ====================
  draw.rect(P(0, 690), P(W, H), fill: white, stroke: none)
  // 外框
  draw.rect(P(34, 728), P(906, 1470), stroke: (paint: ink, thickness: 1.0pt))

  // 方格网（11 m 网格；10 列 × 14 行示意）
  let gx0 = 40
  let gx1 = 900
  let gy0 = 730
  let gy1 = 1462
  let ncol = 11
  let nrow = 14
  for i in range(ncol + 1) {
    let xx = gx0 + (gx1 - gx0) * i / ncol
    draw.line(P(xx, gy0), P(xx, gy1), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))
  }
  for j in range(nrow + 1) {
    let yy = gy0 + (gy1 - gy0) * j / nrow
    draw.line(P(gx0, yy), P(gx1, yy), stroke: (paint: rgb("#c9c9c9"), thickness: 0.5pt))
  }
  // 列号 5–55（上、下）
  for i in range(ncol + 1) {
    let xx = gx0 + (gx1 - gx0) * i / ncol
    draw.content(P(xx, 720), text(size: 5.6pt)[#(5 + i * 5)], anchor: "center")
    draw.content(P(xx, 1480), text(size: 5.6pt)[#(5 + i * 5)], anchor: "center")
  }
  // 行号（YYY、ZZZ、A…W）左右两侧
  let rows = ("YYY", "ZZZ", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L")
  for j in range(nrow + 1) {
    let yy = gy0 + (gy1 - gy0) * j / nrow
    if j < rows.len() {
      draw.content(P(24, yy), text(size: 5.0pt)[#rows.at(j)], anchor: "east")
      draw.content(P(916, yy), text(size: 5.0pt)[#rows.at(j)], anchor: "west")
    }
  }

  // 等高线（土丘，同心圈；标高随圈递增）
  for (f, lab) in ((1.0, "5"), (0.86, "10"), (0.70, "15"), (0.52, "20"), (0.36, "25"), (0.22, "30")) {
    pl(blob(440, 1040, 360 * f, 270 * f, k: 30, seed: f * 5), th: 0.7pt, col: cont, close: true)
  }
  // 等高线（东南部低丘/第二高点）
  for f in (0.7, 0.5, 0.3) {
    pl(blob(700, 1250, 120 * f, 80 * f, k: 24, seed: f * 7 + 1), th: 0.6pt, col: cont, close: true)
  }
  // 等高线（西南部坡地）
  for f in (0.8, 0.6, 0.4) {
    pl(blob(180, 1330, 110 * f, 70 * f, k: 24, seed: f * 5 + 3), th: 0.6pt, col: cont, close: true)
  }
  // 等高线标高数字（沿圈标注）
  for (x, y, s) in ((300, 800, "5"), (352, 880, "10"), (392, 950, "15"), (420, 1010, "20"), (446, 1054, "25"), (470, 1090, "30"), (660, 1050, "10"), (700, 1110, "15"), (180, 1240, "5"), (700, 1280, "5")) {
    draw.content(P(x, y), text(size: 5.2pt, fill: rgb("#444444"))[#s], anchor: "center")
  }
  // 运河（CANAL，双线，自东北向西南/底部）
  pl(((620, 760), (660, 900), (700, 1100), (760, 1300), (800, 1450)), th: 1.4pt)
  pl(((628, 762), (668, 900), (708, 1100), (768, 1300), (808, 1450)), th: 0.8pt)
  // 道路（自土丘向外）
  pl(((440, 1040), (500, 1000), (600, 980), (720, 1020), (820, 1120), (880, 1260)), th: 1.2pt)
  pl(((440, 1040), (380, 1100), (300, 1200), (240, 1340), (220, 1450)), th: 1.2pt)

  // 发掘区/遗迹轮廓（斜线填充块 + 小黑框）
  // 顶部山顶建筑区
  poly(((380, 760), (520, 748), (560, 790), (540, 850), (400, 860), (360, 820)), rgb("#e0e0e0"), ink, 0.8pt)
  // 斜线填充（用短斜线表示）
  for i in range(20) {
    draw.line(P(368 + i * 9, 858 - calc.rem(i, 2) * 6), P(384 + i * 9, 812), stroke: (paint: ink, thickness: 0.5pt))
  }
  // 各发掘区小黑块（按原图大致位置）
  for (x, y, w, h) in ((300, 880, 46, 16), (560, 900, 40, 14), (250, 960, 40, 14), (600, 980, 50, 16), (340, 1040, 50, 16), (520, 1080, 46, 16), (430, 1160, 56, 18), (330, 1240, 44, 14), (560, 1240, 44, 14), (470, 1320, 44, 14)) {
    draw.rect(P(x, y), P(x + w, y + h), fill: (if calc.rem(x + y, 2) == 0 { ink } else { rgb("#cccccc") }), stroke: ink)
  }

  // 标注
  draw.content(P(140, 760), text(size: 7pt, weight: "bold")[X], anchor: "center")
  draw.content(P(190, 800), text(size: 7pt, weight: "bold")[XA], anchor: "center")
  draw.content(P(700, 820), text(size: 7pt, weight: "bold")[LI], anchor: "center")
  draw.content(P(760, 880), text(size: 7pt, weight: "bold")[LIV], anchor: "center")
  draw.content(P(680, 960), text(size: 7pt, weight: "bold")[VI], anchor: "center")
  draw.content(P(200, 900), text(size: 7pt, weight: "bold")[II], anchor: "center")
  draw.content(P(280, 1050), text(size: 7pt, weight: "bold")[III], anchor: "center")
  draw.content(P(660, 1100), text(size: 7pt, weight: "bold")[IV], anchor: "center")
  draw.content(P(240, 1160), text(size: 7pt, weight: "bold")[V], anchor: "center")
  draw.content(P(440, 940), text(size: 5.4pt)[Q24], anchor: "center")
  draw.content(P(600, 900), text(size: 5.4pt)[RS22-23], anchor: "center")
  draw.content(P(520, 1000), text(size: 5.4pt)[U22-23], anchor: "center")
  draw.content(P(760, 1040), text(size: 5.4pt)[V31], anchor: "center")
  draw.content(P(660, 1180), text(size: 5.4pt)[W28], anchor: "center")
  draw.content(P(820, 1250), text(size: 5.4pt)[YZ27-29], anchor: "center")
  draw.content(P(760, 1340), text(size: 5.4pt)[CC27], anchor: "center")
  draw.content(P(840, 1380), text(size: 5.4pt)[BB28-29], anchor: "center")
  draw.content(P(860, 1420), text(size: 5.4pt)[DD30-31], anchor: "center")
  // 墓地与村庄
  draw.content(P(520, 720), text(size: 6.4pt, weight: "bold")[北墓地], anchor: "center")
  draw.content(P(760, 760), text(size: 6.4pt, weight: "bold")[东墓地], anchor: "center")
  draw.content(P(150, 1420), text(size: 6.4pt)[现代村庄], anchor: "center")
  draw.content(P(150, 1434), text(size: 6.4pt)[哈桑卢的], anchor: "center")
  draw.content(P(660, 1440), text(size: 6.4pt)[现代村庄], anchor: "center")
  draw.content(P(660, 1454), text(size: 6.4pt)[哈桑卢的], anchor: "center")
  draw.content(P(780, 1464), rotate(70deg, reflow: true, text(size: 6pt)[渠]), anchor: "center")

  // 右下标题块
  draw.rect(P(560, 1370), P(900, 1462), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(586, 1392), text(size: 8pt, weight: "bold")[哈桑卢泰佩], anchor: "center")
  draw.content(P(732, 1416), text(size: 5.8pt)[等高距 1 米], anchor: "center")
  draw.content(P(732, 1438), text(size: 5.8pt)[11 米网格], anchor: "center")
  // 比例尺
  draw.line(P(560, 1470), P(700, 1470), stroke: (paint: ink, thickness: 0.8pt))
})
