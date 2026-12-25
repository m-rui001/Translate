// =====================================================================
// 图 3.41 —— 五种调节性细胞死亡通路的分子机制
// 原图：pipeline_typst/radiobiology/figures/fig_3.41.png（1248×934 px）
// (a) 坏死性凋亡（RIPK1→MLKL）；(b) 焦亡（CASP1/11→GSDMD）；
// (c) 铁死亡（Fe、脂质过氧化/抗氧化系统）；(d) NETotic 细胞死亡；
// (e) Methuosis（巨胞饮空泡化）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1248
#set page(width: W * 1cm, height: 934 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-bg = rgb(246, 241, 216)
#let c-oval = rgb(205, 178, 200)
#let c-red = rgb(190, 75, 75)
#let c-blue = rgb(60, 130, 190)

// 面板底色与编号
#let panel(x0, y0, x1, y1, lbl) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: c-bg, stroke: none)
  draw.content(P(x0 + 16, y0 + 18), text(size: 13pt, weight: "bold")[#lbl], anchor: "center")
}
// 淡紫椭圆节点
#let oval(cx, cy, rx, ry, txt, size: 9.5pt) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: c-oval, stroke: none)
  draw.content(P(cx, cy), text(size: size, weight: "bold")[#txt], anchor: "center")
}
// 细线箭头
#let arrow(x0, y0, x1, y1, col: rgb(60, 80, 130), w: 1.4pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 10 * calc.cos(a), y1 + 10 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 934), fill: white, stroke: none)

  // ================= (a) Necroptosis =================
  panel(8, 8, 310, 445, [a])
  // 顶部受体
  for (i, t) in ([DR], [TLR], [病毒], [AR]).enumerate() {
    let x = 70 + i * 65
    draw.content(P(x, 42), rotate(-90deg, reflow: true, text(size: 8.5pt, weight: "bold")[#t]), anchor: "center")
    arrow(x - 12, 55, x - 12, 78)
  }
  // 第一排分子
  oval(65, 118, 26, 30, [RIPK1], size: 7.5pt)
  oval(125, 118, 26, 34, [TICAM1], size: 7pt)
  oval(190, 118, 26, 30, [DAI], size: 7.5pt)
  oval(250, 118, 22, 30, [?], size: 9pt)
  // 汇合箭头到 RIPK1
  arrow(90, 140, 150, 180)
  arrow(125, 155, 155, 185)
  arrow(190, 150, 175, 185)
  arrow(250, 140, 185, 180)
  oval(162, 205, 44, 26, [RIPK1], size: 9pt)
  arrow(162, 232, 162, 265)
  oval(162, 292, 38, 24, [MLKL], size: 9pt)
  arrow(162, 318, 162, 355)
  draw.content(P(162, 378), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[膜破裂], anchor: "center")
  arrow(162, 392, 162, 418)
  draw.content(P(162, 430), text(size: 10pt, fill: c-red, weight: "bold")[坏死性凋亡], anchor: "center")

  // ================= (b) Pyroptosis =================
  panel(320, 8, 622, 445, [b])
  draw.content(P(400, 42), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[PAMP], anchor: "center")
  draw.content(P(400, 58), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[DAMP], anchor: "center")
  draw.content(P(540, 42), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[胞质], anchor: "center")
  draw.content(P(540, 58), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[LPS], anchor: "center")
  arrow(400, 68, 400, 98)
  arrow(540, 68, 540, 98)
  oval(400, 125, 42, 26, [CASP1], size: 9pt)
  oval(540, 125, 44, 26, [CASP11], size: 9pt)
  arrow(420, 150, 468, 190)
  arrow(520, 150, 478, 190)
  // GSDMD 双叶（浅棕）
  draw.circle(P(462, 200), radius: (24 * u, 14 * u), fill: rgb(225, 210, 180), stroke: none)
  draw.circle(P(490, 208), radius: (22 * u, 14 * u), fill: rgb(215, 198, 165), stroke: none)
  draw.content(P(470, 238), text(size: 9pt, fill: rgb(40, 60, 120), weight: "bold")[GSDMD], anchor: "center")
  arrow(470, 250, 470, 282)
  // N 端片段（单叶）
  draw.circle(P(470, 305), radius: (30 * u, 16 * u), fill: rgb(225, 210, 180), stroke: none)
  draw.content(P(470, 345), text(size: 8.5pt, fill: rgb(40, 60, 120), weight: "bold")[N 端], anchor: "center")
  draw.content(P(470, 362), text(size: 8.5pt, fill: rgb(40, 60, 120), weight: "bold")[片段], anchor: "center")
  arrow(470, 375, 470, 395)
  draw.content(P(470, 408), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[膜破裂], anchor: "center")
  draw.content(P(470, 432), text(size: 10pt, fill: c-red, weight: "bold")[焦亡], anchor: "center")

  // ================= (c) Ferroptosis =================
  panel(630, 8, 1240, 425, [c])
  draw.content(P(905, 38), text(size: 10pt, weight: "bold", fill: rgb(40, 60, 120))[Fe], anchor: "center")
  // 分叉线
  draw.line(P(905, 48), P(905, 70), stroke: 1.4pt + rgb(60, 80, 130))
  draw.line(P(775, 70), P(1070, 70), stroke: 1.4pt + rgb(60, 80, 130))
  arrow(775, 70, 775, 98)
  arrow(1070, 70, 1070, 98)
  // 左右标题与楔形箭头
  draw.content(P(775, 112), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[ROS], anchor: "center")
  draw.content(P(775, 126), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[生成], anchor: "center")
  draw.content(P(1070, 112), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[抗氧化], anchor: "center")
  draw.content(P(1070, 126), text(size: 9pt, weight: "bold", fill: rgb(40, 60, 120))[系统], anchor: "center")
  draw.line(P(720, 145), P(860, 155), P(850, 165), P(720, 155), fill: rgb(200, 60, 60), stroke: none, close: true)
  draw.line(P(1030, 145), P(1160, 155), P(1150, 165), P(1030, 155), fill: rgb(90, 170, 90), stroke: none, close: true)
  arrow(775, 170, 775, 195)
  arrow(1070, 170, 1070, 195)
  // 左列节点
  for (i, t) in ([ACSL4], [LPCAT3], [ALOX15]).enumerate() {
    oval(775, 220 + i * 68, 54, 25, [#t], size: 9pt)
    if i < 2 { arrow(775, 246 + i * 68, 775, 264 + i * 68) }
  }
  arrow(775, 385, 775, 418)
  // 右列节点
  for (i, t) in ([SLC7A11], [GPX4], [NFE2L2]).enumerate() {
    oval(1070, 220 + i * 68, 54, 25, [#t], size: 9.5pt)
    if i < 2 { arrow(1070, 246 + i * 68, 1070, 264 + i * 68) }
  }
  // 抑制线 —| 到脂质过氧化
  draw.line(P(1070, 386), P(1070, 425), stroke: 1.4pt + rgb(60, 80, 130))
  draw.line(P(1052, 425), P(1088, 425), stroke: 1.4pt + rgb(60, 80, 130))
  draw.content(P(1015, 452), text(size: 9.5pt, weight: "bold", fill: rgb(40, 60, 120))[脂质过氧化], anchor: "center")
  draw.content(P(1015, 470), text(size: 9.5pt, weight: "bold", fill: rgb(40, 60, 120))[（PLOOH）], anchor: "center")
  arrow(1015, 482, 1015, 512)
  draw.content(P(1015, 530), text(size: 10pt, fill: c-red, weight: "bold")[铁死亡], anchor: "center")

  // ================= (d) Netotic cell death =================
  panel(8, 450, 310, 928, [d])
  draw.content(P(158, 480), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[感染与损伤], anchor: "center")
  arrow(158, 492, 158, 520)
  oval(158, 550, 46, 25, [NADPH], size: 9.5pt)
  arrow(158, 578, 158, 612)
  draw.content(P(158, 632), text(size: 10pt, fill: rgb(40, 60, 120), weight: "bold")[ROS], anchor: "center")
  arrow(158, 646, 158, 678)
  draw.content(P(158, 700), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[组蛋白瓜氨酸化], anchor: "center")
  arrow(158, 715, 158, 748)
  // 中性粒细胞与释放的 NETs
  draw.circle(P(155, 785), radius: 42 * u, fill: rgb(95, 85, 150), stroke: rgb(70, 60, 120) + 1.5pt)
  for (dx, dy) in ((-18, -12), (0, -18), (18, -8), (-10, 10), (12, 12), (0, 0)) {
    draw.circle(P(155 + dx, 785 + dy), radius: 5 * u, fill: rgb(150, 120, 110), stroke: none)
  }
  // 下方网丝与红点
  draw.line(P(140, 835), P(120, 870), stroke: 2pt + rgb(210, 160, 180))
  draw.line(P(155, 838), P(150, 885), stroke: 2pt + rgb(210, 160, 180))
  draw.line(P(170, 835), P(190, 870), stroke: 2pt + rgb(210, 160, 180))
  for (dx, dy) in ((140, 868), (156, 880), (176, 864), (146, 892), (168, 895), (130, 850)) {
    draw.circle(P(dx, dy), radius: 4.5 * u, fill: rgb(220, 120, 110), stroke: none)
  }
  draw.content(P(158, 918), text(size: 10pt, fill: c-red, weight: "bold")[NETosis 细胞死亡], anchor: "center")

  // ================= (e) Methuosis =================
  panel(320, 450, 630, 928, [e])
  draw.content(P(520, 478), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[巨胞饮], anchor: "center")
  arrow(520, 490, 520, 520)
  // Macropinosome
  draw.circle(P(520, 548), radius: 34 * u, fill: rgb(232, 215, 225), stroke: none)
  draw.content(P(575, 540), text(size: 9pt, fill: rgb(40, 60, 120), weight: "bold")[巨胞饮体], anchor: "center")
  arrow(520, 585, 520, 615)
  // 融合中的两个小泡
  draw.circle(P(468, 640), radius: 30 * u, fill: rgb(232, 215, 225), stroke: none)
  draw.circle(P(525, 640), radius: 30 * u, fill: rgb(232, 215, 225), stroke: none)
  draw.line(P(490, 632), P(505, 632), stroke: 1.5pt + rgb(60, 80, 130))
  draw.line(P(505, 632), P(498, 626), stroke: 1.5pt + rgb(60, 80, 130))
  draw.line(P(505, 632), P(498, 638), stroke: 1.5pt + rgb(60, 80, 130))
  draw.line(P(505, 648), P(490, 648), stroke: 1.5pt + rgb(60, 80, 130))
  draw.line(P(490, 648), P(497, 642), stroke: 1.5pt + rgb(60, 80, 130))
  draw.line(P(490, 648), P(497, 654), stroke: 1.5pt + rgb(60, 80, 130))
  arrow(520, 675, 520, 705)
  // VACUOLES 大泡
  draw.circle(P(520, 742), radius: (82 * u, 40 * u), fill: rgb(225, 205, 220), stroke: none)
  draw.content(P(490, 742), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[空泡], anchor: "center")
  // LAMP1 / Rab7 标记
  draw.circle(P(605, 722), radius: 5 * u, fill: rgb(60, 150, 210), stroke: none)
  draw.content(P(620, 722), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[LAMP1], anchor: "mid-west")
  draw.circle(P(607, 748), radius: 5 * u, fill: rgb(150, 190, 140), stroke: none)
  draw.content(P(622, 768), text(size: 9.5pt, fill: rgb(40, 60, 120), weight: "bold")[Rab7], anchor: "mid-west")
  arrow(520, 785, 520, 815)
  // 小泡 + 标记
  draw.circle(P(520, 850), radius: 30 * u, fill: rgb(232, 215, 225), stroke: none)
  draw.circle(P(545, 840), radius: 5 * u, fill: rgb(60, 150, 210), stroke: none)
  draw.circle(P(540, 865), radius: 5 * u, fill: rgb(150, 190, 140), stroke: none)
  arrow(520, 882, 520, 900)
  draw.content(P(520, 918), text(size: 10pt, fill: c-red, weight: "bold")[巨胞饮死亡], anchor: "center")
})
