// =====================================================================
// 图 33.4 —— 国际原油价格（美元/桶）与阿拉伯国家燃料/电力补贴改革事件
// 原图：fig_33_33_4.png（879×446 px）
// 为容纳中文字符，事件改为编号圆点 + 底部两栏编号说明，避免文字框互相压盖。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 879
#let H0 = 650
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#let txt(x, y, s, size: 7pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}
#let vtxt(x, y, s, size: 7pt) = {
  draw.content(P(x, y), rotate(-90deg, reflow: true, text(size: size, fill: luma(30))[#s]), anchor: "center")
}

#let c-line = rgb("#C55A11")
#let c-box = rgb("#BDD7EE")
#let c-grid = rgb("#D9D9D9")
#let c-txt = rgb("#1F3864")

// 绘图区：x=72..860，y=70（130）..400（0）
#let xl = 72
#let xr = 860
#let ytop = 70
#let ybot = 400
#let yy(v) = ybot - v * (ybot - ytop) / 130
// 月份索引：2014-01 为 0，2018-10 为 57
#let xof(m) = xl + m * (xr - xl) / 57

// 月度价格（美元/桶，近似原图曲线）
#let price = (
  105, 108, 107, 105, 104, 104, 106, 110, 112, 108, 95, 80,
  58, 60, 64, 62, 58, 60, 62, 55, 48, 47, 46, 40,
  35, 33, 28, 30, 40, 43, 44, 47, 45, 46, 48, 50,
  54, 55, 53, 52, 50, 47, 44, 45, 48, 52, 57, 60,
  62, 65, 62, 64, 72, 74, 76, 73, 75, 79, 77, 79,
)

// 改革事件：月份索引（按原图事件框水平位置换算）与中文简述
#let events = (
  (4.1, "突尼斯削减部分行业能源补贴，启动电力改革"),
  (5.1, "突尼斯提高电价"),
  (6.6, "卡塔尔长期提高电价"),
  (10.7, "卡塔尔上调柴油价格与费率"),
  (11.1, "卡塔尔提高电价"),
  (12.6, "摩洛哥取消汽油与工业燃料全部补贴"),
  (15.1, "埃及推出五年计划，逐步取消燃料与电力补贴"),
  (17.2, "阿曼提高天然气价格"),
  (22.0, "科威特柴油价格翻倍"),
  (22.7, "阿布扎比上调水价与电价"),
  (28.9, "巴林提高工业用户气价，至2021年每年上调"),
  (31.4, "阿联酋将交通燃料价格与国际市场接轨"),
  (36.7, "沙特宣布逐步改革电价与燃料价格"),
  (38.9, "沙特宣布五年计划，逐步提高水电气与油品价格"),
  (42.5, "约旦上调国内燃料价格3%–11%"),
  (42.8, "卡塔尔宣布国内燃料价格与国际价格接轨"),
  (47.7, "约旦上调国内燃料价格3%–8%"),
  (49.2, "约旦上调国内燃料价格4%"),
  (53.0, "约旦上调国内燃料价格6%"),
  (53.7, "约旦上调国内燃料价格3%–8%"),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度（0–120，步长 20）
  for k in range(7) {
    let v = k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: c-grid, thickness: 0.5pt))
    txt(xl - 8, yy(v), str(v), size: 8pt, anchor: "east")
  }
  // 纵轴标题
  vtxt(20, 180, "价格（美元/桶）", size: 8.5pt)

  // x 轴季度标签（两行）
  let qlabels = (
    (0, "1月", "2014"), (3, "4月", "2014"), (6, "7月", "2014"), (9, "10月", "2014"),
    (12, "1月", "2015"), (15, "4月", "2015"), (18, "7月", "2015"), (21, "10月", "2015"),
    (24, "1月", "2016"), (27, "4月", "2016"), (30, "7月", "2016"), (33, "10月", "2016"),
    (36, "1月", "2017"), (39, "4月", "2017"), (42, "7月", "2017"), (45, "10月", "2017"),
    (48, "1月", "2018"), (51, "4月", "2018"), (54, "7月", "2018"), (57, "10月", "2018"),
  )
  for (m, l1, l2) in qlabels {
    let x = xof(m)
    txt(x, 410, l1, size: 6.4pt, anchor: "north")
    txt(x, 421, l2, size: 6.4pt, anchor: "north")
  }
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  // 价格折线
  let pts = ()
  for (m, v) in price.enumerate() {
    pts.push(P(xof(m), yy(v)))
  }
  draw.line(..pts, stroke: (paint: c-line, thickness: 1.8pt))

  // 编号圆点：按水平间距自动分三行排布，避免彼此压盖
  let rows = (16.0, 38.0, 60.0)
  let lastx = (0, 1, 2).map(_ => -1000.0)
  for (i, (m, _)) in events.enumerate() {
    let x = xof(m)
    let row = 0
    for r in range(3) {
      if calc.abs(x - lastx.at(r)) < 18 and row == r { row = r + 1 }
    }
    if row > 2 { row = 2 }
    lastx.at(row) = x
    let by = rows.at(row)
    draw.line(P(x, by + 8), P(x, ytop - 2), stroke: (paint: rgb("#A9C4D8"), thickness: 0.45pt, dash: "dotted"))
    draw.circle(P(x, by), radius: 9.4 * u, fill: c-box, stroke: (paint: c-txt, thickness: 0.6pt))
    txt(x, by, str(i + 1), size: 5.9pt, fill: c-txt, weight: "bold")
  }

  // 底部两栏事件说明
  txt(26, 456, "补贴改革事件", size: 8pt, fill: c-txt, weight: "bold", anchor: "west")
  for (i, (_, desc)) in events.enumerate() {
    let col = calc.quo(i, 10)
    let row = calc.rem(i, 10)
    let lx = if col == 0 { 26 } else { 454 }
    let ly = 478 + row * 16.5
    txt(lx, ly, str(i + 1) + ".", size: 6.2pt, fill: c-txt, weight: "bold", anchor: "west")
    txt(lx + 18, ly, desc, size: 6.2pt, fill: luma(25), anchor: "west")
  }
})
