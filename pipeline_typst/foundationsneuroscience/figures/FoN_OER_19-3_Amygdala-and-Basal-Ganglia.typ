// ============================================================
//  图：杏仁核与基底神经节（FoN_OER_19-3_Amygdala-and-Basal-Ganglia，1281x795）
//  大脑冠状切面：蓝色为纹状体（尾状核、壳核）与苍白球，
//  黄色为杏仁核；标注侧脑室、第三脑室、外侧裂、胼胝体、视交叉等。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 795 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 795), fill: white, stroke: none)

  brain-coronal(u, y0: 60)

  // ---------- 基底神经节（蓝色） ----------
  // 尾状核（靠近侧脑室，左右各一，弧形）
  draw.line(..(P(470, 300), P(500, 270), P(560, 280), P(570, 320), P(540, 345), P(490, 330)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  draw.line(..(P(810, 300), P(780, 270), P(720, 280), P(710, 320), P(740, 345), P(790, 330)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  // 壳核（外侧大块）
  draw.line(..(P(430, 400), P(480, 370), P(540, 385), P(560, 440), P(530, 490), P(460, 480), P(420, 440)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  draw.line(..(P(850, 400), P(800, 370), P(740, 385), P(720, 440), P(750, 490), P(820, 480), P(860, 440)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  // 苍白球（内侧小三角）
  draw.line(..(P(500, 415), P(540, 395), P(560, 435), P(530, 465), P(500, 450)), close: true, fill: rgb("#7fc4f0"), stroke: 1.1pt + black)
  draw.line(..(P(780, 415), P(740, 395), P(720, 435), P(750, 465), P(780, 450)), close: true, fill: rgb("#7fc4f0"), stroke: 1.1pt + black)
  // 杏仁核（黄色，颞叶深部）
  draw.line(..(P(440, 560), P(490, 535), P(540, 555), P(530, 600), P(470, 610)), close: true, fill: rgb("#f2c94c"), stroke: 1.2pt + black)
  draw.line(..(P(840, 560), P(790, 535), P(740, 555), P(750, 600), P(810, 610)), close: true, fill: rgb("#f2c94c"), stroke: 1.2pt + black)
  // 视交叉（中央下方）
  draw.rect(P(615, 620), P(665, 642), fill: rgb("#f4efe6"), stroke: 1.2pt + black)
  // 外侧裂（两侧黑线）
  draw.line(P(300, 455), P(360, 470), stroke: 2.2pt + black)
  draw.line(P(980, 455), P(920, 470), stroke: 2.2pt + black)

  // ---------- 右下角小图：脑侧面 + 虚线切面 ----------
  draw.circle(P(1060, 700), radius: (70 * u, 52 * u), fill: rgb("#9a9a9a"), stroke: 1.4pt + black)
  draw.circle(P(1095, 735), radius: 22 * u, fill: rgb("#7a7a7a"), stroke: 1pt + black)
  draw.line(P(1060, 645), P(1060, 765), stroke: (paint: black, thickness: 2pt, dash: (3pt, 3pt)))

  // ---------- 标签 ----------
  T(P(360, 55), [纵裂], size: 10.5pt)
  ARR(P(420, 70), P(560, 150), stroke: 0.9pt + black, scale: 0.42)
  T(P(850, 95), [胼胝体], size: 10.5pt)
  ARR(P(840, 110), P(700, 220), stroke: 0.9pt + black, scale: 0.42)
  T(P(165, 220), [侧脑室], size: 10.5pt, anchor: "end")
  ARR(P(170, 225), P(500, 300), stroke: 0.9pt + black, scale: 0.42)
  T(P(120, 360), [第三脑室], size: 10.5pt, anchor: "end")
  ARR(P(125, 360), P(600, 400), stroke: 0.9pt + black, scale: 0.42)
  T(P(95, 470), [外侧沟], size: 10.5pt, anchor: "end")
  ARR(P(100, 470), P(295, 460), stroke: 0.9pt + black, scale: 0.42)
  T(P(250, 690), [杏仁核], size: 10.5pt)
  ARR(P(300, 675), P(470, 590), stroke: 0.9pt + black, scale: 0.42)
  T(P(620, 700), [视交叉], size: 10.5pt)
  ARR(P(640, 685), P(640, 648), stroke: 0.9pt + black, scale: 0.42)

  // 右侧纹状体分组框
  draw.rect(P(1010, 300), P(1140, 470), fill: white, stroke: 1.2pt + black)
  draw.line(P(970, 290), P(1140, 290), stroke: 1.2pt + black)
  T(P(1050, 275), [纹状体], size: 10pt)
  T(P(1030, 355), [尾状核], size: 10pt, anchor: "start")
  T(P(1030, 395), [壳核], size: 10pt, anchor: "start")
  draw.line(P(1010, 345), P(1140, 345), stroke: 0.8pt + black)
  draw.line(P(1010, 385), P(1140, 385), stroke: 0.8pt + black)
  T(P(900, 455), [苍白球], size: 10pt, anchor: "end")
  ARR(P(905, 440), P(770, 435), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(905, 500), P(1010, 425), stroke: 0.9pt + black, scale: 0.42)
  ARR(P(905, 470), P(560, 435), stroke: 0.9pt + black, scale: 0.42)
})
