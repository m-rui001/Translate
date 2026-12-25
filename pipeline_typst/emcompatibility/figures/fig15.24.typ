// 图 15.24 源阻抗/负载阻抗四种组合下的 L/C 阻抗匹配网络
#import "./_kit.typ": *
#fig(433, 348, 11.5, u => {
  let dk = rgb("#333333")
  let bc = rgb("#1f4e9c")
  // 外框与分隔线
  rect(u, 44, 40, 430, 344, fill: none, stroke: 1.2pt + dk)
  ln(u, (44, 184), (430, 184), stroke: 1.2pt + dk)
  ln(u, (222, 40), (222, 344), stroke: 1.2pt + dk)
  // 顶部列标题
  txt(u, 143, 16, "低负载阻抗", size: 8pt, fill: bc)
  txt(u, 143, 30, "$(Z_L < 100 Omega)$", size: 7.5pt, fill: bc)
  txt(u, 330, 16, "高负载阻抗", size: 8pt, fill: bc)
  txt(u, 330, 30, "$(Z_L > 100 Omega)$", size: 7.5pt, fill: bc)
  // 左侧行标题
  txt(u, 20, 104, "低源阻抗", size: 7.5pt, fill: bc, angle: 90deg)
  txt(u, 34, 104, "$(Z_S < 100 Omega)$", size: 7pt, fill: bc, angle: 90deg)
  txt(u, 20, 256, "高源阻抗", size: 7.5pt, fill: bc, angle: 90deg)
  txt(u, 34, 256, "$(Z_S > 100 Omega)$", size: 7pt, fill: bc, angle: 90deg)
  // 小图绘制工具
  let Lbox(x0, x1, y, lab) = {
    rect(u, x0, y - 7, x1, y + 7, fill: ink, stroke: 0.4pt + ink)
    txt(u, (x0 + x1) / 2, y - 14, lab, size: 6pt)
  }
  let cap(x, y0, y1, lab) = {
    ln(u, (x - 8, y0), (x + 8, y0), stroke: 1.2pt + ink)
    ln(u, (x - 8, y0 + 5), (x + 8, y0 + 5), stroke: 1.2pt + ink)
    txt(u, x + 12, y0 + 2, lab, size: 6pt, anchor: "left")
  }
  let gnd(x, y) = {
    ln(u, (x, y), (x, y + 6), stroke: 0.7pt + ink)
    ln(u, (x - 8, y + 6), (x + 8, y + 6), stroke: 0.9pt + ink)
    ln(u, (x - 5, y + 10), (x + 5, y + 10), stroke: 0.9pt + ink)
    ln(u, (x - 2, y + 14), (x + 2, y + 14), stroke: 0.9pt + ink)
  }
  // ---------- 左上（低源/低负载）：L 串联 ----------
  ln(u, (52, 80), (190, 80), stroke: 0.9pt + ink)
  Lbox(110, 144, 80, "$L$")
  ln(u, (190, 80), (214, 80), stroke: 0.9pt + ink)
  // 地线
  ln(u, (52, 168), (214, 168), stroke: 0.9pt + ink)
  // ---------- 左中（低源/低负载 2）：L/2-C-L/2 ----------
  ln(u, (52, 226), (214, 226), stroke: 0.9pt + ink)
  Lbox(78, 104, 226, "$L\\/2$")
  Lbox(152, 182, 226, "$L\\/2$")
  circ(u, 136, 226, 3, fill: ink)
  ln(u, (136, 226), (136, 250), stroke: 0.9pt + ink)
  cap(136, 250, 256, "$C$")
  ln(u, (136, 256), (136, 272), stroke: 0.9pt + ink)
  gnd(136, 272)
  ln(u, (52, 292), (214, 292), stroke: 0.9pt + ink)
  // ---------- 左下（高源/低负载）：C 并联 + L 串联 ----------
  ln(u, (52, 322), (130, 322), stroke: 0.9pt + ink)
  Lbox(130, 168, 322, "$L$")
  ln(u, (168, 322), (214, 322), stroke: 0.9pt + ink)
  circ(u, 80, 322, 3, fill: ink)
  ln(u, (80, 322), (80, 296), stroke: 0.9pt + ink)
  cap(80, 282, 290, "$C$")
  ln(u, (80, 290), (80, 296), stroke: 0.9pt + ink)
  gnd(80, 296)
  // ---------- 右上（高源/高负载）：C 并联 + L 串联 ----------
  ln(u, (230, 80), (400, 80), stroke: 0.9pt + ink)
  Lbox(260, 300, 80, "$L$")
  ln(u, (300, 80), (400, 80), stroke: 0.9pt + ink)
  circ(u, 340, 80, 3, fill: ink)
  ln(u, (340, 80), (340, 132), stroke: 0.9pt + ink)
  cap(340, 132, 138, "$C$")
  ln(u, (340, 138), (340, 168), stroke: 0.9pt + ink)
  gnd(340, 168)
  // 右上地线
  ln(u, (230, 168), (400, 168), stroke: 0.9pt + ink)
  // ---------- 右中（高源/高负载 2）：C 并联 + L + C ----------
  ln(u, (230, 220), (400, 220), stroke: 0.9pt + ink)
  circ(u, 340, 220, 3, fill: ink)
  ln(u, (340, 220), (340, 232), stroke: 0.9pt + ink)
  cap(340, 232, 238, "$C$")
  ln(u, (340, 238), (340, 250), stroke: 0.9pt + ink)
  Lbox(300, 340, 250, "$L$")
  ln(u, (340, 210), (340, 220), stroke: 0.9pt + ink)
  ln(u, (230, 274), (400, 274), stroke: 0.9pt + ink)
  circ(u, 300, 274, 3, fill: ink)
  ln(u, (300, 274), (300, 250), stroke: 0.9pt + ink)
  gnd(300, 250)
  // ---------- 右下（高源/低负载）：C/2 + L + C/2 ----------
  ln(u, (230, 322), (400, 322), stroke: 0.9pt + ink)
  Lbox(292, 330, 322, "$L$")
  circ(u, 262, 322, 3, fill: ink)
  ln(u, (262, 322), (262, 302), stroke: 0.9pt + ink)
  cap(262, 290, 296, "$C\\/2$")
  gnd(262, 296)
  circ(u, 360, 322, 3, fill: ink)
  ln(u, (360, 322), (360, 302), stroke: 0.9pt + ink)
  cap(360, 290, 296, "$C\\/2$")
  gnd(360, 296)
  ln(u, (230, 344), (400, 344), stroke: 0.9pt + ink)
})
