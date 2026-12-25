// xkcd“鸟类与恐龙”漫画（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 14.27cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 8pt)
#let u = 8.0 / 320
#let bird(u, cx, cy, sc: 1.0) = {
  // 简笔鸟：身体椭圆、头、喙、翅膀、尾、腿
  draw.circle(P(u, cx, cy), radius: 18 * sc * u, fill: white, stroke: 2pt + black)
  draw.circle(P(u, cx - 12 * sc, cy - 16 * sc), radius: 10 * sc * u, fill: white, stroke: 2pt + black)
  ln(u, cx - 20 * sc, cy - 18 * sc, cx - 34 * sc, cy - 14 * sc, stroke: 2pt + black)
  pl(u, ((cx + 8 * sc, cy - 8 * sc), (cx + 36 * sc, cy - 28 * sc), (cx + 26 * sc, cy + 4 * sc)), stroke: 2pt + black)
  pl(u, ((cx + 16 * sc, cy + 2 * sc), (cx + 44 * sc, cy + 6 * sc), (cx + 26 * sc, cy + 14 * sc)), stroke: 2pt + black)
  ln(u, cx - 2 * sc, cy + 18 * sc, cx - 6 * sc, cy + 48 * sc, stroke: 2pt + black)
  ln(u, cx + 8 * sc, cy + 18 * sc, cx + 10 * sc, cy + 48 * sc, stroke: 2pt + black)
  ln(u, cx - 12 * sc, cy + 48 * sc, cx - 2 * sc, cy + 48 * sc, stroke: 2pt + black)
  ln(u, cx + 4 * sc, cy + 48 * sc, cx + 14 * sc, cy + 48 * sc, stroke: 2pt + black)
}
#let dino(u, cx, cy, sc: 1.0) = {
  // 简笔恐龙：大身体、长颈、小头、尾巴、腿
  draw.circle(P(u, cx, cy), radius: 52 * sc * u, fill: white, stroke: 2pt + black)
  pl(u, ((cx - 30 * sc, cy - 34 * sc), (cx - 36 * sc, cy - 84 * sc), (cx - 20 * sc, cy - 104 * sc)), stroke: 2pt + black)
  draw.circle(P(u, cx - 16 * sc, cy - 108 * sc), radius: 14 * sc * u, fill: white, stroke: 2pt + black)
  ln(u, cx - 28 * sc, cy - 112 * sc, cx - 40 * sc, cy - 106 * sc, stroke: 2pt + black)
  pl(u, ((cx + 40 * sc, cy - 10 * sc), (cx + 92 * sc, cy - 44 * sc), (cx + 104 * sc, cy - 70 * sc)), stroke: 2pt + black)
  ln(u, cx - 24 * sc, cy + 48 * sc, cx - 30 * sc, cy + 110 * sc, stroke: 2pt + black)
  ln(u, cx + 24 * sc, cy + 48 * sc, cx + 30 * sc, cy + 110 * sc, stroke: 2pt + black)
  ln(u, cx - 42 * sc, cy + 110 * sc, cx - 18 * sc, cy + 110 * sc, stroke: 2pt + black)
  ln(u, cx + 18 * sc, cy + 110 * sc, cx + 42 * sc, cy + 110 * sc, stroke: 2pt + black)
}
#context canvas({
  bg(u, 320, 571)
  txt(u, 160, 30, "THE DINOSAURS WERE", size: 13pt)
  txt(u, 160, 66, "KILLED BY A GIANT", size: 13pt)
  txt(u, 160, 102, "METEOR.", size: 13pt)
  txt(u, 160, 152, "WAIT—YOU'RE", size: 12pt)
  txt(u, 160, 180, "A BIRD.", size: 12pt)
  bird(u, 90, 262, sc: 0.9)
  txt(u, 214, 250, "YES.", size: 12pt, anchor: "west")
  txt(u, 214, 278, "IT'S CALLED", size: 12pt, anchor: "west")
  txt(u, 214, 306, "EVOLUTION.", size: 12pt, anchor: "west")
  dino(u, 155, 392, sc: 0.65)
  txt(u, 160, 532, "OH NO.", size: 13pt)
  // 地面线
  ln(u, 20, 520, 300, 520, stroke: 1.2pt + black)
})
