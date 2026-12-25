// 图 10.24 声学耦合腔（coupler）测量装置：接收/发射传声器、参考电容 C_ref 与发生器
#set page(width: 11.5cm, height: 18.86cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 322
#let H = 528
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gray = luma(215)

// 箭头辅助
#let arrow(a, b, s: 1.4pt + ink) = draw.line(a, b, stroke: s, mark: (end: "stealth", fill: ink, scale: 0.75))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 顶部引线 =====
  draw.line(P(95, 7), P(322, 7), stroke: 1.6pt + ink)
  draw.line(P(110, 23), P(322, 23), stroke: 1.6pt + ink)
  draw.line(P(95, 7), P(95, 118), stroke: 1.6pt + ink)
  draw.line(P(110, 23), P(110, 120), stroke: 1.6pt + ink)
  // u_R 向上箭头
  arrow(P(160, 46), P(160, 22))
  draw.content(P(145, 34), anchor: "east", text(size: 12pt)[$u_R$])
  // ===== 耦合腔主体 =====
  // 左右灰色立柱（夹持板）
  draw.rect(P(42, 118), P(56, 332), fill: gray, stroke: 1.6pt + ink)
  draw.rect(P(268, 118), P(282, 332), fill: gray, stroke: 1.6pt + ink)
  // 上下外法兰（灰色）
  draw.rect(P(7, 178), P(42, 202), fill: gray, stroke: 1.6pt + ink)
  draw.rect(P(282, 178), P(314, 202), fill: gray, stroke: 1.6pt + ink)
  draw.rect(P(7, 265), P(42, 289), fill: gray, stroke: 1.6pt + ink)
  draw.rect(P(282, 265), P(314, 289), fill: gray, stroke: 1.6pt + ink)
  // 封闭空气腔（白色矩形）
  draw.rect(P(56, 195), P(268, 265), fill: white, stroke: 1.6pt + ink)
  draw.content(P(162, 219), anchor: "center", text(size: 12pt)[闭合空气])
  draw.content(P(162, 245), anchor: "center", text(size: 12pt)[容积])
  // 接收传声器（顶部黑色 T 形）
  draw.rect(P(56, 138), P(268, 155), fill: gray, stroke: 1.4pt + ink)
  draw.line(P(56, 147), P(268, 147), stroke: 1pt + ink)
  draw.rect(P(98, 118), P(122, 165), fill: ink, stroke: none)
  draw.line(..(P(65, 195), P(98, 168), P(122, 168), P(155, 195)), close: true, fill: ink, stroke: none)
  // 发射传声器（底部倒 T 形）
  draw.rect(P(56, 320), P(268, 337), fill: gray, stroke: 1.4pt + ink)
  draw.line(P(56, 328), P(268, 328), stroke: 1pt + ink)
  draw.line(..(P(65, 288), P(98, 312), P(122, 312), P(155, 288)), close: true, fill: ink, stroke: none)
  draw.rect(P(98, 312), P(122, 368), fill: ink, stroke: none)
  // ===== 标注与箭头 =====
  draw.content(P(185, 72), anchor: "center", text(size: 12pt)[接收器])
  draw.content(P(185, 98), anchor: "center", text(size: 12pt)[传声器])
  draw.line(P(185, 106), P(140, 112), P(118, 122), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(240, 158), anchor: "center", text(size: 12pt)[耦合腔])
  draw.line(P(242, 170), P(300, 185), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(195, 342), anchor: "center", text(size: 12pt)[发射器])
  draw.content(P(195, 368), anchor: "center", text(size: 12pt)[传声器])
  draw.line(P(180, 382), P(135, 372), P(122, 360), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  // ===== 底部电路 =====
  // 发射传声器输出到节点
  draw.line(P(98, 368), P(98, 392), stroke: 1.6pt + ink)
  draw.line(P(98, 392), P(160, 392), stroke: 1.6pt + ink)
  draw.circle(P(160, 392), radius: 5 * u, fill: ink, stroke: none)
  draw.line(P(160, 392), P(322, 392), stroke: 1.6pt + ink)
  // 向下的电流 i_T 箭头与参考电容
  arrow(P(160, 400), P(160, 425))
  draw.content(P(180, 418), anchor: "west", text(size: 12pt)[$i_T$])
  draw.line(P(160, 425), P(160, 432), stroke: 1.6pt + ink)
  // 电容两块极板
  draw.line(P(132, 434), P(188, 434), stroke: 2pt + ink)
  draw.line(P(132, 446), P(188, 446), stroke: 2pt + ink)
  draw.line(P(160, 446), P(160, 500), stroke: 1.6pt + ink)
  draw.content(P(200, 455), anchor: "west", text(size: 12pt)[$C_("ref")$])
  // 底部节点与右侧引出线
  draw.circle(P(160, 500), radius: 5 * u, fill: ink, stroke: none)
  draw.line(P(160, 500), P(238, 500), stroke: 1.6pt + ink)
  draw.line(P(238, 500), P(238, 465), stroke: 1.6pt + ink)
  draw.line(P(238, 465), P(322, 465), stroke: 1.6pt + ink)
  // u_C 向下箭头
  arrow(P(255, 400), P(255, 460))
  draw.content(P(240, 432), anchor: "east", text(size: 12pt)[$u_C$])
  // 发生器（左侧交流源）
  draw.line(P(42, 332), P(42, 424), stroke: 1.6pt + ink)
  draw.circle(P(42, 448), radius: 24 * u, fill: white, stroke: 1.6pt + ink)
  // 正弦符号
  let sn = ()
  for k in range(21) {
    let a = k * 18deg
    sn.push(P(42 + 11 * calc.sin(a), 448 + 5 * calc.sin(a) * 0))
  }
  draw.line(..(P(31, 448), P(36, 444), P(42, 438), P(48, 438), P(53, 444), P(58, 448)), stroke: 1.4pt + ink)
  draw.line(P(42, 472), P(42, 500), stroke: 1.6pt + ink)
  draw.line(P(42, 500), P(160, 500), stroke: 1.6pt + ink)
  draw.content(P(100, 478), anchor: "center", text(size: 12pt)[发生器])
})
