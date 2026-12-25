// 图 15.1：左图繁殖力（fertility）与选择（selection）、右图存活率（survival, P_x）与选择随年龄的变化
#set page(width: 13.81cm, height: 4.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2340
#let H = 765
#let u = 13.81 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let draw-poly(cv, stroke) = {
  let pts = ()
  for (x, y) in cv { pts.push(P(x, y)) }
  draw.line(..pts, stroke: stroke)
}

// 细箭头
#let arrow(x0, y0, x1, y1) = {
  // 细线 + 开口 V 形箭头
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let vx = dx / L
  let vy = dy / L
  let px = -vy
  let py = vx
  draw.line(P(x0, y0), P(x1, y1), stroke: 0.9pt + ink)
  draw.line(P(x1, y1), P(x1 - vx * 20 + px * 8, y1 - vy * 20 + py * 8), stroke: 0.9pt + ink)
  draw.line(P(x1, y1), P(x1 - vx * 20 - px * 8, y1 - vy * 20 - py * 8), stroke: 0.9pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左面板：繁殖力与选择 =================
  draw.line(P(322, 135), P(322, 497), stroke: 1.1pt + ink)
  draw.line(P(322, 497), P(1131, 497), stroke: 1.1pt + ink)
  for i in range(0, 5) {
    let x = 322 + i * 180
    draw.line(P(x, 497), P(x, 484), stroke: 1.1pt + ink)
    draw.content(P(x, 556), anchor: "center", text(size: 11pt, fill: ink)[#(i * 20)])
  }
  // 繁殖力曲线（实线，先升后降的单峰折线）
  let fert = ((400, 497), (432, 430), (460, 330), (480, 250), (500, 158), (520, 140), (540, 139), (565, 150), (590, 168), (620, 201), (655, 263), (685, 386), (715, 470), (745, 493), (760, 497))
  draw-poly(fert, 1.0pt + ink)
  // 选择曲线（点线，随年龄递增下降）
  let selL = ((425, 92), (500, 110), (600, 160), (700, 230), (800, 290), (900, 355), (1000, 420), (1060, 465), (1090, 485))
  draw-poly(selL, (paint: ink, thickness: 0.9pt, dash: (0.9pt, 2.4pt)))
  draw.content(P(735, 122), anchor: "center", text(size: 10pt, fill: ink)[生育力])
  arrow(688, 178, 640, 252)
  draw.content(P(1052, 295), anchor: "center", text(size: 10pt, fill: ink)[选择])
  arrow(948, 335, 862, 305)
  draw.content(P(714, 660), anchor: "center", text(size: 11pt, fill: ink)[年龄])

  // ================= 右面板：存活率与选择 =================
  draw.line(P(1222, 135), P(1222, 497), stroke: 1.1pt + ink)
  draw.line(P(1222, 497), P(2030, 497), stroke: 1.1pt + ink)
  for i in range(0, 5) {
    let x = 1222 + i * 180
    draw.line(P(x, 497), P(x, 484), stroke: 1.1pt + ink)
    draw.content(P(x, 556), anchor: "center", text(size: 11pt, fill: ink)[#(i * 20)])
  }
  // 存活率曲线（实线）
  let surv = ((1222, 262), (1240, 224), (1260, 185), (1280, 164), (1310, 153), (1360, 159), (1430, 168), (1500, 175), (1560, 179), (1622, 187), (1700, 207), (1780, 242), (1850, 290), (1920, 336), (1960, 385))
  draw-poly(surv, 1.0pt + ink)
  // 选择曲线（点线）
  let selR = ((1238, 75), (1300, 78), (1360, 92), (1410, 130), (1445, 190), (1480, 280), (1505, 350), (1530, 415), (1560, 475), (1580, 485))
  draw-poly(selR, (paint: ink, thickness: 0.9pt, dash: (0.9pt, 2.4pt)))
  draw.content(P(1520, 88), anchor: "center", text(size: 10pt, fill: ink)[选择])
  arrow(1398, 108, 1310, 134)
  draw.content(P(1890, 155), anchor: "center", text(size: 10pt, fill: ink)[存活率 $P_x$])
  arrow(1738, 182, 1668, 228)
  draw.content(P(1620, 660), anchor: "center", text(size: 11pt, fill: ink)[年龄])
})
