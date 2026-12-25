// 图 15.20 纳米孔测序原理（蛋白孔 + 解旋酶 + 膜电位）
#import "_kit.typ": *

#fig(1302, 664, (u, P) => {
  let fs(n) = fpt(n, u)
  txt(P(640, 48), "纳米孔测序原理", size: fs(42), weight: "bold")
  // 脂双层膜（两排磷脂）
  for x in range(0, 1302, step: 22) {
    // 上层头部
    circ(P(x, 492), 7, fill: rgb(230, 230, 230), stroke: (paint: rgb(90, 90, 90), thickness: 0.8pt))
    // 上层两条尾
    seg(P(x - 3, 498), P(x - 3, 522), lw: 1pt, color: rgb(100, 100, 100))
    seg(P(x + 3, 498), P(x + 3, 522), lw: 1pt, color: rgb(100, 100, 100))
    // 下层头部
    circ(P(x + 11, 552), 7, fill: rgb(230, 230, 230), stroke: (paint: rgb(90, 90, 90), thickness: 0.8pt))
    seg(P(x + 8, 546), P(x + 8, 522), lw: 1pt, color: rgb(100, 100, 100))
    seg(P(x + 14, 546), P(x + 14, 522), lw: 1pt, color: rgb(100, 100, 100))
  }
  // 电路导线与电池
  seg(P(178, 128), P(610, 128), lw: 2pt, color: black)
  seg(P(786, 128), P(1222, 128), lw: 2pt, color: black)
  // 电池符号
  for i in range(3) {
    let x = 670 + i * 22
    seg(P(x, 108), P(x, 148), lw: 3pt, color: black)
    seg(P(x + 8, 116), P(x + 8, 140), lw: 2pt, color: black)
  }
  // 电极（红色）
  rect(P(172, 380), P(190, 520), fill: rgb(210, 110, 100), color: rgb(160, 70, 60), lw: 1pt)
  rect(P(1210, 380), P(1228, 520), fill: rgb(210, 110, 100), color: rgb(160, 70, 60), lw: 1pt)
  seg(P(178, 128), P(178, 382), lw: 2pt, color: black)
  seg(P(1222, 128), P(1222, 382), lw: 2pt, color: black)
  // 正负号
  txt(P(184, 590), "+", size: fs(46), weight: "bold", fill: rgb(200, 30, 30))
  txt(P(1200, 590), "−", size: fs(46), weight: "bold", fill: rgb(200, 30, 30))
  // 孔蛋白（蓝色渐变块）
  rect(P(480, 392), P(600, 540), fill: rgb(90, 140, 200), color: rgb(40, 70, 120), lw: 1pt, r: 6)
  rect(P(632, 392), P(760, 540), fill: rgb(110, 155, 210), color: rgb(40, 70, 120), lw: 1pt, r: 6)
  rect(P(595, 390), P(640, 540), fill: rgb(170, 195, 230), color: rgb(170, 195, 230), lw: 0.1pt)
  // 孔道边界
  seg(P(600, 392), P(600, 540), lw: 1pt, color: rgb(40, 70, 120))
  seg(P(632, 392), P(632, 540), lw: 1pt, color: rgb(40, 70, 120))
  // 解旋酶复合物（紫色）
  poly((P(535, 316), P(600, 300), P(655, 310), P(690, 340), P(665, 390), P(580, 400), P(540, 375)), close: true, fill: rgb(165, 120, 200), color: rgb(110, 70, 160), lw: 1pt)
  txt(P(880, 360), "解旋酶蛋白复合物", size: fs(30), weight: "bold", fill: rgb(120, 60, 160))
  // DNA 链（蓝色）：从上方进入孔道，下方穿出
  let dna = (
    P(458, 160), P(530, 175), P(560, 215), P(540, 260), P(570, 295), P(600, 290),
    P(585, 320), P(610, 360), P(612, 400), P(615, 450), P(618, 500), P(625, 550),
    P(650, 590), P(700, 605),
  )
  draw.line(..dna, stroke: (paint: rgb(20, 30, 220), thickness: 2.5pt))
  // 进入膜方向的虚线箭头
  let dash = ()
  for k in range(0, 41) {
    dash.push(P(478 + (600 - 478) * k / 40, 200 + (295 - 200) * k / 40))
  }
  let dq = ()
  let n = 18
  for k in range(n) {
    let t0 = k / n
    let t1 = (k + 0.55) / n
    dq.push((P(470 + 110 * t0, 205 + 95 * t0), P(470 + 110 * t1, 205 + 95 * t1)))
  }
  for (a, b) in dq { draw.line(a, b, stroke: (paint: black, thickness: 1.8pt)) }
  arrow(P(560, 280), P(590, 305), lw: 1.8pt, color: black, head: 10)
  // 穿孔处小箭头/电荷
  for (x, y) in ((553, 440), (570, 430), (555, 470), (573, 460)) {
    txt(P(x, y), "+", size: fs(18), weight: "bold")
  }
  for (x, y) in ((590, 460), (608, 450)) {
    txt(P(x, y), "−", size: fs(18), weight: "bold")
  }
  // 离子标签
  let cl = ((22, 420), (238, 420), (340, 388), (430, 452), (838, 408), (950, 452), (1052, 430), (1160, 410), (1265, 428))
  for (x, y) in cl {
    txt(P(x, y), "Cl⁻", size: fs(28), weight: "bold")
  }
  let kk = ((72, 560), (285, 560), (420, 548), (735, 565), (920, 580), (1120, 585), (1260, 565))
  for (x, y) in kk {
    txt(P(x, y), "K⁺", size: fs(28), weight: "bold")
  }
  txtl(P(515, 575), ("孔", "蛋白质"), size: fs(26), lh: 1.1, weight: "bold", fill: rgb(90, 140, 200))
})
