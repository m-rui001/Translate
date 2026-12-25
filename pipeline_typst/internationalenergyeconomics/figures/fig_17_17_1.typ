// ============================================================
// 图 17.1：能源项目资本结构层级（风险/收益/现金流优先权）
// 原图 875×363 px
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.64cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 875
#let H = 363

#canvas(length: 16cm / 875, {
  rect(0, 0, W, H, fill: white)
  let pink = rgb("#f4b6c2")
  let pinkline = rgb("#d98a9c")
  // 左侧渐变大箭头（IRR）
  draw.line((108, -348), (108, -30), (95, -30), (115, -2), (135, -30), (122, -30), (122, -348), close: true, fill: rgb("#f2b39c"), stroke: (paint: rgb("#d98a6c"), thickness: 1pt))
  txt(6, 22, "最高预期", size: 8.5pt, fill: rgb("#d98a6c"), style: "italic", anchor: "west")
  txt(6, 38, "IRR", size: 8.5pt, fill: rgb("#d98a6c"), style: "italic", anchor: "west")
  txt(6, 280, "最低预期", size: 8.5pt, fill: rgb("#e8a58c"), style: "italic", anchor: "west")
  txt(6, 296, "IRR", size: 8.5pt, fill: rgb("#e8a58c"), style: "italic", anchor: "west")

  // 五个粉色层级框
  let tier(x, y, w, h, label, size: 7.5pt, border: 1.2pt) = {
    rect(x, y, w, h, fill: pink, stroke: (paint: rgb("#c0504d"), thickness: border))
    txt(x + w / 2, y + h / 2, label, size: size, fill: ink, weight: "bold")
  }
  tier(135, 207, 118, 24, "优先债")
  tier(238, 165, 142, 24, "次级债")
  tier(352, 128, 182, 24, "混合工具")
  tier(522, 95, 150, 24, "优先股")
  // 普通股大框
  rect(655, 10, 214, 93, fill: pink, stroke: (paint: pinkline, thickness: 1pt))
  txt(762, 26, "普通股", size: 8.5pt, fill: ink, weight: "bold")
  txt(762, 48, "基础设施与养老基金=15%", size: 8pt, fill: ink)
  txt(762, 64, "私募股权基金=15%–25%", size: 8pt, fill: ink)
  txt(762, 80, "风险投资基金=50%以上", size: 8pt, fill: ink)

  // 底部风险蓝箭头
  draw.line((108, -300), (765, -300), (765, -286), (800, -312), (765, -338), (765, -324), (108, -324), close: true, fill: rgb("#4f81bd"), stroke: (paint: rgb("#385d8a"), thickness: 1pt))
  txt(258, 308, "风险最低", size: 8.5pt, fill: white, weight: "bold", style: "italic")
  txt(670, 308, "风险最高", size: 8.5pt, fill: white, weight: "bold", style: "italic")

  // 底端现金流优先权渐变带
  let grad = ("#f4c2c2", "#efb0b0", "#ea9e9e", "#e48c8c", "#de7a7a", "#d86868", "#d25656", "#c00000")
  for i in range(0, 8) {
    rect(135 + i * 78, 333, 79, 24, fill: rgb(grad.at(i)))
  }
  txt(240, 345, "现金流优先级最高", size: 8.2pt, fill: ink, weight: "bold")
  txt(760, 345, "现金流优先级最低", size: 8.2pt, fill: ink)
})
