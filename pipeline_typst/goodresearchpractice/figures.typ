// CeTZ 重绘关键示意图（本译本自绘，中文标注）
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(25)
#let _main = rgb("#1b3a5c")
#let _maind = rgb("#10263d")
#let _accent = rgb("#a8492a")
#let _accfill = rgb("#fbf1ea")
#let _teal = rgb("#236b68")
#let _tealfill = rgb("#e9f2f1")
#let _sand = rgb("#f5f0e6")
#let _soft = rgb("#e9eef3")
#let _line = rgb("#9fb0bf")
#let _green = rgb("#cfe8d5")
#let _yellow = rgb("#f7e9b0")
#let _red = rgb("#f3c4bb")

#let cetz-figs = (
  // 图 1.1  ALCOA+ 原则
  a1: canvas({
    import draw: *
    let R = 2.55
    let angs = (90deg, 162deg, 234deg, 306deg, 18deg)
    let labels = ([可归属性], [清晰可读], [同步记录], [原始性], [准确性])
    let fillc = (_main, _teal, _accent, _teal, _main)
    for (a, lab, fc) in angs.zip(labels, fillc) {
      let p = (R * calc.cos(a), R * calc.sin(a))
      line((0, 0), p, stroke: (paint: _line, thickness: 1.1pt))
      circle(p, radius: 0.86, fill: white, stroke: (paint: fc, thickness: 1.6pt))
      content(p, text(size: 9.2pt, fill: fc, font: ("Noto Sans SC", "Times New Roman"), weight: "bold", lab))
    }
    circle((0, 0), radius: 0.92, fill: _maind, stroke: none)
    content((0, 0), text(size: 10.5pt, fill: white, font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[ALCOA+])
    content((0, -0.42), text(size: 7.4pt, fill: rgb("#e9d9c0"), font: ("Noto Sans SC", "Times New Roman"))[数据完整性])
    content((0, 3.72), box(stroke: (paint: _line, thickness: 0.7pt), fill: _sand, inset: (x: 6pt, y: 3.4pt), radius: 1pt)[
      #text(size: 7.8pt, fill: _ink, font: ("Noto Sans SC", "Times New Roman"))[补充要素：完整性 · 一致性 · 持久性 · 可获得性]
    ])
  }),

  // 图 1.2  质量风险矩阵
  a2: canvas({
    import draw: *
    let cell = 1.25
    let x0 = -1.85
    let y0 = 0.35
    let cols = (3, 2, 1)
    let rows = (3, 2, 1)
    for (ri, r) in rows.enumerate() {
      for (ci, c) in cols.enumerate() {
        let sc = r * c
        let (fc, lab) = if sc <= 2 { (_green, "低") } else if sc <= 4 { (_yellow, "中") } else { (_red, "高") }
        let xx = x0 + ci * cell
        let yy = y0 + ri * cell
        rect((xx, yy), (xx + cell, yy + cell), fill: fc, stroke: (paint: white, thickness: 2.2pt))
        content((xx + cell / 2, yy + cell / 2 - 0.16), text(size: 9.5pt, weight: "bold", fill: _ink, font: ("Noto Sans SC", "Times New Roman"), lab))
        content((xx + cell / 2, yy + cell / 2 + 0.18), text(size: 6.8pt, fill: luma(70), font: "Times New Roman")[#sc])
      }
    }
    // 坐标轴
    line((x0, y0 - 0.05), (x0 + 3 * cell + 0.35, y0 - 0.05), stroke: (paint: _maind, thickness: 1.2pt))
    line((x0 - 0.05, y0), (x0 - 0.05, y0 + 3 * cell + 0.35), stroke: (paint: _maind, thickness: 1.2pt))
    content((x0 - 0.05, y0 - 0.62), text(size: 8.6pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[业务风险（发生可能性）→])
    content((x0 - 0.32, y0 + 1.9), align(center, text(size: 8.6pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[质\ 量\ 风\ 险\ ↑]))
    content((x0 + 1.5 * cell, y0 - 0.3), text(size: 7.4pt, fill: luma(80), font: ("Noto Sans SC", "Times New Roman"))[低　　　　　　　　　　中　　　　　　　　　　高])
    content((x0 - 1.35, y0 + 0.4), text(size: 7.4pt, fill: luma(80), font: ("Noto Sans SC", "Times New Roman"))[低])
    content((x0 - 1.35, y0 + 1.65), text(size: 7.4pt, fill: luma(80), font: ("Noto Sans SC", "Times New Roman"))[中])
    content((x0 - 1.35, y0 + 2.9), text(size: 7.4pt, fill: luma(80), font: ("Noto Sans SC", "Times New Roman"))[高])
    content((x0 + 1.5 * cell, y0 + 3 * cell + 0.32), text(size: 8.2pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"), weight: "bold")[风险评分 = 严重程度 × 发生可能性])
  }),

  // 图 3.1  循证医学五步骤
  b1: canvas({
    import draw: *
    let R = 3.05
    let angs = (90deg, 162deg, 234deg, 306deg, 18deg)
    let labels = ([提出可回答的#linebreak()问题], [检索#linebreak()最佳证据], [严格评价#linebreak()证据质量], [结合实践#linebreak()作出决策], [评估#linebreak()实施效果])
    for (i, a) in angs.enumerate() {
      let p = (R * calc.cos(a), R * calc.sin(a))
      rect((p.at(0) - 0.98, p.at(1) - 0.5), (p.at(0) + 0.98, p.at(1) + 0.5), fill: white, stroke: (paint: _main, thickness: 1.3pt), radius: 1.5pt)
      content(p, align(center, text(size: 7.6pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"), labels.at(i))))
      let a2 = angs.at(calc.rem(i + 1, 5))
      let p2 = (R * calc.cos(a2), R * calc.sin(a2))
      let dx = p2.at(0) - p.at(0)
      let dy = p2.at(1) - p.at(1)
      let L = calc.sqrt(dx * dx + dy * dy)
      let ux = dx / L
      let uy = dy / L
      let mx = (p.at(0) + p2.at(0)) / 2
      let my = (p.at(1) + p2.at(1)) / 2
      line((mx - ux * 0.45, my - uy * 0.45), (mx + ux * 0.45, my + uy * 0.45), stroke: (paint: _accent, thickness: 1.3pt))
      content((mx + ux * 0.62, my + uy * 0.62), text(size: 8.5pt, fill: _accent)[→])
    }
    circle((0, 0), radius: 0.98, fill: _maind, stroke: none)
    content((0, 0.16), align(center, text(size: 8.8pt, fill: white, weight: "bold", font: ("Noto Sans SC", "Times New Roman"))[循证实践]))
    content((0, -0.26), align(center, text(size: 7.0pt, fill: rgb("#e9d9c0"), font: ("Noto Sans SC", "Times New Roman"))[五步骤循环]))
  }),

  // 图 4.1  探索性 vs 验证性研究
  c1: canvas({
    import draw: *
    for (i, col) in ((_teal, _tealfill), (_accent, _accfill)).enumerate() {
      let xc = if i == 0 { -2.45 } else { 2.45 }
      rect((xc - 2.2, -2.55), (xc + 2.2, 2.55), fill: col.at(1), stroke: (paint: col.at(0), thickness: 1.2pt), radius: 2pt)
    }
    content((-2.45, 2.1), text(size: 9.6pt, weight: "bold", fill: _teal, font: ("Noto Sans SC", "Times New Roman"))[探索性研究])
    content((-2.45, 1.62), text(size: 8.0pt, fill: luma(50), font: ("Noto Sans SC", "Times New Roman"))[假说生成（知识驱动 / 数据驱动）])
    content((-2.45, -0.35), align(left, text(size: 8.1pt, fill: _ink, font: ("Noto Sans SC", "Times New Roman"))[
      • 目标是发现新现象、新机制\
      • 允许灵活调整方案与探索多种终点\
      • 结果用于形成可检验的假说\
      • 需报告探索性质，避免过度解读
    ]))
    content((2.45, 2.1), text(size: 9.6pt, weight: "bold", fill: _accent, font: ("Noto Sans SC", "Times New Roman"))[验证性研究])
    content((2.45, 1.62), text(size: 8.0pt, fill: luma(50), font: ("Noto Sans SC", "Times New Roman"))[假说检验（预注册 / 事先确定）])
    content((2.45, -0.35), align(left, text(size: 8.1pt, fill: _ink, font: ("Noto Sans SC", "Times New Roman"))[
      • 事先明确假说、主要终点与分析计划\
      • 随机化、盲法、对照与样本量论证\
      • 方案冻结后再实施，减少偏倚\
      • 结果用于确证或否定假说
    ]))
    content((0, 0.1), text(size: 12pt, fill: _line)[⇄])
  }),

  // 图 8.1  生物学假说示例
  d1: canvas({
    import draw: *
    rect((-1.25, 1.05), (1.25, 1.85), fill: _tealfill, stroke: (paint: _teal, thickness: 1.2pt), radius: 2pt)
    content((0, 1.45), text(size: 9.4pt, weight: "bold", fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[生物学假说])
    rect((-2.75, -1.35), (-0.45, -0.55), fill: _sand, stroke: (paint: _main, thickness: 1.2pt), radius: 2pt)
    content((-1.6, -0.95), text(size: 8.4pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[在研项目（化合物筛选）])
    rect((0.45, -1.35), (2.75, -0.55), fill: _sand, stroke: (paint: _main, thickness: 1.2pt), radius: 2pt)
    content((1.6, -0.95), text(size: 8.4pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[靶点—疾病关联（机制）])
    line((0, 1.02), (0, 0.15), stroke: (paint: _main, thickness: 1.2pt))
    line((0, 0.15), (-1.55, 0.15), stroke: (paint: _main, thickness: 1.2pt))
    line((0, 0.15), (1.55, 0.15), stroke: (paint: _main, thickness: 1.2pt))
    line((-1.55, 0.15), (-1.55, -0.52), stroke: (paint: _main, thickness: 1.2pt))
    line((1.55, 0.15), (1.55, -0.52), stroke: (paint: _main, thickness: 1.2pt))
    content((0, 0.32), text(size: 10pt, fill: _main)[↓])
    content((-1.55, -0.4), text(size: 10pt, fill: _main)[↓])
    content((1.55, -0.4), text(size: 10pt, fill: _main)[↓])
    content((0, -1.72), text(size: 7.9pt, fill: luma(70), font: ("Noto Sans SC", "Times New Roman"))[☞ 明确的假说有助于选择恰当的对照、终点与阳性对照，并为研究设计提供依据。])
  }),

  // 图 10.1  均一性与异质性的权衡（天平示意）
  e1: canvas({
    import draw: *
    line((0, 0), (0, -2.1), stroke: (paint: _maind, thickness: 2pt))
    line((-0.45, -2.1), (0.45, -2.1), stroke: (paint: _maind, thickness: 2pt))
    line((-2.75, 0.42), (2.75, -0.42), stroke: (paint: _maind, thickness: 1.8pt))
    circle((0, 0), radius: 0.12, fill: _maind, stroke: none)
    rect((-3.55, -1.18), (-1.95, 0.42), fill: _tealfill, stroke: (paint: _teal, thickness: 1.3pt), radius: 2pt)
    rect((2.05, -1.36), (3.55, -0.42), fill: _accfill, stroke: (paint: _accent, thickness: 1.3pt), radius: 2pt)
    content((-2.75, -0.38), align(center, text(size: 8.0pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[合并症\ 单一 vs 多重\ 剂量选择\ 药代动力学]))
    content((2.80, -0.89), align(center, text(size: 8.0pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[成本（项目/研究）\ 转化稳健性]))
    content((0, -2.65), text(size: 8.2pt, fill: luma(70), font: ("Noto Sans SC", "Times New Roman"))[均一性 vs 异质性])
  }),

  // 图 18.1  质量治理的目的与概念：数据质量随时间变化的三个区间
  r1: canvas({
    import draw: *
    let W = 6.8
    let H = 4.1
    rect((0, 0), (W, 1.25), fill: _red, stroke: none)
    rect((0, 1.25), (W, 3.0), fill: _green, stroke: none)
    rect((0, 3.0), (W, H), fill: _yellow, stroke: none)
    line((0, 0), (W, 0), stroke: (paint: _maind, thickness: 1.1pt))
    line((0, 0), (0, H), stroke: (paint: _maind, thickness: 1.1pt))
    content((0.85, 3.55), text(size: 8.6pt, weight: "bold", fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[过度工程])
    content((1.55, 2.12), text(size: 8.6pt, weight: "bold", fill: _teal, font: ("Noto Sans SC", "Times New Roman"))[适用（适宜于目的）])
    content((1.15, 0.62), text(size: 8.6pt, weight: "bold", fill: _accent, font: ("Noto Sans SC", "Times New Roman"))[不可接受])
    line((0.35, 2.4), (1.2, 2.25), (2.0, 2.42), (2.9, 2.2), (3.8, 2.38), (4.7, 2.24), (5.6, 2.35), (6.45, 2.28), stroke: (paint: _teal, thickness: 1.6pt))
    line((0.35, 2.4), (1.3, 2.6), (2.2, 2.95), (3.2, 3.3), (4.2, 3.55), (5.2, 3.72), (6.4, 3.8), stroke: (paint: _main, thickness: 1.4pt))
    line((0.35, 2.4), (1.4, 2.15), (2.3, 1.85), (3.3, 1.45), (4.2, 1.05), (5.2, 0.8), (6.4, 0.62), stroke: (paint: _accent, thickness: 1.4pt))
    content((W / 2, -0.34), text(size: 8.4pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[时间 →])
    content((-0.68, H / 2), align(center, text(size: 8.4pt, fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[数\ 据\ 质\ 量\ ↑]))
  }),

  // 图 18.2  质量数据—质量决策—创新潜力
  r2: canvas({
    import draw: *
    rect((-3.9, -0.55), (-1.75, 0.55), fill: _tealfill, stroke: (paint: _teal, thickness: 1.3pt), radius: 2pt)
    content((-2.83, 0), align(center, text(size: 8.6pt, weight: "bold", fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[质量研究数据]))
    rect((-1.05, -0.55), (1.15, 0.55), fill: _sand, stroke: (paint: _main, thickness: 1.3pt), radius: 2pt)
    content((0.05, 0), align(center, text(size: 8.6pt, weight: "bold", fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[质量决策]))
    rect((1.65, -0.55), (3.95, 0.55), fill: _accfill, stroke: (paint: _accent, thickness: 1.3pt), radius: 2pt)
    content((2.8, 0), align(center, text(size: 8.6pt, weight: "bold", fill: _maind, font: ("Noto Sans SC", "Times New Roman"))[最佳创新潜力]))
    line((-1.68, 0), (-1.12, 0), stroke: (paint: _main, thickness: 1.5pt))
    content((-1.42, 0.2), text(size: 9pt, fill: _main)[▶])
    line((1.22, 0), (1.58, 0), stroke: (paint: _main, thickness: 1.5pt))
    content((1.42, 0.2), text(size: 9pt, fill: _main)[▶])
  }),
)
