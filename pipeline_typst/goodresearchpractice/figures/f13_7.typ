// 图 13.7  多重检验漫画（xkcd 882）：20 种颜色的果冻豆都做一次显著性检验
// 全部为手写 CeTZ 线条画（简化火柴人与分镜），文字逐一对应原图
#set page(width: 7.5cm, height: 20.41cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 7.5
#let PXW = 784
#let PXH = 2134
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 分镜边框
#let frame(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: 1.0pt))
}
// 单行漫画文字
#let C(x, y, s, sz: 26, anchor: "north-west", fill: black) = {
  draw.content(P(x, y), anchor: anchor, text(size: fs(sz), fill: fill)[#s])
}
// 多行文字
#let CL(x, y, lines, sz: 26, lh: 28, anchor: "north-west") = {
  for (i, s) in lines.enumerate() {
    C(x, y + i * lh, s, sz: sz, anchor: anchor)
  }
}

// 简化火柴人：头、身体、四肢、可选眼镜/头发
#let person(x, y, h: 150, hair: false, glasses: false, arm: 0) = {
  let r = h * 0.16
  // 头
  draw.circle(P(x, y + r), radius: r * u, fill: white, stroke: (paint: black, thickness: 1.0pt))
  if glasses {
    draw.circle(P(x - r * 0.45, y + r), radius: r * 0.35 * u, fill: none, stroke: (paint: black, thickness: 0.8pt))
    draw.circle(P(x + r * 0.45, y + r), radius: r * 0.35 * u, fill: none, stroke: (paint: black, thickness: 0.8pt))
  }
  if hair {
    draw.line(P(x - r, y + r * 0.5), P(x - r * 0.5, y - r * 0.3), P(x + r * 0.6, y), P(x + r, y + r * 0.7),
      stroke: (paint: black, thickness: 1.2pt))
  }
  // 身体与四肢
  let ny = y + 2 * r
  draw.line(P(x, ny), P(x, ny + h * 0.42), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(x, ny + h * 0.08), P(x - h * 0.22, ny + h * 0.25), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(x, ny + h * 0.08), P(x + h * 0.22, ny + h * (0.22 + arm * 0.15)), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(x, ny + h * 0.42), P(x - h * 0.2, ny + h * 0.68), stroke: (paint: black, thickness: 1.0pt))
  draw.line(P(x, ny + h * 0.42), P(x + h * 0.2, ny + h * 0.68), stroke: (paint: black, thickness: 1.0pt))
}

#let colors = ("紫色", "棕色", "粉色", "蓝色", "蓝绿",
               "鲑红", "红色", "绿松石色", "洋红", "黄色",
               "灰色", "棕褐", "青色", "绿色", "藕荷色",
               "米色", "丁香紫", "黑色", "桃色", "橙色")
#let col-x = (15, 165, 315, 465, 610)
#let row-y = (490, 795, 1100, 1405)

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // ============ 顶部三格 ============
  frame(15, 10, 248, 470)
  C(25, 22, "果冻豆", sz: 27)
  C(25, 52, "导致痤疮！", sz: 27)
  C(115, 98, "科学家！", sz: 26)
  C(115, 128, "快研究！", sz: 26)
  CL(160, 175, ("可我们在玩", "《我的世界》！"), sz: 11, lh: 15)
  C(168, 240, "……好吧。", sz: 16)
  person(75, 300, hair: true, glasses: true)
  person(168, 310, arm: 1)

  frame(265, 10, 492, 470)
  CL(272, 20, ("未发现", "果冻豆与痤疮", "有关联", "（P > 0.05）。"), sz: 26, lh: 28)
  person(355, 285, glasses: true)
  person(425, 285, hair: true, glasses: true)
  draw.rect(P(392, 385), P(414, 432), fill: white, stroke: (paint: black, thickness: 0.9pt))

  frame(512, 10, 762, 470)
  C(520, 20, "那就盖棺定论了。", sz: 24)
  CL(565, 68, ("我听说只有", "某种颜色", "才会导致痤疮。"), sz: 22, lh: 26)
  C(530, 162, "科学家！", sz: 25)
  CL(688, 192, ("不过……", "《我的世界》！"), sz: 12, lh: 15)
  person(605, 275)
  person(680, 290, hair: true, arm: 1)

  // ============ 20 个小分镜 ============
  for (i, col) in colors.enumerate() {
    let cx = col-x.at(calc.rem(i, 5))
    let ry = row-y.at(calc.quo(i, 5))
    if col == "绿色" {
      // GREEN 面板：发现了显著关联（P < 0.05），分镜略微倾斜
      draw.line(P(cx, ry + 20), P(cx + 130, ry + 5), P(cx + 132, ry + 252), P(cx + 3, ry + 260), close: true,
        fill: white, stroke: (paint: black, thickness: 1.0pt))
      C(cx + 12, ry + 28, "发现了", sz: 11.5)
      C(cx + 12, ry + 46, "关联：", sz: 11.5)
      C(cx + 12, ry + 64, "绿色果冻豆", sz: 11.5)
      C(cx + 12, ry + 82, "与痤疮", sz: 11.5)
      C(cx + 12, ry + 100, "（P < 0.05）。", sz: 11.5)
      C(cx + 8, ry + 125, "什么！", sz: 13)
      person(cx + 55, ry + 160, h: 80, glasses: true)
      person(cx + 88, ry + 160, h: 80, hair: true, glasses: true)
    } else {
      frame(cx, ry, cx + 130, ry + 255)
      C(cx + 8, ry + 9, "未发现", sz: 11.5)
      C(cx + 8, ry + 27, "关联：", sz: 11.5)
      C(cx + 8, ry + 45, col + "果冻豆", sz: 11.5)
      C(cx + 8, ry + 63, "与痤疮", sz: 11.5)
      C(cx + 8, ry + 81, "（P > 0.05）。", sz: 11.5)
      person(cx + 48, ry + 150, h: 80, glasses: true)
      person(cx + 86, ry + 150, h: 80, hair: true, glasses: true)
      draw.rect(P(cx + 60, ry + 192), P(cx + 72, ry + 220), fill: white, stroke: (paint: black, thickness: 0.7pt))
    }
  }

  // ============ 报纸 ============
  draw.rect(P(190, 1665), P(580, 2105), fill: white, stroke: (paint: black, thickness: 1.6pt))
  draw.rect(P(197, 1672), P(573, 2098), fill: none, stroke: (paint: black, thickness: 0.7pt))
  // 报头
  CL(330, 1690, ("新闻",), sz: 44, lh: 40, anchor: "north-west")
  draw.line(P(235, 1705), P(310, 1705), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(235, 1715), P(310, 1715), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(425, 1705), P(525, 1705), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(425, 1715), P(525, 1715), stroke: (paint: black, thickness: 1.6pt))
  // 大标题
  C(240, 1748, "绿色果冻豆", sz: 36)
  C(225, 1788, "被指导致", sz: 36)
  C(245, 1828, "痤疮！", sz: 36)
  // 左侧小标题与波浪线
  C(235, 1870, "95% 置信度", sz: 22)
  C(235, 1930, "仅 5% 概率", sz: 17)
  C(235, 1950, "属于巧合！", sz: 17)
  // 右侧图框与绿色果冻豆
  draw.rect(P(430, 1850), P(560, 1962), fill: white, stroke: (paint: black, thickness: 1.0pt))
  let bean(x, y, r) = {
    draw.circle(P(x, y), radius: (r * 1.25 * u, r * 0.72 * u), fill: rgb(40, 150, 60), stroke: (paint: black, thickness: 0.8pt))
  }
  bean(472, 1878, 18)
  bean(512, 1905, 20)
  bean(458, 1922, 19)
  C(455, 1972, "科学家。", sz: 14)
  // 底部模拟正文的波浪线
  for i in range(4) {
    let yy = 1985 + i * 20
    draw.line(P(230, yy), P(405, yy), stroke: (paint: black, thickness: 0.6pt))
  }
  for i in range(3) {
    let yy = 2005 + i * 20
    draw.line(P(430, yy), P(550, yy), stroke: (paint: black, thickness: 0.6pt))
  }
})
