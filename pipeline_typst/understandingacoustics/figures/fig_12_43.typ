// 图 12.43 鱼鳔及奇网（rete mirabile）血管系统解剖示意：背主动脉、后主静脉、气腺、卵圆窗等
#set page(width: 12.8cm, height: 12.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 636
#let H = 637
#let u = 12.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c8403a")
#let blue = rgb("#4a58b8")

// 粗血管（带双线轮廓与填充）
#let vessel(pts, col, w: 9) = {
  let ps = pts.map(((x, y)) => P(x, y))
  draw.line(..ps, stroke: (w + 3) * u * 1cm + ink, smooth: true)
  draw.line(..ps, stroke: w * u * 1cm + col, smooth: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 背主动脉（红色横管 + 右端下弯）
  vessel(((140, 92), (390, 92), (470, 92), (505, 150)), red, w: 14)
  vessel(((190, 92), (190, 260), (185, 420), (165, 600)), red, w: 11)
  // 卵圆窗区（右上红色椭圆）
  draw.circle(P(485, 145), radius: 26 * u, fill: red, stroke: 1.2pt + ink)
  for k in range(5) {
    draw.line(P(465 + k * 9, 125), P(452 + k * 9, 168), stroke: 1pt + ink)
  }
  // 后主静脉（蓝色，沿鳔上方，左端通心脏，分支向下）
  vessel(((480, 135), (330, 138), (210, 145), (150, 180), (105, 230)), blue, w: 10)
  vessel(((160, 200), (130, 300), (120, 400)), blue, w: 8)
  // 肝门静脉分支
  vessel(((140, 400), (160, 470), (200, 505)), blue, w: 8)
  for k in range(4) {
    draw.line(P(112 + k * 8, 385), P(100 + k * 10, 450), stroke: 5 * u * 1cm + blue)
  }
  // 鳔（白色豆形双层壁）
  let bl = P
  let outline = (
    P(205, 215), P(230, 175), P(300, 160), P(400, 165), P(480, 195),
    P(545, 240), P(575, 290), P(560, 330), P(500, 355), P(420, 350),
    P(330, 330), P(250, 320), P(210, 290), P(200, 250),
  )
  draw.line(..outline, close: true, fill: white, stroke: 1.6pt + ink, smooth: true)
  let outline2 = outline.map(((x, y)) => P(x + 10, y + 8))
  draw.line(..outline2, close: true, fill: none, stroke: 1pt + ink, smooth: true)
  draw.content(P(390, 245), anchor: "center", text(size: 10pt)[鳔])
  // 气腺（点状半圆区域）
  let gland = ()
  for k in range(25) {
    let a = 180deg + k * 7.2deg
    gland.push(P(330 + 68 * calc.cos(a), 318 + 48 * calc.sin(a)))
  }
  draw.line(..gland, close: true, stroke: 1.2pt + ink, dash: "dotted", fill: luma(245))
  // 奇网血管束（红蓝相间弧线，围绕气腺下方向下）
  for k in range(6) {
    let off = k * 13
    let r = ()
    let b = ()
    let r2 = ()
    let b2 = ()
    for j in range(21) {
      let a = 195deg + j * 7deg
      let rr = 75 + off
      r.push(P(310 + rr * calc.cos(a), 330 + rr * calc.sin(a) * 0.85))
      b.push(P(310 + (rr + 6) * calc.cos(a), 330 + (rr + 6) * calc.sin(a) * 0.85))
      let rr2 = 48 + off
      r2.push(P(300 + rr2 * calc.cos(a), 330 + rr2 * calc.sin(a) * 0.8))
      b2.push(P(300 + (rr2 + 5) * calc.cos(a), 330 + (rr2 + 5) * calc.sin(a) * 0.8))
    }
    draw.line(..r, stroke: 5 * u * 1cm + red)
    draw.line(..b, stroke: 4 * u * 1cm + blue)
    draw.line(..r2, stroke: 4 * u * 1cm + red)
    draw.line(..b2, stroke: 3.5 * u * 1cm + blue)
  }
  // 肝轮廓（左下）
  draw.line(..(P(150, 430), P(210, 400), P(265, 440), P(250, 505), P(175, 510), P(145, 475)), close: true, stroke: 1.2pt + ink, smooth: true)
  // 缩肌（右上几条斜线）
  for k in range(3) {
    draw.line(P(432 + k * 12, 132 + k * 4), P(455 + k * 12, 165 + k * 4), stroke: 2pt + ink)
  }
  // ===== 文字标注与引线 =====
  draw.content(P(165, 18), anchor: "center", text(size: 9.5pt)[背主动脉])
  draw.line(P(210, 27), P(330, 82), stroke: 0.8pt + ink)
  draw.content(P(88, 52), anchor: "center", text(size: 9.5pt)[后主静脉])
  draw.line(P(150, 62), P(260, 132), stroke: 0.8pt + ink)
  draw.content(P(40, 155), anchor: "center", text(size: 9.5pt)[通心脏])
  draw.line(P(88, 160), P(115, 195), stroke: 0.8pt + ink)
  draw.content(P(52, 264), anchor: "center", text(size: 9.5pt)[肝门静脉])
  draw.line(P(105, 268), P(122, 320), stroke: 0.8pt + ink)
  draw.content(P(40, 430), anchor: "center", text(size: 9.5pt)[肝脏])
  draw.line(P(80, 435), P(160, 455), stroke: 0.8pt + ink)
  draw.content(P(520, 105), anchor: "center", text(size: 9.5pt)[卵圆窗])
  draw.line(P(514, 112), P(495, 128), stroke: 0.8pt + ink)
  draw.content(P(580, 164), anchor: "center", text(size: 9.5pt)[缩肌])
  draw.line(P(540, 168), P(505, 160), stroke: 0.8pt + ink)
  draw.content(P(590, 235), anchor: "center", text(size: 9.5pt)[鳔壁])
  draw.line(P(560, 242), P(545, 255), stroke: 0.8pt + ink)
  draw.content(P(470, 395), anchor: "center", text(size: 9.5pt)[气腺])
  draw.line(P(420, 395), P(350, 340), stroke: 0.8pt + ink)
  draw.content(P(525, 470), anchor: "center", text(size: 9.5pt)[奇网])
  draw.content(P(525, 490), anchor: "center", text(size: 7.5pt)[（相邻血管分开）])
  draw.line(P(435, 470), P(352, 420), stroke: 0.8pt + ink)
  // 清掉原图左上角残留的小字形
  draw.rect(P(0, 0), P(40, 80), fill: white, stroke: none)
})
