// 图 20.4：23 个题项得分的直方图（4 列 × 6 行小面板；DE1–DE3、EE1–EE5、RPA1–RPA5、TE1–TE5、TSC1–TSC5）
// 原图 867×999 px；各面板柱高按原图逐柱量取（以面板高度比例记录），x 轴为 1–5 分，y 轴为频数 count。
#import "/figures/ch1922_util.typ": *
#let W = 867
#let H = 999
#let u = 13.4cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u, height: H * u, margin: 0pt)
#set text(font: "Arial", size: 6pt, fill: INK)
#let BAR = rgb("#5a5a5a")
#let GRIDC = rgb("#ebebeb")
#let AXIS = rgb("#4d4d4d")

// 22 个面板：名称、三根柱子的高度比例、y 轴上限/最大刻度/刻度步长
#let panels = (
  ("DE1", (0.333, 0.976, 0.262), 500, 400, 200),
  ("DE2", (0.857, 0.976, 0.131), 400, 400, 100),
  ("DE3", (0.560, 0.976, 0.262), 400, 400, 100),
  ("EE1", (0.583, 0.976, 0.310), 400, 400, 100),
  ("EE2", (0.810, 0.976, 0.393), 400, 400, 100),
  ("EE3", (0.679, 0.976, 0.524), 400, 400, 100),
  ("EE4", (0.952, 0.976, 0.357), 350, 300, 100),
  ("EE5", (0.548, 0.976, 0.607), 400, 400, 100),
  ("RPA1", (0.560, 0.976, 0.536), 400, 400, 100),
  ("RPA2", (0.405, 0.976, 0.417), 400, 400, 100),
  ("RPA3", (0.488, 0.976, 0.369), 400, 400, 100),
  ("RPA4", (0.476, 0.976, 0.333), 400, 400, 100),
  ("RPA5", (0.524, 0.976, 0.345), 400, 400, 100),
  ("TE1", (0.321, 0.976, 0.464), 500, 500, 100),
  ("TE2", (0.369, 0.976, 0.464), 400, 400, 100),
  ("TE3", (0.250, 0.976, 0.500), 500, 500, 100),
  ("TE4", (0.274, 0.976, 0.476), 500, 500, 100),
  ("TE5", (0.464, 0.976, 0.357), 400, 400, 100),
  ("TSC1", (0.120, 0.660, 0.972), 500, 500, 100),
  ("TSC2", (0.476, 0.976, 0.179), 500, 500, 100),
  ("TSC3", (0.560, 0.976, 0.131), 500, 500, 100),
  ("TSC4", (0.667, 0.976, 0.179), 400, 400, 100),
  ("TSC5", (0.476, 0.976, 0.202), 500, 500, 100),
)

#context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  let offs = (0, 210, 420, 629)
  for (idx, p) in panels.enumerate() {
    let (name, hs, ymax, top, step) = p
    let row = calc.floor(idx / 4)
    let col = calc.rem(idx, 4)
    let ox = offs.at(col)
    let base = 118 + row * 164
    let plottop = base - 84
    let tx(v) = 102.5 + ox + (v - 1) * 24.25
    // 面板标题
    T(P, tx(3), base - 104, name, size: 9pt, fill: rgb("#1a1a1a"))
    // 网格：纵向每 0.5 分一条，横向每 50 计数一条
    for k in range(-2, 12) {
      let xx = tx(1) + k * 12.1
      if xx > tx(1) - 26 and xx < tx(1) + 126 {
        draw.line(P(xx, plottop), P(xx, base), stroke: 0.55pt + GRIDC)
      }
    }
    let ng = int(ymax / 50)
    for k in range(1, ng + 1) {
      let v = k * 50
      if v <= ymax {
        let yy = base - v / ymax * 84
        draw.line(P(tx(1) - 24, yy), P(tx(5) + 26, yy), stroke: 0.55pt + GRIDC)
      }
    }
    // y 轴刻度标签（只标到 top，按 step）
    let nlab = int(top / step)
    for k in range(0, nlab + 1) {
      let v = k * step
      let yy = base - v / ymax * 84
      T(P, tx(1) - 34, yy, str(v), size: 7.5pt, anchor: "east", fill: AXIS)
    }
    // x 轴刻度 1–5
    for v in (1, 2, 3, 4, 5) {
      T(P, tx(v), base + 22, str(v), size: 7.5pt, fill: AXIS)
    }
    // 三根柱子（对应原始图中 2、3、4 分三个区间）
    let bx = ((124, 151), (153, 180), (181, 208))
    for j in range(3) {
      let (x1, x2) = bx.at(j)
      let h = hs.at(j) * 84
      draw.rect(P(x1 + ox, base), P(x2 + ox, base - h), fill: BAR, stroke: none)
    }
  }
  // 总坐标轴标题
  T(P, 16, 445, "计数", size: 10pt, rot: -90deg, fill: rgb("#1a1a1a"))
  T(P, 462, 982, "得分", size: 10pt, fill: rgb("#1a1a1a"))
})
