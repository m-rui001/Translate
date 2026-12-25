// =====================================================================
// 表 10.2 —— 常见钠电正极材料性能对比（CeTZ 手工重绘）
// 原图：figures/tab10.2.png（1200×337 px）
// 图例：绿色笑脸 = 好，橙色平脸 = 中，红色哭脸 = 差。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 337
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三种评价表情的配色（取自原图）
#let c-green = rgb("#9adf87")
#let c-red = rgb("#c45259")
#let c-orange = rgb("#d89e52")
#let c-ink = rgb("#4a4a4a")

// 表情圆脸：kind = "happy" | "neutral" | "sad"
#let face(cx, cy, kind, r: 27) = {
  let fill = if kind == "happy" { c-green } else if kind == "neutral" { c-orange } else { c-red }
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: 1pt + c-ink)
  // 眼睛
  draw.circle(P(cx - 9, cy - 6), radius: 3.1 * u, fill: c-ink, stroke: none)
  draw.circle(P(cx + 9, cy - 6), radius: 3.1 * u, fill: c-ink, stroke: none)
  // 嘴：微笑 / 直线 / 撇嘴
  if kind == "happy" {
    draw.bezier(P(cx - 12, cy + 4), P(cx - 10, cy + 17), P(cx + 10, cy + 17), P(cx + 12, cy + 4), stroke: 1.1pt + c-ink)
  } else if kind == "sad" {
    draw.bezier(P(cx - 12, cy + 15), P(cx - 10, cy + 3), P(cx + 10, cy + 3), P(cx + 12, cy + 15), stroke: 1.1pt + c-ink)
  } else {
    draw.line(P(cx - 11, cy + 10), P(cx + 11, cy + 10), stroke: 1.1pt + c-ink)
  }
}

// 单元格：一个或两个并列表情（原图中“/”分隔两种状况）
#let pair(cx, cy, kinds) = {
  if kinds.len() == 2 {
    face(cx - 43, cy, kinds.at(0))
    // 斜杠分隔
    draw.line(P(cx - 6, cy + 20), P(cx + 6, cy - 20), stroke: 2pt + black)
    face(cx + 44, cy, kinds.at(1))
  } else {
    face(cx, cy, kinds.at(0))
  }
}

// 表头文字
#let hd(x, y, body, size: 11.5pt) = draw.content(P(x, y), text(size: size, weight: "bold", body), anchor: "center")
// 行标签（左对齐，粗体）
#let rl(x, y, body) = draw.content(P(x, y), text(size: 12pt, weight: "bold", body), anchor: "west")

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 交替行底色（第 1、3 行为浅灰）
  draw.rect(P(8, 82), P(1192, 162), fill: rgb("#e9e9e7"), stroke: none)
  draw.rect(P(8, 250), P(1192, 330), fill: rgb("#e9e9e7"), stroke: none)
  // 上下分隔线
  draw.line(P(8, 65), P(1192, 65), stroke: 1.2pt + black)

  // 表头
  hd(100, 30, [材料])
  hd(384, 30, [O3 NaMO#sub[2]])
  hd(575, 30, [P2 Na#sub[x]MO#sub[2]])
  hd(742, 30, [PBA])
  hd(918, 30, [NVP])
  hd(1100, 30, [NVPF])

  // 行标签
  rl(55, 122, [能量（V/G）])
  rl(108, 207, [倍率])
  rl(30, 292, [成本/可持续性])

  // 第 1 行：Energy (V/G)
  pair(384, 129, ("happy",))
  pair(571, 130, ("sad",))
  pair(750, 129, ("sad", "happy"))
  pair(924, 128, ("sad",))
  pair(1106, 129, ("neutral", "happy"))

  // 第 2 行：Rate
  pair(384, 214, ("sad",))
  pair(570, 213, ("happy",))
  pair(746, 213, ("happy",))
  pair(920, 212, ("neutral",))
  pair(1103, 208, ("happy",))

  // 第 3 行：Cost/Sustainability
  pair(384, 294, ("happy",))
  pair(570, 292, ("happy",))
  pair(746, 296, ("happy",))
  pair(921, 292, ("sad",))
  pair(1108, 291, ("sad",))
})
