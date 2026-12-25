// 图 2.65 —— 财富与效用：风险厌恶（蓝）、风险中性（绿）、风险偏好（红）
// 原图：figures/2.65.png（761×750）
// 说明：三条曲线在 (1,1) 相交；虚线标出 x=1,2 与 y=1.0,1.4,2.0,4.0 参照。
#import "hug13_kit.typ": *

#fig(761, 750, wcm: 11.0, (u, P) => {
  let X(v) = 133 + v * 287
  let Y(v) = 640 - v * 144
  // 参照虚线
  let dash = "dashed"
  line(u, ((X(0), Y(1.0)), (X(1), Y(1.0))), color: ink, w: 1.7pt, dash: "dashed")
  line(u, ((X(0), Y(1.4)), (X(2), Y(1.4))), color: ink, w: 1.7pt, dash: "dashed")
  line(u, ((X(0), Y(2.0)), (X(2), Y(2.0))), color: ink, w: 1.7pt, dash: "dashed")
  line(u, ((X(0), Y(4.0)), (X(2), Y(4.0))), color: ink, w: 1.7pt, dash: "dashed")
  line(u, ((X(1), Y(0)), (X(1), Y(1.0))), color: ink, w: 1.7pt, dash: "dashed")
  line(u, ((X(2), Y(0)), (X(2), Y(4.0))), color: ink, w: 1.7pt, dash: "dashed")
  // 三条曲线
  let redd = ((0, 0.02), (0.25, 0.04), (0.5, 0.15), (0.75, 0.45), (0.9, 0.75), (1, 1.0), (1.1, 1.3), (1.25, 1.8), (1.4, 2.35), (1.5, 2.75), (1.7, 3.55), (2.0, 4.55))
  let grn = ((0, 0.0), (1, 1.0), (2, 2.05))
  let blu = ((0, 0.12), (0.1, 0.38), (0.25, 0.58), (0.5, 0.78), (0.75, 0.92), (1, 1.0), (1.25, 1.11), (1.5, 1.23), (2, 1.42))
  line(u, redd.map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 2.0pt)
  line(u, grn.map(p => (X(p.at(0)), Y(p.at(1)))), color: rgb("#00e000"), w: 2.0pt)
  line(u, blu.map(p => (X(p.at(0)), Y(p.at(1)))), color: blue, w: 2.0pt)
  // 坐标轴
  line(u, ((133, 15), (133, 645)), color: ink, w: 2.0pt)
  line(u, ((133, 645), (740, 645)), color: ink, w: 2.0pt)
  for (v, lab) in ((1.0, "1.0"), (1.4, "1.4"), (2.0, "2.0"), (4.0, "4.0")) {
    line(u, ((133, Y(v)), (125, Y(v))), color: ink, w: 1.5pt)
    txt(u, 115, Y(v), lab, size: 8.5pt, anchor: "east")
  }
  for v in (1, 2) {
    line(u, ((X(v), 645), (X(v), 655)), color: ink, w: 1.5pt)
    txt(u, X(v), 685, str(v), size: 8.5pt)
  }
  txt(u, 420, 725, [财富], size: 11pt)
  txt(u, 65, 330, [效用], size: 11pt, rot: -90deg)
})
