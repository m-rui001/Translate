// =====================================================================
// 图 33.2 —— 阿拉伯地区分国别能源补贴/支出堆叠面积图（1990–2016）
// 原图：fig_33_33_2.png（878×436 px）
// 17 个国家系列自下而上堆叠；纵轴 0–5,000,000；横轴逐年 1990–2016。
// 数值（以千为单位，标注放大 1000 倍）由原图各层边界量取近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 878
#let H0 = 448
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 国家配色（与原图图例一致）
#let countries = (
  ("阿尔及利亚", rgb("#2E5A9A"), (90, 110, 150, 195, 240)),
  ("巴林", rgb("#C55A11"), (10, 15, 18, 20, 22)),
  ("埃及", rgb("#A6A6A6"), (60, 110, 160, 205, 240)),
  ("伊拉克", rgb("#FFC000"), (150, 160, 170, 250, 280)),
  ("约旦", rgb("#5B9BD5"), (20, 35, 40, 50, 55)),
  ("科威特", rgb("#70AD47"), (60, 85, 95, 100, 105)),
  ("黎巴嫩", rgb("#1F3864"), (10, 25, 35, 45, 50)),
  ("利比亚", rgb("#7F6000"), (40, 55, 60, 65, 70)),
  ("摩洛哥", rgb("#7F7F7F"), (40, 60, 70, 80, 90)),
  ("阿曼", rgb("#8F9F2E"), (25, 35, 45, 50, 55)),
  ("卡塔尔", rgb("#1F6E6E"), (20, 40, 50, 60, 65)),
  ("沙特阿拉伯", rgb("#385723"), (320, 1000, 1600, 2050, 2150)),
  ("苏丹", rgb("#9DC3E6"), (8, 12, 15, 17, 20)),
  ("阿拉伯叙利亚共和国", rgb("#F4B183"), (25, 30, 32, 35, 38)),
  ("突尼斯", rgb("#BFBFBF"), (15, 22, 26, 28, 30)),
  ("阿拉伯联合酋长国", rgb("#FFD966"), (450, 550, 620, 680, 720)),
  ("也门", rgb("#8CBED6"), (30, 40, 45, 50, 52)),
)

// 锚点年份与线性插值（手写分段近似）
#let anchor-yrs = (1990, 2000, 2010, 2015, 2016)
#let val-at(anchors, yr) = {
  let res = anchors.at(4)
  for i in range(4) {
    let y0 = anchor-yrs.at(i)
    let y1 = anchor-yrs.at(i + 1)
    if yr >= y0 and yr <= y1 {
      let t = (yr - y0) / (y1 - y0)
      res = anchors.at(i) + (anchors.at(i + 1) - anchors.at(i)) * t
    }
  }
  res
}

// 绘图区：x=68..868，y=10（5000）..352（0）
#let xl = 68
#let xr = 868
#let ytop = 10
#let ybot = 300
#let yy(v) = ybot - v * (ybot - ytop) / 5000
#let xof(yr) = xl + (yr - 1990) * (xr - xl) / (2016 - 1990)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度（放大 1000 倍标注）
  for k in range(6) {
    let v = k * 1000
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    let lab = if k == 0 { "0" } else { str(k) + ",000,000" }
    txt(xl - 4, yy(v), lab, size: 6.4pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(80), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  // 堆叠面积：先计算每年累计值，再按层绘制
  let yrs = range(1990, 2017)
  let cum = yrs.map(_ => 0.0)
  for (name, col, anchors) in countries {
    let lower = cum
    let upper = ()
    for (i, yr) in yrs.enumerate() {
      upper.push(lower.at(i) + val-at(anchors, yr))
    }
    let pts = ()
    for (i, yr) in yrs.enumerate() {
      pts.push(P(xof(yr), yy(upper.at(i))))
    }
    for (i, yr) in yrs.enumerate().rev() {
      pts.push(P(xof(yr), yy(lower.at(i))))
    }
    draw.line(..pts, close: true, fill: col, stroke: (paint: col, thickness: 0.2pt))
    cum = upper
  }

  // x 轴年份（竖排）
  for yr in range(1990, 2017) {
    draw.content(P(xof(yr), 306), rotate(-90deg, reflow: true, text(size: 7.5pt)[#str(yr)]), anchor: "north-east")
  }

  // 底部图例：按原图 5 列排列（列宽按最长国名调整）
  let colx = (24, 196, 352, 496, 656)
  // 原图按列排列的图例顺序
  let leg-order = (
    "阿尔及利亚", "科威特", "卡塔尔", "阿拉伯联合酋长国",
    "巴林", "黎巴嫩", "沙特阿拉伯", "也门",
    "埃及", "利比亚", "苏丹",
    "伊拉克", "摩洛哥", "阿拉伯叙利亚共和国",
    "约旦", "阿曼", "突尼斯",
  )
  let colof = (:)
  for (name, col, _) in countries { colof.insert(name, col) }
  for (i, name) in leg-order.enumerate() {
    let coli = calc.quo(i, 4)
    let rowi = calc.rem(i, 4)
    let lx = colx.at(coli)
    let ly = 374 + rowi * 19
    draw.rect(P(lx, ly - 6), P(lx + 9, ly + 4), fill: colof.at(name), stroke: none)
    txt(lx + 13, ly, name, size: 7pt, anchor: "west")
  }
})
