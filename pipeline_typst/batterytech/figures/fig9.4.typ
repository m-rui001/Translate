// =====================================================================
// 图 9.4 —— 欧洲电动汽车对钴和镍的需求（CeTZ 手工重绘）
// 原图：figures/fig9.4.png（1384×859 px）
// 分组柱状图：2017–2050 年镍需求（浅紫）与钴需求（深紫），单位 kt/yr。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1384
#let H = 859
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, fill: rgb("#333333"), lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-ni = rgb("#9583cf")
#let c-co = rgb("#6039a4")
#let c-grid = rgb("#d9d9d9")
#let c-dark = rgb("#45586e")

// 坐标换算：基线 y=651，1 单位 = 0.915 px
#let base-y = 651
#let y-of(v) = base-y - v * 0.915

// 年份与对应柱中心（原图像素）
#let years = (2017, 2020, 2025, 2030, 2035, 2040, 2045, 2050)
#let ni-x = (241.5, 335.5, 491.5, 648, 805, 961, 1117.5, 1274)
#let ni-v = (2, 11, 59, 172, 247, 325, 429, 540)
#let co-v = (1, 2, 8, 15, 20, 24, 28, 31)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与纵轴刻度（0–600，步长 100）
  for k in range(7) {
    let v = k * 100
    let y = y-of(v)
    draw.line(P(130, y), P(1368, y), stroke: 1.2pt + c-grid)
    draw.content(P(98, y), text(size: 10pt)[#v], anchor: "east")
  }

  // 柱状图：每年两根柱（镍在左、钴在右，间隔 59.5 px）
  for i in range(8) {
    let cx = ni-x.at(i)
    // 镍柱（宽 48 px）
    let y-ni = y-of(ni-v.at(i))
    draw.rect(P(cx - 24, y-ni), P(cx + 24, base-y), fill: c-ni, stroke: none)
    draw.content(P(cx, y-ni - 10), text(size: 9pt)[#(ni-v.at(i))], anchor: "south")
    // 钴柱（宽 47 px）
    let ccx = cx + 59.5
    let y-co = y-of(co-v.at(i))
    draw.rect(P(ccx - 23.5, y-co), P(ccx + 23.5, base-y), fill: c-co, stroke: none)
    draw.content(P(ccx, y-co - 10), text(size: 9pt)[#(co-v.at(i))], anchor: "south")
    // 年份标签（居于两根柱中间）
    draw.content(P(cx + 30, 695), text(size: 11pt)[#(years.at(i))], anchor: "center")
  }

  // 标题与坐标轴标题
  draw.content(P(690, 30), text(size: 15pt, weight: "bold", fill: c-dark)[欧盟钴与镍需求至 2050 年], anchor: "center")
  draw.content(P(18, 380), text(size: 11pt, weight: "bold", fill: c-dark, rotate(-90deg, reflow: true)[镍与钴流量（千吨/年）]), anchor: "center")
  draw.content(P(750, 742), text(size: 12pt, weight: "bold", fill: c-dark)[年份], anchor: "center")

  // 图例
  draw.rect(P(486, 816), P(510, 840), fill: c-ni, stroke: none)
  draw.content(P(520, 828), text(size: 10pt)[镍需求], anchor: "west")
  draw.rect(P(780, 816), P(804, 840), fill: c-co, stroke: none)
  draw.content(P(812, 828), text(size: 10pt)[钴需求], anchor: "west")
})
