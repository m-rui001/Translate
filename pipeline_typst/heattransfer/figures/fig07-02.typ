// 图 7.2 管内流动在均匀壁面热流与均匀壁温下的热发展（入口区）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 10.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1730
#let ph = 1153
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
// 管道与入口段温度剖面
#let pipe(x0, y0, w, profile_station, label_tw: true) = {
  let ph0 = 55.0
  draw.line(P(x0, y0), P(x0 + w, y0), stroke: 4.4pt)
  draw.line(P(x0, y0 + 150), P(x0 + w, y0 + 150), stroke: 4.4pt)
  draw.line(P(x0 - 30, y0 - 10), P(x0 - 30, y0 + 160), stroke: 1.2pt)
  draw.line(P(x0 + w, y0), P(x0 + w, y0 + 150), stroke: 3.4pt)
  // 入口段四个剖面
  for st in profile_station {
    let xs = st.at(0)
    // 剖面曲线：由 T∞→Tw 的 S 形，厚度沿 x 增大
    let wmax = st.at(1)
    let pts = ()
    for i in range(0, 31) {
      let s = i / 30.0
      let yy = y0 + 8 + 134 * s
      let ww = wmax * calc.pow(calc.sin(calc.pi * s), 0.35)
      pts = pts + (P(xs + ww, yy),)
    }
    draw.line(..pts, stroke: 2.2pt)
    // 竖直参考线
    draw.line(P(xs, y0 - 15), P(xs, y0 + 175), stroke: 2.2pt)
    // 下方 T 轴
    draw.line(P(xs, y0 + 170), P(xs, y0 + 220), stroke: 1.8pt)
  }
  // 出口截面阴影
  for k in range(0, 12) {
    let yy = y0 + 12 + k * 11
    draw.line(P(x0 + w - 20, yy), P(x0 + w - 2, yy + 12), stroke: 1.3pt)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ================= 左上：q_w = constant =================
  arrow((145, 650), (700, 650), stroke: 3.0pt)
  arrow((145, 650), (145, 85), stroke: 3.0pt)
  L(115, 75, [T 或 q], size: 13pt)
  L(160, 690, [0], size: 12pt)
  L(672, 678, [x], size: 13pt)
  L(98, 640, $T_infinity$, size: 12pt)
  // q_w 水平虚线
  draw.line(P(145, 285), P(760, 285), stroke: 2.4pt, dash: (30pt, 12pt))
  L(105, 285, $q_w$, size: 13pt)
  // 壁温 Tw 曲线（先陡后近线性）
  let tw = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 145 + 560 * s
    let y = 650 - 560 * (0.42 * (1 - calc.exp(-9 * s)) + 0.58 * s)
    tw = tw + (P(x, y),)
  }
  draw.line(..tw, stroke: 2.4pt)
  // 主流温度 Tb 线（线性）
  draw.line(P(145, 650), P(690, 120), stroke: 2.4pt)
  // 特征位置 x_e_t 竖线
  draw.line(P(620, 105), P(620, 650), stroke: 2.2pt, dash: (20pt, 12pt))
  L(620, 675, $x_(e_t)$, size: 13pt)
  // 标注
  L(565, 430, [主流温度 $T_b$], size: 12pt, anchor: "start")
  draw.line(P(520, 415), P(440, 380), stroke: 2.0pt)
  arrow((520, 415), (480, 330), stroke: 2.0pt)
  L(560, 525, [壁面温度 $T_w$], size: 12pt, anchor: "start")
  draw.line(P(530, 505), P(395, 440), stroke: 2.0pt)
  arrow((530, 505), (450, 480), stroke: 2.0pt)
  // 说明框
  draw.rect(P(210, 105), P(470, 175), stroke: 2.4pt)
  L(340, 140, $q_w = "常数"$, size: 14pt)

  // ================= 右上：T_w = constant =================
  arrow((920, 650), (1665, 650), stroke: 3.0pt)
  arrow((920, 650), (920, 85), stroke: 3.0pt)
  L(890, 75, [T 或 q], size: 13pt)
  L(905, 690, [0], size: 12pt)
  L(1680, 678, [x], size: 13pt)
  L(880, 640, $T_infinity$, size: 12pt)
  // T_w 恒定线
  draw.line(P(920, 315), P(1690, 320), stroke: 2.4pt)
  L(900, 320, $T_w$, size: 13pt)
  // T_b 上升曲线
  let tb = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 920 + 760 * s
    let y = 650 - 340 * (1 - calc.exp(-2.2 * s)) / (1 - calc.exp(-2.2))
    tb = tb + (P(x, y),)
  }
  draw.line(..tb, stroke: 2.4pt)
  // q_w 衰减虚线
  let qw = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let x = 920 + 760 * s
    let y = 300 + 380 * calc.exp(-3.4 * s) + 140 * s
    qw = qw + (P(x, y),)
  }
  draw.line(..qw, stroke: 2.2pt, dash: (26pt, 14pt))
  // 特征点 x_e_t 竖线
  draw.line(P(1460, 250), P(1460, 650), stroke: 2.2pt, dash: (20pt, 12pt))
  L(1460, 675, $x_(e_t)$, size: 13pt)
  // 标注
  L(1410, 330, $q_w$, size: 13pt)
  draw.line(P(1350, 335), P(1200, 360), stroke: 2.0pt)
  arrow((1350, 335), (1250, 420), stroke: 2.0pt)
  L(1150, 535, $T_b$, size: 13pt)
  draw.line(P(1130, 520), P(1060, 520), P(1010, 560), stroke: 2.0pt)
  arrow((1130, 520), (1070, 548), stroke: 2.0pt)
  draw.rect(P(1050, 105), P(1310, 175), stroke: 2.4pt)
  L(1180, 140, $T_w = "常数"$, size: 14pt)

  // ================= 下方：两幅管道剖面示意 =================
  pipe(150, 800, 760, ((225, 20), (355, 50), (490, 72), (640, 90)), label_tw: true)
  L(130, 1005, $T_infinity$, size: 12pt)
  L(185, 1005, $T_w$, size: 12pt)
  L(300, 1000, [T], size: 13pt)
  arrow((270, 985), (390, 985), stroke: 1.8pt)
  L(430, 1005, $T_infinity$, size: 12pt)
  L(485, 1005, $T_w$, size: 12pt)
  L(610, 1000, [T], size: 13pt)
  arrow((540, 985), (680, 985), stroke: 1.8pt)
  L(745, 1005, $T_infinity$, size: 12pt)
  L(800, 1005, $T_w$, size: 12pt)
  L(920, 1000, [T], size: 13pt)
  arrow((835, 985), (1010, 985), stroke: 1.8pt)
  pipe(930, 800, 760, ((1005, 30), (1135, 55), (1270, 75), (1420, 92)), label_tw: true)
  L(915, 1005, $T_infinity$, size: 12pt)
  L(970, 1005, $T_w$, size: 12pt)
  L(1085, 1000, [T], size: 13pt)
  arrow((1055, 985), (1175, 985), stroke: 1.8pt)
  L(1215, 1005, $T_infinity$, size: 12pt)
  L(1270, 1005, $T_w$, size: 12pt)
  L(1395, 1000, [T], size: 13pt)
  arrow((1325, 985), (1460, 985), stroke: 1.8pt)
  L(1530, 1005, $T_infinity$, size: 12pt)
  L(1585, 1005, $T_w$, size: 12pt)
  L(1700, 1000, [T], size: 13pt)
  arrow((1620, 985), (1780, 985), stroke: 1.8pt)
})
