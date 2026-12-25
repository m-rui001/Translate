// 图 2.1：两条 DNA 分子在单个 SNP 位点的差异（矢量示意）
#import "../fig_common.typ": *
#let W = 1381
#let H = 874
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let helix(yc, phase) = {
    // 两条糖-磷酸骨架（灰色宽带）
    for k in range(1) {
      for k in range(345) {
        let i = k * 4
        let x = i
        let y1 = yc + 72 * calc.sin(x / 68 + phase)
        let y2 = yc + 72 * calc.sin(x / 68 + phase + 2.4)
        draw.circle(P(x, y1), radius: 7 * u, fill: rgb("#9a9a9a"), stroke: none)
        draw.circle(P(x, y2), radius: 7 * u, fill: rgb("#6f6f6f"), stroke: none)
      }
    }
    // 碱基对彩色块
    let cols = (rgb("#7ab648"), rgb("#e05a4e"), rgb("#f2e05a"), rgb("#4b5fc0"))
    for j in range(0, 62) {
      let x = 18 + j * 22
      let y1 = yc + 72 * calc.sin(x / 68 + phase)
      let y2 = yc + 72 * calc.sin(x / 68 + phase + 2.4)
      let ya = calc.min(y1, y2)
      let yb = calc.max(y1, y2)
      if yb - ya > 18 {
        let c1 = cols.at(calc.rem(j, 4))
        let c2 = cols.at(calc.rem(j + 2, 4))
        draw.rect(P(x - 4, ya + 6), P(x + 4, (ya + yb) / 2 - 2), fill: c1, stroke: none)
        draw.rect(P(x - 4, (ya + yb) / 2 + 2), P(x + 4, yb - 6), fill: c2, stroke: none)
      }
    }
  }
  helix(120, 0)
  helix(620, 0.8)
  // 编号
  draw.content(P(55, 385), text(size: 22pt, weight: "bold", "1"), anchor: "center", padding: 0pt)
  draw.content(P(1325, 520), text(size: 22pt, weight: "bold", "2"), anchor: "center", padding: 0pt)
  // 图例 A/T、C/G
  let legend(x, y) = {
    poly(P, ((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), fill: rgb("#7ab648"), stroke: none, close: true)
    ltext(P, x + 16, y, "A", size: 13pt, font: ("Arial",))
    poly(P, ((x, y + 18), (x + 8, y + 26), (x, y + 34), (x - 8, y + 26)), fill: rgb("#e05a4e"), stroke: none, close: true)
    ltext(P, x + 16, y + 26, "T", size: 13pt, font: ("Arial",))
    poly(P, ((x, y + 44), (x + 8, y + 52), (x, y + 60), (x - 8, y + 52)), fill: rgb("#4b5fc0"), stroke: none, close: true)
    ltext(P, x + 16, y + 52, "C", size: 13pt, font: ("Arial",))
    poly(P, ((x, y + 70), (x + 8, y + 78), (x, y + 86), (x - 8, y + 78)), fill: rgb("#f2e05a"), stroke: none, close: true)
    ltext(P, x + 16, y + 78, "G", size: 13pt, font: ("Arial",))
  }
  legend(252, 15)
  legend(480, 235)
  legend(250, 585)
  legend(480, 790)
  // SNP 虚线分隔
  draw.line(P(0, 438), P(845, 438), stroke: (paint: black, thickness: 1.5pt, dash: (5pt, 4pt)))
  draw.line(P(1030, 438), P(1381, 438), stroke: (paint: black, thickness: 1.5pt, dash: (5pt, 4pt)))
  draw.circle(P(935, 438), radius: (110 * u, 48 * u), fill: white, stroke: (paint: black, thickness: 1.4pt, dash: (4pt, 3pt)))
  ctext(P, 935, 438, "SNP", size: 24pt, font: ("Arial",))
  // 高亮椭圆与指示箭头
  draw.circle(P(815, 140), radius: (42 * u, 48 * u), fill: none, stroke: (paint: black, thickness: 1pt, dash: (3pt, 2pt)))
  draw.circle(P(815, 700), radius: (42 * u, 48 * u), fill: none, stroke: (paint: black, thickness: 1pt, dash: (3pt, 2pt)))
  arrow(P, 950, 395, 832, 178, w: 1.2pt, size: 4pt)
  arrow(P, 940, 482, 828, 662, w: 1.2pt, size: 4pt)
})
