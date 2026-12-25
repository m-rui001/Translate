// 图 19.11 MPF 活性调节（cdk、cyclin 浓度与 MPF 活性随细胞周期变化）
#import "_kit.typ": *

#fig(1433, 817, (u, P) => {
  let fs(n) = fpt(n, u) * 0.6135
  let red = rgb(235, 20, 20)
  let pur = rgb(120, 40, 180)
  let grn = rgb(40, 140, 40)
  txt(P(716, 42), "MPF 活性的调节", size: fs(64), weight: "bold")
  // 坐标轴
  seg(P(120, 100), P(120, 650), lw: 4pt, color: black)
  seg(P(120, 650), P(1320, 650), lw: 4pt, color: black)
  seg(P(1320, 100), P(1320, 650), lw: 4pt, color: black)
  // cdk 水平线（绿色）
  seg(P(122, 205), P(1280, 205), lw: 5pt, color: grn)
  txt(P(420, 168), "[cdk]", size: fs(46), weight: "bold")
  // cyclin 曲线（紫）
  let cyc = ((125, 625), (240, 605), (360, 580), (480, 560), (620, 540), (760, 510), (900, 480), (930, 460), (980, 430), (1060, 405), (1140, 395), (1200, 480), (1235, 615), (1270, 610))
  poly(cyc.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: pur)
  txt(P(650, 500), "[细胞周期蛋白]", size: fs(48), weight: "bold", fill: pur)
  // 红线：MPF 活性
  let mmpf = ((125, 600), (360, 600), (600, 600), (900, 595), (1030, 592), (1055, 560), (1075, 480), (1100, 420), (1135, 380), (1170, 362), (1185, 300), (1190, 560), (1280, 570))
  poly(mmpf.map(t => P(t.at(0), t.at(1))), lw: 5pt, color: red)
  txt(P(130, 320), "MPF（细胞周期蛋白依赖性激酶）", size: fs(44), weight: "bold", anchor: "left")
  txt(P(940, 320), "活动", size: fs(44), weight: "bold", fill: red, anchor: "left")
  // 指向活性峰的弯箭头
  bez((P(1090, 290), P(1110, 300), P(1130, 330), P(1145, 355)), lw: 3pt, color: black)
  arrow(P(1138, 345), P(1148, 362), lw: 3pt, color: black, head: 12)
  // 轴文字
  txt(P(58, 375), "浓度", size: fs(46), weight: "bold", rot: -90deg)
  txt(P(1355, 300), "活动", size: fs(46), weight: "bold", fill: red, rot: 90deg)
  // 横轴标签
  txt(P(295, 700), "G1", size: fs(46), weight: "bold")
  txt(P(665, 700), "S", size: fs(46), weight: "bold")
  txt(P(1010, 700), "G2", size: fs(46), weight: "bold")
  txt(P(1145, 700), "M", size: fs(46), weight: "bold")
  txt(P(760, 765), "时间（细胞周期的阶段）", size: fs(52), weight: "bold")
})
