// =====================================================================
// 图 36.3 —— 欧洲及周边国家能源/电力指标：1990/2000/2010/2018
// 原图：fig_36_36_3.png（881×428 px）
// 23 组（EU-27、EU-28 及各国）分 4 年柱状图：1990 蓝、2000 橙、2010 灰、2018 黄；
// 纵轴 -20 至 100。数值按原图柱高量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 881
#let H0 = 492
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let cols = (rgb("#4472C4"), rgb("#ED7D31"), rgb("#BFBFBF"), rgb("#FFC000"))

// 绘图区：x=48..862，y=14（100）..355（-20）
#let xl = 48
#let xr = 862
#let ytop = 14
#let ybot = 355
#let yy(v) = ybot - (v + 20) * (ybot - ytop) / 120

#let data = (
  ("欧盟27国", (50, 57, 0, 58)),
  ("欧盟28国", (45, 57, 53, 56)),
  ("比利时", (75, 76, 80, 82)),
  ("保加利亚", (63, 45, 45, 37)),
  ("捷克", (15, 22, 31, 35)),
  ("德国", (46, 61, 61, 62)),
  ("爱尔兰", (62, 77, 86, 85)),
  ("西班牙", (62, 76, 72, 74)),
  ("法国", (52, 51, 48, 53)),
  ("克罗地亚", (40, 43, 45, 45)),
  ("意大利", (84, 86, 85, 76)),
  ("匈牙利", (49, 55, 52, 58)),
  ("荷兰", (24, 37, 56, 60)),
  ("奥地利", (68, 65, 63, 64)),
  ("波兰", (0, 10, 32, 44)),
  ("葡萄牙", (84, 86, 85, 75)),
  ("罗马尼亚", (37, 22, 22, 24)),
  ("斯洛文尼亚", (46, 49, 51, 50)),
  ("斯洛伐克", (77, 63, 63, 61)),
  ("芬兰", (62, 60, 50, 45)),
  ("瑞典", (39, 36, 37, 30)),
  ("英国", (-8, 0, 29, 35)),
  ("土耳其", (53, 64, 66, 73)),
)

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  for k in range(7) {
    let v = -20 + k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(xl - 10, yy(v), str(v), size: 9pt, anchor: "east")
  }
  draw.line(P(xl, yy(0)), P(xr, yy(0)), stroke: (paint: luma(70), thickness: 0.8pt))

  let n = data.len()
  let slot = (xr - xl) / n
  let bw = 5.2
  for (i, (name, vals)) in data.enumerate() {
    let gx = xl + (i + 0.5) * slot
    for (j, v) in vals.enumerate() {
      let cx = gx + (j - 1.5) * (bw + 1.2)
      let ybase = yy(0)
      if v >= 0 {
        draw.rect(P(cx - bw / 2, yy(v)), P(cx + bw / 2, ybase), fill: cols.at(j), stroke: none)
      } else {
        draw.rect(P(cx - bw / 2, ybase), P(cx + bw / 2, yy(v)), fill: cols.at(j), stroke: none)
      }
    }
    draw.content(P(gx + 3, 352), rotate(-90deg, reflow: true, text(size: 6.8pt)[#name]), anchor: "north-east")
  }

  // 底部图例
  let leg = (("1990", cols.at(0), 400), ("2000", cols.at(1), 462), ("2010", cols.at(2), 524), ("2018", cols.at(3), 586))
  for (name, col, lx) in leg {
    draw.rect(P(lx, 466), P(lx + 11, 477), fill: col, stroke: none)
    txt(lx + 15, 471, name, size: 8.5pt, anchor: "west")
  }
})
