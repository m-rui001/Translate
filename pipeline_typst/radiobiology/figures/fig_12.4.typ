// =====================================================================
// 图 12.4 —— N=300 公众对 20 年内各类环境/辐射风险感知（%）
// 水平堆叠条形图：No risk / Very low / Low / Moderate / High /
// Very high / Don't know/no answer，六类风险来源。
// 原图：fig_12.4.png（933×566 px）
// 纯 CeTZ：标题、坐标轴 0–100%、六个堆叠条、引线小标签、底部图例。
// 数据按原图百分比逐段标注（0% 起，条内数字与图中一致）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 566
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

// 七种图例颜色
#let cols = (
  rgb("#4a1a6a"),  // No risk
  rgb("#6a3d8c"),  // Very low
  rgb("#8a5a9e"),  // Low
  rgb("#b088b8"),  // Moderate
  rgb("#1f4e8c"),  // High
  rgb("#7ac0e0"),  // Very high
  rgb("#b0b0b0"),  // Don't know
)
// 六行数据 (label, 百分比数组)
#let rows = (
  ("环境污染", (7, 26, 44, 15, 4, 2, 2)),
  ("气候危机", (14, 22, 37, 17, 5, 3, 2)),
  ("天然辐射（来自土壤或太空）", (16, 27, 26, 12, 3, 12, 4)),
  ("建筑中使用含低水平放射性的\n再生材料", (10, 17, 30, 21, 9, 13, 1)),
  ("使用电离辐射进行医学检查或治疗", (11, 19, 28, 19, 4, 17, 2)),
  ("氡导致的室内空气污染", (6, 19, 22, 22, 9, 19, 3)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  T(45, 25, [N=300], size: 15pt, anchor: "west", fill: rgb("#555555"))
  T(530, 25, [风险感知], size: 16pt, weight: "bold")
  T(465, 55, [您认为未来 20 年内以下因素对您的健康构成的潜在风险有多大……], size: 13pt)

  // 绘图区
  let x0 = 500
  let x1 = 925
  let ytop = 80
  let rowh = 70
  let barh = 24
  // 竖向网格与刻度
  for pct in range(0, 101, step: 20) {
    let x = x0 + (x1 - x0) * pct / 100
    draw.line(P(x, ytop - 8), P(x, ytop + rows.len() * rowh + 8), stroke: (paint: rgb("#dddddd"), thickness: 0.8pt))
    T(x, ytop + rows.len() * rowh + 22, str(pct) + "%", size: 10pt)
  }
  // 轴
  draw.line(P(x0, ytop - 8), P(x1, ytop - 8), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.line(P(x0, ytop + rows.len() * rowh + 8), P(x1, ytop + rows.len() * rowh + 8), stroke: (paint: rgb("#888888"), thickness: 1pt))

  // 每行
  for (ri, (label, vals)) in rows.enumerate() {
    let ymid = ytop + ri * rowh + 38
    let yb0 = ymid - barh / 2
    let yb1 = ymid + barh / 2
    // 标签换行
    let parts = label.split("\n")
    let n = parts.len()
    for i in range(n) {
      T(285, ymid + (i - (n - 1) / 2) * 20, parts.at(i), size: 12pt, fill: rgb("#444444"))
    }
    // 条形
    let xcur = x0
    for (ci, v) in vals.enumerate() {
      let xw = xcur + (x1 - x0) * v / 100
      draw.rect(P(xcur, yb0), P(xw, yb1), fill: cols.at(ci), stroke: none)
      // 条内数字（>=5% 的段才写；小段用引线标签）
      if v >= 5 {
        let tc = if ci in (0, 1, 2, 3, 4) { white } else { rgb("#222222") }
        T((xcur + xw) / 2, ymid, str(v) + "%", size: 11pt, fill: tc)
      }
      xcur = xw
    }
    // 小段引线标注（原图左侧 1–3% 的小标签）
    // 在条形左上方画小方框（极简）
    let xcur2 = x0
    for (ci, v) in vals.enumerate() {
      let xw0 = xcur2
      let xw1 = xcur2 + (x1 - x0) * v / 100
      if v < 5 {
        // 小方框放在条上方
        let bx = (xw0 + xw1) / 2
        let by = yb0 - 16
        let tx = bx
        if bx < x0 + 30 { tx = x0 - 18 }
        if bx > x1 - 20 { tx = x1 - 16 }
        draw.line(P(bx, yb0 - 2), P(tx, by + 8), stroke: (paint: rgb("#888888"), thickness: 0.8pt))
        draw.rect(P(tx - 15, by - 9), P(tx + 15, by + 8), fill: white, stroke: (paint: rgb("#999999"), thickness: 0.8pt))
        T(tx, by, str(v) + "%", size: 9pt)
      }
      xcur2 = xw1
    }
  }

  // 底部图例
  let lx = 80
  let ly = 549
  let legend = (
    ("无风险", 0), ("极低", 1), ("低", 2), ("中等", 3),
    ("高", 4), ("极高", 5), ("不知道/未答", 6),
  )
  for (li, (lab, ci)) in legend.enumerate() {
    let xx = 92 + li * 118
    draw.rect(P(xx, ly - 8), P(xx + 14, ly + 6), fill: cols.at(ci), stroke: none)
    T(xx + 20, ly, lab, size: 9pt, anchor: "west")
  }
})
