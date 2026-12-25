// 图 19.14 正常细胞与凋亡细胞的电镜照片及示意图（示意近似）
#import "_kit.typ": *

// 电镜面板：灰背景 + 若干深色细胞团
#let emp(P, x0, y0, x1, y1, seed) = {
  rect(P(x0, y0), P(x1, y1), fill: rgb(200, 200, 200), color: rgb(120, 120, 120), lw: 1pt)
  for k in range(220) {
    let x = x0 + 4 + calc.rem(k * (seed * 41.3 + 29.7), x1 - x0 - 8)
    let y = y0 + 4 + calc.rem(k * (seed * 33.7 + 17.3), y1 - y0 - 8)
    circ(P(x, y), 2 + calc.rem(k * 3.1, 3), fill: rgb(160, 160, 160))
  }
}

#fig(1114, 895, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5838
  let red = rgb(235, 20, 20)
  let grn = rgb(70, 160, 50)
  let blue = rgb(60, 90, 220)
  txt(P(557, 42), "正常 (A) 与凋亡 (B、C) 细胞", size: fs(54), weight: "bold")
  // 三幅电镜图
  emp(P, 25, 100, 360, 560, 1)
  emp(P, 385, 100, 720, 560, 2)
  emp(P, 745, 100, 1080, 560, 3)
  // A: 3 个正常深色细胞
  let cellA(cx, cy, r) = {
    circ(P(cx, cy), r, fill: rgb(95, 95, 95), stroke: (paint: rgb(60, 60, 60), thickness: 1pt))
    circ(P(cx - r * 0.15, cy - r * 0.1), r * 0.42, fill: rgb(70, 70, 70), stroke: (paint: rgb(40, 40, 40), thickness: 1pt))
    circ(P(cx + r * 0.15, cy + r * 0.12), r * 0.3, fill: rgb(120, 120, 120))
  }
  cellA(140, 280, 78)
  cellA(280, 195, 62)
  cellA(250, 420, 62)
  cellA(75, 480, 45)
  // B: 凋亡细胞碎块
  for (x, y, r) in ((470, 210, 48), (530, 300, 40), (620, 270, 45), (470, 420, 55), (600, 470, 42), (680, 400, 35), (420, 340, 32)) {
    circ(P(x, y), r, fill: rgb(80, 80, 80), stroke: (paint: rgb(50, 50, 50), thickness: 1pt))
    circ(P(x - r * 0.2, y), r * 0.45, fill: rgb(40, 40, 40))
  }
  // 白色箭头（B）
  poly((P(560, 150), P(585, 175), P(560, 185)), lw: 3pt, color: white)
  poly((P(580, 360), P(560, 385), P(590, 390)), lw: 3pt, color: white)
  // C: 碎片/凋亡小体
  for (x, y, r) in ((850, 200, 42), (950, 190, 38), (870, 330, 55), (990, 340, 50), (820, 440, 40), (930, 460, 55), (1040, 250, 32)) {
    circ(P(x, y), r, fill: rgb(130, 130, 130), stroke: (paint: rgb(70, 70, 70), thickness: 1pt))
    circ(P(x - r * 0.15, y), r * 0.35, fill: rgb(60, 60, 60))
  }
  txt(P(860, 330), "gc", size: fs(30), weight: "bold", fill: white)
  // 面板字母
  txt(P(35, 130), "A", size: fs(42), weight: "bold")
  txt(P(398, 130), "B", size: fs(42), weight: "bold")
  txt(P(750, 130), "C", size: fs(42), weight: "bold")
  // 下方三个示意图框
  rect(P(25, 585), P(360, 880), fill: white, color: black, lw: 1.5pt)
  rect(P(385, 585), P(720, 880), fill: white, color: black, lw: 1.5pt)
  rect(P(745, 585), P(1080, 880), fill: white, color: black, lw: 1.5pt)
  txt(P(45, 605), "A’", size: fs(36), weight: "bold", anchor: "left")
  txt(P(405, 605), "B’", size: fs(36), weight: "bold", anchor: "left")
  txt(P(765, 605), "C’", size: fs(36), weight: "bold", anchor: "left")
  // A' 正常细胞：圆形核 + 内质网 + 线粒体 + 骨架
  circ(P(280, 680), 55, fill: rgb(220, 220, 220), stroke: (paint: rgb(120, 120, 120), thickness: 1.5pt))
  txt(P(280, 680), "细胞核", size: fs(22), weight: "bold")
  // 内质网弧线
  for k in range(4) {
    arc(P(190, 735), 55 + k * 9, 40 + k * 6, 200, 340, lw: 2pt, color: black)
  }
  // 线粒体（红椭圆 + 内褶）
  let mito(x, y, ang) = {
    oval(P(x, y), 24, 12, fill: rgb(250, 200, 200), color: red, lw: 2pt)
    seg(P(x - 10, y), P(x + 10, y), lw: 2pt, color: red)
  }
  mito(140, 630, 0); mito(140, 700, 0); mito(300, 835, 0)
  // 蓝点簇
  for (x, y) in ((130, 660), (130, 675), (145, 668), (120, 688), (100, 740), (95, 755), (112, 748)) { circ(P(x, y), 4, fill: blue) }
  // 蓝曲线（细胞骨架）
  for k in range(9) {
    circ(P(90 + k * 12, 835 - 10 * calc.sin(k * 0.5)), 5, fill: blue)
  }
  // B' 凋亡细胞：皱缩细胞 + 核碎裂
  poly((P(430, 660), P(470, 640), P(520, 650), P(560, 640), P(600, 660), P(640, 650), P(680, 680), P(690, 730), P(660, 760), P(620, 750), P(580, 780), P(540, 760), P(500, 780), P(460, 750), P(430, 720)), lw: 2.5pt, color: black)
  // 碎裂核
  for (x, y) in ((520, 690), (550, 700), (530, 720), (560, 680), (540, 675)) {
    poly((P(x - 10, y - 6), P(x + 6, y - 10), P(x + 10, y + 6), P(x - 6, y + 10)), close: true, fill: rgb(150, 150, 150), color: black, lw: 1pt)
  }
  // 黑色箭头指向核碎片
  poly((P(520, 655), P(545, 675), P(520, 685)), close: true, fill: black)
  // 芽泡（白色圆）
  for (x, y, r) in ((655, 660, 12), (680, 700, 14), (665, 745, 12), (620, 780, 10)) {
    circ(P(x, y), r, fill: white, stroke: (paint: black, thickness: 1.5pt))
  }
  // 虚线小点
  for (x, y) in ((600, 703), (610, 715), (595, 720), (605, 735), (618, 728)) { circ(P(x, y), 2.5, fill: black) }
  mito(620, 665, 0); mito(640, 810, 0); mito(455, 690, 0)
  // 灰色三角（B'）
  for (x, y) in ((410, 675), (700, 655), (490, 820), (375, 780)) {
    poly((P(x, y - 10), P(x + 12, y + 8), P(x - 12, y + 8)), close: true, fill: rgb(170, 170, 170), color: rgb(120, 120, 120), lw: 1pt)
  }
  // C' 凋亡小体：多个圆包裹碎片
  circ(P(810, 690), 55, fill: white, stroke: (paint: black, thickness: 2pt))
  for (x, y) in ((795, 670), (825, 680), (810, 705), (835, 700), (785, 700)) {
    poly((P(x - 9, y - 5), P(x + 6, y - 8), P(x + 8, y + 6), P(x - 6, y + 8)), close: true, fill: rgb(120, 120, 120), color: black, lw: 1pt)
  }
  // 内质网弧
  for k in range(3) { arc(P(810, 730), 40 + k * 6, 28 + k * 5, 200, 340, lw: 1.5pt, color: black) }
  // 其他小泡
  let apop(x, y, r) = { circ(P(x, y), r, fill: white, stroke: (paint: black, thickness: 1.8pt)) }
  apop(900, 650, 28); apop(950, 680, 26); apop(890, 740, 30); apop(970, 760, 28); apop(1020, 700, 30)
  // 小泡内小点/线粒体
  mito(890, 650, 0); mito(950, 680, 0); mito(1020, 700, 0)
  for (x, y) in ((885, 745), (895, 755), (890, 765)) { circ(P(x, y), 4, fill: black) }
  for (x, y) in ((965, 760), (975, 768), (968, 778)) { circ(P(x, y), 3, fill: black) }
  // 蓝点簇
  for k in range(8) { circ(P(930 + calc.rem(k, 4) * 10, 615 + int(k / 4) * 10), 4, fill: black) }
  // 灰色三角（C'）
  for (x, y) in ((880, 625), (955, 635), (845, 775), (925, 795)) {
    poly((P(x, y - 10), P(x + 12, y + 8), P(x - 12, y + 8)), close: true, fill: white, color: black, lw: 1.5pt)
  }
})
