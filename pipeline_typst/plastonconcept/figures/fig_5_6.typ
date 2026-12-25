// =====================================================================
// 图 5.6 —— 刃位错核心的原子排列示意（滑移面两侧晶格错排）
// 原图：figures/fig_5_6.png（670×510 px）
// 上半部 5 行 × 13 列原子，下半部 5 行 × 12 列原子（多出的一列半原子面终止于滑移面）；
// 滑移面为 y≈254 的水平虚线（右侧带 x 轴箭头），行间以竖直细线相连，核心区连接线倾斜。
// 原子为带径向高光的灰度球（矢量渐变近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 670
#let H = 510
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "en")

#let ink = rgb("#222222")
#let line-grey = rgb("#a8a8a8")

// —— 原子中心坐标（按原图量取）——
#let rows-top = (30, 80, 130, 180, 230)
#let rows-bot = (284, 333, 382, 431, 480)
#let cols-top = (46, 90, 134.5, 181, 225.5, 275.5, 323.5, 372, 422, 466.5, 513, 557.5, 602)
#let cols-bot = (46, 96, 146, 198, 248, 298, 350, 400, 450, 502, 552, 602)
#let R = 18.5          // 原子半径（像素）

// 单个原子：径向渐变球 + 深灰轮廓
#let atom(cx, cy) = {
  draw.circle(
    P(cx, cy),
    radius: R * u,
    fill: gradient.radial(
      center: (32%, 36%),
      radius: 88%,
      (rgb("#ffffff"), 0%),
      (rgb("#bdbdbd"), 30%),
      (rgb("#696969"), 72%),
      (rgb("#3c3c3c"), 100%),
    ),
    stroke: rgb("#3f3f3f") + 0.9pt,
  )
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // —— 1) 先画层间连接线（原子背后部分）——
  // 上半部各列竖线
  for x in cols-top {
    draw.line(P(x, rows-top.at(0)), P(x, rows-top.at(-1)), stroke: line-grey + 1.0pt)
  }
  // 下半部各列竖线
  for x in cols-bot {
    draw.line(P(x, rows-bot.at(0)), P(x, rows-bot.at(-1)), stroke: line-grey + 1.0pt)
  }
  // 各行水平键（原图原子间可见水平连接线，被不透明球遮挡后仅露出球间短段）
  for y in rows-top {
    draw.line(P(cols-top.at(0), y), P(cols-top.at(-1), y), stroke: line-grey + 0.9pt)
  }
  for y in rows-bot {
    draw.line(P(cols-bot.at(0), y), P(cols-bot.at(-1), y), stroke: line-grey + 0.9pt)
  }
  // 滑移面附近：上排（y=230）与下排首排之间的连接
  // 右端 602 列上下重合 → 竖直线；其余按上下列位置倾斜连接
  for i in range(cols-bot.len()) {
    let xt = cols-top.at(i)
    let xb = cols-bot.at(i)
    draw.line(P(xt, 230), P(xb, 284), stroke: line-grey + 1.0pt)
  }
  // 顶端多出的一列（第 13 列，x=602）在 y=230 终止于滑移面（刃位错半原子面）
  draw.line(P(602, 230), P(602, 254), stroke: line-grey + 1.0pt)

  // —— 2) 原子球 ——
  for y in rows-top {
    for x in cols-top { atom(x, y) }
  }
  for y in rows-bot {
    for x in cols-bot { atom(x, y) }
  }

  // —— 3) 原子前方的连接线（灰线穿过球心，半透明叠加）——
  let over = rgb("#777777").transparentize(55%)
  for x in cols-top {
    draw.line(P(x, rows-top.at(0)), P(x, rows-top.at(-1)), stroke: over + 0.8pt)
  }
  for x in cols-bot {
    draw.line(P(x, rows-bot.at(0)), P(x, rows-bot.at(-1)), stroke: over + 0.8pt)
  }

  // —— 4) 滑移面虚线（y=254，x=13…537）——
  draw.line(
    P(13, 254), P(537, 254),
    stroke: (paint: ink, thickness: 1.3pt, dash: (9.5pt, 4.5pt)),
  )

  // —— 5) 右侧 x 轴箭头（y=254，线体 x=530…642，三角头到 653）——
  draw.line(P(530, 254), P(640, 254), stroke: ink + 1.1pt)
  draw.line(P(653, 254), P(642, 247.5), P(642, 260.5), close: true, fill: ink, stroke: ink + 0.5pt)

  // 轴标 x（斜体）
  draw.content(P(649, 227), text(size: 12pt, style: "italic")[x], anchor: "center")
})
