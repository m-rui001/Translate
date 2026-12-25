// 转录与前体 mRNA 可变剪接示意：RNA 聚合酶、剪接体、两种剪接变体与蛋白异构体。原图 720×498。
#set page(width: 13cm, height: 8.992cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 13.0 / 720
#let P(x, y) = (x * u, -y * u)

// 外显子矩形（红/斜纹/网格三种填充样式）
#let exon(x, y, w, h, style) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#e02020"), stroke: 0.6pt + rgb("#a01010"))
  if style == "hatch" {
    for k in range(1, 4) {
      draw.line(P(x + k * w / 4, y), P(x + k * w / 4, y + h), stroke: 1.0pt + white)
    }
  } else if style == "grid" {
    for k in range(1, 5) {
      draw.line(P(x + k * w / 5, y), P(x + k * w / 5, y + h), stroke: 0.6pt + white)
    }
    draw.line(P(x, y + h / 2), P(x + w, y + h / 2), stroke: 0.6pt + white)
  }
}

// 灰色粗箭头
#let garrow(x, y, len, dir: "right") = {
  if dir == "right" {
    draw.line(P(x, y), P(x + len, y), stroke: 5pt + rgb("#a0a0a0"), mark: (end: "stealth"))
  } else {
    draw.line(P(x, y), P(x, y + len), stroke: 5pt + rgb("#a0a0a0"), mark: (end: "stealth"))
  }
}

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(720, 498), fill: white, stroke: none)
  // 顶部：RNA Polymerase 与 DNA 链
  draw.content(P(40, 84), text(size: 9pt)[RNA], anchor: "west")
  draw.content(P(40, 98), text(size: 9pt)[聚合酶], anchor: "west")
  draw.line(P(120, 110), P(500, 110), stroke: 1.4pt + rgb("#888888"))
  // 核心启动子黑色方括号与红色启动子片段
  draw.line(P(132, 114), P(132, 124), P(162, 124), P(162, 114), stroke: 1.8pt + black)
  draw.content(P(147, 140), text(size: 8pt)[核心启动子], anchor: "center")
  draw.rect(P(170, 100), P(196, 112), fill: rgb("#e02020"), stroke: none)
  // 三个绿色聚合酶圆
  for (x, y) in ((196, 84), (286, 100), (398, 128)) {
    draw.circle(P(x, y), radius: 14 * u, fill: rgb("#4aa89a"), stroke: 0.8pt + rgb("#2a7a6a"))
  }
  // 转录出的红色外显子/斜纹片段
  exon(228, 98, 22, 12, "solid")
  exon(320, 104, 26, 12, "hatch")
  exon(408, 116, 30, 12, "grid")
  // 折线连接
  draw.line(P(250, 110), P(272, 86), P(300, 96), stroke: 1.4pt + rgb("#e02020"))
  draw.line(P(346, 110), P(370, 92), P(396, 102), stroke: 1.4pt + rgb("#e02020"))
  // 聚合酶上方灰色箭头
  garrow(218, 74, 34)
  garrow(338, 86, 34)
  // 右侧黑色弧线箭头
  draw.bezier(P(438, 128), P(490, 140), P(470, 170), P(430, 158), stroke: 1.6pt + black, mark: (end: "stealth"))
  // pre-mRNA 行
  draw.content(P(66, 188), text(size: 9pt)[前体 mRNA], anchor: "west")
  exon(224, 176, 26, 12, "solid")
  exon(250, 176, 94, 12, "solid")
  draw.rect(P(250, 176), P(344, 188), fill: rgb("#b0b0b0"), stroke: none)
  draw.content(P(300, 182), text(size: 8pt)[内含子], anchor: "center")
  exon(344, 176, 26, 12, "hatch")
  exon(370, 176, 26, 12, "solid")
  exon(396, 176, 26, 12, "solid")
  draw.rect(P(370, 176), P(396, 188), fill: rgb("#b0b0b0"), stroke: none)
  draw.content(P(384, 182), text(size: 8pt, fill: white)[内含子], anchor: "center")
  exon(422, 176, 24, 12, "grid")
  draw.content(P(237, 200), text(size: 7.5pt)[外显子 1], anchor: "center")
  draw.content(P(357, 200), text(size: 7.5pt)[外显子 2], anchor: "center")
  draw.content(P(434, 200), text(size: 7.5pt)[外显子 3], anchor: "center")
  // 向下灰箭头 + 剪接体
  garrow(350, 208, 26, dir: "down")
  draw.line(..range(5).map(i => P(330 + 22 * calc.cos(i * 2 * calc.pi / 5 - calc.pi / 2), 268 + 22 * calc.sin(i * 2 * calc.pi / 5 - calc.pi / 2))), close: true, fill: rgb("#2a5ac8"), stroke: 1.0pt + rgb("#1a3a8a"))
  draw.content(P(374, 258), text(size: 9pt)[剪接体], anchor: "west")
  // 两条分支灰色箭头
  garrow(300, 264, 20, dir: "down")
  garrow(396, 264, 20, dir: "down")
  // 左：Splice variant 1
  draw.content(P(200, 302), text(size: 9pt)[剪接变体 1], anchor: "center")
  draw.content(P(96, 318), text(size: 9pt)[mRNA], anchor: "west")
  exon(180, 308, 30, 12, "solid")
  exon(210, 308, 34, 12, "hatch")
  exon(244, 308, 30, 12, "solid")
  // 核糖体（紫色）
  draw.circle(P(284, 340), radius: 10 * u, fill: rgb("#8a5a9a"), stroke: 0.8pt + rgb("#5a3a6a"))
  draw.content(P(300, 362), text(size: 8pt)[核糖体], anchor: "west")
  // 右：Splice variant 2
  draw.content(P(488, 302), text(size: 9pt)[剪接变体 2], anchor: "center")
  draw.rect(P(400, 308), P(466, 320), fill: rgb("#e02020"), stroke: 0.6pt + rgb("#a01010"))
  // 红白网格覆盖
  for k in range(1, 8) {
    draw.line(P(400 + k * 8.2, 308), P(400 + k * 8.2, 320), stroke: 0.7pt + white)
  }
  draw.circle(P(490, 340), radius: 10 * u, fill: rgb("#8a5a9a"), stroke: 0.8pt + rgb("#5a3a6a"))
  draw.content(P(506, 362), text(size: 8pt)[核糖体], anchor: "west")
  // 向下箭头到蛋白
  garrow(224, 370, 22, dir: "down")
  garrow(512, 370, 22, dir: "down")
  // 蛋白异构体：四/三个浅蓝圆组成团
  for (x, y) in ((186, 422), (214, 408), (240, 424), (204, 440)) {
    draw.circle(P(x, y), radius: 17 * u, fill: rgb("#a8c8e8"), stroke: 1.0pt + rgb("#7a9ac0"))
  }
  for (x, y) in ((452, 418), (482, 428), (464, 450), (476, 400)) {
    draw.circle(P(x, y), radius: 17 * u, fill: rgb("#a8c8e8"), stroke: 1.0pt + rgb("#7a9ac0"))
  }
  draw.content(P(218, 478), text(size: 9pt)[蛋白异构体 1], anchor: "center")
  draw.content(P(468, 478), text(size: 9pt)[蛋白异构体 2], anchor: "center")
})
