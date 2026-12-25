#import "../_b2coverkit.typ": b2cover
#import "@preview/cetz:0.5.3": canvas

// 封面主视觉：等轴测增材制造晶格。
// 在成形板上逐层堆叠的金属点阵，底层为冷青色，正在成形的顶层为暖橙色；
// 周围散布金属粉末颗粒与微弱的层切线，表达粉末床熔融/逐层制造。
#let am-art(w, c1, c2, c3) = {
  let unit = w / 12.0
  canvas(length: unit, {
    import "@preview/cetz:0.5.3": draw
    let ci = draw.circle
    let ln = draw.line

    let cx = 6.45
    let p(i, j, k) = (cx + (i - j) * 0.62, 1.55 + (i + j) * 0.235 + k * 0.62)

    // 细小金属粉末颗粒（确定性分布，避开主体）
    for k in range(84) {
      let x = 0.45 + calc.rem(k * 41 + 13, 109) * 0.103
      let y = 0.45 + calc.rem(k * 61 + 7, 45) * 0.098
      let dx = x - cx
      let dy = y - 2.75
      if dx * dx + dy * dy > 2.65 {
        let r = if calc.rem(k, 13) == 0 { 0.050 } else { 0.026 }
        let col = if calc.rem(k, 4) == 0 { c1 } else { c2 }
        ci((x, y), radius: r, fill: col.transparentize(if calc.rem(k, 5) == 0 { 35% } else { 68% }), stroke: none)
      }
    }

    // 成形板（等轴测菱形）
    let plate = (p(-0.72, -0.72, 0), p(2.72, -0.72, 0), p(2.72, 2.72, 0), p(-0.72, 2.72, 0))
    draw.line(..plate.map(q => (q.at(0), q.at(1) - 0.07)), close: true, fill: c2.transparentize(91%), stroke: none)
    draw.line(..plate, close: true, fill: c2.transparentize(86%), stroke: (paint: c2.transparentize(32%), thickness: 0.85pt))
    // 成形板网格
    for t in (0, 1, 2) {
      ln(p(-0.55, t, 0), p(2.55, t, 0), stroke: (paint: c2.transparentize(72%), thickness: 0.42pt))
      ln(p(t, -0.55, 0), p(t, 2.55, 0), stroke: (paint: c2.transparentize(72%), thickness: 0.42pt))
    }

    // 顶层正在成形的发光面
    draw.line(..(p(0, 0, 2), p(2, 0, 2), p(2, 2, 2), p(0, 2, 2)), close: true,
      fill: c1.transparentize(93%), stroke: none)

    // 下层（0、1 层）：冷青色点阵
    for k in range(0, 2) {
      let col = c2
      let al = if k == 0 { 52% } else { 40% }
      let th = if k == 0 { 0.68pt } else { 0.62pt }
      for j in range(3) {
        for i in range(2) {
          ln(p(i, j, k), p(i + 1, j, k), stroke: (paint: col.transparentize(al), thickness: th))
        }
      }
      for i in range(3) {
        for j in range(2) {
          ln(p(i, j, k), p(i, j + 1, k), stroke: (paint: col.transparentize(al), thickness: th))
        }
      }
    }

    // 竖向支杆：底层冷青，上层（当前打印层）橙色
    for i in range(3) {
      for j in range(3) {
        ln(p(i, j, 0), p(i, j, 1), stroke: (paint: c2.transparentize(48%), thickness: 0.62pt))
        let hi = (i == 1 and j == 1)
        ln(p(i, j, 1), p(i, j, 2),
          stroke: (paint: if hi { c1 } else { c1.transparentize(25%) }, thickness: if hi { 1.15pt } else { 0.78pt }))
      }
    }

    // 顶层（第 2 层）：暖橙色已成形层，带柔光
    for j in range(3) {
      for i in range(2) {
        ln(p(i, j, 2), p(i + 1, j, 2), stroke: (paint: c1.transparentize(80%), thickness: 3.4pt))
        ln(p(i, j, 2), p(i + 1, j, 2), stroke: (paint: c1, thickness: 1.25pt))
      }
    }
    for i in range(3) {
      for j in range(2) {
        ln(p(i, j, 2), p(i, j + 1, 2), stroke: (paint: c1.transparentize(80%), thickness: 3.4pt))
        ln(p(i, j, 2), p(i, j + 1, 2), stroke: (paint: c1, thickness: 1.25pt))
      }
    }
    // 顶层部分斜撑，形成点阵单元
    for (i, j) in ((0, 0), (1, 1), (0, 2)) {
      ln(p(i, j, 2), p(i + 1, j + 1, 2), stroke: (paint: c1.transparentize(35%), thickness: 0.62pt))
      ln(p(i + 1, j, 2), p(i, j + 1, 2), stroke: (paint: c1.transparentize(45%), thickness: 0.55pt))
    }

    // 节点
    for i in range(3) {
      for j in range(3) {
        for k in range(0, 2) {
          ci(p(i, j, k), radius: 0.046, fill: c2.transparentize(20%), stroke: none)
        }
        ci(p(i, j, 2), radius: 0.078, fill: c1.transparentize(5%), stroke: none)
        ci(p(i, j, 2), radius: 0.032, fill: c3, stroke: none)
      }
    }

    // 顶层中心的打印光斑与微小火花
    let hot = p(1, 1, 2)
    ci(hot, radius: 0.55, fill: c1.transparentize(94%), stroke: none)
    ci(hot, radius: 0.30, fill: c1.transparentize(86%), stroke: none)
    ci(hot, radius: 0.11, fill: c3.transparentize(4%), stroke: none)
    for (dx, dy) in ((-0.34, 0.20), (0.38, 0.14), (0.16, -0.36), (-0.28, -0.24)) {
      ci((hot.at(0) + dx, hot.at(1) + dy), radius: 0.035, fill: c1.transparentize(18%), stroke: none)
    }
  })
}

#let cover-page-b2() = b2cover((
  layout: "dark",
  motif: "lattice",
  art-fn: am-art,
  title-font: "serif",
  panel: rgb("#11243a"),
  panel2: rgb("#1c3854"),
  accent: rgb("#f2a45c"),
  accent2: rgb("#86c7d4"),
  kicker: "SPRINGER TRACTS IN ADDITIVE MANUFACTURING · CC BY 4.0",
  title: ("增材制造指南",),
  orig: "A Guide to Additive Manufacturing",
  author: (
    "达米尔·戈德茨　霍阿明·冈萨雷斯-古铁雷斯",
    "阿克塞尔·诺丁　裴跃金　胡莉娅·乌雷尼亚·阿尔卡萨尔　编",
  ),
  author-en: (
    "Damir Godec · Joamin Gonzalez-Gutierrez · Axel Nordin",
    "Eujin Pei · Julia Ureña Alcázar",
  ),
  footer: (
    "原书 A Guide to Additive Manufacturing · Springer（2022）· CC BY 4.0",
    "中文全译本 · 坟头草 译",
  ),
))
