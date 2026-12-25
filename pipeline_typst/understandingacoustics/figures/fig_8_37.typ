// =====================================================================
// 图 8.37 —— 扬声器安装方式对比：无限大障板（左）与封闭箱体（右）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_37.png（751×495 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 751
#let Hp = 495
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(15)

// 扬声器振膜（从左向右张开的锥盆 + 中心音圈磁路）
#let speaker(cx, cy) = {
  // 磁路/音圈（矩形块）
  draw.rect(P(cx - 30, cy - 26), P(cx + 18, cy + 26), stroke: 1.2pt + ink, fill: white)
  draw.rect(P(cx - 6, cy - 14), P(cx + 30, cy + 14), stroke: 1.0pt + ink, fill: white)
  // 锥盆（两条斜线向右张开）
  draw.line(P(cx + 6, cy - 12), P(cx + 82, cy - 55), stroke: 2.2pt + ink)
  draw.line(P(cx + 6, cy + 12), P(cx + 82, cy + 55), stroke: 2.2pt + ink)
  draw.line(P(cx + 82, cy - 55), P(cx + 82, cy + 55), stroke: 1.6pt + ink)
  // 中心虚线轴
  draw.line(P(cx - 52, cy), P(cx + 140, cy), stroke: (paint: ink, thickness: 0.8pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ==================== 左图：无限大障板 ====================
  // 障板（竖直线，上下延伸并带斜剖面线）
  draw.line(P(140, 20), P(140, 360), stroke: 1.4pt + ink)
  for i in range(0, 17) {
    let y = 28 + i * 20
    draw.line(P(140, y), P(132, y + 8), stroke: 0.6pt + ink)
  }
  // 扬声器（朝左，障板在右侧）
  // 画在障板左侧：锥盆向左张开
  draw.rect(P(168, 152), P(210, 208), stroke: 1.2pt + ink, fill: white)
  draw.rect(P(150, 166), P(184, 194), stroke: 1.0pt + ink, fill: white)
  draw.line(P(168, 160), P(96, 112), stroke: 2.2pt + ink)
  draw.line(P(168, 200), P(96, 248), stroke: 2.2pt + ink)
  draw.line(P(96, 112), P(96, 248), stroke: 1.6pt + ink)
  draw.line(P(50, 180), P(250, 180), stroke: (paint: ink, thickness: 0.8pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  // 下方图注
  draw.content(P(10, 405), text(size: 10pt)[扬声器], anchor: "west")
  draw.content(P(10, 428), text(size: 10pt)[配无限大], anchor: "west")
  draw.content(P(10, 451), text(size: 10pt)[障板], anchor: "west")

  // ==================== 中图：封闭箱体 ====================
  // 箱体（厚壁矩形：左开放边为障板？原图为完整闭合框）
  draw.rect(P(206, 24), P(384, 400), stroke: 2.0pt + ink, fill: white)
  draw.rect(P(214, 32), P(376, 392), stroke: 1.0pt + ink, fill: white)
  // 剖面线（上、下、右壁）
  for i in range(0, 18) {
    let x = 214 + i * 9
    draw.line(P(x, 32), P(x + 12, 24), stroke: 0.5pt + ink)
  }
  for i in range(0, 18) {
    let x = 214 + i * 9
    draw.line(P(x, 400), P(x + 12, 392), stroke: 0.5pt + ink)
  }
  // 扬声器装在箱内左侧，向左开口
  draw.rect(P(250, 168), P(292, 224), stroke: 1.2pt + ink, fill: white)
  draw.rect(P(232, 182), P(268, 210), stroke: 1.0pt + ink, fill: white)
  draw.line(P(250, 176), P(300, 110), stroke: 2.2pt + ink)
  draw.line(P(250, 216), P(300, 282), stroke: 2.2pt + ink)
  draw.line(P(300, 110), P(300, 282), stroke: 1.6pt + ink)
  draw.line(P(200, 196), P(350, 196), stroke: (paint: ink, thickness: 0.8pt, dash: (7pt, 4pt, 1.5pt, 4pt)))
  // 图注
  draw.content(P(175, 405), text(size: 10pt)[扬声器], anchor: "west")
  draw.content(P(175, 428), text(size: 10pt)[配], anchor: "west")
  draw.content(P(175, 451), text(size: 10pt)[封闭箱体], anchor: "west")

  // ==================== 右图：箱体+吸声材料+调谐端口示意 ====================
  // 外框（棕色）
  draw.line(P(480, 10), P(742, 10), P(742, 330), stroke: 5pt + rgb("#8a5a2b"))
  draw.line(P(480, 10), P(480, 480), P(742, 480), stroke: 5pt + rgb("#8a5a2b"))
  // 内框
  draw.line(P(496, 26), P(726, 26), P(726, 316), stroke: 2pt + luma(120))
  draw.line(P(496, 26), P(496, 464), P(726, 464), stroke: 2pt + luma(120))
  // 右下端口（双层水平壁 + 开口）
  draw.line(P(726, 340), P(650, 340), P(650, 360), P(726, 360), stroke: 3pt + rgb("#8a5a2b"))
  draw.line(P(726, 440), P(650, 440), P(650, 420), P(726, 420), stroke: 3pt + rgb("#8a5a2b"))
  // 左侧扬声器（小）
  draw.rect(P(574, 158), P(608, 214), stroke: 1.2pt + ink, fill: luma(220))
  draw.rect(P(560, 172), P(590, 200), stroke: 1.0pt + ink, fill: white)
  draw.line(P(608, 162), P(700, 74), stroke: 2.0pt + ink)
  draw.line(P(608, 210), P(700, 300), stroke: 2.0pt + ink)
  // 锥盆周围弧线
  draw.line(P(608, 154), P(690, 66), stroke: 1.0pt + ink)
  draw.line(P(608, 218), P(690, 308), stroke: 1.0pt + ink)

  // 标注文字
  draw.content(P(558, 72), text(size: 11pt)[吸声], anchor: "west")
  draw.content(P(558, 96), text(size: 11pt)[材料], anchor: "west")
  draw.line(P(524, 84), P(548, 84), stroke: 1.0pt + ink)
  draw.line(P(548, 84), P(540, 78), stroke: 1.0pt + ink)
  draw.line(P(548, 84), P(540, 90), stroke: 1.0pt + ink)

  for (i, s) in ("扬声器具有", "自由振动", "的锥盆，", "共振频率", "为 f0").enumerate() {
    draw.content(P(558, 148 + i * 26), text(size: 11pt)[#s], anchor: "west")
  }
  draw.content(P(558, 382), text(size: 11pt)[调谐端口], anchor: "west")
  draw.content(P(558, 408), text(size: 11pt)[至 f0], anchor: "west")
})
