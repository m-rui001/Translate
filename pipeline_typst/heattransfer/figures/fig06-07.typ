// 图 6.7 用流线（ψ 等值线）表示的定常、不可压缩二维流场
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.52cm, height: 12.03cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1371
#let ph = 845
#let u = 14.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴
  arrow((80, 760), (80, 95), stroke: 3.0pt)
  L(80, 62, [y], size: 14pt)
  arrow((55, 770), (1080, 770), stroke: 3.0pt)
  L(1090, 772, [x], size: 14pt)
  // 流线族：上方为平行直线（斜率 -0.75）；靠下弯曲；共 6 条
  // 直线段流线（上方 3 条）
  for k in range(0, 3) {
    let y0 = 560 - k * 145
    let pts = ()
    for i in range(0, 31) {
      let s = i / 30.0
      let x = 80 + 920 * s
      let y = y0 - 560 * s + k * 0 * s
      pts = pts + (P(x, y),)
    }
    draw.line(..pts, stroke: 1.3pt)
    // 流线上的箭头
    let xa = 350 + k * 20
    let ya = y0 - 560 * (xa - 80) / 920
    arrow((xa, ya), (xa + 12, ya - 7), stroke: 1.6pt)
  }
  // 弯曲流线：从左上向右下，之后逐渐转水平
  let curved(base_y, bend, y_end) = {
    let pts = ()
    for i in range(0, 41) {
      let s = i / 40.0
      let x = 115 + 900 * s
      let y = base_y + bend * calc.exp(-s * 3.2) - (base_y - y_end) * 0.0 + (y_end - base_y) * calc.pow(s, 1.8)
      pts = pts + (P(x, y),)
    }
    pts
  }
  // 第 4 条（含 dx/dy 微元、C−dψ 标注）
  let c4 = ()
  for i in range(0, 41) {
    let s = i / 40.0
    let x = 180 + 820 * s
    let y = 480 + 150 * calc.exp(-s * 2.6) - 260 * calc.pow(s, 2.2)
    c4 = c4 + (P(x, y),)
  }
  draw.line(..c4, stroke: 1.3pt)
  // 第 5 条（底弯流线）
  let pts5 = ()
  for i in range(0, 31) {
    let s = i / 30.0
    let x = 185 + 800 * s
    let y = 640 + 35 * calc.exp(-s * 2.5) - 60 * calc.pow(s, 2.0)
    pts5 = pts5 + (P(x, y),)
  }
  draw.line(..pts5, stroke: 1.3pt)
  arrow((430, 632), (455, 630), stroke: 1.6pt)
  // 第 6 条（最下）
  let pts6 = ()
  for i in range(0, 31) {
    let s = i / 30.0
    let x = 250 + 760 * s
    let y = 690 - 10 * calc.pow(s, 2.0)
    pts6 = pts6 + (P(x, y),)
  }
  draw.line(..pts6, stroke: 1.3pt)
  arrow((430, 686), (455, 686), stroke: 1.6pt)
  // 流线上的箭头（45°、3/4 处）
  for (xa, ya) in ((350, 430), (560, 300)) {
    arrow((xa, ya), (xa + 12, ya - 7), stroke: 1.6pt)
  }
  // ===== 微元 dA、dAs、ns、dx、dy 标注（位于第 4 条流线左段） =====
  // 沿第 4 条流线取两点
  let pA = (305, 520)
  let pB = (480, 440)
  // 流线小段与法向虚线
  draw.line(P(305, 520), P(480, 440), stroke: 3.0pt)
  // dA 面元虚线
  draw.line(P(240, 560), P(280, 530), stroke: 1.2pt, dash: (7pt, 5pt))
  arrow((272, 585), (312, 548), stroke: 1.4pt)
  L(215, 600, [dA], size: 12pt)
  L(330, 500, [n], size: 12pt)
  // dAs 面元与锯齿剖面线
  draw.line(P(440, 372), P(510, 430), stroke: 1.6pt)
  for k in range(0, 6) {
    draw.line(P(445 + k * 10, 377 + k * 8.5), P(438 + k * 10, 392 + k * 8.5), stroke: 1.2pt)
  }
  arrow((400, 370), (442, 372), stroke: 1.4pt)
  L(350, 372, [dA_s], size: 12pt)
  L(440, 345, [n_s], size: 12pt)
  // dx、dy 直角三角形
  let q = (455, 570)
  draw.line(P(305, 520), P(q.at(0), q.at(1)), stroke: 1.4pt, dash: (7pt, 5pt))
  draw.line(P(q.at(0), q.at(1)), P(480, 440), stroke: 1.4pt, dash: (7pt, 5pt))
  arrow((305, 520), (450, 570), stroke: 1.4pt)
  arrow((465, 570), (480, 455), stroke: 1.4pt)
  L(360, 560, [dx], size: 12pt)
  L(495, 505, [dy], size: 12pt)
  // ===== 速度矢量与分量（第 4 条流线右侧） =====
  let p0 = (630, 400)
  let pv = (940, 300)
  arrow(p0, pv, stroke: 4.2pt)
  L(770, 320, $u$, size: 13pt, rot: -18deg)
  // 水平/竖直分量
  draw.line(P(p0.at(0), p0.at(1)), P(920, p0.at(1)), stroke: 1.4pt)
  arrow((920, p0.at(1)), (935, p0.at(1)), stroke: 1.4pt)
  draw.line(P(920, p0.at(1)), P(940, pv.at(1)), stroke: 1.4pt)
  arrow((920, p0.at(1)), (940, pv.at(1)), stroke: 1.4pt)
  L(830, p0.at(1) + 25, [u], size: 12pt)
  L(970, 340, [v], size: 12pt)
  draw.circle(P(p0.at(0), p0.at(1)), radius: 8 * u, fill: black, stroke: none)
  // ===== 流线名称（沿流线方向旋转） =====
  L(470, 155, $psi(x, y) = "常数"$, size: 15pt, rot: -33deg)
  L(725, 225, $psi(x, y) = "constant," C$, size: 15pt, rot: -27deg)
  L(880, 345, $psi(x, y) = C - d psi$, size: 15pt, rot: -18deg)
  L(1130, 395, $psi(x, y) = "常数"$, size: 15pt)
  L(1085, 650, $psi(x, y) = "常数"$, size: 15pt)
})
