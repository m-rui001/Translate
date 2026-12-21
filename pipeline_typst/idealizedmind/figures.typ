// 插图与图示：关键示意图均以 CeTZ 重绘（中文标注），仅图 3.1 保留原书地图位图
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#20262e")
#let blue = rgb("#1a4f7a")
#let gray = rgb("#5b6670")
#let pale = rgb("#eef3f7")
#let pale2 = rgb("#e6edf4")

// ---------- CeTZ 绘图辅助 ----------
#let cbox(x, y, w, h, body, fill: white, stroke: ink, sz: 8.4pt, radius: 0.08) = {
  draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), radius: radius, fill: fill, stroke: (paint: stroke, thickness: 0.8pt))
  let b = {
    set par(leading: 0.62em, spacing: 0.35em)
    body
  }
  draw.content((x, y), text(size: sz, fill: ink, align(center, b)))
}
#let cnode(x, y, r, body, fill: white, stroke: ink, dashed: false, sz: 8.4pt) = {
  let st = if dashed { (paint: stroke, thickness: 0.8pt, dash: "dashed") } else { (paint: stroke, thickness: 0.8pt) }
  draw.circle((x, y), radius: r, fill: fill, stroke: st)
  draw.content((x, y), text(size: sz, fill: ink, align(center, body)))
}
#let arr(a, b, stroke-color: ink, dashed: false, thickness: 0.9pt, both: false) = {
  let st = if dashed { (paint: stroke-color, thickness: thickness, dash: "dashed") } else { (paint: stroke-color, thickness: thickness) }
  let mk = if both { (start: "stealth", end: "stealth") } else { (end: "stealth") }
  draw.line(a, b, stroke: st, mark: mk)
}
#let seg(a, b, stroke-color: ink, dashed: false, thickness: 0.9pt) = {
  let st = if dashed { (paint: stroke-color, thickness: thickness, dash: "dashed") } else { (paint: stroke-color, thickness: thickness) }
  draw.line(a, b, stroke: st)
}

// ---------- 图 0.1：第一部分的论证路径 ----------
#let fig-0-1() = canvas(length: 1cm, {
  cbox(-5.3, 0, 3.5, 1.9, [科学模型中的#linebreak()理想化], sz: 8.6pt)
  cbox(-0.7, 1.8, 3.1, 1.45, [理想化的#linebreak()虚假观])
  cbox(-0.7, -1.8, 3.1, 1.45, [理想化的#linebreak()非字面观])
  cbox(5.0, 1.8, 4.1, 1.65, [对科学实在论的#linebreak()辩护？#linebreak()成问题])
  cbox(5.0, -1.8, 4.1, 1.65, [对科学实在论的#linebreak()辩护？#linebreak()不那么成问题])
  // 上路：虚假观（实线，问题重重）
  seg((-3.55, 0.35), (-2.4, 1.5), stroke-color: ink)
  seg((-2.4, 1.5), (-2.25, 1.5), stroke-color: ink)
  arr((0.85, 1.8), (2.95, 1.8), stroke-color: ink)
  // 下路：非字面观（虚线，前景较好）
  arr((-3.55, -0.35), (-2.4, -1.5), stroke-color: blue, dashed: true)
  arr((0.85, -1.8), (2.95, -1.8), stroke-color: blue, dashed: true)
})

// ---------- 图 0.2：第 5–7 章的论证结构 ----------
#let fig-0-2() = canvas(length: 1cm, {
  cbox(-5.9, 0, 3.2, 1.75, [科学模型中的#linebreak()理想化], sz: 8.4pt)
  cbox(-2.2, 2.1, 2.7, 0.95, [表征])
  cbox(-2.2, -2.1, 2.7, 0.95, [计算])
  cbox(2.9, 3.45, 4.6, 1.2, [关于科学模型的#linebreak()实在论？是])
  cbox(2.9, 1.15, 4.6, 1.2, [关于表征的#linebreak()实在论？否])
  cbox(2.9, -1.15, 4.6, 1.2, [关于科学模型的#linebreak()实在论？是])
  cbox(2.9, -3.45, 4.6, 1.2, [关于计算的#linebreak()实在论？否])
  // 左 → 表征 / 计算（虚线）
  arr((-4.25, 0.35), (-3.6, 1.75), stroke-color: blue, dashed: true)
  arr((-4.25, -0.35), (-3.6, -1.75), stroke-color: blue, dashed: true)
  // 表征 → 是（虚线）/ 否（实线）
  arr((-0.85, 2.35), (0.58, 3.1), stroke-color: blue, dashed: true)
  arr((-0.85, 1.85), (0.58, 1.4), stroke-color: ink)
  // 计算 → 是（虚线）/ 否（实线）
  arr((-0.85, -1.85), (0.58, -1.4), stroke-color: blue, dashed: true)
  arr((-0.85, -2.35), (0.58, -3.1), stroke-color: ink)
})

// ---------- 图 0.3：第 8 章的论证结构 ----------
#let fig-0-3() = canvas(length: 1cm, {
  cbox(-5.9, 0, 3.2, 1.75, [科学模型中的#linebreak()理想化], sz: 8.4pt)
  cbox(-1.6, 2.4, 2.9, 1.05, [解释多元论])
  cbox(-1.6, -2.4, 2.9, 1.05, [解释统一])
  cbox(4.5, 4.0, 5.1, 1.45, [容不一致多元论：#linebreak()对实在论的威胁])
  cbox(4.5, 1.35, 5.1, 1.45, [容一致多元论：#linebreak()并非真正的多元论])
  cbox(4.5, -1.35, 5.1, 1.45, [容不一致多元论#linebreak()自相矛盾])
  cbox(4.5, -4.0, 5.1, 1.55, [从容一致多元论#linebreak()走向解释统一])
  // 左 → 多元论（实线）/ 统一（虚线）
  arr((-4.25, 0.38), (-3.08, 2.0), stroke-color: ink)
  arr((-4.25, -0.38), (-3.08, -2.0), stroke-color: gray, dashed: true)
  // 多元论 → 两个右节点（实线）
  arr((-0.12, 2.75), (1.92, 3.75), stroke-color: ink)
  arr((-0.12, 2.05), (1.92, 1.6), stroke-color: ink)
  // 统一 → 自相矛盾（实线）/ 走向统一（虚线灰）
  arr((-0.12, -2.05), (1.92, -1.6), stroke-color: ink)
  arr((-0.12, -2.75), (1.92, -3.75), stroke-color: gray, dashed: true)
})

// ---------- 图 0.4：第 9 章的论证结构 ----------
#let fig-0-4() = canvas(length: 1cm, {
  cbox(-6.1, 0, 2.4, 1.55, [自由能原理#linebreak()（FEP）], sz: 8.4pt)
  cbox(-2.55, 0, 2.7, 1.55, [科学模型中的#linebreak()理想化], sz: 8.2pt)
  let ys = (5.0, 3.0, 1.0, -1.0, -3.0, -5.0)
  let claims = (
    [FEP 是理想化的、抽象的、数学模型],
    [FEP 并非字面为真地适用于目标系统],
    [FEP 与科学实在论相容],
    [FEP 不支持神经表征],
    [FEP 是计算模型，却不支持认知的计算理论],
    [FEP 代表一种极端的解释统一形式],
  )
  for (i, y) in ys.enumerate() {
    cbox(4.5, y, 6.3, 1.15, claims.at(i), sz: 8.0pt, fill: pale)
    arr((-0.95, 0), (1.3, y), stroke-color: blue, dashed: true, thickness: 0.8pt)
  }
  arr((-4.85, 0), (-3.95, 0), stroke-color: blue, dashed: true)
})

// ---------- 图 0.5：第 10 章与全书的论证结构 ----------
#let fig-0-5() = canvas(length: 1cm, {
  cbox(-6.1, 0, 3.1, 1.75, [科学模型中的#linebreak()理想化], sz: 8.4pt)
  cbox(-2.3, 2.1, 2.3, 1.05, [虚构主义])
  cbox(-2.3, -2.1, 2.5, 1.4, [理想化的#linebreak()非字面观])
  cbox(4.2, 4.4, 3.9, 1.05, [科学反实在论])
  cbox(4.2, 2.15, 3.9, 1.15, [理想化的虚假观])
  cbox(4.2, -2.15, 3.9, 1.15, [科学实在论])
  cbox(4.2, -4.4, 3.9, 1.05, [科学虚构主义])
  // 左 → 虚构主义（实线）/ 非字面观（虚线）
  arr((-4.5, 0.35), (-3.5, 1.6), stroke-color: ink)
  arr((-4.5, -0.35), (-3.6, -1.55), stroke-color: blue, dashed: true)
  // 虚构主义 → 反实在论（实线）/ 虚假观（实线）
  arr((-1.1, 2.35), (2.1, 4.05), stroke-color: ink)
  arr((-1.1, 1.85), (2.1, 2.2), stroke-color: ink)
  // 非字面观 → 科学实在论（虚线）/ 科学虚构主义（虚线）
  arr((-1.0, -1.85), (2.1, -2.05), stroke-color: blue, dashed: true)
  arr((-1.0, -2.4), (2.1, -4.05), stroke-color: blue, dashed: true)
})

// ---------- 图 2.1：理想化的理由（表格） ----------
#let fig-2-1() = {
  let cell-list(items) = {
    grid(
      columns: (0.9em, 1fr), column-gutter: 0.22em, row-gutter: 0.55em,
      align: (left + top, left + top),
      ..items.map(it => ([•], it)).flatten()
    )
  }
  set text(size: 8.5pt)
  grid(
    columns: (1.05fr, 1.45fr, 1.2fr),
    column-gutter: 0pt,
    stroke: 0.55pt + rgb("#59636e"),
    inset: (x: 7pt, y: 5.5pt),
    align: (left + top, left + top, left + top),
    [],
    text(style: "italic")[所研究世界方面的问题],
    text(style: "italic")[科学实践与研究者方面的问题],
    text(weight: "bold")[永久性理想化],
    cell-list(([计算上难以处理的问题], [可推广性], [聚焦于特定特征])),
    cell-list(([认知局限], [教学价值])),
    text(weight: "bold")[非永久性理想化],
    cell-list(([技术限制], [复杂的目标系统])),
    cell-list(([当前算力的限制], [某研究领域的通行做法])),
  )
}

// ---------- 图 3.1：旧金山湾区捷运（BART）官方线路图 ----------
#let fig-3-1() = image("figures/fig3-1.jpg", width: 82%)

// ---------- 图 5.1：输入与输出处桥接的模型描述 ----------
#let fig-5-1() = canvas(length: 1cm, {
  let small = 7.4pt
  // 世界状态 A/B（椭圆样式）
  draw.rect((-7.3, 3.35), (-5.05, 4.35), radius: 0.5, fill: pale2, stroke: (paint: ink, thickness: 0.7pt))
  draw.content((-6.18, 3.85), text(size: 8pt, align(center)[世界状态#linebreak()A]))
  draw.rect((-7.3, -4.35), (-5.05, -3.35), radius: 0.5, fill: pale2, stroke: (paint: ink, thickness: 0.7pt))
  draw.content((-6.18, -3.85), text(size: 8pt, align(center)[世界状态#linebreak()B]))
  // 输入块 1–3 与 4–6
  cbox(-3.65, 3.85, 1.25, 1.55, [#text(size: small)[输入1#linebreak()输入2#linebreak()输入3]], fill: pale2, sz: small, radius: 0.03)
  cbox(-3.65, -3.85, 1.25, 1.55, [#text(size: small)[输入4#linebreak()输入5#linebreak()输入6]], fill: pale2, sz: small, radius: 0.03)
  // 中间节点
  cnode(-1.65, 3.85, 0.42, [R1])
  cnode(-1.65, -3.85, 0.42, [R2])
  cbox(0.15, 0.0, 1.85, 0.85, [$f (R_1, R_2)$], fill: gray.lighten(25%), sz: 8.4pt, radius: 0.03)
  cnode(1.95, 1.65, 0.42, [R3])
  cbox(0.3, 3.85, 1.85, 0.85, [$f (R_1, R_3)$], fill: gray.lighten(25%), sz: 8.4pt, radius: 0.03)
  cnode(2.65, 3.85, 0.42, [R4])
  cbox(4.15, 3.85, 1.05, 1.75, [#text(size: small)[Mvt1#linebreak()Mvt2#linebreak()Mvt3]], fill: gray.lighten(25%), sz: small, radius: 0.03)
  draw.rect((5.55, 3.85), (7.35, 4.95), radius: 0.5, fill: pale2, stroke: (paint: ink, thickness: 0.7pt))
  draw.content((6.45, 4.4), text(size: 8pt, align(center)[结果 C]))
  draw.rect((5.55, 2.75), (7.35, 3.85), radius: 0.5, fill: pale2, stroke: (paint: ink, thickness: 0.7pt))
  draw.content((6.45, 3.3), text(size: 8pt, align(center)[结果 D]))
  // 世界状态 → 输入（虚线）
  for y in (4.35, 3.85, 3.35) {
    arr((-5.05, 3.85), (-4.27, y), stroke-color: ink, dashed: true, thickness: 0.75pt)
    arr((-5.05, -3.85), (-4.27, -y), stroke-color: ink, dashed: true, thickness: 0.75pt)
  }
  // 输入 → R1/R2（虚线）
  for y in (4.35, 3.85, 3.35) {
    arr((-3.02, y), (-2.07, 3.85), stroke-color: ink, dashed: true, thickness: 0.75pt)
    arr((-3.02, -y), (-2.07, -3.85), stroke-color: ink, dashed: true, thickness: 0.75pt)
  }
  // R1/R2 → 函数
  arr((-1.28, 4.1), (-0.8, 4.05), stroke-color: ink)
  arr((-1.35, 3.5), (-0.8, 0.38), stroke-color: ink)
  arr((-1.35, -3.5), (-0.8, -0.38), stroke-color: ink)
  // f(R1,R2) → R3
  arr((1.08, 0.25), (1.7, 1.3), stroke-color: ink)
  // R3 → f(R1,R3)
  arr((1.62, 2.0), (0.95, 3.6), stroke-color: ink)
  // f(R1,R3) → R4
  arr((1.23, 3.85), (2.22, 3.85), stroke-color: ink)
  // R4 → Mvt（虚线）
  arr((3.07, 3.85), (3.62, 4.35), stroke-color: ink, dashed: true, thickness: 0.75pt)
  arr((3.07, 3.85), (3.62, 3.85), stroke-color: ink, dashed: true, thickness: 0.75pt)
  arr((3.07, 3.85), (3.62, 3.35), stroke-color: ink, dashed: true, thickness: 0.75pt)
  // Mvt → 结果 C/D（虚线）
  for y in (4.35, 3.85, 3.35) {
    arr((4.68, y), (5.55, 4.4), stroke-color: ink, dashed: true, thickness: 0.75pt)
    arr((4.68, y), (5.55, 3.3), stroke-color: ink, dashed: true, thickness: 0.75pt)
  }
})

// ---------- 图 5.2：动眼记忆系统的信息加工描述 ----------
#let fig-5-2() = canvas(length: 1cm, {
  draw.content((-3.3, 2.0), text(size: 9.4pt, $I (S_1) = E_1$))
  draw.content((3.3, 2.0), text(size: 9.4pt, $I (S_2) = E_2$))
  draw.content((-3.3, -1.0), text(size: 9.4pt, $S_1$))
  draw.content((3.3, -1.0), text(size: 9.4pt, $S_2$))
  // 顶层与底层：状态间的映射
  arr((-1.7, 2.0), (1.7, 2.0), stroke-color: ink, thickness: 1pt)
  arr((-1.75, -1.0), (1.75, -1.0), stroke-color: ink, thickness: 1pt)
  // 垂直方向：解释函数 I
  arr((-3.3, -0.55), (-3.3, 1.5), stroke-color: ink, thickness: 1pt)
  arr((3.3, -0.55), (3.3, 1.5), stroke-color: ink, thickness: 1pt)
  draw.content((-2.75, 0.45), text(size: 9pt, $I$))
  draw.content((2.75, 0.45), text(size: 9pt, $I$))
})

// ---------- 图 9.1：自由能原理 ----------
#let fig-9-1() = canvas(length: 1cm, {
  // 顶部标签
  draw.content((-4.3, 4.05), text(size: 8.2pt, fill: gray)[环境])
  draw.content((4.3, 4.05), text(size: 8.2pt, fill: gray)[智能体])
  // 四个状态框：顺时针循环 外部 → 感觉 → 内部 → 行动 → 外部
  cbox(-4.3, 2.7, 5.4, 1.55, [外部状态#linebreak()$tilde(x) = f (tilde(x), a, theta) + tilde(w)$], sz: 8.2pt, fill: pale)
  cbox(-4.3, -2.7, 5.4, 1.55, [感觉状态#linebreak()$tilde(s) = g (tilde(x), theta) + tilde(z)$], sz: 8.2pt, fill: pale2)
  cbox(4.3, -2.7, 5.4, 1.55, [内部状态#linebreak()$mu = "arg min" F (tilde(s), mu)$], sz: 8.2pt, fill: pale)
  cbox(4.3, 2.7, 5.4, 1.55, [行动或控制信号#linebreak()$a = "arg min" F (tilde(s), mu)$], sz: 8.2pt, fill: pale2)
  // 外部 → 感觉
  arr((-4.3, 1.9), (-4.3, -1.9), stroke-color: blue, thickness: 1pt)
  draw.content((-5.45, 0), text(size: 7.5pt, fill: blue, align(center)[生成#linebreak()过程]))
  // 感觉 → 内部
  arr((-1.55, -2.7), (1.55, -2.7), stroke-color: blue, thickness: 1pt)
  draw.content((0, -3.55), text(size: 7.5pt, fill: blue)[知觉推断])
  // 内部 → 行动
  arr((4.3, -1.9), (4.3, 1.9), stroke-color: blue, thickness: 1pt)
  draw.content((5.45, 0), text(size: 7.5pt, fill: blue, align(center)[行动#linebreak()选择]))
  // 行动 → 外部
  arr((1.55, 2.7), (-1.55, 2.7), stroke-color: blue, thickness: 1pt)
  draw.content((0, 3.55), text(size: 7.5pt, fill: blue)[行动对世界的影响])
})

// ---------- 图 9.2：马尔可夫毯示意 ----------
#let fig-9-2() = canvas(length: 1cm, {
  // 马尔可夫毯区域（2–7）
  draw.rect((-5.2, -3.1), (5.5, 3.1), radius: 2.9, fill: rgb("#e8f0f8"), stroke: (paint: rgb("#3b6ea5"), thickness: 0.85pt, dash: "dashed"))
  draw.content((-2.3, 2.65), text(size: 7.6pt, fill: rgb("#2c5b8a"))[马尔可夫毯：{2, 3, 4, 6, 7}])
  // 节点
  cnode(-5.9, 0.2, 0.42, [1])
  cnode(-3.55, 1.55, 0.42, [2])
  cnode(-3.55, -1.35, 0.42, [3])
  cnode(-0.65, 0.1, 0.44, [5], dashed: true, fill: white)
  cnode(1.55, 1.85, 0.42, [4])
  cnode(1.55, -1.65, 0.42, [6])
  cnode(4.15, 0.1, 0.42, [7])
  draw.content((-0.65, -0.62), text(size: 7.2pt, fill: gray)[目标节点])
  // 边：1→2、1→3、2→4、2→5、3→5、3→6、4→7、5→7、6→7
  arr((-5.55, 0.35), (-3.9, 1.4), thickness: 0.85pt)
  arr((-5.55, 0.05), (-3.9, -1.2), thickness: 0.85pt)
  arr((-3.08, 1.65), (1.0, 1.82), thickness: 0.85pt)
  arr((-3.15, 1.25), (-1.1, 0.36), thickness: 0.85pt)
  arr((-3.08, -1.45), (1.0, -1.68), thickness: 0.85pt)
  arr((-3.15, -1.05), (-1.12, -0.14), thickness: 0.85pt)
  arr((1.82, 1.72), (3.75, 0.32), thickness: 0.85pt)
  arr((-0.2, 0.1), (3.72, 0.1), thickness: 0.85pt)
  arr((1.82, -1.62), (3.78, -0.22), thickness: 0.85pt)
})

// ---------- 图 9.3：马尔可夫毯的分区规则 ----------
#let fig-9-3() = canvas(length: 1cm, {
  // 四个状态分区：外部/隐藏 — 感觉 — 内部 — 主动
  draw.rect((-7.4, -1.0), (-5.0, 1.0), radius: 0.55, fill: pale2, stroke: (paint: ink, thickness: 0.8pt))
  draw.content((-6.2, 0), text(size: 8.3pt, align(center)[外部（隐藏）#linebreak()状态 $Psi$]))
  draw.rect((-3.9, -1.0), (-1.5, 1.0), radius: 0.55, fill: white, stroke: (paint: blue, thickness: 0.9pt))
  draw.content((-2.7, 0), text(size: 8.3pt, fill: blue, align(center)[感觉状态#linebreak()$S$]))
  draw.rect((1.5, -1.0), (3.9, 1.0), radius: 0.55, fill: rgb("#dfe8f1"), stroke: (paint: ink, thickness: 0.8pt))
  draw.content((2.7, 0), text(size: 8.3pt, align(center)[内部状态#linebreak()$R$]))
  draw.rect((5.0, -1.0), (7.4, 1.0), radius: 0.55, fill: rgb("#dfe8f1"), stroke: (paint: ink, thickness: 0.8pt))
  draw.content((6.2, 0), text(size: 8.3pt, align(center)[主动状态#linebreak()$A$]))
  // 箭头：Ψ → S → R → A → Ψ
  arr((-4.98, 0.25), (-3.92, 0.25), stroke-color: blue, thickness: 1pt)
  arr((-1.48, 0.25), (1.48, 0.25), stroke-color: ink, thickness: 1pt)
  arr((3.92, 0.25), (4.98, 0.25), stroke-color: ink, thickness: 1pt)
  // 主动状态 → 外部状态：绕过上方的大弧线
  draw.bezier((6.2, 1.02), (-6.2, 1.02), (6.2, 3.5), (-6.2, 3.5), stroke: (paint: blue, thickness: 1pt), mark: (end: "stealth"))
  draw.content((0, 3.3), text(size: 7.6pt, fill: blue)[主动状态作用于外部状态])
  draw.content((0, 1.55), text(size: 7.4pt, fill: gray)[马尔可夫毯：$S$ 与 $A$ 将内部状态 $R$ 与外部状态 $Psi$ 分隔开])
  // 反向耦合：S 影响 R，但不被 R 影响；R → A；A 影响外部，但不被外部影响
  draw.content((-0.0, -1.65), text(size: 7.4pt, fill: gray)[感觉状态影响内部状态，内部状态影响主动状态])
})

// ---------- 图 10.1：詹森不等式 ----------
#let fig-10-1() = canvas(length: 1cm, {
  // 坐标轴
  arr((-0.2, 0), (9.0, 0), thickness: 0.9pt)
  arr((0, -0.3), (0, 5.9), thickness: 0.9pt)
  draw.content((9.15, 0), text(size: 9.5pt, $x$))
  draw.content((0.0, 6.15), text(size: 9.5pt, $log x$))
  // 对数曲线（上凸/凹）
  draw.bezier((0.35, -0.25), (8.6, 4.85), (1.2, 2.6), (4.0, 4.25), stroke: (paint: ink, thickness: 1.1pt))
  // 关键横坐标
  let x1 = 2.0
  let xm = 4.1
  let x2 = 6.2
  let y1 = 2.45
  let ym = 3.55
  let y2 = 4.15
  // 虚线垂线
  seg((x1, 0), (x1, y1), stroke-color: gray, dashed: true, thickness: 0.65pt)
  seg((xm, 0), (xm, ym), stroke-color: gray, dashed: true, thickness: 0.65pt)
  seg((x2, 0), (x2, y2), stroke-color: gray, dashed: true, thickness: 0.65pt)
  // 虚线水平线
  seg((0, y1), (x1, y1), stroke-color: gray, dashed: true, thickness: 0.65pt)
  seg((0, ym), (xm, ym), stroke-color: gray, dashed: true, thickness: 0.65pt)
  seg((0, y2), (x2, y2), stroke-color: gray, dashed: true, thickness: 0.65pt)
  // 轴标签
  draw.content((x1 - 0.32, -0.42), text(size: 8.6pt, $x_1$))
  draw.content((x2 + 0.05, -0.42), text(size: 8.6pt, $x_2$))
  draw.content((xm, -1.25), text(size: 8.6pt, $frac(x_1 + x_2, 2)$))
  draw.content((-1.05, y1), text(size: 8.2pt, $log x_1$))
  draw.content((-1.35, ym), text(size: 8.2pt, $log frac(x_1 + x_2, 2)$))
  draw.content((-1.05, y2), text(size: 8.2pt, $log x_2$))
  // 垂直双箭头（函数值与弦/中点值之差）
  arr((0.55, y1 + 0.12), (0.55, ym - 0.13), stroke-color: ink, thickness: 0.75pt, both: true)
  arr((0.55, ym + 0.12), (0.55, y2 - 0.13), stroke-color: ink, thickness: 0.75pt, both: true)
  // 等距指示
  arr((x1, -0.55), (xm, -0.55), stroke-color: ink, thickness: 0.65pt, both: true)
  arr((xm, -0.55), (x2, -0.55), stroke-color: ink, thickness: 0.65pt, both: true)
})
