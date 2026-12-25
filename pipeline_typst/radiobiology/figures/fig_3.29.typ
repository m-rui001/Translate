// =====================================================================
// 图 3.29 —— 线粒体电子传递链、ROS 生成、氧化应激与细胞凋亡
// 原图：pipeline_typst/radiobiology/figures/fig_3.29.png（1248×664 px）
// 左侧：呼吸链复合物 I–IV 与 ATP 合酶、电子传递反应及 ROS 级联；
// 右侧：线粒体膜电位变化（Bcl-2↓、Bax↑）、细胞色素 c 释放、
// 氧化应激、ROS 产生，经 APAF1/Caspase 级联导致凋亡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 664 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-purp = rgb(120, 70, 160)
#let c-lightp = rgb(205, 175, 220)
#let c-blue = rgb(60, 90, 140)
#let c-orange = rgb(235, 160, 30)

// 等宽文本标签
#let lab(x, y, t, col: black, size: 8pt, weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: col, weight: weight)[#t], anchor: "center")
}
// 紫色电子圆
#let ecircle(x, y) = {
  draw.circle(P(x, y), radius: 20 * u, fill: c-purp, stroke: rgb(80, 45, 110) + 1pt)
  lab(x, y, [2e⁻], col: white, size: 8pt)
}
// 箭头
#let arrow(x0, y0, x1, y1, col: black, w: 1.6pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 10 * calc.cos(a), y1 + 10 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 664), fill: white, stroke: none)

  // ================= 左框：呼吸链与 ROS =================
  draw.rect(P(8, 8), P(520, 608), fill: white, stroke: 0.8pt + rgb(170, 170, 170))
  draw.line(P(520, 8), P(745, 230), stroke: 0.8pt + rgb(190, 190, 190))
  draw.line(P(520, 608), P(745, 500), stroke: 0.8pt + rgb(190, 190, 190))

  // 磷脂双分子层（两排蓝点 + 尾巴）
  for i in range(32) {
    let x = 24 + i * 14
    draw.circle(P(x, 88), radius: 4.5 * u, fill: rgb(140, 190, 230), stroke: none)
    draw.circle(P(x, 120), radius: 4.5 * u, fill: rgb(140, 190, 230), stroke: none)
    draw.line(P(x, 92), P(x, 103), stroke: 1.2pt + rgb(180, 200, 220))
    draw.line(P(x, 116), P(x, 105), stroke: 1.2pt + rgb(180, 200, 220))
  }
  // 四个呼吸链复合物（圆角竖长方块）
  draw.rect(P(62, 55), P(108, 130), fill: rgb(250, 232, 232), stroke: rgb(220, 160, 160) + 0.8pt, radius: 6pt)
  draw.rect(P(120, 60), P(162, 130), fill: rgb(250, 238, 236), stroke: rgb(220, 160, 160) + 0.8pt, radius: 6pt)
  draw.rect(P(170, 58), P(208, 132), fill: rgb(248, 238, 215), stroke: rgb(210, 180, 120) + 0.8pt, radius: 6pt)
  draw.rect(P(214, 55), P(268, 132), fill: rgb(225, 230, 245), stroke: rgb(150, 170, 210) + 0.8pt, radius: 6pt)
  // ATP 合酶（粉色）
  draw.rect(P(350, 55), P(392, 132), fill: rgb(250, 228, 230), stroke: rgb(220, 160, 160) + 0.8pt, radius: 8pt)
  for (x, t) in ((85, [I]), (141, [II]), (189, [III]), (241, [IV])) {
    lab(x, 28, t, size: 9pt, weight: "bold")
  }
  lab(371, 108, [ATP], size: 8pt)
  lab(371, 123, [合酶], size: 8pt)

  // 2e⁻ 圆圈与传递路径
  ecircle(115, 82)
  ecircle(200, 82)
  arrow(124, 110, 128, 155)
  arrow(436, 86, 466, 86, col: rgb(80, 80, 80), w: 1.2pt)
  // 黑色电子流曲线：从复合物 I/II 流向细胞色素 c 再到 O2
  draw.line(P(240, 82), P(290, 70), P(330, 120), P(355, 210), P(360, 250), stroke: 2pt + black)

  // NADH → NAD+ + 2H+ 与 FADH2 → FAD + 2H+
  lab(102, 162, [NADH], size: 8pt)
  arrow(110, 172, 128, 192, col: rgb(80, 80, 80), w: 1.2pt)
  lab(150, 178, [NAD⁺], size: 8pt)
  lab(152, 195, [+ 2H⁺], size: 8pt)
  lab(180, 162, [FADH₂], size: 8pt)
  arrow(190, 172, 202, 192, col: rgb(80, 80, 80), w: 1.2pt)
  lab(218, 178, [FAD], size: 8pt)
  lab(218, 195, [+ 2H⁺], size: 8pt)

  // ADP → ATP
  draw.rect(P(305, 170), P(350, 200), fill: rgb(235, 235, 235), stroke: rgb(180, 180, 180) + 0.8pt, radius: 5pt)
  lab(327, 185, [ADP], size: 8pt)
  draw.line(P(352, 185), P(392, 175), P(420, 185), P(435, 200), stroke: 1.5pt + rgb(80, 80, 80))
  draw.line(P(435, 200), P(425, 198), stroke: 1.5pt + rgb(80, 80, 80))
  draw.line(P(435, 200), P(429, 190), stroke: 1.5pt + rgb(80, 80, 80))
  draw.rect(P(344, 215), P(388, 245), fill: rgb(220, 235, 220), stroke: rgb(150, 180, 150) + 0.8pt, radius: 5pt)
  lab(366, 230, [ATP], size: 8pt)

  // 反应式框
  draw.rect(P(178, 258), P(478, 294), fill: white, stroke: 1.4pt + c-purp)
  lab(228, 276, [2H⁺ + 1/2O₂ +], size: 9pt)
  draw.circle(P(318, 276), radius: 17 * u, fill: c-purp, stroke: rgb(80, 45, 110) + 1pt)
  lab(318, 276, [2e⁻], col: white, size: 8pt)
  lab(360, 276, [→ H₂O], size: 9pt)

  // ---------- 左下：ROS 级联 ----------
  lab(35, 441, [O₂], size: 8pt)
  arrow(60, 441, 128, 441, col: rgb(60, 60, 60), w: 1.4pt)
  lab(131, 441, [O₂•⁻], col: rgb(150, 80, 160), size: 8pt)
  arrow(158, 441, 238, 441, col: rgb(60, 60, 60), w: 1.4pt)
  lab(192, 420, [Mn-SOD], size: 8pt)
  lab(255, 441, [H₂O₂], col: rgb(200, 60, 70), size: 8pt)
  arrow(282, 441, 405, 441, col: rgb(60, 60, 60), w: 1.4pt)
  lab(330, 420, [GPX], size: 8pt)
  lab(425, 441, [H₂O], size: 8pt)

  // 右侧竖向氧化还原柱
  draw.line(P(420, 330), P(420, 490), stroke: 0.8pt + black)
  draw.line(P(420, 330), P(485, 330), stroke: 0.8pt + black)
  draw.line(P(420, 490), P(485, 490), stroke: 0.8pt + black)
  draw.line(P(485, 490), P(485, 330), stroke: 0.8pt + black)
  lab(452, 350, [H₂O], size: 8pt)
  arrow(452, 360, 452, 405, col: rgb(60, 60, 60), w: 1.2pt)
  lab(436, 385, rotate(-90deg, reflow: true, text(size: 7pt)[CuZn-], ), size: 7pt)
  lab(430, 398, rotate(-90deg, reflow: true, text(size: 7pt)[SOD]), size: 7pt)
  lab(452, 430, [H₂O₂], col: rgb(200, 60, 70), size: 8pt)
  arrow(452, 442, 452, 478, col: rgb(60, 60, 60), w: 1.2pt)
  lab(436, 460, rotate(-90deg, reflow: true, text(size: 7pt)[GPX]), size: 7pt)
  lab(452, 480, [O₂•⁻], col: rgb(150, 80, 160), size: 8pt)
  // 大弧线：O2 → 右侧柱底
  draw.line(P(70, 465), P(120, 500), P(250, 530), P(400, 520), P(452, 492),
    stroke: 0.8pt + rgb(130, 100, 100))
  // 蓝色箭头指向 ROS 框
  draw.line(P(520, 470), P(742, 512), stroke: 2pt + c-blue)
  draw.line(P(742, 512), P(728, 512), stroke: 2pt + c-blue)
  draw.line(P(742, 512), P(733, 521), stroke: 2pt + c-blue)
  draw.line(P(520, 500), P(742, 540), stroke: 2pt + c-blue)
  draw.line(P(742, 540), P(728, 539), stroke: 2pt + c-blue)
  draw.line(P(742, 540), P(733, 549), stroke: 2pt + c-blue)

  // ================= 右侧：线粒体与凋亡 =================
  // 线粒体（卵圆 + 内部嵴）
  draw.circle(P(845, 290), radius: (100 * u, 55 * u), fill: rgb(238, 242, 250), stroke: rgb(80, 90, 120) + 2pt)
  // 内部嵴（波浪折线）
  let cristae = ()
  for i in range(31) {
    let t = i / 30
    let x = 760 + t * 170
    let y = 290 + 26 * calc.sin(t * 6 * calc.pi)
    cristae.push(P(x, y))
  }
  draw.line(..cristae, stroke: 1.8pt + rgb(60, 70, 110))
  draw.circle(P(830, 270), radius: 14 * u, fill: rgb(160, 170, 210), stroke: none)

  // 膜电位文字与 Bcl-2 / Bax
  lab(720, 150, [线粒体], size: 8pt)
  lab(720, 165, [膜], size: 8pt)
  lab(720, 180, [电位], size: 8pt)
  arrow(760, 170, 762, 200, col: black, w: 1.5pt)
  draw.circle(P(835, 130), radius: (38 * u, 18 * u), fill: rgb(190, 220, 245), stroke: none)
  lab(835, 130, [Bcl-2], size: 8pt)
  arrow(875, 130, 900, 130, col: black, w: 1.2pt)
  draw.circle(P(920, 145), radius: (36 * u, 18 * u), fill: c-purp, stroke: none)
  lab(920, 145, [Bax], col: white, size: 8pt)
  arrow(930, 160, 930, 175, col: black, w: 1.2pt)
  // 灰色弧形箭头（膜通透化）
  draw.line(P(780, 210), P(760, 240), P(755, 280), stroke: 3pt + rgb(160, 160, 160))

  // 细胞色素 c 释放（蓝点）
  for i in range(18) {
    let a = i * 40deg
    let r = 65 + 7 * i
    let cx = 860 + r * calc.cos(a) * 1.2
    let cy = 290 + r * calc.sin(a) * 0.5
    draw.circle(P(cx, cy), radius: 4 * u, fill: rgb(40, 80, 170), stroke: none)
  }
  lab(850, 300, [细胞色素 c 释放], col: rgb(40, 80, 170), size: 9pt)
  // 虚线箭头到凋亡
  draw.line(P(1000, 300), P(1090, 300), stroke: (paint: rgb(40, 80, 170), thickness: 1.4pt, dash: "dashed"))
  draw.line(P(1090, 300), P(1078, 294), stroke: 1.4pt + rgb(40, 80, 170))
  draw.line(P(1090, 300), P(1078, 306), stroke: 1.4pt + rgb(40, 80, 170))

  // APAF1 / Caspase 框
  for (i, t) in ([APAF1], [Caspase 9 ↑], [Caspase 3/7 ↑]).enumerate() {
    let y = 320 + i * 45
    draw.rect(P(1010, y), P(1125, y + 26), fill: white, stroke: 1pt + rgb(130, 130, 130), radius: 4pt)
    lab(1068, y + 13, [t], size: 8pt)
  }

  // 凋亡小体（紫色团块）
  for i in range(22) {
    let a = i * 137.5deg
    let r = 8 + 3.2 * calc.sqrt(i)
    let cx = 1190 + r * calc.cos(a) * 1.3
    let cy = 300 + r * calc.sin(a) * 0.8
    draw.circle(P(cx, cy), radius: (10 * u), fill: rgb(120, 80, 140), stroke: none)
  }
  lab(1190, 370, [细胞凋亡], col: c-purp, size: 8pt, weight: "bold")

  // 虚线箭头：线粒体 ↔ 氧化应激框
  for x in (790, 830, 870) {
    draw.line(P(x, 350), P(x, 400), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
    draw.line(P(x, 400), P(x - 4, 392), stroke: 1pt + rgb(120, 120, 120))
    draw.line(P(x, 400), P(x + 4, 392), stroke: 1pt + rgb(120, 120, 120))
  }
  // 蓝色圆角框 Oxidative stress
  draw.rect(P(750, 402), P(905, 440), fill: rgb(190, 225, 245), stroke: none, radius: 10pt)
  lab(828, 421, [氧化应激], size: 10pt, weight: "bold")
  // 虚线跳动箭头
  for x in (790, 828, 868) {
    draw.line(P(x, 445), P(x, 492), stroke: (paint: rgb(120, 120, 120), thickness: 1pt, dash: "dashed"))
    draw.line(P(x, 492), P(x - 4, 484), stroke: 1pt + rgb(120, 120, 120))
    draw.line(P(x, 492), P(x + 4, 484), stroke: 1pt + rgb(120, 120, 120))
  }
  // ROS 框（橙色星形团）
  draw.rect(P(750, 495), P(905, 592), fill: white, stroke: 0.8pt + rgb(150, 150, 150))
  for i in range(7) {
    let cx = 790 + calc.rem(i, 3) * 38
    let cy = 520 + calc.floor(i / 3) * 32
    let pts = ()
    for k in range(16) {
      let a = k * 22.5deg
      let rr = if calc.rem(k, 2) == 0 { 15 } else { 10 }
      pts.push(P(cx + rr * calc.sin(a), cy - rr * calc.cos(a)))
    }
    draw.line(..pts, fill: c-orange, stroke: rgb(200, 130, 20) + 0.5pt, close: true)
  }
  lab(828, 615, [ROS], col: c-orange, size: 10pt, weight: "bold")
  // 辐射标志（黄黑三叶）
  draw.circle(P(855, 640), radius: 16 * u, fill: rgb(245, 205, 40), stroke: 1pt + black)
  draw.circle(P(855, 640), radius: 4 * u, fill: black, stroke: none)
  for a in (0deg, 120deg, 240deg) {
    draw.circle(P(855 + 9 * calc.sin(a), 640 - 9 * calc.cos(a)), radius: 5 * u, fill: black, stroke: none)
  }
  arrow(855, 625, 855, 595, col: c-blue, w: 2pt)
})
