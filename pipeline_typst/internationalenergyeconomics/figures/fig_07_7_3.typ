// ============================================================
// 图 7.3：核电生产成本与投资成本构成（法语标签，双圆环图）
// 原图 882×443 px；左：Coût de production；右：Coût d'investissement
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.04cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 882
#let H = 443

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: rgb("#f4f4f4"))
  // 两张白底圆角卡片
  rect(8, 10, 382, 326, fill: white, radius: 0.08)
  rect(388, 6, 476, 428, fill: white, radius: 0.08)
  let nv = rgb("#1f2c5c")
  let cblue = rgb("#1f6fb5")
  let lblue = rgb("#3f86c8")
  let grn = rgb("#6cb36c")
  let lgrn = rgb("#8fc98a")
  let ygrn = rgb("#a3c532")
  let organ = rgb("#ee9b2f")
  let ortxt = rgb("#e07b24")

  // ---------- 左：生产成本圆环 ----------
  txt(199, 32, "生产成本", size: 12pt, fill: ortxt, weight: "bold")
  let cx = 211.0
  let cy = 210.0
  let ro = 100.0
  let ri = 57.0
  // 圆环：Total Capital 62%、Fuel 9%、O&M 29%
  wedge(cx, cy, ro, -90, -90 + 360 * 0.62, nv)
  wedge(cx, cy, ro, -90 + 360 * 0.62, -90 + 360 * 0.71, cblue)
  wedge(cx, cy, ro, -90 + 360 * 0.71, 270, lblue)
  circ(cx, cy, ri, fill: white)
  // 标签
  txt(333, 186, "总资本", size: 8.5pt, fill: ink, anchor: "west")
  txt(333, 202, "投资", size: 8.5pt, fill: ink, anchor: "west")
  txt(333, 218, "成本", size: 8.5pt, fill: ink, anchor: "west")
  txt(70, 200, "燃料成本", size: 8.5pt, fill: ink, anchor: "east")
  txt(78, 106, "运维", size: 8.5pt, fill: ink, anchor: "east")
  // 指向右图的蓝色弯箭头
  draw.line((262, -106), (276, -84), (276, -58), (350, -58), stroke: (paint: lblue, thickness: 8pt), line-cap: "round", mark: (end: "stealth", scale: 0.9, fill: lblue))

  // ---------- 右：投资成本圆环 ----------
  txt(640, 32, "投资成本", size: 12pt, fill: ortxt, weight: "bold")
  let cx2 = 643.0
  let cy2 = 232.0
  let ro2 = 192.0
  let ri2 = 96.0
  // 外环各段（自正上方顺时针）
  let segs = (
    (0.00, 0.58, nv),
    (0.58, 0.64, cblue),
    (0.64, 0.68, lblue),
    (0.68, 0.75, grn),
    (0.75, 0.98, lgrn),
    (0.98, 1.00, ygrn),
  )
  for (a0, a1, col) in segs {
    wedge(cx2, cy2, ro2, -90 + 360 * a0, -90 + 360 * a1, col)
  }
  // 内圆：白底 + 橙色 Overnight Cost 扇形（0°→约 100°）
  circ(cx2, cy2, ri2, fill: white)
  wedge(cx2, cy2, ri2, -90, -90 + 100, organ)
  txt(640, 255, "隔夜成本", size: 8.5pt, fill: ink, weight: "bold")
  // 外环标签
  txt(720, 58, "退役", size: 8pt, fill: ink)
  txt(476, 92, "建设期利息", size: 8pt, fill: ink)
  txt(433, 232, "不可预见费", size: 8pt, fill: ink)
  txt(423, 292, "业主成本", size: 8pt, fill: ink)
  txt(414, 355, "AE工程成本", size: 8pt, fill: ink)
  txt(700, 428, "建设成本", size: 8pt, fill: ink)
})
