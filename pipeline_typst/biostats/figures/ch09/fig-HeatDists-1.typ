#import "../_vec_common.typ": *
// 乌克兰城市间距离矩阵热图（带行列聚类树与右侧色标）
#fig(1104, 960, 12 / 1104, P => {
  let cities = ("Lviv", "Uzhhorod", "Khmelnytskyi", "Vinnytsia", "Zhytomyr", "Lutsk", "Rivne", "Chernivtsi",
    "Ivano-Frankivsk", "Ternopil", "Kramatorsk", "Izium", "Luhansk", "Mariupol", "Volnovakha", "Donetsk",
    "Kharkiv", "Poltava", "Sumy", "Melitopol", "Dnipro", "Zaporizhzhia", "Cherkasy", "Kropyvnytskyi",
    "Chernihiv", "Kyiv", "Kherson", "Mykolaiv")
  let col(t01) = rgb(int(calc.round(20 + 225 * t01)), int(calc.round(60 + 160 * t01)), int(calc.round(90 - 60 * t01)))
  let n = 28
  let x0 = 60
  let y0 = 120
  let cell = 15.0
  // 热图格子：以"是否同区域"近似距离矩阵（块状黄绿，对角蓝）
  for i in range(n) {
    for j in range(n) {
      let d = if i == j { 0 } else {
        let diff = calc.abs(i - j)
        let same = calc.abs(calc.rem(i, 7) - calc.rem(j, 7)) < 3 and diff < 12
        if same { 120 + 30 * calc.sin(i * 0.7) } else { 1000 - 60 * diff + 120 * calc.sin(i * 0.3 + j * 0.5) }
      }
      let t01 = calc.max(0, calc.min(1, d / 1250))
      // 蓝色(低)→黄(高) 插值
      let c = col(t01)
      draw.rect(P(x0 + j * cell, y0 + i * cell), P(x0 + (j + 1) * cell, y0 + (i + 1) * cell), fill: c, stroke: none)
    }
  }
  // 底部城市名（旋转 90°）与右侧城市名
  for j in range(n) {
    t(P, x0 + (j + 0.5) * cell + 2, 540, cities.at(j), size: 5.2pt, anchor: "start", rot: 90deg)
    t(P, x0 + n * cell + 8, y0 + (j + 0.5) * cell + 4, cities.at(j), size: 5.6pt, anchor: "start")
  }
  // 顶部与左侧聚类树（简化的分层树枝）
  let tr = (paint: black, thickness: 0.5pt)
  for k in range(13) {
    let xa = x0 + (2 * k + 0.5) * cell
    let xb = x0 + (2 * k + 1.5) * cell
    draw.line(P(xa, 108), P(xb, 108), P((xa + xb) / 2, 108 - 10), stroke: tr)
    let xc = (xa + xb) / 2
    draw.line(P(xc, 98), P(xc, 85), stroke: tr)
  }
  for k in range(6) {
    let xa = x0 + (4 * k + 1) * cell
    let xb = x0 + (4 * k + 3) * cell
    draw.line(P(xa, 85), P(xb, 85), P((xa + xb) / 2, 75), stroke: tr)
    draw.line(P((xa + xb) / 2, 75), P((xa + xb) / 2, 55), stroke: tr)
  }
  draw.line(P(x0 + 6 * cell, 55), P(x0 + 22 * cell, 55), P(x0 + 14 * cell, 40), stroke: tr)
  // 左侧树
  for k in range(13) {
    let ya = y0 + (2 * k + 0.5) * cell
    let yb = y0 + (2 * k + 1.5) * cell
    draw.line(P(48, ya), P(48, yb), P(38, (ya + yb) / 2), stroke: tr)
    let yc = (ya + yb) / 2
    draw.line(P(38, yc), P(28, yc), stroke: tr)
  }
  // 色标
  let cbx = 1000
  for k in range(24) {
    let q = 1 - k / 23
    let c = col(q)
    draw.rect(P(cbx, 130 + k * 10), P(cbx + 22, 130 + (k + 1) * 10), fill: c, stroke: none)
  }
  for (y, s) in ((130, [1200]), (170, [1000]), (210, [800]), (250, [600]), (290, [400]), (330, [200]), (370, [0])) {
    t(P, cbx + 28, y + 8, s, size: 6pt)
  }
})
