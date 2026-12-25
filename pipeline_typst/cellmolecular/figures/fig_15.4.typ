// 图 15.4 双链 cDNA 合成（发夹结构、S1 核酸酶）
#import "_kit.typ": *

#fig(1124, 685, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5534
  let pur = rgb(110, 40, 170)
  txt(P(562, 32), "双链（ds）cDNA合成", size: fs(46), weight: "bold")
  // 顶：单链 mRNA/cDNA 发夹
  seg(P(140, 135), P(745, 135), lw: 4pt, color: pur)
  // 发夹环（圆）
  arc(P(820, 155), 78, 78, 175, 425, lw: 4pt, color: pur)
  // 3' HO 支链
  seg(P(710, 180), P(745, 180), lw: 4pt, color: pur)
  seg(P(745, 180), P(742, 210), lw: 4pt, color: pur)
  txt(P(145, 130), "5′", size: fs(28), weight: "bold")
  txt(P(620, 180), "3′ HO", size: fs(30), weight: "bold")
  // 逆转录酶说明 + 粗箭头
  txtl(P(95, 195), ("逆转录酶，", "deoxy-NTPs"), size: fs(38), lh: 1.1, weight: "bold", anchor: "left")
  seg(P(500, 170), P(500, 270), lw: 5pt, color: black)
  poly((P(500, 300), P(478, 262), P(522, 262)), close: true, fill: black, color: black, lw: 0.5pt)
  // 第二行：双链 + 发夹环
  seg(P(165, 330), P(745, 330), lw: 4pt, color: pur)
  seg(P(165, 372), P(745, 372), lw: 4pt, color: pur)
  // 碱基配对竖线
  for i in range(29) {
    let x = 180 + i * 19.5
    if x < 742 { seg(P(x, 330), P(x, 372), lw: 2pt, color: pur) }
  }
  // 发夹环
  arc(P(820, 372), 75, 72, 172, 428, lw: 4pt, color: pur)
  txt(P(140, 330), "5′", size: fs(28), weight: "bold")
  txt(P(140, 372), "3′", size: fs(28), weight: "bold")
  // S1 核酸酶说明 + 粗箭头 + 分支弯箭头
  txt(P(200, 455), "S1 核酸酶", size: fs(40), weight: "bold")
  seg(P(500, 420), P(500, 520), lw: 5pt, color: black)
  poly((P(500, 550), P(478, 512), P(522, 512)), close: true, fill: black, color: black, lw: 0.5pt)
  bez((P(500, 465), P(700, 465), P(820, 500), P(880, 510)), lw: 4pt, color: black)
  arrow(P(860, 505), P(885, 512), lw: 4pt, color: black, head: 18)
  // 被降解的片段（紫色虚线环）
  let cx = 995; let cy = 490
  for k in range(0, 30) {
    if calc.rem(k, 3) == 0 { continue }
    let a0 = k * 12
    let a1 = a0 + 8
    arc(P(cx, cy), 62, 62, a0, a1, lw: 2.5pt, color: pur)
  }
  for (x, y) in ((980, 470), (1020, 500), (1000, 525), (960, 510), (1035, 470)) {
    circ(P(x, y), 3, fill: pur)
  }
  // 底部：双链 cDNA
  seg(P(170, 565), P(855, 565), lw: 4pt, color: pur)
  seg(P(170, 603), P(855, 603), lw: 4pt, color: pur)
  for i in range(44) {
    let x = 185 + i * 15.5
    if x < 852 { seg(P(x, 565), P(x, 603), lw: 2pt, color: pur) }
  }
  txt(P(140, 565), "5′", size: fs(28), weight: "bold")
  txt(P(140, 603), "3′", size: fs(28), weight: "bold")
  txt(P(860, 565), "3′", size: fs(28), weight: "bold")
  txt(P(860, 603), "5′", size: fs(28), weight: "bold")
  txt(P(560, 655), "双链（ds）cDNA", size: fs(42), weight: "bold")
})
