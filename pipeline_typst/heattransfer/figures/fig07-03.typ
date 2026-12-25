// 图 7.3 管内流动在均匀壁面热流与均匀壁温下的热行为（热充分发展区）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1670
#let ph = 1126
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ============ 左上：q_w = constant ============
  arrow((130, 650), (715, 650), stroke: 3.0pt)
  arrow((130, 650), (130, 85), stroke: 3.0pt)
  L(100, 75, [T 或 q], size: 13pt)
  L(145, 690, [0], size: 12pt)
  L(690, 678, [x], size: 13pt)
  L(82, 640, $T_infinity$, size: 12pt)
  draw.line(P(130, 285), P(765, 285), stroke: 2.4pt, dash: (30pt, 12pt))
  L(92, 285, $q_w$, size: 13pt)
  // Tw：陡升后线性（热充分发展斜率）
  let tw = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 130 + 570 * s
    let y = 650 - 540 * (0.30 * (1 - calc.exp(-11 * s)) + 0.70 * s + 0.08 * s)
    tw = tw + (P(x, y),)
  }
  draw.line(..tw, stroke: 2.4pt)
  // Tb：线性
  draw.line(P(130, 650), P(700, 125), stroke: 2.4pt)
  // x_e_t 竖线
  draw.line(P(258, 150), P(258, 650), stroke: 2.2pt, dash: (20pt, 12pt))
  L(258, 675, $x_(e_t)$, size: 13pt)
  // 标注
  L(560, 400, [壁面温度 $T_w$], size: 12pt, anchor: "start")
  draw.line(P(525, 385), P(430, 340), stroke: 2.0pt)
  arrow((525, 385), (470, 300), stroke: 2.0pt)
  L(560, 505, [主流温度 $T_b$], size: 12pt, anchor: "start")
  draw.line(P(520, 490), P(420, 440), stroke: 2.0pt)
  arrow((520, 490), (440, 468), stroke: 2.0pt)
  draw.rect(P(200, 100), P(460, 170), stroke: 2.4pt)
  L(330, 135, $q_w = "常数"$, size: 14pt)

  // ============ 右上：T_w = constant ============
  arrow((895, 650), (1640, 650), stroke: 3.0pt)
  arrow((895, 650), (895, 85), stroke: 3.0pt)
  L(865, 75, [T 或 q], size: 13pt)
  L(880, 690, [0], size: 12pt)
  L(1655, 678, [x], size: 13pt)
  L(855, 640, $T_infinity$, size: 12pt)
  // T_w 水平线
  draw.line(P(895, 320), P(1665, 315), stroke: 2.4pt)
  L(875, 320, $T_w$, size: 13pt)
  // T_b 上升并趋于 Tw
  let tb = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 895 + 750 * s
    let y = 650 - 335 * (1 - calc.exp(-4.5 * s)) / (1 - calc.exp(-4.5))
    tb = tb + (P(x, y),)
  }
  draw.line(..tb, stroke: 2.4pt)
  // q_w 衰减虚线
  let qw = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 895 + 750 * s
    let y = 330 + 280 * calc.exp(-6 * s) + 100 * s
    qw = qw + (P(x, y),)
  }
  draw.line(..qw, stroke: 2.2pt, dash: (24pt, 12pt))
  // x_e_t 竖线
  draw.line(P(1030, 260), P(1030, 650), stroke: 2.2pt, dash: (20pt, 12pt))
  L(1030, 675, $x_(e_t)$, size: 13pt)
  // 标注
  L(1180, 400, $T_b$, size: 13pt)
  draw.line(P(1160, 385), P(1120, 385), P(1055, 345), stroke: 2.0pt)
  arrow((1160, 385), (1100, 370), stroke: 2.0pt)
  L(1240, 520, $q_w$, size: 13pt)
  draw.line(P(1215, 500), P(1180, 500), P(1120, 560), stroke: 2.0pt)
  arrow((1215, 500), (1160, 545), stroke: 2.0pt)
  draw.rect(P(1015, 100), P(1275, 170), stroke: 2.4pt)
  L(1145, 135, $T_w = "常数"$, size: 14pt)

  // ============ 下方：两幅管道剖面示意 ============
  // 左管（q_w const）：入口段→热充分发展
  draw.line(P(140, 800), P(880, 800), stroke: 4.4pt)
  draw.line(P(140, 950), P(880, 950), stroke: 4.4pt)
  draw.line(P(110, 790), P(110, 960), stroke: 1.2pt)
  draw.line(P(880, 800), P(880, 950), stroke: 3.4pt)
  for k in range(0, 12) {
    let yy = 812 + k * 11
    draw.line(P(860, yy), P(878, yy + 12), stroke: 1.3pt)
  }
  // 三个剖面：入口段到充分发展
  let profentry = ((205, 90), (350, 80), (505, 78), (665, 78))
  for (xs, ww) in profentry {
    // 入口区温度边界层（贴近壁面）
    let pts = ()
    for i in range(0, 31) {
      let s = i / 30.0
      let yy = 806 + 138 * s
      let wall_dist = calc.min(s, 1 - s)
      let w = ww * calc.pow(calc.max(0, 1 - calc.exp(-24 * wall_dist)), 1.0)
      pts = pts + (P(xs + w, yy),)
    }
    draw.line(..pts, stroke: 2.2pt)
    draw.line(P(xs, 785), P(xs, 975), stroke: 2.2pt)
    draw.line(P(xs, 970), P(xs, 1015), stroke: 1.8pt)
  }
  // 下方 T 刻度
  let labs = ((130, "T∞"), (190, "T_w"), (305, "T"), (400, "T∞"), (455, "T_w"), (570, "T"), (680, "T∞"), (735, "T_w"), (850, "T"))
  for lb in labs {
    L(lb.at(0), 1005, lb.at(1), size: 12pt)
  }
  arrow((265, 990), (390, 990), stroke: 1.8pt)
  arrow((535, 990), (650, 990), stroke: 1.8pt)
  arrow((800, 990), (960, 990), stroke: 1.8pt)

  // 右管（T_w constant）
  draw.line(P(920, 800), P(1650, 800), stroke: 4.4pt)
  draw.line(P(920, 950), P(1650, 950), stroke: 4.4pt)
  draw.line(P(890, 790), P(890, 960), stroke: 1.2pt)
  draw.line(P(1650, 800), P(1650, 950), stroke: 3.4pt)
  for k in range(0, 12) {
    let yy = 812 + k * 11
    draw.line(P(1630, yy), P(1648, yy + 12), stroke: 1.3pt)
  }
  for (xs, ww) in ((990, 85), (1130, 82), (1290, 80), (1450, 80)) {
    let pts = ()
    for i in range(0, 31) {
      let s = i / 30.0
      let yy = 806 + 138 * s
      let wall_dist = calc.min(s, 1 - s)
      let w = ww * calc.pow(calc.max(0, 1 - calc.exp(-24 * wall_dist)), 1.0)
      pts = pts + (P(xs + w, yy),)
    }
    draw.line(..pts, stroke: 2.2pt)
    draw.line(P(xs, 785), P(xs, 975), stroke: 2.2pt)
    draw.line(P(xs, 970), P(xs, 1015), stroke: 1.8pt)
  }
  for lb in ((915, "T∞"), (975, "T_w"), (1090, "T"), (1185, "T∞"), (1240, "T_w"), (1355, "T"), (1465, "T∞"), (1520, "T_w"), (1635, "T")) {
    L(lb.at(0), 1005, lb.at(1), size: 12pt)
  }
  arrow((1050, 990), (1175, 990), stroke: 1.8pt)
  arrow((1320, 990), (1435, 990), stroke: 1.8pt)
  arrow((1585, 990), (1745, 990), stroke: 1.8pt)
})
