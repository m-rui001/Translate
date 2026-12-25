// 图 2.4 非极性共价键：H2 与甲烷
#import "_kit.typ": *

// 灰色原子球（径向近似）
#let atom(P, cx, cy, r, label, dark: false) = {
  if dark {
    circ(P(cx, cy), r, fill: black)
    txt(P(cx, cy), label, size: r * 1.0pt, weight: "bold", fill: white)
  } else {
    circ(P(cx, cy), r, fill: rgb(170, 170, 170), stroke: (paint: rgb(120, 120, 120), thickness: 1pt))
    txt(P(cx, cy), label, size: r * 1.0pt, weight: "bold", fill: white)
  }
}

// 共价键 + 电子对（两个小灰球）
#let bond_e(P, x1, y1, x2, y2) = {
  seg(P(x1, y1), P(x2, y2), lw: 9pt, color: rgb(170, 170, 170))
  let mx = (x1 + x2) / 2; let my = (y1 + y2) / 2
  let dx = x2 - x1; let dy = y2 - y1
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len; let uy = dy / len
  let nx = -uy; let ny = ux
  circ(P(mx + nx * 8, my + ny * 8), 7, fill: rgb(130, 130, 130))
  circ(P(mx - nx * 8, my - ny * 8), 7, fill: rgb(130, 130, 130))
}

#fig(1137, 580, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3998
  let blue = rgb(20, 40, 220)
  txtl(P(568, 15), ("非极性共价键形成时", "原子平等地共享价电子："), size: fs(54), lh: 1.06, weight: "bold")
  txt(P(130, 15), "非极性", size: fs(54), weight: "bold", fill: blue)
  // H2
  bond_e(P, 155, 360, 315, 360)
  atom(P, 125, 360, 42, "H")
  atom(P, 345, 360, 42, "H")
  txt(P(235, 445), "H₂", size: fs(52), weight: "bold")
  txt(P(235, 505), "（氢气）", size: fs(52), weight: "bold")
  // 甲烷
  // 四个键（连向四个 H）
  let cx = 700; let cy = 380
  let hs = ((700, 205), (540, 390), (590, 465), (860, 465))
  for (x, y) in hs { bond_e(P, cx, cy, x, y) }
  atom(P, cx, cy, 78, "C", dark: true)
  for (x, y) in hs { atom(P, x, y, 42, "H") }
  txt(P(885, 355), "CH₄", size: fs(56), weight: "bold", anchor: "left")
  txt(P(885, 415), "（甲烷）", size: fs(54), weight: "bold", anchor: "left")
})
