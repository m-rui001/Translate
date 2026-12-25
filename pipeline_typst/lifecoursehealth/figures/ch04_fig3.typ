// ============================================================
//  图 4.3（原 ch04_fig3.png） 按年龄与社会经济分类（NS-SEC）划分的
//  男性与女性长期患病受限百分比（一般住户调查 52）。
//  原图 1305×1746；上下两面板各 8 类 × 4 个年龄组。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 1746
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // 8 个 NS-SEC 类别的条形颜色（与图例一一对应）
  let cols = (
    rgb("#c8d9b8"), rgb("#a4bf95"), rgb("#8a9a82"), rgb("#b9c97e"),
    rgb("#96ab52"), rgb("#5f8f7d"), rgb("#5f7a2a"), rgb("#0f6b45"),
  )
  let legend = (
    "大型雇主与高级管理人员", "高级专业人员", "初级管理与专业人员", "中级人员",
    "小雇主与自营者", "下级监督与技术工人", "半常规工人", "常规工人",
  )

  let x0 = 67
  let x1 = 1295
  let group_starts = (89, 402, 714, 1024)
  let bar_w = 27.8
  let ages = ("0–15", "16–44", "45–64", "65 及以上")

  // 各面板 8 类 × 4 年龄组数据（%）
  let male = (
    (4.2, 2.8, 4.9, 3.6, 4.6, 4.8, 3.8, 5.9),
    (9.0, 3.3, 8.1, 8.0, 10.0, 11.2, 17.5, 16.2),
    (15.5, 16.5, 20.0, 26.0, 23.0, 29.0, 34.0, 35.8),
    (39.0, 40.0, 34.0, 46.5, 42.2, 41.5, 42.2, 50.0),
  )
  let female = (
    (1.5, 2.3, 4.9, 9.0, 2.8, 7.1, 3.8, 2.5),
    (6.8, 7.3, 10.8, 15.0, 8.0, 9.8, 14.0, 15.0),
    (12.0, 18.0, 22.0, 23.0, 23.0, 25.0, 33.0, 39.0),
    (34.0, 38.0, 41.0, 41.5, 39.0, 41.2, 41.2, 52.0),
  )

  // 画一个面板（y_top = 60% 处，y_bot = 0% 处）
  let panel(y_top, y_bot, title, letter, data) = {
    let y(v) = y_bot - v * (y_bot - y_top) / 60
    // 水平网格与纵轴刻度
    for v in (0, 10, 20, 30, 40, 50, 60) {
      let yy = y(v)
      ln((x0, yy), (x1, yy), stroke: st(if v == 0 { c-ink } else { c-gray }, if v == 0 { 1.0pt } else { 0.75pt }))
      txt(58, yy + 1, str(v), size: 7.8pt, anchor: "east")
    }
    // 纵向轴线
    ln((x0, y_top - 8), (x0, y_bot), stroke: st(c-ink, 1.0pt))
    // 面板标记与“Percent”
    txt(16, y_top - 108, letter, size: 9.0pt, fill: rgb("#6a9e3f"), anchor: "west")
    txt(16, y_top - 64, [百分比], size: 9.0pt, anchor: "west")
    txt(270, y_top + 42, [社会经济分类（NS-SEC）], size: 8.4pt, anchor: "west")
    // 柱形
    for (gi, vals) in data.enumerate() {
      for (ci, v) in vals.enumerate() {
        let left = group_starts.at(gi) + ci * bar_w
        rect(left, y(v), left + bar_w, y_bot, fill: cols.at(ci), stroke: st(c-ink, 0.85pt))
      }
      txt(group_starts.at(gi) + 4 * bar_w, y_bot + 36, ages.at(gi), size: 7.8pt)
    }
  }

  // 上：男性
  panel(135, 720, "Males", "(a) 男性", male)
  txt(680, 766, [年龄], size: 8.8pt)
  // 下：女性
  panel(916, 1500, "Females", "(b) 女性", female)
  txt(680, 1546, [年龄], size: 8.8pt)

  // ---------- 底部图例（两列四行） ----------
  for (i, lab) in legend.enumerate() {
    let col = if i < 4 { 10 } else { 370 }
    let row = calc.rem(i, 4)
    let yy = 1578 + row * 34
    rect(col, yy - 14, col + 18, yy + 5, fill: cols.at(i), stroke: st(c-ink, 1.0pt))
    txt(col + 30, yy - 4, lab, size: 7.6pt, anchor: "west")
  }

  // ---------- 右下注释与来源 ----------
  txt(745, 1610, [注：NS-SEC = 国家统计社会经济分类。], size: 7.4pt, anchor: "west")
  txt(745, 1650, [来源：英国国家统计局，], size: 7.4pt, anchor: "west")
  txt(745, 1682, [一般住户调查⁵²。], size: 7.4pt, anchor: "west")
}, length: 1cm))
