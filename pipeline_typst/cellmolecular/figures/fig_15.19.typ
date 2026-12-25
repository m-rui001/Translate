// 图 15.19 鸟枪法 DNA 测序流程
#import "_kit.typ": *

#fig(933, 1119, (u, P) => {
  let fs(n) = fpt(n, u)
  txtl(P(466, 18), ("鸟枪法", "DNA 测序"), size: fs(46), lh: 1.05, weight: "bold")
  // 外框（部分步骤）
  rect(P(133, 190), P(755, 350), fill: none, color: lgrey, lw: 0.8pt)
  rect(P(133, 402), P(755, 865), fill: none, color: lgrey, lw: 0.8pt)
  // Extracted DNA
  txt(P(466, 212), "提取的DNA", size: fs(28), weight: "bold")
  rect(P(160, 240), P(708, 250), fill: rgb(130, 130, 130), color: black, lw: 0.8pt)
  txt(P(466, 278), "DNA片段化", size: fs(26), weight: "bold")
  arrow(P(440, 255), P(440, 305), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 片段
  for row in range(3) {
    for i in range(14) {
      let x = 165 + i * 40 + calc.rem(row, 2) * 8
      rect(P(x, 306 + row * 11), P(x + 32, 314 + row * 11), fill: rgb(130, 130, 130), color: black, lw: 0.5pt)
    }
  }
  txt(P(466, 372), "将片段克隆到载体中", size: fs(26), weight: "bold")
  arrow(P(438, 350), P(438, 403), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 环状质粒
  for i in range(8) {
    let cx = 280 + i * 40 + calc.rem(i, 3) * 6
    let cy = 438 + calc.rem(i, 2) * 26
    oval(P(cx, cy), 19, 16, fill: rgb(180, 180, 180), color: rgb(60, 60, 60), lw: 1pt)
    arc_col(P(cx, cy), 19, 16, 20, 110, rgb(60, 170, 90))
  }
  txt(P(466, 512), "转化、培养宿主细胞、获得基因组文库", size: fs(26), weight: "bold")
  arrow(P(438, 525), P(438, 572), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 宿主细胞（灰色圆角矩形）+ 质粒
  let cells = ((300, 585), (560, 585), (480, 625), (640, 610), (355, 650), (625, 660))
  for (i, c) in cells.enumerate() {
    let (cx, cy) = c
    rect(P(cx - 65, cy - 24), P(cx + 65, cy + 24), fill: rgb(225, 225, 225), color: rgb(80, 80, 80), lw: 1pt, r: 10)
    oval(P(cx - 25 + calc.rem(i, 2) * 50, cy), 18, 15, fill: none, color: rgb(50, 50, 50), lw: 2.5pt)
  }
  txt(P(466, 700), "分离克隆的基因组DNA片段", size: fs(26), weight: "bold")
  arrow(P(438, 710), P(438, 758), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 克隆片段（环+线性片段）
  for i in range(6) {
    let cx = 190 + i * 85
    let cy = 790
    oval(P(cx, cy), 20, 17, fill: rgb(195, 195, 195), color: rgb(60, 60, 60), lw: 1.5pt)
    rect(P(cx + 15, cy + 4), P(cx + 65, cy + 14), fill: rgb(130, 130, 130), color: black, lw: 0.7pt)
    seg(P(cx + 5, cy + 16), P(cx + 12, cy + 38), lw: 4pt, color: rgb(60, 170, 90))
  }
  txt(P(466, 850), "对大量克隆的基因组片段进行测序", size: fs(26), weight: "bold")
  arrow(P(438, 860), P(438, 908), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 测序读段（蓝色小箭头阵列）
  for row in range(4) {
    for i in range(8) {
      let x = 160 + i * 70 + calc.rem(row, 2) * 20
      let y = 878 + row * 13
      arrow(P(x, y), P(x + 26, y), lw: 1.6pt, color: rgb(30, 40, 200), head: 7)
    }
  }
  txt(P(466, 950), "比对（连接）重叠（连续）片段", size: fs(23), weight: "bold")
  txt(P(466, 978), "沿染色体；", size: fs(23), weight: "bold")
  arrow(P(438, 925), P(438, 1000), lw: 1pt, color: rgb(90, 100, 180), head: 12)
  // 底部：基因组序列拼接示意
  txt(P(150, 1015), "e.g., a", size: fs(24), weight: "bold")
  txt(P(150, 1042), "基因组的", size: fs(24), weight: "bold")
  txt(P(150, 1068), "顺序", size: fs(24), weight: "bold")
  for row in range(3) {
    let y = 1010 + row * 22
    for i in range(4) {
      let x = 270 + i * 105 + row * 8
      arrow(P(x, y), P(x + 88, y), lw: 3pt, color: rgb(40, 130, 150), head: 12)
    }
  }
  txtl(P(600, 995), ("DNA序列", "连接在", "不同", "染色体"), size: fs(26), lh: 1.1, weight: "bold", anchor: "left")
})
