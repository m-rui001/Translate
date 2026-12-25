// 图 5.23 带等温肋的壁中的传热（左为粗草图，右为最终热流图）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.05cm, height: 11.01cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1831
#let ph = 1257
#let u = 16.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 上壁（40°C 等温面）与底部 0°C 面
  let yt = 190.0
  let yb = 1115.0
  draw.line(P(40, yt), P(1715, yt), stroke: 4.0pt)
  draw.line(P(40, yb), P(1715, yb), stroke: 4.0pt)
  // 中轴（肋壁）
  let xa = 850.0
  draw.line(P(xa, yt), P(xa, yb), stroke: 4.0pt)
  // 中轴两侧网格：左侧粗略草图
  // 水平等温线（左半，粗糙手绘感）
  for k in range(1, 5) {
    let y = yt + k * 155
    draw.line(P(40, y), P(xa - 25, y + 5), stroke: 1.5pt)
  }
  // 左半几条斜向流线（草图）
  for k in range(1, 4) {
    let x0 = 190 + k * 170
    draw.line(P(x0, yt), P(x0 - 45, yb), stroke: 1.5pt)
  }
  // 肋端附近的小圆弧
  let pts = ()
  for j in range(0, 21) {
    let a = calc.pi * j / 20.0
    pts = pts + (P(xa - 12 - 55 * calc.sin(a), 640 - 50 * calc.cos(a)),)
  }
  draw.line(..pts, stroke: 1.8pt)
  // 右半最终热流网格
  // 竖直流线（数字 1..6 对应列）
  for k in range(0, 6) {
    let x = xa + 12 + k * 148
    draw.line(P(x, yt), P(x, yb), stroke: 1.6pt)
  }
  // 水平等温线（右半，略弯）
  let ylev = (yt, 300, 475, 650, 830, 1000, yb)
  for k in range(1, 6) {
    let y = ylev.at(k)
    let pts2 = ()
    for j in range(0, 25) {
      let t = j / 24.0
      let xx = xa + (1715 - xa) * t
      let yy = y + 22 * calc.sin(calc.pi * t) * (if k < 4 { 1.0 } else { 0.5 })
      pts2 = pts2 + (P(xx, yy),)
    }
    draw.line(..pts2, stroke: 1.6pt)
  }
  // 肋附近密集弧线（右侧角区）
  for k in range(0, 4) {
    let r = 95 + k * 55
    let arc = ()
    for j in range(0, 21) {
      let a = calc.pi / 2 + calc.pi / 2 * j / 20.0
      arc = arc + (P(xa + 8 + r * calc.cos(a) * (if k < 2 { 1.1 } else { 1.0 }), 650 + r * calc.sin(a) * (if k < 2 { 0.9 } else { 1.0 })),)
    }
    draw.line(..arc, stroke: 1.4pt)
  }
  // 顶部数字 1..6
  for k in range(0, 6) {
    let x = xa + 12 + k * 148
    L(x + 60, yt - 22, str(k + 1), size: 12pt)
  }
  // 右侧刻度数值
  L(1280, yt - 22, [6], size: 12pt)
  let ys = (yt + 10, 300, 475, 650, 830, 1000, yb)
  let vs = ("6.15", "5.6", "5", "4", "3", "2", "1")
  // 右轴
  draw.line(P(1718, yt - 10), P(1718, yb + 10), stroke: 1.4pt)
  for k in range(0, 7) {
    L(1750, ys.at(k), vs.at(k), size: 12pt, anchor: "start")
  }
  // 标注：40°C、0°C
  L(420, 55, [40°C], size: 12pt)
  draw.line(P(430, 72), P(400, yt - 4), stroke: 1.2pt)
  L(610, 1190, [0°C], size: 12pt)
  draw.line(P(630, 1170), P(700, yb + 4), stroke: 1.2pt)
  draw.line(P(700, yb + 4), P(880, yb + 4), stroke: 1.2pt)
  // 标注 A 与 I = 2.1
  L(1125, 550, [A], size: 12pt)
  draw.circle(P(1080, 585), radius: 5 * u, fill: black, stroke: none)
  draw.line(P(1080, 585), P(1200, 635), stroke: 2.0pt)
  L(1160, 625, [I = 2.1], size: 12pt)
  draw.line(P(1230, 610), P(1300, 660), stroke: 1.5pt)
  // 底部标题
  L(430, 1215, [草图], size: 12pt)
  L(1340, 1215, [最终热流图], size: 12pt)
})
