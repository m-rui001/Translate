// 图 17.10 膜片钳记录装置（patch-clamp）
#import "_kit.typ": *

#fig(997, 592, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7012
  let grn = rgb(0, 130, 20)
  txt(P(500, 40), "测量离子流：", size: fs(48), weight: "bold")
  txt(P(500, 104), "膜片钳记录装置", size: fs(48), weight: "bold", fill: rgb(20, 40, 220), style: "italic")
  // 细胞圆
  oval(P(250, 330), 190, 190, fill: white, color: black, lw: 2pt)
  // K+ 离子
  let ks = ((160, 190), (260, 185), (340, 180), (90, 250), (190, 245), (290, 240), (140, 310), (240, 305), (330, 300), (60, 350), (110, 410), (250, 415), (330, 400), (170, 470), (230, 490), (300, 475), (290, 530), (150, 540))
  for (x, y) in ks {
    txt(P(x, y), "K+", size: fs(28), weight: "bold")
  }
  txt(P(200, 395), "细胞", size: fs(46), weight: "bold")
  // 右侧开口与膜片
  // 移液管上壁两条黑线
  seg(P(425, 285), P(810, 230), lw: 3pt, color: black)
  seg(P(430, 335), P(810, 315), lw: 3pt, color: black)
  seg(P(430, 390), P(810, 420), lw: 3pt, color: black)
  // 膜片（内凹弧）
  arc(P(418, 335), 58, 58, 260, 100, lw: 2pt, color: black)
  // 膜上通道蛋白（绿色椭圆）
  oval(P(392, 320), 42, 16, fill: rgb(60, 160, 60), color: rgb(20, 100, 20), lw: 1.5pt)
  oval(P(392, 336), 42, 16, fill: rgb(60, 160, 60), color: rgb(20, 100, 20), lw: 1.5pt)
  // 通道标注箭头
  seg(P(485, 240), P(420, 300), lw: 1.5pt, color: grn)
  txt(P(490, 225), "电压门控K+通道", size: fs(34), weight: "bold", fill: grn, anchor: "left")
  // 移液管内文字
  txt(P(615, 352), "离子传感器，例如K+", size: fs(34), weight: "bold")
  // 电表圆
  oval(P(900, 360), 95, 95, fill: white, color: black, lw: 3pt)
  // 表盘刻度
  for k in range(9) {
    let a = (-70 + k * 17.5) * 1deg
    let x = 900 + 72 * calc.sin(a)
    let y = 360 - 72 * calc.cos(a)
    let x2 = 900 + 52 * calc.sin(a)
    let y2 = 360 - 52 * calc.cos(a)
    seg(P(x, y), P(x2, y2), lw: 3pt, color: black)
  }
  // 指针与中心黑点
  circ(P(862, 352), 16, fill: black)
  arrow(P(862, 352), P(905, 372), lw: 3pt, color: black, head: 12)
  // 接线端子
  rect(P(760, 300), P(800, 360), fill: rgb(235, 235, 235), color: black, lw: 2pt)
  circ(P(780, 318), 6, fill: none, stroke: (paint: black, thickness: 1.5pt))
  circ(P(780, 348), 6, fill: none, stroke: (paint: black, thickness: 1.5pt))
  // 电源与开关
  seg(P(430, 455), P(780, 455), lw: 1.5pt, color: black)
  seg(P(430, 470), P(660, 470), lw: 1.5pt, color: black)
  // 开关符号（几根黑色短竖线）
  for (i, x) in (625, 645, 665, 685, 700, 720, 735).enumerate() {
    seg(P(x, 465), P(x, 490), lw: 4pt, color: black)
  }
  seg(P(720, 490), P(755, 505), lw: 1.5pt, color: black)
  txt(P(640, 555), "电源开关", size: fs(34), weight: "bold")
})
