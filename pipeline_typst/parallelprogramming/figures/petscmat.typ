// =====================================================================
// 图 31.2  矩阵的对角部分与非对角部分
// 原图：pipeline_typst/parallelprogramming/figures/petscmat.png（915×803 px）
// 灰色带 = 本进程拥有的矩阵行；黑色块 A 为对角块（on-processor），
// 灰色两侧 B 为非对角块（off-processor，需要跨进程通信）。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 915
#let H = 803 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(915, 803), fill: white, stroke: none)

  // 矩阵外框
  rc(P(4, 8), P(905, 795), fill: white, stroke: 1.6pt + ink)

  // 灰色矩阵带与黑色对角块
  rc(P(4, 288), P(905, 440), fill: rgb("#c9c9c9"), stroke: none)
  rc(P(270, 288), P(440, 440), fill: ink, stroke: none)
  rc(P(4, 8), P(905, 795), fill: none, stroke: 1.6pt + ink)

  // 顶部说明文字与指向非对角块的箭头
  tx(P(700, 48), "非对角块（含跨处理器连接）", size: 8.5pt)
  ln(P(690, 100), P(560, 250), thick: 1.2pt, arrow: true, scale: 0.7)

  // 底部说明文字与指向对角块的箭头
  tx(P(430, 600), "对角块含本处理器连接", size: 8.5pt)
  ln(P(430, 560), P(365, 460), thick: 1.2pt, arrow: true, scale: 0.7)

  // 块标签
  tx(P(355, 250), "A", size: 11pt, weight: "bold")
  tx(P(745, 250), "B", size: 11pt, weight: "bold")
})
