// =====================================================================
// 图 26.1 —— 一次能源/发电结构：历史堆叠柱（左）与 2018 年结构饼图（右）
// 原图：fig_26_26_1.png（872×310 px）
// 左：1971–2018 六个年份的 5 类堆叠柱（Oil/Gas/Coal and lignite/Electricity/Other）；
// 右：2018 年饼图（Other 12%、Oil 10%、Gas 19%、Coal and lignite 33%、Electricity 26%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 872
#let H0 = 310
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let txt(x, y, s, size: 7.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

// 类别配色（与左图图例一致）
#let c-oil = rgb("#255E91")
#let c-gas = rgb("#E87722")
#let c-coal = rgb("#A5A5A5")
#let c-elec = rgb("#FFC000")
#let c-other = rgb("#4472C4")

// 左图绘图区：x=22..425，y=15（3500）..270（0）
#let ytop = 15
#let ybot = 270
#let ymax = 3500
#let yy(v) = ybot - v * (ybot - ytop) / ymax

// 各年份堆叠值（自下而上：Oil, Gas, Coal and lignite, Electricity, Other）
#let data = (
  (1971, (440, 180, 560, 60, 160)),
  (1980, (420, 450, 480, 200, 300)),
  (1990, (310, 420, 450, 350, 400)),
  (2000, (270, 460, 330, 410, 480)),
  (2010, (290, 520, 730, 440, 820)),
  (2018, (270, 570, 800, 450, 950)),
)
#let cats = ((c-oil), (c-gas), (c-coal), (c-elec), (c-other))
#let centers = (85, 148, 209, 268, 331, 410)
#let bw = 40

// 饼图：圆心与原图半径
#let pcx = 610
#let pcy = 148
#let pr = 90
#let pie = (
  ("石油，10%", 10, c-oil),
  ("天然气，19%", 19, c-gas),
  ("煤炭与褐煤，33%", 33, c-coal),
  ("电力，26%", 26, c-elec),
  ("其他，12%", 12, c-other),
)

// 扇形（中心 + 弧线），cy 向下，用 ellipse 形式（rx, ry）支持轻微俯视
#let wedge(cx, cy, rx, ry, a0, a1, fill, dy: 0) = {
  let pts = ((cx, cy),)
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a) + dy))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 0.7pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // =============== 左图：堆叠柱 ===============
  for k in range(8) {
    let v = k * 500
    draw.line(P(22, yy(v)), P(425, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(17, yy(v), str(v), size: 7.2pt, anchor: "east")
  }
  draw.line(P(22, ybot), P(425, ybot), stroke: (paint: luma(80), thickness: 0.7pt))

  for (i, (yr, vals)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    for (j, col) in cats.enumerate() {
      let v = vals.at(j)
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: col, stroke: (paint: white, thickness: 0.4pt))
      acc += v
    }
    txt(cx, 285, str(yr), size: 7.5pt)
  }

  // 左图底部图例（按文字实际宽度留出间距，避免长标签压到下一色块）
  let leg = (
    ("石油", c-oil, 40), ("天然气", c-gas, 104), ("煤炭与褐煤", c-coal, 170),
    ("电力", c-elec, 322), ("其他", c-other, 466),
  )
  for (name, col, lx) in leg {
    draw.rect(P(lx, 292), P(lx + 10, 302), fill: col, stroke: none)
    txt(lx + 14, 297, name, size: 7pt, anchor: "west")
  }

  // =============== 右图：2018 年 3D 饼图 ===============
  txt(pcx, 15, "2018", size: 10pt)

  // 立体厚度：底部深色椭圆（偏移 6px）
  draw.circle(P(pcx, pcy + 7), radius: pr * u * 1cm, fill: rgb("#9A9A9A"), stroke: none)
  draw.circle(P(pcx, pcy + 5), radius: pr * 0.985 * u * 1cm, fill: rgb("#B0B0B0"), stroke: none)

  // 扇区（自 12 点顺时针）
  let total = 0
  for (_, pct, _) in pie { total += pct }
  let start = 90.0
  for (name, pct, col) in pie {
    let span = 360 * pct / total
    wedge(pcx, pcy, pr, pr, start - span, start, col)
    start -= span
  }

  // 外侧标注（全部收进 872 画布内，并与饼图边缘留出空隙）
  txt(552, 28, "其他，", size: 8pt)
  txt(552, 44, "12%", size: 8pt)
  txt(722, 30, "石油，", size: 8pt)
  txt(722, 44, "10%", size: 8pt)
  txt(726, 92, "天然气，", size: 8pt, anchor: "west")
  txt(726, 106, "19%", size: 8pt, anchor: "west")
  txt(756, 250, "煤炭与", size: 8pt)
  txt(756, 264, "褐煤，", size: 8pt)
  txt(756, 278, "33%", size: 8pt)
  txt(508, 96, "电力，", size: 8pt, anchor: "east")
  txt(508, 110, "26%", size: 8pt, anchor: "east")
})
