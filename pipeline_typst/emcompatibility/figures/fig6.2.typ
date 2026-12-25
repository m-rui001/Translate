// 图 6.2 传输线上的驻波图样
#import "./_kit.typ": *
#fig(454, 167, 11.0, u => {
  // 坐标轴
  let ox = 42.0
  let oy = 138.0
  arr(u, (ox, oy), (330, oy), t: 0.8pt)
  arr(u, (ox, oy), (ox, 36), t: 0.8pt)
  txt(u, ox, 26, "电压[伏]", size: 7.5pt, anchor: "left")
  txt(u, 340, oy - 8, "方向", size: 7.5pt, anchor: "left")
  txt(u, 340, oy + 8, "传播 $z$ [m]", size: 7.5pt, anchor: "left")
  // 驻波包络（虚线）
  let ymax = 74.0
  let ymin = 110.0
  ln(u, (ox, ymax), (330, ymax), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, ymin), (385, ymin), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  txt(u, ox - 6, ymax, "$V_max$", size: 7pt, anchor: "right")
  txt(u, ox - 6, ymin, "$V_min$", size: 7pt, anchor: "right")
  // 驻波曲线：5 个波腹
  let ymid = (ymax + ymin) / 2
  let amp = (ymin - ymax) / 2
  let pts = range(0, 150).map(i => {
    let x = ox + 10 + i * 2.1
    (x, ymid - amp * calc.cos((x - 60) / 53.0 * 2 * calc.pi) * 1.0)
  })
  curve(u, pts, stroke: 1.0pt + blue)
  // 标注文字和指示虚线
  txt(u, 150, 42, "站立", size: 8pt, fill: blue)
  txt(u, 150, 58, "波浪纹", size: 8pt, fill: blue)
  ln(u, (160, 70), (178, 88), stroke: 0.5pt + blue, dash: (2pt, 2pt))
})
