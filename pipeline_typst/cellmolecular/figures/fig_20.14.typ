// 图 20.14 早期细胞区室候选：蛋白微球、凝聚层、脂质体
#import "_kit.typ": *

// 含球体的圆形（微球示意）
#let vesicle(P, cx, cy, r, n) = {
  circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 1.5pt))
  for k in range(n) {
    let a = (k * 360 / n) * 1deg
    let x = cx + r * 0.82 * calc.cos(a)
    let y = cy + r * 0.82 * calc.sin(a)
    circ(P(x, y), 7, fill: white, stroke: (paint: rgb(120, 120, 120), thickness: 1pt))
  }
}

#fig(1116, 945, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6298
  let blue = rgb(20, 40, 220)
  let red = rgb(210, 20, 20)
  let grn = rgb(30, 130, 40)
  txtl(P(558, 18), (
    "早期区室候选",
    "（事物的一般粘性）",
  ), size: fs(56), lh: 1.05, weight: "bold")
  // ===== A. 蛋白微球 =====
  txt(P(60, 250), "A.", size: fs(50), weight: "bold", fill: blue, anchor: "left")
  txt(P(120, 250), "类蛋白微球", size: fs(50), weight: "bold", fill: blue, anchor: "left")
  // 电镜图（灰微球）
  rect(P(620, 130), P(880, 330), fill: rgb(200, 200, 200), color: rgb(120, 120, 120), lw: 1pt)
  for k in range(300) {
    let x = 625 + calc.rem(k * 43.7, 250.0)
    let y = 135 + calc.rem(k * 27.3, 190.0)
    circ(P(x, y), 2.5, fill: rgb(140, 140, 140))
  }
  // 三个凹陷圆球（双层环）
  let sp(x, y, r, dent) = {
    circ(P(x, y), r, fill: rgb(225, 225, 225), stroke: (paint: rgb(70, 70, 70), thickness: 4pt))
    circ(P(x, y), r * 0.72, fill: rgb(180, 180, 180), stroke: (paint: rgb(90, 90, 90), thickness: 2pt))
    circ(P(x + dent * r * 0.3, y + r * 0.1), r * 0.3, fill: rgb(150, 150, 150), stroke: (paint: rgb(80, 80, 80), thickness: 2pt))
  }
  sp(670, 220, 42, 1)
  sp(770, 180, 38, -1)
  sp(810, 260, 42, 1)
  sp(700, 290, 36, -1)
  // 反应箭头
  let rxn(x0, y0, x1, y1, lab1, lab2) = {
    arrow(P(x0, y0), P(x1, y1), lw: 4pt, color: black, head: 14)
    txt(P((x0 + x1) / 2, y0 - 30), lab1, size: fs(34), weight: "bold")
    if lab2 != none {
      txt(P((x0 + x1) / 2, y0 - 62), lab2, size: fs(34), weight: "bold")
    }
  }
  // A 的反应式
  txt(P(110, 430), "氨基酸", size: fs(40), weight: "bold")
  arrow(P(235, 410), P(330, 410), lw: 4pt, color: black, head: 14)
  txt(P(280, 385), "热量", size: fs(34), weight: "bold")
  txt(P(430, 430), "类蛋白", size: fs(40), weight: "bold")
  arrow(P(530, 410), P(625, 410), lw: 4pt, color: black, head: 14)
  txt(P(578, 385), "水", size: fs(34), weight: "bold")
  txtl(P(690, 390), ("类蛋白", "微球"), size: fs(38), lh: 1.05, weight: "bold")
  // ===== B. 凝聚层 =====
  txt(P(60, 520), "B.", size: fs(50), weight: "bold", fill: red, anchor: "left")
  txt(P(120, 520), "凝聚层", size: fs(50), weight: "bold", fill: red, anchor: "left")
  // 电镜图（许多小圆滴）
  rect(P(620, 500), P(880, 730), fill: rgb(195, 195, 195), color: rgb(120, 120, 120), lw: 1pt)
  for k in range(26) {
    let x = 630 + calc.rem(k * 37.3, 240.0)
    let y = 510 + calc.rem(k * 43.1, 205.0)
    let r = 8 + calc.rem(k * 7.1, 14.0)
    circ(P(x, y), r, fill: rgb(215, 215, 215), stroke: (paint: rgb(100, 100, 100), thickness: 1.5pt))
  }
  // 比例尺
  seg(P(800, 715), P(860, 715), lw: 3pt, color: white)
  txt(P(825, 735), "10 μm", size: fs(16), weight: "bold", fill: white)
  // 反应式
  txt(P(75, 715), "混合聚合物+水", size: fs(40), weight: "bold")
  arrow(P(405, 690), P(540, 690), lw: 4pt, color: black, head: 14)
  txt(P(470, 665), "搅动", size: fs(34), weight: "bold")
  txt(P(650, 700), "凝聚层", size: fs(40), weight: "bold")
  // ===== C. 脂质体 =====
  txt(P(60, 830), "C.", size: fs(50), weight: "bold", fill: grn, anchor: "left")
  txt(P(120, 830), "脂质体", size: fs(50), weight: "bold", fill: grn, anchor: "left")
  // 胶束（小圆球 + 黄色尾巴朝内）
  let micelle(x, y, r) = {
    circ(P(x, y), r, fill: white, stroke: (paint: rgb(80, 80, 80), thickness: 1.5pt))
    for k in range(18) {
      let a = (k * 20) * 1deg
      circ(P(x + r * 0.8 * calc.cos(a), y + r * 0.8 * calc.sin(a)), 6, fill: white, stroke: (paint: rgb(110, 110, 110), thickness: 1pt))
      seg(P(x + r * 0.62 * calc.cos(a), y + r * 0.62 * calc.sin(a)), P(x + r * 0.35 * calc.cos(a), y + r * 0.35 * calc.sin(a)), lw: 2pt, color: rgb(200, 160, 30))
    }
    txt(P(x, y), "胶束", size: fs(24), weight: "bold")
  }
  micelle(690, 830, 70)
  // 脂质体（大球 + 双分子层）
  let lipo(x, y, r) = {
    circ(P(x, y), r, fill: white, stroke: (paint: rgb(90, 90, 90), thickness: 1.5pt))
    for k in range(26) {
      let a = (k * 360 / 26) * 1deg
      circ(P(x + r * 0.88 * calc.cos(a), y + r * 0.88 * calc.sin(a)), 8, fill: white, stroke: (paint: rgb(110, 110, 110), thickness: 1pt))
      circ(P(x + r * 0.62 * calc.cos(a), y + r * 0.62 * calc.sin(a)), 8, fill: white, stroke: (paint: rgb(110, 110, 110), thickness: 1pt))
      seg(P(x + r * 0.78 * calc.cos(a), y + r * 0.78 * calc.sin(a)), P(x + r * 0.66 * calc.cos(a), y + r * 0.66 * calc.sin(a)), lw: 2pt, color: rgb(210, 170, 30))
      seg(P(x + r * 0.82 * calc.cos(a), y + r * 0.82 * calc.sin(a)), P(x + r * 0.7 * calc.cos(a), y + r * 0.7 * calc.sin(a)), lw: 2pt, color: rgb(210, 170, 30))
    }
    txt(P(x, y), "脂质体", size: fs(30), weight: "bold")
  }
  lipo(970, 830, 85)
  // 反应式
  txt(P(55, 900), "磷脂+水", size: fs(38), weight: "bold")
  arrow(P(330, 875), P(500, 875), lw: 4pt, color: black, head: 14)
  txt(P(415, 850), "搅动", size: fs(32), weight: "bold")
  arrow(P(760, 875), P(890, 875), lw: 4pt, color: black, head: 14)
  txt(P(810, 835), "更多", size: fs(32), weight: "bold")
  txt(P(810, 862), "搅动", size: fs(32), weight: "bold")
})
