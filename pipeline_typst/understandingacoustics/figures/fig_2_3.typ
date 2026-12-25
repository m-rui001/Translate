// =====================================================================
// 图 2.3 —— 弹簧的并联与串联（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_3.png（796×214 px）
//
// 左：两个弹簧 K1、K2 并联（左端固定在斜线墙面，右端汇于同一竖杆，输出位移 x）；
// 右：两个弹簧 K1、K2 串联（中间以黑点连接，位移标为 x_a 与 x）。
// 坐标直接沿用原图像素（左上原点、y 向下），由 P(x, y) 换算到画布 cm 坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 214
#let u = 1 / 75 // 1 px = 1/75 cm（约 8.5pt 字高对应原图 ~22px）
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let lw = 1.3pt
#let st = stroke(paint: ink, thickness: lw)

// 螺旋弹簧（水平放置）：从 (x0, y0) 到 (x1, y1)，n 圈，线圈半径 r
#let spring-h(x0, x1, y0, n, r: 15) = {
  let lead = 12 // 两端直线引导段长度
  let xa = x0 + lead
  let xb = x1 - lead
  let pts = ((x0, y0),)
  // 参数化螺旋线：x 匀速前进 + 正弦回摆形成重叠线圈
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let x = xa + (xb - xa) * t - r * 0.62 * calc.sin(th)
    let y = y0 - r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x1, y0))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 弹簧（垂直放置）：从 (x0, y0) 向下到 (x0, y1)，n 圈
#let spring-v(x0, y0, y1, n, r: 18) = {
  let lead = 10
  let ya = y0 + lead
  let yb = y1 - lead
  let pts = ((x0, y0),)
  let steps = n * 40
  for i in range(steps + 1) {
    let t = i / steps
    let th = 2 * calc.pi * n * t
    let y = ya + (yb - ya) * t - r * 0.62 * calc.sin(th)
    let x = x0 + r * calc.cos(th)
    pts.push((x, y))
  }
  pts.push((x0, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 右侧“位移箭头 + 固定基线”符号：竖基线 + 水平箭头 + 文字
#let disp-arrow(xbase, y, xend, label) = {
  draw.line(P(xbase, y - 26), P(xbase, y + 22), stroke: st)
  draw.line(P(xbase, y), P(xend, y), stroke: st, mark: (end: "stealth", scale: 0.7))
  draw.content(P(xend + 10, y), text(size: 10pt, fill: ink, label), anchor: "west")
}

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左：并联 ----------
  // 左侧斜线墙面
  draw.line(P(30, 0), P(30, H), stroke: st)
  for i in range(9) {
    let yy = 8 + i * 24
    draw.line(P(30, yy), P(4, yy - 16), stroke: st)
  }
  // 上弹簧 K1（y≈62），下弹簧 K2（y≈150）
  spring-h(30, 246, 62, 7)
  spring-h(30, 246, 150, 7)
  // 两弹簧右端由竖杆汇合
  draw.line(P(246, 62), P(246, 150), stroke: st)
  // 竖杆中点引出的输出杆与小圆环
  draw.line(P(246, 106), P(286, 106), stroke: st)
  draw.circle(P(293, 106), radius: 5 * u, stroke: st, fill: white)
  draw.content(P(152, 18), text(size: 10pt, fill: ink, weight: "bold")[K#sub[1]], anchor: "center")
  draw.content(P(152, 108), text(size: 10pt, fill: ink, weight: "bold")[K#sub[2]], anchor: "center")
  disp-arrow(280, 160, 382, $x$)

  // ---------- 右：串联 ----------
  // 固定墙（无斜线，仅竖线）
  draw.line(P(430, 48), P(430, 186), stroke: st)
  // K1：墙 → 中间节点
  spring-h(430, 524, 100, 4, r: 14)
  // 中间连接黑点
  draw.circle(P(524, 100), radius: 4.5 * u, fill: ink, stroke: none)
  // K2：节点 → 输出小圆环
  spring-h(524, 688, 100, 5, r: 17)
  draw.circle(P(704, 100), radius: 5 * u, stroke: st, fill: white)
  draw.content(P(468, 40), text(size: 10pt, fill: ink, weight: "bold")[K#sub[1]], anchor: "center")
  draw.content(P(604, 22), text(size: 10pt, fill: ink, weight: "bold")[K#sub[2]], anchor: "center")
  disp-arrow(560, 160, 618, $x_a$)
  disp-arrow(704, 160, 765, $x$)
})
