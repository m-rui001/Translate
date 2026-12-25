// 图 5.66　缺陷报告（问题单）状态转移图
// 原图：figures/5.66.png（773×648）
// 说明：绿色带箭头曲线表示状态转移，蓝色数字为转移概率/权重；
// 状态名为红色文字，位于顶部、中部与底部。
#import "kit_es.typ": *

// 带箭头的折线：在末点沿最后一段方向画两翼
#let carrow(P, pts, color: rgb("#00c000"), width: 1.3, head: 11, ang: 24deg) = {
  line(P, pts, color: color, width: width)
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let L = calc.sqrt(dx * dx + dy * dy)
  if L > 0 {
    let ux = dx / L
    let uy = dy / L
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    // 屏幕坐标 y 向下，翼线方向按相反方向旋转 ±ang
    let w1 = (b.at(0) - head * (ux * ca - uy * sa), b.at(1) - head * (ux * sa + uy * ca))
    let w2 = (b.at(0) - head * (ux * ca + uy * sa), b.at(1) - head * (-ux * sa + uy * ca))
    line(P, (b, w1), color: color, width: width)
    line(P, (b, w2), color: color, width: width)
  }
}

#let W = 773
#let H = 648
#escanvas(W, H, 10.5cm, (P, u) => {
  let gr = rgb("#00c000")
  let bl = rgb("#0000e6")
  let rd = rgb("#e00000")
  // 状态名
  T(P, 385, 42, "已提交", size: 11, fill: rd)
  T(P, 174, 322, "已接受", size: 11, fill: rd)
  T(P, 573, 325, "已拒绝", size: 11, fill: rd)
  T(P, 74, 612, "已合并", size: 11, fill: rd)
  T(P, 250, 612, "重新提交", size: 11, fill: rd)
  T(P, 483, 612, "已放弃", size: 11, fill: rd)
  T(P, 693, 612, "超时", size: 11, fill: rd)

  // 转移曲线（各点按原图轨迹取点）
  carrow(P, ((345, 62), (300, 130), (250, 200), (204, 288)), color: gr)
  carrow(P, ((196, 286), (270, 245), (320, 170), (362, 66)), color: gr)
  carrow(P, ((398, 66), (422, 150), (450, 220), (486, 278)), color: gr)
  carrow(P, ((432, 62), (500, 125), (555, 205), (588, 292)), color: gr)
  carrow(P, ((385, 78), (360, 200), (300, 400), (268, 572)), color: gr)
  carrow(P, ((150, 350), (110, 460), (78, 580)), color: gr)
  carrow(P, ((170, 350), (200, 470), (248, 575)), color: gr)
  carrow(P, ((408, 72), (445, 250), (482, 470), (484, 580)), color: gr)
  carrow(P, ((560, 350), (530, 430), (490, 575)), color: gr)
  carrow(P, ((568, 350), (650, 470), (690, 585)), color: gr)
  carrow(P, ((280, 575), (355, 485), (430, 400), (498, 420)), color: gr)

  // 已接受 ↔ 已拒绝 的两条水平弧线
  carrow(P, ((200, 310), (300, 288), (420, 292), (520, 318)), color: gr)
  carrow(P, ((520, 325), (420, 340), (300, 340), (205, 318)), color: gr)

  // 蓝色数值标注
  T(P, 510, 95, "0.1", size: 8.5, fill: bl)
  T(P, 475, 260, "12", size: 8.5, fill: bl)
  T(P, 184, 197, "54", size: 8.5, fill: bl)
  T(P, 307, 251, "0.48", size: 8.5, fill: bl)
  T(P, 397, 183, "0.098", size: 8.5, fill: bl)
  T(P, 221, 437, "31", size: 8.5, fill: bl)
  T(P, 50, 500, "47", size: 8.5, fill: bl)
  T(P, 292, 563, "8", size: 8.5, fill: bl)
  T(P, 322, 477, "11", size: 8.5, fill: bl)
  T(P, 492, 402, "0.81", size: 8.5, fill: bl)
  T(P, 453, 504, "1.2", size: 8.5, fill: bl)
  T(P, 505, 462, "2.8", size: 8.5, fill: bl)
})
