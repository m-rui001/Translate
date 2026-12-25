// =====================================================================
// p27_f1 —— 从 POI 签到数据到 GAMA ABM 模拟的流程（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p27_f1.png（1089×245 px）
// 从左到右：POI 签到数据库 → 数据分析与频繁项集挖掘 → ABM 参数
// → GAMA ABM 模拟 → 模拟 POI 签到数据库；底部双向 compare 连线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1089×245，宽 15 cm
#let u = 15 / 1089
#set page(width: 15cm, height: 245 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#333333")
#let edge = rgb("#9a9a9a")
#let fill-cyl = rgb("#d9d9d9")
#let fill-top = rgb("#e9e9e9")
#let fill-box = rgb("#f5f5f5")
#let fill-side = rgb("#ececec")
#let arr = (end: "stealth", fill: ink, scale: 0.55)
#let st = 1.2pt + ink

// 圆柱（数据库）轮廓：上/下椭圆 + 两侧竖线
#let cylinder(cx, rx, top-y, bot-y, body-lines, fs: 9.2pt) = {
  // 先画底部椭圆，再用筒身矩形盖住上半，只露出底部下弧
  draw.circle(P(cx, bot-y), radius: (rx * u, rx * 0.18 * u), fill: fill-cyl, stroke: 1pt + edge)
  draw.rect(P(cx - rx, top-y), P(cx + rx, bot-y), fill: fill-cyl, stroke: none)
  draw.line(P(cx - rx, top-y), P(cx - rx, bot-y), stroke: 1pt + edge)
  draw.line(P(cx + rx, top-y), P(cx + rx, bot-y), stroke: 1pt + edge)
  draw.circle(P(cx, top-y), radius: (rx * u, rx * 0.18 * u), fill: fill-top, stroke: 1pt + edge)
  draw.content(P(cx, (top-y + bot-y) / 2 + 2), anchor: "center",
    text(size: fs, fill: ink, body-lines.join([#linebreak()])))
}

#context canvas({
  draw.rect(P(0, 0), P(1089, 245), fill: white, stroke: none)

  // ---- 左侧：POI 签到数据圆柱 ----
  cylinder(138, 112, 38, 210, ([POI], [check-in], [data]), fs: 9.2pt)

  // ---- 分析与挖掘箭头及说明 ----
  draw.line(P(256, 152), P(318, 152), stroke: st, mark: arr)
  draw.content(P(287, 126), anchor: "center", text(size: 5.4pt, fill: ink)[
    Data analysis &#linebreak()Frequent itemset#linebreak()mining
  ])

  // ---- 叠放的 ABM 参数卡片（三层偏移） ----
  for k in (2, 1, 0) {
    let ox = k * 7
    let oy = -k * 7
    draw.rect(P(335 + ox, 70 + oy), P(555 + ox, 180 + oy), fill: fill-box,
      stroke: 0.9pt + edge, radius: 0.03)
  }
  draw.content(P(342, 98), anchor: "west", text(size: 8.8pt, fill: ink, "ABM params"))
  draw.content(P(345, 120), anchor: "north-west", text(size: 6.2pt, fill: ink)[
    - no. people#linebreak()- POIs/day#linebreak()- POI selection
  ])

  // ---- 箭头：参数 → 模拟 ----
  draw.line(P(570, 152), P(622, 152), stroke: st, mark: arr)

  // ---- GAMA ABM 模拟 3D 盒 ----
  // 正面
  draw.rect(P(628, 70), P(802, 185), fill: fill-box, stroke: 0.9pt + edge)
  // 顶面
  draw.line(P(628, 70), P(662, 48), P(836, 48), P(802, 70), close: true, fill: fill-side, stroke: 0.9pt + edge)
  // 右侧面
  draw.line(P(802, 70), P(836, 48), P(836, 163), P(802, 185), close: true, fill: fill-side, stroke: 0.9pt + edge)
  draw.content(P(646, 98), anchor: "west", text(size: 8.8pt, fill: ink)[
    GAMA ABM#linebreak()simulations
  ])
  draw.content(P(640, 140), anchor: "north-west", text(size: 6.0pt, fill: ink)[
    multiple runs of#linebreak()1-day simulation
  ])

  // ---- 箭头：模拟 → 结果数据 ----
  draw.line(P(840, 152), P(888, 152), stroke: st, mark: arr)

  // ---- 右侧：模拟 POI 签到数据圆柱 ----
  cylinder(982, 87, 38, 210, ([Simulated], [POI], [check-in], [data]), fs: 9.2pt)

  // ---- 底部 compare 连线（两端向上箭头） ----
  draw.line(P(95, 222), P(95, 232), stroke: st, mark: (end: "stealth", fill: ink, scale: 0.5))
  draw.line(P(95, 232), P(1010, 232), stroke: st)
  draw.line(P(1010, 232), P(1010, 222), stroke: st, mark: (end: "stealth", fill: ink, scale: 0.5))
  draw.content(P(558, 226), anchor: "center", text(size: 6.8pt, fill: ink, "compare"))
})
