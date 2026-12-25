// 图 12.8 差分信号回路中的差模噪声（蓝色回路）
#import "./_kit.typ": *
#fig(731, 182, 13.0, u => {
  let bc = rgb("#1f4e9c")
  // 左右实线框
  rect(u, 22, 22, 194, 162, fill: white, stroke: 0.9pt + ink)
  rect(u, 590, 22, 676, 162, fill: white, stroke: 0.9pt + ink)
  txt(u, 108, 36, "差分信号源", size: 7pt)
  txt(u, 633, 36, "差分信号负载", size: 7pt)
  // 源
  circ(u, 82, 86, 17, stroke: 0.9pt + ink)
  ln(u, (82, 69), (82, 58), stroke: 0.8pt + ink)
  ln(u, (82, 103), (82, 134), stroke: 0.8pt + ink)
  txt(u, 32, 86, "$V_\"DM\"$", size: 7pt, anchor: "left")
  arr(u, (82, 86), (82, 102), t: 0.7pt, scale: 0.4)
  // 蓝色回路：上→右→下→左
  pl(u, ((82, 58), (594, 58), (594, 130), (82, 130), (82, 103)), stroke: 1.6pt + bc)
  // 箭头方向
  arr(u, (250, 58), (320, 58), col: bc, t: 1.4pt, scale: 0.6)
  arr(u, (594, 78), (594, 118), col: bc, t: 1.4pt, scale: 0.6)
  arr(u, (320, 130), (250, 130), col: bc, t: 1.4pt, scale: 0.6)
  // 蓝色文字
  txt(u, 400, 46, "正向电流信号线", size: 7pt, fill: bc, weight: "bold")
  txt(u, 400, 144, "返回当前信号线", size: 7pt, fill: bc, weight: "bold")
  txt(u, 400, 94, "差模噪声", size: 8pt, fill: bc, weight: "bold")
  // 负载 ZL
  rect(u, 630, 66, 646, 122, fill: white, stroke: 0.9pt + ink)
  txt(u, 652, 94, "$Z_L$", size: 7pt, anchor: "left")
  ln(u, (594, 58), (630, 58), stroke: 1.6pt + bc)
  ln(u, (630, 58), (630, 66), stroke: 1.6pt + bc)
  ln(u, (630, 122), (630, 130), stroke: 1.6pt + bc)
  ln(u, (630, 130), (594, 130), stroke: 1.6pt + bc)
  // 负载底部接地
  ln(u, (630, 130), (630, 152), stroke: 0.8pt + ink)
  ln(u, (620, 152), (640, 152), stroke: 0.9pt + ink)
  ln(u, (624, 157), (636, 157), stroke: 0.9pt + ink)
})
