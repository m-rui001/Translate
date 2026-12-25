// =====================================================================
// 图 3.40 —— 分配系数 K 随正辛胺摩尔分数 10⁻⁴X_(n-octylamine) 的变化曲线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_40.png（688×571 px）
//
// 单一曲线图：横轴为对数坐标（1E-3 ~ 1），纵轴 K 为线性坐标（约 1.25 ~ 4.25）。
// 曲线自 (1E-3, 1.96) 下降，在 x≈0.015 处达到极小值 1.45，随后单调上升，
// 在右端达到约 3.84。
// 说明：原图右侧“1”刻度位于图框右边界 x=651 处（而分度按 190 px/decade 排列），
//       且曲线末端略微伸出右边框到 x≈660——这里均按原图的实际几何复现。
// 坐标：原图像素（左上原点、y 向下）→ P(x, y)。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 24 / 688
#set page(width: 24cm, height: 571 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.91pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1A1A1A")
#let axis-stroke = stroke(paint: c-ink, thickness: 1.4pt)
#let curve-stroke = stroke(paint: c-ink, thickness: 1.8pt)

// 坐标换算：
//   y：K=4.0 在 y=51，每 0.5 对应 77.3 px（即每单位 154.6 px）
//   x：对数坐标，1E-3 在 x=101.5，每 decade 190 px
#let ky(k) = 51 + (4.0 - k) * 154.6
#let lx(x) = 101.5 + 190 * (calc.log(x, base: 10) + 3)

// 数据点：(x, K) —— 由原图逐列取点反算
#let data = (
  (0.001, 1.96), (0.0011, 1.905), (0.0012, 1.85), (0.0013, 1.823), (0.0016, 1.752),
  (0.0020, 1.665), (0.0029, 1.565), (0.0042, 1.506), (0.0060, 1.481), (0.0087, 1.464),
  (0.0125, 1.455), (0.0180, 1.458), (0.0259, 1.468), (0.0372, 1.490), (0.0536, 1.529),
  (0.0771, 1.600), (0.1109, 1.713), (0.1595, 1.869), (0.2294, 2.082), (0.3299, 2.351),
  (0.4204, 2.571), (0.5042, 2.787), (0.5357, 2.888), (0.5623, 2.966), (0.5903, 3.050),
  (0.6196, 3.140), (0.6504, 3.231), (0.6827, 3.328), (0.7166, 3.431), (0.7522, 3.535),
  (0.7895, 3.638), (0.8287, 3.748), (0.8699, 3.858),
)

#canvas({
  // 白色底板
  draw.rect(P(0, 0), P(688, 571), fill: white, stroke: none)

  // --- 坐标框：左轴 x=101.5、底轴 y=475、右端 x=669（原图无右边框线）---
  draw.line(P(101.5, 10), P(101.5, 475), stroke: axis-stroke)
  draw.line(P(101.5, 475), P(669, 475), stroke: axis-stroke)

  // --- y 轴刻度（向外）：主刻度 0.5（长 10 px），次刻度 0.25（长 5 px）---
  //     自 4.25 向下每 0.25 一格；标注 4.0, 3.5, 3.0, 2.5, 2.0, 1.5
  for i in range(0, 13) {
    let k = 4.25 - i * 0.25
    let y = ky(k)
    let major = calc.odd(i) // 奇数序号为 4.0、3.5、…、1.5
    draw.line(P(101.5, y), P(if major { 91 } else { 96 }, y), stroke: axis-stroke)
    if major and k <= 4.0 and k >= 1.5 {
      // 一位小数标签（4.0 / 3.5 / … / 1.5），与原图一致
      let lab = ("4.0", "3.5", "3.0", "2.5", "2.0", "1.5").at(calc.quo(i - 1, 2))
      draw.content(P(85, y), text(font: "Arial", size: 12.53pt)[#lab], anchor: "east")
    }
  }

  // --- x 轴刻度（向外）：对数分布 ---
  //   主刻度（a×10^n）在 1E-3、0.01、0.1 及右端“1”；次刻度为 2~9 倍
  for dec in (-3, -2, -1) {
    let base = 101.5 + (dec + 3) * 190
    // 十倍刻度（长 10 px）
    draw.line(P(base, 475), P(base, 485), stroke: axis-stroke)
    for m in range(2, 10) {
      let x = base + 190 * calc.log(m, base: 10)
      if x < 669 {
        draw.line(P(x, 475), P(x, 480), stroke: axis-stroke)
      }
    }
  }
  // 最右端标为“1”的长刻度（x=669 = lx(1)）
  draw.line(P(669, 475), P(669, 485), stroke: axis-stroke)
  // x 刻度标签
  draw.content(P(101.5, 500), text(font: "Arial", size: 12.53pt)[1E-3], anchor: "center")
  draw.content(P(291.5, 500), text(font: "Arial", size: 12.53pt)[0.01], anchor: "center")
  draw.content(P(481.5, 500), text(font: "Arial", size: 12.53pt)[0.1], anchor: "center")
  draw.content(P(669, 500), text(font: "Arial", size: 12.53pt)[1], anchor: "center")

  // --- 轴标题 ---
  draw.content(P(22, 245), rotate(-90deg, origin: center, reflow: true)[#text(font: "Arial", size: 13.18pt)[K]], anchor: "center")
  // “10⁻⁴X_(n-octylamine)”：上标 -4、下标 n-octylamine（与原图一样用大号上下标）
  draw.content(
    P(380, 540),
    text(font: "Arial", size: 13.18pt)[10#super[#text(size: 9.23pt)[-4]]X#sub[#text(size: 9.23pt)[正辛胺]]],
    anchor: "center",
  )

  // --- 曲线：在对数横坐标上按数据点连线（Catmull-Rom 平滑）---
  // 将数据转成像素坐标后做平滑样条
  let pts = data.map(((x, k)) => (lx(x), ky(k)))
  let n = pts.len()
  let at(i) = {
    if i < 0 { (2 * pts.at(0).at(0) - pts.at(1).at(0), 2 * pts.at(0).at(1) - pts.at(1).at(1)) }
    else if i >= n { (2 * pts.at(n - 1).at(0) - pts.at(n - 2).at(0), 2 * pts.at(n - 1).at(1) - pts.at(n - 2).at(1)) }
    else { pts.at(i) }
  }
  let out = ()
  for i in range(0, n - 1) {
    let p0 = at(i - 1)
    let p1 = at(i)
    let p2 = at(i + 1)
    let p3 = at(i + 2)
    for j in range(0, 10) {
      let t = j / 10
      let t2 = t * t
      let t3 = t2 * t
      let f(a, b, c, d) = 0.5 * ((2 * b) + (-a + c) * t + (2 * a - 5 * b + 4 * c - d) * t2 + (-a + 3 * b - 3 * c + d) * t3)
      out.push(P(f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  let last = pts.at(n - 1)
  out.push(P(last.at(0), last.at(1)))
  draw.line(..out, stroke: curve-stroke)
})
