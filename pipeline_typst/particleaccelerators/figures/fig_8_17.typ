// 图 8.17  电子静止系 (a) 与实验室系 (b) 的辐射角分布：相对论聚束（1/γ 锥）
// 原图 1063×406 px，法文标注
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 5.73cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
#let W = 1063
#let H = 406
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ========== (a) 电子静止系 ==========
  // 上方小坐标系 t'（右）与 y'（上），z' 轴
  draw.line(P(60, 120), P(275, 120), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(130, 150), P(130, 45), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(90, 250), P(460, 250), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(130, 160), P(130, 270), stroke: 1.2pt)
  draw.content(P(270, 100), anchor: "center", text(size: 11pt)[$t'$])
  draw.content(P(116, 50), anchor: "center", text(size: 11pt)[$y'$])
  draw.content(P(450, 268), anchor: "center", text(size: 11pt)[$z'$])
  // 圆圈 R'
  draw.circle(P(228, 175), radius: 34 * u, stroke: 1.3pt)
  draw.content(P(228, 180), anchor: "center", text(size: 12pt)[$R'$])
  // 下方圆弧与辐射箭头
  draw.line(..range(0, 40).map(i => {
    let t = 0.55 + i / 39 * 1.9
    P(240 + 300 * calc.cos(t), 230 + 230 * calc.sin(t))
  }), stroke: 1.2pt)
  draw.line(P(305, 248), P(330, 242), stroke: 1.2pt, mark: (start: "stealth", fill: blk, scale: 0.4))
  draw.content(P(235, 330), anchor: "center", text(size: 10pt)[électron])
  draw.content(P(235, 358), anchor: "center", text(size: 10pt)[accéléré])
  // 辐射波（向上放射的波状箭头）
  for (dx, dy) in ((-60, -30), (-30, -45), (0, -50), (35, -45), (65, -30), (40, 10), (55, 25), (25, 30), (-20, 25), (-50, 10)) {
    let bx = 425
    let by = 255
    let ex = bx + dx
    let ey = by + dy
    draw.line(P(bx, by), P(ex, ey), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  }
  draw.circle(P(425, 255), radius: 5 * u, fill: blk, stroke: none)
  // (a) 标签圆圈
  draw.circle(P(470, 375), radius: 22 * u, stroke: 1.3pt)
  draw.content(P(470, 380), anchor: "center", text(size: 14pt)[a])

  // ========== (b) 实验室系 ==========
  // 坐标系 y（上）、z（右）
  draw.line(P(950, 140), P(950, 20), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.line(P(905, 150), P(1050, 150), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(942, 26), anchor: "center", text(size: 11pt)[$y$])
  draw.content(P(1045, 172), anchor: "center", text(size: 11pt)[$z$])
  draw.circle(P(955, 112), radius: 30 * u, stroke: 1.3pt)
  draw.content(P(955, 116), anchor: "center", text(size: 11pt)[$R$])
  // 轨迹弧与聚束锥
  draw.line(..range(0, 60).map(i => {
    let t = 0.35 + i / 59 * 2.35
    P(960 + 500 * calc.cos(t), 400 + 280 * calc.sin(t))
  }), stroke: 1.2pt)
  draw.line(P(900, 330), P(1010, 310), stroke: 1.2pt, mark: (start: "stealth", fill: blk, scale: 0.45))
  draw.content(P(985, 370), anchor: "center", text(size: 9.8pt)[électron])
  draw.content(P(985, 398), anchor: "center", text(size: 9.8pt)[accéléré à vitesse $v$])
  // 锥形辐射束（两条斜线 + 水平轴）
  draw.line(P(935, 330), P(1080, 268), stroke: 0.9pt)
  draw.line(P(935, 330), P(1080, 345), stroke: 0.9pt)
  draw.line(P(935, 330), P(1055, 306), stroke: (paint: blk, thickness: 0.8pt, dash: "dashed"))
  // 1/γ 双箭头
  draw.line(P(1068, 268), P(1068, 345), stroke: 1.1pt, mark: (start: "stealth", end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(1042, 300), anchor: "east", rotate(90deg, reflow: true, text(size: 9.1pt)[$1 slash gamma$]))
  // (b) 标签
  draw.circle(P(850, 380), radius: 22 * u, stroke: 1.3pt)
  draw.content(P(850, 385), anchor: "center", text(size: 14pt)[b])
})
