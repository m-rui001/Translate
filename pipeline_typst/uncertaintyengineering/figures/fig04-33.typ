// =====================================================================
// 图 4.33 —— 吸附平衡常数 K⁺ 与吸附热 |EA| 关于 Henry 系数 H0 的等值线图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-33.png（946×401 px）
// 画面：双对数坐标（横轴 H0: 10^-9..10^-5，纵轴 |EA|: 10^3..10^4 以上），
//   等值线 1.2、1.3、1.4 近似水平，1.5 为带折角的钩形线，1.6 为 C 形钩线，
//   右边缘还有一小段未标注的下一级等值线；左侧箭头标注“降低的刚度”。
// 各等值线按原图逐列采样后以折线绘制，标签处用白底矩形遮出断口。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 946
#set page(width: 14cm, height: 401 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 等值线折线绘制
#let curve(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.25pt + c-ink)

#canvas({
  draw.rect(P(0, 0), P(946, 401), fill: white, stroke: none)

  // --- 1. 坐标轴（原图基线 y=284，纵轴自 y=31 起） ---
  draw.line(P(114, 31), P(114, 284), stroke: 1.1pt + c-ink)
  draw.line(P(114, 284), P(938, 284), stroke: 1.1pt + c-ink)
  // 横轴对数次刻度（每十倍程 167.25 px）
  for k in range(5) {
    let x0 = 114 + k * 167.25
    for m in range(2, 10) {
      let xx = x0 + 167.25 * calc.log(m, base: 10)
      if xx <= 936 {
        draw.line(P(xx, 284), P(xx, 288), stroke: 0.6pt + c-ink)
      }
    }
  }
  // 纵轴次刻度（10^3..10^4 及其上方 2×10^4、3×10^4）
  for yy in (233, 203, 181, 165, 151, 140, 130, 121, 62, 32) {
    draw.line(P(110, yy), P(114, yy), stroke: 0.6pt + c-ink)
  }

  // --- 2. 等值线 ---
  // 1.2（顶部，近水平）
  curve(((114, 50), (200, 54), (280, 57), (360, 58), (420, 58), (770, 58)))
  curve(((820, 58), (934, 58)))
  // 1.3（缓降后趋于水平）
  curve(((114, 67), (205, 74), (285, 80), (365, 86), (445, 91), (525, 94), (605, 95), (685, 96), (770, 96)))
  curve(((820, 96), (934, 96)))
  // 1.4（水平直线，位于 10^4 高度）
  curve(((114, 125), (770, 125)))
  curve(((820, 125), (934, 125)))
  // 1.5 上支：从 (727,158) 向右缓升至 (934,150)
  curve(((727, 158), (750, 155), (790, 152), (850, 151), (880, 150), (934, 150)))
  // 1.5 下支：斜向右下直到横轴 (838,284)
  curve(((728, 197), (750, 215), (774, 233), (798, 252), (822, 271), (838, 284)))
  // 1.6 上支：C 形钩线（自右边缘向左弯再向下）
  curve(((934, 175), (900, 176), (870, 179), (846, 184), (834, 189), (825, 196), (824, 205), (829, 214), (840, 224), (852, 235), (860, 247)))
  // 1.6 下段短斜线（标签下方至横轴）
  curve(((892, 275), (903, 284)))
  // 右边缘下一级等值线片段
  curve(((934, 208), (920, 211), (908, 216), (903, 224), (905, 234), (913, 245), (923, 257), (934, 270)))

  // --- 3. 标签白底遮断块 + 等值线数值 ---
  let label-at(x, y, s, w: 46) = {
    draw.rect(P(x - w / 2, y - 14), P(x + w / 2, y + 12), fill: white, stroke: none)
    draw.content(P(x, y), text(size: 12pt)[#s], anchor: "center")
  }
  label-at(795, 50, "1.2")
  label-at(792, 94, "1.3")
  label-at(790, 123, "1.4")
  draw.content(P(722, 172), text(size: 12pt)[1.5], anchor: "center")
  draw.rect(P(853, 273), P(891, 244), fill: white, stroke: none)
  draw.content(P(871, 258), text(size: 12pt)[1.6], anchor: "center")

  // --- 4. 吸附平衡常数 K⁺ 与“降低的刚度”箭头（K⁺ 原图中心约 (650, 205)） ---
  draw.content(P(650, 205), text(size: 13pt)[$K^+$], anchor: "center")
  // 向上箭头
  draw.line(P(148, 148), P(148, 98), stroke: 1.5pt + c-ink)
  draw.line(P(148, 86), P(140, 104), P(156, 104), close: true, fill: c-ink, stroke: none)
  draw.content(P(210, 113), text(size: 9pt)[降低的刚度], anchor: "center")

  // --- 5. 坐标轴标题与刻度标签 ---
  // 纵轴刻度 10^3 / 10^4（原图 y=284 / y=113）
  draw.line(P(108, 284), P(114, 284), stroke: 0.8pt + c-ink)
  draw.line(P(108, 113), P(114, 113), stroke: 0.8pt + c-ink)
  draw.content(P(100, 284), text(size: 10pt)[$10^3$], anchor: "east")
  draw.content(P(100, 118), text(size: 10pt)[$10^4$], anchor: "east")
  // 纵轴标题（旋转 -90°）
  draw.content(
    P(18, 200),
    text(size: 12pt, rotate(-90deg, reflow: true)[吸附热 $|E A| \/ ("J/mol")$]),
    anchor: "center",
  )
  // 横轴刻度（原图实测 x=114, 281, 448, 616, 783）
  for (xx, lab) in ((114, $10^(-9)$), (281, $10^(-8)$), (448, $10^(-7)$), (616, $10^(-6)$), (783, $10^(-5)$)) {
    draw.line(P(xx, 284), P(xx, 293), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 306), text(size: 10pt)[#lab], anchor: "center")
  }
  // 横轴标题
  draw.content(P(462, 365), text(size: 12.5pt)[Henry 系数 H0 /（mol·kg·Pa）], anchor: "center")
})
