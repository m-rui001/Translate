// =====================================================================
// 图 9.2 —— 至 2040 年全球原材料需求（CeTZ 手工重绘）
// 原图：figures/fig9.2.png（1384×742 px）
// 分组柱状图：2025、2030、2035、2040 年钴（浅蓝）、LCE（中蓝）、
// 镍（深蓝）三种原材料的需求量（吨）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 742
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, fill: rgb("#222222"), lang: "en")
#let P(x, y) = (x * u, -y * u)

// 颜色取自原图
#let c-cobalt = rgb("#a4c5e8")
#let c-lce = rgb("#5961b4")
#let c-nickel = rgb("#3c3ca0")
#let c-grid = rgb("#e2e4e3")

// 网格几何（原图像素）：基线 y=611，500000 吨对应 66.1 px
#let base-y = 611
#let y-of(v) = base-y - v / 500000 * 66.1

// 各年份分组：年份、柱起始 x、三根柱的顶端 y（钴 / LCE / 镍）
#let groups = (
  (2025, 266, (599, 562, 564)),
  (2030, 560, (580, 467, 455)),
  (2035, 856, (553, 326, 286)),
  (2040, 1150, (545, 195, 90)),
)
// 每根柱宽约 56 px
#let bar-w = 56.5

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与纵轴刻度（0–4,500,000，步长 500,000）
  for k in range(10) {
    let v = k * 500000
    let y = y-of(v)
    draw.line(P(140, y), P(1365, y), stroke: 1.2pt + c-grid)
    let label = if v == 0 { "0" } else {
      let s = str(v)
      // 千分位逗号
      let out = ""
      let n = s.len()
      for i in range(n) {
        out += s.at(i)
        if calc.rem(n - 1 - i, 3) == 0 and i != n - 1 { out += "," }
      }
      out
    }
    draw.content(P(132, y), text(size: 6.2pt)[#label], anchor: "east")
  }

  // 分组柱状图
  for g in groups {
    let (yr, x0, tops) = g
    draw.rect(P(x0, tops.at(0)), P(x0 + bar-w, base-y), fill: c-cobalt, stroke: none)
    draw.rect(P(x0 + bar-w, tops.at(1)), P(x0 + 2 * bar-w, base-y), fill: c-lce, stroke: none)
    draw.rect(P(x0 + 2 * bar-w, tops.at(2)), P(x0 + 3 * bar-w, base-y), fill: c-nickel, stroke: none)
    draw.content(P(x0 + 1.5 * bar-w, 660), text(size: 10.5pt)[#yr], anchor: "center")
  }

  // 纵轴标题
  draw.content(P(14, 330), text(size: 8pt, rotate(-90deg, reflow: true)[吨]), anchor: "center")

  // 图例
  draw.rect(P(440, 712), P(462, 734), fill: c-cobalt, stroke: none)
  draw.content(P(470, 723), text(size: 8.5pt)[钴], anchor: "west")
  draw.rect(P(600, 712), P(622, 734), fill: c-lce, stroke: none)
  draw.content(P(630, 723), text(size: 8.5pt)[碳酸锂当量 LCE], anchor: "west")
  draw.rect(P(880, 712), P(902, 734), fill: c-nickel, stroke: none)
  draw.content(P(910, 723), text(size: 8.5pt)[镍], anchor: "west")
})
