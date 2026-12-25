// =====================================================================
// 图 5.37 —— 各探方、各时期植物遗存构成饼图矩阵
// 原图：figures/fig_5.37.jpg（489×382）
// 说明：列为 Trench C / G / H / I，行为 Pre-Pottery Neolithic / Neolithic /
//       Chalcolithic；共 10 幅饼图，每幅上方标出样本数比值（如 3:186）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 489
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

// 图例 8 类及其颜色
#let cols = (
  rgb("#f2e85c"), // Barley
  rgb("#5b9bd5"), // Glume wheat
  rgb("#595959"), // Naked wheat
  rgb("#d9a3c4"), // Cerealia
  rgb("#f08a4b"), // Wild fruits
  rgb("#3fbf9f"), // Wild grasses
  rgb("#7e5fa6"), // Wild pulses
  rgb("#111111"), // Other wild species
)
#let names = ("大麦", "带稃小麦", "裸小麦", "禾谷类", "野生果实", "野生禾草", "野生豆类", "其他 野生 物种")

#let pie(cx, cy, r, fracs) = {
  let acc = -calc.pi / 2
  for (i, f) in fracs.enumerate() {
    if f > 0.001 {
      let sw = 2 * calc.pi * f
      let n = 14
      let pts = (P(cx, cy),)
      for k in range(0, n + 1) {
        let a = acc + sw * k / n
        pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      draw.line(..pts, close: true, fill: cols.at(i), stroke: (paint: rgb("#333333"), thickness: 0.3pt))
      acc += sw
    }
  }
}

// 每幅：(圆心x, 圆心y, 半径, 标签, 8 类比例)
#let pies = (
  (198, 96, 47, "3:186", (0.00, 0.03, 0.19, 0.03, 0.05, 0.07, 0.63, 0.00)),
  (307, 96, 47, "4:279", (0.00, 0.02, 0.28, 0.00, 0.02, 0.03, 0.65, 0.00)),
  (418, 96, 47, "2:38", (0.00, 0.03, 0.00, 0.00, 0.12, 0.00, 0.85, 0.00)),
  (71, 213, 47, "2:773", (0.01, 0.21, 0.14, 0.05, 0.00, 0.49, 0.10, 0.00)),
  (198, 213, 47, "2:62", (0.02, 0.42, 0.20, 0.00, 0.04, 0.24, 0.08, 0.00)),
  (307, 213, 47, "1:37", (0.07, 0.20, 0.19, 0.22, 0.10, 0.12, 0.10, 0.00)),
  (71, 320, 47, "7:341", (0.02, 0.61, 0.02, 0.05, 0.02, 0.08, 0.18, 0.02)),
  (198, 320, 47, "2:88", (0.01, 0.25, 0.02, 0.05, 0.04, 0.52, 0.07, 0.04)),
  (307, 320, 47, "3:89", (0.01, 0.58, 0.02, 0.12, 0.09, 0.12, 0.05, 0.01)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 列标题
  for (i, t) in ("探沟 C", "探沟 G", "探沟 H", "探沟 I").enumerate() {
    let x = (71, 198, 307, 418).at(i)
    draw.content(P(x, 10), text(size: 8pt)[#t], anchor: "center")
  }
  // 行标题（左侧竖排）
  let rows = (("Pre-陶器", "新石器时代", 96), ("新石器时代", "", 213), ("铜石并用时代", "", 320))
  for r in rows {
    draw.content(P(8, r.at(2)), rotate(-90deg, reflow: true, text(size: 7.4pt)[#r.at(0) #r.at(1)]), anchor: "center")
  }

  // 饼图及样本比值
  for p in pies {
    let (cx, cy, r, lab, fr) = p
    pie(cx, cy, r, fr)
    draw.content(P(cx, cy - r - 10), text(size: 6.8pt)[#lab], anchor: "center")
  }

  // 右下角图例
  let lx = 378
  let ly = 238
  for (i, nm) in names.enumerate() {
    let y = ly + i * 14.5
    draw.rect(P(lx, y - 5), P(lx + 10, y + 5), fill: cols.at(i), stroke: (paint: rgb("#333333"), thickness: 0.3pt))
    draw.content(P(lx + 14, y), text(size: 6.4pt)[#nm], anchor: "west")
  }
})