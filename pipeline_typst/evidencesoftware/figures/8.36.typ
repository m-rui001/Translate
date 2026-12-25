// =====================================================================
// 图 8.36 —— diverge_hcl、sequential_hcl、rainbow_hcl 与 rainbow 的三/七/十二色调色板
// 原图：figures/8.36.png（751×700 px）
// 每行左侧为函数名，右侧依次为 3 色、7 色、12 色色带（近似按子集抽取）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 10.0
#let u = W / 751
#set page(width: W*1cm, height: 700 * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")

#let hcls = (
  ("diverge_hcl", (rgb("#3E6FC0"), rgb("#8FB0E0"), rgb("#F5F5F5"), rgb("#F0B0B0"), rgb("#D04040"), rgb("#A02030"), rgb("#F0E8E0"), rgb("#2E5FA8"), rgb("#7FA6D8"), rgb("#DDE6F2"), rgb("#F2C8C8"), rgb("#C84A4A"))),
  ("sequential_hcl", (rgb("#F0E060"), rgb("#E0B040"), rgb("#D08030"), rgb("#B8C040"), rgb("#7FC060"), rgb("#40A080"), rgb("#2080A0"), rgb("#4060B0"), rgb("#6040A0"), rgb("#8040A0"), rgb("#A04090"), rgb("#C04080"))),
  ("rainbow_hcl", (rgb("#FF4040"), rgb("#FFA040"), rgb("#F0E040"), rgb("#80E040"), rgb("#40E0A0"), rgb("#40D0F0"), rgb("#4080FF"), rgb("#8040FF"), rgb("#E040F0"), rgb("#FF40A0"), rgb("#FF4060"), rgb("#FF8030"))),
  ("彩虹", (rgb("#FF0000"), rgb("#FF8000"), rgb("#FFFF00"), rgb("#00FF00"), rgb("#00FFFF"), rgb("#0000FF"), rgb("#8000FF"), rgb("#FF00FF"), rgb("#FF0080"), rgb("#FF8080"), rgb("#80FF80"), rgb("#8080FF"))),
)

#let swatches(row, y) = {
  let (name, cols) = row
  draw.content(P(120, y + 28), text(size: 9pt)[#name], anchor: "east")
  // 3 色
  let n = 3
  for j in range(n) {
    let x = 150 + j * 180 / n
    draw.rect(P(x, y), P(x + 180 / n, y + 40), fill: cols.at(calc.rem(j * 4, 12)), stroke: 0.6pt + K)
  }
  // 7 色
  for j in range(7) {
    let x = 350 + j * 190 / 7
    draw.rect(P(x, y), P(x + 190 / 7, y + 40), fill: cols.at(calc.rem(j, 12)), stroke: 0.6pt + K)
  }
  // 12 色
  for j in range(12) {
    let x = 560 + j * 160 / 12
    draw.rect(P(x, y), P(x + 160 / 12, y + 40), fill: cols.at(calc.rem(j, 12)), stroke: 0.6pt + K)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(751, 700), fill: white, stroke: none)
  for (i, row) in hcls.enumerate() {
    swatches(row, 40 + i * 160)
  }
  draw.content(P(240, 20), text(size: 10pt)[三色], anchor: "center")
  draw.content(P(445, 20), text(size: 10pt)[七色], anchor: "center")
  draw.content(P(640, 20), text(size: 10pt)[十二色], anchor: "center")
})
