// 图 8.9：组蛋白乙酰化/去乙酰化失衡与肿瘤抑制基因、癌基因表达
#set page(width: 13cm, height: (13 * 1246 / 1401) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1401
#let H = 1246
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let grey = rgb("#9a9a9a")
#let blue = rgb("#5a7ab0")
#let orange = rgb("#e8902a")

// 核小体（灰球 + 黑色缠绕 DNA + 灰色尾）
#let nuc(x, y) = {
  for (a, b, c) in (((x - 30, y - 24), (x - 58, y - 50), (x - 34, y - 48)),
                    ((x - 26, y + 30), (x - 52, y + 50), (x - 36, y + 58)),
                    ((x + 28, y + 26), (x + 54, y + 40), (x + 44, y + 48))) {
    draw.bezier(P(..a), P(..b), P(x + 4, y), P(..c), stroke: (paint: grey, thickness: 3pt))
  }
  draw.circle(P(x, y), radius: 38 * u, fill: rgb("#d0d0d0"), stroke: 2pt + rgb("#888888"))
  draw.circle(P(x - 6, y - 4), radius: 31 * u, fill: rgb("#e2e2e2"), stroke: none)
  draw.bezier(P(x - 32, y + 24), P(x + 9, y - 36), P(x - 45, y - 10), P(x + 20, y - 32), stroke: 3.2pt + ink)
  draw.bezier(P(x + 7, y + 36), P(x + 32, y - 22), P(x - 10, y + 45), P(x + 40, y + 2), stroke: 3.2pt + ink)
}

// 染色质链
#let chain(xs, y) = {
  draw.bezier(P(xs.first() - 48, y + 6), P(xs.last() + 46, y - 4),
    P(xs.at(1), y + 28), P(xs.at(2), y + 20), stroke: 3.4pt + ink)
  for x in xs { nuc(x, y) }
}

// Ac 标签（蓝色小圆角块 + 细连线）
#let ac(x, ytop, ybase) = {
  draw.line(P(x, ytop + 14), P(x, ybase - 20), stroke: 2pt + rgb("#7a8a9a"))
  draw.rect(P(x - 19, ytop), P(x + 19, ytop + 28), radius: 4 * u, fill: rgb("#8ab8e8"), stroke: 1pt + rgb("#4a6a9a"))
  draw.content(P(x, ytop + 14), text(size: 9pt, "Ac"), anchor: "center")
}

// 橙色 T 形（抑制）
#let tbar(x, ytop, ybase) = {
  draw.line(P(x, ytop), P(x, ybase), stroke: 6pt + orange)
  draw.line(P(x - 22, ytop), P(x + 22, ytop), stroke: 6pt + orange)
}

// 转录箭头
#let tarrow(x, y0, ytop, x2) = {
  draw.line(P(x, y0), P(x, ytop), P(x2, ytop), stroke: (paint: ink, thickness: 3.4pt), mark: (end: "stealth", scale: 1.2, fill: ink))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：乙酰化循环 =================
  draw.content(P(420, 42), text(size: 15pt, fill: blue, "组蛋白乙酰化"), anchor: "center")
  draw.content(P(905, 42), text(size: 15pt, fill: orange, "组蛋白去乙酰化"), anchor: "center")
  // HAT / HDAC 框
  draw.rect(P(330, 75), P(545, 195), radius: 18 * u, fill: rgb("#cfe0f0"), stroke: 1.8pt + rgb("#7a9ab8"))
  draw.content(P(438, 135), text(size: 14pt, "HAT"), anchor: "center")
  draw.rect(P(790, 75), P(1005, 195), radius: 18 * u, fill: rgb("#fbe0c8"), stroke: 1.8pt + rgb("#e0a060"))
  draw.content(P(898, 135), text(size: 14pt, "HDAC"), anchor: "center")
  // 弧形转化箭头
  draw.bezier(P(555, 135), P(775, 128), P(630, 255), P(720, 255), stroke: (paint: ink, thickness: 8pt), mark: (end: "stealth", scale: 2.2, fill: ink))

  // 顶部染色质（高乙酰化）
  chain((448, 610, 770, 930), 375)
  for x in (490, 650, 808, 965) { ac(x, 250, 355) }

  // ================= 中部：低/高乙酰化 =================
  draw.content(P(315, 508), text(size: 14pt, weight: "bold", "低乙酰化水平"), anchor: "center")
  draw.content(P(1070, 508), text(size: 14pt, weight: "bold", "高乙酰化水平"), anchor: "center")
  draw.line(P(680, 502), P(680, 1210), stroke: (paint: ink, thickness: 4.4pt, dash: "dashed"))

  // 中央 HAT / HDAC 框
  draw.rect(P(575, 585), P(788, 705), radius: 18 * u, fill: rgb("#cfe0f0"), stroke: 1.8pt + rgb("#7a9ab8"))
  draw.content(P(682, 645), text(size: 14pt, "HAT"), anchor: "center")
  draw.rect(P(575, 770), P(788, 890), radius: 18 * u, fill: rgb("#fbe0c8"), stroke: 1.8pt + rgb("#e0a060"))
  draw.content(P(682, 830), text(size: 14pt, "HDAC"), anchor: "center")

  // 左侧文字
  draw.content(P(315, 615), text(size: 11pt, "突变（如功能丧失）"), anchor: "center")
  draw.content(P(400, 662), text(size: 11pt, "低表达"), anchor: "center")
  draw.content(P(420, 800), text(size: 11pt, "高表达"), anchor: "center")
  draw.content(P(380, 847), text(size: 11pt, "异常募集"), anchor: "center")
  // 右侧文字
  draw.content(P(1070, 615), text(size: 11pt, "突变（如致癌融合）"), anchor: "center")
  draw.content(P(980, 662), text(size: 11pt, "高表达"), anchor: "center")
  draw.content(P(1000, 706), text(size: 11pt, "异常募集"), anchor: "center")
  draw.content(P(1070, 800), text(size: 11pt, "突变（如功能丧失）"), anchor: "center")
  draw.content(P(980, 847), text(size: 11pt, "低表达"), anchor: "center")

  // ================= 底部左侧：肿瘤抑制基因（低乙酰化，沉默） =================
  chain((80, 230, 390, 550), 1095)
  tbar(370, 960, 1080)
  draw.content(P(320, 1185), text(size: 15pt, "抑癌基因"), anchor: "center")

  // ================= 底部右侧：癌基因（高乙酰化，激活） =================
  chain((830, 990, 1150, 1310), 1095)
  for x in (885, 1045, 1325) { ac(x, 985, 1080) }
  tarrow(1135, 1090, 965, 1200)
  draw.content(P(1075, 1185), text(size: 15pt, "癌基因"), anchor: "center")
})
