// 图 21.1 稳定景观与临界转变示意（状态—阈值模型 a、b、c）
// 原图 1378×442 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1378
#let PH = 442
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")

// 景观剖面填充：给定上边界点，下闭到基线
#let land(pts, base, fill) = {
  let p = pts.map(q => P(q.at(0), q.at(1)))
  p.push(P(pts.last().at(0), base))
  p.push(P(pts.first().at(0), base))
  draw.line(..p, close: true, fill: fill, stroke: 1.8pt + rgb("#222222"))
}
// 箭头
#let arr(a, b, col, th: 2.6pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: (paint: col, thickness: th),
  mark: (end: "stealth", fill: col, scale: 0.75))
// 实心圆球
#let ball(cx, cy, r, col) = draw.circle(P(cx, cy), radius: r * u, fill: col,
  stroke: 1.6pt + rgb("#223355"))

#let blue = rgb("#3E62A8")
#let magenta = rgb("#C83EA8")
#let dblue = rgb("#3E62C8")
#let red = rgb("#D62728")

// 平滑曲线插值（Catmull-Rom 退化：线性细分仅用于绘制）
#let smooth(pts, steps: 12) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = pts.at(i)
    let p1 = pts.at(i + 1)
    for k in range(steps) {
      let t = k / steps
      let t2 = t * t
      let t3 = t2 * t
      // 简单三次 Hermite（端点切线取相邻差分）
      let m0 = if i > 0 { ((p1.at(0) - pts.at(i - 1).at(0)) * 0.5, (p1.at(1) - pts.at(i - 1).at(1)) * 0.5) } else { (p1.at(0) - p0.at(0), p1.at(1) - p0.at(1)) }
      let m1 = if i + 2 < pts.len() { ((pts.at(i + 2).at(0) - p0.at(0)) * 0.5, (pts.at(i + 2).at(1) - p0.at(1)) * 0.5) } else { (p1.at(0) - p0.at(0), p1.at(1) - p0.at(1)) }
      let h00 = 2 * t3 - 3 * t2 + 1
      let h10 = t3 - 2 * t2 + t
      let h01 = -2 * t3 + 3 * t2
      let h11 = t3 - t2
      let x = h00 * p0.at(0) + h10 * m0.at(0) + h01 * p1.at(0) + h11 * m1.at(0)
      let y = h00 * p0.at(1) + h10 * m0.at(1) + h01 * p1.at(1) + h11 * m1.at(1)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 图例 ----
  draw.rect(P(14, 10), P(310, 76), stroke: 1pt + rgb("#5B7FB4"))
  arr((34, 32), (76, 32), magenta, th: 2pt)
  draw.content(P(96, 32), anchor: "west", text(size: 13pt)[干扰])
  arr((34, 60), (76, 60), dblue, th: 2pt)
  draw.content(P(96, 60), anchor: "west", text(size: 12pt)[抵抗力/韧性])

  // ===== 面板 a =====
  // 左侧高地（白色，状态1）与右侧深谷（灰色，状态2）
  let aLeft = smooth(((8, 170), (60, 165), (115, 205), (170, 165), (225, 165), (232, 145)))
  let aRight = smooth(((232, 145), (260, 290), (330, 330), (400, 290), (408, 260)))
  land(aLeft, 380, white)
  land(aRight, 380, rgb("#C8C8C8"))
  // 状态1 球在左侧谷底
  ball(120, 178, 32, blue)
  // 小箭头：向外（干扰）与向谷底（抵抗）
  arr((112, 160), (76, 128), magenta, th: 2.2pt)
  arr((130, 160), (160, 122), magenta, th: 2.2pt)
  arr((90, 178), (52, 190), dblue, th: 2.2pt)
  arr((152, 178), (192, 186), dblue, th: 2.2pt)
  draw.content(P(15, 120), anchor: "west", text(size: 13pt)[a)])
  // 标签
  draw.content(P(35, 355), anchor: "center", text(size: 10pt)[状态 1])
  draw.content(P(35, 400), anchor: "center", text(size: 14pt)[如森林])
  draw.content(P(325, 355), anchor: "center", text(size: 10pt)[状态 2])
  draw.content(P(325, 400), anchor: "center", text(size: 14pt)[如草地])

  // ===== 面板 b =====
  let bLeft = smooth(((425, 145), (480, 175), (540, 210), (600, 165), (655, 140), (662, 120)))
  let bRight = smooth(((662, 120), (690, 285), (760, 325), (830, 285), (845, 245)))
  land(bLeft, 380, white)
  land(bRight, 380, rgb("#C8C8C8"))
  ball(540, 178, 32, blue)
  // 小箭头
  arr((520, 160), (478, 128), magenta, th: 2.2pt)
  arr((558, 160), (600, 122), magenta, th: 2.2pt)
  arr((514, 190), (480, 198), dblue, th: 2.2pt)
  arr((566, 190), (604, 195), dblue, th: 2.2pt)
  // 红色大压力箭头（自下向上）
  let redArrow = ((528, 345), (540, 345), (540, 250), (558, 250), (534, 212), (510, 250), (528, 250))
  draw.line(..redArrow.map(p => P(p.at(0), p.at(1))), close: true, fill: red, stroke: none)
  draw.content(P(432, 120), anchor: "west", text(size: 13pt)[b)])
  draw.content(P(505, 405), anchor: "center", text(size: 11pt)[新型压力源])

  // ===== 面板 c =====
  let cLeft = smooth(((860, 130), (920, 128), (1000, 126), (1005, 110)))
  let cRight = smooth(((1005, 110), (1040, 250), (1100, 330), (1180, 355), (1260, 300), (1355, 240)))
  land(cLeft, 380, white)
  land(cRight, 380, rgb("#C8C8C8"))
  ball(905, 100, 32, blue)
  // 临界点浅蓝球
  ball(1075, 102, 30, rgb("#B9C7E8"))
  // 小箭头
  arr((880, 80), (842, 60), magenta, th: 2.2pt)
  arr((940, 78), (975, 62), magenta, th: 2.2pt)
  arr((870, 110), (838, 110), dblue, th: 2.2pt)
  arr((945, 105), (990, 100), dblue, th: 2.2pt)
  // 临界点后紫色下滑箭头
  arr((1090, 125), (1120, 195), magenta, th: 3.4pt)
  // 红色大压力箭头
  let redArrow2 = ((888, 350), (900, 350), (900, 240), (920, 240), (894, 200), (868, 240), (888, 240))
  draw.line(..redArrow2.map(p => P(p.at(0), p.at(1))), close: true, fill: red, stroke: none)
  // 右侧滑落后的球
  ball(1195, 325, 30, blue)
  draw.content(P(870, 115), anchor: "west", text(size: 13pt)[c)])
  draw.content(P(1120, 72), anchor: "center", text(size: 15pt)[临界点])
  draw.content(P(880, 410), anchor: "center", text(size: 11pt)[新型压力源])
})
