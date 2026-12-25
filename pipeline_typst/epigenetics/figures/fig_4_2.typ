// 图 4.2：哺乳类、果蝇与线虫的 X 染色体剂量补偿机制比较
#set page(width: 12cm, height: (12 * 1331 / 1023) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1023
#let H = 1331
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let cell-c = rgb("#f5f0c0")

// 细胞圆（居中文字、染色体）
#let cell(cx, cy) = {
  draw.circle(P(cx, cy), radius: 105 * u, fill: cell-c, stroke: 2.4pt + ink)
}

// 竖条染色体（圆角矩形，带颜色渐变）
#let xbar(cx, ytop, ybot, col1, col2) = {
  draw.rect(P(cx - 14, ytop), P(cx + 14, ybot), radius: 11 * u,
    fill: gradient.linear(col1, col2, angle: 90deg), stroke: 1.8pt + ink)
}

// Y 染色体小方块
#let ybox(cx, cy, col1, col2) = {
  draw.rect(P(cx - 15, cy - 22), P(cx + 15, cy + 22), radius: 9 * u,
    fill: gradient.linear(col1, col2, angle: 90deg), stroke: 1.8pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  draw.content(P(352, 50), text(size: 9pt, "雌性"), anchor: "center")
  draw.content(P(760, 50), text(size: 9pt, "雄性"), anchor: "center")

  // 行标签
  draw.content(P(110, 225), text(size: 9pt, "哺乳动物"), anchor: "center")
  draw.content(P(110, 615), text(size: 9pt, "果蝇"), anchor: "center")
  draw.content(P(110, 1005), text(size: 9pt, "秀丽隐杆线虫"), anchor: "center")

  // ===== 哺乳类 =====
  cell(352, 225)
  xbar(330, 145, 275, rgb("#f5e8a0"), rgb("#e8d040"))
  xbar(388, 145, 275, rgb("#f5c0d0"), rgb("#e02020"))
  draw.content(P(338, 302), text(size: 9pt, "Xa"), anchor: "center")
  draw.content(P(396, 302), text(size: 9pt, "Xi"), anchor: "center")
  cell(760, 225)
  xbar(730, 145, 275, rgb("#f5e8a0"), rgb("#e8d040"))
  ybox(802, 215, rgb("#f5e8a0"), rgb("#e8d040"))
  draw.content(P(737, 305), text(size: 9pt, "X"), anchor: "center")
  draw.content(P(806, 305), text(size: 9pt, "Y"), anchor: "center")
  draw.content(P(352, 392), text(size: 9pt)[X 染色体\ 失活], anchor: "center")

  // ===== 果蝇 =====
  cell(352, 615)
  xbar(330, 535, 665, rgb("#f5e8a0"), rgb("#e8d040"))
  xbar(388, 535, 665, rgb("#f5e8a0"), rgb("#e8d040"))
  draw.content(P(338, 692), text(size: 9pt, "X"), anchor: "center")
  draw.content(P(396, 692), text(size: 9pt, "X"), anchor: "center")
  cell(760, 615)
  xbar(730, 535, 665, rgb("#c8e8c0"), rgb("#4a9a4a"))
  ybox(802, 605, rgb("#f5e8a0"), rgb("#e8d040"))
  draw.content(P(737, 692), text(size: 9pt, "X"), anchor: "center")
  draw.content(P(806, 692), text(size: 9pt, "Y"), anchor: "center")
  draw.content(P(775, 784), text(size: 9pt)[雄性 X 染色体的\ 超转录], anchor: "center")

  // ===== 线虫 =====
  cell(352, 1005)
  xbar(330, 925, 1055, rgb("#f5e0c0"), rgb("#d87830"))
  xbar(388, 925, 1055, rgb("#f5e0c0"), rgb("#d87830"))
  draw.content(P(338, 1082), text(size: 9pt, "X"), anchor: "center")
  draw.content(P(396, 1082), text(size: 9pt, "X"), anchor: "center")
  cell(760, 1005)
  xbar(742, 925, 1055, rgb("#f5e8a0"), rgb("#e8d040"))
  draw.content(P(749, 1082), text(size: 9pt, "X"), anchor: "center")
  draw.content(P(352, 1164), text(size: 9pt)[雌雄同体中\ 两条 X 染色体的低转录], anchor: "center")
})
