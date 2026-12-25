// 图 12.10 有效前沿与资本市场线（股票组合、个股与 CML）
#import "../cf_common.typ": *

#fig(685, 340, {
  let x0 = 40
  let x1 = 632
  let ytop = 26
  let ybot = 286
  tc(360, 8, "有效前沿与资本市场线", size: 14)
  for v in (0, 5, 10, 15, 20) {
    let y = ym(v, 0, 20, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#ececec"), w: 0.8)
    tc(x0 - 8, y, str(v) + "%", size: 11, anchor: "east")
  }
  for v in range(0, 31, step: 5) {
    let x = xm(v, 0, 30, x0, x1)
    line(x, ytop, x, ybot, color: rgb("#ececec"), w: 0.8)
    if v != 0 { tc(x, ybot + 16, str(v) + "%", size: 11) }
  }
  tc(x0 + 4, ybot + 16, "0%", size: 11)
  tc(20, 160, "期望收益", size: 12, anchor: "west")
  tc(340, 326, "波动率（标准差）", size: 12)
  // 有效前沿（蓝色曲线）：从 (12%,0) 向左到 (10.5%,6%) 再向右上到 (30%,20%)
  let ef = ()
  for i in range(41) {
    let t = i / 40
    let v = 0.30 + 0.98 * calc.pow(t, 0.62)
    let ret = 0.4 + 21.5 * calc.pow(t, 1.85)
    ef.push((xm(v * 100, 0, 30, x0, x1), -ym(ret, 0, 20, ytop, ybot)))
  }
  draw.line(..ef, stroke: (paint: rgb("#1f4e9c"), thickness: 2.2pt))
  // 资本市场线（橙色直线）
  line(xm(0, 0, 30, x0, x1), ym(1.3, 0, 20, ytop, ybot), xm(28.5, 0, 30, x0, x1), ym(21, 0, 20, ytop, ybot), color: rgb("#ed7d31"), w: 2.4)
  // 市场组合点
  let mx = xm(15.5, 0, 30, x0, x1)
  let my = ym(9.3, 0, 20, ytop, ybot)
  // 个股散点
  let stocks = (
    ("Danone", 12.0, 4.0, 22, 8, rgb("#ed7d31")),
    ("Ahoki Delhaize", 16.3, 5.2, 10, -18, rgb("#4472c4")),
    ("Walmart", 18.5, 5.0, 10, 10, rgb("#a9d18e")),
    ("L'Oreal", 17.0, 8.5, 10, -16, rgb("#c00000")),
    ("Adidas", 19.5, 8.2, 10, 2, rgb("#70ad47")),
    ("Allianz", 20.2, 7.6, 10, 16, rgb("#7030a0")),
    ("Google", 22.5, 13.2, 10, 2, rgb("#ffc000")),
    ("Microsoft", 28.8, 15.0, 10, 0, rgb("#5b9bd5")),
    ("Snapchat", 26.5, 10.9, -56, -6, rgb("#ffc000")),
    ("Volkswagen", 24.5, 3.7, 10, 0, rgb("#ed7d31")),
  )
  for (name, vol, ret, dx, dy, col) in stocks {
    let x = xm(vol, 0, 30, x0, x1)
    let y = ym(ret, 0, 20, ytop, ybot)
    circ(x, y, 5, fill: col, stroke: 1, color: rgb("#1f1f1f"))
    tc(x + dx, y + dy, name, size: 9.5, anchor: if dx < 0 { "east" } else { "west" })
  }
  circ(mx, my, 5, fill: rgb("#1f3864"), stroke: none)
  tc(mx - 8, 82, "市场组合 =", size: 10, anchor: "west", weight: "bold")
  tc(mx - 8, 96, "有效投资组合", size: 10, anchor: "west", weight: "bold")
  line(mx, 104, mx, my - 8, color: black, w: 1)
  tc(86, 168, "资本", size: 10, weight: "bold")
  tc(86, 182, "市场线", size: 10, weight: "bold")
  line(88, 192, 130, 224, color: black, w: 1)
  tc(432, 28, "所有……的有效前沿", size: 10, weight: "bold")
  tc(432, 42, "risky securities", size: 10, weight: "bold")
  line(445, 52, 445, 108, color: black, w: 1)
})
