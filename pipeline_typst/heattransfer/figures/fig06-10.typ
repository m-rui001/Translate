// 图 6.10 层流边界层中的无量纲速度分量（Blasius 解 f' 与 g）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.81cm, height: 10.04cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1832
#let ph = 1198
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图框：η ∈ [0,6]，纵轴 0..1
  let x0 = 190.0
  let x1 = 1565.0
  let yt = 88.0
  let yb = 1010.0
  let X(e) = x0 + (x1 - x0) * e / 6.0
  let Y(v) = yb - (yb - yt) * v
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.8pt)
  // 坐标刻度：x 0..6
  for k in range(0, 7) {
    let x = X(k)
    draw.line(P(x, yb), P(x, yb - 38), stroke: 1.6pt)
    draw.line(P(x, yt), P(x, yt + 38), stroke: 1.6pt)
    L(x, yb + 42, str(k), size: 14pt)
  }
  // y 轴刻度 0、0.5、1.0（左）与右轴
  for v in (0.0, 0.5, 1.0) {
    let y = Y(v)
    draw.line(P(x0, y), P(x0 + 38, y), stroke: 1.6pt)
    draw.line(P(x1, y), P(x1 - 38, y), stroke: 1.6pt)
  }
  L(118, Y(1.0) - 2, [1.0], size: 14pt)
  L(118, Y(0.5), [0.5], size: 14pt)
  L(155, Y(0.0) + 6, [0], size: 14pt)
  L(x1 + 38, Y(1.0) - 2, [1.0], size: 14pt)
  L(x1 + 38, Y(0.5), [0.5], size: 14pt)
  L(x1 + 45, Y(0.0) + 6, [0], size: 14pt)
  // 次刻度（每 0.1）
  for k in range(1, 60) {
    let e = k * 0.1
    let x = X(e)
    if calc.rem(k, 5) != 0 {
      draw.line(P(x, yb), P(x, yb - 20), stroke: 1.2pt)
      draw.line(P(x, yt), P(x, yt + 20), stroke: 1.2pt)
    }
    let y = Y(k * 0.1 * 1.0 / 6)
    // y 轴主刻度 0.1 间隔
    if calc.rem(k, 5) != 0 and k <= 10 {
      draw.line(P(x0, y), P(x0 + 22, y), stroke: 1.2pt)
      draw.line(P(x1, y), P(x1 - 22, y), stroke: 1.2pt)
    }
  }
  for k in range(1, 10) {
    let y = Y(k * 0.1)
    draw.line(P(x0, y), P(x0 + 22, y), stroke: 1.2pt)
    draw.line(P(x1, y), P(x1 - 22, y), stroke: 1.2pt)
  }
  // 轴标题
  L(62, (yt + yb) / 2, $dif f \/ dif eta = u \/ u_infinity$, size: 17pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 110, $eta = y \/ sqrt(nu x \/ u_infinity)$, size: 17pt)
  // 右轴标题（旋转 90°）
  L(x1 + 150, (yt + yb) / 2, $sqrt(x \/ (nu u_infinity)) = 1/2 (eta (dif f) \/ (dif eta) - f)$, size: 17pt, rot: 90deg)
  // Blasius 曲线 f'(η)：用表值分段线性插值
  let tab = ((0, 0.0), (0.5, 0.1659), (1.0, 0.3298), (1.5, 0.4868), (2.0, 0.6298), (2.5, 0.7513), (3.0, 0.8460), (3.5, 0.9130), (4.0, 0.9555), (4.5, 0.9795), (5.0, 0.9915), (5.5, 0.9969), (6.0, 0.9990))
  let interp(e) = {
    let v = 0.999
    for i in range(0, tab.len() - 1) {
      let a = tab.at(i)
      let b = tab.at(i + 1)
      if e >= a.at(0) and e <= b.at(0) {
        let t = (e - a.at(0)) / (b.at(0) - a.at(0))
        v = a.at(1) + (b.at(1) - a.at(1)) * t
      }
    }
    v
  }
  let fpts = ()
  for i in range(0, 121) {
    let e = 6.0 * i / 120.0
    fpts = fpts + (P(X(e), Y(interp(e))),)
  }
  draw.line(..fpts, stroke: 2.2pt)
  // 第二条曲线（g 函数）
  let gtab = ((0, 0.0), (0.5, 0.008), (1.0, 0.045), (1.5, 0.115), (2.0, 0.225), (2.5, 0.37), (3.0, 0.52), (3.5, 0.64), (4.0, 0.73), (4.5, 0.79), (5.0, 0.835), (5.5, 0.87), (6.0, 0.90))
  let ginterp(e) = {
    let v = 0.90
    for i in range(0, gtab.len() - 1) {
      let a = gtab.at(i)
      let b = gtab.at(i + 1)
      if e >= a.at(0) and e <= b.at(0) {
        let t = (e - a.at(0)) / (b.at(0) - a.at(0))
        v = a.at(1) + (b.at(1) - a.at(1)) * t
      }
    }
    v
  }
  let gpts = ()
  for i in range(0, 121) {
    let e = 6.0 * i / 120.0
    gpts = gpts + (P(X(e), Y(ginterp(e))),)
  }
  draw.line(..gpts, stroke: 2.2pt)
  // 初始斜率直线 y = 0.33206 η（切线）
  draw.line(P(X(0), Y(0)), P(X(2.8), Y(0.33206 * 2.8)), stroke: 2.0pt)
  // η = 4.92 竖直虚线（注意自变量为 6 时）
  draw.line(P(X(4.92), yt), P(X(4.92), yb), stroke: 1.6pt, dash: (14pt, 10pt))
  // 斜率标注与直角三角形
  L(315, 335, $(dif^2 f) \/ (dif eta^2) |_(eta = 0) = 0.33206$, size: 16pt)
  draw.line(P(545, 250), P(775, 250), P(775, 170), stroke: 1.8pt)
  L(650, 222, [1], size: 15pt)
  // 双箭头标记（两个圆点）
  draw.circle(P(X(1.0), Y(interp(1.0))), radius: 8 * u, fill: black, stroke: none)
  arrow((X(0.35), Y(0.35)), (X(1.0), Y(interp(1.0))), stroke: 4.0pt)
  draw.circle(P(X(2.2), Y(ginterp(2.2))), radius: 8 * u, fill: black, stroke: none)
  arrow((X(2.2), Y(ginterp(2.2))), (X(3.0), Y(ginterp(2.2))), stroke: 4.0pt)
  // 4.92 = δ/√(νx/u∞) 标注
  L(1150, 1178, $4.92 = delta \/ sqrt(nu x \/ u_infinity)$, size: 15pt)
})
