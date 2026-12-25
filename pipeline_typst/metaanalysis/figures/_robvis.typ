// ============================================================
//  robvis 系列图形（风险偏倚加权条形图 / 交通灯图）公用绘制工具
//  所有坐标按原图像素，调用前需先创建 kit。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": st, ink

#let _hex(c) = rgb(c)

// ---- 加权百分比条形图 ----
// rows: ((标签, (比例1, 比例2, ...)), ...)
// pal:  各分类的颜色数组；legend: 图例文字
#let robvisBars(k, W, H, rows, pal, legend, title: none, note: none) = {
  let x0 = 0.435 * W
  let x1 = 0.965 * W
  let axisY = 0.655 * H
  let labelX = 0.395 * W
  if title != none {
    (k.txt)(W / 2, 0.045 * H, title, size: 7.0pt, weight: "bold")
  }
  let top = if title == none { 0.085 * H } else { 0.125 * H }
  let bot = axisY - 0.065 * H
  let n = rows.len()
  let bh = if n <= 4 { 0.052 * H } else { 0.046 * H }
  let step = if n > 1 { (bot - top) / (n - 1) } else { 0 }
  for (i, r) in rows.enumerate() {
    let (lab, vals) = r
    let y = top + i * step
    (k.txt)(labelX, y, lab, size: 5.8pt, anchor: "east")
    let cx = x0
    for (j, v) in vals.enumerate() {
      let w = v * (x1 - x0)
      if w > 0.4 {
        (k.rect)(cx, y - bh / 2, cx + w, y + bh / 2, fill: pal.at(j), stroke: st(ink, 0.8pt))
      }
      cx += w
    }
    (k.rect)(x0, y - bh / 2, cx, y + bh / 2, fill: none, stroke: st(ink, 0.8pt))
  }
  // 坐标轴
  (k.ln)((x0, axisY), (x1, axisY), stroke: st(ink, 1.3pt))
  for j in range(5) {
    let x = x0 + j * (x1 - x0) / 4
    (k.ln)((x, axisY), (x, axisY + 5), stroke: st(ink, 0.9pt))
    (k.txt)(x, axisY + 30, [#(j * 25)%], size: 5.5pt)
  }
  // 图例
  let lx = 0.44 * W
  let ly0 = 0.79 * H
  let ly1 = 0.97 * H
  let sw = 0.018 * W
  (k.rect)(lx, ly0, 0.91 * W, ly1, fill: none, stroke: st(ink, 1.4pt))
  let cellW = (0.91 * W - lx) / legend.len()
  for (j, t) in legend.enumerate() {
    let cx = lx + j * cellW + 0.015 * W
    let cy = (ly0 + ly1) / 2
    (k.rect)(cx, cy - 0.04 * H, cx + sw, cy + 0.04 * H, fill: pal.at(j), stroke: st(ink, 1.0pt))
    (k.txt)(cx + sw + 0.02 * W, cy, t, size: 5.2pt, anchor: "west")
  }
}

// ---- 交通灯图（风险偏倚汇总与逐项判断） ----
// pal: 字典 sym -> (fill, fg, 字符)；rows: 二维数组，每行长度为 domains+1（最后一列为 Overall）
#let robvisTl(k, W, H, rows, doms, pal, symOrder, notes: (), legend: (), title: "Risk of bias domains", rowLabel: "Study", overallLabel: "Overall") = {
  let left = 0.035 * W
  let top = 0.032 * H
  let headerH = 0.026 * H
  let labelW = 0.05 * W
  let tableW = W - 2 * left
  let ncol = doms.len() + 1
  let colW = (tableW - labelW) / ncol
  let rowTop = top + headerH + 0.004 * H
  let rowArea = 0.705 * H
  let rowH = rowArea / rows.len()
  // 标题
  (k.txt)(W / 2, top - 0.016 * H, title, size: 6.2pt)
  // 表头
  for (j, d) in doms.enumerate() {
    let x = left + labelW + j * colW
    (k.rect)(x, top, x + colW, top + headerH, fill: rgb("#8f8f8f"), stroke: st(rgb("#666666"), 0.8pt))
    (k.txt)(x + colW / 2, top + headerH / 2, d, size: 5.5pt)
  }
  let xo = left + labelW + doms.len() * colW
  (k.rect)(xo, top, xo + colW, top + headerH, fill: rgb("#8f8f8f"), stroke: st(rgb("#666666"), 0.8pt))
  (k.txt)(xo + colW / 2, top + headerH / 2, overallLabel, size: 5.5pt)
  // 左侧“Study”竖排标题
  (k.txt)(left * 0.35, top + headerH + rowArea / 2, rowLabel, size: 6.0pt, angle: -90deg)
  // 行
  for (i, row) in rows.enumerate() {
    let y0 = rowTop + i * rowH
    let yc = y0 + rowH / 2
    // 行标签格
    (k.rect)(left, y0, left + labelW, y0 + rowH, fill: rgb("#8f8f8f"), stroke: st(rgb("#666666"), 0.8pt))
    (k.txt)(left + labelW / 2, yc, [Study #(i + 1)], size: 3.8pt, angle: -90deg)
    for (j, s) in row.enumerate() {
      let x0 = left + labelW + j * colW
      let isOverall = j == doms.len()
      if isOverall {
        (k.rect)(x0, y0, x0 + colW, y0 + rowH, fill: rgb("#cfcfcf"), stroke: st(rgb("#999999"), 0.7pt))
      } else {
        (k.rect)(x0, y0, x0 + colW, y0 + rowH, fill: white, stroke: st(rgb("#999999"), 0.7pt))
      }
      let (fill, fg, ch) = pal.at(s)
      let r = 0.36 * calc.min(colW, rowH)
      (k.circle)(x0 + colW / 2, yc, r, fill: fill, stroke: st(ink, 1.2pt))
      if ch != "" {
        (k.txt)(x0 + colW / 2, yc, ch, size: 11pt, weight: "bold", fill: fg)
      }
    }
  }
  // 底部域说明
  let fy = rowTop + rowArea + 0.012 * H
  if notes.len() > 0 {
    (k.txt)(left, fy + 0.012 * H, "Domains:", size: 5.2pt, anchor: "west")
    for (i, t) in notes.enumerate() {
      (k.txt)(left, fy + (0.03 + i * 0.024) * H, t, size: 4.9pt, anchor: "west")
    }
  }
  // 图例
  let lx = 0.79 * W
  let ly = fy + 0.004 * H
  if legend.len() > 0 {
    (k.txt)(lx, ly, "Judgement", size: 5.2pt, anchor: "west")
    for (i, item) in legend.enumerate() {
      let (s, text) = item
      let (fill, fg, ch) = pal.at(s)
      let cy = ly + (0.034 + i * 0.036) * H
      (k.circle)(lx + 0.012 * W, cy, 0.012 * H, fill: fill, stroke: st(ink, 1.0pt))
      if ch != "" { (k.txt)(lx + 0.012 * W, cy, ch, size: 6pt, weight: "bold", fill: fg) }
      (k.txt)(lx + 0.03 * W, cy, text, size: 5.2pt, anchor: "west")
    }
  }
}
