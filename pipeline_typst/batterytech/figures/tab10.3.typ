// =====================================================================
// 表 10.3 —— 常见钠电负极材料性能对比（CeTZ 手工重绘）
// 原图：figures/tab10.3.png（1382×277 px）
// 图例：绿色笑脸 = 好，橙色平脸 = 中，红色哭脸 = 差。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 277
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三种评价表情的配色（取自原图）
#let c-green = rgb("#9adf87")
#let c-red = rgb("#c45259")
#let c-orange = rgb("#d89e52")
#let c-ink = rgb("#4a4a4a")

// 表情圆脸：kind = "happy" | "neutral" | "sad"
#let face(cx, cy, kind, r: 24) = {
  let fill = if kind == "happy" { c-green } else if kind == "neutral" { c-orange } else { c-red }
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 1pt + c-ink)
  draw.circle(P(cx - 8, cy - 5), radius: 2.7 * u, fill: c-ink, stroke: none)
  draw.circle(P(cx + 8, cy - 5), radius: 2.7 * u, fill: c-ink, stroke: none)
  if kind == "happy" {
    draw.bezier(P(cx - 10, cy + 3), P(cx - 8, cy + 14), P(cx + 8, cy + 14), P(cx + 10, cy + 3), stroke: 1pt + c-ink)
  } else if kind == "sad" {
    draw.bezier(P(cx - 10, cy + 13), P(cx - 8, cy + 3), P(cx + 8, cy + 3), P(cx + 10, cy + 13), stroke: 1pt + c-ink)
  } else {
    draw.line(P(cx - 9, cy + 8), P(cx + 9, cy + 8), stroke: 1pt + c-ink)
  }
}

// 表头（居中）
#let hd(x, y, body, size: 9.5pt) = draw.content(P(x, y), text(size: size, weight: "bold", body), anchor: "center")
// 行标签（左对齐粗体）
#let rl(x, y, body) = draw.content(P(x, y), text(size: 10pt, weight: "bold", body), anchor: "west")

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 交替行底色（第 1、3 行为浅灰）
  draw.rect(P(4, 64), P(1378, 136), fill: rgb("#e9e9e7"), stroke: none)
  draw.rect(P(4, 200), P(1378, 272), fill: rgb("#e9e9e7"), stroke: none)
  // 表头下方分隔线
  draw.line(P(4, 52), P(1378, 52), stroke: 1.2pt + black)

  // 表头：9 种负极材料
  hd(90, 22, [材料], size: 10.5pt)
  hd(341, 20, [硬碳], size: 9pt)
  hd(466, 22, [石墨])
  hd(596, 22, [Sn/C])
  hd(723, 22, [P/C])
  hd(847, 22, [Sb/C])
  hd(967, 22, [TiO#sub[2]])
  hd(1091, 22, [Na#sub[2]TiO#sub[3]])
  hd(1207, 22, [MoS#sub[2]/C])
  hd(1319, 22, [Sb#sub[2]O#sub[3]/C])

  // 行标签
  rl(40, 100, [能量])
  rl(40, 168, [倍率])
  rl(18, 234, [成本/可持续性])

  // 第 1 行：Energy
  // 顺序：HC, Graphite, Sn/C, P/C, Sb/C, TiO2, Na2TiO3, MoS2/C, Sb2O3/C
  face(341, 101, "happy")
  face(466, 101, "sad")
  face(596, 101, "happy")
  face(720, 104, "happy")
  face(847, 103, "happy")
  face(967, 99, "sad")
  face(1093, 103, "sad")
  face(1207, 100, "neutral")
  face(1319, 99, "neutral")

  // 第 2 行：Rate
  face(341, 169, "sad")
  face(466, 170, "happy")
  face(597, 172, "happy")
  face(723, 172, "happy")
  face(847, 173, "happy")
  face(966, 169, "neutral")
  face(1090, 169, "neutral")
  face(1207, 168, "sad")
  face(1319, 168, "neutral")

  // 第 3 行：Cost/Sustainability
  face(342, 236, "happy")
  face(466, 237, "neutral")
  face(597, 236, "happy")
  face(726, 240, "happy")
  face(848, 236, "sad")
  face(966, 237, "happy")
  face(1093, 237, "happy")
  face(1208, 234, "sad")
  face(1322, 236, "sad")
})
