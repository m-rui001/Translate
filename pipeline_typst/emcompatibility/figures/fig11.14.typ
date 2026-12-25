// 图 11.14 电容损耗角（ESR 与 -jX_C 构成的功率三角形，δe 为损耗角）
#import "./_kit.typ": *
#fig(199, 238, 8.5, u => {
  let ox = 78.0
  let oy = 208.0
  // 竖直分量 -jX_C
  ln(u, (ox, 46), (ox, oy), stroke: 1.1pt + ink)
  // 水平分量 ESR
  ln(u, (ox, 46), (144, 46), stroke: 1.1pt + ink)
  arr(u, (120, 46), (150, 46), col: rgb("#555555"), t: 1.0pt, scale: 0.55)
  // 斜边 |Z|
  ln(u, (ox, oy), (144, 46), stroke: 1.1pt + ink)
  arr(u, (135, 60), (149, 42), col: rgb("#555555"), t: 1.0pt, scale: 0.55)
  // 虚线
  ln(u, (144, 46), (144, oy), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  ln(u, (ox, oy), (144, oy), stroke: 0.6pt + gray, dash: (4pt, 3pt))
  // 损耗角 δe
  curve(u, ((ox, 168), (94, 178), (102, 192)), stroke: 0.9pt + blue)
  arr(u, (98, 188), (103, 194), col: blue, t: 0.9pt, scale: 0.4)
  txt(u, 102, 172, "$delta_e$", size: 9pt, fill: blue, anchor: "left")
  // 标注
  txt(u, 152, 36, "等效串联电阻[$Omega$]", size: 8pt, anchor: "left")
  txt(u, 34, 176, "$-jX_C$ [$Omega$]", size: 8pt, anchor: "right")
  txt(u, 152, 214, "$|Z|$ [$Omega$]", size: 8pt, anchor: "left")
  txt(u, 108, 228, "", size: 7pt)
})
