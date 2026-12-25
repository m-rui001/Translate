// 图 16.6 冷冻断裂质膜（示意近似）
#import "_kit.typ": *

#fig(1249, 1010, (u, P) => {
  let fs(n) = fpt(n, u) * 0.8085
  txt(P(624, 48), "冷冻断裂的质膜", size: fs(54), weight: "bold")
  // 上下两层膜表面的弯曲条带（用一系列小圆+尾巴表示磷脂）
  // 上层：从左上向中部下弯再向右延伸
  let top_y(x) = {
    if x < 400 { 360 }
    else if x < 700 { 360 + (x - 400) * 0.55 }
    else { 525 + (x - 700) * 0.25 }
  }
  let bot_y(x) = {
    if x < 400 { 900 }
    else if x < 900 { 900 - (x - 400) * 0.35 }
    else { 725 + (x - 900) * 0.1 }
  }
  // 膜的断裂面（中间灰色平面，点状）
  // 画一层磷脂：圆头 + 两条尾
  let lipid(x, y, up) = {
    circ(P(x, y), 8, fill: white, stroke: (paint: black, thickness: 1.2pt))
    let s = if up { -1 } else { 1 }
    seg(P(x - 3, y + s * 8), P(x - 3, y + s * 30), lw: 1.2pt, color: black)
    seg(P(x + 3, y + s * 8), P(x + 3, y + s * 30), lw: 1.2pt, color: black)
  }
  // 上层双排磷脂（远侧一排、近侧一排）
  for i in range(0, 40) {
    let x = 20 + i * 31
    let y = top_y(x)
    lipid(x, y - 14, true)
    lipid(x + 8, y + 6, true)
    lipid(x + 6, y + 24, true)
  }
  // 下层双排磷脂
  for i in range(0, 40) {
    let x = 20 + i * 31
    let y = bot_y(x)
    lipid(x, y, false)
    lipid(x + 8, y + 18, false)
    lipid(x + 4, y + 36, false)
  }
  // 中间断裂面虚线/点阵
  for k in range(0, 140) {
    let x = 20 + calc.rem(k * 37.1, 1200.0)
    let y = 500 + 80 * calc.sin(x / 180)
    circ(P(x, y), 1.8, fill: rgb(120, 120, 120))
  }
  // 上层膜中的整合蛋白（灰色椭圆/多边形）
  let prot(x, y, w, h) = {
    oval(P(x, y), w, h, fill: rgb(120, 120, 120), color: rgb(70, 70, 70), lw: 1pt)
  }
  prot(285, 380, 15, 28)
  prot(140, 470, 13, 24)
  prot(240, 430, 13, 24)
  prot(320, 460, 14, 26)
  prot(440, 460, 13, 24)
  prot(520, 520, 13, 24)
  prot(660, 505, 13, 25)
  prot(800, 605, 14, 26)
  prot(1050, 575, 14, 28)
  // 跨膜蛋白（穿过双层）
  prot(290, 390, 13, 45)
  prot(655, 520, 13, 45)
  prot(1100, 570, 14, 48)
  // 外周蛋白（底部）
  oval(P(955, 640), 22, 15, fill: rgb(150, 150, 150), color: rgb(70, 70, 70), lw: 1pt)
  // 糖链（六边形链）
  let glycan(x, y) = {
    for k in range(5) {
      let px = x + calc.rem(k, 2) * 14 - 7
      let py = y + k * 20
      poly((P(px, py - 8), P(px + 10, py), P(px, py + 8), P(px - 10, py)), close: true, fill: white, color: black, lw: 1.5pt)
    }
    // 分支
    let bx = x + 10; let by = y + 40
    poly((P(bx, by - 8), P(bx + 10, by), P(bx, by + 8), P(bx - 10, by)), close: true, fill: white, color: black, lw: 1.5pt)
  }
  glycan(300, 260)
  glycan(480, 350)
  glycan(1130, 470)
  // 标注文字
  txt(P(750, 165), "糖蛋白上的寡糖", size: fs(34), weight: "bold")
  arrow(P(690, 185), P(320, 245), lw: 2pt, color: black, head: 12)
  txtl(P(760, 260), ("寡糖", "在糖脂上"), size: fs(34), lh: 1.08, weight: "bold")
  arrow(P(690, 285), P(505, 338), lw: 2pt, color: black, head: 12)
  txtl(P(770, 330), ("整合（跨膜", "跨膜）蛋白"), size: fs(34), lh: 1.08, weight: "bold", style: "italic")
  arrow(P(690, 380), P(530, 435), lw: 2pt, color: black, head: 12)
  txt(P(860, 450), "磷脂", size: fs(34), weight: "bold")
  arrow(P(770, 440), P(675, 475), lw: 2pt, color: black, head: 12)
  txtl(P(890, 810), ("周边", "膜蛋白"), size: fs(34), lh: 1.08, weight: "bold")
  arrow(P(985, 805), P(965, 665), lw: 2pt, color: black, head: 12)
})
