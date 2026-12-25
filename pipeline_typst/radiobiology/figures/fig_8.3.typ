// =====================================================================
// 图 8.3 —— 不同职业/来源（工业、医疗、军事、核、其他）的年有效剂量
// 与年集体有效剂量随时期变化（1975–2002）
// 原图：fig_8.3.png（1247×1203 px）
// 纯 CeTZ 手绘：上下两个分组柱状图（6 个时期 × 5 类来源）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 1203
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let cats = (
  ("工业", rgb("#2a5a9a")),
  ("医疗", rgb("#b06aa8")),
  ("军事", rgb("#9fd0e8")),
  ("核", rgb("#4a2266")),
  ("其他", rgb("#8a8a8a")),
)

// 通用分组柱状图
#let barplot(px0, py0, px1, py1, ymax, ystep, ylab, ylab2, rows) = {
  let nrows = rows.len()
  let ncat = cats.len()
  let plotw = px1 - px0
  let plotl = py1 - py0
  let Y(v) = py1 - v / ymax * plotl
  // y 轴与刻度
  draw.line(P(px0, py1), P(px0, py0), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  draw.line(P(px0, py1), P(px1, py1), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  let nstep = int(ymax / ystep)
  for k in range(0, nstep + 1) {
    let v = k * ystep
    draw.line(P(px0 - 6, Y(v)), P(px0, Y(v)), stroke: 1pt)
    T(px0 - 10, Y(v), str(v), size: 9pt, anchor: "east")
  }
  // 纵轴标签
  draw.content(P(px0 - 54, (py0 + py1) / 2), text(size: 10pt, rotate(-90deg, reflow: true)[#ylab]), anchor: "center")
  // 图例
  let lx = px0 + 90
  for (i, (name, col)) in cats.enumerate() {
    let x = lx + i * 124
    draw.rect(P(x, py0 - 18), P(x + 14, py0 - 4), fill: col, stroke: none)
    T(x + 20, py0 - 10, name, size: 10pt, anchor: "west")
  }
  // 柱
  let gap = plotw / nrows
  let bw = gap * 0.62 / ncat
  for (r, (lab, vals)) in rows.enumerate() {
    let gx = px0 + r * gap + gap * 0.19
    for (c, v) in vals.enumerate() {
      let x1 = gx + c * bw
      let (_, col) = cats.at(c)
      // 柱体带由深到浅的近似渐变（分段）
      for s in range(8) {
        let t0 = s / 8
        let t1 = (s + 1) / 8
        let ya = Y(v * t0)
        let yb = Y(v * t1)
        let cc = col.lighten(t0 * 35%)
        draw.rect(P(x1 + 1, yb), P(x1 + bw - 1, ya), fill: cc, stroke: none)
      }
    }
    T(px0 + r * gap + gap / 2, py1 + 20, lab, size: 9pt)
  }
  T((px0 + px1) / 2, py1 + 44, [时期], size: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上图：年有效剂量
  let rows1 = (
    ("1975 - 1979", (1.55, 0.78, 1.25, 4.4, 0.45)),
    ("1980 - 1984", (1.35, 0.58, 0.70, 3.7, 0.25)),
    ("1985 - 1989", (0.87, 0.48, 0.67, 2.58, 0.15)),
    ("1990 - 1994", (0.46, 0.29, 0.15, 1.74, 0.06)),
    ("1995 - 1999", (0.36, 0.46, 0.07, 1.36, 0.06)),
    ("2000 - 2002", (0.32, 0.45, 0.07, 0.95, 0.05)),
  )
  barplot(110, 112, 1210, 488, 5.0, 1.0, "年有效剂量（mSv）", "", rows1)

  // 下图：年集体有效剂量
  let rows2 = (
    ("1975 - 1979", (800, 970, 380, 2280, 40)),
    ("1980 - 1984", (900, 1110, 210, 2960, 20)),
    ("1985 - 1989", (470, 1000, 200, 2470, 10)),
    ("1990 - 1994", (310, 720, 70, 1360, 10)),
    ("1995 - 1999", (280, 3500, 20, 970, 20)),
    ("2000 - 2002", (250, 3500, 15, 750, 10)),
  )
  barplot(110, 660, 1210, 1110, 4000, 500, "年集体有效剂量（人·Sv）", "", rows2)
})
