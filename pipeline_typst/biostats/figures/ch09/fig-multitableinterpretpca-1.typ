#import "../_vec_common.typ": *
// 多表联合 PCA：代谢物/OTU 载荷与样本类型
#fig(1120, 560, 12 / 1120, P => {
  gpanel(P, 60, 40, 740, 500, xg: (150, 290, 440, 590, 700), yg: (80, 190, 300, 410, 480))
  // 左侧 PD 样本点（绿圆）与右侧 ST（橙三角）
  for k in range(10) {
    let x = 70 + 15 * calc.sin(k * 1.1) + k * 2
    let y = 250 + 45 * calc.cos(k * 0.9)
    draw.circle(P(x, y), radius: 3pt, fill: rgb("#7fc9b5"), stroke: none)
  }
  for k in range(8) {
    let x = 680 + 12 * calc.sin(k * 1.3)
    let y = 230 + 50 * calc.sin(k * 0.7)
    draw.line(P(x, y - 6), P(x - 5, y + 4), P(x + 5, y + 4), closed: true, fill: rgb("#e07b39"), stroke: none)
  }
  // 中部载荷块（绿色为 OTU，粉色为代谢物）
  let grn = rgb("#7fae3a")
  let pnk = rgb("#d97fa8")
  let labs = (
    ("F1a-B", 400, 100, grn), ("F1aqb", 490, 105, pnk), ("F2a-B", 490, 120, grn), ("F2b-B", 555, 130, grn),
    ("F1b-B", 520, 145, grn), ("F1a-B", 445, 155, grn), ("F2a-B", 520, 165, grn), ("F2c-B", 570, 170, grn),
    ("F2c-B", 480, 185, grn), ("F1b-B", 455, 215, grn), ("F2c-B", 590, 220, grn), ("F1b-B", 440, 245, grn),
    ("F2b-B", 505, 250, grn), ("F2c-B", 440, 275, grn), ("F1a-B", 430, 300, grn), ("F1c-B", 540, 295, grn),
    ("F2b-B", 500, 330, grn), ("F1b-B", 440, 345, grn), ("F2c-B", 530, 350, pnk), ("F1a-B", 470, 360, grn),
    ("F1b-B", 480, 375, grn), ("F2b-B", 420, 390, pnk), ("F2c-B", 480, 395, grn), ("F1a-B", 460, 430, grn),
    ("F2c-B", 470, 445, pnk), ("F1b-B", 490, 460, pnk), ("F2a-B", 445, 470, grn),
    ("F1a-B", 385, 165, pnk), ("F1a-B", 365, 235, pnk), ("F1a-B", 385, 255, pnk), ("F1a-B", 360, 195, grn),
  )
  for (s, x, y, c) in labs {
    t(P, x, y, s, size: 4.8pt, anchor: "center")
    draw.rect(P(x - 18, y + 2), P(x + 18, y + 12), fill: c.transparentize(55%), stroke: none)
  }
  // 图例
  t(P, 780, 60, [Sample Type], size: 9pt)
  draw.circle(P(790, 95), radius: 4pt, fill: rgb("#7fc9b5"), stroke: none)
  t(P, 805, 100, [PD], size: 8pt)
  draw.circle(P(790, 120), radius: 4pt, fill: rgb("#e07b39"), stroke: none)
  t(P, 805, 125, [ST], size: 8pt)
  t(P, 780, 180, [Feature Type], size: 9pt)
  draw.rect(P(785, 205), P(795, 215), fill: rgb("#9a9a9a"), stroke: none)
  t(P, 805, 213, [Metabolite], size: 8pt)
  draw.rect(P(785, 232), P(795, 242), fill: rgb("#bfbfbf"), stroke: none)
  t(P, 805, 240, [OTU], size: 8pt)
  t(P, 780, 290, [基因型], size: 9pt)
  draw.circle(P(790, 320), radius: 3.5pt, fill: black, stroke: none)
  t(P, 805, 325, [KO], size: 8pt)
  draw.line(P(790, 348), P(783, 360), P(797, 360), closed: true, fill: black, stroke: none)
  t(P, 805, 355, [WT], size: 8pt)
  t(P, 410, 540, [Axis1 [94% 方差]], size: 9pt, anchor: "center")
  t(P, 20, 270, [Axis2 [2% 方差]], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((150, [-3]), (290, [0]), (440, [3])) { t(P, x, 520, s, size: 8pt, anchor: "center") }
  for (y, s) in ((80, [2]), (190, [1]), (300, [0]), (410, [-1])) { t(P, 52, y, s, size: 8pt, anchor: "end") }
})
