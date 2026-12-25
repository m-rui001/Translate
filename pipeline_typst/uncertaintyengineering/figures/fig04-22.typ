// =====================================================================
// 图 4.22 —— 杠杆式加载/测量机构照片及受力简图（矢量示意近似）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-22.png（615×901 px）
// 照片以灰阶矢量示意近似；叠加的机构简图给出：
//   F（作用力）、B_0（铰点）、D（位移/加载点）、k_7、k_5（斜置弹簧）、
//   q_P（施加于质量块的载荷）及固定铰、弹簧、质量块与导向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 615
#set page(width: 14cm, height: 901 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-ph = rgb("#d4d4d4")
#let c-ph2 = rgb("#e6e6e6")
#let c-ph3 = rgb("#c0c0c0")
#let c-link = rgb("#7a7a7a")

// 任意方向弹簧：从 (xa,ya) 到 (xb,yb)，半宽 w，圈数 coils
#let spring-line(xa, ya, xb, yb, w: 8, coils: 5) = {
  let dx = xb - xa
  let dy = yb - ya
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let nx = -uy
  let ny = ux
  let lead = 8
  let pts = ((xa, ya), (xa + ux * lead, ya + uy * lead))
  for i in range(coils * 2) {
    let frac = (i + 0.5) / (coils * 2)
    let s = lead + (len - 2 * lead) * frac
    let side = if calc.rem(i, 2) == 0 { w } else { -w }
    pts.push((xa + ux * s + nx * side, ya + uy * s + ny * side))
  }
  pts.push((xa + ux * (len - lead), ya + uy * (len - lead)))
  pts.push((xb, yb))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + c-ink)
}

// 固定端斜剖线（水平基座）
#let ground(x0, x1, y, depth: 10, step: 9) = {
  draw.line(P(x0, y), P(x1, y), stroke: 1.2pt + c-ink)
  let x = x0 + 4
  while x < x1 {
    draw.line(P(x, y), P(x - 7, y + depth), stroke: 0.9pt + c-ink)
    x += step
  }
}

// 铰点圆
#let joint(x, y, r: 13) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.3pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(615, 901), fill: white, stroke: none)

  // ===================== 背景照片（灰阶示意） =====================
  // 上部作动器与支架
  draw.rect(P(300, 5), P(470, 95), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(320, 95), P(450, 130), fill: c-ph2, stroke: 0.8pt + c-ph3)
  // 中央立柱
  draw.rect(P(335, 130), P(430, 901), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.line(P(335, 130), P(335, 901), stroke: 1.2pt + c-ph3)
  // 右侧框架
  draw.line(..((430, 120), (615, 160), (615, 520), (430, 520)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(470, 200), P(590, 300), fill: c-ph2, stroke: 0.8pt + c-ph3)
  draw.rect(P(470, 340), P(590, 450), fill: c-ph2, stroke: 0.8pt + c-ph3)
  // 中下部机架与底座
  draw.rect(P(0, 460), P(615, 520), fill: c-ph, stroke: 1.0pt + c-ph3)
  draw.rect(P(200, 520), P(615, 901), fill: c-ph2, stroke: 1.0pt + c-ph3)
  draw.rect(P(240, 560), P(360, 750), fill: c-ph, stroke: 0.8pt + c-ph3)
  draw.line(P(0, 760), P(615, 760), stroke: 1.0pt + c-ph3)
  // 照片中的高光/接缝
  draw.line(P(430, 130), P(430, 760), stroke: 1.2pt + c-ph3)
  draw.line(P(360, 560), P(360, 750), stroke: 0.8pt + c-ph3)

  // ===================== 叠加机构简图 =====================
  // 固定端与安装块
  // 左侧固定铰
  ground(48, 94, 325)
  joint(70, 300, r: 14)
  draw.circle(P(70, 300), radius: 3 * u, fill: c-ink, stroke: none)
  // 右上、右下弹簧支承块
  draw.rect(P(275, 130), P(305, 160), fill: white, stroke: 1.2pt + c-ink)
  for i in range(4) {
    draw.line(P(275, 134 + i * 7), P(267, 128 + i * 7), stroke: 0.9pt + c-ink)
  }
  draw.rect(P(270, 305), P(304, 335), fill: white, stroke: 1.2pt + c-ink)
  for i in range(4) {
    draw.line(P(304, 309 + i * 7), P(312, 303 + i * 7), stroke: 0.9pt + c-ink)
  }

  // 连杆（灰色粗杆）
  draw.line(P(70, 300), P(165, 300), stroke: 5pt + c-link)
  draw.line(P(135, 285), P(165, 300), stroke: 5pt + c-link)
  draw.line(P(135, 285), P(185, 237), stroke: 5pt + c-link)
  draw.line(P(165, 300), P(185, 237), stroke: 5pt + c-link)
  draw.line(P(165, 300), P(142, 310), stroke: 5pt + c-link)
  // 水平杠杆杆与铰点 B0
  draw.line(P(112, 237), P(262, 237), stroke: 3.5pt + c-ink)
  joint(112, 237, r: 14)
  joint(185, 237, r: 13)
  joint(262, 237, r: 14)
  draw.circle(P(112, 237), radius: 3 * u, fill: c-ink, stroke: none)
  draw.circle(P(185, 237), radius: 3 * u, fill: c-ink, stroke: none)
  draw.circle(P(262, 237), radius: 3 * u, fill: c-ink, stroke: none)
  joint(135, 285, r: 10)
  joint(165, 300, r: 10)
  // 右端到上下弹簧支座
  joint(290, 145, r: 12)
  joint(287, 320, r: 12)
  draw.line(P(262, 237), P(266, 250), stroke: 1.2pt + c-ink)
  spring-line(266, 222, 288, 158, w: 8, coils: 6)
  spring-line(264, 252, 286, 305, w: 8, coils: 6)

  // 左侧固定铰处的弧形/直线箭头
  draw.arc(P(70, 300), start: 180deg, stop: 100deg, radius: 38 * u, stroke: 1.1pt + c-ink)
  draw.line(P(70 + 38 * calc.cos(100deg), 300 + 38 * calc.sin(100deg)), P(70 + 38 * calc.cos(100deg) + 9, 300 + 38 * calc.sin(100deg) + 1), stroke: 1.1pt + c-ink)
  draw.line(P(70, 300), P(70, 255), stroke: 1.1pt + c-ink)
  draw.line(P(70, 252), P(64, 263), P(76, 263), close: true, fill: c-ink, stroke: none)
  draw.line(P(70, 300), P(118, 300), stroke: 1.1pt + c-ink)
  draw.line(P(121, 300), P(110, 295), P(110, 305), close: true, fill: c-ink, stroke: none)

  // 竖向弹簧—位移点 D—导向—质量块—加载 q_P
  spring-line(142, 310, 140, 350, w: 8, coils: 5)
  joint(140, 372, r: 19)
  draw.circle(P(140, 372), radius: 4 * u, fill: c-ink, stroke: none)
  draw.line(P(140, 391), P(140, 470), stroke: 2.0pt + c-ink)
  // 导向（上下两对剖面线）
  for (yy, s) in ((440, 1), (500, -1)) {
    draw.line(P(116, yy), P(128, yy), stroke: 1.0pt + c-ink)
    for i in range(3) {
      draw.line(P(116, yy + i * 5), P(122, yy + i * 5 - 4), stroke: 0.8pt + c-ink)
    }
    draw.line(P(152, yy), P(164, yy), stroke: 1.0pt + c-ink)
    for i in range(3) {
      draw.line(P(164, yy + i * 5), P(158, yy + i * 5 - 4), stroke: 0.8pt + c-ink)
    }
  }
  spring-line(138, 480, 138, 545, w: 9, coils: 6)
  draw.line(P(138, 545), P(138, 610), stroke: 2.0pt + c-ink)
  // 质量块
  draw.rect(P(126, 610), P(150, 660), fill: white, stroke: 1.4pt + c-ink)
  // 底部箭头 q_P（向上压质量块）
  draw.line(P(138, 720), P(138, 672), stroke: 1.5pt + c-ink)
  draw.line(P(138, 660), P(131, 674), P(145, 674), close: true, fill: c-ink, stroke: none)
  ground(120, 160, 720)

  // 标注
  draw.content(P(112, 200), text(size: 11pt, style: "italic")[$F$], anchor: "center")
  draw.content(P(185, 207), text(size: 11pt)[$B_0$], anchor: "center")
  draw.content(P(242, 176), text(size: 11pt, style: "italic")[$k_7$], anchor: "center")
  draw.content(P(238, 292), text(size: 11pt, style: "italic")[$k_5$], anchor: "center")
  draw.content(P(104, 376), text(size: 11pt, style: "italic")[$D$], anchor: "center")
  draw.content(P(175, 682), text(size: 11pt, style: "italic")[$q_P$], anchor: "center")
})
