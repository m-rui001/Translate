// =====================================================================
// 图 5.19 —— 锁相放大器（Lock-in Amplifier）测量系统框图与信号流向
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_19.png（1118×848 px）
// 上方：功率放大器 → 换能器（N/S 磁极、线圈）→ 热电偶 → 数字万用表 → IEEE-488；
// 右侧：前置放大器 → 高通滤波器 → 混频器（Δφ、VCO）→ 低通 → 积分器 → 误差信号；
// 下方：频率计数器、双通道示波器。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1118
#let Hp = 848
#let Wc = 14
#let u = Wc / Wp * 1cm
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let st = 1.5pt + ink
#let thin = 1.1pt + ink

#let box(x0, y0, x1, y1, body, sz: 10pt) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: st, fill: white)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: sz)[#body])
}
#let arrow(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: thin, mark: (end: "stealth", scale: 0.6))
#let line(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: thin)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ================= 顶部仪表 =================
  box(460, 8, 690, 68, text(size: 11pt)[数字万用表])
  // IEEE-488 总线箭头（向左）
  draw.line(..(P(368, 18), P(430, 18), P(430, 10), P(392, 30), P(430, 50), P(430, 42), P(368, 42)), close: true, fill: white, stroke: thin)
  draw.content(P(410, 30), anchor: "center", text(size: 8pt)[IEEE-488])

  // 热电偶与引线
  draw.rect(P(548, 128), P(570, 145), stroke: thin, fill: white)
  arrow(559, 128, 559, 68)
  draw.content(P(562, 112), anchor: "west", text(size: 9pt)[热敏电阻])
  draw.line(P(559, 128), P(530, 120), stroke: thin, mark: (end: "stealth", scale: 0.55))

  // ================= 功率放大器（三角形） =================
  draw.line(..(P(155, 105), P(295, 175), P(155, 245)), close: true, fill: white, stroke: st)
  draw.content(P(205, 168), anchor: "center", text(size: 10.5pt)[功率 #linebreak() 放大器])
  // 输入: VCO 正弦输出 → 功放
  draw.line(P(50, 392), P(50, 175), P(100, 175), stroke: thin)
  arrow(100, 175, 155, 175)
  draw.content(P(38, 330), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[正弦输出]))

  // ================= 换能器（杆 + 线圈 + 磁极） =================
  // 杆
  draw.line(P(322, 160), P(815, 160), stroke: st)
  draw.line(P(322, 208), P(815, 208), stroke: st)
  draw.line(..(P(322, 160), P(310, 170), P(310, 198), P(322, 208)), stroke: st, smooth: true)
  draw.line(..(P(815, 160), P(830, 168), P(830, 200), P(815, 208)), stroke: st, smooth: true)
  // 功放输出 → 杆左端
  draw.line(P(295, 175), P(322, 175), stroke: thin, mark: (end: "stealth", scale: 0.6))
  // 两侧磁极与线圈
  for cx in (395, 755) {
    // 上磁极 N（梯形）
    draw.line(..(P(cx - 30, 105), P(cx + 30, 105), P(cx + 22, 132), P(cx - 22, 132)), close: true, fill: white, stroke: st)
    draw.content(P(cx, 119), anchor: "center", text(size: 11pt, weight: "bold")[N])
    // 下磁极 S
    draw.line(..(P(cx - 22, 210), P(cx + 22, 210), P(cx + 30, 238), P(cx - 30, 238)), close: true, fill: white, stroke: st)
    draw.content(P(cx, 225), anchor: "center", text(size: 11pt, weight: "bold")[S])
    // 线圈：竖直小线段排列在杆上下
    for k in range(0, 9) {
      let xx = cx - 32 + k * 8
      draw.line(P(xx, 132), P(xx, 160), stroke: 0.9pt + ink)
      draw.line(P(xx, 208), P(xx, 210), stroke: 0.9pt + ink)
    }
  }
  // 杆右端 → 前置放大器
  arrow(830, 175, 885, 175)

  // ================= 前置放大器 =================
  box(885, 105, 1055, 260, "")
  draw.content(P(970, 118), anchor: "center", text(size: 10pt)[前置放大器])
  // 运放符号
  draw.line(..(P(905, 165), P(965, 192), P(905, 212)), close: true, fill: white, stroke: thin)
  draw.line(P(895, 180), P(905, 180), stroke: thin)
  draw.line(P(895, 200), P(905, 200), stroke: thin)
  draw.line(P(895, 190), P(895, 205), stroke: thin)
  draw.line(P(965, 192), P(995, 192), stroke: thin)
  // 反馈电阻（折线）
  draw.line(P(925, 180), P(925, 155), P(975, 155), P(980, 148), P(985, 162), P(990, 148), P(995, 162), P(1000, 155), P(1010, 155), P(1010, 192), stroke: thin)
  draw.content(P(938, 208), anchor: "center", text(size: 9pt)[+])
  draw.content(P(938, 176), anchor: "center", text(size: 9pt)[−])

  // 前置输出沿最右侧下行
  draw.line(P(1010, 192), P(1088, 192), P(1088, 420), stroke: thin)
  // → 高通滤波器（右进）
  arrow(1088, 420, 1055, 420)

  // ================= 高通 / 低通 / 积分器 / 混频器 =================
  // 虚线锁相框
  draw.rect(P(455, 270), P(800, 660), stroke: (paint: ink, thickness: 1.3pt, dash: (6pt, 4pt)), fill: none)
  draw.content(P(625, 300), anchor: "center", text(size: 10.5pt)[锁相放大器])

  // 高通滤波器
  box(885, 345, 1055, 490, "")
  draw.content(P(970, 362), anchor: "center", text(size: 10pt)[高通 #linebreak() 滤波器])
  draw.line(P(925, 465), P(1000, 465), stroke: 1.2pt + ink)
  draw.line(P(925, 465), P(945, 420), P(1000, 420), stroke: 1.2pt + ink)

  // 混频器（圆圈内 ×）
  draw.circle(P(735, 410), radius: 44 * u, stroke: st, fill: white)
  draw.line(P(720, 395), P(750, 425), stroke: st)
  draw.line(P(720, 425), P(750, 395), stroke: st)
  draw.content(P(735, 362), anchor: "center", text(size: 10pt)[混频器])
  // HPF → Mixer
  draw.line(P(885, 420), P(779, 420), stroke: thin, mark: (end: "stealth", scale: 0.6))

  // 低通滤波器
  box(500, 345, 620, 490, "")
  draw.content(P(560, 372), anchor: "center", text(size: 10pt)[低通 #linebreak() 滤波器])
  draw.line(P(520, 465), P(560, 465), P(580, 430), P(600, 430), stroke: 1.2pt + ink)
  // Mixer → LPF
  arrow(691, 420, 620, 420)

  // Δφ 移相器
  draw.circle(P(735, 545), radius: 34 * u, stroke: st, fill: white)
  draw.content(P(735, 545), anchor: "center", text(size: 11pt)[Δφ])
  arrow(735, 511, 735, 456)
  draw.line(P(735, 579), P(735, 610), stroke: thin)

  // 积分器
  box(270, 345, 395, 490, "")
  draw.content(P(332, 362), anchor: "center", text(size: 10pt)[积分器])
  draw.line(P(290, 465), P(370, 465), stroke: 1.2pt + ink)
  draw.line(P(335, 465), P(372, 410), stroke: 1.2pt + ink)
  // LPF → 积分器
  arrow(500, 420, 395, 420)

  // 积分器 → VCO（误差信号）
  arrow(270, 440, 165, 440)
  draw.content(P(212, 428), anchor: "center", text(size: 10pt)[误差])
  draw.content(P(218, 452), anchor: "center", text(size: 10pt)[信号])

  // ================= 压控振荡器 VCO =================
  box(50, 378, 165, 500, "")
  draw.content(P(107, 405), anchor: "center", text(size: 9.5pt)[压控 #linebreak() 振荡器])
  // 正弦符号（圆 + 波浪）
  draw.circle(P(107, 468), radius: 17 * u, stroke: thin, fill: white)
  let wave = ()
  for i in range(0, 17) {
    let a = 2 * calc.pi * i / 16
    wave.push(P(107 + 12 * calc.sin(a), 468 - 3 * calc.sin(2 * a)))
  }
  draw.line(..wave, stroke: thin, smooth: true)
  // 方波输出（向下）
  draw.line(P(105, 500), P(105, 610), stroke: thin)
  arrow(105, 610, 105, 632)
  draw.content(P(88, 555), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[方波输出]))

  // ================= 频率计数器 & IEEE-488 =================
  box(38, 635, 170, 700, text(size: 10pt)[频率 #linebreak() 计数器])
  // IEEE-488 总线（向右）
  draw.line(..(P(175, 648), P(260, 648), P(260, 640), P(298, 660), P(260, 680), P(260, 672), P(175, 672)), close: true, fill: white, stroke: thin)
  draw.content(P(232, 660), anchor: "center", text(size: 8pt)[IEEE-488])

  // 方波输出线：向右分出 Δφ 与示波器触发
  draw.line(P(105, 610), P(735, 610), stroke: thin)
  // 从节点向下至示波器触发（Trig in）
  draw.line(P(580, 610), P(580, 722), stroke: thin, mark: (end: "stealth", scale: 0.6))
  draw.content(P(568, 680), anchor: "center", text(size: 9pt, rotate(-90deg, reflow: true)[触发输入]))

  // ================= 双通道示波器 =================
  box(450, 722, 680, 835, text(size: 10pt)[双通道 #linebreak() 示波器])
  // 左输入：功放输出/驱动监视（绕左侧的连线）
  draw.line(P(0, 65), P(290, 65), P(290, 105), stroke: thin)
  draw.line(P(0, 65), P(0, 785), P(450, 785), stroke: thin, mark: (end: "stealth", scale: 0.6))
  // 右输入：前置输出监视
  draw.line(P(1088, 420), P(1088, 785), P(680, 785), stroke: thin, mark: (end: "stealth", scale: 0.6))
})
