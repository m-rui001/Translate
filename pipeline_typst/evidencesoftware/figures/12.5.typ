// =====================================================================
// 图 12.5 —— AHP 判断矩阵的上三角单元格与指标名称
// 原图：figures/12.5.png（761×618）
// 橙色方格为上三角判断值（11~2），左侧逐行列出评价指标（横排，避免旋转标签互相重叠）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 761
#let H = 618
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let org = rgb("#f0a030")
  let x0 = 210
  let y0 = 80
  let cw = 44
  let n = 11
  // 上三角格
  for i in range(n - 1) {
    for j in range(i + 1, n) {
      let x = x0 + j * cw
      let y = y0 + i * cw
      rect(x, y, x + cw - 3, y + cw - 3, fill: org, c: rgb("#c06810"), w: 1.6)
      txt(x + (cw - 3) / 2, y + (cw - 3) / 2, str(n - i), px: 20)
    }
  }
  // 左侧行标签（横排，右对齐）
  let crit = ("谱系 ID", "Date.animal.slaughtered", "Age.of.cow", "有机生产", "储存时间", "屠宰体重", "嫩度", "胴体评级", "价格/kg", "脂肪含量")
  for i in range(n - 1) {
    txt(x0 - 12, y0 + i * cw + (cw - 3) / 2, crit.at(i), px: 15, anchor: "east")
  }
})
