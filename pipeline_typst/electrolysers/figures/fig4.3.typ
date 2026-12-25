// 图 4.3：多孔电极电池布局与反应区模型。
// 上：电池整体（cc–anode–separator–cathode–cc）；中：阴极被分为已放电与未反应两部分；
// 下：示例阴极中离子电流 i_x 的分布（反应区极窄，位于 x_d 附近）。原图 820 × 1135 px
#set page(width: 11cm, height: 11 * 1135 / 820 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 18pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 820
#let H = 1135
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")
#let c-lgray = rgb("#eaeaea")
#let c-gray = rgb("#a2a2a2")
#let c-dblue = rgb("#1b5d8e")

// 竖排文字（自下而上阅读，逆时针旋转 90°）
#let _vtext(x, y, size, s) = {
  draw.content(P(x, y), text(size: size, rotate(-90deg, reflow: true, s)), anchor: "center")
}

// 带实心箭头的线段
#let _arrow(a, b, thickness: 1.2pt, scale: 1.2) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上图：电池整体布局 ====================
  // 集流体 / 负极 / 隔膜 / 正极 / 集流体
  draw.rect(P(117, 90), P(714, 311), fill: white, stroke: 1.2pt + c-ink)
  draw.rect(P(379, 92), P(451, 310), fill: c-lgray, stroke: none)
  draw.line(P(376.5, 90), P(376.5, 311), stroke: 1.2pt + c-ink)
  draw.line(P(452.5, 90), P(452.5, 311), stroke: 1.2pt + c-ink)
  // 各区域顶部标签
  draw.content(P(117, 52), text(size: 18pt)[集流体], anchor: "center")
  draw.content(P(241, 52), text(size: 18pt)[阳极], anchor: "center")
  draw.content(P(531, 52), text(size: 18pt)[阴极], anchor: "center")
  draw.content(P(717, 52), text(size: 18pt)[集流体], anchor: "center")
  // 阳极厚度 L 与双向箭头
  draw.content(P(240, 168), text(size: 20pt)[$L$], anchor: "center")
  draw.line(P(122, 200.5), P(376, 200.5), stroke: 1.3pt + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: 1.4),
           end: (symbol: "stealth", fill: c-ink, scale: 1.4)))
  // 隔膜竖排标签
  _vtext(415, 200, 18pt, [隔膜])
  // 电极体积 𝒱 = AL
  draw.content(P(578, 192), text(size: 22pt)[$cal(V) = A L$], anchor: "center")

  // ==================== 中图：反应区模型 ====================
  draw.content(P(430, 367), text(size: 18pt)[阴极], anchor: "center")
  draw.rect(P(118, 398), P(714, 672), fill: white, stroke: 1.2pt + c-ink)
  // 已放电部分（浅蓝）
  draw.rect(P(120, 401), P(284, 669), fill: c-lblue, stroke: none)
  draw.line(P(284.5, 398), P(284.5, 672), stroke: 1.2pt + c-ink)
  _vtext(64, 536, 16pt, [隔膜])
  _vtext(180, 535, 16pt, [已放电])
  draw.content(P(520, 527), text(size: 18pt)[未反应的], anchor: "center")
  _vtext(736, 546, 16pt, [集流体])

  // ==================== 下图：离子电流分布 i_x ====================
  draw.rect(P(124, 772), P(714, 1045), fill: none, stroke: 1.2pt + c-gray)
  // 已放电区（x < x_d）浅蓝填充
  draw.rect(P(124, 773), P(284, 1043), fill: c-lblue, stroke: none)
  // 两条竖直虚线：反应区位置 x_d 与反应区外沿
  draw.line(P(285, 780), P(285, 1043), stroke: (paint: c-ink, thickness: 1.0pt, dash: (4pt, 4pt)))
  draw.line(P(322, 772), P(322, 1043), stroke: (paint: c-ink, thickness: 1.0pt, dash: (4pt, 4pt)))
  // 离子电流曲线：在已放电区为常数，在反应区陡降至 0
  let ix = ((124, 805.5), (284, 805.5), (284, 860), (284.3, 920), (285.5, 955),
    (289, 975), (296, 993), (306, 1006), (320, 1015), (340, 1024),
    (365, 1030), (395, 1036), (430, 1040), (500, 1041.5), (600, 1042), (716, 1042))
  draw.line(..ix.map(((x, y)) => P(x, y)), stroke: 1.6pt + c-dblue)
  // 窄反应区标注与向下箭头
  draw.content(P(430, 728), text(size: 18pt)[狭窄的反应区], anchor: "center")
  _arrow(P(302, 745), P(302, 815), thickness: 1.8pt, scale: 1.0)
  draw.content(P(216, 840), text(size: 20pt)[$i_x$], anchor: "center")
  // 横轴位置标注
  draw.content(P(81, 1078), text(size: 22pt)[$0$], anchor: "center")
  draw.content(P(277, 1080), text(size: 20pt)[$x_d$], anchor: "center")
  draw.content(P(767, 1078), text(size: 20pt)[$L$], anchor: "center")
})
