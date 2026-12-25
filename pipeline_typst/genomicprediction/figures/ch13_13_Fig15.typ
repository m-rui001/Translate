// 图 13.15：使用滤波器匹配的分类（旧结构节点 → 新结构特征图）
#import "../fig_common.typ": *
#let W = 1381
#let H = 777
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧旧结构：输入图像 + 特征图矩阵
  let corn(x, y) = {
    draw.circle(P(x + 60, y + 70), radius: (24 * u, 62 * u), fill: rgb("#e8c020"), stroke: rgb("#b09010"), w: 0.8pt)
    poly(P, ((x + 36, y + 90), (x + 14, y + 150), (x + 40, y + 142), (x + 60, y + 165), (x + 82, y + 142), (x + 108, y + 150), (x + 86, y + 90)), fill: rgb("#6aaa30"), stroke: rgb("#3a7a20"), w: 0.8pt, close: true)
  }
  // 左图一
  rect(P, 20, 40, 150, 250, fill: rgb("#f2f2f2"), stroke: black, w: 1.4pt)
  corn(15, 40)
  draw.content(P(170, 140), text(font: sans-font, size: 15pt, "256"), anchor: "west", padding: 0pt)
  draw.content(P(85, 275), text(font: sans-font, size: 15pt, "256"), anchor: "center", padding: 0pt)
  // 右图二（换位置示意）
  rect(P, 600, 60, 730, 270, fill: rgb("#f2f2f2"), stroke: black, w: 1.4pt)
  corn(595, 60)
  draw.content(P(485, 160), text(font: sans-font, size: 15pt, "256"), anchor: "east", padding: 0pt)
  draw.content(P(665, 295), text(font: sans-font, size: 15pt, "256"), anchor: "center", padding: 0pt)
  // 滤波器矩阵（右侧蓝色小格）
  let lab = (("1", "1", "3"), ("1", "1", "3"), ("1", "1", "3"))
  cgridmat(P, 900, 150, 55, 55, lab, range(3).map(i => (rgb("#8a9fc0"), rgb("#8a9fc0"), rgb("#8a9fc0"))), size: 14pt)
  draw.content(P(1055, 230), text(font: sans-font, size: 15pt, "7 × 7 × 3"), anchor: "west", padding: 0pt)
  block-arrow(P, 760, 165, 890, 40, fill: black)
  // 文字
  draw.content(P(360, 40), text(font: sans-font, size: 17pt, "Filter matching"), anchor: "center", padding: 0pt)
})
