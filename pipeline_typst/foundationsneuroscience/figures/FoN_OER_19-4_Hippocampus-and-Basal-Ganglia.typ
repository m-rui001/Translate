// ============================================================
//  图：海马与基底神经节（FoN_OER_19-4_Hippocampus-and-Basal-Ganglia，1281x797）
//  大脑冠状切面：海马（紫色）、黑质（深蓝）、丘脑下核（浅蓝）、
//  纹状体（尾状核/壳核/苍白球，蓝色）等结构及标注。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 797 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 797), fill: white, stroke: none)

  brain-coronal(u, y0: 60)

  // 尾状核（蓝色小弧）
  draw.line(..(P(470, 300), P(500, 270), P(560, 280), P(570, 320), P(540, 345), P(490, 330)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  draw.line(..(P(810, 300), P(780, 270), P(720, 280), P(710, 320), P(740, 345), P(790, 330)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  // 壳核（蓝色）
  draw.line(..(P(430, 400), P(480, 370), P(540, 385), P(560, 440), P(530, 490), P(460, 480), P(420, 440)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  draw.line(..(P(850, 400), P(800, 370), P(740, 385), P(720, 440), P(750, 490), P(820, 480), P(860, 440)), close: true, fill: rgb("#2f9fe0"), stroke: 1.2pt + black)
  // 苍白球（浅蓝）
  draw.line(..(P(500, 415), P(540, 395), P(560, 435), P(530, 465), P(500, 450)), close: true, fill: rgb("#7fc4f0"), stroke: 1.1pt + black)
  draw.line(..(P(780, 415), P(740, 395), P(720, 435), P(750, 465), P(780, 450)), close: true, fill: rgb("#7fc4f0"), stroke: 1.1pt + black)
  // 海马（紫色，颞叶内侧卷曲结构）
  draw.bezier(P(370, 520), P(430, 500), P(395, 500), P(440, 500), stroke: 20pt + rgb("#8a5aa8"))
  draw.bezier(P(370, 520), P(400, 550), P(380, 545), P(410, 555), stroke: 14pt + rgb("#6a3a88"))
  draw.bezier(P(370, 520), P(430, 500), P(395, 500), P(440, 500), stroke: 1.2pt + black)
  draw.bezier(P(910, 520), P(850, 500), P(885, 500), P(840, 500), stroke: 20pt + rgb("#8a5aa8"))
  draw.bezier(P(910, 520), P(880, 550), P(900, 545), P(870, 555), stroke: 14pt + rgb("#6a3a88"))
  draw.bezier(P(910, 520), P(850, 500), P(885, 500), P(840, 500), stroke: 1.2pt + black)
  // 黑质（深蓝细带）
  draw.line(P(480, 530), P(580, 545), stroke: 5pt + rgb("#1f4e79"))
  draw.line(P(800, 530), P(700, 545), stroke: 5pt + rgb("#1f4e79"))
  // 丘脑下核（浅蓝，黑质上方）
  draw.line(P(530, 505), P(580, 515), stroke: 5pt + rgb("#5ab0e0"))
  draw.line(P(750, 505), P(700, 515), stroke: 5pt + rgb("#5ab0e0"))
  // 第三脑室与外侧裂
  draw.line(P(300, 455), P(360, 470), stroke: 2.2pt + black)
  draw.line(P(980, 455), P(920, 470), stroke: 2.2pt + black)

  // 右下角小图
  draw.circle(P(1060, 700), radius: (70 * u, 52 * u), fill: rgb("#9a9a9a"), stroke: 1.4pt + black)
  draw.circle(P(1095, 735), radius: 22 * u, fill: rgb("#7a7a7a"), stroke: 1pt + black)
  draw.line(P(1060, 645), P(1060, 765), stroke: (paint: black, thickness: 2pt, dash: (3pt, 3pt)))

  // 标签
  T(P(360, 55), [纵裂], size: 10.5pt)
  ARR(P(420, 70), P(560, 150), stroke: 0.9pt + black, scale: 0.42)
  T(P(840, 100), [胼胝体], size: 10.5pt)
  ARR(P(830, 115), P(700, 220), stroke: 0.9pt + black, scale: 0.42)
  T(P(160, 220), [侧脑室], size: 10.5pt, anchor: "end")
  ARR(P(165, 225), P(500, 300), stroke: 0.9pt + black, scale: 0.42)
  T(P(160, 330), [丘脑], size: 10.5pt, anchor: "end")
  ARR(P(165, 330), P(560, 350), stroke: 0.9pt + black, scale: 0.42)
  T(P(95, 470), [外侧沟], size: 10.5pt, anchor: "end")
  ARR(P(100, 470), P(295, 460), stroke: 0.9pt + black, scale: 0.42)
  T(P(1000, 135), [第三脑室], size: 10.5pt, anchor: "start")
  ARR(P(995, 145), P(648, 320), stroke: 0.9pt + black, scale: 0.42)
  T(P(360, 655), [海马], size: 10.5pt)
  ARR(P(420, 640), P(410, 560), stroke: 0.9pt + black, scale: 0.42)
  T(P(500, 690), [黑质], size: 10.5pt)
  ARR(P(560, 675), P(540, 555), stroke: 0.9pt + black, scale: 0.42)
  T(P(760, 720), [底丘脑核], size: 10.5pt)
  ARR(P(760, 705), P(730, 555), stroke: 0.9pt + black, scale: 0.42)
  // 右侧纹状体框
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
