// 图 15.8 cDNA 文库构建（转化大肠杆菌）
#import "_kit.typ": *

#fig(734, 633, (u, P) => {
  let fs(n) = fpt(n, u) * 0.3846
  let grn = rgb(0, 150, 30)
  let red = rgb(220, 20, 20)
  txt(P(367, 40), "构建cDNA文库", size: fs(48), weight: "bold")
  // 左上：试管（E. coli）
  rect(P(62, 95), P(132, 160), fill: white, color: black, lw: 1.5pt)
  let q = ()
  for k in range(0, 19) {
    let a = k * 10deg
    q.push(P(97 + 35 * calc.cos(a), 215 + 38 * calc.sin(a)))
  }
  q.push(P(132, 160)); q.push(P(62, 160))
  draw.line(..q, close: true, fill: rgb(250, 245, 140), color: black, lw: 1.5pt)
  rect(P(62, 160), P(132, 215), fill: rgb(250, 245, 140), color: rgb(250, 245, 140), lw: 0.1pt)
  seg(P(62, 160), P(62, 215), lw: 1.5pt, color: black)
  seg(P(132, 160), P(132, 215), lw: 1.5pt, color: black)
  txt(P(87, 268), "大肠杆菌", size: fs(40), weight: "bold", style: "italic")
  // 右上：重组质粒群
  let ring(x, y, r, g0, g1) = {
    arc(P(x, y), r, r, g1 + 15, g0 + 345, lw: 4pt, color: black)
    arc_col(P(x, y), r, r, g0, g1, grn, lw: 5pt)
    arc_col(P(x, y), r, r, g0 - 14, g0, red, lw: 5pt)
    arc_col(P(x, y), r, r, g1, g1 + 14, red, lw: 5pt)
  }
  ring(445, 135, 35, 250, 300)
  ring(560, 110, 35, 240, 290)
  ring(505, 170, 35, 230, 280)
  ring(430, 210, 35, 250, 300)
  ring(575, 195, 35, 235, 285)
  ring(500, 250, 35, 245, 295)
  // 两条汇合曲线 + 箭头
  bez((P(140, 160), P(220, 165), P(265, 220), P(270, 300)), lw: 4.5pt, color: black)
  bez((P(385, 165), P(330, 185), P(285, 240), P(272, 310)), lw: 4.5pt, color: black)
  seg(P(270, 300), P(270, 365), lw: 4.5pt, color: black)
  poly((P(270, 395), P(252, 360), P(288, 360)), close: true, fill: black, color: black, lw: 0.5pt)
  // 转化说明（蓝色斜体）
  txt(P(520, 300), "转化", size: fs(44), weight: "bold", fill: rgb(20, 60, 210), style: "italic")
  txt(P(520, 345), "（每个细胞一个质粒）", size: fs(42), weight: "bold", style: "italic")
  // 下方试管（文库）
  rect(P(238, 410), P(308, 475), fill: white, color: black, lw: 1.5pt)
  let q2 = ()
  for k in range(0, 19) {
    let a = k * 10deg
    q2.push(P(273 + 35 * calc.cos(a), 525 + 36 * calc.sin(a)))
  }
  q2.push(P(308, 475)); q2.push(P(238, 475))
  draw.line(..q2, close: true, fill: rgb(250, 245, 140), color: black, lw: 1.5pt)
  rect(P(238, 475), P(308, 525), fill: rgb(250, 245, 140), color: rgb(250, 245, 140), lw: 0.1pt)
  seg(P(238, 475), P(238, 525), lw: 1.5pt, color: black)
  seg(P(308, 475), P(308, 525), lw: 1.5pt, color: black)
  // 底部文字
  txt(P(215, 595), "cDNA文库", size: fs(42), weight: "bold", fill: rgb(20, 60, 210), style: "italic")
  txt(P(460, 595), "重组", size: fs(42), weight: "bold")
  txt(P(367, 645), "质粒（存在一定冗余）", size: fs(40), weight: "bold")
})
