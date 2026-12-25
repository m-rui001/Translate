// 图 15.3：例 15.10 中方程为 z - x y = 0 的曲面上 Markov 链的若干步。
// 原图为截图：上方含三行原文残片（第一行为未剪切的代码，第二三行为衬线正文），按要求原样保留。
// 曲面 z = x y 的两族直母线投影为两个扇形网格：暗黄扇面顶点 D，浅黄扇面顶点 C，
// 二者共享上边界曲线 A-B；红色曲线为链的轨道，圆点为各步状态。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (675, 540) 同比例
#let W = 11.0
#let H = 11.0 * 540 / 675
#let u = W / 675
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let ink = rgb("#1c1c1b")
#let red = rgb("#d94a1e")
#let line-col = rgb("#b5a06a")
#let line-pale = rgb("#d8cdb6")

// 上边界曲线 A→B（按原图逐点量取）
#let top-curve = (
  (49, 240), (70, 243), (100, 256), (130, 267), (160, 277), (190, 286),
  (220, 294), (250, 299), (280, 303), (310, 304), (340, 301), (370, 294),
  (400, 284), (430, 271), (460, 255), (490, 237), (520, 218), (550, 196),
  (580, 172), (593, 162),
)
// 两扇面顶点
#let C = (213, 455)   // 浅黄扇面顶点
#let D = (405, 525)   // 暗黄扇面顶点
#let A = (49, 240)
#let B = (593, 162)

// 沿曲线按 t∈[0,1] 取点
#let curve-at(t) = {
  let x = 49 + (593 - 49) * t
  // 在折线采样点上线性插值 y
  let res = top-curve.at(0)
  for i in range(0, top-curve.len() - 1) {
    let p = top-curve.at(i)
    let q = top-curve.at(i + 1)
    if x >= p.at(0) and x <= q.at(0) {
      let f = (x - p.at(0)) / (q.at(0) - p.at(0))
      res = (x, p.at(1) + f * (q.at(1) - p.at(1)))
    }
  }
  res
}
#let top-px = top-curve.map(q => P(q.at(0), q.at(1)))

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11.5pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(675, 540), fill: white, stroke: none)

  // 顶部文字残片（原图截图边缘裁切）
  draw.content(P(-1, 17), text(size: 10.5pt, font: "DejaVu Sans Mono", fill: ink)[sh!(states, rand(points));], anchor: "west")
  draw.content(P(-1, 96), text(size: 13.5pt, font: "Times New Roman", fill: ink)[s a realization. We think of steps taken on the surface itself], anchor: "west")
  draw.content(P(-1, 132), text(size: 13.5pt, font: "Times New Roman", fill: ink)[n order to highlight the nonlinear state space of this Markov], anchor: "west")

  // ---- 浅黄扇面：顶点 C，边界 A-B-C ----
  let pale-poly = (P(C.at(0), C.at(1)), ..top-px, P(C.at(0), C.at(1)))
  // 多边形填充（A → 上边界 → B → C → A）
  draw.line(..(P(A.at(0), A.at(1)), ..top-px, P(C.at(0), C.at(1))), close: true,
    fill: rgb("#fff8eb"), stroke: (paint: rgb("#d9d0bc"), thickness: 0.6pt))
  // 从 C 到上边界的直母线
  for i in range(1, 18) {
    let q = curve-at(i / 18)
    draw.line(P(C.at(0), C.at(1)), P(q.at(0), q.at(1)),
      stroke: (paint: line-pale, thickness: 0.45pt))
  }

  // ---- 暗黄扇面：顶点 D，边界 A-B-D ----
  draw.line(..(P(A.at(0), A.at(1)), ..top-px, P(D.at(0), D.at(1))), close: true,
    fill: rgb("#f6d97f"), stroke: (paint: rgb("#c9b47a"), thickness: 0.6pt))
  for i in range(1, 28) {
    let q = curve-at(i / 28)
    draw.line(P(D.at(0), D.at(1)), P(q.at(0), q.at(1)),
      stroke: (paint: line-col, thickness: 0.45pt))
  }

  // ---- 链的轨道 ----
  // 起始小棕点与短连线
  draw.line(P(305, 338), P(330, 306), stroke: (paint: rgb("#a88a2c"), thickness: 1.6pt))
  // 红色轨道（三次 Bézier 曲线，控制点按原图弯曲量取）
  let red-curves = (
    ((330, 306), (352, 310), (400, 313), (425, 329)),
    ((425, 329), (408, 350), (350, 362), (308, 374)),
    ((308, 374), (312, 390), (322, 401), (332, 407)),
    ((332, 407), (355, 420), (382, 425), (405, 424)),
  )
  for c in red-curves {
    let q = c.map(p => P(p.at(0), p.at(1)))
    draw.bezier(q.at(0), q.at(3), q.at(1), q.at(2), stroke: (paint: red, thickness: 2.1pt))
  }

  // ---- 状态圆点（蓝/绿渐变球近似）----
  let dots = ((330, 303, 8), (425, 329, 8), (307, 375, 8), (332, 408, 8), (405, 424, 8))
  for (x, y, rad) in dots {
    // 下半绿色、上半蓝色、顶部白色高光
    draw.circle(P(x, y), radius: rad * u * 1cm, fill: rgb("#3d9c32"), stroke: (paint: rgb("#22561c"), thickness: 0.5pt))
    draw.circle(P(x, y - 1.6), radius: (rad - 0.8) * u * 1cm, fill: rgb("#2ba6df"), stroke: none)
    draw.circle(P(x - 2.2, y - 3.2), radius: 2.2 * u * 1cm, fill: rgb("#8fd0f0").transparentize(35%), stroke: none)
  }
  // 起始小棕点
  draw.circle(P(305, 338), radius: 5.2 * u * 1cm, fill: rgb("#c09a3a"), stroke: (paint: rgb("#8a6a1c"), thickness: 0.5pt))
})
