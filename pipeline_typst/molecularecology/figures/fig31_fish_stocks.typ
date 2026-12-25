// =====================================================================
// 图 31  过度捕捞的鱼类种群比例（Our World in Data 柱状图，2017）
// 原图：pipeline_typst/molecularecology/figures/fig31_fish_stocks.png（850×600 px）
// 各区域/全球鱼类种群中“被过度开发”的百分比，按从高到低排序。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 850
#let H = 600 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(850, 600), fill: white, stroke: none)

  let blue = rgb("#6a9cc4")
  // 数据：区域名、比例（%）
  let data = (
    ("Mediterranean and Black Sea", 62.5),
    ("Southeast Pacific", 54.55),
    ("Southwest Atlantic", 53.33),
    ("Northwest Central Atlantic", 43.75),
    ("Eastern Central Atlantic", 42.86),
    ("Western Central Atlantic", 38.6),
    ("Northwest Pacific", 34.62),
    ("World", 34.15),
    ("Southeast Central Atlantic", 32.35),
    ("Western Indian Ocean", 31.71),
    ("Eastern Indian Ocean", 31.37),
    ("Western Central Pacific", 22.45),
    ("Northeast Central Atlantic", 20.69),
    ("Northeast Pacific", 16.13),
    ("Southwest Pacific", 15.38),
    ("Eastern Central Pacific", 13.33),
  )

  // 绘图区
  let x0 = 250
  let x1 = 760
  let y0 = 120
  let y1 = 500
  let maxv = 60.0

  // 标题
  tx(P(505, 28), "Share of fish stocks that are overexploited, 2017", size: 11pt)
  tx(P(505, 48), "Fish stocks are overexploited when fish catch exceeds the maximum sustainable yield (MSY)¹ — the rate at which fish populations can regenerate.", size: 6.2pt, fill: rgb("#555555"))

  // 网格线与刻度
  for v in (0, 10, 20, 30, 40, 50, 60) {
    let x = x0 + (x1 - x0) * v / maxv
    ln(P(x, y0 - 8), P(x, y1), thick: 0.4pt, fill: rgb("#dddddd"))
    tx(P(x, y1 + 12), str(v) + "%", size: 6.5pt, fill: rgb("#555555"))
  }

  // 柱
  let n = data.len()
  let bh = (y1 - y0) / n
  for (i, (name, v)) in data.enumerate() {
    let yc = y0 + bh * (i + 0.5)
    let bw = (x1 - x0) * v / maxv
    rc(P(x0, yc - bh * 0.32), P(x0 + bw, yc + bh * 0.32), fill: blue, stroke: none)
    tx(P(x0 - 8, yc), name, size: 6.8pt, anchor: "east")
    tx(P(x0 + bw + 5, yc), str(v) + "%", size: 6.2pt, anchor: "west", fill: rgb("#555555"))
  }

  // 横轴标题与来源
  tx(P((x0 + x1) / 2, y1 + 32), "Share of fish stocks overexploited", size: 7pt, fill: rgb("#555555"))
  tx(P(20, 580), "Source: Food and Agriculture Organization of the United Nations", size: 6pt, fill: rgb("#777777"), anchor: "west")
  tx(P(830, 580), "OurWorldInData.org/biodiversity • CC BY", size: 6pt, fill: rgb("#777777"), anchor: "east")
  // 右上角数据来源徽标
  rc(P(770, 14), P(836, 46), fill: rgb("#1f2a44"), stroke: none)
  tx(P(803, 24), "Our World", size: 6pt, fill: white)
  tx(P(803, 37), "in Data", size: 6pt, fill: white)
})
