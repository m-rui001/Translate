// 图 5.18 蒸汽气泡生长——预测与测量（R 随 t 变化）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.5cm, height: 10.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1297
#let ph = 906
#let u = 14.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴：t: 0→0.013；R: 0→0.85 mm
  let ox = 165.0
  let oy = 755.0
  let xr = 1240.0
  let yt = 110.0
  draw.line(P(ox, oy), P(ox, yt - 20), stroke: 1.4pt)
  arrow((ox, oy), (xr + 15, oy), stroke: 1.4pt)
  // y 轴刻度：0, 0.5, 0.8（各 0.1 间隔）
  for k in range(0, 8) {
    let v = k * 0.1
    let y = oy - (oy - 162) * (v / 0.8)
    draw.line(P(ox - 22, y), P(ox, y), stroke: 1.0pt)
    if k == 0 { L(138, oy + 4, [0], size: 11pt) }
    if k == 5 { L(138, y, [0.5], size: 11pt) }
    if k == 8 or k == 8 { L(138, y, [0.8], size: 11pt) }
  }
  // 顶部 0.8 刻度单独标出
  L(138, 162, [0.8], size: 11pt)
  L(95, 430, [气泡半径 R（mm）], size: 11pt, rot: -90deg)
  // x 轴刻度：0, 0.005, 0.01, 0.013（每 0.001 小刻度）
  let xt(v) = ox + (xr - ox) * v / 0.013
  for k in range(0, 14) {
    let x = xt(k * 0.001)
    draw.line(P(x, oy), P(x, oy - 20), stroke: 1.0pt)
  }
  L(ox, oy + 30, [0], size: 11pt)
  L(xt(0.005), oy + 30, [0.005], size: 11pt)
  L(xt(0.01), oy + 30, [0.01], size: 11pt)
  L(xt(0.013), oy + 30, [0.013], size: 11pt)
  L((ox + xr) / 2, oy + 75, [时间 t（s）], size: 11pt)
  // 图例：空心圆数据点
  draw.circle(P(305, 100), radius: 12 * u, fill: white, stroke: 1.8pt)
  L(355, 90, [引自 [5.14] 的数据], size: 11pt)
  L(390, 130, $T_"sup" - T_"sat" = 3.1 degree C$, size: 11pt)
  // 测量数据空心圆
  let data = ((255, 640), (305, 520), (370, 445), (455, 360), (525, 328), (595, 294), (680, 252), (755, 238), (825, 214), (870, 193), (905, 176), (975, 160), (1030, 146), (1120, 128))
  for d in data {
    draw.circle(P(d.at(0), d.at(1)), radius: 11 * u, fill: white, stroke: 1.8pt)
  }
  // 上预测曲线（虚线）：R ∝ √t
  let upper = ()
  for i in range(0, 61) {
    let t = 0.013 * i / 60.0
    let x = xt(t)
    let y = oy - 30 - 620 * calc.sqrt(t / 0.013) * (1 - 0.08 * t / 0.013)
    // 使曲线过 (0.013, 0.82)
    upper = upper + (P(x, calc.max(95, y)),)
  }
  draw.line(..upper, stroke: 3.0pt, dash: (14pt, 7pt))
  // 下预测曲线（实线）：2/√π 系数
  let lower = ()
  for i in range(0, 61) {
    let t = 0.013 * i / 60.0
    let x = xt(t)
    let y = oy - 8 - 335 * calc.sqrt(t / 0.013)
    lower = lower + (P(x, y),)
  }
  draw.line(..lower, stroke: 3.0pt)
  // 公式标注与引线
  // 下曲线公式（2/√π）
  draw.line(P(700, 490), P(660, 490), P(640, 470), stroke: 1.2pt)
  arrow((640, 470), (620, 465), stroke: 1.2pt)
  L(970, 515, $2 \/ sqrt(pi) dot (k Delta T) \/ (rho_g h_"fg" sqrt(alpha)) t^(1 \/ 2)$, size: 11pt)
  // 上曲线公式（2√3/√π）
  draw.line(P(720, 640), P(680, 640), P(660, 560), stroke: 1.2pt)
  arrow((660, 560), (590, 345), stroke: 1.2pt)
  L(940, 665, $2 sqrt(3) \/ sqrt(pi) dot (k Delta T) \/ (rho_g h_"fg" sqrt(alpha)) t^(1 \/ 2)$, size: 11pt)
})
