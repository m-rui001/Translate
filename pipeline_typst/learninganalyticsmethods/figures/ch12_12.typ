// 图 12.12 学习管理系统日志的序列索引图：上方为 12 状态序列索引图主体，下方为状态配色图例
#set page(width: 400pt, height: 242pt, margin: 0pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let S = 400.0 / 805
#context canvas({
  import draw: *
  draw.rect((0pt, 0pt), (400pt, -242pt), fill: white, stroke: none)

  // 状态配色（与图例一致）
  let palette = (
    rgb("#8dd3c7"), rgb("#ffffb3"), rgb("#bebada"), rgb("#fb8072"),
    rgb("#80b1d3"), rgb("#fdb462"), rgb("#b3de69"), rgb("#fccde5"),
    rgb("#d9d9d9"), rgb("#bc80bd"), rgb("#ccebc5"), rgb("#fae462"),
  )
  // 按起始状态分组的序列条数：Course_view 最多，其后依次减少
  let groups = (
    (2, 36), (6, 24), (1, 20), (7, 14), (9, 12), (4, 10),
    (0, 8), (3, 6), (5, 6), (8, 6), (10, 4), (11, 4),
  )
  let nrows = 150
  let ncols = 90
  let x0 = 26pt
  let y0 = 12pt
  let pw = 358pt
  let ph = 150pt
  let cw = pw / ncols
  let ch = ph / nrows
  let cell(r, c, st) = {
    let h = calc.rem(r * 37 + c * 91 + r * c * 13 + 17, 1000)
    let len = 28 + calc.rem(r * 53 + 7, 62)
    if c >= len { return none }
    if c == 0 { return st }
    let prev = calc.rem(h + 41, 1000)
    if prev < 680 { return none }
    calc.rem(h * 7 + c * 3 + r, 12)
  }
  let row = 0
  for (g, cnt) in groups {
    // 组间细分隔
    if row > 0 {
      draw.line((x0, -(y0 + row * ch)), (x0 + pw, -(y0 + row * ch)), stroke: 0.3pt + luma(235))
    }
    for k in range(cnt) {
      let r = row + k
      let seq = ()
      let cur = g
      for c in range(ncols) {
        let h = calc.rem(r * 37 + c * 91 + r * c * 13 + 17, 1000)
        let len = 28 + calc.rem(r * 53 + 7, 62)
        if c >= len { break }
        // 保持前一状态，否则按确定性伪随机转到其他状态
        if c > 0 {
          let stay = calc.rem(h + r * 29 + 41, 1000)
          if stay >= 680 {
            let nxt = calc.rem(h * 7 + c * 3 + r * 5 + 11, 11)
            cur = if nxt >= cur { nxt + 1 } else { nxt }
            cur = calc.rem(cur, 12)
          }
        }
        draw.rect(
          (x0 + c * cw, -(y0 + r * ch)),
          (x0 + (c + 1) * cw, -(y0 + (r + 1) * ch)),
          fill: palette.at(cur), stroke: none,
        )
      }
    }
    row += cnt
  }
  // 坐标轴
  draw.line((x0, -(y0 + ph)), (x0 + pw, -(y0 + ph)), stroke: 0.5pt + luma(120))
  draw.line((x0, -y0), (x0, -(y0 + ph)), stroke: 0.5pt + luma(120))
  for t in (0, 25, 50, 75) {
    let xx = x0 + pw * t / 100
    draw.line((xx, -(y0 + ph)), (xx, -(y0 + ph + 3pt)), stroke: 0.5pt + luma(120))
    draw.content((xx, -(y0 + ph + 9pt)), anchor: "north", text(size: 6.5pt, fill: luma(60))[#t])
  }
  draw.content((x0 + pw / 2, -(y0 + ph + 22pt)), anchor: "south", text(size: 7pt, fill: luma(40))[位置])
  draw.content((x0 + pw / 2, -10pt), anchor: "south", text(size: 7pt, fill: luma(40))[序列（按首状态排序）])

  // ===== 下方图例（沿用原图 805×130 的版式，缩放至 400×64.6） =====
  let P(x, y) = (x * S * 1pt, -(168pt + y * S * 1pt))
  let F(n) = n * S * 1pt
  let items = (
    (15, 30, "#8dd3c7", "应用"), (145, 30, "#ffffb3", "作业"),
    (275, 30, "#bebada", "课程浏览"), (405, 30, "#fb8072", "伦理"),
    (535, 30, "#80b1d3", "反馈"), (665, 30, "#fdb462", "常规"),
    (15, 85, "#b3de69", "小组作业"), (145, 85, "#fccde5", "说明"),
    (275, 85, "#d9d9d9", "学习分析类型"), (405, 85, "#bc80bd", "实践"),
    (535, 85, "#ccebc5", "社交"), (665, 85, "#fae462", "理论"),
  )
  for (x, y, col, lab) in items {
    draw.rect(P(x, y), P(x + 26, y + 26), fill: rgb(col), stroke: 0.5pt + luma(80))
    draw.content(P(x + 34, y + 13), text(size: F(13), fill: black)[#lab], anchor: "west")
  }
})
