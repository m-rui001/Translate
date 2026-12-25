// 图 6.12 EMI 接收机中频滤波器输出与两种检波结果（峰值/准峰值/平均值）
#import "./_kit.typ": *
#fig(528, 217, 11.5, u => {
  let ox = 30.0
  let oy = 195.0
  arr(u, (ox, oy), (505, oy), t: 0.8pt)
  arr(u, (ox, oy), (ox, 35), t: 0.8pt)
  txt(u, ox - 4, 28, "中频滤波器", size: 7.5pt, anchor: "left")
  txt(u, ox - 4, 42, "输出[V]", size: 7.5pt, anchor: "left")
  txt(u, 505, oy + 16, "时间[秒]", size: 7.5pt, anchor: "right")
  // 检波曲线
  // 黑色：峰值检波（跟随脉冲包络）
  let peak = ((38, 193), (52, 180), (68, 130), (92, 92), (110, 90), (130, 88), (150, 135), (165, 137), (180, 130), (200, 145), (215, 142), (235, 190), (248, 100), (255, 92), (275, 90), (300, 95), (305, 160), (320, 184), (335, 189), (350, 193))
  // 先画各检波水平/平滑曲线
  // 蓝色峰值平台
  ln(u, (92, 92), (300, 92), stroke: 0.9pt + rgb("#1f6fb2"))
  txt(u, 352, 87, "峰值", size: 6.5pt, fill: rgb("#1f6fb2"), anchor: "left")
  // 灰色准峰值
  curve(u, ((95, 92), (160, 96), (200, 104), (255, 114), (300, 122)), stroke: 0.8pt + gray)
  txt(u, 352, 108, "准峰值", size: 6.5pt, fill: gray, anchor: "left")
  ln(u, (300, 92), (348, 90), stroke: 0.4pt + gray)
  ln(u, (300, 122), (348, 112), stroke: 0.4pt + gray)
  // 紫色 RMS/平均
  ln(u, (30, 140), (312, 140), stroke: 0.9pt + rgb("#8e5aa8"))
  txt(u, 352, 140, "均方根值", size: 6.5pt, fill: rgb("#8e5aa8"), anchor: "left")
  ln(u, (30, 152), (312, 152), stroke: 0.9pt + rgb("#5aa85a"))
  txt(u, 352, 158, "平均值", size: 6.5pt, fill: rgb("#3c8c3c"), anchor: "left")
  // 橙色连续移动平均
  curve(u, ((40, 193), (75, 176), (110, 150), (140, 150), (172, 145), (200, 155), (230, 162), (262, 108), (285, 132), (310, 170), (340, 192)), stroke: 0.9pt + orange)
  txt(u, 352, 176, "连续移动平均线", size: 6.5pt, fill: orange, anchor: "left")
  // 黑色峰值包络
  curve(u, peak, stroke: 1.1pt + ink)
  // dwell time 虚线
  ln(u, (320, 84), (320, oy), stroke: 0.6pt + ink, dash: (5pt, 3pt))
  txt(u, 320, oy + 14, "停留时间", size: 6.5pt)
  // 黄色高亮块（峰值时刻附近）近似
  rect(u, 316, 120, 323, 190, fill: rgb("#f2e6a0"))
})
