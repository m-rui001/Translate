// 图 6.9 二维不可压缩边界层中作用的力（微元 A 的力平衡）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.04cm, height: 14.38cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1521
#let ph = 1191
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.6pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 上半：边界层与压力、剪切示意 =====
  // 坐标轴 y、x
  arrow((95, 315), (35, 115), stroke: 2.0pt)
  L(18, 110, [y], size: 12pt)
  arrow((1395, 185), (1520, 192), stroke: 2.2pt)
  L(1500, 222, [x], size: 12pt)
  // 壁面（略上凸）
  let wall = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let x = 95 + 1300 * s
    let y = 310 - 0.00034 * (x - 95) * (x - 95) + 0 * s
    wall = wall + (P(x, y),)
  }
  draw.line(..wall, stroke: 3.2pt)
  for k in range(0, 78) {
    let x = 110 + k * 16.2
    let y = 310 - 0.00034 * (x - 95) * (x - 95)
    draw.line(P(x, y + 3), P(x - 14, y + 18), stroke: 1.0pt)
  }
  // 边界层外缘曲线
  let edge = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let x = 110 + 1280 * s
    let y = 250 - 95 * calc.pow(1 - s, 1.7) + 15 * s
    edge = edge + (P(x, y),)
  }
  draw.line(..edge, stroke: 2.2pt)
  // 边界层内速度剖面（水平箭头）
  let xs = 440.0
  for k in range(0, 6) {
    let y = 262 - k * 14
    arrow((xs, y), (xs + 120 - k * 4, y), stroke: 2.0pt)
  }
  draw.line(P(xs, 250), P(xs, 300), stroke: 1.6pt)
  // 斜外缘压力文字
  L(760, 108, [未受扰动来流中的压力], size: 12pt, anchor: "start")
  L(760, 150, [边界层邻近处为 p(x)], size: 12pt, anchor: "start")
  // A 流体微元与其余斜微元
  draw.rect(P(708, 200), P(765, 255), stroke: 2.6pt)
  L(737, 232, [A], size: 11.5pt)
  draw.rect(P(792, 200), P(855, 255), stroke: 2.0pt)
  draw.line(P(872, 250), P(940, 200), P(1002, 200), P(935, 250), P(872, 250), stroke: 2.0pt)
  draw.line(P(1030, 252), P(1100, 200), P(1168, 200), P(1098, 252), P(1030, 252), stroke: 2.0pt)

  // ===== 下半：控制体 A 受力图 =====
  let cx0 = 500.0
  let cy0 = 405.0
  let cx1 = 1110.0
  let cy1 = 1020.0
  draw.rect(P(cx0, cy0), P(cx1, cy1), stroke: 3.0pt)
  L(805, 720, [A], size: 24pt)
  // 上方剪应力箭头与公式
  arrow((625, 465), (955, 465), stroke: 3.2pt)
  L(630, 345, $[tau_(y x) + (partial tau_(y x)) \/ (partial y) d y] d x$, size: 12pt)
  // 下方剪应力箭头与公式
  arrow((935, 1060), (625, 1060), stroke: 3.2pt)
  L(700, 1130, $tau_(y x) d x$, size: 12pt)
  // 左侧压力与动量箭头
  arrow((320, 700), (490, 700), stroke: 3.0pt)
  L(280, 690, $p d y$, size: 11.5pt)
  arrow((300, 815), (490, 815), stroke: 3.0pt)
  L(225, 805, $u (rho u d y) = rho u^2 d y$, size: 11pt)
  // 右侧压力与动量箭头及公式
  arrow((1190, 700), (1120, 700), stroke: 3.0pt)
  L(1320, 675, $[p + (d p) \/ (d x) d x] d y$, size: 11.5pt)
  arrow((1120, 815), (1375, 815), stroke: 3.0pt)
  L(1510, 830, $[rho u^2 + (partial rho u^2) \/ (partial x) d x] d y$, size: 11pt, anchor: "end")
  // 顶部法向动量箭头（u(ρv) + ...）
  draw.line(P(600, 565), P(950, 565), stroke: 2.0pt)
  draw.line(P(950, 565), P(1040, 480), stroke: 2.0pt)
  arrow((1000, 512), (1060, 480), stroke: 2.0pt)
  L(1220, 460, $[u (rho v) + (partial u rho v) \/ (partial y) d y] d x$, size: 11pt)
  // 底部法向动量 u(ρv)dx
  L(320, 1055, $u (rho v) d x$, size: 11.5pt)
  draw.line(P(425, 1045), P(520, 1045), P(700, 1040), stroke: 2.4pt)
  arrow((680, 1040), (745, 1040), stroke: 2.4pt)
  draw.line(P(760, 1010), P(700, 1045), stroke: 1.4pt)
  // dy、dx 尺寸标注
  L(520, 955, [dy], size: 11pt)
  draw.line(P(500, 955), P(500, 1030), stroke: 2.2pt)
  arrow((500, 960), (500, cy1), stroke: 2.2pt)
  draw.line(P(870, 1010), P(1010, 1010), stroke: 2.2pt)
  arrow((1010, 1010), (1015, 1010), stroke: 2.2pt)
  arrow((870, 1010), (865, 1010), stroke: 2.2pt)
  L(980, 985, [dx], size: 11pt)
})
