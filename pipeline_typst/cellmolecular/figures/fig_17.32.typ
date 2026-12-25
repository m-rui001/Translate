// 图 17.32 G 蛋白介导的 PKC 信号转导
#import "_kit.typ": *

#fig(919, 717, (u, P) => {
  let fs(n) = fpt(n, u) * 0.5949
  let red = rgb(235, 40, 20)
  let org = rgb(230, 120, 20)
  let mag = rgb(235, 20, 180)
  let grn = rgb(20, 140, 20)
  txtl(P(460, 18), (
    "由蛋白激酶C（PKC）介导的",
    "蛋白激酶C (PKC)",
  ), size: fs(38), lh: 1.08, weight: "bold")
  // 细胞轮廓（大椭圆）
  oval(P(575, 420), 320, 290, fill: white, color: black, lw: 1.5pt)
  // 步骤编号
  txt(P(230, 115), "1", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(335, 250), "2", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(295, 365), "3", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(435, 290), "4", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(530, 480), "6", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(420, 640), "5", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  txt(P(720, 580), "7", size: fs(34), weight: "bold", fill: rgb(20, 60, 200))
  // 配体（红色小点）
  circ(P(115, 118), 8, fill: red, stroke: (paint: black, thickness: 1.5pt))
  bez((P(125, 120), P(250, 120), P(360, 140), P(410, 155)), lw: 2pt, color: black)
  arrow(P(400, 152), P(415, 157), lw: 2pt, color: black, head: 12)
  // 受体（蓝色跨膜段）
  poly((P(390, 145), P(420, 130), P(445, 200), P(415, 215)), close: true, fill: rgb(60, 130, 200), color: black, lw: 1.5pt)
  circ(P(415, 155), 7, fill: red, stroke: (paint: black, thickness: 1.2pt))
  // 点线箭头：受体 → PLC
  let dl = ()
  for k in range(12) {
    let t = k / 12
    let x = 405 - 20 * t
    let y = 185 + 145 * t
    dl.push((P(x, y), P(x - 2, y + 9)))
  }
  for (a, b) in dl { draw.line(a, b, stroke: (paint: rgb(20, 60, 200), thickness: 2.5pt)) }
  arrow(P(392, 335), P(380, 350), lw: 2.5pt, color: rgb(20, 60, 200), head: 10)
  // 左侧弯曲文字
  txtl(P(280, 270), ("G蛋白", "激活", "磷脂酶C"), size: fs(28), lh: 1.05, weight: "bold", rot: 68deg)
  // 激活的 PLC（粉色椭圆）
  oval(P(290, 385), 48, 22, fill: mag, color: rgb(150, 10, 110), lw: 1.5pt)
  txtl(P(135, 430), ("活性", "磷脂酶C"), size: fs(30), lh: 1.05, weight: "bold", fill: mag)
  // PLC 产物
  arrow(P(330, 345), P(380, 320), lw: 2.5pt, color: black, head: 12)
  bez((P(340, 345), P(370, 370), P(380, 400), P(375, 430)), lw: 2.5pt, color: black)
  // IP3
  txt(P(410, 315), "IP₃", size: fs(36), weight: "bold", fill: org)
  txtl(P(410, 345), ("（肌醇", "三磷酸）"), size: fs(26), lh: 1.05, weight: "bold")
  // SER
  txtl(P(520, 215), ("滑面内质网", "内质网（SER）"), size: fs(30), lh: 1.05, weight: "bold")
  oval(P(580, 310), 62, 30, fill: white, color: black, lw: 1.5pt)
  txt(P(580, 312), "Ca⁺⁺", size: fs(34), weight: "bold", fill: red)
  arrow(P(480, 300), P(540, 300), lw: 2.5pt, color: black, head: 12)
  // Ca 点线箭头向下
  let dl2 = ()
  for k in range(8) {
    let y = 345 + k * 27
    dl2.push((P(585, y), P(585, y + 14)))
  }
  for (a, b) in dl2 { draw.line(a, b, stroke: (paint: grn, thickness: 2.5pt)) }
  arrow(P(585, 560), P(585, 580), lw: 2.5pt, color: grn, head: 12)
  // Ca 下方
  txt(P(580, 610), "Ca⁺⁺", size: fs(34), weight: "bold", fill: red)
  oval(P(585, 645), 42, 16, fill: grn, color: rgb(10, 90, 10), lw: 1.5pt)
  // PKC
  txt(P(720, 665), "蛋白激酶C", size: fs(30), weight: "bold", fill: grn)
  // DAG 在膜上
  txtl(P(180, 555), ("DAG", "（二酰基", "甘油）"), size: fs(28), lh: 1.05, weight: "bold", fill: rgb(160, 110, 20), anchor: "left")
  // 膜磷脂（黄色锯齿）
  let wav(x0, x1, y) = {
    let q = ()
    for k in range(0, 24) {
      let x = x0 + (x1 - x0) * k / 24
      q.push(P(x, y + (if calc.even(k) { -5 } else { 5 })))
    }
    draw.line(..q, stroke: (paint: rgb(230, 190, 40), thickness: 3pt))
  }
  wav(250, 410, 540)
  wav(495, 545, 690)
  wav(540, 600, 690)
  txt(P(320, 510), "OH", size: fs(30), weight: "bold", rot: -60deg)
  txt(P(515, 650), "OH", size: fs(30), weight: "bold", rot: -55deg)
  // 点线箭头从 DAG 到 PKC
  let dl3 = ()
  for k in range(6) {
    let x = 430 + k * 16
    let y = 610 + k * 8
    dl3.push((P(x, y), P(x + 9, y + 5)))
  }
  for (a, b) in dl3 { draw.line(a, b, stroke: (paint: rgb(20, 60, 200), thickness: 2.5pt)) }
  // 最终效应
  txtl(P(730, 340), ("最终", "效应"), size: fs(40), lh: 1.05, weight: "bold")
  bez((P(680, 565), P(700, 520), P(700, 460), P(715, 420)), lw: 3pt, color: black)
  arrow(P(712, 435), P(718, 415), lw: 3pt, color: black, head: 14)
})
