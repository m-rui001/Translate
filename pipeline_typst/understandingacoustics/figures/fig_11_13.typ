// 图 11.13 线性声速梯度介质中声线的逐步偏折（左：速度–深度剖面；右：波阵面元旋转）
#set page(width: 13.2cm, height: 7.47cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 718
#let H = 405
#let u = 13.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2c3fa8")

// 一段折线“声线小段”：两条平行箭头线沿方向旋转；用括号式折线示意
#let raylet(cx, cy, ang, len: 46, sep: 34) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  // 垂直方向单位向量
  let px = -sa
  let py = ca
  let a0 = (cx - ca * len / 2 - px * sep / 2, cy - sa * len / 2 - py * sep / 2)
  let a1 = (cx + ca * len / 2 - px * sep / 2, cy + sa * len / 2 - py * sep / 2)
  let b0 = (cx - ca * len / 2 + px * sep / 2, cy - sa * len / 2 + py * sep / 2)
  let b1 = (cx + ca * len / 2 + px * sep / 2, cy + sa * len / 2 + py * sep / 2)
  // 两端短横线相连形成“透射波阵面元”
  draw.line(P(a0.at(0), a0.at(1)), P(b0.at(0), b0.at(1)), stroke: 1.2pt + ink)
  draw.line(P(a1.at(0), a1.at(1)), P(b1.at(0), b1.at(1)), stroke: 1.2pt + ink)
  draw.line(P(a0.at(0), a0.at(1)), P(a1.at(0), a1.at(1)), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.line(P(b0.at(0), b0.at(1)), P(b1.at(0), b1.at(1)), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：Speed–Depth 坐标 =====
  draw.line(P(38, 35), P(265, 35), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.line(P(38, 35), P(38, 375), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.8))
  draw.content(P(200, 16), anchor: "center", text(size: 12pt)[声速])
  draw.content(P(16, 200), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[深度]))
  // 线性梯度（蓝线）
  draw.line(P(152, 36), P(54, 352), stroke: 1.5pt + blue)
  // ===== 右：逐步旋转的波阵面元与声线方向 =====
  // 5 个“括号”形波阵面元（深度增加，旋转角加大）
  raylet(368, 78, 0deg, len: 44, sep: 32)
  raylet(478, 102, 28deg, len: 46, sep: 34)
  raylet(586, 158, 42deg, len: 48, sep: 36)
  raylet(650, 245, 60deg, len: 50, sep: 36)
  raylet(566, 352, 80deg, len: 52, sep: 34)
  // 底部小圆点
  draw.circle(P(302, 356), radius: 9 * u, fill: white, stroke: 1.3pt + ink)
  draw.circle(P(302, 356), radius: 2 * u, fill: ink, stroke: none)
})
