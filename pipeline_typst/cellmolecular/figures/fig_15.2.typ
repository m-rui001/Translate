// 图 15.2 oligo(dT) 纤维素柱纯化 mRNA
#import "_kit.typ": *

#fig(1029, 634, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5960
  // 原图右侧黑色边条
  rect(P(985, 0), P(1029, 634), fill: rgb(0, 0, 0), color: rgb(0, 0, 0), lw: 0.1pt)
  txt(P(356, 42), "分离mRNA", size: fs(46), weight: "bold")
  // 左上文字
  txt(P(230, 110), "总网织红细胞", size: fs(34), weight: "bold")
  txt(P(230, 152), "RNA", size: fs(34), weight: "bold")
  // 弯曲箭头指向柱
  let pts = (P(430, 88), P(455, 110), P(475, 145), P(482, 170))
  bez(pts, lw: 1.5pt, color: black)
  arrow(P(478, 162), P(480, 178), lw: 1.5pt, color: black, head: 9)
  // 柱子
  rect(P(438, 128), P(512, 200), fill: none, color: black, lw: 1.2pt)
  rect(P(438, 200), P(512, 285), fill: rgb(160, 160, 160), color: black, lw: 1.2pt)
  rect(P(438, 285), P(512, 315), fill: none, color: black, lw: 1.2pt)
  rect(P(465, 315), P(487, 348), fill: rgb(160, 160, 160), color: black, lw: 1.2pt)
  // 右上文字
  txt(P(710, 105), "寡聚d(T)微珠。", size: fs(34), weight: "bold")
  // [TTTTTTTTT-球]
  txt(P(600, 185), "[", size: fs(36), weight: "bold")
  txt(P(606, 185), "TTTTTTTTT-", size: fs(30), weight: "bold", anchor: "left")
  circ(P(845, 185), 26, fill: rgb(165, 165, 165), stroke: (paint: black, thickness: 1pt))
  txt(P(872, 185), "]", size: fs(36), weight: "bold")
  arrow(P(690, 225), P(535, 205), lw: 1.5pt, color: black, head: 10)
  txt(P(720, 265), "结合多聚腺苷酸 (poly(A)) RNA", size: fs(32), weight: "bold")
  txt(P(720, 305), "（即mRNA）", size: fs(32), weight: "bold")
  // 下方收集管
  rect(P(438, 415), P(512, 500), fill: none, color: black, lw: 1.2pt)
  // 管底（半椭圆灰色）
  let q = ()
  for k in range(0, 19) {
    let a = k * 10deg
    q.push(P(475 + 37 * calc.cos(a), 500 + 30 * calc.sin(a)))
  }
  draw.line(..q, stroke: (paint: black, thickness: 1.2pt))
  let q2 = ()
  for k in range(0, 19) {
    let a = k * 10deg
    q2.push(P(475 + 37 * calc.cos(a), 500 + 30 * calc.sin(a)))
  }
  q2.push(P(512, 505)); q2.push(P(438, 505))
  draw.line(..q2, close: true, fill: rgb(160, 160, 160), stroke: (paint: black, thickness: 1.2pt))
  // 底部文字
  txt(P(360, 605), "rRNA、tRNA、非聚(A) mRNA……", size: fs(36), weight: "bold")
  txt(P(360, 650), "作为废弃物丢弃", size: fs(36), weight: "bold")
})

