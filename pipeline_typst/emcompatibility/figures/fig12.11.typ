// 图 12.11 感性/磁耦合在差模回路中感应差模噪声电压 VnDM
#import "./_kit.typ": *
#fig(791, 294, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右虚线框
  dbox(u, 10, 84, 158, 226, col: ink, dash: (5pt, 3pt))
  dbox(u, 590, 84, 742, 226, col: ink, dash: (5pt, 3pt))
  txt(u, 84, 72, "差分信号源", size: 7pt)
  txt(u, 666, 72, "差分信号负载", size: 7pt)
  // 源
  circ(u, 88, 140, 16, stroke: 0.9pt + ink)
  ln(u, (88, 124), (88, 112), stroke: 0.9pt + ink)
  ln(u, (88, 156), (88, 170), stroke: 0.9pt + ink)
  txt(u, 42, 140, "$V_\"DM\"$", size: 7pt, anchor: "left")
  arr(u, (88, 140), (88, 156), t: 0.7pt, scale: 0.35)
  // 主回路
  ln(u, (88, 112), (120, 112), stroke: 0.9pt + ink)
  ln(u, (120, 112), (662, 112), stroke: 0.9pt + ink)
  ln(u, (662, 112), (662, 170), stroke: 0.9pt + ink)
  // 负载
  rect(u, 654, 128, 670, 176, fill: white, stroke: 0.9pt + ink)
  txt(u, 676, 152, "$Z_L$", size: 7pt, anchor: "left")
  ln(u, (662, 176), (662, 196), stroke: 0.9pt + ink)
  ln(u, (662, 196), (120, 196), stroke: 0.9pt + ink)
  ln(u, (120, 196), (120, 112), stroke: 0.9pt + ink)
  ln(u, (88, 170), (120, 170), stroke: 0.9pt + ink)
  // 蓝色耦合线圈（一圈圈斜椭圆）
  for i in range(0, 12) {
    let cx = 230 + i * 24
    let pts = range(0, 24).map(j => {
      let t = j / 24.0 * 2 * calc.pi
      (cx + 11 * calc.cos(t), 116 + 36 * calc.sin(t))
    })
    curve(u, pts, close: true, stroke: 1.2pt + bc)
  }
  txt(u, 372, 62, "电感/磁耦合", size: 8pt, fill: bc, weight: "bold")
  // 回路上的感应噪声源
  circ(u, 396, 182, 16, stroke: 1.2pt + bc)
  curve(u, ((388, 184), (392, 178), (400, 178), (404, 184)), stroke: 1.0pt + bc)
  arr(u, (356, 182), (378, 182), col: bc, t: 1.0pt, scale: 0.4)
  arr(u, (410, 182), (432, 182), col: bc, t: 1.0pt, scale: 0.4)
  // 标注
  txt(u, 270, 226, "差模", size: 7pt, fill: bc, weight: "bold")
  txt(u, 270, 238, "噪声电流 $I_\"nDM\"$", size: 7pt, fill: bc, weight: "bold")
  txt(u, 396, 216, "感应噪声", size: 7pt, fill: bc, weight: "bold")
  txt(u, 396, 228, "电压 $V_\"nDM\"$", size: 7pt, fill: bc, weight: "bold")
})
