// =====================================================================
// 图 11.26 —— 放射增敏（PARP 抑制剂等）的作用方式（Mode of Action）
// 与优势（Advantages）：
// 中央为肿瘤细胞团（受 Radiation 与 PARPi 作用，周围紫色三角为药物），
// 外圈紫色上行箭头与黑色下行弧形箭头表示作用环；
// 左侧 4 条优势（紫色底白字）；右侧 5 个机制框（浅紫外框）。
// 原图：fig_11.26.png（933×533 px）
// 纯 CeTZ：细胞团/箭头/闪电/文字框全部矢量绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 533
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 7.6pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let purple = rgb("#6a3a8a")
#let lpurple = rgb("#e6dcf0")
#let red = rgb("#c03030")
#let tri = rgb("#9a6ab8")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th))
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 紫色实心文字框
#let pbox(x1, y1, x2, y2, rows) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#7a3a9a"), stroke: none)
  let n = rows.len()
  for i in range(n) {
    T((x1 + x2) / 2, (y1 + y2) / 2 + (i - (n - 1) / 2) * 18, rows.at(i), size: 8pt, fill: white, weight: "bold")
  }
}
// 浅紫外框文字
#let mbox(x1, y1, x2, y2, rows, w: "bold") = {
  draw.rect(P(x1, y1), P(x2, y2), fill: lpurple, stroke: (paint: rgb("#a88ec0"), thickness: 1.2pt))
  let n = rows.len()
  for i in range(n) {
    T((x1 + x2) / 2, (y1 + y2) / 2 + (i - (n - 1) / 2) * 18, rows.at(i), size: 8.4pt, weight: w)
  }
}
// 红色小闪电（指向细胞）
#let rbolt(x, y, dx, dy) = {
  let nx = -dy
  let ny = dx
  fpg(P(x, y), P(x + dx * 0.45 + nx * 0.18, y + dy * 0.45 + ny * 0.18), P(x + dx * 0.55 - nx * 0.10, y + dy * 0.55 - ny * 0.10), P(x + dx, y + dy), P(x + dx * 0.45 - nx * 0.18, y + dy * 0.45 - ny * 0.18), P(x + dx * 0.55 + nx * 0.10, y + dy * 0.55 + ny * 0.10), fill: rgb("#c03030"))
}
// 紫色小三角（药物分子）
#let ptri(x, y, ang: 0deg, s: 8) = {
  fpg(P(x + s * calc.cos(ang), y - s * calc.sin(ang)), P(x + s * calc.cos(ang + 130deg), y - s * calc.sin(ang + 130deg)), P(x + s * calc.cos(ang + 230deg), y - s * calc.sin(ang + 230deg)), fill: tri, stroke: rgb("#5a2a7a"), th: 0.8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：Mode of Action 渐变框 =================
  draw.rect(P(545, 20), P(795, 56), fill: rgb("#b8d0ec"), stroke: none)
  draw.rect(P(555, 20), P(785, 56), fill: rgb("#7a9ac8"), stroke: none)
  draw.rect(P(575, 20), P(765, 56), fill: rgb("#3a5a9a"), stroke: none)
  T(670, 38, [作用方式], size: 10.5pt, weight: "bold")

  // ================= 大弧箭头（先画，位于细胞下层） =================
  // 紫色上行粗箭头：从 (395,315) 经左侧上行到 (460,88)
  let pa = ()
  for i in range(0, 31) {
    let t = i / 30
    let a = (250 + t * 100) * 1deg
    let x = 545 + 130 * calc.cos(a)
    let y = 255 - 160 * calc.sin(a)
    pa.push((x, y))
  }
  for i in range(0, 30) {
    draw.line(P(pa.at(i).at(0), pa.at(i).at(1)), P(pa.at(i + 1).at(0), pa.at(i + 1).at(1)), stroke: (paint: purple, thickness: 5pt))
  }
  // 紫色大箭头头部（在 pa 末端，朝右上）
  let tipx = pa.at(30).at(0)
  let tipy = pa.at(30).at(1)
  let bx = pa.at(26).at(0)
  let by = pa.at(26).at(1)
  let ddx = tipx - bx
  let ddy = tipy - by
  let dl = calc.sqrt(ddx * ddx + ddy * ddy)
  let ux = ddx / dl
  let uy = ddy / dl
  fpg(P(tipx + ux * 14, tipy + uy * 14), P(tipx - ux * 6 - uy * 20, tipy - uy * 6 + ux * 20), P(tipx - ux * 6 + uy * 20, tipy - uy * 6 - ux * 20), fill: purple)
  // 黑色下行弧箭头：从 (490,92) 经右侧下行到 (700,430)
  let ba = ()
  for i in range(0, 31) {
    let t = i / 30
    let a = (80 - t * 100) * 1deg
    let x = 590 + 150 * calc.cos(a)
    let y = 255 - 175 * calc.sin(a)
    ba.push((x, y))
  }
  for i in range(0, 30) {
    draw.line(P(ba.at(i).at(0), ba.at(i).at(1)), P(ba.at(i + 1).at(0), ba.at(i + 1).at(1)), stroke: (paint: rgb("#3a3a4a"), thickness: 4.5pt))
  }
  let tx = ba.at(30).at(0)
  let ty = ba.at(30).at(1)
  let bx2 = ba.at(25).at(0)
  let by2 = ba.at(25).at(1)
  let ddx2 = tx - bx2
  let ddy2 = ty - by2
  let dl2 = calc.sqrt(ddx2 * ddx2 + ddy2 * ddy2)
  let ux2 = ddx2 / dl2
  let uy2 = ddy2 / dl2
  fpg(P(tx + ux2 * 14, ty + uy2 * 14), P(tx - ux2 * 6 - uy2 * 20, ty - uy2 * 6 + ux2 * 20), P(tx - ux2 * 6 + uy2 * 20, ty - uy2 * 6 - ux2 * 20), fill: rgb("#3a3a4a"))

  // ================= 中央：肿瘤细胞团 =================
  // 细胞（浅蓝灰椭圆 + 深蓝核）
  let cells = ((500, 232, -20deg), (545, 222, 10deg), (590, 232, 25deg), (610, 268, 10deg), (595, 305, -20deg), (555, 322, 5deg), (505, 315, 15deg), (475, 280, -15deg), (520, 270, 0deg), (570, 270, 5deg))
  for (cx, cy, ang) in cells {
    let rx = 38
    let ry = 26
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    let pts = ()
    for i in range(24) {
      let a = i / 24 * 2 * calc.pi
      let ex = rx * calc.cos(a)
      let ey = ry * calc.sin(a)
      pts.push(P(cx + ex * ca - ey * sa, cy + ex * sa + ey * ca))
    }
    draw.line(..pts, close: true, fill: rgb("#dce8f4"), stroke: rgb("#8aa0b8"), th: 1.4pt)
    ell(cx, cy, 19, 14, fill: rgb("#4a6a9a"))
  }
  // 紫色三角（药物分布）
  for (x, y, a) in ((475, 245, 20deg), (530, 210, 0deg), (585, 205, 40deg), (630, 250, 20deg), (640, 300, -30deg), (615, 340, 10deg), (560, 355, 0deg), (505, 350, 60deg), (460, 305, -20deg), (455, 265, 30deg), (470, 330, 0deg), (660, 275, 40deg)) {
    ptri(x, y, ang: a)
  }
  // Radiation 标签与两个红色闪电
  T(530, 140, [辐射], size: 9pt, weight: "bold")
  rbolt(446, 108, 14, 40)
  rbolt(576, 110, 8, 42)
  // PARPi 标签与红色闪电、紫色三角
  T(430, 330, [PARPi], size: 9pt, weight: "bold")
  rbolt(372, 288, 36, 16)
  ptri(465, 330, ang: 20deg, s: 9)
  // Tumor cells
  T(530, 392, [肿瘤细胞], size: 9pt, weight: "bold")

  // ================= 左侧：优势（紫色底白字） =================
  pbox(175, 45, 380, 76, ([低毒性分子],))
  pbox(15, 140, 235, 192, ([在缺氧细胞中], [产生合成致死]))
  pbox(40, 250, 220, 302, ([保护正常组织],))
  pbox(95, 368, 285, 420, ([复制依赖性], [放射增敏]))
  // Advantages 灰渐变框
  draw.rect(P(248, 450), P(425, 490), fill: rgb("#d8d8d8"), stroke: none)
  draw.rect(P(268, 450), P(405, 490), fill: rgb("#b0b0b0"), stroke: (paint: rgb("#3a3a3a"), thickness: 1.4pt))
  T(337, 470, [优势], size: 10.5pt, weight: "bold")

  // ================= 右侧：机制框（浅紫） =================
  mbox(705, 100, 845, 146, ([抑制], [DNA 修复]))
  mbox(745, 195, 885, 228, ([G2/M 期阻滞],))
  mbox(745, 285, 862, 337, ([抑制染色质], [重塑]))
  mbox(705, 400, 845, 435, ([降低缺氧],))
  mbox(720, 490, 885, 525, ([血管舒张效应],))
})
