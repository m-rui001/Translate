// 图 10.15  30° DFD 单元几何：E、D、F、D、E 扇形（F=10.24°、D=3.43°、E=4.75°）与 4.3 m 弧
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 7.70cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt)
#let W = 863
#let H = 492
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let O = (8, 472)
// 极坐标（角度为屏幕上的仰角，y 向下）
#let pol(r, deg) = (O.at(0) + r * calc.cos(deg * 1deg), O.at(1) - r * calc.sin(deg * 1deg))
// 画环形扇区
#let sector(a0, a1, ri: 610, ro: 740, fill: none, stroke: black, hatch: none, hatch-red: false) = {
  let pts = ()
  // 用点坐标重建
  let inner = (); let outer = ()
  for k in range(0, 11) {
    let a = a0 + (a1 - a0) * k / 10
    let p = pol(ri, a); inner.push(P(p.at(0), p.at(1)))
    let q = pol(ro, a); outer.push(P(q.at(0), q.at(1)))
  }
  let all = inner + outer.rev()
  draw.line(..all, close: true, fill: fill, stroke: stroke)
  if hatch != none {
    // 交叉斜线填充
    for k in range(0, 14) {
      let a = a0 + (a1 - a0) * k / 14
      let c = pol(ri, a); let d = pol(ro, a)
      let p1 = (c.at(0) + (d.at(0) - c.at(0)) * 0.15, c.at(1) + (d.at(1) - c.at(1)) * 0.15)
      let p2 = (c.at(0) + (d.at(0) - c.at(0)) * 0.85, c.at(1) + (d.at(1) - c.at(1)) * 0.85)
      draw.line(P(p1.at(0) - 4, p1.at(1) - 5), P(p2.at(0) + 4, p2.at(1) + 5), stroke: (paint: hatch, thickness: 0.6pt))
      draw.line(P(p1.at(0) + 4, p1.at(1) + 5), P(p2.at(0) - 4, p2.at(1) - 5), stroke: (paint: hatch, thickness: 0.6pt))
    }
  }
  if hatch-red {
    for k in range(0, 9) {
      let a = a0 + (a1 - a0) * (k + 0.5) / 9
      let c = pol(ri, a); let d = pol(ro, a)
      let p1 = (c.at(0) + (d.at(0) - c.at(0)) * 0.1, c.at(1) + (d.at(1) - c.at(1)) * 0.1)
      let p2 = (c.at(0) + (d.at(0) - c.at(0)) * 0.9, c.at(1) + (d.at(1) - c.at(1)) * 0.9)
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: rgb("#d43c2a"), thickness: 0.8pt))
    }
  }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 扇区边界角（自下而上）：0, 4.75, 8.18, 18.42, 21.85, 26.6 度
  let a = (0, 4.75, 8.18, 18.42, 21.85, 26.6)
  // 两条主射线（0° 与 30°）及中间边界虚线
  draw.line(P(O.at(0), O.at(1)), P(860, O.at(1)), stroke: (paint: black, thickness: 1pt))
  draw.line(P(O.at(0), O.at(1)), P(pol(860, 30).at(0), pol(860, 30).at(1)), stroke: (paint: black, thickness: 1pt))
  for a0 in a {
    let e = pol(830, a0)
    draw.line(P(O.at(0), O.at(1)), P(e.at(0), e.at(1)), stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  }
  // 各扇形（E 红斜线；D 实蓝+交叉线；F 深蓝+交叉线）
  sector(a.at(0), a.at(1), hatch-red: true)
  sector(a.at(1), a.at(2), fill: rgb("#2f4fa8"), hatch: rgb("#16245a"))
  sector(a.at(2), a.at(3), fill: rgb("#2f4fa8"), hatch: rgb("#16245a"))
  sector(a.at(3), a.at(4), fill: rgb("#2f4fa8"), hatch: rgb("#16245a"))
  sector(a.at(4), a.at(5), hatch-red: true)
  // 外侧弧线（4.3 m 弧，半径 740）
  let arc = ()
  for k in range(0, 31) {
    let aa = 26.6 * k / 30
    let p = pol(740, aa); arc.push(P(p.at(0), p.at(1)))
  }
  draw.line(..arc, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 内弧（半径 610）
  let arc2 = ()
  for k in range(0, 31) {
    let aa = 26.6 * k / 30
    let p = pol(610, aa); arc2.push(P(p.at(0), p.at(1)))
  }
  draw.line(..arc2, stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // 4.3 m 尺寸标注（沿 26.6° 射线，从中心到弧）
  let p1 = pol(300, 26.6); let p2 = pol(610, 26.6)
  draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: black, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.5))
  draw.content(P((p1.at(0) + p2.at(0)) / 2 - 14, (p1.at(1) + p2.at(1)) / 2 - 20), anchor: "center", text(11pt, rotate(-28deg)[4.3 m]))
  // 30° 角弧与标注
  let arc3 = ()
  for k in range(0, 21) {
    let aa = 30 * k / 20
    let p = pol(270, aa); arc3.push(P(p.at(0), p.at(1)))
  }
  draw.line(..arc3, stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(pol(270, 30).at(0), pol(270, 30).at(1)), P(pol(250, 30).at(0), pol(250, 30).at(1)), stroke: 0.8pt)
  draw.line(P(pol(270, 0).at(0), pol(270, 0).at(1)), P(pol(250, 0).at(0), pol(250, 0).at(1)), stroke: 0.8pt)
  draw.content(P(220, 405), anchor: "center", text(12pt)[30 deg])
  // 角度标注数字（沿内弧内侧）
  let lab(r, a0, a1, txt) = {
    let p1 = pol(r, a0); let p2 = pol(r, a1)
    let mx = (p1.at(0) + p2.at(0)) / 2; let my = (p1.at(1) + p2.at(1)) / 2
    draw.content(P(mx - 34, my - 10), anchor: "center", text(9pt)[#txt])
  }
  lab(560, 0, 4.75, [4.75])
  lab(560, 4.75, 8.18, [3.43])
  lab(590, 8.18, 18.42, [10.24])
  // 外侧标签 E D F D E
  let outlab(a0, a1, txt, r: 785) = {
    let p1 = pol(r, a0); let p2 = pol(r, a1)
    let mx = (p1.at(0) + p2.at(0)) / 2; let my = (p1.at(1) + p2.at(1)) / 2
    draw.content(P(mx, my), anchor: "center", text(12pt, weight: "bold")[#txt])
  }
  outlab(0, 4.75, [E], r: 782)
  outlab(4.75, 8.18, [D], r: 775)
  outlab(8.18, 18.42, [F], r: 780)
  outlab(18.42, 21.85, [D], r: 780)
  outlab(21.85, 26.6, [E], r: 792)
  draw.content(P(24, 484), anchor: "north", text(14pt)[O])
})
