// ===== CeTZ 重绘的关键表观遗传示意图 =====
// 说明：图形坐标单位为 cm；中文注释；与原始插图（figures/ 下 PNG）对照后重绘。
#import "@preview/cetz:0.3.4": canvas, draw

// 辅助函数：绘制一个核苷酸圆圈（up = true 表示甲基圆点在链上方）
#let _nt(x, y, ch, marked, up: true, fill: rgb("#d9d9d9")) = {
  draw.circle((x, y), radius: 0.17, fill: fill, stroke: 0.5pt + black)
  draw.content((x, y), text(size: 5.5pt, ch))
  if marked {
    let dy = if up { 0.30 } else { -0.30 }
    draw.circle((x, y + dy), radius: 0.055, fill: black)
  }
}

// 辅助函数：绘制一条 DNA 单链（从 x 开始，核苷酸间距 0.42 cm）
#let _strand(x, y, letters, dots, up: true) = {
  let n = letters.len()
  draw.line((x - 0.25, y), (x + (n - 1) * 0.42 + 0.25, y), stroke: 0.9pt + rgb("#444444"))
  for (i, ch) in letters.enumerate() {
    let g = if ch == "aza" {
      rgb("#c8c8c8")
    } else if ch == "A" {
      rgb("#f2d062")
    } else {
      rgb("#d9d9d9")
    }
    _nt(x + i * 0.42, y, ch, dots.at(i), up: up, fill: g)
  }
}

// 绘制 DNA 双链：上链与下链（下链位于上链下方 0.56 cm）
#let _duplex(x, y, top, bottom, tdots, bdots) = {
  _strand(x, y, top, tdots, up: true)
  _strand(x, y - 0.56, bottom, bdots, up: false)
}

#let _arrow(a, b) = draw.line(a, b, mark: (end: "stealth", fill: black), stroke: 1pt)

// 重绘图 8.5c：正常 DNA 甲基化维持 vs. 阿扎胞苷导致 DNMT1 被共价捕获
#let cetz_fig85c() = canvas({
  import draw: *
  // ===== 面板 a：正常维持甲基化 =====
  content((0.1, 5.2), [*a　正常维持甲基化*], anchor: "west")
  _duplex(0.4, 4.0, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, true, false, false, true))
  content((1.24, 2.9), [亲代双链（全甲基化）], anchor: "center")
  _arrow((2.55, 3.72), (3.25, 3.72))
  content((2.9, 4.12), [复制], anchor: "center")
  _duplex(3.65, 4.6, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, false, false, false, false))
  _duplex(3.65, 3.0, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, false, false, false, false))
  content((4.49, 1.92), [半甲基化子链], anchor: "center")
  _arrow((5.85, 3.72), (6.55, 3.72))
  content((6.2, 4.12), [DNMT1], anchor: "center")
  _duplex(6.95, 4.6, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, true, false, false, true))
  _duplex(6.95, 3.0, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, true, false, false, true))
  content((7.79, 1.92), [完全甲基化（继承）], anchor: "center")

  // ===== 面板 b：阿扎胞苷处理 → 被动去甲基化 =====
  content((0.1, 1.45), [*b　阿扎胞苷处理：被动去甲基化*], anchor: "west")
  _duplex(0.4, 0.55, ("C", "G", "A", "C", "G"), ("G", "aza", "T", "G", "C"), (true, false, false, true, false), (false, false, false, false, true))
  content((1.24, -0.65), [aza 掺入子链], anchor: "center")
  _arrow((2.55, 0.27), (3.25, 0.27))
  content((2.9, 0.66), [复制], anchor: "center")
  _duplex(3.65, 0.75, ("C", "G", "A", "C", "G"), ("G", "aza", "T", "G", "C"), (true, false, false, true, false), (false, false, false, false, false))
  // DNMT1 被捕获：蓝色框 + 红叉 + 指示箭头
  rect((3.35, -1.4), (5.05, -0.75), fill: rgb("#d6e4f0"), stroke: 0.6pt + rgb("#2c5f9e"), radius: 0.08)
  content((4.2, -1.07), text(size: 7pt, fill: rgb("#1f4e78"))[DNMT1 被共价捕获], anchor: "center")
  line((4.07, -0.02), (4.15, -0.73), stroke: 0.9pt + rgb("#2c5f9e"), mark: (end: "stealth", fill: rgb("#2c5f9e")))
  line((3.92, -0.15), (4.25, -0.42), stroke: 1.2pt + rgb("#c0392b"))
  line((4.25, -0.15), (3.92, -0.42), stroke: 1.2pt + rgb("#c0392b"))
  _arrow((5.55, 0.27), (6.25, 0.27))
  content((5.9, 0.66), [复制], anchor: "center")
  _duplex(6.95, 0.75, ("C", "G", "A", "C", "G"), ("G", "C", "T", "G", "C"), (true, false, false, true, false), (false, false, false, false, false))
  content((7.79, -0.55), [一条子链未甲基化：甲基化丢失], anchor: "center")
  // 图例
  content((0.3, -1.9), [● 甲基化 CpG　　○ 未甲基化 CpG　　灰色“aza”：氮杂胞苷（5-氮杂胞嘧啶）], anchor: "west")
})

// 重绘图 9.1：HAT 催化乙酰辅酶 A 将乙酰基转移至赖氨酸 ε-氨基
#let cetz_fig91() = canvas({
  import draw: *
  // 乙酰辅酶 A（左上）
  rect((0.0, 4.1), (6.2, 5.0), fill: rgb("#e8f1fa"), stroke: 0.7pt + rgb("#2c5f9e"), radius: 0.1)
  content((3.1, 4.7), text(size: 8pt)[*乙酰辅酶 A（acetyl-CoA）*], anchor: "center")
  content((3.1, 4.38), text(size: 7.5pt)[乙酰基 $+$ 辅酶 A], anchor: "center")
  // 游离辅酶 A（右上）
  rect((8.2, 4.1), (14.2, 5.0), fill: rgb("#f2f2f2"), stroke: 0.7pt + rgb("#666666"), radius: 0.1)
  content((11.2, 4.55), text(size: 8pt)[游离辅酶 A（CoA—SH）], anchor: "center")
  // 主反应箭头（上）：乙酰辅酶 A → 辅酶 A
  line((6.4, 4.55), (8.0, 4.55), mark: (end: "stealth", fill: black), stroke: 1.1pt)
  content((7.2, 4.88), [HAT], anchor: "center")
  // 未乙酰化赖氨酸（左下）
  rect((0.0, 0.4), (6.2, 3.1), fill: rgb("#f7f9fc"), stroke: 0.6pt + rgb("#8aa4bd"), radius: 0.1)
  content((3.1, 2.75), text(size: 8pt)[*未乙酰化赖氨酸残基*], anchor: "center")
  content((3.1, 2.1), text(size: 9.5pt)[$"NH"_3^+$], anchor: "center")
  content((3.1, 1.68), text(size: 7.5pt)[ε-氨基], anchor: "center")
  content((3.1, 1.15), text(size: 7.5pt)[侧链 $-( "CH"_2 )_4 -$], anchor: "center")
  content((3.1, 0.68), text(size: 7.5pt)[连接组蛋白主链], anchor: "center")
  // 乙酰化赖氨酸（右下）
  rect((8.2, 0.4), (14.2, 3.1), fill: rgb("#eef6ef"), stroke: 0.6pt + rgb("#2e7d4f"), radius: 0.1)
  content((11.2, 2.75), text(size: 8pt)[*乙酰化赖氨酸残基*], anchor: "center")
  content((11.2, 2.1), text(size: 9.5pt)[$"NH"-"CO"-"CH"_3$], anchor: "center")
  content((11.2, 1.68), text(size: 7.5pt)[ε-乙酰氨基], anchor: "center")
  content((11.2, 1.15), text(size: 7.5pt)[侧链 $-( "CH"_2 )_4 -$], anchor: "center")
  content((11.2, 0.68), text(size: 7.5pt)[连接组蛋白主链], anchor: "center")
  // 主反应箭头（下）：未乙酰化 → 乙酰化赖氨酸
  line((6.4, 1.75), (8.0, 1.75), mark: (end: "stealth", fill: black), stroke: 1.1pt)
  content((7.2, 2.08), [HAT 催化], anchor: "center")
  content((7.2, 1.4), text(size: 7pt)[乙酰基转移], anchor: "center")
})
