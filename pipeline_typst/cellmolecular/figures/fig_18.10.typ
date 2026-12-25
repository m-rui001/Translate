// 图 18.10 鞭毛解剖与轴丝（9+2 微管双联体）
#import "_kit.typ": *

#fig(938, 720, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6451
  let red = rgb(235, 20, 20)
  // 右侧黑色边缘
  rect(P(905, 0), P(938, 720), fill: black, color: black, lw: 0.1pt)
  txtl(P(145, 55), ("解剖", "鞭毛"), size: fs(46), lh: 1.1, weight: "bold")
  // 顶部：精子示意
  // 头部
  poly((P(400, 80), P(425, 70), P(460, 82), P(485, 95), P(480, 130), P(455, 145), P(420, 150), P(400, 135)), close: true, fill: white, color: black, lw: 1.5pt)
  // 核（灰色）
  poly((P(412, 92), P(432, 88), P(445, 105), P(445, 130), P(425, 138), P(410, 125)), close: true, fill: rgb(180, 180, 180), color: black, lw: 1pt)
  // 中段（线粒体）
  rect(P(470, 88), P(545, 135), fill: white, color: black, lw: 1.5pt)
  oval(P(490, 100), 12, 14, fill: rgb(190, 190, 190), color: black, lw: 1pt)
  oval(P(515, 100), 12, 14, fill: rgb(190, 190, 190), color: black, lw: 1pt)
  oval(P(505, 125), 12, 12, fill: rgb(190, 190, 190), color: black, lw: 1pt)
  // 尾部（两条波浪线）
  let tail = ((545, 100), (620, 105), (700, 115), (780, 118), (850, 108), (900, 95))
  poly(tail.map(t => P(t.at(0), t.at(1))), lw: 1.5pt, color: black)
  let tail2 = ((545, 125), (620, 128), (700, 138), (780, 140), (850, 128), (900, 112))
  poly(tail2.map(t => P(t.at(0), t.at(1))), lw: 1.5pt, color: black)
  txt(P(460, 30), "头部（带细胞核）", size: fs(32), weight: "bold")
  seg(P(425, 42), P(425, 70), lw: 2pt, color: black)
  txt(P(785, 95), "尾部", size: fs(34), weight: "bold")
  txt(P(650, 175), "中段（含线粒体）", size: fs(30), weight: "bold")
  seg(P(505, 160), P(495, 145), lw: 2pt, color: black)
  // 高速搅拌箭头
  arrow(P(690, 190), P(690, 260), lw: 4pt, color: black, head: 16)
  txt(P(855, 225), "高速混合", size: fs(32), weight: "bold")
  // 游离鞭毛（水平）
  poly((P(455, 290), P(520, 270), P(620, 265), P(730, 270), P(820, 265), P(860, 260), P(820, 285), P(730, 295), P(620, 300), P(520, 305)), close: true, fill: white, color: black, lw: 1.5pt)
  // 横截面（9+2 双联体）
  let cross(cx, cy, r) = {
    circ(P(cx, cy), r, fill: white, stroke: (paint: black, thickness: 2pt))
    for k in range(9) {
      let a = (k * 40) * 1deg
      let x = cx + r * 0.65 * calc.cos(a)
      let y = cy + r * 0.65 * calc.sin(a)
      circ(P(x, y), r * 0.16, fill: white, stroke: (paint: black, thickness: 1.5pt))
    }
    circ(P(cx - r * 0.18, cy), r * 0.12, fill: white, stroke: (paint: black, thickness: 1.5pt))
    circ(P(cx + r * 0.18, cy), r * 0.12, fill: white, stroke: (paint: black, thickness: 1.5pt))
  }
  cross(450, 288, 28)
  // ATP → ADP 弯曲箭头
  txt(P(320, 260), "ATP", size: fs(32), weight: "bold", fill: red)
  txt(P(210, 315), "ADP、Pi", size: fs(32), weight: "bold")
  let q = ()
  for k in range(10) {
    let a = (200 + k * 12) * 1deg
    q.push(P(385 + 45 * calc.cos(a), 285 + 45 * calc.sin(a)))
  }
  poly(q, lw: 3pt, color: black)
  arrow(P(265, 310), P(250, 315), lw: 3pt, color: black, head: 14)
  arrow(P(240, 345), P(215, 405), lw: 4pt, color: black, head: 16)
  txt(P(115, 385), "鞭毛摆动", size: fs(32), weight: "bold")
  // 处理分支
  arrow(P(650, 300), P(650, 365), lw: 4pt, color: black, head: 16)
  txt(P(525, 355), "去污剂", size: fs(32), weight: "bold")
  txt(P(530, 395), "处理，", size: fs(32), weight: "bold")
  txt(P(700, 335), "离心机", size: fs(32), weight: "bold")
  // 分叉箭头
  seg(P(650, 395), P(650, 430), lw: 4pt, color: black)
  seg(P(430, 430), P(740, 430), lw: 4pt, color: black)
  arrow(P(430, 430), P(430, 470), lw: 4pt, color: black, head: 16)
  arrow(P(740, 430), P(740, 470), lw: 4pt, color: black, head: 16)
  txtl(P(420, 490), ("上清液", "（丢弃）"), size: fs(32), lh: 1.05, weight: "bold")
  txtl(P(740, 490), ("轴丝", "沉淀物"), size: fs(32), lh: 1.05, weight: "bold")
  // 轴丝（EM 中 9+2 + 微管双联体束）
  cross(610, 580, 26)
  // 微管双联体束（多条水平线）
  for k in range(10) {
    let y = 555 + k * 6
    seg(P(640, y), P(860, y + 2), lw: 1.5pt, color: rgb(40, 40, 40))
  }
  txt(P(745, 650), "电镜下", size: fs(34), weight: "bold")
  // ATP/ADP 弯曲箭头（下方轴丝）
  txt(P(480, 560), "ATP", size: fs(32), weight: "bold", fill: red)
  txt(P(380, 615), "ADP、Pi", size: fs(32), weight: "bold")
  let q2 = ()
  for k in range(10) {
    let a = (200 + k * 12) * 1deg
    q2.push(P(540 + 45 * calc.cos(a), 580 + 45 * calc.sin(a)))
  }
  poly(q2, lw: 3pt, color: black)
  arrow(P(425, 610), P(405, 615), lw: 3pt, color: black, head: 14)
  arrow(P(400, 640), P(375, 690), lw: 4pt, color: black, head: 16)
  txt(P(280, 670), "轴丝摆动", size: fs(32), weight: "bold")
})
