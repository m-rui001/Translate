// ============================================================
//  图：皮质脊髓束（FoN_OER_38-5_Corticospinal-Tract，1281x~700）
//  运动皮层 → 内囊 → 延髓锥体 → 锥体交叉 → 脊髓侧索（皮质脊髓侧束）
//  → 腰髓前角运动神经元。左示人体切面位置（C、B、A）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  let oc = 2.2pt + black
  let pur = rgb("#7a3a9a")
  // ---------- 左：人体轮廓 ----------
  draw.circle(P(250, 80), radius: (32 * u, 36 * u), fill: white, stroke: oc)
  draw.bezier(P(250, 115), P(230, 180), P(240, 140), P(232, 165), stroke: oc)
  draw.bezier(P(230, 180), P(270, 180), P(245, 185), P(262, 183), stroke: oc)
  draw.bezier(P(270, 180), P(250, 115), P(268, 150), P(260, 130), stroke: oc)
  // 双臂
  draw.bezier(P(235, 135), P(180, 220), P(215, 170), P(190, 200), stroke: oc)
  draw.bezier(P(265, 135), P(330, 220), P(290, 170), P(320, 200), stroke: oc)
  // 躯干与双腿
  draw.bezier(P(235, 180), P(210, 300), P(225, 240), P(215, 275), stroke: oc)
  draw.bezier(P(265, 180), P(290, 300), P(275, 240), P(285, 275), stroke: oc)
  draw.bezier(P(215, 300), P(200, 420), P(208, 360), P(202, 400), stroke: oc)
  draw.bezier(P(285, 300), P(300, 420), P(292, 360), P(298, 400), stroke: oc)
  draw.circle(P(190, 435), radius: (22 * u, 8 * u), fill: rgb("#888888"), stroke: oc)
  draw.circle(P(310, 435), radius: (22 * u, 8 * u), fill: rgb("#888888"), stroke: oc)
  // 切面标记 C / B / A
  T(P(290, 50), [C], size: 16pt)
  draw.line(P(235, 80), P(285, 75), stroke: pur)
  T(P(330, 150), [B], size: 16pt)
  draw.line(P(262, 180), P(325, 160), stroke: pur)
  T(P(290, 260), [A], size: 16pt)
  draw.line(P(265, 260), P(310, 265), stroke: pur)
  T(P(120, 370), [运动], size: 13pt, anchor: "end")
  T(P(120, 398), [神经元], size: 13pt, anchor: "end")
  draw.line(P(125, 360), P(195, 420), stroke: 1.8pt + black)

  // ---------- 右：C 运动皮层（冠状） ----------
  T(P(720, 50), [C], size: 18pt, fill: pur)
  draw.circle(P(880, 100), radius: (140 * u, 80 * u), fill: rgb("#e8dcc0"), stroke: oc)
  // 脑回纹理
  for i in range(6) {
    let a = (200 + i * 28) * 1deg
    draw.bezier(P(880 + calc.cos(a) * 120, 100 + calc.sin(a) * 65), P(880 + calc.cos(a + 0.15rad) * 60, 100 + calc.sin(a + 0.15rad) * 30), P(880 + calc.cos(a) * 90, 100 + calc.sin(a) * 50), P(880 + calc.cos(a + 0.1rad) * 70, 100 + calc.sin(a + 0.1rad) * 35), stroke: 1.6pt + rgb("#8a6a3a"))
  }
  draw.line(P(880, 20), P(880, 60), stroke: 2pt + black)
  // 运动皮层（紫色边）
  draw.bezier(P(820, 40), P(860, 28), P(835, 30), P(850, 30), stroke: 6pt + pur)
  // 内囊（斜向白/紫带）
  draw.line(P(860, 100), P(910, 150), stroke: 6pt + rgb("#d0c0e0"))
  draw.line(P(860, 100), P(910, 150), stroke: 1.8pt + pur)
  T(P(690, 130), [内囊], size: 13pt, anchor: "end")
  draw.line(P(695, 135), P(870, 120), stroke: 1.8pt + black)
  T(P(1100, 50), [运动皮层], size: 14pt, fill: pur, anchor: "start")
  draw.line(P(1095, 60), P(880, 35), stroke: pur)

  // ---------- B 延髓吻侧 ----------
  T(P(740, 250), [B], size: 18pt, fill: pur)
  draw.circle(P(880, 270), radius: (90 * u, 60 * u), fill: rgb("#c8c8c8"), stroke: oc)
  draw.bezier(P(830, 270), P(870, 240), P(845, 250), P(860, 245), stroke: 1.8pt + black)
  draw.bezier(P(870, 240), P(930, 240), P(895, 235), P(915, 238), stroke: 1.8pt + black)
  draw.bezier(P(930, 240), P(960, 280), P(950, 250), P(958, 270), stroke: 1.8pt + black)
  draw.bezier(P(960, 280), P(930, 320), P(955, 300), P(945, 315), stroke: 1.8pt + black)
  draw.bezier(P(930, 320), P(830, 320), P(890, 330), P(860, 328), stroke: 1.8pt + black)
  draw.bezier(P(830, 320), P(810, 290), P(820, 310), P(812, 302), stroke: 1.8pt + black)
  draw.bezier(P(810, 290), P(830, 270), P(805, 275), P(815, 270), stroke: 1.8pt + black)
  // 锥体（紫红色）
  draw.circle(P(830, 310), radius: (16 * u, 12 * u), fill: rgb("#d0a0c0"), stroke: 1.6pt + pur)
  T(P(980, 170), [吻侧延髓], size: 14pt, fill: pur, anchor: "start")
  T(P(980, 250), [延髓锥体], size: 13pt, anchor: "start")
  draw.line(P(975, 255), P(845, 310), stroke: 1.8pt + black)

  // ---------- 延髓尾侧（交叉） ----------
  draw.circle(P(860, 400), radius: (80 * u, 55 * u), fill: rgb("#c8c8c8"), stroke: oc)
  draw.bezier(P(815, 400), P(860, 370), P(835, 380), P(850, 372), stroke: 1.8pt + black)
  draw.bezier(P(860, 370), P(910, 370), P(885, 365), P(900, 368), stroke: 1.8pt + black)
  draw.bezier(P(910, 370), P(930, 410), P(925, 385), P(930, 400), stroke: 1.8pt + black)
  draw.bezier(P(930, 410), P(900, 440), P(925, 430), P(912, 440), stroke: 1.8pt + black)
  draw.bezier(P(900, 440), P(815, 440), P(860, 445), P(835, 443), stroke: 1.8pt + black)
  draw.bezier(P(815, 440), P(795, 415), P(805, 432), P(798, 422), stroke: 1.8pt + black)
  draw.bezier(P(795, 415), P(815, 400), P(790, 405), P(800, 400), stroke: 1.8pt + black)
  // 交叉纤维（紫色 X）
  draw.bezier(P(840, 380), P(890, 430), P(865, 405), P(880, 420), stroke: 2.4pt + pur)
  draw.bezier(P(890, 380), P(840, 430), P(865, 405), P(850, 420), stroke: 2.4pt + pur)
  T(P(980, 360), [尾侧延髓], size: 14pt, fill: pur, anchor: "start")
  T(P(980, 388), [(交叉)], size: 14pt, fill: pur, anchor: "start")

  // ---------- A 腰髓 ----------
  T(P(740, 480), [A], size: 18pt, fill: pur)
  draw.circle(P(860, 540), radius: (100 * u, 70 * u), fill: rgb("#c8c8c8"), stroke: oc)
  draw.circle(P(860, 520), radius: (60 * u, 40 * u), fill: rgb("#7fb0dc"), stroke: none)
  draw.circle(P(860, 560), radius: (60 * u, 36 * u), fill: rgb("#7fb0dc"), stroke: none)
  draw.line(P(860, 470), P(860, 505), stroke: 2pt + black)
  draw.line(P(860, 580), P(860, 610), stroke: 2pt + black)
  // 侧束（紫色）
  draw.circle(P(790, 530), radius: (16 * u, 20 * u), fill: rgb("#d0a0e0"), stroke: 1.8pt + pur)
  T(P(980, 470), [腰段脊髓], size: 14pt, fill: pur, anchor: "start")
  T(P(980, 520), [皮质脊髓侧束], size: 13pt, anchor: "start")
  T(P(980, 548), [束], size: 13pt, anchor: "start")
  draw.line(P(975, 525), P(800, 525), stroke: 1.8pt + black)
  // 运动神经元
  draw.circle(P(850, 540), radius: 0.06, fill: rgb("#c0302a"), stroke: 1.4pt + black)
  draw.bezier(P(850, 550), P(780, 590), P(820, 575), P(790, 592), stroke: 2pt + black)
})
