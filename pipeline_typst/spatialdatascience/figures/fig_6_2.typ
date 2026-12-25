// =====================================================================
// 图 6.2 —— 具有 x、y、波段和时间维度的四维栅格数据立方体（CeTZ 手工重绘）
// 原图：pipeline_typst/spatialdatascience/figures/fig_6_2.png（1536×960 px）
//
// 时间轴（2020-10-01 / 2020-10-13 / 2020-10-25）上三个时间片；
// 每个时间片向下投影为 4 个波段（bands）的栅格层叠（青/绿/粉/紫），
// 顶层画有 5×5 栅格与 x、y 方向标注。日期文字与箭头、单色块面均取自原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1536×960，宽 18 cm
#let u = 18 / 1536
#set page(width: 18cm, height: 960 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 顶层栅格 5×5 单元的填色（按原图取样的蓝色系数据值）
#let top-cells = (
  (rgb("#3fa6be"), rgb("#4091ad"), rgb("#3fa6be"), rgb("#4ebacc"), rgb("#87cad9")),
  (rgb("#409cb6"), rgb("#3fa6be"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#3fa6be")),
  (rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#3eb0c5"), rgb("#3fa6be")),
  (rgb("#3eb0c5"), rgb("#4ebacc"), rgb("#3eb0c5"), rgb("#3fa6be"), rgb("#3fa6be")),
  (rgb("#4ebacc"), rgb("#6ec2d3"), rgb("#409cb6"), rgb("#3fa6be"), rgb("#6ec2d3")),
)

// 顶层下面的三个波段层基色（绿、粉、紫）
#let band-colors = (rgb("#c2e0c7"), rgb("#f5d0d6"), rgb("#d8b2e3"))

// 一个时间片的层叠：左上角为顶层后左角 D(290,487)，前左角 A(170,550)，
// 前右角 B(407,550)，后右角 C(532,487)；共 4 层，层间向下错开 16.3 px
#let vtext(s) = rotate(-90deg, reflow: true, text(size: 13pt, s))

#let stack(ox) = {
  let A = (170, 550)
  let B = (407, 550)
  let C = (532, 487)
  let D = (290, 487)
  let dy = (48, 32.5, 16.5, 0) // 从最底层（紫）到最顶层（青）
  // 逐层绘制（底层先画，上层覆盖）
  for li in range(0, 4) {
    let d = dy.at(li)
    let q(p) = P(p.at(0) + ox, p.at(1) + d)
    let aa = q(A)
    let bb = q(B)
    let cc = q(C)
    let dd = q(D)
    // 面填充
    let fillcol = if li == 3 { top-cells } else { band-colors.at(2 - li) }
    if li == 3 {
      // 顶层：按 5×5 单元逐格着色
      for j in range(0, 5) {
        for i in range(0, 5) {
          let p00 = q((A.at(0) + i / 5 * (B.at(0) - A.at(0)) + j / 5 * (D.at(0) - A.at(0)),
                       A.at(1) + i / 5 * (B.at(1) - A.at(1)) + j / 5 * (D.at(1) - A.at(1))))
          let p10 = q((A.at(0) + (i + 1) / 5 * (B.at(0) - A.at(0)) + j / 5 * (D.at(0) - A.at(0)),
                       A.at(1) + (i + 1) / 5 * (B.at(1) - A.at(1)) + j / 5 * (D.at(1) - A.at(1))))
          let p11 = q((A.at(0) + (i + 1) / 5 * (B.at(0) - A.at(0)) + (j + 1) / 5 * (D.at(0) - A.at(0)),
                       A.at(1) + (i + 1) / 5 * (B.at(1) - A.at(1)) + (j + 1) / 5 * (D.at(1) - A.at(1))))
          let p01 = q((A.at(0) + i / 5 * (B.at(0) - A.at(0)) + (j + 1) / 5 * (D.at(0) - A.at(0)),
                       A.at(1) + i / 5 * (B.at(1) - A.at(1)) + (j + 1) / 5 * (D.at(1) - A.at(1))))
          draw.line(p00, p10, p11, p01, close: true, fill: fillcol.at(j).at(i), stroke: none)
        }
      }
    } else {
      draw.line(aa, bb, cc, dd, close: true, fill: fillcol, stroke: none)
    }
    // 网格线（两组各 5 条，灰细线）
    for k in range(1, 5) {
      let t = k / 5
      draw.line(q((A.at(0) + t * (B.at(0) - A.at(0)), A.at(1) + t * (B.at(1) - A.at(1)))),
        q((D.at(0) + t * (C.at(0) - D.at(0)), D.at(1) + t * (C.at(1) - D.at(1)))),
        stroke: 0.7pt + rgb("#bfbfbf"))
      draw.line(q((A.at(0) + t * (D.at(0) - A.at(0)), A.at(1) + t * (D.at(1) - A.at(1)))),
        q((B.at(0) + t * (C.at(0) - B.at(0)), B.at(1) + t * (C.at(1) - B.at(1)))),
        stroke: 0.7pt + rgb("#bfbfbf"))
    }
    // 层边框（黑色粗线）
    draw.line(aa, bb, cc, dd, close: true, stroke: 2.3pt + black)
  }
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(1536, 960), fill: white, stroke: none)

  // 时间轴（右端箭头）与三个时间点
  draw.line(P(88, 313), P(1433, 313), stroke: 2.1pt + black, mark: (end: "stealth", scale: 0.9))
  let dots = (352, 762, 1172)
  let dates = ("2020-10-01", "2020-10-13", "2020-10-25")
  for i in range(0, 3) {
    draw.circle(P(dots.at(i), 313), radius: 6.5 * u, fill: black, stroke: none)
    draw.content(P(dots.at(i), 286), text(size: 13pt, dates.at(i)))
  }
  // 轴名 time
  draw.content(P(1394, 286), text(size: 13pt, "time"))

  // 三个时间片的四维层叠，并由时间点引四条投影线到顶层四角
  for i in range(0, 3) {
    let ox = i * 410
    stack(ox)
    let dot = (dots.at(i), 313)
    for corner in ((170, 550), (407, 550), (532, 487), (290, 487)) {
      draw.line(P(dot.at(0), dot.at(1)), P(corner.at(0) + ox, corner.at(1)), stroke: 1.9pt + black)
    }
    // 重画圆点，使其位于投影线上方
    draw.circle(P(dots.at(i), 313), radius: 6.5 * u, fill: black, stroke: none)
  }

  // 方向标注 x、y（仅第一个时间片）
  draw.content(P(411, 471), text(size: 13pt, "x"))
  draw.content(P(212, 505), text(size: 13pt, "y"))
  // bands 竖排文字
  draw.content(P(127, 590), vtext("bands"))
})
