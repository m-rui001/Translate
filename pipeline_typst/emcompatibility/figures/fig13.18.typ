// 图 13.18 电缆屏蔽层的高频（电容）接地与低频/高频直接接地端接方式
#import "./_kit.typ": *
#fig(347, 178, 10.5, u => {
  let bc = rgb("#1f4e9c")
  // 电缆（斜向粗黑线）与屏蔽层（虚线椭圆筒）
  ln(u, (34, 124), (320, 44), stroke: 2.5pt + ink)
  // 屏蔽筒（虚线平行斜线 + 两端椭圆）
  pl(u, ((100, 110), (270, 42)), stroke: 1.0pt + ink)
  pl(u, ((98, 132), (268, 64)), stroke: 1.0pt + ink)
  curve(u, ((100, 110), (88, 118), (86, 128), (98, 132)), stroke: 1.0pt + ink)
  curve(u, ((270, 42), (282, 36), (286, 50), (268, 64)), stroke: 1.0pt + ink)
  // Conductor 标注
  txt(u, 20, 142, "指挥", size: 7pt)
  arr(u, (56, 136), (82, 126), col: ink, t: 0.5pt, scale: 0.3)
  // Cable shield 标注
  txt(u, 46, 60, "电缆屏蔽层", size: 7pt)
  arr(u, (118, 68), (140, 82), col: ink, t: 0.5pt, scale: 0.3)
  // 左端：电容接地
  ln(u, (186, 100), (186, 122), stroke: 1.0pt + ink)
  ln(u, (176, 122), (196, 122), stroke: 1.4pt + ink)
  ln(u, (176, 130), (196, 130), stroke: 1.4pt + ink)
  ln(u, (186, 130), (186, 150), stroke: 1.0pt + ink)
  ln(u, (176, 150), (196, 150), stroke: 1.2pt + ink)
  ln(u, (180, 155), (192, 155), stroke: 1.2pt + ink)
  ln(u, (184, 160), (188, 160), stroke: 1.2pt + ink)
  txt(u, 160, 136, "$C_G$", size: 8pt, anchor: "right")
  txt(u, 206, 134, "高频屏蔽端接至", size: 6.5pt, anchor: "left")
  txt(u, 206, 146, "接地（通过电容器）。", size: 6.5pt, anchor: "left")
  // 右端：直接接地
  ln(u, (302, 68), (302, 94), stroke: 1.6pt + ink)
  ln(u, (292, 94), (312, 94), stroke: 1.4pt + ink)
  ln(u, (296, 100), (308, 100), stroke: 1.4pt + ink)
  ln(u, (300, 106), (304, 106), stroke: 1.2pt + ink)
  txt(u, 318, 76, "高频和低频屏蔽", size: 6.5pt, anchor: "left")
  txt(u, 318, 88, "终止接地。", size: 6.5pt, anchor: "left")
})
