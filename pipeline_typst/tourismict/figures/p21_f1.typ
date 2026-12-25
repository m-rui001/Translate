// =====================================================================
// p21_f1 —— 旅游目的地合作的网络图（CeTZ 手工重绘近似）
// 原图：pipeline_typst/tourismict/figures/p21_f1.png（1089×413 px）
// 三幅并排网络：High Tatras / Liptov / Central Slovakia；
// 灰色连线表示合作关系，黑/红节点为关键行动者，彩色小方块为组织节点，
// 红色微小文字为节点名称（原图字号极小，此处以示意名称呈现）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1089×413，宽 15.5 cm
#let u = 15.5 / 1089
#set page(width: 15.5cm, height: 413 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let hubcol = rgb("#8b1a1a")

// 节点配色（对应原图青绿/洋红/橄榄/蓝/紫/灰）
#let palette = (
  rgb("#2f7f7c"), rgb("#b3379a"), rgb("#7c7c1e"), rgb("#4c6fb5"),
  rgb("#7d3c8c"), rgb("#7f7f7f"), rgb("#2f7f7c"), rgb("#b3379a"),
)
// 示意组织名（原图文字极小、不可逐字辨认）
#let names = (
  "TMR", "Mesto", "DMO", "Hotel", "Ski", "Tatry", "Region", "KOCR",
  "Obec", "Spa", "Aqua", "Zoo", "SGR", "Múzeum", "利普托夫", "Ružomberok",
)

// 单个星形簇：从枢纽 (cx, cy) 向 n 个叶节点辐射
#let star(cx, cy, n, rad, seed, colors, edge: 0.55, tiny: 2.0) = {
  for i in range(n) {
    let a = i * 2.399963 + seed * 0.37
    let rr = rad * (0.45 + 0.55 * calc.rem(i * 7 + seed * 3, 11) / 10.0)
    let px = cx + rr * calc.cos(a)
    let py = cy + rr * calc.sin(a) * 0.72
    draw.line(P(cx, cy), P(px, py), stroke: 0.45pt + rgb("#8a8a8a"))
    let col = colors.at(calc.rem(i + seed, colors.len()))
    let shape = calc.rem(i + seed, 5)
    if shape == 0 {
      // 小三角形
      draw.line(P(px, py - 3), P(px + 3, py + 2), P(px - 3, py + 2), close: true, fill: rgb("#222222"), stroke: none)
    } else if shape == 1 {
      // 小十字/菱形
      draw.line(P(px, py - 3), P(px + 3, py), P(px, py + 3), P(px - 3, py), close: true, fill: col, stroke: none)
    } else {
      draw.rect(P(px - 2.5, py - 2.5), P(px + 2.5, py + 2.5), fill: col, stroke: none)
    }
    if calc.rem(i + seed, 4) == 0 {
      draw.content(P(px + 4, py - 3), anchor: "west",
        text(size: tiny * 1pt, fill: rgb("#c04040"), names.at(calc.rem(i + seed * 2, names.len()))))
    }
  }
}

// 枢纽标签（浅色小框 + 深色文字）
#let hublabel(x, y, body) = {
  draw.circle(P(x, y), radius: 4.2 * u, fill: hubcol, stroke: none)
  let w = body.len() * 3.2
  draw.rect(P(x - w / 2, y - 16), P(x + w / 2, y - 4), fill: rgb("#f4f4f4"), stroke: 0.3pt + rgb("#999999"))
  draw.content(P(x, y - 10), anchor: "center", text(size: 3.4pt, fill: rgb("#333333"), body))
}

#context canvas({
  draw.rect(P(0, 0), P(1089, 413), fill: white, stroke: none)

  // 标题
  draw.content(P(207, 54), anchor: "center", text(size: 11.2pt, weight: "bold", fill: ink, "高塔特拉"))
  draw.content(P(478, 54), anchor: "center", text(size: 11.2pt, weight: "bold", fill: ink, "利普托夫"))
  draw.content(P(700, 54), anchor: "center", text(size: 11.2pt, weight: "bold", fill: ink, "中斯洛伐克"))

  // ---------- 左图：High Tatras ----------
  star(208, 252, 68, 128, 1, palette)
  star(112, 160, 38, 72, 5, palette)
  star(150, 300, 22, 62, 9, palette)
  // 关键枢纽与跨簇连线
  hublabel(208, 252, "TMR")
  hublabel(112, 160, "Mesto")
  hublabel(112, 160, "")
  for i in range(10) {
    let a = i * 0.63
    draw.line(P(208, 252), P(112 + 50 * calc.cos(a), 160 + 42 * calc.sin(a)), stroke: 0.6pt + rgb("#666666"))
  }
  // 左上黑色三角节点群
  for i in range(5) {
    let px = 62 + i * 8
    let py = 130 + calc.rem(i * 3, 5) * 6
    draw.line(P(px, py), P(112, 160), stroke: 0.5pt + rgb("#555555"))
    draw.line(P(px, py - 4), P(px + 3, py + 2), P(px - 3, py + 2), close: true, fill: rgb("#111111"), stroke: none)
  }

  // ---------- 中图：Liptov ----------
  star(432, 250, 66, 120, 2, palette)
  star(520, 210, 55, 105, 6, palette)
  star(360, 190, 42, 80, 11, palette)
  star(320, 300, 26, 65, 14, palette)
  hublabel(432, 250, "Mesto")
  hublabel(520, 210, "利普托夫")
  hublabel(360, 190, "DMO")
  hublabel(320, 300, "TMR")
  for i in range(14) {
    let a = i * 0.47
    draw.line(P(432, 250), P(520 + 40 * calc.cos(a), 210 + 36 * calc.sin(a)), stroke: 0.6pt + rgb("#5e5e5e"))
    draw.line(P(432, 250), P(360 + 34 * calc.cos(a), 190 + 32 * calc.sin(a)), stroke: 0.5pt + rgb("#8a8a8a"))
  }

  // ---------- 右图：Central Slovakia ----------
  star(545, 226, 44, 78, 3, palette)
  star(620, 214, 58, 102, 7, palette)
  star(470, 238, 18, 48, 12, palette)
  hublabel(545, 226, "Mesto")
  hublabel(620, 214, "DMO")
  for i in range(10) {
    let a = i * 0.63
    draw.line(P(545, 226), P(620 + 46 * calc.cos(a), 214 + 40 * calc.sin(a)), stroke: 0.6pt + rgb("#666666"))
  }
})
