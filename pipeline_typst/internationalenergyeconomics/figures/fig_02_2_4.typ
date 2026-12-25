// ============================================================
// 图 2.4：管道单位成本与管径、压缩机站单位成本与装机功率的关系
// 原图 883×352 px；左：散点（绿色菱形）+ 拟合曲线；右：单调下降曲线
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.38cm, margin: 0pt)
#set text(font: font, size: 7pt)
#let W = 883
#let H = 352

#canvas(length: 16cm / 883, {
  rect(0, 0, W, H, fill: white)
  let nc = rgb("#2f3b85")

  // ================= 左图：管道单位成本 vs 管径 =================
  // 坐标框：x 250→52px，950→425px；y 0→274px，350→43px
  let xL = 52.0
  let xR = 425.0
  let yB = 274.0
  let yT = 43.0
  txt(232, 15, "管道单位成本与管径", size: 9pt, fill: navy, weight: "bold")
  seg(xL, yB, xR + 8, yB, col: rgb("#9a9a9a"), w: 0.7pt)
  seg(xL, yT, xL, yB, col: rgb("#9a9a9a"), w: 0.7pt)
  // y 轴 0–350，每 50
  for i in range(0, 8) {
    let y = yB - i * 50 * (yB - yT) / 350.0
    seg(xL - 4, y, xL, y, col: ink, w: 0.6pt)
    txt(xL - 8, y, str(i * 50), size: 6.8pt, anchor: "east")
  }
  // x 轴 250–950，每 100
  for i in range(0, 8) {
    let x = xL + i * 100 * (xR - xL) / 700.0
    seg(x, yB, x, yB + 4, col: ink, w: 0.6pt)
    txt(x, yB + 12, str(250 + i * 100), size: 6.8pt)
  }
  rtxt(22, 160, "千美元/千米/年", size: 6.8pt)
  txt(238, 328, "管道直径（毫米）", size: 7.6pt)

  // 拟合曲线（由原图像素采样点折线连接，平滑单调下降）
  let curveL = ((76, 119), (90, 139), (110, 154), (130, 166), (150, 176), (175, 185), (200, 195), (225, 203), (250, 209), (275, 214), (300, 219), (330, 224), (360, 228), (390, 231), (408, 232))
  pline(curveL, col: nc, w: 2.2pt)

  // 绿色菱形散点（由原图逐点量取，单位为像素坐标）
  let gc = rgb("#1e7d32")
  let pts = ((76, 60), (76, 101), (136, 186), (136, 193), (142, 150), (191, 171), (191, 196), (191, 232), (243, 198), (243, 221), (243, 228), (323, 199), (323, 211), (323, 223), (395, 191), (395, 205), (395, 225), (395, 242), (395, 248))
  for (x, y) in pts {
    let d = 4.2
    draw.line((x - d, -y), (x, -(y - d)), (x + d, -y), (x, -(y + d)), close: true, fill: gc, stroke: (paint: gc, thickness: 0.4pt))
  }

  // ================= 右图：压缩机站单位成本 vs 装机功率 =================
  // 坐标框：x 0→487px，70→862px；y 0→274px，5→40px
  let xL2 = 487.0
  let xR2 = 862.0
  txt(675, 13, "压缩机站单位成本与", size: 9pt, fill: navy, weight: "bold")
  txt(675, 34, "装机功率", size: 9pt, fill: navy, weight: "bold")
  seg(xL2, yB, xR2 + 8, yB, col: rgb("#9a9a9a"), w: 0.7pt)
  seg(xL2, yT, xL2, yB, col: rgb("#9a9a9a"), w: 0.7pt)
  // y 轴 0–5，每 0.5
  for i in range(0, 11) {
    let y = yB - i * 0.5 * (yB - yT) / 5.0
    seg(xL2 - 4, y, xL2, y, col: ink, w: 0.6pt)
    let s = if calc.rem(i, 2) == 0 { str(i / 2) } else { "" }
    if s != "" { txt(xL2 - 8, y, s, size: 6.8pt, anchor: "east") }
  }
  // x 轴 0–70，每 10
  for i in range(0, 8) {
    let x = xL2 + i * 10 * (xR2 - xL2) / 70.0
    seg(x, yB, x, yB + 4, col: ink, w: 0.6pt)
    txt(x, yB + 12, str(i * 10), size: 6.8pt)
  }
  rtxt(459, 160, "单位成本（英镑/千瓦/年）", size: 6.8pt)
  txt(675, 328, "站场装机功率（兆瓦）", size: 7.6pt)

  // 右图曲线（原图像素采样）
  let curveR = ((507, 64), (510, 76), (514, 104), (518, 131), (526, 144), (542, 160), (558, 171), (582, 179), (606, 186), (630, 188), (654, 190), (702, 196), (750, 203), (798, 208), (846, 215), (854, 216))
  pline(curveR, col: nc, w: 2.2pt)
})
