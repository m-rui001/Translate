// ============================================================
// 图 2.17：全球 LNG 运输船队结构（围护系统/舱容/船龄）
// 原图 884×360 px；左饼图、中柱状图、右水平条形图
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.73cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 884
#let H = 372

#canvas(length: 16cm / 884, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f2c5c")
  let cy = rgb("#16a3d9")
  let gy = rgb("#9e9e9e")

  // ---------- 左：围护系统占比饼图 ----------
  txt(116, 18, "围护系统", size: 10pt, fill: nv, weight: "bold")
  let cx = 119.0
  let cyy = 172.0
  let r = 110.0
  // 从 -125° 开始：Other 7%、Membrane 71%、Moss 22%
  wedge(cx, cyy, r, -125, -125 + 25.2, gy)
  wedge(cx, cyy, r, -99.8, -99.8 + 255.6, nv)
  wedge(cx, cyy, r, 155.8, 235, cy)
  txt(88, 100, "其他", size: 7.2pt, fill: white, weight: "bold")
  txt(88, 115, "7%", size: 7.2pt, fill: white, weight: "bold")
  txt(64, 176, "Moss", size: 9pt, fill: white, weight: "bold")
  txt(62, 193, "22%", size: 9pt, fill: white, weight: "bold")
  txt(150, 175, "隔膜", size: 9pt, fill: white, weight: "bold")
  txt(150, 192, "71%", size: 9pt, fill: white, weight: "bold")

  // ---------- 中：舱容分布柱状图 ----------
  txt(428, 18, "货舱容量", size: 10pt, fill: nv, weight: "bold")
  let base = 330.0
  let top = 58.0
  let k = (base - top) / 250.0
  // y 轴 0–250，每 50；轴线整体右移，避开左侧饼图
  for i in range(0, 6) {
    let y = base - i * 50 * k
    seg(279, y, 284, y, col: ink, w: 0.6pt)
    txt(275, y, str(i * 50), size: 7pt, fill: ink, anchor: "east")
  }
  rtxt(243, 195, "千立方米LNG", size: 7.2pt, fill: ink, weight: "bold")
  seg(283, base, 578, base, col: rgb("#c8c8c8"), w: 0.7pt)
  let vals = (50, 214, 132, 158, 30, 15)
  let labs = ("<90k", "90-150k", "150-170k", "170-210k", "Q-flex", "Q-max")
  let bx = (288, 340, 392, 444, 496, 548)
  for i in range(6) {
    bar(bx.at(i), base - vals.at(i) * k, base, 24, fill: nv)
    txt(bx.at(i) + 12, base + 12, labs.at(i), size: 6pt, fill: ink)
  }

  // ---------- 右：船龄水平条形图 ----------
  txt(765, 18, "船龄", size: 10pt, fill: nv, weight: "bold")
  let x0 = 668.0
  let x1 = 862.0
  let kx = (x1 - x0) / 250.0
  // x 轴 0–250，每 50
  for i in range(0, 6) {
    let x = x0 + i * 50 * kx
    seg(x, 328, x, 333, col: ink, w: 0.6pt)
    txt(x, 344, str(i * 50), size: 7pt, fill: ink)
  }
  txt(765, 364, "船舶数量", size: 7pt, fill: ink, weight: "bold")
  seg(x0, 328, x1, 328, col: rgb("#c8c8c8"), w: 0.7pt)
  let ages = (("0–5年", 230, 43), ("6–10年", 103, 78), ("11–15年", 156, 114), ("16–20年", 48, 150), ("21–25年", 33, 185), ("26–30年", 15, 221), (">30年", 28, 257))
  for (lab, v, yc) in ages {
    txt(x0 - 8, yc, lab, size: 6.8pt, fill: nv, weight: "bold", anchor: "east")
    rect(x0, yc - 6, v * kx, 12, fill: nv)
  }
})
