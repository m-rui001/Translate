// 图 5.17 过热液体中生长的一个蒸气泡（气泡周围温度分布示意）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13cm, height: 11.33cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1128
#let ph = 983
#let u = 13.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 蒸气泡 =====
  let cx = 580.0
  let cy = 720.0
  let r = 168.0
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: 3.2pt)
  // 气泡内部点状饱和蒸汽（点阵近似）
  for i in range(0, 26) {
    for j in range(0, 26) {
      let x = 425 + i * 13.5 + (if calc.even(j) { 4 } else { 0 })
      let y = 565 + j * 13.0
      let dx = (x - cx) / (r - 14)
      let dy = (y - cy) / (r - 14)
      if dx * dx + dy * dy < 1.0 {
        draw.circle(P(x, y), radius: 1.4 * u, fill: black, stroke: none)
      }
    }
  }
  // 圆心十字
  draw.line(P(cx - 24, cy - 20), P(cx + 24, cy - 20), stroke: 1.4pt)
  draw.line(P(cx, cy - 44), P(cx, cy + 4), stroke: 1.4pt)
  // 半径 R 箭头
  arrow((595, 705), (690, 818), stroke: 1.5pt)
  L(725, 800, [R], size: 13pt)
  // 气泡表面 x=0 标注
  draw.line(P(692, 620), P(668, 610), stroke: 1.2pt)
  L(740, 675, [x=0], size: 12pt)
  // 气泡内饱和蒸汽标注
  L(185, 838, [饱和蒸气], size: 11pt, anchor: "center")
  L(185, 875, [气泡内，], size: 11pt, anchor: "center")
  L(140, 920, $T = T_"sat"$, size: 11pt, anchor: "center")
  draw.line(P(280, 855), P(440, 790), stroke: 1.2pt)
  draw.line(P(440, 790), P(462, 772), stroke: 1.2pt)
  draw.circle(P(463, 770), radius: 7 * u, fill: black, stroke: none)
  // 远场过热液体标注
  L(175, 365, [过热液体], size: 11pt)
  L(175, 415, [远离气泡处], size: 11pt)
  L(175, 465, $T = T_"sup" > T_"sat"$, size: 11pt)
  // 左侧大括号
  draw.line(P(60, 348), P(48, 348), P(48, 480), P(60, 480), stroke: 1.2pt)
  // ===== x 方向坐标轴 =====
  arrow((660, 625), (990, 438), stroke: 1.5pt)
  L(1005, 432, [x], size: 13pt)
  // ===== 温度分布（粗黑 S 形曲线）与 T 轴 =====
  // 斜温度轴（细线）
  draw.line(P(600, 620), P(720, 45), stroke: 1.1pt)
  // 粗 S 形温度廓线
  let spts = ()
  for i in range(0, 81) {
    let s = i / 80.0
    // 由气泡表面向上：先贴壁陡升，再向左弯越过 T_sup，最后趋于直线
    let yy = 565 - 505 * s
    let xx = 585 - 95 * calc.sin(calc.pi * calc.min(1.0, s * 1.15)) * (1 - 0.55 * s) + 95 * s * s
    spts = spts + (P(xx, yy),)
  }
  draw.line(..spts, stroke: 4.2pt)
  // 上方沿直线段的加粗段
  draw.line(P(640, 135), P(700, 68), stroke: 4.2pt)
  // T 轴箭头与 T 标签（左上斜向）
  draw.line(P(420, 270), P(360, 105), stroke: 1.2pt)
  arrow((420, 270), (360, 105), stroke: 1.2pt)
  L(335, 150, [T], size: 13pt)
  // T_sup 刻度
  draw.line(P(395, 235), P(475, 265), stroke: 1.2pt)
  L(365, 270, $T_"sup"$, size: 12pt)
  // T_sat 刻度
  draw.line(P(500, 385), P(565, 450), stroke: 1.2pt)
  L(510, 450, $T_"sat"$, size: 12pt)
  // 曲线标注引线
  L(800, 228, [温度分布], size: 11pt)
  L(800, 263, [紧邻气泡的液体中], size: 11pt)
  draw.line(P(745, 210), P(700, 210), stroke: 1.3pt)
  arrow((700, 240), (540, 228), stroke: 1.3pt)
})
