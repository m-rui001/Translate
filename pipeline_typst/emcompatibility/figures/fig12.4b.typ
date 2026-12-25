// 图 12.4b 平行导线间容性耦合的分布参数示意（C1G、C12、C2G、R、V1、Vn）
#import "./_kit.typ": *
#fig(246, 169, 9.0, u => {
  let y1 = 92.0
  let y2 = 128.0
  // 上方噪声源导线
  ln(u, (58, 66), (206, 46), stroke: 1.4pt + ink)
  // 下方受扰导线
  ln(u, (62, 122), (186, 104), stroke: 1.4pt + ink)
  // 源 V1（左侧）与地
  circ(u, 66, 106, 9, stroke: 0.8pt + ink)
  curve(u, ((60, 108), (64, 102), (69, 102), (73, 108)), stroke: 0.7pt + ink)
  txt(u, 80, 108, "$V_1$", size: 6.5pt, anchor: "left")
  ln(u, (66, 115), (66, 140), stroke: 0.8pt + ink)
  ln(u, (56, 140), (76, 140), stroke: 0.9pt + ink)
  ln(u, (60, 145), (72, 145), stroke: 0.9pt + ink)
  ln(u, (64, 150), (68, 150), stroke: 0.9pt + ink)
  // 电容 C1G（左侧竖直支路）
  ln(u, (92, 88), (92, 112), stroke: 0.8pt + ink)
  ln(u, (82, 112), (102, 112), stroke: 1.2pt + ink)
  ln(u, (82, 120), (102, 120), stroke: 1.2pt + ink)
  ln(u, (92, 120), (92, 140), stroke: 0.8pt + ink)
  ln(u, (82, 140), (102, 140), stroke: 0.9pt + ink)
  ln(u, (86, 145), (98, 145), stroke: 0.9pt + ink)
  txt(u, 104, 102, "$C_\"1G\"$", size: 6.5pt, anchor: "left")
  // 电容 C12（跨接）
  ln(u, (126, 84), (126, 98), stroke: 0.8pt + ink)
  ln(u, (120, 98), (132, 98), stroke: 1.2pt + ink)
  ln(u, (120, 104), (132, 104), stroke: 1.2pt + ink)
  ln(u, (126, 104), (126, 114), stroke: 0.8pt + ink)
  txt(u, 136, 94, "$C_\"12\"$", size: 6.5pt, anchor: "left")
  // 噪声电流 In
  arr(u, (104, 78), (122, 74), t: 0.7pt)
  txt(u, 106, 86, "$I_n$", size: 6.5pt)
  // 受扰回路：R、C2G
  ln(u, (150, 110), (150, 128), stroke: 0.8pt + ink)
  rect(u, 144, 128, 156, 152, fill: white, stroke: 0.8pt + ink)
  txt(u, 160, 140, "$R$", size: 6.5pt, anchor: "left")
  ln(u, (150, 152), (150, 158), stroke: 0.8pt + ink)
  ln(u, (140, 158), (160, 158), stroke: 0.9pt + ink)
  ln(u, (144, 163), (156, 163), stroke: 0.9pt + ink)
  ln(u, (148, 168), (152, 168), stroke: 0.9pt + ink)
  // C2G
  ln(u, (174, 104), (174, 122), stroke: 0.8pt + ink)
  ln(u, (164, 122), (184, 122), stroke: 1.2pt + ink)
  ln(u, (164, 130), (184, 130), stroke: 1.2pt + ink)
  ln(u, (174, 130), (174, 148), stroke: 0.8pt + ink)
  ln(u, (164, 148), (184, 148), stroke: 0.9pt + ink)
  ln(u, (168, 153), (180, 153), stroke: 0.9pt + ink)
  txt(u, 188, 114, "$C_\"2G\"$", size: 6.5pt, anchor: "left")
  // Vn 蓝色箭头
  ln(u, (158, 112), (158, 132), stroke: 1.2pt + rgb("#1f6fb2"), mark: (end: "stealth", scale: 0.45, fill: rgb("#1f6fb2")))
  txt(u, 162, 124, "$V_n$", size: 6.5pt, fill: rgb("#1f6fb2"), anchor: "left")
  // 文字标注
  txt(u, 126, 32, "电路 1 = 噪声源", size: 7pt)
  txt(u, 186, 84, "电路 2 = 受害者", size: 7pt, anchor: "left")
})
