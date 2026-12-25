// =====================================================================
// 图 ch11_equine_diet_pie —— 马日粮组成饼图（粗饲料占绝大部分，其余 5 类细小）
// 原图：ch11_equine_diet_pie.png（1000 × 1000 px）
// =====================================================================
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 1000
#let P(x, y) = (x * u, -y * u)

// 饼图参数：圆心 (560,520)，半径 332
#let cx = 560
#let cy = 520
#let r = 332

// 配色（各扇区）
#let c-forage = rgb("#a0041e")      // 粗饲料
#let c-byprod = rgb("#b9164c")      // 副产物饲料
#let c-conc = rgb("#c9357c")        // 精料
#let c-supp = rgb("#cf56ac")        // 补充饲料
#let c-macro = rgb("#ca77d9")       // 常量营养素补充剂
#let c-salt = rgb("#bd97ff")        // 食盐与微量矿物质
#let gold = rgb("#ffc627")
#let ink = rgb("#7a0f22")

// 扇形：数学角 a1..a2（0° 向右、逆时针为正）
#let wedge(a1, a2, fill) = {
  let pts = (P(cx, cy),)
  let n = 40
  for i in range(n + 1) {
    let a = (a1 + (a2 - a1) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 标签与金色箭头
#let lab(x, y, s, anchor: "center") = draw.content(P(x, y), anchor: anchor, text(size: 10.2pt, weight: "bold", fill: ink)[#s])
#let garrow(a, b, c) = draw.catmull(a, b, c, mark: (end: ">", fill: gold, scale: 2.6), stroke: (paint: gold, thickness: 2.8pt))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 1000), fill: white, stroke: none)

  // ============ 六个扇区 ============
  // 粗饲料：从左侧水平线顺时针绕过下方到正上方（数学角 -178° → 90°）
  wedge(-178, 90, c-forage)
  // 副产物饲料：162° → 182°（即 -178° 到 162° 之间的小扇区）
  wedge(162, 182, c-byprod)
  // 精料：140° → 162°
  wedge(140, 162, c-conc)
  // 补充饲料：118° → 140°
  wedge(118, 140, c-supp)
  // 常量营养素补充剂：96° → 118°
  wedge(96, 118, c-macro)
  // 食盐与微量矿物质：90° → 96°
  wedge(90, 96, c-salt)

  // ============ 标签与箭头 ============
  lab(850, 790, "粗饲料")
  garrow(P(768, 760), P(765, 750), P(784, 738))

  lab(160, 438, "副产物饲料", anchor: "east")
  garrow(P(226, 437), P(252, 448), P(276, 466))

  lab(180, 320, "精料", anchor: "east")
  garrow(P(246, 346), P(276, 358), P(302, 380))

  lab(200, 240, "补充饲料", anchor: "east")
  garrow(P(318, 246), P(348, 258), P(374, 282))

  lab(335, 150, "常量营养素补充剂")
  garrow(P(440, 178), P(458, 200), P(470, 228))

  lab(695, 138, "食盐与微量矿物质")
  garrow(P(578, 166), P(560, 190), P(552, 220))
})
