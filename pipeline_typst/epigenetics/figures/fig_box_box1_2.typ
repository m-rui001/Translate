// 图 Box 1.2：亚硫酸氢盐（bisulfite）转化的化学反应——胞嘧啶脱氨为尿嘧啶，5mC 保持不变
#set page(width: 13cm, height: (13 * 816 / 1403) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 1403
#let H = 816
#let u = 13 / W
#let L = 0.55
#let P(x, y) = (x * u / L, -y * u / L)
#let ink = rgb("#1a1a1a")

// 文字（像素坐标）
#let t(x, y, s, size: 4.7pt, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: ink, weight: weight, s), anchor: anchor)
}
// DNA 双螺旋示意（两条交错黑波浪）
#let dna(x, y, w: 205) = {
  draw.bezier(P(x, y), P(x + w, y + 22), P(x + w * 0.25, y - 32), P(x + w * 0.75, y - 32), stroke: 2.2pt + ink)
  draw.bezier(P(x, y), P(x + w, y + 22), P(x + w * 0.25, y + 54), P(x + w * 0.75, y + 54), stroke: 2.2pt + ink)
}
// 结构在页面上的锚点（与 DNA 波浪连接）
#let dnaAnchor(x, y) = {
  draw.circle(P(x, y - 2), radius: 1.2pt, fill: ink, stroke: none)
}

#context canvas(length: L * 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a：胞嘧啶 → 尿嘧啶 =================
  t(75, 92, "a", size: 7.7pt, weight: "bold")
  t(335, 98, "磺化", size: 7.3pt)
  t(735, 86, "水解", size: 7.3pt)
  t(735, 116, "脱氨", size: 7.3pt)
  t(1115, 98, "碱处理", size: 7.3pt)
  t(1115, 128, "脱磺酸", size: 7.3pt)

  // 1) 胞嘧啶
  smiles-cetz("Nc1ccn({})c(=O)n1", origin: P(175, 220), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(115, 368)
  t(180, 430, "胞嘧啶", size: 7.3pt)

  // 可逆：胞嘧啶 ⇌ 胞嘧啶亚硫酸盐
  draw.line(P(315, 198), P(522, 198), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.line(P(520, 222), P(313, 222), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  t(420, 185, "HSO", size: 6.9pt)
  t(456, 178, "3", size: 4.3pt)
  t(468, 166, "−", size: 4.3pt)
  t(420, 250, "OH", size: 6.9pt)
  t(455, 258, "−", size: 4.7pt)

  // 2) 胞嘧啶亚硫酸盐
  smiles-cetz("NC1=NC(=O)N({})C(S(=O)(=O)[O-])C1", origin: P(620, 220), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(575, 368)
  t(620, 430, "胞嘧啶", size: 7.3pt)
  t(620, 460, "亚硫酸盐", size: 7.3pt)

  // 水解脱氨
  draw.bezier(P(665, 215), P(775, 210), P(720, 190), P(750, 190), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  t(730, 158, "H", size: 6.9pt)
  t(750, 176, "2", size: 4.3pt)
  t(764, 162, "O", size: 6.9pt)
  t(800, 150, "NH", size: 6.9pt)
  t(832, 140, "4", size: 4.3pt)
  t(844, 130, "+", size: 4.3pt)

  // 3) 尿嘧啶亚硫酸盐
  smiles-cetz("O=C1NC(=O)N({})C(S(=O)(=O)[O-])C1", origin: P(900, 220), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(830, 368)
  t(875, 430, "尿嘧啶", size: 7.3pt)
  t(875, 460, "亚硫酸盐", size: 7.3pt)

  // 碱处理去磺酸
  draw.line(P(1002, 198), P(1100, 198), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  draw.line(P(1098, 222), P(1000, 222), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  t(1050, 185, "OH", size: 7.3pt)
  t(1088, 176, "−", size: 4.7pt)
  t(1055, 250, "HSO", size: 6.9pt)
  t(1090, 243, "3", size: 4.3pt)
  t(1102, 232, "−", size: 4.3pt)

  // 4) 尿嘧啶
  smiles-cetz("O=c1ccn({})c(=O)[nH]1", origin: P(1240, 220), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(1180, 368)
  t(1245, 430, "尿嘧啶", size: 7.3pt)

  // ================= 面板 b：5mC 不转化 =================
  t(75, 520, "b", size: 7.7pt, weight: "bold")
  // 5-甲基胞嘧啶
  smiles-cetz("Nc1c(C)cn({})c(=O)n1", origin: P(175, 640), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(112, 735)
  t(180, 800, "5mC", size: 7.3pt, weight: "bold")
  // 反应箭头 + 红叉（条件不允许）
  draw.line(P(330, 625), P(400, 625), stroke: (paint: ink, thickness: 1.4pt), mark: (end: "stealth", scale: 0.9, fill: ink))
  let xm = 368 * u / L
  let ym = -625 * u / L
  draw.line((xm - 14 * u / L, ym - 14 * u / L), (xm + 14 * u / L, ym + 14 * u / L), stroke: 2.4pt + rgb("#e02020"))
  draw.line((xm - 14 * u / L, ym + 14 * u / L), (xm + 14 * u / L, ym - 14 * u / L), stroke: 2.4pt + rgb("#e02020"))
  // 胸苷（thymidine）
  smiles-cetz("Cc1cn({})c(=O)[nH]c1=O", origin: P(500, 640), color: false, font-size: 1.5pt, bond-stroke: 0.7pt, rotation: 0deg)
  dna(438, 735)
  t(505, 800, "胸苷", size: 7.3pt)
  // 说明文字
  t(720, 610, "反应条件不允许", size: 7.3pt, anchor: "west")
  t(720, 650, "5mC 转化为 T", size: 7.3pt, anchor: "west")
})
