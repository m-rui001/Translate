// =====================================================================
// 图 p018_0 —— 城市滨水天际线照片（湖/河面与对岸建筑群）
// 原图：figures/fig_p018_0.png（768 × 576 px）
// 说明：原图为实景照片，用简化矢量剪影/色块重绘：天空、水面、对岸天际线、
//       拱桥、右侧砖砌护岸与树木；属示意近似，原图无文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let H = 576 / 768 * W
#let u = W / 768
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(768, 576), fill: white, stroke: none)

  // 天空
  draw.rect(P(0, 0), P(768, 320), fill: rgb("#d5d9dd"), stroke: none)
  // 水面
  draw.rect(P(0, 320), P(768, 576), fill: rgb("#8ea3ad"), stroke: none)
  // 水面波纹
  for i in range(48) {
    let y = 334 + i * 5
    let x = calc.rem(i * 97, 700)
    draw.line(P(x, y), P(x + 60 + (calc.rem(i, 5)) * 12, y), stroke: 0.4pt + rgb("#a9bdc6"))
  }

  // 对岸地平线
  draw.line(P(0, 300), P(768, 302), stroke: 0.8pt + rgb("#5a5f63"))
  // 左侧建筑群
  let bld = rgb("#4c4f52")
  draw.rect(P(0, 262), P(120, 318), fill: bld, stroke: none)
  draw.rect(P(120, 272), P(210, 318), fill: rgb("#5b5e61"), stroke: none)
  draw.rect(P(250, 286), P(360, 320), fill: bld, stroke: none)
  draw.rect(P(360, 294), P(420, 320), fill: rgb("#6a6d70"), stroke: none)
  // 左侧高塔（水塔/教堂穹顶）
  draw.rect(P(44, 222), P(72, 270), fill: bld, stroke: none)
  draw.line(P(46, 222), P(58, 190), P(70, 222), close: true, fill: rgb("#3d4042"), stroke: none)
  draw.line(P(58, 190), P(58, 176), stroke: 0.8pt)
  // 教堂尖塔
  draw.rect(P(214, 236), P(232, 286), fill: bld, stroke: none)
  draw.line(P(214, 236), P(223, 182), P(232, 236), close: true, fill: bld, stroke: none)
  // 中部低矮建筑
  draw.rect(P(420, 300), P(480, 320), fill: rgb("#7c7f82"), stroke: none)

  // 右侧拱桥
  let bridge = rgb("#63676a")
  draw.line(P(452, 300), P(768, 300), stroke: 2.2pt + bridge)
  draw.line(P(460, 310), P(768, 310), stroke: 0.8pt + bridge)
  for (cx, r) in ((520, 32), (588, 34), (658, 34), (728, 34)) {
    draw.arc(P(cx, 300), start: 0deg, stop: 180deg, radius: r * u, stroke: 1.0pt + bridge)
  }
  for x in (490, 552, 624, 694, 760) {
    draw.line(P(x, 300), P(x, 320), stroke: 1.6pt + bridge)
  }

  // 右侧砖砌护岸（斜向）
  draw.line(P(320, 576), P(768, 376), P(768, 430), P(520, 576), close: true, fill: rgb("#6f6660"), stroke: 0.5pt + luma(50))
  draw.line(P(330, 576), P(768, 382), stroke: 0.8pt + rgb("#8a8078"))
  // 护岸砖缝
  for i in range(12) {
    let x = 380 + i * 34
    let y = 560 - (x - 330) * 0.43
    draw.line(P(x, y), P(x + 20, y + 10), stroke: 0.4pt + luma(70))
  }

  // 右侧树枝剪影
  draw.line(P(750, 330), P(742, 180), P(724, 92), stroke: 1.2pt + luma(60))
  for i in range(14) {
    let y = 150 + i * 14
    let x = 742 - (y - 180) * 0.12
    draw.line(P(x, y), P(x - 26 - (calc.rem(i, 3)) * 12, y - 14), stroke: 0.5pt + luma(60))
    draw.line(P(x, y), P(x + 18 + (calc.rem(i, 2)) * 10, y - 18), stroke: 0.5pt + luma(60))
  }
})
