// 乌龟数据 3×3 成对关系矩阵（GGally pairs 风格，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 11.43cm, height: 11.43cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 11.43 / 640
// 3×3 网格：列 x 范围与行 y 范围
#let xs = ((18, 202), (216, 402), (414, 600))
#let ys = ((34, 208), (224, 398), (412, 586))
#let vars = ("length", "宽度", "身高")
#context canvas({
  bg(u, 640, 640)
  // 灰色分面条与标题
  for c in range(3) {
    let (x0, x1) = xs.at(c)
    draw.rect(P(u, x0, 10), P(u, x1, 34), fill: rgb("#D9D9D9"), stroke: none)
    txt(u, (x0 + x1) / 2, 22, vars.at(c), size: 13pt)
  }
  for r in range(3) {
    let (y0, y1) = ys.at(r)
    draw.rect(P(u, 604, y0), P(u, 632, y1), fill: rgb("#D9D9D9"), stroke: none)
    txtr(u, 618, (y0 + y1) / 2, vars.at(r), size: 13pt, ang: 90deg)
  }
  // 每个小面板：对角线为密度曲线，上三角为相关系数，下三角为散点
  let corr = ((none, "0.978***", "0.965***"), (none, none, "0.961***"), (none, none, none))
  for r in range(3) {
    for c in range(3) {
      let (x0, x1) = xs.at(c); let (y0, y1) = ys.at(r)
      let w = x1 - x0; let h = y1 - y0
      if r == c {
        // 密度曲线（灰底 + 白网格 + 黑曲线）
        draw.rect(P(u, x0, y0), P(u, x1, y1), fill: rgb("#EBEBEB"), stroke: none)
        for k in range(1, 4) { ln(u, x0 + w * k / 4, y0, x0 + w * k / 4, y1, stroke: 0.8pt + white) }
        for k in range(1, 4) { ln(u, x0, y0 + h * k / 4, x1, y0 + h * k / 4, stroke: 0.8pt + white) }
        let pts = ()
        for k in range(0, 81) {
          let t = k / 80
          let d = calc.exp(-((t - 0.34) * (t - 0.34)) / 0.022) + 0.35 * calc.exp(-((t - 0.72) * (t - 0.72)) / 0.02)
          pts.push((x0 + 6 + t * (w - 12), y1 - 12 - d * 120))
        }
        pl(u, pts, stroke: 1.8pt + black)
      } else if r < c {
        draw.rect(P(u, x0, y0), P(u, x1, y1), fill: white, stroke: 0.6pt + rgb("#DDDDDD"))
        txt(u, (x0 + x1) / 2, (y0 + y1) / 2 - 14, "Corr:", size: 16pt, fill: rgb("#444444"))
        txt(u, (x0 + x1) / 2, (y0 + y1) / 2 + 14, corr.at(r).at(c), size: 16pt, fill: rgb("#444444"))
      } else {
        draw.rect(P(u, x0, y0), P(u, x1, y1), fill: rgb("#EBEBEB"), stroke: none)
        for k in range(1, 4) { ln(u, x0 + w * k / 4, y0, x0 + w * k / 4, y1, stroke: 0.8pt + white) }
        for k in range(1, 4) { ln(u, x0, y0 + h * k / 4, x1, y0 + h * k / 4, stroke: 0.8pt + white) }
        // 散点：沿对角线分布（变量间高度相关）
        for i in range(0, 42) {
          let t = 0.02 + 0.88 * rnd(i, seed: 3 + r * 7 + c)
          let s = 0.02 + 0.88 * t + 0.10 * gauss(i, seed: 7)
          s = calc.max(0.02, calc.min(0.96, s))
          dot(u, x0 + t * w, y1 - s * h, r: 4.6)
        }
      }
    }
  }
})
