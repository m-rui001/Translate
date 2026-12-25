// ============================================================
//  图：苦味转导（FoN_OER_32-3_Bitter-Taste-Transduction，1281x~620）
//  苦味分子结合 G 蛋白偶联受体（T2R 家族）-> 磷脂酶 C -> IP3 ->
//  内质网钙库释放 Ca2+ 与 Na+ 内流 -> 去极化 -> ATP 释放到传入轴突。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 620 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 味觉细胞（高柱状，顶部有微绒毛凹陷），返回给内部绘制用
#let cell-body() = {
  // 细胞轮廓
  draw.bezier(P(260, 230), P(270, 160), P(262, 190), P(266, 170), stroke: 2.2pt + black)
  draw.bezier(P(270, 160), P(285, 120), P(275, 140), P(280, 128), stroke: 2.2pt + black)
  draw.bezier(P(285, 120), P(295, 100), P(288, 110), P(292, 104), stroke: 2.2pt + black)
  draw.bezier(P(295, 100), P(305, 120), P(298, 108), P(302, 114), stroke: 2.2pt + black)
  draw.bezier(P(305, 120), P(315, 100), P(308, 110), P(312, 104), stroke: 2.2pt + black)
  draw.bezier(P(315, 100), P(325, 120), P(318, 108), P(322, 114), stroke: 2.2pt + black)
  draw.bezier(P(325, 120), P(340, 160), P(330, 140), P(336, 150), stroke: 2.2pt + black)
  draw.bezier(P(340, 160), P(350, 230), P(344, 190), P(348, 210), stroke: 2.2pt + black)
  draw.bezier(P(350, 230), P(360, 400), P(355, 320), P(358, 360), stroke: 2.2pt + black)
  draw.bezier(P(360, 400), P(300, 440), P(345, 420), P(325, 435), stroke: 2.2pt + black)
  draw.bezier(P(300, 440), P(250, 400), P(275, 430), P(260, 418), stroke: 2.2pt + black)
  draw.bezier(P(250, 400), P(260, 230), P(245, 320), P(252, 270), stroke: 2.2pt + black)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 620), fill: white, stroke: none)

  cell-body()

  // ---------- 顶部受体与配体 ----------
  // 受体（绿色锯齿状 G 蛋白偶联受体）
  for i in range(3) {
    let x = 275 + i * 25
    draw.rect(P(x - 6, 110), P(x + 6, 140), fill: rgb("#4aa85a"), stroke: 1.2pt + black, radius: 0.04)
  }
  // 苦味分子（黑色圆）
  draw.circle(P(240, 88), radius: 0.07, fill: black, stroke: 1pt + black)
  ARR(P(250, 92), P(288, 108), stroke: 1.4pt + black, scale: 0.35)
  // G 蛋白（蓝绿色小柱）
  draw.rect(P(300, 125), P(330, 145), fill: rgb("#8ad0c0"), stroke: 1.2pt + black, radius: 0.04)
  // 磷脂酶 C（棕色豆）
  draw.circle(P(255, 210), radius: (12 * u, 18 * u), fill: rgb("#c08040"), stroke: 1.4pt + black)
  ARR(P(300, 150), P(268, 192), stroke: 1.4pt + black, scale: 0.35)
  // IP3（小圆 + 标签）
  draw.circle(P(290, 225), radius: 0.035, fill: rgb("#7a4a8a"), stroke: 1pt + black)
  ARR(P(270, 220), P(284, 224), stroke: 1.2pt + black, scale: 0.3)
  ARR(P(295, 225), P(320, 230), stroke: 1.2pt + black, scale: 0.3)

  // ---------- 钙库（紫色囊泡） ----------
  draw.circle(P(335, 220), radius: (22 * u, 36 * u), fill: rgb("#d8c8e8"), stroke: 1.6pt + black)
  for i in range(6) {
    draw.circle(P(330 + calc.rem(i, 2) * 10, 200 + i * 7), radius: 0.045, fill: rgb("#7a4a8a"), stroke: 1pt + black)
  }
  // Ca2+ 释放
  ARR(P(335, 258), P(335, 290), stroke: 1.4pt + black, scale: 0.35)
  for (x, y) in ((330, 305), (340, 312), (325, 330), (335, 340)) {
    draw.circle(P(x, y), radius: 0.04, fill: rgb("#7a4a8a"), stroke: 0.8pt + black)
  }

  // ---------- Na+ 通道（蓝色，左侧） ----------
  draw.rect(P(248, 290), P(280, 310), fill: rgb("#4a8ad0"), stroke: 1.4pt + black, radius: 0.04)
  draw.circle(P(220, 280), radius: 0.045, fill: rgb("#4a8ad0"), stroke: 1pt + black)
  ARR(P(230, 285), P(262, 298), stroke: 1.4pt + black, scale: 0.35)
  // 膜内 Na+
  for (x, y) in ((295, 320), (305, 335), (290, 350)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#4a8ad0"), stroke: 1pt + black)
  }

  // ---------- 去极化与 ATP 释放 ----------
  T(P(320, 380), [去极化], size: 10pt)
  // 钙激活离子通道（底部两个黄色斜柱）
  draw.rect(P(270, 400), P(284, 430), fill: rgb("#f0d040"), stroke: 1.2pt + black, radius: 0.03)
  draw.rect(P(320, 400), P(334, 430), fill: rgb("#f0d040"), stroke: 1.2pt + black, radius: 0.03)
  // ATP（黄色小点）
  for (x, y) in ((290, 415), (305, 425), (300, 440), (280, 440)) {
    draw.circle(P(x, y), radius: 0.045, fill: rgb("#f0c040"), stroke: 1pt + black)
  }
  T(P(320, 428), [ATP], size: 10pt, anchor: "start")
  // 传入轴突（底部杯状）
  draw.bezier(P(260, 465), P(300, 470), P(275, 462), P(290, 466), stroke: 2pt + black)
  draw.bezier(P(300, 470), P(340, 465), P(315, 476), P(330, 470), stroke: 2pt + black)
  draw.bezier(P(340, 465), P(335, 520), P(342, 495), P(338, 510), stroke: 2pt + black)
  draw.bezier(P(335, 520), P(265, 520), P(305, 530), P(280, 525), stroke: 2pt + black)
  draw.bezier(P(265, 520), P(260, 465), P(258, 495), P(257, 480), stroke: 2pt + black)
  // 释放箭头
  ARR(P(300, 448), P(300, 465), stroke: 1.4pt + black, scale: 0.35)

  // ---------- 标签 ----------
  T(P(120, 95), [苦], size: 12pt, anchor: "start")
  T(P(120, 123), [分子], size: 12pt, anchor: "start")
  draw.line(P(195, 105), P(232, 90), stroke: 1.4pt + black)
  T(P(340, 55), [G 蛋白偶联], size: 12pt, anchor: "start")
  T(P(340, 83), [受体（T2R 家族）], size: 12pt, anchor: "start")
  T(P(210, 205), [磷脂酶 C], size: 11pt, anchor: "end")
  T(P(300, 240), [IP#sub[3]], size: 10pt, anchor: "start")
  T(P(390, 205), [钙], size: 11pt, anchor: "start")
  T(P(390, 233), [储存], size: 11pt, anchor: "start")
  T(P(220, 290), [Na#super[+]], size: 11pt, anchor: "end")
  T(P(352, 300), [Ca#super[2+]], size: 10pt, anchor: "start")
  T(P(240, 355), [钙激活], size: 11pt, anchor: "end")
  T(P(240, 383), [离子通道], size: 11pt, anchor: "end")
  T(P(250, 505), [传入], size: 12pt, anchor: "end")
  T(P(250, 533), [轴突], size: 12pt, anchor: "end")
})
