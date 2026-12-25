// 图 11.1 导线的等效串联电阻与电感（内部电感 + 外部电感）
#import "./_kit.typ": *
#fig(443, 104, 11.0, u => {
  let y = 60.0
  // 引线
  ln(u, (18, y), (86, y), stroke: 0.9pt + ink)
  ln(u, (178, y), (452, y), stroke: 0.9pt + ink)
  // 电阻 R（空心矩形）
  rect(u, 86, 44, 178, 76, fill: white, stroke: 0.9pt + ink)
  txt(u, 132, 30, "$R$", size: 9pt)
  // 内部电感 L_int（实心黑块）
  rect(u, 258, 44, 338, 76, fill: ink, stroke: 0.9pt + ink)
  txt(u, 298, 30, "$L_\"int\"$", size: 9pt)
  // 外部电感 L_ext（实心黑块）
  rect(u, 378, 44, 455, 76, fill: ink, stroke: 0.9pt + ink)
  txt(u, 416, 30, "$L_\"ext\"$", size: 9pt)
  // 上方大括号与总电感公式
  curve(u, ((318, 14), (325, 8), (335, 6), (378, 6)), stroke: 0.7pt + ink)
  curve(u, ((378, 6), (425, 6), (435, 8), (442, 14)), stroke: 0.7pt + ink)
  txt(u, 378, 26, "", size: 7pt)
  txt(u, 378, -2, "", size: 7pt)
  txt(u, 378, 10, "$L = L_\"int\" + L_\"int\"$", size: 9pt)
})
