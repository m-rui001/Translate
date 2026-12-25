// =====================================================================
// 图 22.13 —— 德国 60 分钟市场交易时段：卖深 / 价格 / 买深三联图
// 原图：fig_22_22_13.png（880×527 px）
// 说明：上：卖盘深度 Sell depth（MWh，向下 0–700）；中：价格 Price（EUR/MWh）
//       橙色=买单/卖单报价，灰色=参考/中间价；下：买盘深度 Buy depth（MWh）。
//       数据为按原图阶梯形状量取的关键拐点（示意性逐时序列）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 527
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 8pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-orange = rgb("#E36C0A")
#let c-grey = rgb("#7F7F7F")
#let c-grid = rgb("#D9D9D9")

// 绘图区横向范围：x=96..870
#let xl = 96
#let xr = 870

// 时间轴刻度：5 个时刻
#let x-ticks = ((96, "6月9日 18:00"), (291, "6月10日 00:00"), (484, "6月10日 06:00"), (678, "6月10日 12:00"), (870, "6月10日 18:00"))

// 上幅卖深（深度，向下增长）关键点：x → 深度值
#let sell-depth = (
  (96, 100), (100, 150), (190, 195), (200, 205), (318, 225), (322, 235),
  (400, 200), (414, 190), (530, 190), (540, 255), (610, 270), (650, 295),
  (690, 340), (720, 330), (742, 360), (765, 380), (790, 430), (810, 470),
  (830, 600), (845, 560), (856, 620), (868, 680),
)
// 下幅买深关键点
#let buy-depth = (
  (96, 195), (190, 265), (200, 255), (318, 220), (414, 198), (530, 295),
  (612, 320), (650, 345), (690, 340), (730, 370), (760, 385), (785, 440),
  (800, 400), (820, 460), (840, 520), (855, 560), (868, 610),
)
// 中幅价格（EUR/MWh）阶梯线：橙色与灰色
#let price-orange = (
  (96, 60), (102, 53.2), (105, 53.2), (160, 51.5), (210, 51.0), (250, 50.5),
  (295, 48.5), (310, 47.5), (325, 44.0), (405, 44.0), (410, 53.5), (425, 53.0),
  (450, 52.0), (460, 46.0), (475, 46.5), (485, 51.5), (530, 51.5), (540, 50.5),
  (590, 49.0), (600, 46.0), (612, 45.0), (640, 48.5), (660, 48.0), (700, 46.5),
  (730, 45.5), (760, 46.0), (780, 44.5), (800, 42.5), (815, 44.0), (825, 43.0),
  (835, 37.0), (842, 39.0), (850, 42.5), (868, 49.0), (870, 49.0),
)
#let price-grey = (
  (96, 34.5), (100, 40.5), (115, 42.5), (200, 42.5), (215, 43.0), (400, 43.0),
  (415, 43.2), (640, 43.5), (690, 45.0), (755, 46.0), (775, 43.0), (790, 44.5),
  (810, 42.0), (835, 37.5), (845, 39.5), (855, 43.0), (868, 43.0), (870, 43.0),
)

// 阶梯折线转像素：把关键点展开为水平段（step-after）
#let step-pts(kpts, Y) = {
  let out = ()
  for i in range(kpts.len()) {
    let (x, v) = kpts.at(i)
    if i > 0 {
      let (xp, vp) = kpts.at(i - 1)
      out.push((x, vp))
    }
    out.push((x, v))
  }
  out.map(p => P(p.at(0), Y(p.at(1))))
}

// 面积填充（阶梯边界 + 基线）
#let step-area(kpts, Y, base-y, fill) = {
  let pts = ((xl, base-y),)
  for i in range(kpts.len()) {
    let (x, v) = kpts.at(i)
    if i > 0 {
      let (xp, vp) = kpts.at(i - 1)
      pts.push((x, Y(vp)))
    }
    pts.push((x, Y(v)))
  }
  pts.push((xr, Y(kpts.last().at(1))))
  pts.push((xr, base-y))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: none, close: true)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 标题
  txt(440, 15, "市场：DE 60分钟 ｜ 交割日：2018-06-10 ｜ 产品：18", size: 9pt)

  // 三幅图的横轴网格与面板边界
  for yb in (40, 122, 290, 380) {
    draw.line(P(xl, yb), P(xr, yb), stroke: (paint: c-grid, thickness: 0.5pt))
  }
  for (xx, _) in x-ticks {
    for (ya, yb) in ((40, 122), (160, 255), (295, 380)) {
      draw.line(P(xx, ya), P(xx, yb), stroke: (paint: rgb("#EDEDED"), thickness: 0.5pt))
    }
  }

  // ---------- 上幅：卖盘深度（0 在顶，向下 700） ----------
  let ys(d) = 40 + d * (122 - 40) / 700
  for d in (0, 200, 400, 600) {
    txt(84, ys(d), str(d), size: 7.5pt, anchor: "east")
  }
  let sell-poly = ((xl, 40),)
  for i in range(sell-depth.len()) {
    let (x, d) = sell-depth.at(i)
    if i > 0 {
      let (xp, dp) = sell-depth.at(i - 1)
      sell-poly.push((x, ys(dp)))
    }
    sell-poly.push((x, ys(d)))
  }
  sell-poly.push((xr, 40))
  draw.line(..sell-poly.map(p => P(p.at(0), p.at(1))), fill: c-orange, stroke: none, close: true)
  vtxt(22, 80, "卖盘深度", size: 8pt)
  vtxt(52, 80, "（兆瓦时）", size: 8pt)

  // ---------- 中幅：价格 ----------
  let yp(p) = 255 - (p - 35) * (255 - 165) / 25
  for p in (40, 50, 60) {
    txt(86, yp(p), str(p), size: 7.5pt, anchor: "east")
  }
  draw.line(..step-pts(price-grey, yp), stroke: (paint: c-grey, thickness: 0.9pt))
  draw.line(..step-pts(price-orange, yp), stroke: (paint: c-orange, thickness: 0.9pt))
  vtxt(18, 208, "价格", size: 8pt)
  vtxt(46, 208, "（欧元/兆瓦时）", size: 8pt)

  // ---------- 下幅：买盘深度 ----------
  let yb(d) = 380 - d * (380 - 295) / 700
  for d in (0, 200, 400, 600) {
    txt(86, yb(d), str(d), size: 7.5pt, anchor: "east")
  }
  let buy-poly = ((xl, 380),)
  for i in range(buy-depth.len()) {
    let (x, d) = buy-depth.at(i)
    if i > 0 {
      let (xp, dp) = buy-depth.at(i - 1)
      buy-poly.push((x, yb(dp)))
    }
    buy-poly.push((x, yb(d)))
  }
  buy-poly.push((xr, 380))
  buy-poly.push((xr, 380))
  draw.line(..buy-poly.map(p => P(p.at(0), p.at(1))), fill: c-grey, stroke: none, close: true)
  vtxt(20, 340, "买盘深度", size: 8pt)
  vtxt(50, 340, "（兆瓦时）", size: 8pt)

  // ---------- 公共横轴 ----------
  for (i, (xx, lab)) in x-ticks.enumerate() {
    if i == 0 { txt(xx, 408, lab, size: 8pt, anchor: "west") }
    else if i == x-ticks.len() - 1 { txt(xx, 408, lab, size: 8pt, anchor: "east") }
    else { txt(xx, 408, lab, size: 8pt) }
  }
  txt(440, 430, "交易时段", size: 9pt)
})
