// ============================================================
//  《人类基因组使用指南》CeTZ 重绘示意图与中文表格（原书图 1.2、1.4、1.6、1.7、1.12）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// ---------- 图 1.2 DNA 双螺旋与互补碱基配对 ----------
#let cet-dna() = canvas({
  import draw: *
  let w = 11.0
  let x0 = 0.5
  // 两条糖-磷酸骨架：用两条相位相反的波浪线表示螺旋
  let pts1 = range(0, 41).map(i => (x0 + i * (w - 1.0) / 40, 2.5 + 0.9 * calc.sin(i * 0.22)))
  let pts2 = range(0, 41).map(i => (x0 + i * (w - 1.0) / 40, 4.1 - 0.9 * calc.sin(i * 0.22)))
  line(..pts1, stroke: (paint: rgb("#1f4e5f"), thickness: 2.0pt))
  line(..pts2, stroke: (paint: rgb("#8c3b2e"), thickness: 2.0pt))
  // 碱基对梯级
  let bases = ("A", "T", "G", "C", "T", "A", "C", "G", "A", "T", "G", "C")
  let partners = ("T", "A", "C", "G", "A", "T", "G", "C", "T", "A", "C", "G")
  for i in range(12) {
    let x = x0 + 0.55 + i * (w - 2.1) / 11
    let ph = calc.sin((x - x0) / (w - 1.0) * 40 * 0.22)
    let y1 = 2.5 + 0.9 * ph
    let y2 = 4.1 - 0.9 * ph
    line((x, y1), (x, (y1 + y2) / 2), stroke: (paint: luma(120), thickness: 1.0pt))
    line((x, (y1 + y2) / 2), (x, y2), stroke: (paint: luma(160), thickness: 1.0pt))
    // 当螺旋垂直页面取向时碱基被遮挡，用小号浅色表示
    let hidden = calc.abs(ph) > 0.82
    content((x, y1 - 0.32), text(size: 6.8pt, fill: if hidden { luma(170) } else { rgb("#1f4e5f") })[#bases.at(i)])
    content((x, y2 + 0.32), text(size: 6.8pt, fill: if hidden { luma(170) } else { rgb("#8c3b2e") })[#partners.at(i)])
    // 氢键：A-T 两条，G-C 三条
    let nh = if bases.at(i) == "A" or bases.at(i) == "T" { 2 } else { 3 }
    for k in range(nh) {
      let yy = (y1 + y2) / 2 + (k - (nh - 1) / 2) * 0.07
      line((x - 0.06, yy), (x + 0.06, yy), stroke: (paint: luma(100), thickness: 0.45pt))
    }
  }
  // 方向标注
  content((x0 - 0.15, 1.1), text(size: 8pt, fill: rgb("#1f4e5f"), weight: "bold")[5′])
  content((x0 + w - 0.85, 1.1), text(size: 8pt, fill: rgb("#1f4e5f"), weight: "bold")[3′])
  content((x0 - 0.15, 5.3), text(size: 8pt, fill: rgb("#8c3b2e"), weight: "bold")[3′])
  content((x0 + w - 0.85, 5.3), text(size: 8pt, fill: rgb("#8c3b2e"), weight: "bold")[5′])
  // 图例
  content((2.2, 6.2), text(size: 8pt, fill: luma(45))[蓝色骨架：一条链；红色骨架：互补链。A 与 T 配对（两条氢键），C 与 G 配对（三条氢键）。])
  content((7.6, 6.2), text(size: 8pt, fill: luma(45))[基因可编码在任一条链上，但总沿 5′ → 3′ 方向。])
})

// ---------- 图 1.4 遗传密码 ----------
#let cet-genetic-code() = {
  let rows = (
    ("U", ("UUU", "苯丙氨酸", "UCU", "丝氨酸", "UAU", "酪氨酸", "UGU", "半胱氨酸"),
          ("UUC", "苯丙氨酸", "UCC", "丝氨酸", "UAC", "酪氨酸", "UGC", "半胱氨酸"),
          ("UUA", "亮氨酸", "UCA", "丝氨酸", "UAA", "终止", "UGA", "终止"),
          ("UUG", "亮氨酸", "UCG", "丝氨酸", "UAG", "终止", "UGG", "色氨酸")),
    ("C", ("CUU", "亮氨酸", "CCU", "脯氨酸", "CAU", "组氨酸", "CGU", "精氨酸"),
          ("CUC", "亮氨酸", "CCC", "脯氨酸", "CAC", "组氨酸", "CGC", "精氨酸"),
          ("CUA", "亮氨酸", "CCA", "脯氨酸", "CAA", "谷氨酰胺", "CGA", "精氨酸"),
          ("CUG", "亮氨酸", "CCG", "脯氨酸", "CAG", "谷氨酰胺", "CGG", "精氨酸")),
    ("A", ("AUU", "异亮氨酸", "ACU", "苏氨酸", "AAU", "天冬酰胺", "AGU", "丝氨酸"),
          ("AUC", "异亮氨酸", "ACC", "苏氨酸", "AAC", "天冬酰胺", "AGC", "丝氨酸"),
          ("AUA", "异亮氨酸", "ACA", "苏氨酸", "AAA", "赖氨酸", "AGA", "精氨酸"),
          ("AUG", "起始/甲硫氨酸", "ACG", "苏氨酸", "AAG", "赖氨酸", "AGG", "精氨酸")),
    ("G", ("GUU", "缬氨酸", "GCU", "丙氨酸", "GAU", "天冬氨酸", "GGU", "甘氨酸"),
          ("GUC", "缬氨酸", "GCC", "丙氨酸", "GAC", "天冬氨酸", "GGC", "甘氨酸"),
          ("GUA", "缬氨酸", "GCA", "丙氨酸", "GAA", "谷氨酸", "GGA", "甘氨酸"),
          ("GUG", "缬氨酸", "GCG", "丙氨酸", "GAG", "谷氨酸", "GGG", "甘氨酸")),
  )
  set text(size: 8.2pt)
  block(width: 100%)[
    #align(center)[
      #text(size: 8pt, fill: luma(90))[第二位碱基 →　　U　　　　　C　　　　　A　　　　　G]
    ]
    #v(0.15em)
    #grid(
      columns: (auto, 1fr, 1fr, 1fr, 1fr),
      column-gutter: 0.25em,
      row-gutter: 0.2em,
      ..rows.map(((b, r1, r2, r3, r4)) => {
        let cell(c) = {
          let codon = c.at(0)
          let aa = c.at(1)
          let bg = if codon in ("UAA", "UAG", "UGA") { rgb("#f7e3df") } else if codon == "AUG" { rgb("#e2efe0") } else { luma(247) }
          box(width: 100%, inset: 2pt, fill: bg)[
            #text(font: "Times New Roman", weight: "bold")[#codon]　#aa
          ]
        }
        (
          box(fill: rgb("#e8eef2"), inset: 2pt, width: 100%, align(center)[#text(weight: "bold")[#b]]),
          cell(r1), cell(r2), cell(r3), cell(r4),
        )
      }).flatten()
    )
    #v(0.15em)
    #align(center)[#text(size: 7.8pt, fill: luma(90))[（原书以 DNA 三联体表示；此表以 mRNA 的 U 代替 T 列出标准遗传密码。AUG 同时为起始与甲硫氨酸；UAA、UAG、UGA 为终止密码。）]]
  ]
}

// ---------- 图 1.6 中心法则 ----------
#let cet-central-dogma() = canvas({
  import draw: *
  let boxw = 2.9
  let boxh = 1.25
  let drawbox(cx, cy, fill, title, sub, alpha) = {
    rect((cx - boxw / 2, cy - boxh / 2), (cx + boxw / 2, cy + boxh / 2), fill: fill, stroke: (paint: luma(90), thickness: 0.7pt), radius: 0.12)
    content((cx, cy - 0.18), text(size: 11pt, weight: "bold", fill: luma(25))[#title])
    content((cx, cy + 0.26), text(size: 7.6pt, fill: luma(60))[#sub])
  }
  drawbox(1.8, 2.8, rgb("#dce8ef"), [DNA], [脱氧核糖核酸 · 永久存储], 0)
  drawbox(5.5, 2.8, rgb("#e6efe0"), [mRNA], [信使 RNA · 临时模板], 0)
  drawbox(9.2, 2.8, rgb("#f3e6dd"), [蛋白质], [氨基酸链 · 执行功能], 0)
  // 箭头
  line((3.32, 2.8), (4.0, 2.8), stroke: (paint: rgb("#1f4e5f"), thickness: 1.4pt), mark: (end: "triangle", fill: rgb("#1f4e5f"), scale: 0.6))
  line((7.02, 2.8), (7.7, 2.8), stroke: (paint: rgb("#1f4e5f"), thickness: 1.4pt), mark: (end: "triangle", fill: rgb("#1f4e5f"), scale: 0.6))
  content((3.65, 3.15), text(size: 8pt, fill: rgb("#1f4e5f"))[转录])
  content((7.35, 3.15), text(size: 8pt, fill: rgb("#1f4e5f"))[翻译])
  // 字母表
  content((1.8, 1.25), text(size: 8.2pt, fill: luma(50))[字母表：A、C、G、T（4 个字母）])
  content((5.5, 1.25), text(size: 8.2pt, fill: luma(50))[字母表：A、C、G、U（4 个字母）])
  content((9.2, 1.25), text(size: 8.2pt, fill: luma(50))[字母表：20 种氨基酸])
  content((5.5, 0.45), text(size: 8pt, fill: luma(70))[DNA 复制保证细胞世代间的信息传递；mRNA 仅作为短暂模板；蛋白质承担绝大多数细胞功能。])
})

// ---------- 图 1.7 典型基因结构 ----------
#let cet-gene-structure() = canvas({
  import draw: *
  let y = 2.6
  let x0 = 0.4
  // 前体 mRNA 主轴
  line((x0, y), (12.0, y), stroke: (paint: luma(90), thickness: 1.0pt))
  // UTR 与编码外显子
  let blocks = (
    (0.5, 1.15, rgb("#9fb6c9"), [5′ UTR]),
    (1.65, 2.6, rgb("#1f4e5f"), [外显子 1]),
    (3.35, 4.05, rgb("#1f4e5f"), [外显子 2]),
    (5.3, 6.5, rgb("#1f4e5f"), [外显子 3]),
    (8.0, 8.9, rgb("#1f4e5f"), [外显子 4]),
    (10.4, 11.25, rgb("#9fb6c9"), [3′ UTR]),
  )
  for (a, b, col, lab) in blocks {
    rect((a, y - 0.42), (b, y + 0.42), fill: col, stroke: none, radius: 0.04)
    if b - a > 0.8 {
      content(((a + b) / 2, y), text(size: 7.2pt, fill: white, weight: "bold")[#lab])
    }
  }
  // 内含子标注
  for (a, b) in ((2.6, 3.35), (4.05, 5.3), (6.5, 8.0), (8.9, 10.4)) {
    content(((a + b) / 2, y - 0.55), text(size: 7.2pt, fill: luma(75))[内含子])
  }
  // 转录起止
  line((0.5, 1.2), (0.5, 1.95), stroke: (paint: luma(120), thickness: 0.8pt), mark: (end: "stealth", scale: 0.45))
  content((0.5, 0.95), text(size: 7.8pt, fill: luma(50))[转录起始])
  line((11.25, 1.2), (11.25, 1.95), stroke: (paint: luma(120), thickness: 0.8pt), mark: (end: "stealth", scale: 0.45))
  content((11.25, 0.95), text(size: 7.8pt, fill: luma(50))[转录终止])
  // 剪接后的 mRNA
  let y2 = 4.55
  content((x0, y2 + 0.1), text(size: 8pt, fill: luma(40))[剪接后：])
  let start = 1.0
  for (w, col) in ((0.9, rgb("#9fb6c9")), (1.0, rgb("#1f4e5f")), (0.85, rgb("#1f4e5f")), (1.25, rgb("#1f4e5f")), (0.95, rgb("#1f4e5f")), (0.9, rgb("#9fb6c9"))) {
    rect((start, y2 - 0.36), (start + w, y2 + 0.36), fill: col, stroke: none, radius: 0.04)
    start += w
  }
  line((1.0, y2), (start, y2), stroke: (paint: luma(90), thickness: 0.8pt))
  content((start + 1.45, y2), text(size: 8pt, fill: luma(50))[成熟 mRNA（内含子被切除，外显子相连；随后翻译为蛋白质）])
  content((6.0, 0.3), text(size: 7.6pt, fill: luma(70))[未按比例：典型内含子比外显子长 10–100 倍。UTR = 非翻译区。])
})

// ---------- 图 1.12 增强子–启动子成环 ----------
#let cet-enhancer-loop() = canvas({
  import draw: *
  // DNA 主链形成环：左侧增强子，右侧启动子
  let pth = ((0.5, 3.4), (2.2, 3.4), (3.4, 4.9), (5.6, 5.5), (7.8, 4.8), (9.1, 3.3), (10.8, 3.3))
  // 使用贝塞尔平滑曲线以 line 的若干段近似
  let smooth = ()
  for i in range(pth.len() - 1) {
    let a = pth.at(i)
    let b = pth.at(i + 1)
    for t in range(0, 12) {
      let u = t / 12
      smooth.push((a.at(0) + (b.at(0) - a.at(0)) * u, a.at(1) + (b.at(1) - a.at(1)) * (u * u * (3 - 2 * u))))
    }
  }
  smooth.push(pth.last())
  line(..smooth, stroke: (paint: rgb("#1f4e5f"), thickness: 2.2pt))
  // 增强子
  rect((1.3, 3.1), (2.9, 3.7), fill: rgb("#d9a441"), stroke: none, radius: 0.08)
  content((2.1, 3.4), text(size: 8.2pt, fill: white, weight: "bold")[增强子])
  // 启动子
  rect((8.1, 3.02), (10.0, 3.6), fill: rgb("#4f7d99"), stroke: none, radius: 0.08)
  content((9.05, 3.31), text(size: 8.2pt, fill: white, weight: "bold")[核心启动子])
  // Pol II 及前起始复合体
  circle((9.05, 4.15), radius: 0.42, fill: rgb("#8c3b2e"), stroke: none)
  content((9.05, 4.15), text(size: 7.4pt, fill: white, weight: "bold")[Pol II])
  content((9.05, 4.85), text(size: 7.4pt, fill: luma(45))[前起始复合体])
  // 增强子上的 TF
  circle((2.1, 4.55), radius: 0.32, fill: rgb("#6b8e23"), stroke: none)
  content((2.1, 4.55), text(size: 7pt, fill: white)[TF])
  // 启动子上的 TF
  circle((8.35, 4.35), radius: 0.28, fill: rgb("#6b8e23"), stroke: none)
  content((8.35, 4.35), text(size: 6.8pt, fill: white)[TF])
  // 蛋白质桥 / 介导复合体
  line((2.45, 4.45), (8.05, 4.35), stroke: (paint: rgb("#8c3b2e"), thickness: 1.6pt))
  content((5.25, 4.5), text(size: 7.8pt, fill: rgb("#8c3b2e"))[介导复合体等蛋白质桥])
  // 转录方向箭头
  line((10.0, 3.31), (11.6, 3.31), stroke: (paint: luma(70), thickness: 1.0pt), mark: (end: "stealth", scale: 0.55))
  content((11.05, 2.9), text(size: 7.6pt, fill: luma(55))[转录方向])
  content((5.2, 6.2), text(size: 8pt, fill: luma(50))[DNA 成环使远达数十万至百万碱基对之外的增强子与启动子发生物理接触])
  content((5.2, 0.35), text(size: 7.6pt, fill: luma(70))[TF：转录因子；Pol II：RNA 聚合酶 II。增强子活性由细胞类型特异的 TF 组合决定。])
})
