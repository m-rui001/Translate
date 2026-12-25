// ============================================================
//  图：下丘脑 CRH 释放与垂体门脉系统（CRHAndACTHRelease-1024x626）
//  原图 1024x626：下丘脑室旁核神经分泌细胞释放 CRH，
//  经垂体门脉循环到达腺垂体，刺激内分泌细胞释放 ACTH。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 626 / 1024 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1024
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1024, 626), fill: white, stroke: none)

  // ---------- 下丘脑轮廓（淡米色波浪组织带） ----------
  draw.bezier(P(60, 40), P(360, 20), P(170, 30), P(260, 25), stroke: 1.2pt + rgb("#e8c9c0"))
  draw.bezier(P(360, 20), P(660, 45), P(450, 28), P(560, 40), stroke: 1.2pt + rgb("#e8c9c0"))
  draw.bezier(P(80, 170), P(150, 250), P(100, 205), P(130, 235), stroke: 1.4pt + DGRAY)
  draw.bezier(P(150, 250), P(260, 230), P(195, 245), P(230, 238), stroke: 1.4pt + DGRAY)
  draw.bezier(P(260, 230), P(345, 120), P(300, 185), P(325, 150), stroke: 1.4pt + DGRAY)

  // ---------- 室旁核神经分泌细胞（紫色星形胞体） ----------
  for i in range(4) {
    let cx = 470 + i * 34
    let cy = 62 + (calc.rem(i, 2)) * 8
    draw.circle(P(cx, cy), radius: 0.20, fill: if i == 3 { rgb("#f0e4f5") } else { LPURPLE }, stroke: 1pt + PURPLE)
    // 树突状小分支
    for a in (20deg, 90deg, 160deg, 230deg, 300deg) {
      draw.line(P(cx, cy), P(cx + 18 * calc.cos(a), cy + 18 * calc.sin(a)), stroke: 0.8pt + PURPLE)
    }
  }

  // ---------- 神经分泌细胞轴突束下行至正中隆起 ----------
  for i in range(4) {
    let x0 = 470 + i * 34
    draw.bezier(P(x0, 80), P(500 + i * 16, 150), P(x0, 110), P(485 + i * 20, 130), stroke: 1.1pt + PURPLE)
    draw.bezier(P(500 + i * 16, 150), P(505 + i * 14, 250), P(505 + i * 14, 200), P(506 + i * 13, 225), stroke: 1.1pt + PURPLE)
  }
  // 正中隆起处 CRH 末梢（红色）
  for i in range(4) {
    draw.line(P(500 + i * 14, 250), P(492 + i * 16, 282 + (calc.rem(i, 2)) * 8), stroke: 1.6pt + DRED)
  }

  // ---------- 垂体门脉循环（紫色/红色毛细血管网） ----------
  draw.bezier(P(505, 290), P(560, 300), P(520, 300), P(545, 315), stroke: 1.2pt + PURPLE)
  draw.bezier(P(560, 300), P(590, 360), P(575, 320), P(585, 340), stroke: 1.2pt + PURPLE)
  draw.bezier(P(505, 300), P(540, 340), P(515, 320), P(530, 335), stroke: 1.2pt + PURPLE)
  draw.bezier(P(540, 340), P(555, 390), P(548, 360), P(552, 378), stroke: 1.2pt + PURPLE)
  draw.bezier(P(590, 360), P(545, 400), P(570, 385), P(555, 400), stroke: 1.2pt + PURPLE)
  draw.bezier(P(545, 400), P(520, 380), P(535, 395), P(525, 392), stroke: 1.1pt + PURPLE)
  // 红色释放箭头（CRH 释放）
  draw.line(P(350, 285), P(420, 290), stroke: 3pt + DRED)
  draw.line(P(420, 290), P(470, 296), stroke: 1.4pt + DRED)

  // ---------- 腺垂体轮廓与内分泌细胞 ----------
  draw.bezier(P(415, 432), P(410, 520), P(405, 470), P(402, 500), stroke: 1.2pt + DGRAY)
  draw.bezier(P(410, 520), P(470, 560), P(435, 548), P(455, 560), stroke: 1.2pt + DGRAY)
  draw.bezier(P(470, 560), P(580, 545), P(520, 565), P(555, 558), stroke: 1.2pt + DGRAY)
  draw.bezier(P(580, 545), P(600, 450), P(598, 505), P(602, 475), stroke: 1.2pt + DGRAY)
  draw.bezier(P(600, 450), P(520, 420), P(575, 430), P(548, 424), stroke: 1.2pt + DGRAY)
  draw.bezier(P(520, 420), P(415, 432), P(470, 418), P(440, 424), stroke: 1.2pt + DGRAY)

  // 蓝色毛细血管网
  for i in range(6) {
    let x = 440 + i * 24
    draw.bezier(P(x, 425), P(x + 18, 475), P(x + 6, 450), P(x + 16, 465), stroke: 1.2pt + BLUE)
    draw.bezier(P(x + 18, 475), P(x + 2, 520 + (calc.rem(i, 3)) * 8), P(x + 12, 500), P(x + 6, 512), stroke: 1.2pt + BLUE)
    draw.bezier(P(x + 2, 520), P(x + 26, 550), P(x + 10, 538), P(x + 20, 548), stroke: 1.2pt + BLUE)
  }
  draw.bezier(P(470, 555), P(420, 610), P(450, 585), P(430, 600), stroke: 1.6pt + DRED)
  draw.bezier(P(430, 600), P(400, 626), P(415, 615), P(405, 622), stroke: 1.2pt + BLUE)

  // 绿色内分泌细胞
  for i in range(9) {
    let cx = 450 + (calc.rem(i, 5)) * 26 + (calc.quo(i, 5)) * 12
    let cy = 480 + (calc.quo(i, 5)) * 55 + (calc.rem(i, 3)) * 14
    draw.circle(P(cx, cy), radius: 0.10, fill: LGREEN, stroke: 1pt + GREEN)
  }

  // ---------- 标签与引线 ----------
  T(P(512, 34), [下丘脑], size: 11pt, fill: DRED)
  T(P(220, 105), [小细胞神经分泌细胞], size: 8.5pt, anchor: "center")
  ARR(P(380, 118), P(462, 118), stroke: 1.3pt + black)
  T(P(280, 360), [释放促肾上腺皮质激素释放激素（CRH）], size: 8.5pt, anchor: "end")
  ARR(P(288, 350), P(430, 330), stroke: 0.9pt + black, scale: 0.5)

  T(P(800, 300), [垂体门脉\ 循环], size: 8.5pt, anchor: "start")
  ARR(P(790, 345), P(615, 392), stroke: 1pt + black, scale: 0.5)

  T(P(250, 505), [垂体前叶], size: 10.5pt, anchor: "end")
  ARR(P(260, 515), P(420, 548), stroke: 1.2pt + black, scale: 0.6)

  T(P(345, 690), [内分泌细胞], size: 8.5pt, anchor: "end")
  ARR(P(352, 688), P(432, 672), stroke: 0.9pt + black, scale: 0.45)
  ARR(P(352, 700), P(446, 742), stroke: 0.9pt + black, scale: 0.45)

  T(P(310, 890), [释放促肾上腺皮质激素（ACTH）], size: 8.5pt, anchor: "end")
  ARR(P(320, 870), P(442, 822), stroke: 0.9pt + black, scale: 0.45)
})
