// ============================================================
//  图：视网膜表面与感光细胞层（FoN_OER_22-15_Retinal-Surface，1281x601）
//  斜视图：视网膜表面由密集排列的紫色视杆细胞组成，中央椭圆区域
//  为中央凹；细胞底部呈球状终末。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  // ---------- 顶层表面（斜视的椭圆/平行四边形） ----------
  // 背景（灰色外圈区域）
  draw.line(..(P(300, 150), P(560, 55), P(980, 95), P(900, 230), P(520, 255)), close: true, fill: rgb("#6f6f6f"), stroke: 2pt + black)
  // 中央紫色区域（内圈，略小）
  draw.line(..(P(420, 165), P(620, 85), P(930, 115), P(850, 215), P(560, 230)), close: true, fill: rgb("#b08ac8"), stroke: 1.6pt + black)
  // 高亮椭圆（白色描边）
  draw.circle(P(640, 155), radius: (250 * u, 80 * u), fill: none, stroke: 2.4pt + white)
  draw.circle(P(690, 150), radius: (120 * u, 38 * u), fill: none, stroke: 2.4pt + white)

  // ---------- 前景：一排排竖直的视杆细胞（紫色圆柱 + 底部球状终末） ----------
  for row in range(4) {
    let n = 13 - row
    for i in range(n) {
      let x = 460 + row * 12 + i * 42
      let ytop = 215 + row * 12 - i * 3
      let ybot = 470 + row * 14 - i * 2
      let col = if row == 0 { rgb("#8a4fa8") } else { rgb("#7a3f98") }
      // 圆柱胞体
      draw.rect(P(x - 12, ytop), P(x + 12, ybot), fill: col, stroke: 1pt + rgb("#4a2a66"), radius: 0.05)
      // 顶端外段小帽（灰色/紫色）
      draw.circle(P(x, ytop), radius: 12 * u, fill: rgb("#a86ac8"), stroke: 0.9pt + rgb("#4a2a66"))
      // 底部球状终末
      draw.circle(P(x, ybot + 14), radius: 0.10, fill: rgb("#a86ac8"), stroke: 1pt + rgb("#4a2a66"))
      draw.line(P(x, ybot), P(x, ybot + 12), stroke: 2.4pt + col)
    }
  }
})
