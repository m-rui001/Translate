// 图 6.2　硬件/软件依赖与使用关系的有向图（节点数值为计数）
// 原图：figures/6.2.png（642×922）
// 说明：绿色箭头表示指向/使用关系，蓝色数字标注在边旁；节点文字为红色，
// 括号内为对应计数。
#import "kit_es.typ": *

#let carrow(P, pts, color: rgb("#00c000"), width: 1.2, head: 10, ang: 24deg) = {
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
    let w1 = (b.at(0) - head * (ux * ca - uy * sa), b.at(1) - head * (ux * sa + uy * ca))
    let w2 = (b.at(0) - head * (ux * ca + uy * sa), b.at(1) - head * (-ux * sa + uy * ca))
    line(P, (b, w1), color: color, width: width)
    line(P, (b, w2), color: color, width: width)
  }
}

#let W = 642
#let H = 922
#escanvas(W, H, 8.5cm, (P, u) => {
  let gr = rgb("#00c000")
  let bl = rgb("#0000e6")
  let rd = rgb("#e00000")
  // 节点文字
  T(P, 215, 56, "OpenSSL", size: 9, fill: rd)
  T(P, 393, 42, "BouncyCastle", size: 9, fill: rd)
  T(P, 393, 76, "(176)", size: 9, fill: rd)
  T(P, 135, 200, "其他", size: 9, fill: rd)
  T(P, 135, 238, "项目", size: 9, fill: rd)
  T(P, 494, 218, "Linux", size: 9, fill: rd)
  T(P, 545, 360, "硬件", size: 9, fill: rd)
  T(P, 545, 398, "开发者", size: 9, fill: rd)
  T(P, 302, 380, "Google", size: 9, fill: rd)
  T(P, 302, 520, "设备制造商", size: 9, fill: rd)
  T(P, 305, 556, "(402)", size: 9, fill: rd)
  T(P, 500, 685, "网络运营商", size: 9, fill: rd)
  T(P, 500, 721, "(1,650)", size: 9, fill: rd)
  T(P, 300, 850, "设备", size: 9, fill: rd)
  T(P, 300, 888, "(24,600)", size: 9, fill: rd)

  // 有向边
  carrow(P, ((225, 80), (255, 180), (285, 350)), color: gr)
  carrow(P, ((385, 78), (350, 220), (318, 356)), color: gr)
  carrow(P, ((165, 255), (225, 300), (288, 355)), color: gr)
  carrow(P, ((485, 240), (400, 305), (325, 358)), color: gr)
  carrow(P, ((522, 244), (538, 290), (536, 338)), color: gr)
  carrow(P, ((530, 365), (430, 365), (320, 366)), color: gr)
  carrow(P, ((300, 402), (300, 450), (301, 500)), color: gr)
  carrow(P, ((335, 552), (395, 600), (452, 652)), color: gr)
  carrow(P, ((316, 560), (306, 690), (304, 826)), color: gr)
  carrow(P, ((452, 715), (390, 785), (332, 850)), color: gr)

  // 蓝色标注
  T(P, 247, 265, "52", size: 9, fill: bl)
  T(P, 318, 245, "6", size: 9, fill: bl)
  T(P, 332, 295, "602", size: 9, fill: bl)
  T(P, 286, 494, "20", size: 9, fill: bl)
  T(P, 333, 775, "1650", size: 9, fill: bl)
})
