// 图 19.6 脉冲-追踪实验：被标记的有丝分裂细胞百分比随追踪时间的变化
#import "_kit.typ": *

// Catmull-Rom 插值，把少量控制点变成光滑曲线
#let smooth(pts, n: 8) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(calc.max(0, i - 1))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(pts.len() - 1, i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

#fig(1008, 512, (u, P) => {
  let blue = rgb(20, 60, 220)
  let pur = rgb(200, 20, 200)
  let red = rgb(230, 20, 20)
  // 标题
  txt(P(566, 34), "被标记的有丝分裂细胞百分比随追踪时间的变化", size: 10pt, weight: "bold")

  // 坐标轴（仅左、下两条）
  seg(P(225, 90), P(225, 430), lw: 1.8pt, color: black)
  seg(P(225, 430), P(915, 430), lw: 1.8pt, color: black)

  // 蓝色曲线：两个波峰，中间为平台期（横轴 0–40 小时，x = 228 + 17.25·t）
  let pts = (
    (228, 424), (262, 423), (288, 405), (314, 330), (340, 220), (366, 125), (388, 84), (409, 100),
    (435, 180), (461, 330), (487, 405), (512, 420), (539, 422), (608, 422), (642, 415),
    (668, 375), (694, 250), (716, 125), (733, 78), (749, 85), (771, 150), (797, 290),
    (823, 390), (849, 418), (884, 422), (918, 422),
  )
  poly(smooth(pts).map(q => P(q.at(0), q.at(1))), lw: 2.8pt, color: blue)

  // Y 轴说明（放在左侧留白内，三行不越界）
  txt(P(112, 188), "被标记的", size: 8.4pt, weight: "bold")
  txt(P(112, 216), "有丝分裂", size: 8.4pt, weight: "bold")
  txt(P(112, 244), "细胞百分比", size: 8.4pt, weight: "bold")

  // 5 分钟脉冲标记说明（左下）与指向起点的弯箭头
  txt(P(64, 316), "5′ 脉冲标记", size: 7.8pt, weight: "bold", anchor: "left")
  txt(P(64, 344), "（³H-T）", size: 7.8pt, weight: "bold", fill: red, anchor: "left")
  let pulse = ()
  for k in range(14) {
    let t = k / 13
    let x = (1 - t) * (1 - t) * 112 + 2 * (1 - t) * t * 180 + t * t * 256
    let y = (1 - t) * (1 - t) * 372 + 2 * (1 - t) * t * 418 + t * t * 425
    pulse.push(P(x, y))
  }
  poly(pulse, lw: 1.4pt, color: black)
  arrow(P(244, 424), P(266, 425), lw: 1.4pt, color: black, head: 9)

  // 编号 1：脉冲标记时间窗（顶端小括号）
  seg(P(232, 392), P(276, 392), lw: 1.6pt, color: pur)
  seg(P(232, 380), P(232, 400), lw: 1.6pt, color: pur)
  seg(P(276, 380), P(276, 400), lw: 1.6pt, color: pur)
  seg(P(254, 392), P(254, 404), lw: 1.6pt, color: pur)
  txt(P(254, 355), "1", size: 9.6pt, weight: "bold", fill: pur)

  // 编号 2：两个波峰之间的间隔
  seg(P(392, 100), P(392, 158), lw: 1.6pt, color: pur)
  seg(P(748, 96), P(748, 150), lw: 1.6pt, color: pur)
  arrow(P(424, 130), P(396, 130), lw: 1.6pt, color: pur, head: 9)
  arrow(P(716, 130), P(744, 130), lw: 1.6pt, color: pur, head: 9)
  seg(P(400, 130), P(740, 130), lw: 1.6pt, color: pur)
  txt(P(570, 108), "2", size: 9.8pt, weight: "bold", fill: pur)

  // 编号 3：第一个波峰的宽度
  seg(P(305, 380), P(305, 410), lw: 1.6pt, color: pur)
  seg(P(468, 380), P(468, 410), lw: 1.6pt, color: pur)
  arrow(P(335, 394), P(309, 394), lw: 1.6pt, color: pur, head: 9)
  arrow(P(438, 394), P(464, 394), lw: 1.6pt, color: pur, head: 9)
  seg(P(313, 394), P(460, 394), lw: 1.6pt, color: pur)
  txt(P(386, 364), "3", size: 9.6pt, weight: "bold", fill: pur)

  // 编号 4：两个波峰起始之间的间隔
  seg(P(546, 380), P(546, 410), lw: 1.6pt, color: pur)
  seg(P(676, 380), P(676, 410), lw: 1.6pt, color: pur)
  arrow(P(576, 394), P(550, 394), lw: 1.6pt, color: pur, head: 9)
  arrow(P(646, 394), P(672, 394), lw: 1.6pt, color: pur, head: 9)
  seg(P(554, 394), P(668, 394), lw: 1.6pt, color: pur)
  txt(P(611, 364), "4", size: 9.6pt, weight: "bold", fill: pur)

  // X 轴刻度与标签（0–40 小时）
  for t in range(0, 41, step: 5) {
    let x = 228 + 17.25 * t
    seg(P(x, 430), P(x, 446), lw: 1.5pt, color: black)
    txt(P(x, 461), str(t), size: 8pt, weight: "bold")
  }
  txt(P(570, 498), "追踪时间（小时）", size: 8.6pt, weight: "bold")
})
