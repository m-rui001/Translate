// 图 1.2：4×4 随机数阵列（左）以及不同占据概率 p 下被置位的格点（右）
// 全部图形由 CeTZ 显式绘制；坐标采用原图像素（左上原点，y 向下）。
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 6.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

// 原图尺寸（像素）与比例换算
#let W = 1402
#let H = 653
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

// 左侧热图的随机数矩阵，按画面从上到下逐行记录
#let vals = (
  (0.13, 0.94, 0.90, 0.55),
  (0.67, 0.30, 0.80, 0.94),
  (0.78, 0.56, 0.29, 0.88),
  (0.79, 0.02, 0.98, 0.60),
)
// 与矩阵对应的两位小数字符串（保留末尾 0）
#let vstr = (
  ("0.13", "0.94", "0.90", "0.55"),
  ("0.67", "0.30", "0.80", "0.94"),
  ("0.78", "0.56", "0.29", "0.88"),
  ("0.79", "0.02", "0.98", "0.60"),
)
// 右侧九个 4×4 格点阵列，按 p = 0.1 … 0.9 排列；每个矩阵自下而上为 y = 1…4
#let mats = (
  ((0,0,0,0),(0,0,0,0),(0,0,0,0),(0,1,0,0)),
  ((1,0,0,0),(0,0,0,0),(0,0,0,0),(0,1,0,0)),
  ((1,0,0,0),(0,0,0,0),(0,0,1,0),(0,1,0,0)),
  ((1,0,0,0),(0,1,0,0),(0,0,1,0),(0,1,0,0)),
  ((1,0,0,0),(0,1,0,0),(0,0,1,0),(0,1,0,0)),
  ((1,0,0,1),(0,1,0,0),(0,1,1,0),(0,1,0,1)),
  ((1,0,0,1),(1,1,0,0),(0,1,1,0),(0,1,0,1)),
  ((1,0,0,1),(1,1,0,0),(1,1,1,0),(1,1,0,1)),
  ((1,0,1,1),(1,1,1,0),(1,1,1,1),(1,1,0,1)),
)
// 右侧子图位置（像素）
#let px = (715, 975, 1235)
#let py = (43, 251, 460)
#let pw = 150

#context canvas({
  import draw: *
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左图：4×4 随机数热图 ----
  let lx0 = 28
  let ly0 = 43
  let lw = 570
  let cw = lw / 4
  for j in range(4) {
    for i in range(4) {
      let v = vals.at(j).at(i)
      // 数值越大颜色越深（与 matplotlib 灰度色带一致）
      let col = luma(100% * (1 - v))
      let x0 = lx0 + i * cw
      let y0 = ly0 + j * cw
      draw.rect(P(x0, y0), P(x0 + cw, y0 + cw), fill: col, stroke: (paint: black, thickness: 0.7pt))
      // 深色格点用白字，浅色格点用黑字
      let tcol = if v >= 0.55 { white } else { black }
      draw.content(P(x0 + cw / 2, y0 + cw / 2), text(size: 7.5pt, fill: tcol)[#vstr.at(j).at(i)])
    }
  }
  // 左图坐标轴刻度
  for k in range(4) {
    let x = lx0 + (k + 0.5) * cw
    draw.content(P(x, ly0 + 4 * cw + 20), text(size: 7pt)[#(k + 1)])
    let y = ly0 + (3 - k + 0.5) * cw
    draw.content(P(lx0 - 20, y), text(size: 7pt)[#(k + 1)])
  }

  // ---- 右图：九个 p 值下的 4×4 格点阵列 ----
  for idx in range(9) {
    let r = calc.floor(idx / 3)
    let c = calc.rem(idx, 3)
    let x0 = px.at(c)
    let y0 = py.at(r)
    let s = pw / 4
    // 子图外框
    draw.rect(P(x0, y0), P(x0 + pw, y0 + pw), fill: white, stroke: (paint: luma(90), thickness: 0.6pt))
    // 黑色置位格点（矩阵第 0 行为 y=1）
    let m = mats.at(idx)
    for j in range(4) {
      for i in range(4) {
        if m.at(j).at(i) == 1 {
          let rx0 = x0 + i * s
          let ry0 = y0 + j * s
          draw.rect(P(rx0, ry0), P(rx0 + s, ry0 + s), fill: black, stroke: none)
        }
      }
    }
    // 子图标题 p = 0.1 … 0.9
    draw.content(P(x0 + pw / 2, y0 - 14), text(size: 8pt)[p=#((idx + 1) / 10)])
    // 坐标刻度 1…4
    for k in range(4) {
      let tx = x0 + (k + 0.5) * s
      let ty = y0 + (3 - k + 0.5) * s
      draw.line(P(tx, y0 + pw), P(tx, y0 + pw + 4), stroke: (thickness: 0.5pt, paint: luma(80)))
      draw.content(P(tx, y0 + pw + 17), text(size: 6.5pt)[#(k + 1)])
      draw.line(P(x0, ty), P(x0 - 4, ty), stroke: (thickness: 0.5pt, paint: luma(80)))
      draw.content(P(x0 - 12, ty), text(size: 6.5pt)[#(k + 1)])
    }
  }
})
