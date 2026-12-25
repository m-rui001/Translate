// =====================================================================
// 图 26.2 —— 工业能源消费结构（1990/2000/2010/2017）与 2017 年饼图
// 原图：fig_26_26_2.png（877×329 px）
// 左：五类堆叠柱（steel industry / chemical, petrochemical /
//     non-metallic minerals / Mining & construction / Other），斜线纹理底；
// 右：2017 年 3D 饼图（same 五类：23%、16%、12%、4%、44%）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 877
#let H0 = 329
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#let txt(x, y, s, size: 8pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#let c-steel = rgb("#2F528F")
#let c-chem = rgb("#ED7D31")
#let c-min = rgb("#BFBFBF")
#let c-mine = rgb("#FFC000")
#let c-other = rgb("#5B9BD5")

// 绘图区：x=68..358，y=18（4000）..228（0）
#let xl = 68
#let xr = 358
#let ytop = 18
#let ybot = 228
#let yy(v) = ybot - v * (ybot - ytop) / 4000

// 斜线纹理背景辅助
#let hatch(x0, y0, x1, y1, step: 9) = {
  let n = int((x1 - x0 + y1 - y0) / step)
  for i in range(n) {
    let c = y0 + i * step
    let xa = calc.max(x0, c - y1 + x0)
    let ya = c - (xa - x0)
    let xb = calc.min(x1, c - y0 + x0)
    let yb = c - (xb - x0)
    if xa < xb {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: rgb("#E3E3E3"), thickness: 0.5pt))
    }
  }
}

#let data = (
  (1990, (450, 280, 250, 80, 800)),
  (2000, (420, 280, 220, 100, 900)),
  (2010, (650, 380, 250, 150, 1450)),
  (2017, (700, 450, 280, 170, 1410)),
)
#let cols = (c-steel, c-chem, c-min, c-mine, c-other)

// 饼图
#let pcx = 660
#let pcy = 155
#let prx = 165
#let pry = 88
#let pie = (
  ("钢铁工业，23%", 23, c-steel),
  ("化工与石化，16%", 16, c-chem),
  ("非金属矿物，12%", 12, c-min),
  ("采矿与建筑，4%", 4, c-mine),
  ("其他，44%", 44, c-other),
)

#let wedge(cx, cy, rx, ry, a0, a1, fill) = {
  let pts = ((cx, cy),)
  let n = calc.max(2, calc.ceil((a1 - a0) / 2))
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: white, thickness: 1pt))
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // ============ 左图 ============
  hatch(xl, ytop, xr, ybot)
  for k in range(5) {
    let v = k * 1000
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#D9D9D9"), thickness: 0.5pt))
    txt(40, yy(v), if v == 0 { "0" } else { str(v) }, size: 8.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: rgb("#A6A6A6"), thickness: 0.7pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: rgb("#A6A6A6"), thickness: 0.7pt))

  let centers = (108, 178, 248, 318)
  let bw = 42
  for (i, (yr, vals)) in data.enumerate() {
    let cx = centers.at(i)
    let acc = 0
    for (j, v) in vals.enumerate() {
      let y0 = yy(acc)
      let y1 = yy(acc + v)
      draw.rect(P(cx - bw / 2, y0), P(cx + bw / 2, y1), fill: cols.at(j), stroke: none)
      acc += v
    }
    txt(cx, 247, str(yr), size: 8.5pt)
  }

  // 图例（两列）
  let leg = (
    ("钢铁工业", c-steel, 45, 268), ("化工与石化", c-chem, 225, 268),
    ("非金属矿物", c-min, 45, 284), ("采矿与建筑", c-mine, 235, 284),
    ("其他", c-other, 45, 300),
  )
  for (name, col, lx, ly) in leg {
    draw.rect(P(lx, ly - 5), P(lx + 10, ly + 5), fill: col, stroke: none)
    txt(lx + 14, ly, name, size: 7.2pt, anchor: "west")
  }

  // ============ 右图：2017 饼图 ============
  txt(pcx, 16, "2017", size: 10pt)
  // 立体厚度
  for k in range(8) {
    draw.circle(P(pcx, pcy + 8), radius: 1pt, fill: none, stroke: none)
  }
  // 底部深色椭圆
  draw.circle(P(pcx, pcy + 18), radius: pry * u * 1cm, fill: rgb("#D0D0D0"), stroke: none)
  // 用压扁扇形绘制饼体
  let total = 0
  for (_, pct, _) in pie { total += pct }
  let start = 90.0
  // 厚度阴影
  for (_, pct, col) in pie {
    let span = 360 * pct / total
    wedge(pcx, pcy + 12, prx, pry, start - span, start, col.darken(20%))
    start -= span
  }
  // 顶面
  start = 90.0
  for (name, pct, col) in pie {
    let span = 360 * pct / total
    wedge(pcx, pcy, prx, pry, start - span, start, col)
    start -= span
  }

  // 饼图外侧标注
  txt(452, 72, "其他，", size: 8pt, anchor: "center")
  txt(452, 88, "44%", size: 8pt, anchor: "center")
  txt(775, 48, "钢铁", size: 8pt)
  txt(775, 64, "工业，", size: 8pt)
  txt(775, 80, "23%", size: 8pt)
  txt(872, 244, "化工，", size: 7.5pt, anchor: "east")
  txt(872, 260, "石化，", size: 7.5pt, anchor: "east")
  txt(872, 276, "16%", size: 7.5pt, anchor: "east")
  txt(700, 290, "非金属", size: 7.2pt, fill: luma(140), anchor: "west")
  txt(700, 306, "矿物，12%", size: 7.2pt, fill: luma(140), anchor: "west")
  txt(540, 280, "采矿与", size: 7.5pt)
  txt(540, 296, "建筑，", size: 7.5pt)
  txt(540, 312, "4%", size: 7.5pt)
})
