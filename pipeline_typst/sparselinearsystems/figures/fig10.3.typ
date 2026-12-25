// =====================================================================
// 图 10.3 —— 标准稀疏化 IC 与使用中间内存的 IC 第一步填充示意
// 原图：pipeline_typst/sparselinearsystems/figures/fig10.3.png（474×141 px）
//
// 内容：两个 5×5 矩阵（下三角模式）。
//   左图：标准稀疏化 IC 因子分解。第 1 行第 1 列的 $*$ 与 $delta$ 分别表示
//         $tilde(L)_(1:n,1)$ 与 $tilde(R)_(1:n,1)$ 的元素；丢弃小元素后不产生填充。
//   右图：使用中间内存的不完全因子分解第一步，右图中 $f$ 表示产生的填充元素。
// 第 1 行和第 1 列中绝对值较小的元素记为 $delta$，填充元素记为 $f$。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 474
#let H = 141
#let u = 11 / W
#set page(width: 11cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")

// 单个括号曲线：x = xout + (xtip - xout) * q^2（q 从 -1 到 1），
// 形状为向内侧弯曲的平滑弧线，与原图大括号一致。
#let paren(xout, xtip, y0, y1) = {
  let pts = ()
  for k in range(0, 33) {
    let q = 2 * k / 32 - 1
    let y = y0 + (y1 - y0) * (k / 32)
    let x = xout + (xtip - xout) * q * q
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: 1.0pt + ink)
}
// 一对圆括号：xl 为左括号外侧，xr 为右括号外侧，上下端分别内收 11 px
#let brackets(xl, xr, y0, y1) = {
  paren(xl, xl + 11, y0, y1)
  paren(xr, xr - 11, y0, y1)
}

// 星号：五条从中心辐射的短线（对应原图印刷体的 *）
#let star(x, y) = {
  let rr = 4.6
  for k in range(5) {
    let ang = 90deg + k * 72deg
    let dx = calc.cos(ang) * rr
    let dy = calc.sin(ang) * rr
    draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: (paint: ink, thickness: 0.95pt))
  }
}
#let flet(x, y) = draw.content(P(x, y), anchor: "center", text(size: 14pt, fill: ink)[$f$])
#let dsym(x, y) = draw.content(P(x, y), anchor: "center", text(size: 13pt, fill: ink)[$delta$])

// 行/列坐标（像素）
#let rows = (5.6, 34.0, 62.0, 89.8, 117.6)
#let c1 = (31.5, 68.5, 106.5, 143.0, 178.5)
#let c2 = (290.5, 327.5, 365.5, 403.0, 440.8)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 两对括号
  brackets(15, 195, rows.at(0) - 8, rows.at(4) + 10)
  brackets(274, 458, rows.at(0) - 8, rows.at(4) + 10)

  // ---------------- 左图：标准稀疏化 IC ----------------
  // 第 1 行：前三列为 *，后两列为小元素 δ
  for c in range(3) { star(c1.at(c), rows.at(0)) }
  dsym(c1.at(3), rows.at(0))
  dsym(c1.at(4), rows.at(0))
  // 第 2、3 行：首列 *，第 2、3 列填充 f
  for r in (1, 2) {
    star(c1.at(0), rows.at(r))
    flet(c1.at(1), rows.at(r))
    flet(c1.at(2), rows.at(r))
  }
  // 第 4、5 行：首列小元素 δ
  dsym(c1.at(0), rows.at(3))
  dsym(c1.at(0), rows.at(4))

  // ---------------- 右图：使用中间内存的 IC ----------------
  for c in range(3) { star(c2.at(c), rows.at(0)) }
  dsym(c2.at(3), rows.at(0))
  dsym(c2.at(4), rows.at(0))
  // 第 2、3 行：首列 *，其余 4 列均为填充 f
  for r in (1, 2) {
    star(c2.at(0), rows.at(r))
    for c in range(1, 5) { flet(c2.at(c), rows.at(r)) }
  }
  // 第 4、5 行：首列 δ，第 2、3 列填充 f
  for r in (3, 4) {
    dsym(c2.at(0), rows.at(r))
    flet(c2.at(1), rows.at(r))
    flet(c2.at(2), rows.at(r))
  }
})
