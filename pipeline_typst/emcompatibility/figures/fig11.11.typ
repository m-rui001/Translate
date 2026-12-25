// 图 11.11 三种封装（轴向引线、厚膜 0603、薄膜 0603）的阻抗特征
// 上：归一化 |Z|；下：归一化寄生参数相关曲线
#import "./_kit.typ": *
#fig(664, 486, 12.0, u => {
  let redc = rgb("#d0342c")
  let grac = rgb("#7a7a7a")
  let bluc = rgb("#1f4e9c")
  // ---------- 上图 ----------
  let ox = 44.0
  let oy = 244.0
  let x1 = 640.0
  let y1 = 62.0
  rect(u, ox, y1, x1, oy, stroke: 0.5pt + ink)
  // y 轴 0..1.8
  for i in range(0, 10) {
    let y = oy - i * (oy - y1) / 9.0
    ln(u, (ox, y), (x1, y), stroke: 0.3pt + rgb("#dedede"))
    txt(u, ox - 6, y, str(calc.round(i * 0.2 * 10) / 10), size: 5.5pt, anchor: "right")
  }
  // x 轴 1MHz..100GHz（5 个 decade）
  for (k, lab) in ((0, "1兆赫兹"), (1, "10兆赫兹"), (2, "100兆赫兹"), (3, "1GHz"), (4, "10GHz"), (5, "100GHz")) {
    let x = ox + k * (x1 - ox) / 5.0
    ln(u, (x, y1), (x, oy), stroke: 0.3pt + rgb("#dedede"))
    txt(u, x, oy + 12, lab, size: 5.5pt)
  }
  // 曲线：红色峰值最高（约 2.5GHz 达 1.7），灰色（约 10GHz 达 1.4），蓝色缓慢升到 1.3
  curve(u, ((ox + 40, 168), (ox + 160, 172), (ox + 260, 190), (ox + 310, 160), (ox + 340, 120), (ox + 360, 82), (ox + 380, 120), (ox + 410, 170), (ox + 470, 220), (ox + 540, 236), (x1, 238)), stroke: 1.1pt + redc)
  curve(u, ((ox + 40, 168), (ox + 200, 170), (ox + 320, 176), (ox + 380, 168), (ox + 420, 100), (ox + 450, 84), (ox + 490, 116), (ox + 540, 160), (ox + 596, 200)), stroke: 1.1pt + grac)
  curve(u, ((ox + 40, 168), (ox + 260, 168), (ox + 420, 170), (ox + 500, 166), (ox + 560, 146), (x1, 122)), stroke: 1.1pt + bluc)
  // 标注
  txt(u, 420, 66, "轴向引线：Ls=10nH，Cp=1pF", size: 7pt, fill: redc)
  txt(u, 420, 84, "厚膜0603：Ls=1.5nH，Cp=0.4pF", size: 7pt, fill: grac)
  txt(u, 305, 174, "薄膜0603：Ls=0.1nH，Cp=0.04pF", size: 7pt, fill: bluc)

  // ---------- 下图 ----------
  let bx = 372.0
  let by = 452.0
  let bx1 = 654.0
  let by1 = 262.0
  rect(u, bx, by1, bx1, by, stroke: 0.5pt + ink)
  // y 0..1.1
  for i in range(0, 12) {
    let y = by - i * (by - by1) / 11.0
    ln(u, (bx, y), (bx1, y), stroke: 0.3pt + rgb("#dedede"))
    txt(u, bx - 6, y, str(calc.round(i * 0.1 * 10) / 10), size: 5.2pt, anchor: "right")
  }
  for (k, lab) in ((0, "1兆赫兹"), (1, "10兆赫兹"), (2, "100兆赫兹"), (3, "1GHz"), (4, "10GHz"), (5, "100GHz")) {
    let x = bx + k * (bx1 - bx) / 5.0
    ln(u, (x, by1), (x, by), stroke: 0.3pt + rgb("#dedede"))
    txt(u, x, by + 10, lab, size: 5pt)
  }
  // 三条下降曲线（蓝最晚下降，红最早）
  curve(u, ((bx + 20, by1 + 12), (bx + 80, by1 + 12), (bx + 120, by1 + 16), (bx + 145, by1 + 48), (bx + 170, by1 + 106), (bx + 200, by1 + 160), (bx + 240, by1 + 174), (bx1, by1 + 178)), stroke: 1.1pt + bluc)
  curve(u, ((bx + 20, by1 + 12), (bx + 100, by1 + 14), (bx + 150, by1 + 24), (bx + 180, by1 + 68), (bx + 208, by1 + 128), (bx + 236, by1 + 160), (bx + 280, by1 + 172), (bx1, by1 + 178)), stroke: 1.1pt + redc)
  curve(u, ((bx + 20, by1 + 12), (bx + 110, by1 + 14), (bx + 160, by1 + 30), (bx + 196, by1 + 76), (bx + 224, by1 + 132), (bx + 254, by1 + 162), (bx + 300, by1 + 174), (bx1, by1 + 178)), stroke: 1.1pt + grac)
  txt(u, 520, 268, "薄膜0603：Ls=0.1nH，Cp=0.04pF", size: 6pt, fill: bluc)
  txt(u, 520, 294, "轴向引线：Ls=10nH，Cp=1pF", size: 6pt, fill: redc)
  txt(u, 520, 314, "厚膜0603：Ls=1.5nH，Cp=0.4pF", size: 6pt, fill: grac)
})
