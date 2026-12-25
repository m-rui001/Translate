// 图 4.1：各类电池的比能量密度 Wh/kg（横轴）与体积能量密度 Wh/l（纵轴）对比示意。
// 沿横轴向右表示更轻，沿纵轴向上表示更小。原图 1358 × 901 px
#set page(width: 14cm, height: 14 * 901 / 1358 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1358
#let H = 901
#let CW = 14
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-bg = rgb("#deeaf7")
#let c-orange = rgb("#f4b68b")
#let c-yellow = rgb("#fff1cc")
#let c-mblue = rgb("#6ea6ce")
#let c-lblue = rgb("#bcd6ed")

// 旋转椭圆采样点（像素坐标；角度按屏幕 y 向下，positive 为顺时针倾斜）
#let _ellipse(cx, cy, rx, ry, angle: 0deg, n: 48) = {
  let a = angle.rad()
  let pts = ()
  for i in range(n) {
    let t = 2 * calc.pi * i / n
    let ex = rx * calc.cos(t)
    let ey = ry * calc.sin(t)
    pts.push(P(cx + ex * calc.cos(a) - ey * calc.sin(a),
               cy + ex * calc.sin(a) + ey * calc.cos(a)))
  }
  pts
}

// 带实心三角箭头的直线（pixel 坐标）
#let _arrow(a, b, thickness: 1.8pt, scale: 1.0) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板，固定页面包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 浅蓝色绘图区背景（x∈[0,250] Wh/kg，y∈[0,440] Wh/l 的可视区域）
  draw.rect(P(178, 95), P(1093, 771), fill: c-bg, stroke: none)

  // ============ 五种电池体系：椭圆区域（中心、半轴、倾角） ============
  // 绘制顺序：镍镉 → 锂离子 → 镍氢（压住前两者）→ 铅酸（最上层）
  // 镍镉（长轴竖直偏右，屏幕角度 -58°）
  draw.line(.._ellipse(420, 571, 104, 71, angle: -58deg), close: true,
    fill: c-mblue, stroke: 1.2pt + c-ink)
  // 锂离子：斜向右上延伸的大区域（长轴 -35°）
  draw.line(.._ellipse(840, 277, 209, 125, angle: -35deg), close: true,
    fill: c-orange, stroke: 1.2pt + c-ink)
  // 镍氢（长轴近竖直，-74°）
  draw.line(.._ellipse(578, 446, 146, 86, angle: -74deg), close: true,
    fill: c-yellow, stroke: 1.2pt + c-ink)
  // 铅酸：圆润的小区域，位于最上层
  draw.line(.._ellipse(295, 672, 72, 61, angle: -7deg), close: true,
    fill: c-lblue, stroke: 1.2pt + c-ink)

  // 椭圆内标签（两行居中）
  draw.content(P(267, 636), text(size: 13pt)[铅], anchor: "center")
  draw.content(P(284, 700), text(size: 13pt)[酸], anchor: "center")
  draw.content(P(418, 530), text(size: 13pt)[Ni], anchor: "center")
  draw.content(P(415, 595), text(size: 13pt)[Cd], anchor: "center")
  draw.content(P(560, 401), text(size: 13pt)[Ni], anchor: "center")
  draw.content(P(584, 469), text(size: 13pt)[MH], anchor: "center")
  draw.content(P(812, 268), text(size: 13pt)[锂离子电池], anchor: "center")

  // ============ 坐标轴 ============
  // 纵轴 x=179，从顶部 y=95 延伸到底部 y=774
  draw.line(P(179, 95), P(179, 774), stroke: 1.0pt + c-ink)
  // 横轴 y=773.5，从 x=142 延伸到 x=1121
  draw.line(P(142, 773.5), P(1121, 773.5), stroke: 1.0pt + c-ink)

  // 纵轴刻度：每 50 Wh/l 一小格（150 px），0 / 200 / 400 标注
  for d in (0, 50, 100, 150, 200, 250, 300, 350, 400, 450) {
    let y = 773 - d * 1.5
    let len = if calc.rem(d, 100) == 0 { 20 } else { 10 }
    draw.line(P(179 - len, y), P(179, y), stroke: 1.0pt + c-ink)
  }
  // 横轴刻度：每 50 Wh/kg 一小格（183.3 px），0 / 100 / 200 标注
  for d in (0, 50, 100, 150, 200, 250) {
    let x = 178 + d * 3.6667
    let len = if calc.rem(d, 100) == 0 { 20 } else { 10 }
    draw.line(P(x, 773.5), P(x, 773.5 + len), stroke: 1.0pt + c-ink)
  }

  // 横轴数字标签
  draw.content(P(178, 808), text(size: 13pt)[0], anchor: "center")
  draw.content(P(545, 808), text(size: 13pt)[100], anchor: "center")
  draw.content(P(911, 808), text(size: 13pt)[200], anchor: "center")
  // 纵轴数字标签（右对齐）
  draw.content(P(130, 773), text(size: 13pt)[0], anchor: "east")
  draw.content(P(130, 473), text(size: 13pt)[200], anchor: "east")
  draw.content(P(130, 173), text(size: 13pt)[400], anchor: "east")

  // 轴标题
  draw.content(P(160, 48), text(size: 14pt)[瓦时/升], anchor: "west")
  draw.content(P(1240, 775), text(size: 14pt)[瓦时/公斤], anchor: "center")

  // ============ 方向箭头与文字 ============
  // 向上箭头：更小体积
  _arrow(P(329, 450), P(329, 236), thickness: 2.2pt, scale: 1.15)
  draw.content(P(350, 170), text(size: 14pt)[尺寸较小], anchor: "center")
  // 向右箭头：更轻重量
  _arrow(P(660, 696), P(980, 696), thickness: 2.2pt, scale: 1.15)
  draw.content(P(840, 655), text(size: 14pt)[重量更轻], anchor: "center")
})
