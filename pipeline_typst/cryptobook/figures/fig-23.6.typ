// 图 23.6：门限/MPC 协议电路片段（与图 23.5 结构相同）（与门 G4、G5、G7，异或门 G6，或门 G8 及其连线）
#set page(width: 14cm, height: 14 * 357 / 779 * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 779.0
#let P(x, y) = (x * u, -y * u)
// 二次贝塞尔采样点（用于门轮廓曲线）
#let qpts(a, b, c, n: 14) = {
  let out = ()
  for i in range(1, n + 1) {
    let t = i / n
    let mt = 1 - t
    out.push((mt * mt * a.at(0) + 2 * mt * t * b.at(0) + t * t * c.at(0),
              mt * mt * a.at(1) + 2 * mt * t * b.at(1) + t * t * c.at(1)))
  }
  out
}
// AND 门：左平右圆
#let and-gate(x1, y1, x2, y2, label) = {
  let pts = ((x1, y1),)
  let xm = x1 + 0.45 * (x2 - x1)
  let ymid = (y1 + y2) / 2
  let ry = (y2 - y1) / 2
  for i in range(1, 25) {
    let th = -calc.pi / 2 + i * calc.pi / 24
    pts.push((xm + (x2 - xm) * calc.cos(th), ymid + ry * calc.sin(th)))
  }
  pts.push((x1, y2))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: black, thickness: 1.2pt))
  draw.content(P((x1 + xm) / 2 + 4, ymid), text(size: 12pt)[$#label$], anchor: "center")
}
// OR 门：左侧凹入、上下弧线汇聚于右端尖点
#let or-gate(x1, y1, x2, y2, label, extra: false) = {
  let ymid = (y1 + y2) / 2
  let w = x2 - x1
  let h = y2 - y1
  let pts = ((x1 + 8, y1),)
  pts += qpts((x1 + 8, y1), (x1 + 0.55 * w, y1 + 0.06 * h), (x2, ymid))
  pts += qpts((x2, ymid), (x1 + 0.55 * w, y2 - 0.06 * h), (x1 + 8, y2))
  pts += qpts((x1 + 8, y2), (x1 + 24, ymid), (x1 + 8, y1))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: black, thickness: 1.2pt))
  if extra {
    let arc = qpts((x1 - 4, y1), (x1 + 12, ymid), (x1 - 4, y2))
    draw.line(..arc.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.1pt))
  }
  draw.content(P(x1 + 0.42 * w, ymid), text(size: 12pt)[$#label$], anchor: "center")
}
#let wire(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.1pt))
#let dot(x, y) = draw.circle(P(x, y), radius: 3.6 * u, fill: black, stroke: none)
#let bubble(x, y, r: 5.5) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: (paint: black, thickness: 1.1pt))
#let vlab(x, y, body, anc: "center") = draw.content(P(x, y), text(size: 10.5pt)[#body], anchor: anc)

#canvas({
  draw.rect(P(0, 0), P(779, 357), fill: white, stroke: none)
  // ---- 门 ----
  and-gate(169, 106, 248, 169, $cal(G)_4$)
  and-gate(145, 249, 230, 317, $cal(G)_5$)
  or-gate(339, 118, 427, 188, $cal(G)_6$, extra: true)
  and-gate(578, 19, 662, 87, $cal(G)_7$)
  or-gate(502, 135, 628, 207, $cal(G)_8$)
  // ---- 导线 ----
  wire(95, 121, 169, 121)       // X1 输入 G4
  wire(149, 35, 149, 121)       // X1 分支上行
  wire(149, 35, 578, 35)        // 顶部支路到 G7 上输入
  wire(95, 153, 169, 153)       // X2 输入 G4
  wire(110, 153, 110, 265)      // X2 分支下行
  wire(110, 265, 131, 265)      // 到 G5 输入反相泡
  bubble(137, 265)
  wire(142.5, 265, 145, 265)
  wire(95, 300, 145, 300)       // X3 输入 G5
  wire(248, 137, 252, 137)      // G4 输出反相泡
  bubble(256, 137)
  wire(261.5, 137, 339, 137)    // 到 G6 上输入
  wire(230, 283, 418, 283)      // G5 输出 X5
  wire(264, 172, 264, 283)      // X5 分支上行
  wire(264, 172, 339, 172)      // 到 G6 下输入
  wire(418, 190, 418, 283)      // X5 分支到上方
  wire(418, 190, 502, 190)      // 到 G8 下输入
  wire(427, 153, 502, 153)      // G6 输出到 G8 上输入
  wire(489, 70, 489, 153)       // X6 分支上行
  wire(489, 70, 578, 70)        // 到 G7 下输入
  wire(662, 53, 695, 53)        // G7 输出 X7
  wire(628, 171, 662, 171)      // G8 输出 X8
  // ---- 分支结点 ----
  dot(149, 121)
  dot(110, 153)
  dot(264, 283)
  dot(489, 153)
  // ---- 变量标签 ----
  vlab(165, 100, $X_1^((0)), X_1^((1))$, anc: "east")
  vlab(104, 170, $X_2^((0)), X_2^((1))$, anc: "east")
  vlab(86, 332, $X_3^((0)), X_3^((1))$)
  vlab(294, 116, $X_4^((0)), X_4^((1))$)
  vlab(308, 302, $X_5^((0)), X_5^((1))$)
  vlab(540, 107, $X_6^((0)), X_6^((1))$)
  vlab(706, 30, $X_7^((0)), X_7^((1))$)
  vlab(707, 180, $X_8^((0)), X_8^((1))$)
})
