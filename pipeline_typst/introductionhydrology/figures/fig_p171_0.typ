// =====================================================================
// 图 p171_0 —— 芬兰邮票 75（SUOMI / FINLAND）上的急流与水力设施图案
// 原图：figures/fig_p171_0.png（295 × 209 px）
// 说明：原图为实物邮票照片，用简化矢量线描/色块重绘：齿孔边框、面值 75、
//       国名、瀑布泄槽、厂房建筑与水面；属示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let H = 209 / 295 * W
#let u = W / 295
#let P(x, y) = (x * u, -y * u)

// 齿孔：沿边画半圆缺口（白底上浅灰齿边）
#let scallop(x0, y0, x1, y1, n) = {
  for i in range(n) {
    let t = (i + 0.5) / n
    let px = x0 + (x1 - x0) * t
    let py = y0 + (y1 - y0) * t
    draw.circle(P(px, py), radius: 2.0 * u, fill: white, stroke: 0.3pt + rgb("#8a8f93"))
  }
}

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(295, 209), fill: white, stroke: none)
  // 邮票外缘（浅灰齿边）
  draw.rect(P(3, 3), P(292, 206), fill: rgb("#e6e8ea"), stroke: 0.5pt + rgb("#9aa0a5"))
  draw.rect(P(9, 9), P(286, 200), fill: rgb("#d3d7da"), stroke: 0.4pt + luma(120))
  // 齿孔
  scallop(9, 9, 286, 9, 22)
  scallop(9, 200, 286, 200, 22)
  scallop(9, 9, 9, 200, 15)
  scallop(286, 9, 286, 200, 15)

  // 内图（雕版风格灰调）
  draw.rect(P(14, 14), P(281, 195), fill: rgb("#c9cdd0"), stroke: 0.6pt + luma(90))
  // 天空线刻
  for i in range(16) {
    draw.line(P(14, 18 + i * 3), P(281, 18 + i * 3), stroke: 0.3pt + luma(165))
  }

  // 左侧树林
  for (tx, ty, h) in ((30, 92, 26), (42, 86, 30), (54, 92, 26), (24, 128, 28), (40, 136, 26)) {
    draw.line(P(tx, ty - h), P(tx - 7, ty + 10), P(tx + 7, ty + 10), close: true, fill: luma(90), stroke: 0.4pt)
    draw.line(P(tx, ty + 10), P(tx, ty + 22), stroke: 0.9pt)
  }
  // 左侧岩石/堤岸
  draw.line(P(14, 146), P(34, 122), P(70, 116), P(86, 128), P(76, 160), P(14, 166), close: true,
    fill: luma(150), stroke: 0.4pt + luma(80))

  // 中央与右侧瀑布泄槽（三条白色斜槽）
  let chute = (x0, w) => {
    draw.line(P(x0, 64), P(x0 + w, 64), P(x0 + w - 18, 142), P(x0 - 18, 142), close: true,
      fill: rgb("#eef1f3"), stroke: 0.5pt + luma(90))
    for i in range(6) {
      draw.line(P(x0 + 2, 72 + i * 11), P(x0 + w - 2, 68 + i * 11), stroke: 0.3pt + luma(140))
    }
  }
  chute(136, 12)
  chute(174, 14)
  chute(222, 26)
  // 泄槽顶部结构
  draw.line(P(128, 58), P(256, 50), stroke: 0.8pt)
  draw.line(P(128, 64), P(256, 58), stroke: 0.6pt)
  // 水雾/飞沫
  for i in range(26) {
    let px = 104 + calc.rem(i * 37, 150)
    let py = 96 + calc.rem(i * 23, 52)
    draw.line(P(px, py), P(px + 8, py + 2), stroke: 0.4pt + luma(160))
  }

  // 右侧厂房/坝体（斜向浅灰）
  draw.line(P(206, 110), P(282, 82), P(282, 166), P(198, 152), close: true, fill: luma(170), stroke: 0.5pt + luma(80))
  for i in range(6) {
    draw.line(P(216 + i * 12, 104 - i * 4), P(204 + i * 12, 154 - i * 2), stroke: 0.35pt + luma(110))
  }
  // 前景厂房平台与立柱
  draw.rect(P(108, 142), P(204, 164), fill: luma(120), stroke: 0.5pt)
  for i in range(7) {
    draw.rect(P(150 + i * 16, 160), P(160 + i * 16, 176), fill: luma(90), stroke: 0.4pt)
  }
  // 下游水面
  for i in range(10) {
    let y = 172 + i * 2.2
    let pts = ()
    for j in range(14) {
      pts.push(P(14 + j * 19, y + 2 * calc.sin(j * 1.5 + i * 0.8)))
    }
    draw.line(..pts, stroke: 0.45pt + luma(110))
  }
  for i in range(18) {
    let px = 20 + i * 14
    draw.line(P(px, 168), P(px + 8, 180), stroke: 0.4pt + luma(150))
  }

  // 面值与国名
  draw.content(P(38, 44), text(size: 28pt, fill: rgb("#2b2b2b"))[75], anchor: "center")
  draw.content(P(166, 38), text(size: 13pt, fill: rgb("#2b2b2b"))[S U O M I], anchor: "center")
  draw.content(P(166, 190), text(size: 13pt, fill: white)[F I N L A N D], anchor: "center")
})
