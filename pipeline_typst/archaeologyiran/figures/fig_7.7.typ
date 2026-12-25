// =====================================================================
// 图 7.7 —— 前埃兰/原始埃兰文字符号变体表
// 原图：figures/fig_7.7.jpg（398×382）
// 六列三组“名称 + 摹写符号”的对照表，最后一行第三组留空。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 398
#let H = 382
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.9pt)

// 各列中心坐标
#let colx = (36, 112, 172, 240, 305, 370)
#let rowy = (20, 70, 130, 190, 250, 310, 360)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 表格外框与网格
  draw.rect(P(3, 3), P(395, 379), stroke: (paint: ink, thickness: 0.8pt))
  for x in (68, 150, 222, 288, 334) { draw.line(P(x, 3), P(x, 379), stroke: thin) }
  for y in (41, 101, 161, 221, 281, 341) { draw.line(P(3, y), P(395, y), stroke: thin) }

  // 表头
  for i in (0, 2, 4) {
    draw.content(P((colx.at(i) + colx.at(i + 1)) / 2, rowy.at(0)), text(size: 8.8pt)[名称], anchor: "center")
    draw.content(P((colx.at(i + 1) + if i == 4 { 395 } else { colx.at(i + 2) }) / 2, rowy.at(0)), text(size: 8.8pt)[线图], anchor: "center")
  }

  // 名称列
  let names = (("M1", "M54", "M305"), ("M9", "M66", "M346"), ("M32", "M157", "M371"), ("M36", "M218", "M387"), ("M36-AD", "M288", "M388"), ("M36-TA", "M297", ""))
  for r in range(0, 6) {
    for g in range(0, 3) {
      let nm = if g < names.at(r).len() { names.at(r).at(g) } else { "" }
      if nm != "" {
        draw.content(P(colx.at(g * 2), rowy.at(r + 1)), text(size: 9.2pt)[#nm], anchor: "center")
      }
    }
  }

  // ---------------- 第一组符号 ----------------
  // M1：一条竖线
  draw.line(P(112, 60), P(112, 102), stroke: thin)
  // M9：两条并排竖线
  draw.line(P(106, 121), P(106, 162), stroke: thin)
  draw.line(P(118, 121), P(118, 162), stroke: thin)
  // M32：门形
  draw.line(P(100, 180), P(100, 161), P(124, 161), P(124, 180), stroke: thin)
  // M36：叉形/杯形
  draw.line(P(96, 212), P(96, 238), P(128, 238), stroke: thin)
  draw.line(P(112, 212), P(112, 262), stroke: thin)
  // M36-AD：带王冠的叉形
  draw.line(P(96, 282), P(96, 300), P(128, 300), stroke: thin)
  draw.line(P(112, 282), P(112, 342), stroke: thin)
  draw.line(P(100, 296), P(125, 290), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(112, 278), radius: 7 * u, stroke: thin)
  draw.line(P(112, 271), P(112, 285), stroke: thin)
  // M36-TA：复杂冠饰
  draw.line(P(96, 350), P(96, 368), P(128, 368), stroke: thin)
  draw.line(P(112, 350), P(112, 376), stroke: thin)
  draw.line(P(98, 362), P(127, 352), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(112, 346), radius: 8 * u, stroke: thin)
  draw.line(P(106, 340), P(112, 346), P(118, 340), stroke: thin)

  // ---------------- 第二组符号 ----------------
  // M54：蛇形折线
  draw.line(P(240, 55), P(233, 65), P(247, 73), P(235, 83), P(247, 92), P(238, 101), stroke: thin)
  // M66：弧形 + 竖线
  draw.line(P(224, 122), P(234, 148), P(248, 156), stroke: thin)
  draw.line(P(238, 118), P(238, 160), stroke: thin)
  draw.line(P(228, 128), P(238, 135), stroke: thin)
  // M157：方形器
  draw.rect(P(226, 166), P(248, 198), stroke: thin)
  draw.line(P(230, 166), P(230, 158), stroke: thin)
  draw.line(P(243, 166), P(243, 158), stroke: thin)
  // M218：菱形
  draw.line(P(240, 222), P(255, 250), P(240, 278), P(225, 250), close: true, stroke: thin)
  // M288：带叉的杯
  draw.line(P(228, 304), P(228, 330), P(252, 330), P(252, 304), stroke: thin)
  draw.line(P(226, 292), P(240, 306), P(254, 292), stroke: thin)
  draw.line(P(240, 292), P(240, 306), stroke: thin)
  // M297：尖顶六边形
  draw.line(P(240, 344), P(254, 356), P(254, 374), P(240, 382), P(226, 374), P(226, 356), close: true, stroke: thin)
  draw.line(P(226, 360), P(254, 360), stroke: thin)
  draw.line(P(226, 370), P(254, 370), stroke: thin)

  // ---------------- 第三组符号 ----------------
  // M305：带顶冠的矩形旗
  draw.line(P(305, 58), P(293, 62), P(293, 98), P(305, 102), P(317, 98), P(317, 62), close: true, stroke: thin)
  draw.line(P(293, 62), P(305, 70), P(317, 62), stroke: thin)
  draw.line(P(293, 98), P(305, 90), P(317, 98), stroke: thin)
  // M346：碗/舟形
  draw.line(P(292, 142), P(305, 157), P(318, 142), stroke: thin)
  draw.line(P(292, 142), P(318, 142), stroke: thin)
  draw.line(P(305, 130), P(305, 142), stroke: thin)
  // M371：哑铃
  draw.line(P(305, 202), P(305, 222), stroke: thin)
  draw.circle(P(305, 200), radius: 5 * u, fill: ink, stroke: none)
  draw.circle(P(305, 224), radius: 5 * u, fill: ink, stroke: none)
  // M387：细腰罐形
  draw.line(P(295, 270), P(295, 282), P(305, 288), P(307, 300), P(303, 310), P(303, 318), P(307, 322), stroke: thin)
  draw.line(P(315, 270), P(315, 282), P(305, 288), P(303, 300), P(307, 310), P(307, 318), P(303, 322), stroke: thin)
  draw.line(P(307, 286), P(303, 294), stroke: (paint: ink, thickness: 1.6pt))
  // M388：双杯形
  draw.line(P(296, 346), P(296, 362), P(304, 362), P(304, 346), stroke: thin)
  draw.line(P(306, 346), P(306, 362), P(314, 362), P(314, 346), stroke: thin)
  draw.line(P(299, 362), P(299, 376), P(304, 382), stroke: thin)
  draw.line(P(311, 362), P(311, 376), P(306, 382), stroke: thin)
  draw.line(P(304, 368), P(306, 368), stroke: thin)
})