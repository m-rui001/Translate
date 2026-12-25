// =====================================================================
// 图 10.23 —— 三维细胞培养模型比较表：Monolayer / Spheroid / Organoid
// 从细胞类型、来源、形态、代表结构到例子逐行对照。
// 原图：fig_10.23.png（620×573 px）
// 纯 CeTZ：顶部三种培养物图标、阴影表头与 5 行表格。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 620
#let H = 573
#let wcm = 12
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#8a2d8a")
#let lpurple = rgb("#d8c0e0")
#let graybg = rgb("#d8d8d8")

// 单元格文字（支持换行数组）
#let cell(x0, y0, x1, y1, lines, bg: white) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
  let ts = lines
  let n = ts.len()
  let cx = (x0 + x1) / 2
  let cy = (y0 + y1) / 2
  for i in range(n) {
    T(cx, cy + (i - (n - 1) / 2) * 18, ts.at(i), size: 10pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部三个图标 =================
  // Monolayer: 蓝色培养皿 + 紫色细胞团
  draw.circle(P(170, 60), radius: 40 * u, fill: rgb("#d8ecf8"), stroke: (paint: rgb("#6a9ac0"), thickness: 1.4pt))
  for i in range(18) {
    let a = i * 137deg
    let rr = 6 + calc.rem(i * 5, 22)
    draw.circle(P(170 + rr * calc.cos(a), 60 + rr * calc.sin(a)), radius: 6 * u, fill: purple, stroke: none)
  }
  // Spheroid: 紫色环状球体
  draw.circle(P(295, 60), radius: 40 * u, fill: lpurple, stroke: none)
  draw.circle(P(295, 60), radius: 24 * u, fill: rgb("#e8d8ec"), stroke: none)
  for i in range(14) {
    let a = i * 25.7deg
    draw.line(P(295 + 26 * calc.cos(a), 60 + 26 * calc.sin(a)), P(295 + 38 * calc.cos(a), 60 + 38 * calc.sin(a)), stroke: (paint: rgb("#b090c0"), thickness: 3pt))
  }
  // Organoid: 不规则紫色管腔
  draw.circle(P(420, 60), radius: 42 * u, fill: lpurple, stroke: none)
  for i in range(16) {
    let a = i * 22.5deg
    let rr = 18 + 4 * calc.sin(i * 1.7)
    draw.circle(P(420 + 28 * calc.cos(a), 60 + 28 * calc.sin(a)), radius: 8 * u, fill: purple, stroke: none)
  }
  draw.circle(P(420, 60), radius: 14 * u, fill: white, stroke: none)

  // ================= 表头 =================
  T(190, 128, [单层], size: 12pt, weight: "bold")
  T(315, 128, [球体], size: 12pt, weight: "bold")
  T(440, 128, [类器官], size: 12pt, weight: "bold")

  // ================= 表格 =================
  // 列边界：第一列 x=145，后三列：190±? 总宽 600；x0=145? 原图第一列从 10 到 145
  let c0 = 150
  let c1 = 300
  let c2 = 450
  let c3 = 600
  let r0 = 140
  // 表头横线
  draw.line(P(10, 145), P(600, 145), stroke: (paint: rgb("#888888"), thickness: 0.8pt))

  // 行高：Cell types 150-225, Derived 225-285, Morphology 285-345, Represent 345-420, Example 420-565
  let rows = (
    (145, 225, "细胞类型", ("单细胞",), ("多种细胞", "类型"), ("上皮与", "间充质细胞")),
    (225, 285, "来源", ("供体患者、", "动物"), ("细胞系", "单层培养"), ("干细胞",)),
    (285, 345, "形态", ("非天然、", "扁平"), ("简单细胞", "团簇"), ("更复杂的", "细胞团簇")),
    (345, 420, "代表", ("仅复现组织，", "而非器官"), ("单一器官", "组织"), ("器官的多种", "组织或", "“迷你器官”")),
    (420, 565, "示例", ("MEF、ESCs、", "iPSCs"), ("肌肉球体、", "肺上皮球体、", "肿瘤球体"), ("脑、肠、肺、", "心脏类器官")),
  )
  for (ry0, ry1, lab, t1, t2, t3) in rows {
    let mid = (ry0 + ry1) / 2
    T(72, mid, lab, size: 11pt)
    let colbg = if lab == "示例" { rgb("#d0d0d0") } else { white }
    draw.rect(P(c0, ry0), P(c1, ry1), fill: colbg, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
    draw.rect(P(c1, ry0), P(c2, ry1), fill: colbg, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
    draw.rect(P(c2, ry0), P(c3, ry1), fill: colbg, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
    for (ci, lines2) in ((0, t1), (1, t2), (2, t3)) {
      let xstart = (c0, c1, c2).at(ci)
      let xend = (c1, c2, c3).at(ci)
      let cx = (xstart + xend) / 2
      let n = lines2.len()
      for j in range(n) {
        T(cx, mid + (j - (n - 1) / 2) * 18, lines2.at(j), size: 10pt)
      }
    }
  }

  // 表格外框
  draw.rect(P(c0, 145), P(c3, 565), fill: none, stroke: (paint: rgb("#888888"), thickness: 0.8pt))
})
