// ============================================================
//  图：来自面部的痛觉通路（FoN_OER_27-6_Pain-Pathway-from-Face，1281x~780）
//  左：头面部侧面与三叉神经；中：三叉神经节、脑桥（B）与延髓尾端
//  三叉神经脊束核（A）；右：丘脑腹后内侧核与躯体感觉皮层（C）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 780 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let rcol = rgb("#c02a2a")
#let blu = rgb("#3f6fa8")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 780), fill: white, stroke: none)

  // ---------- 左：头面部侧面 ----------
  let oc = 1.8pt + black
  draw.bezier(P(230, 80), P(320, 70), P(260, 65), P(300, 65), stroke: oc)
  draw.bezier(P(320, 70), P(370, 120), P(350, 90), P(365, 105), stroke: oc)
  draw.bezier(P(370, 120), P(380, 220), P(380, 170), P(380, 200), stroke: oc)
  draw.bezier(P(380, 220), P(340, 260), P(370, 240), P(355, 255), stroke: oc)
  draw.bezier(P(340, 260), P(290, 290), P(320, 275), P(305, 285), stroke: oc)
  draw.bezier(P(290, 290), P(240, 310), P(270, 305), P(250, 310), stroke: oc)
  draw.bezier(P(230, 80), P(190, 130), P(210, 100), P(195, 115), stroke: oc)
  draw.bezier(P(190, 130), P(165, 175), P(180, 155), P(170, 170), stroke: oc)
  draw.bezier(P(165, 175), P(185, 195), P(170, 185), P(180, 190), stroke: oc)
  draw.bezier(P(185, 195), P(205, 215), P(195, 205), P(200, 210), stroke: oc)
  draw.bezier(P(230, 290), P(255, 340), P(240, 320), P(250, 335), stroke: oc)
  draw.line(P(270, 290), P(270, 400), stroke: oc)
  draw.line(P(360, 250), P(370, 400), stroke: oc)
  // 脑与脑干
  draw.circle(P(290, 130), radius: (68 * u, 50 * u), fill: rgb("#d8d8d8"), stroke: 1.4pt + black)
  draw.line(..(P(320, 180), P(345, 210), P(340, 330), P(320, 370), P(305, 360), P(310, 270), P(305, 210)), close: true, fill: rgb("#c9c9c9"), stroke: 1.4pt + black)
  // 三叉神经节与分支
  draw.circle(P(240, 280), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.bezier(P(240, 280), P(200, 230), P(220, 255), P(205, 240), stroke: 2pt + blu)
  draw.bezier(P(240, 280), P(205, 290), P(225, 285), P(210, 288), stroke: 2pt + blu)
  draw.bezier(P(240, 280), P(215, 330), P(230, 305), P(220, 320), stroke: 2pt + blu)
  draw.bezier(P(240, 280), P(310, 270), P(270, 275), P(295, 270), stroke: 2.4pt + blu)
  T(P(100, 285), [三叉], size: 10.5pt, anchor: "end")
  T(P(100, 310), [神经节], size: 10.5pt, anchor: "end")
  ARR(P(105, 295), P(232, 280), stroke: 0.9pt + black, scale: 0.4)
  T(P(150, 410), [伤害感受器], size: 10.5pt)
  T(P(150, 438), [纤维], size: 10.5pt)
  ARR(P(200, 400), P(235, 295), stroke: 0.9pt + black, scale: 0.4)
  T(P(230, 480), [三叉神经], size: 10.5pt)
  T(P(230, 508), [CN V], size: 10.5pt)
  ARR(P(290, 470), P(300, 380), stroke: 0.9pt + black, scale: 0.4)
  T(P(60, 220), [A], size: 11pt, weight: "bold")
  T(P(205, 50), [B], size: 11pt, weight: "bold")
  T(P(395, 55), [C], size: 11pt, weight: "bold")

  // ---------- 中：脑干切面 ----------
  // A：延髓尾端（三叉神经脊束核蓝色）
  draw.circle(P(560, 520), radius: (125 * u, 95 * u), fill: rgb("#b9b9b9"), stroke: 2pt + black)
  draw.circle(P(540, 500), radius: (46 * u, 26 * u), fill: blu, stroke: 1.4pt + black)
  // 三叉神经根进入
  draw.bezier(P(420, 480), P(520, 500), P(470, 490), P(500, 498), stroke: 2.6pt + blu)
  draw.circle(P(470, 475), radius: 0.12, fill: rcol, stroke: 1pt + black)
  T(P(330, 520), [三叉], size: 10.5pt, anchor: "end")
  T(P(330, 548), [神经节], size: 10.5pt, anchor: "end")
  T(P(300, 500), [脊髓], size: 10.5pt, anchor: "end")
  T(P(300, 528), [三叉], size: 10.5pt, anchor: "end")
  T(P(300, 556), [核团], size: 10.5pt, anchor: "end")
  ARR(P(305, 520), P(505, 498), stroke: 0.9pt + black, scale: 0.4)
  T(P(600, 590), [A], size: 12pt, weight: "bold")
  T(P(640, 578), [尾侧延髓], size: 10.5pt, anchor: "start")
  // 上行纤维
  draw.bezier(P(560, 475), P(650, 420), P(600, 445), P(630, 425), stroke: 2.6pt + blu)
  draw.bezier(P(650, 420), P(700, 320), P(680, 370), P(695, 340), stroke: 2.6pt + blu)
  // B：脑桥（三叉神经核蓝色）
  draw.circle(P(720, 300), radius: (140 * u, 105 * u), fill: rgb("#c9c9c9"), stroke: 2pt + black)
  draw.circle(P(690, 300), radius: (36 * u, 20 * u), fill: blu, stroke: 1.4pt + black)
  draw.line(..(P(720, 250), P(680, 230), P(710, 270), P(700, 240)), close: true, fill: white, stroke: 1.5pt + black)
  T(P(800, 360), [B], size: 12pt, weight: "bold")
  T(P(840, 350), [脑桥], size: 10.5pt, anchor: "start")
  ARR(P(835, 360), P(790, 340), stroke: 0.9pt + black, scale: 0.4)

  // ---------- 右：丘脑与皮层 ----------
  draw.circle(P(1000, 160), radius: (140 * u, 110 * u), fill: rgb("#e6d2b8"), stroke: 2pt + black)
  for i in range(9) {
    let a = i * 40deg
    let x0 = 1000 + calc.cos(a) * 120
    let y0 = 160 + calc.sin(a) * 92
    let x1 = 1000 + calc.cos(a + 0.3rad) * 88
    let y1 = 160 + calc.sin(a + 0.3rad) * 66
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 8, (y0 + y1) / 2 - 8), P((x0 + x1) / 2 - 8, (y0 + y1) / 2 + 8), P(x1, y1), stroke: 1.2pt + black)
  }
  draw.circle(P(880, 290), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.circle(P(1090, 200), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.line(P(880, 290), P(1090, 200), stroke: 2pt + black)
  T(P(1150, 140), [躯体感觉皮层], size: 10.5pt, anchor: "end")
  ARR(P(1145, 150), P(1100, 195), stroke: 0.9pt + black, scale: 0.4)
  T(P(1150, 250), [腹后内侧], size: 10.5pt, anchor: "end")
  T(P(1150, 278), [丘脑核团], size: 10.5pt, anchor: "end")
  ARR(P(1145, 250), P(895, 288), stroke: 0.9pt + black, scale: 0.4)
  T(P(1120, 330), [C], size: 12pt, weight: "bold")
})
