// 图 17.4 动物细胞的渗透作用（低渗、等渗、高渗）
#import "_kit.typ": *

// 烧杯（圆柱）
#let beaker(P, cx, ytop, ybot, halfw, fill) = {
  // 杯身
  rect(P(cx - halfw, ytop + 20), P(cx + halfw, ybot), fill: fill, color: black, lw: 1.5pt)
  // 杯口椭圆
  oval(P(cx, ytop), halfw, 22, fill: white, color: black, lw: 1.5pt)
  // 液面椭圆
  oval(P(cx, ytop + 55), halfw - 8, 20, fill: rgb(235, 235, 235), color: rgb(80, 80, 80), lw: 1.2pt)
  // 两侧竖直轮廓
  seg(P(cx - halfw, ytop), P(cx - halfw, ybot), lw: 1.5pt, color: black)
  seg(P(cx + halfw, ytop), P(cx + halfw, ybot), lw: 1.5pt, color: black)
  // 杯底椭圆
  arc(P(cx, ybot), halfw, 18, 0, 180, lw: 1.5pt, color: black)
}

// 细胞（不规则黑团）
#let cell(P, pts, fill) = {
  poly(pts.map(t => P(t.at(0), t.at(1))), close: true, fill: fill, color: black, lw: 1.5pt)
}

#fig(1124, 685, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5534
  txt(P(562, 40), "渗透（水的扩散）", size: fs(54), weight: "bold")
  txt(P(562, 100), "穿过动物细胞的膜", size: fs(54), weight: "bold")
  txt(P(562, 160), "相对于细胞，这些溶液是：", size: fs(40), weight: "bold")
  // 三个烧杯
  beaker(P, 180, 185, 565, 155, rgb(245, 245, 245))
  beaker(P, 562, 185, 565, 155, rgb(225, 225, 225))
  beaker(P, 940, 185, 565, 155, rgb(195, 195, 195))
  // 左杯：水分子点 + 膨大细胞
  for k in range(140) {
    let x = 35 + calc.rem(k * 71.3, 290.0)
    let y = 270 + calc.rem(k * 43.7, 285.0)
    if y < 545 { circ(P(x, y), 2.2, fill: rgb(140, 140, 140)) }
  }
  // 膨大细胞（近圆形黑团，顶部有小突起）
  let big = ((160, 300), (205, 290), (255, 305), (290, 345), (305, 400), (305, 455), (290, 500), (250, 525), (195, 525), (150, 505), (120, 465), (115, 410), (125, 350))
  cell(P, big, rgb(25, 25, 25))
  // 细胞内部灰色团
  oval(P(200, 350), 55, 30, fill: rgb(170, 170, 170), color: rgb(120, 120, 120), lw: 1pt)
  txt(P(180, 612), "低渗的", size: fs(42), weight: "bold", fill: rgb(20, 30, 220), style: "italic")
  txt(P(180, 658), "细胞吸收H₂O", size: fs(40), weight: "bold")
  // 中杯：水点 + 正常细胞
  for k in range(120) {
    let x = 420 + calc.rem(k * 67.3, 285.0)
    let y = 275 + calc.rem(k * 41.7, 280.0)
    if y < 545 { circ(P(x, y), 2.2, fill: rgb(140, 140, 140)) }
  }
  let norm = ((515, 365), (565, 350), (620, 370), (650, 410), (645, 455), (620, 490), (580, 510), (535, 505), (505, 470), (495, 425), (498, 390))
  cell(P, norm, rgb(25, 25, 25))
  txt(P(562, 612), "等渗的", size: fs(42), weight: "bold", fill: rgb(20, 30, 220), style: "italic")
  txt(P(562, 658), "无净变化", size: fs(40), weight: "bold")
  // 右杯：均匀灰色 + 皱缩细胞
  let shr = ((930, 390), (955, 410), (945, 425), (975, 445), (962, 462), (980, 475), (962, 488), (952, 512), (942, 485), (922, 470), (935, 450), (915, 435), (930, 420))
  cell(P, shr, rgb(20, 20, 20))
  txt(P(940, 612), "高渗性", size: fs(42), weight: "bold", fill: rgb(20, 30, 220), style: "italic")
  txt(P(940, 658), "细胞失去H₂O", size: fs(40), weight: "bold")
})
