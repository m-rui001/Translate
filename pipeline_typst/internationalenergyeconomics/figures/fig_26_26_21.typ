// =====================================================================
// 图 26.21 —— 建筑用电强度（kWh/capita）及其与人均 GDP 的关系
// 原图：fig_26_26_21.png（881×699 px）
// 上：7 地区 × 6 年份（1971–2018）分组柱状图（0–10000 kWh/capita）；
// 左下：2000–2018 用电 vs 人均 GDP（0–10000 kWh/capita，0–60 k$）；
// 右下：中低收入地区放大图（0–3000 kWh/capita，0–12 k$）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 720
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (
  rgb("#4472C4"), rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"),
  rgb("#5B9BD5"), rgb("#70AD47"),
)
#let years = ("1971", "1980", "1990", "2000", "2010", "2018")

// 上幅数据（kWh/capita，按原图柱高估计）
#let regions = (
  ("欧洲", (900, 1500, 2100, 2500, 3100, 3000)),
  ("独联体", (350, 600, 950, 1100, 1600, 1700)),
  ("北美", (4100, 5700, 7100, 8400, 9300, 9100)),
  ("中国", (100, 250, 350, 500, 900, 1600)),
  ("亚洲其余地区", (80, 130, 180, 350, 600, 750)),
  ("非洲", (100, 150, 220, 260, 290, 300)),
  ("中东", (500, 1200, 1600, 2400, 2500, 2800)),
)

// 上幅绘图区：x=52..872，y=44（10000）..300（0）
#let tx0 = 52
#let tx1 = 872
#let tyt = 44
#let tyb = 300
#let tyy(v) = tyb - v * (tyb - tyt) / 10000

#let dot(x, y) = draw.circle(P(x, y), radius: 4.2 * u * 1cm, fill: rgb("#4472C4"), stroke: none)
#let darrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: rgb("#4472C4"), thickness: 1pt))
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  draw.line(P(b.at(0), b.at(1)),
    P(b.at(0) - ux * 9 - uy * 4.5, b.at(1) - uy * 9 + ux * 4.5),
    P(b.at(0) - ux * 9 + uy * 4.5, b.at(1) - uy * 9 - ux * 4.5), close: true, fill: rgb("#4472C4"), stroke: none)
}

// 左下/右下散点图映射
#let BLx(v) = 68 + v * (440 - 68) / 60
#let BLy(v) = 662 - v * (662 - 418) / 10000
#let BRx(v) = 512 + v * (866 - 512) / 12
#let BRy(v) = 662 - v * (662 - 418) / 3000

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 上幅：分组柱 ============
  txt(460, 18, "建筑用电，千瓦时/人", size: 10pt)
  for k in range(11) {
    let v = k * 1000
    draw.line(P(tx0, tyy(v)), P(tx1, tyy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(40, tyy(v), str(v), size: 8pt, anchor: "east")
  }
  draw.rect(P(tx0, tyt), P(tx1, tyb), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))

  let slot = (tx1 - tx0) / 7
  let bw = 12
  for (ri, (name, vals)) in regions.enumerate() {
    let gx = tx0 + (ri + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 2.5) * (bw + 1.5)
      draw.rect(P(cx - bw / 2, tyy(v)), P(cx + bw / 2, tyb), fill: cols.at(j), stroke: none)
    }
    let lines = name.split("\n")
    if lines.len() == 1 {
      txt(gx, 322, name, size: 8.5pt)
    } else {
      for (li, line) in lines.enumerate() { txt(gx, 322 + li * 15, line, size: 8.5pt) }
    }
  }
  // 图例
  for (j, yr) in years.enumerate() {
    let lx = 250 + j * 66
    draw.rect(P(lx, 352), P(lx + 11, 363), fill: cols.at(j), stroke: none)
    txt(lx + 15, 358, yr, size: 8pt, anchor: "west")
  }

  // ============ 左下：全样本散点 ============
  txt(240, 386, "建筑用电与人均GDP，2000—2018年", size: 6.8pt)
  for k in range(11) {
    let v = k * 1000
    draw.line(P(68, BLy(v)), P(440, BLy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(58, BLy(v), str(v), size: 8pt, anchor: "east")
  }
  for k in range(4) {
    let v = k * 20
    draw.line(P(BLx(v), 418), P(BLx(v), 662), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(BLx(v), 680, str(v), size: 8pt)
  }
  draw.rect(P(68, 418), P(440, 662), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))
  txt(96, 428, "千瓦时/人", size: 8.5pt, anchor: "west")
  txt(438, 656, "千美元（2015）/人", size: 8.5pt, anchor: "east")

  // CIS
  dot(BLx(2.8), BLy(1200)); dot(BLx(4.2), BLy(1500)); dot(BLx(5.5), BLy(1700))
  darrow((BLx(5.0), BLy(1620)), (BLx(5.7), BLy(1700)))
  txt(BLx(3.0), BLy(720), "独联体", size: 8.5pt)
  // Middle East
  dot(BLx(5.8), BLy(1700)); dot(BLx(7.5), BLy(2900))
  darrow((BLx(6.0), BLy(1750)), (BLx(7.3), BLy(2850)))
  txt(BLx(5.5), BLy(2600), "中东", size: 8.5pt)
  // Europe
  dot(BLx(25.0), BLy(2500)); dot(BLx(28.0), BLy(2900)); dot(BLx(31.0), BLy(3100))
  darrow((BLx(25.5), BLy(2550)), (BLx(30.5), BLy(3100)))
  txt(BLx(28.0), BLy(3620), "欧洲", size: 8.5pt)
  // North America
  dot(BLx(47.5), BLy(8400)); dot(BLx(56.5), BLy(9100)); dot(BLx(57.5), BLy(9300))
  darrow((BLx(48.0), BLy(8450)), (BLx(56.0), BLy(9100)))
  txt(BLx(59.0), BLy(9500), "北美洲", size: 8.5pt, anchor: "east")

  // ============ 右下：放大散点 ============
  txt(690, 386, "建筑用电与人均GDP，2000—2018年", size: 6.8pt)
  for k in range(7) {
    let v = k * 500
    draw.line(P(512, BRy(v)), P(866, BRy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(502, BRy(v), str(v), size: 8pt, anchor: "east")
  }
  for k in range(5) {
    let v = k * 3
    draw.line(P(BRx(v), 418), P(BRx(v), 662), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(BRx(v), 680, str(v), size: 8pt)
  }
  draw.rect(P(512, 418), P(866, 662), fill: none, stroke: (paint: rgb("#D9D9D9"), thickness: 0.6pt))
  txt(540, 428, "千瓦时/人", size: 8.5pt, anchor: "west")
  txt(864, 656, "千美元（2015）/人", size: 8.5pt, anchor: "east")

  // Africa
  dot(BRx(1.7), BRy(200)); dot(BRx(2.0), BRy(250)); dot(BRx(2.1), BRy(280))
  darrow((BRx(2.05), BRy(230)), (BRx(2.15), BRy(280)))
  txt(BRx(0.5), BRy(400), "非洲", size: 8.5pt, anchor: "west")
  // Rest Asia
  dot(BRx(3.3), BRy(480)); dot(BRx(4.4), BRy(700)); dot(BRx(4.8), BRy(760))
  darrow((BRx(3.4), BRy(490)), (BRx(4.7), BRy(750)))
  txt(BRx(3.2), BRy(900), "亚洲其余地区", size: 8.5pt)
  // China
  dot(BRx(9.7), BRy(1500)); dot(BRx(10.0), BRy(1560))
  darrow((BRx(9.0), BRy(1380)), (BRx(9.7), BRy(1500)))
  txt(BRx(8.1), BRy(1360), "中国", size: 8.5pt)
  // Middle East
  dot(BRx(10.6), BRy(2750)); dot(BRx(10.5), BRy(2800)); dot(BRx(10.1), BRy(1580))
  darrow((BRx(10.1), BRy(1620)), (BRx(10.5), BRy(2740)))
  txt(BRx(9.9), BRy(2020), "中东", size: 8.5pt)
})
