// xkcd“平面国”四格漫画（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14.8cm, height: 5.2cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 8pt)
#let u = 14.8 / 740
// 火柴人（无臂/有臂）
#let stick(u, cx, cy, r, arms: false, legs: 34) = {
  draw.circle(P(u, cx, cy), radius: r * u, fill: white, stroke: 1.5pt + black)
  ln(u, cx, cy + r, cx, cy + r + 26, stroke: 1.5pt + black)
  if arms {
    ln(u, cx, cy + r + 6, cx - 18, cy + r + 30, stroke: 1.5pt + black)
    ln(u, cx, cy + r + 6, cx + 18, cy + r + 30, stroke: 1.5pt + black)
  }
  ln(u, cx, cy + r + 26, cx - 15, cy + r + 26 + legs, stroke: 1.5pt + black)
  ln(u, cx, cy + r + 26, cx + 15, cy + r + 26 + legs, stroke: 1.5pt + black)
}
#context canvas({
  bg(u, 740, 260)
  // 四个画格
  for (x0, x1) in ((4, 182), (192, 366), (376, 550), (560, 736)) {
    draw.rect(P(u, x0, 4), P(u, x1, 256), fill: none, stroke: 1.5pt + black)
    // 地面线与小石子
    ln(u, x0 + 2, 178, x1 - 2, 178, stroke: 0.9pt + black)
    dot(u, x0 + 42, 190, r: 0.9); dot(u, x0 + 78, 200, r: 0.8); dot(u, x0 + 112, 188, r: 1.0)
  }
  // 第一格
  txt(u, 14, 18, "HEY, A SQUARE.", size: 6.5pt, anchor: "west")
  txt(u, 14, 32, "HOW'S FLATLAND?", size: 6.5pt, anchor: "west")
  txt(u, 100, 34, "STILL FLAT.", size: 6.5pt, anchor: "west")
  txt(u, 100, 48, "WHAT'S UP?", size: 6.5pt, anchor: "west")
  txt(u, 14, 72, "I JUST SPENT AN HOUR", size: 6.5pt, anchor: "west")
  txt(u, 14, 86, "PLAYING A DEMO OF THIS", size: 6.5pt, anchor: "west")
  txt(u, 14, 100, "4D GAME CALLED", size: 6.5pt, anchor: "west")
  txt(u, 14, 114, "MIESAKURE.", size: 6.5pt, anchor: "west")
  stick(u, 86, 148, 16, arms: true, legs: 28)
  // 第二格：4D 叠块与小人
  txt(u, 200, 12, "TRYING TO JUMP FROM", size: 6.5pt, anchor: "west")
  txt(u, 200, 26, "BLOCK TO BLOCK IN", size: 6.5pt, anchor: "west")
  txt(u, 200, 40, "FOUR DIMENSIONS", size: 6.5pt, anchor: "west")
  txt(u, 200, 54, "HURT MY BRAIN.", size: 6.5pt, anchor: "west")
  // 绿色底座块（3D 斜投影）
  draw.line(..((212, 148), (286, 164), (360, 142), (286, 128)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#3FA33F"), stroke: 1.2pt + black)
  draw.line(..((212, 148), (212, 176), (286, 192), (360, 170), (360, 142), (286, 164)).map(p => P(u, p.at(0), p.at(1))), close: true, fill: rgb("#2E7D32"), stroke: 1.2pt + black)
  // 上方堆叠的灰色方块
  for (bx, by, bw, bh, col) in ((250, 100, 34, 44, "#666666"), (284, 72, 34, 44, "#888888"), (282, 102, 30, 42, "#777777"), (316, 96, 32, 42, "#AAAAAA")) {
    draw.rect(P(u, bx, by), P(u, bx + bw, by + bh), fill: rgb(col), stroke: 1.2pt + black)
  }
  // 跳跃的小人
  stick(u, 322, 74, 5, arms: true, legs: 10)
  // 第三格
  txt(u, 384, 10, "SO I APOLOGIZE FOR GIVING", size: 6.5pt, anchor: "west")
  txt(u, 384, 24, "YOU A HARD TIME WHEN YOU", size: 6.5pt, anchor: "west")
  txt(u, 384, 38, "WERE SLOW TO UNDERSTAND 3D", size: 6.5pt, anchor: "west")
  txt(u, 384, 52, "SPACE. I SYMPATHIZE NOW.", size: 6.5pt, anchor: "west")
  txt(u, 470, 96, "IT'S", size: 6.5pt); txt(u, 470, 110, "OKAY.", size: 6.5pt)
  stick(u, 432, 146, 16, arms: true, legs: 28)
  pl(u, ((476, 120), (486, 168)), stroke: 0.9pt + black)
  // 第四格
  txt(u, 568, 10, "ALSO, I APOLOGIZE FOR", size: 6.5pt, anchor: "west")
  txt(u, 568, 24, "DRAWING ARMS, LEGS, AND", size: 6.5pt, anchor: "west")
  txt(u, 568, 38, "EYES ON YOU TO MAKE YOU", size: 6.5pt, anchor: "west")
  txt(u, 568, 52, "LOOK LIKE SPONGEBOB.", size: 6.5pt, anchor: "west")
  txt(u, 568, 66, "THAT WAS OUT OF LINE.", size: 6.5pt, anchor: "west")
  // 巨大圆头与细身体
  draw.circle(P(u, 636, 130), radius: 48 * u, fill: white, stroke: 1.6pt + black)
  ln(u, 628, 176, 618, 244, stroke: 1.5pt + black)
  ln(u, 640, 176, 654, 244, stroke: 1.5pt + black)
  txt(u, 690, 196, "YES, IT", size: 6.5pt); txt(u, 690, 210, "WAS.", size: 6.5pt)
})
