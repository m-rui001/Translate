// 图 11.37 巴伦（平衡-不平衡转换）的原理与共模扼流圈实现
#import "./_kit.typ": *
#fig(686, 344, 12.5, u => {
  let bc = rgb("#2f6fa8")
  // ---------- 左上：变压器型巴伦 ----------
  // 初级线圈与 Z1
  ln(u, (212, 42), (212, 154), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let y = 54 + i * 20
    curve(u, ((212, y), (200, y + 4), (200, y + 10), (212, y + 14)), stroke: 1.4pt + bc)
  }
  txt(u, 190, 78, "$Z_1$", size: 7pt, anchor: "right")
  txt(u, 228, 92, "$N_1$", size: 7pt, anchor: "left")
  // 铁芯双线
  ln(u, (232, 40), (232, 156), stroke: 0.7pt + ink)
  ln(u, (238, 40), (238, 156), stroke: 0.7pt + ink)
  // 次级
  ln(u, (258, 42), (258, 154), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let y = 54 + i * 20
    curve(u, ((258, y), (270, y + 4), (270, y + 10), (258, y + 14)), stroke: 1.4pt + bc)
  }
  txt(u, 282, 78, "$Z_2$", size: 7pt, anchor: "left")
  txt(u, 282, 104, "$N_2$", size: 7pt, anchor: "left")
  // 同名端圆点
  circ(u, 220, 48, 3.5, fill: bc)
  circ(u, 250, 48, 3.5, fill: bc)
  // 连线和标注
  ln(u, (176, 42), (212, 42), stroke: 0.9pt + ink)
  ln(u, (176, 154), (212, 154), stroke: 0.9pt + ink)
  ln(u, (258, 42), (300, 42), stroke: 0.9pt + ink)
  ln(u, (258, 154), (300, 154), stroke: 0.9pt + ink)
  ln(u, (176, 42), (176, 154), stroke: 0.9pt + ink)
  txt(u, 90, 96, "单端信号", size: 7pt)
  txt(u, 90, 110, "（不平衡）", size: 7pt)
  txt(u, 354, 96, "差分信号", size: 7pt)
  txt(u, 354, 110, "（平衡）", size: 7pt)
  // 箭头与地
  arr(u, (192, 48), (212, 48), t: 0.7pt)
  arr(u, (212, 148), (192, 148), t: 0.7pt)
  ln(u, (176, 154), (176, 176), stroke: 0.9pt + ink)
  ln(u, (164, 176), (188, 176), stroke: 1.0pt + ink)
  ln(u, (169, 182), (183, 182), stroke: 1.0pt + ink)
  ln(u, (174, 188), (178, 188), stroke: 1.0pt + ink)
  arr(u, (258, 48), (238, 48), t: 0.7pt)
  arr(u, (238, 148), (258, 148), t: 0.7pt)

  // ---------- 右上：自耦变压器型巴伦 ----------
  // 单端输入（地-信号）
  txt(u, 810, 90, "单端", size: 7pt, anchor: "left")
  txt(u, 810, 104, "信号", size: 7pt, anchor: "left")
  txt(u, 810, 118, "（不平衡）", size: 7pt, anchor: "left")
  // 初级（左侧）
  ln(u, (670, 42), (670, 154), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let y = 54 + i * 20
    curve(u, ((670, y), (658, y + 4), (658, y + 10), (670, y + 14)), stroke: 1.4pt + bc)
  }
  ln(u, (640, 42), (670, 42), stroke: 0.9pt + ink)
  ln(u, (640, 154), (670, 154), stroke: 0.9pt + ink)
  // 地
  ln(u, (640, 42), (640, 112), stroke: 0.9pt + ink)
  ln(u, (628, 112), (652, 112), stroke: 1.0pt + ink)
  ln(u, (633, 118), (647, 118), stroke: 1.0pt + ink)
  ln(u, (638, 124), (642, 124), stroke: 1.0pt + ink)
  txt(u, 640, 142, "", size: 7pt)
  // 次级双线（右侧）
  ln(u, (700, 42), (700, 154), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let y = 54 + i * 20
    curve(u, ((700, y), (712, y + 4), (712, y + 10), (700, y + 14)), stroke: 1.4pt + bc)
  }
  txt(u, 720, 58, "$N_1$", size: 7pt, anchor: "left")
  txt(u, 720, 142, "$N_2$", size: 7pt, anchor: "left")
  ln(u, (700, 42), (750, 42), stroke: 0.9pt + ink)
  ln(u, (700, 154), (750, 154), stroke: 0.9pt + ink)
  arr(u, (732, 42), (750, 42), t: 0.7pt)
  arr(u, (750, 154), (732, 154), t: 0.7pt)
  arr(u, (718, 44), (744, 44), t: 0.7pt)
  arr(u, (744, 152), (718, 152), t: 0.7pt)
  txt(u, 758, 96, "差分信号", size: 7pt, anchor: "left")
  txt(u, 758, 110, "（平衡）", size: 7pt, anchor: "left")

  // ---------- 下方：共模扼流圈型巴伦 ----------
  let cy = 258.0
  // 输入引线与地
  ln(u, (212, cy - 34), (260, cy - 34), stroke: 0.9pt + ink)
  ln(u, (212, cy + 34), (260, cy + 34), stroke: 0.9pt + ink)
  ln(u, (212, cy + 34), (212, cy + 62), stroke: 0.9pt + ink)
  ln(u, (200, cy + 62), (224, cy + 62), stroke: 1.0pt + ink)
  ln(u, (205, cy + 68), (219, cy + 68), stroke: 1.0pt + ink)
  ln(u, (210, cy + 74), (214, cy + 74), stroke: 1.0pt + ink)
  txt(u, 120, cy - 30, "单端信号", size: 7pt)
  txt(u, 120, cy - 16, "（不平衡）", size: 7pt)
  // 两绕组（上 N2，下 N1）
  ln(u, (260, cy - 34), (260, cy + 34), stroke: 0.9pt + ink)
  ln(u, (260, cy + 34), (260, cy + 22), stroke: 0.9pt + ink)
  for i in range(0, 4) {
    let x = 264 + i * 24
    curve(u, ((x, cy - 34), (x + 6, cy - 46), (x + 18, cy - 46), (x + 24, cy - 34)), stroke: 1.4pt + bc)
    curve(u, ((x, cy + 34), (x + 6, cy + 46), (x + 18, cy + 46), (x + 24, cy + 34)), stroke: 1.4pt + bc)
  }
  txt(u, 258, cy - 56, "$N_2$", size: 7pt, anchor: "right")
  txt(u, 258, cy + 56, "$N_1$", size: 7pt, anchor: "right")
  // 同名端
  circ(u, 328, cy - 40, 3.5, fill: bc)
  circ(u, 328, cy + 28, 3.5, fill: bc)
  // 输出
  ln(u, (360, cy - 34), (392, cy - 34), stroke: 0.9pt + ink)
  ln(u, (360, cy + 34), (392, cy + 34), stroke: 0.9pt + ink)
  ln(u, (392, cy - 34), (392, cy - 60), stroke: 0.9pt + ink)
  ln(u, (392, cy + 34), (392, cy + 60), stroke: 0.9pt + ink)
  arr(u, (392, cy - 60), (360, cy - 60), t: 0.7pt)
  arr(u, (360, cy + 60), (392, cy + 60), t: 0.7pt)
  // 电流标注
  arr(u, (338, cy - 34), (346, cy - 34), t: 0.6pt)
  txt(u, 350, cy - 46, "$I_2$", size: 7pt)
  arr(u, (346, cy + 34), (338, cy + 34), t: 0.6pt)
  txt(u, 350, cy + 46, "$I_1$", size: 7pt)
  // Z1/Z2
  ln(u, (276, cy), (360, cy), stroke: 0.6pt + bc, dash: (2pt, 2pt))
  txt(u, 286, cy - 10, "$Z_2$", size: 7pt, fill: bc)
  txt(u, 286, cy + 14, "$Z_1$", size: 7pt, fill: bc)
  // 右侧标注
  txt(u, 470, cy - 14, "差分信号", size: 7pt)
  txt(u, 470, cy, "（平衡）", size: 7pt)
})
