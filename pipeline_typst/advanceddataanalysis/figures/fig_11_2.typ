// 图 11.2：平滑函数 s(x2, 2.09) 的拟合曲线、两条 ±2 倍标准误虚线、观测小点与底部 rug；
// 顶部保留原截图上方子图遗留的 x1 轴刻度
#set page(width: 12cm, height: (12 * 471 / 414) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 414
#let H = 471
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 226.0 + x * 162.5
#let Y(y) = 257.0 - y * 24.6
// 确定性伪随机
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
// 用余弦插值把控制点连成平滑曲线
#let smooth(cps, n: 12) = {
  let out = ()
  for i in range(0, cps.len() - 1) {
    let a = cps.at(i)
    let b = cps.at(i + 1)
    for j in range(0, n) {
      let t = j / n
      let tt = (1 - calc.cos(calc.pi * t)) / 2
      out.push((a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * tt))
    }
  }
  out.push(cps.at(-1))
  out
}
#let solid = ((-1.0,-4.7),(-0.85,-3.9),(-0.65,-2.8),(-0.45,-1.6),(-0.25,-0.4),(-0.05,0.5),(0.2,1.0),(0.45,1.2),(0.7,1.25),(1.0,1.3))
#let upper = ((-1.0,-1.35),(-0.75,-0.9),(-0.5,-0.2),(-0.25,0.5),(0.0,1.5),(0.25,1.9),(0.5,2.0),(0.75,2.3),(0.9,2.8),(1.0,3.3))
#let lower = ((-1.0,-8.0),(-0.85,-6.6),(-0.65,-4.8),(-0.45,-3.2),(-0.2,-1.5),(0.0,-0.2),(0.2,0.05),(0.5,0.15),(0.75,0.1),(0.9,-0.3),(1.0,-0.7))
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // ===== 顶部残留的 x1 轴 =====
  draw.line(P(64, 0), P(64, 8), stroke: 0.8pt + ink)
  draw.line(P(145, 0), P(145, 8), stroke: 0.8pt + ink)
  draw.line(P(226, 0), P(226, 8), stroke: 0.8pt + ink)
  draw.line(P(307, 0), P(307, 8), stroke: 0.8pt + ink)
  draw.line(P(389, 0), P(389, 8), stroke: 0.8pt + ink)
  for (px, lab) in ((64, [-1.0]), (145, [-0.5]), (226, [0.0]), (307, [0.5]), (389, [1.0])) {
    draw.content(P(px, 16), text(size: 8pt, fill: ink, lab), anchor: "center")
  }
  draw.content(P(226, 42), text(size: 8pt)[x1], anchor: "center")
  // ===== 主绘图区 =====
  draw.rect(P(57, 109), P(397, 413), stroke: 0.9pt + ink)
  xaxis(P, 413, ((64, [-1.0]), (145, [-0.5]), (226, [0.0]), (307, [0.5]), (389, [1.0])))
  yaxis(P, 57, ((158, [2]), (208, [0]), (257, [-2]), (306, [-4]), (355, [-6])))
  draw.content(P(226, 452), text(size: 8pt)[x2], anchor: "center")
  draw.content(P(22, 260), text(size: 8pt, rotate(-90deg, reflow: true)[s(x2,2.09)]), anchor: "center")
  // 三条曲线
  let sp = smooth(solid).map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..sp, stroke: 0.8pt + ink)
  let up = smooth(upper).map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..up, stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  let lo = smooth(lower).map(p => P(X(p.at(0)), Y(p.at(1))))
  draw.line(..lo, stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // 观测小点（沿曲线散布）
  for i in range(0, 90) {
    let x = -0.95 + rnd(i + 1) * 1.9
    let base = -4.7 + (x + 1.0) / 2.0 * 5.8
    let y = base + (rnd(i + 51) - 0.5) * 2.8 * (0.4 + 0.6 * calc.abs(x))
    if y > -7.5 and y < 4 {
      draw.circle(P(X(x), Y(y)), radius: 0.35pt, fill: luma(90), stroke: none)
    }
  }
  // 底部 rug 刻度
  for i in range(0, 70) {
    let x = -1.0 + rnd(i + 7) * 2.0
    draw.line(P(X(x), 407), P(X(x), 413), stroke: 0.35pt + luma(120))
  }
})
