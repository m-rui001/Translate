// xkcd“特征向量”三格漫画（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14cm, height: 7.5cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 8pt)
#let u = 14.0 / 674
// 火柴人
#let stick(u, cx, cy, r, arms: false) = {
  draw.circle(P(u, cx, cy), radius: r * u, fill: white, stroke: 1.5pt + black)
  ln(u, cx, cy + r, cx, cy + r + 30, stroke: 1.5pt + black)
  if arms {
    ln(u, cx, cy + r + 10, cx - 26, cy + r + 30, stroke: 1.5pt + black)
    ln(u, cx, cy + r + 10, cx + 22, cy + r + 4, stroke: 1.5pt + black)
  }
  ln(u, cx, cy + r + 30, cx - 18, cy + r + 58, stroke: 1.5pt + black)
  ln(u, cx, cy + r + 30, cx + 16, cy + r + 58, stroke: 1.5pt + black)
}
#context canvas({
  bg(u, 674, 361)
  // 画格
  draw.rect(P(u, 60, 8), P(u, 306, 354), fill: none, stroke: 1.5pt + black)
  draw.rect(P(u, 316, 8), P(u, 562, 354), fill: none, stroke: 1.5pt + black)
  draw.rect(P(u, 572, 8), P(u, 668, 354), fill: none, stroke: 1.5pt + black)
  // 第一格：两人对话
  txt(u, 70, 30, "WHAT'S YOUR FAVORITE", size: 8.5pt, anchor: "west")
  txt(u, 70, 50, "EIGENVECTOR?", size: 8.5pt, anchor: "west")
  txt(u, 210, 80, "THE ONE", size: 8pt, anchor: "west")
  stick(u, 118, 140, 20, arms: true)
  stick(u, 252, 140, 20, arms: true)
  // 第二格：说话人与符号
  txt(u, 326, 30, "I LIKE", size: 8.5pt, anchor: "west")
  txt(u, 326, 58, "THE EIGENVECTOR", size: 8.5pt, anchor: "west")
  txt(u, 326, 100, "FOR THE EIGENVALUE", size: 8.5pt, anchor: "west")
  txt(u, 484, 92, "1,", size: 10pt, anchor: "west")
  stick(u, 402, 160, 22, arms: true)
  // 第三格：躺床上的人
  txt(u, 582, 42, "I LIKE", size: 7.5pt, anchor: "west")
  txt(u, 582, 60, "THE ONE", size: 7.5pt, anchor: "west")
  txt(u, 582, 78, "THAT IS", size: 7.5pt, anchor: "west")
  txt(u, 582, 96, "ITS OWN", size: 7.5pt, anchor: "west")
  txt(u, 582, 114, "INVERSE.", size: 7.5pt, anchor: "west")
  // 床与趴着的人
  draw.rect(P(u, 580, 268), P(u, 668, 278), fill: white, stroke: 1.5pt + black)
  draw.rect(P(u, 580, 278), P(u, 668, 292), fill: white, stroke: 1.5pt + black)
  draw.circle(P(u, 616, 246), radius: 12 * u, fill: white, stroke: 1.5pt + black)
  ln(u, 616, 258, 640, 266, stroke: 1.5pt + black)
  ln(u, 640, 266, 660, 250, stroke: 1.5pt + black)
  ln(u, 640, 266, 662, 274, stroke: 1.5pt + black)
})
