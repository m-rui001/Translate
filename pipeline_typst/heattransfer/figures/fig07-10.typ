// 图 7.10 非圆管道中的流动（水力直径定义：D_h = 4A_c / P）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 10.82cm, height: 9.26cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 818
#let ph = 700
#let u = 10.8 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 管道：从左侧截面 (180,300) 沿右上/右下延伸的倾斜透视长管
  // 左侧截面：腰形/花生形封闭曲线，双重壁厚
  let cross(cx, cy, s: 1.0) = {
    let pts = ()
    for i in range(0, 61) {
      let t = 2 * calc.pi * i / 60.0
      // 花生形参数曲线
      let rxx = 112 * s * (1 + 0.06 * calc.cos(2 * t))
      let ryy = 158 * s * (1 - 0.10 * calc.cos(2 * t))
      let xx = cx + rxx * calc.cos(t) - 20 * s * calc.sin(t)
      let yy = cy + ryy * calc.sin(t) + 26 * s * calc.cos(2 * t) * 0.35
      pts.push((xx, yy))
    }
    pts.push(pts.first())
    pts
  }
  // 截面外壁与内壁
  let outer = cross(240, 330, s: 1.18)
  let inner = cross(240, 330, s: 1.0)
  let po = ()
  for p in outer { po.push(P(p.at(0), p.at(1))) }
  let pi_ = ()
  for p in inner { pi_.push(P(p.at(0), p.at(1))) }
  // 截面内灰色填充（用矩形近似柔和灰阶，简化为浅灰填充）
  draw.line(..pi_, close: true, fill: rgb("#c8c8c8"), stroke: 3.0pt)
  draw.line(..po, close: true, fill: none, stroke: 2.4pt)
  // 管壁两条长斜线（从截面上下缘延伸到右上）
  draw.line(P(225, 162), P(700, 40), stroke: 3.6pt)
  draw.line(P(255, 492), P(720, 185), stroke: 3.6pt)
  // 管道中心虚线
  draw.line(P(215, 300), P(715, 125), stroke: 1.6pt, dash: (14pt, 9pt))
  // 右下壁延长（薄虚线）
  draw.line(P(720, 185), P(760, 172), stroke: 1.4pt, dash: (8pt, 6pt))
  // 质量流量箭头 m-dot（向左下）
  arrow((240, 345), (65, 435), stroke: 2.2pt)
  L(45, 400, $dot(m)$, size: 14pt)
  // 截面中心点与引线
  draw.circle(P(248, 368), radius: 4 * u, fill: black, stroke: none)
  // 周长 P：沿截面下缘的虚线弧及箭头
  let par = ()
  for i in range(0, 31) {
    let t = calc.pi * (0.15 + 0.85 * i / 30.0)
    let xx = 240 + 130 * calc.cos(t) + 10
    let yy = 330 + 178 * calc.sin(t)
    par.push(P(xx, yy))
  }
  draw.line(..par, stroke: 2.2pt, dash: (12pt, 7pt))
  arrow((300, 500), (330, 492), stroke: 2.2pt)
  arrow((330, 492), (250, 520), stroke: 1.6pt)
  L(205, 545, [P], size: 14pt)
  // 右上方截面内的点状填充区域 A_c
  let blob = ()
  for i in range(0, 41) {
    let t = 2 * calc.pi * i / 40.0
    let xx = 480 + 95 * calc.cos(t) + 22 * calc.cos(3 * t + 0.5)
    let yy = 190 + 112 * calc.sin(t) + 16 * calc.sin(3 * t + 0.2)
    blob.push((xx, yy))
  }
  blob.push(blob.first())
  let pb = ()
  for p in blob { pb.push(P(p.at(0), p.at(1))) }
  draw.line(..pb, stroke: 2.0pt, dash: (8pt, 6pt))
  // 点状填充
  for k in range(0, 500) {
    let a = calc.sin(k * 13.7) * 4375.0
    let b = calc.sin(k * 27.3 + 1.1) * 9123.0
    let rx = a - calc.floor(a)
    let ry = b - calc.floor(b)
    let xx = 385 + rx * 190
    let yy = 80 + ry * 225
    if ((xx - 480) / 92) * ((xx - 480) / 92) + ((yy - 190) / 110) * ((yy - 190) / 110) < 0.92 {
      draw.circle(P(xx, yy), radius: 2.0 * u, fill: rgb("#333"), stroke: none)
    }
  }
  // A_c 引线
  draw.line(P(545, 260), P(665, 345), P(655, 415), stroke: 2.2pt)
  L(670, 408, $A_c$, size: 14pt)
  // 底部公式 D_h = 4A_c / P
  L(460, 615, $D_h = (4 A_c) \/ P$, size: 20pt)
})
