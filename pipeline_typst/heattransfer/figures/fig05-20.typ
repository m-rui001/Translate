// 图 5.20 两等温墙之间的二维热流（热流网格与 δQ 微元）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.22cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1642
#let ph = 900
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 两等温墙：左墙与右墙（略弯曲的竖直粗线）
  let wallL(y) = 700 + 0.00085 * (y - 180) * (y - 180) - 60 * (y - 180) / 690
  let wallR(y) = 1300 - 0.00055 * (y - 60) * (y - 60) + 25 * (y - 60) / 740
  // 左右墙
  let wl = ()
  let wr = ()
  for i in range(0, 41) {
    let y = 180 + 700 * i / 40.0
    wl = wl + (P(wallL(y), y),)
    let yy = 55 + 760 * i / 40.0
    wr = wr + (P(wallR(yy), yy),)
  }
  draw.line(..wl, stroke: 4.0pt)
  draw.line(..wr, stroke: 4.0pt)
  // 等温线（自上而下共 6 条），用插值形成弯曲的横向曲线
  for row in range(0, 6) {
    let s = row / 5.0
    // 横向曲线在左墙上的 y 与右墙上的 y
    let yl = 260 + 470 * s
    let yr = 240 + 500 * s
    let pts = ()
    for i in range(0, 31) {
      let t = i / 30.0
      let y = yl + (yr - yl) * t - 28 * calc.sin(calc.pi * t)
      let x = wallL(yl) + (wallR(yr) - wallL(yl)) * t
      pts = pts + (P(x, y),)
    }
    draw.line(..pts, stroke: 1.5pt)
  }
  // 热流线（纵向共 4 条内部线，连同两墙形成 5 条流管）
  for col in range(1, 5) {
    let tcol = col / 5.0
    let pts = ()
    for i in range(0, 31) {
      let y = 230 + 510 * i / 30.0
      let x = wallL(y) + (wallR(y + 30) - wallL(y)) * tcol + 18 * tcol * calc.sin(calc.pi * i / 30.0)
      pts = pts + (P(x, y),)
    }
    draw.line(..pts, stroke: 1.5pt)
  }
  // 四个 δQ 箭头（左侧流入热流管）
  for k in range(0, 4) {
    let y = 380 + k * 70
    arrow((590, y), (690, y - 4), stroke: 1.2pt)
    L(545, y + 2, $delta Q$, size: 12pt)
  }
  // δn、δs 微元尺寸标注（中部网格单元）
  let cxp = 876.0
  let cyp = 430.0
  draw.line(P(cxp - 120, cyp), P(cxp + 120, cyp), stroke: 0.9pt)
  arrow((cxp - 120, cyp), (cxp - 70, cyp), stroke: 1.0pt)
  arrow((cxp + 20, cyp), (cxp - 20, cyp), stroke: 1.0pt)
  L(cxp - 35, cyp - 28, $delta n$, size: 12pt)
  draw.line(P(cxp + 90, cyp - 90), P(cxp + 90, cyp + 90), stroke: 0.9pt)
  arrow((cxp + 90, cyp - 30), (cxp + 90, cyp + 20), stroke: 1.0pt)
  L(cxp + 125, cyp + 10, $delta s$, size: 12pt)
  // 顶部 T1−δT 等温线节点标注
  let topNodes = ((718, 245), (838, 215), (960, 195))
  let topLabs = ((755, 120, $T_1 - delta T$), (905, 135, $T_1 - 2 delta T$), (1090, 165, $T_1 - 3 delta T$))
  for i in range(0, 3) {
    let n = topNodes.at(i)
    draw.circle(P(n.at(0), n.at(1)), radius: 6 * u, fill: black, stroke: none)
    let lab = topLabs.at(i)
    L(lab.at(0), lab.at(1), lab.at(2), size: 12pt)
    draw.line(P(n.at(0), n.at(1)), P(n.at(0) + 20, n.at(1) - 46), stroke: 1.0pt)
    draw.line(P(n.at(0) + 20, n.at(1) - 46), P(lab.at(0) - 70, lab.at(1) + 10), stroke: 1.0pt)
  }
  // 墙温节点 T1、T2
  draw.circle(P(wallL(790), 790), radius: 6 * u, fill: black, stroke: none)
  L(640, 845, $T_1$, size: 12pt)
  draw.line(P(668, 835), P(wallL(790) - 8, 795), stroke: 1.0pt)
  draw.circle(P(wallR(650), 650), radius: 6 * u, fill: black, stroke: none)
  L(1180, 690, $T_2$, size: 12pt)
  draw.line(P(1155, 682), P(wallR(650) + 10, 656), stroke: 1.0pt)
  // 右侧公式
  L(1420, 340, $Delta T equiv T_1 - T_2$, size: 12pt)
  L(1420, 545, $I = (Delta T) \/ (delta T)$, size: 13pt)
})
