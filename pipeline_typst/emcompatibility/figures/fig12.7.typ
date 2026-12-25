// 图 12.7 差分信号回路的共模电压与差模电压（Z1、Z2、Z_CM 与 h 定义）
#import "./_kit.typ": *
#fig(595, 165, 12.5, u => {
  let dk = rgb("#222222")
  // 左右虚线框
  dbox(u, 8, 40, 100, 116, col: dk, dash: (4pt, 3pt))
  dbox(u, 228, 40, 330, 116, col: dk, dash: (4pt, 3pt))
  txt(u, 52, 28, "差分信号源", size: 6.5pt)
  txt(u, 280, 28, "差分信号负载", size: 6.5pt)
  // 源
  circ(u, 52, 78, 14, stroke: 0.9pt + ink)
  txt(u, 24, 70, "$V_\"source\"$", size: 6pt, anchor: "left")
  ln(u, (52, 64), (52, 56), stroke: 0.8pt + ink)
  ln(u, (52, 92), (52, 100), stroke: 0.8pt + ink)
  // 两条导线
  ln(u, (52, 56), (92, 56), stroke: 0.9pt + ink)
  ln(u, (92, 56), (342, 56), stroke: 0.9pt + ink)
  ln(u, (52, 100), (92, 100), stroke: 0.9pt + ink)
  ln(u, (92, 100), (342, 100), stroke: 0.9pt + ink)
  txt(u, 80, 48, "指挥1", size: 6pt)
  txt(u, 80, 116, "指挥2", size: 6pt)
  // 负载
  rect(u, 342, 58, 358, 98, fill: white, stroke: 0.8pt + ink)
  txt(u, 364, 78, "$Z_\"load\"$", size: 6pt, anchor: "left")
  ln(u, (342, 56), (342, 58), stroke: 0.8pt + ink)
  ln(u, (342, 98), (342, 100), stroke: 0.8pt + ink)
  // 电流箭头
  arr(u, (118, 56), (138, 56), t: 0.7pt)
  txt(u, 128, 46, "$I_1$", size: 6.5pt)
  arr(u, (118, 100), (138, 100), t: 0.7pt)
  txt(u, 128, 112, "$I_2$", size: 6.5pt)
  // h 标注
  txt(u, 118, 32, "$h = Z_1 \\/ (Z_1 + Z_2)$", size: 6.5pt)
  // 中间节点
  circ(u, 138, 56, 2.8, fill: ink)
  circ(u, 138, 100, 2.8, fill: ink)
  // 支路 Z2
  ln(u, (138, 100), (138, 110), stroke: 0.8pt + ink)
  rect(u, 130, 110, 146, 136, fill: white, stroke: 0.8pt + ink)
  txt(u, 148, 122, "$Z_2$", size: 6.5pt, anchor: "left")
  ln(u, (138, 136), (138, 148), stroke: 0.8pt + ink)
  ln(u, (128, 148), (148, 148), stroke: 0.9pt + ink)
  ln(u, (132, 153), (144, 153), stroke: 0.9pt + ink)
  txt(u, 150, 116, "$V_2$", size: 6.5pt, anchor: "left")
  // 支路 Z1
  ln(u, (166, 100), (166, 110), stroke: 0.8pt + ink)
  rect(u, 158, 110, 174, 136, fill: white, stroke: 0.8pt + ink)
  txt(u, 176, 122, "$Z_1$", size: 6.5pt, anchor: "left")
  ln(u, (166, 136), (166, 148), stroke: 0.8pt + ink)
  ln(u, (156, 148), (176, 148), stroke: 0.9pt + ink)
  ln(u, (160, 153), (172, 153), stroke: 0.9pt + ink)
  // Vdm 标注
  ln(u, (138, 56), (138, 100), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 144, 74, "$V_\"DM\"$", size: 6.5pt, anchor: "left")
  // V1 标注
  ln(u, (166, 56), (166, 100), stroke: 0.5pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.25))
  txt(u, 172, 74, "$V_1$", size: 6.5pt, anchor: "left")
  // Vcm 标注与地
  ln(u, (208, 100), (208, 120), stroke: 0.8pt + ink)
  ln(u, (198, 120), (218, 120), stroke: 0.9pt + ink)
  ln(u, (202, 125), (214, 125), stroke: 0.9pt + ink)
  txt(u, 222, 120, "$V_\"CM\" = h V_1 + (1-h) V_2$", size: 6.5pt, anchor: "left")
})
