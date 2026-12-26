// 图 19.11 MPF 活性调节：cdk、cyclin 浓度与 MPF 活性随细胞周期的变化
#import "_kit.typ": *

// Catmull-Rom 插值，把控制点变成光滑曲线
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

// 三次贝塞尔采样为折线点（像素坐标）
#let cubic_pts(p0, p1, p2, p3, n: 18) = {
  let out = ()
  for k in range(n + 1) {
    let t = k / n
    let a = (1 - t) * (1 - t) * (1 - t)
    let b = 3 * (1 - t) * (1 - t) * t
    let c = 3 * (1 - t) * t * t
    let d = t * t * t
    out.push((
      a * p0.at(0) + b * p1.at(0) + c * p2.at(0) + d * p3.at(0),
      a * p0.at(1) + b * p1.at(1) + c * p2.at(1) + d * p3.at(1),
    ))
  }
  out
}

#fig(1433, 817, (u, P) => {
  let red = rgb(230, 20, 20)
  let pur = rgb(110, 40, 170)
  let grn = rgb(30, 150, 40)

  // 标题
  txt(P(715, 42), "MPF 活性的调节", size: 14pt, weight: "bold")

  // 坐标框：左轴、下轴、右轴
  seg(P(122, 100), P(122, 662), lw: 2pt, color: black)
  seg(P(122, 662), P(1322, 662), lw: 2pt, color: black)
  seg(P(1322, 100), P(1322, 662), lw: 2pt, color: black)

  // cdk 浓度（绿色水平线）
  seg(P(125, 200), P(1280, 200), lw: 2.4pt, color: grn)
  txt(P(425, 170), "[cdk]", size: 10.5pt, weight: "bold")

  // cyclin 浓度（紫色曲线：先缓升，在 M 期前达峰，随后下降）
  let cyc = ((125, 645), (200, 632), (300, 618), (400, 603), (500, 588), (620, 570), (750, 548), (850, 535), (930, 522), (1000, 502), (1040, 478), (1080, 452), (1150, 438))
  poly(smooth(cyc).map(q => P(q.at(0), q.at(1))), lw: 2.6pt, color: pur)
  poly((P(1150, 438), P(1205, 555), P(1230, 650), P(1300, 630)), lw: 2.6pt, color: pur)
  txt(P(720, 510), "[cyclin]", size: 10.4pt, weight: "bold", fill: pur)

  // MPF 活性（红色曲线：间期维持低水平，M 期急剧上升后骤降）
  seg(P(125, 612), P(1048, 612), lw: 2.8pt, color: red)
  let act = ((1048, 612), (1058, 570), (1072, 525), (1090, 480), (1110, 440), (1135, 405), (1160, 382), (1185, 368))
  poly(smooth(act).map(q => P(q.at(0), q.at(1))), lw: 2.8pt, color: red)
  seg(P(1185, 368), P(1185, 612), lw: 2.8pt, color: red)
  seg(P(1185, 612), P(1300, 612), lw: 2.8pt, color: red)

  // MPF 标签（“活性”为红色）与指向活性峰的弯箭头
  txt(P(140, 298), [MPF（细胞周期蛋白依赖性激酶）#text(fill: red)[活性]], size: 10.6pt, weight: "bold", anchor: "left")
  let arr = cubic_pts((930, 300), (1020, 292), (1108, 316), (1138, 352))
  poly(arr.map(q => P(q.at(0), q.at(1))), lw: 1.4pt, color: black)
  arrow(P(1133, 347), P(1160, 376), lw: 1.4pt, color: black, head: 15)

  // 左右纵轴标题
  txt(P(58, 390), "浓度", size: 10.5pt, weight: "bold", rot: -90deg)
  txt(P(1368, 360), "活性", size: 10.5pt, weight: "bold", fill: red, rot: 90deg)

  // 横轴：细胞周期各阶段
  txt(P(285, 700), "G1", size: 10.4pt, weight: "bold")
  txt(P(660, 700), "S", size: 10.4pt, weight: "bold")
  txt(P(980, 700), "G2", size: 10.4pt, weight: "bold")
  txt(P(1122, 700), "M", size: 10.4pt, weight: "bold")
  txt(P(690, 764), "时间（细胞周期阶段）", size: 11pt, weight: "bold")
})
