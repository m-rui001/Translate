// =====================================================================
// 图 6.23 —— MEMS 电容传声器剖面结构示意（穿孔背板、自由板振膜、晶圆等）
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_23.png（962×450 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 962
#let Hp = 450
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh")

#let ink = luma(15)

// 引线箭头
#let arrow(tx, ty, ax, ay) = {
  draw.line(P(tx, ty), P(ax, ay), stroke: 0.9pt + ink)
  let dx = ax - tx
  let dy = ay - ty
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let w = 9
  draw.line(P(ax, ay), P(ax - ux * w - uy * w * 0.5, ay - uy * w + ux * w * 0.5), stroke: 1.4pt + ink)
  draw.line(P(ax, ay), P(ax - ux * w + uy * w * 0.5, ay - uy * w - ux * w * 0.5), stroke: 1.4pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ---------- 底部晶圆与腔体 ----------
  // 左侧晶圆水平线 + 斜腔壁
  draw.line(P(55, 352), P(295, 352), stroke: 1.1pt + ink)
  draw.line(P(295, 352), P(230, 446), stroke: 1.1pt + ink)
  draw.line(P(55, 446), P(230, 446), stroke: 1.1pt + ink)
  // 右侧晶圆与通孔斜壁
  draw.line(P(585, 352), P(872, 352), stroke: 1.1pt + ink)
  draw.line(P(655, 352), P(755, 446), stroke: 1.1pt + ink)
  draw.line(P(585, 446), P(755, 446), stroke: 1.1pt + ink)
  // 顶部一条细水平线（电极引线/表面）
  draw.line(P(30, 242), P(150, 242), stroke: 0.8pt + ink)
  draw.line(P(860, 242), P(930, 242), stroke: 0.8pt + ink)

  // ---------- 多晶硅电极（左右阶梯形剖面） ----------
  draw.line(
    P(55, 242), P(120, 242), P(150, 175), P(195, 145), P(240, 145),
    P(240, 168), P(262, 168), P(262, 145), P(305, 145),
    stroke: 1.6pt + ink,
  )
  draw.line(
    P(755, 145), P(800, 145), P(800, 168), P(822, 168), P(822, 145),
    P(872, 145), P(902, 178), P(920, 242),
    stroke: 1.6pt + ink,
  )
  draw.line(P(872, 242), P(930, 242), stroke: 1.6pt + ink)
  draw.line(P(55, 242), P(30, 242), stroke: 1.6pt + ink)

  // ---------- 穿孔背板（一排 T 形/矩形块） ----------
  // 背板共 9 个单元，每个由薄板与下凸小齿组成
  for i in range(0, 9) {
    let x = 285 + i * 50
    draw.line(
      P(x, 154), P(x + 34, 154), P(x + 34, 168), P(x + 41, 168),
      P(x + 41, 180), P(x + 24, 180), P(x + 24, 168), P(x + 10, 168),
      P(x + 10, 180), P(x - 7, 180), P(x - 7, 168), P(x, 168),
      close: true, stroke: 1.2pt + ink, fill: white,
    )
  }

  // ---------- 支撑柱（左、右） ----------
  draw.line(P(195, 210), P(205, 198), P(245, 198), P(245, 210), stroke: 1.2pt + ink)
  draw.line(P(800, 210), P(805, 198), P(850, 198), P(860, 210), stroke: 1.2pt + ink)

  // ---------- 自由板振膜（中央厚黑板及支撑脚） ----------
  draw.rect(P(165, 206), P(815, 226), fill: ink, stroke: none)
  // 两侧锚脚
  draw.rect(P(165, 206), P(205, 244), fill: ink, stroke: none)
  draw.rect(P(775, 206), P(815, 244), fill: ink, stroke: none)
  // 振膜下方的小凸块（释放孔/凹坑）
  for i in range(0, 6) {
    let x = 255 + i * 17
    draw.rect(P(x, 226), P(x + 9, 240), fill: ink, stroke: none)
    draw.rect(P(x + 520, 226), P(x + 529, 240), fill: ink, stroke: none)
  }

  // ---------- 中文标注与箭头 ----------
  draw.content(P(88, 104), text(size: 11pt)[多晶硅电极], anchor: "west")
  arrow(160, 118, 196, 152)

  draw.content(P(382, 72), text(size: 11pt)[过压限位块], anchor: "west")
  arrow(372, 84, 305, 166)
  arrow(440, 84, 500, 158)

  draw.content(P(710, 72), text(size: 11pt)[穿孔背板], anchor: "west")
  arrow(700, 84, 640, 156)

  draw.content(P(822, 116), text(size: 11pt)[支撑柱], anchor: "west")
  arrow(816, 112, 812, 170)

  draw.content(P(425, 310), text(size: 11pt)[自由板振膜], anchor: "west")
  arrow(475, 292, 445, 236)

  draw.content(P(116, 352), text(size: 11pt)[防粘连凹坑], anchor: "west")
  arrow(260, 342, 310, 274)

  draw.content(P(620, 378), text(size: 11pt)[通孔], anchor: "west")
  arrow(626, 340, 700, 352)

  draw.content(P(820, 310), text(size: 11pt)[晶圆], anchor: "west")
})
