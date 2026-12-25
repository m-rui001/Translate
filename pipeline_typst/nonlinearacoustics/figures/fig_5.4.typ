// =====================================================================
// 图 5.4 —— 耗散/弛豫作用下波形依次在 x=x̄、2x̄、3x̄ 的演化（另一组参数）
// 原图：figures/fig_5.4.png（1042×367 px）
//   三幅：x=x̄、x=2x̄、x=3x̄；横轴 ω₀τ ∈[-π, π]，纵轴 p/p₀ ∈[-1,1]
//   实线：实际波形；虚线：无耗散对照
// 坐标沿用原图像素（左上原点，y 向下）；曲线由关键点平滑插值绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1042
#let H = 367
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.5pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.4pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

#let smooth(keys, n: 200) = {
  let out = ()
  for i in range(0, n) {
    let th = -calc.pi + 2 * calc.pi * i / (n - 1)
    let k = 0
    while k < keys.len() - 2 and th > keys.at(k + 1).at(0) { k += 1 }
    let a = keys.at(k)
    let b = keys.at(k + 1)
    let t = if b.at(0) == a.at(0) { 0 } else { (th - a.at(0)) / (b.at(0) - a.at(0)) }
    let tt = (1 - calc.cos(calc.pi * t)) / 2
    out.push((th, a.at(1) + (b.at(1) - a.at(1)) * tt))
  }
  out
}

#let panels = ((72, 372), (430, 730), (790, 1002))
#let YT = 28
#let YB = 286
#let X(i, th) = panels.at(i).at(0) + (panels.at(i).at(1) - panels.at(i).at(0)) * (th + calc.pi) / (2 * calc.pi)
#let Y(y) = YB - (YB - YT) * (y + 1) / 2

#let drawcurve(i, keys, dash: ()) = {
  let pts = smooth(keys, n: 240).map(q => (X(i, q.at(0)), Y(q.at(1))))
  pline(pts, stroke: 1.5pt, dash: dash)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (i, (x0, x1)) in panels.enumerate() {
    draw.rect(P(x0, YT), P(x1, YB), stroke: 1.1pt)
    for (lab, th) in (("−π", -calc.pi), ("0", 0), ("π", calc.pi)) {
      let px = X(i, th)
      draw.line(P(px, YB), P(px, YB + 8), stroke: 1pt)
      draw.content(P(px, YB + 25), text(size: 10pt)[#lab], anchor: "center")
    }
    for (lab, yv) in (("-1", -1), ("0", 0), ("1", 1)) {
      draw.line(P(x0, Y(yv)), P(x0 - 8, Y(yv)), stroke: 1pt)
      draw.content(P(x0 - 12, Y(yv)), text(size: 9.5pt)[#lab], anchor: "east")
    }
    draw.content(P((x0 + x1) / 2, YB + 45), text(size: 10pt)[ω#sub[0]τ], anchor: "center")
  }
  draw.content(P(26, 140), text(size: 10.5pt)[#math.frac([$p$], [$p_0$])], anchor: "center")

  // ================= 面板 1：x = x̄ =================
  // 虚线：较深的谷、较高的峰
  drawcurve(0, ((-calc.pi, -0.05), (-2.4, -0.5), (-1.4, -0.85), (-0.7, -1.0), (-0.15, -0.85), (0.1, -0.2), (0.35, 0.6), (0.65, 0.98), (1.0, 1.0), (1.8, 0.68), (2.5, 0.35), (calc.pi, 0)), dash: (8pt, 5pt))
  // 实线：更平缓
  drawcurve(0, ((-calc.pi, 0.18), (-2.3, -0.05), (-1.4, -0.4), (-0.65, -0.68), (-0.2, -0.62), (0.12, -0.15), (0.36, 0.38), (0.62, 0.63), (1.0, 0.66), (1.8, 0.52), (2.5, 0.30), (calc.pi, 0.04)))
  draw.content(P(118, 53), text(size: 10.5pt)[x = x̄], anchor: "center")

  // ================= 面板 2：x = 2x̄ =================
  // 虚线：线性下降至 -0.9 → 竖直跳升到 0.85 → 线性降至 -0.15
  draw.line(P(X(1, -calc.pi), Y(0.2)), P(X(1, 0), Y(-0.9)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(1, 0), Y(-0.9)), P(X(1, 0), Y(0.85)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(1, 0), Y(0.85)), P(X(1, calc.pi), Y(-0.15)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  // 实线：线性下降至 -0.4，在 0 附近平滑跳升，峰 0.4 后衰减
  let s2a = ()
  for i in range(0, 121) {
    let th = -calc.pi + calc.pi * i / 120
    s2a.push((X(1, th), Y(0.2 - 0.6 * (th + calc.pi) / calc.pi)))
  }
  pline(s2a, stroke: 1.5pt)
  drawcurve(1, ((0, -0.4), (0.12, 0.0), (0.2, 0.3), (0.32, 0.42), (0.6, 0.45), (1.0, 0.40), (1.8, 0.32), (2.5, 0.22), (calc.pi, 0.14)))
  draw.content(P(472, 53), text(size: 10.5pt)[x = 2x̄], anchor: "center")

  // ================= 面板 3：x = 3x̄ =================
  // 虚线：线性下降至 -0.75 → 竖直跳升 0.75 → 线性降至 0
  draw.line(P(X(2, -calc.pi), Y(0.2)), P(X(2, 0), Y(-0.75)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(2, 0), Y(-0.75)), P(X(2, 0), Y(0.75)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(2, 0), Y(0.75)), P(X(2, calc.pi), Y(0)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  // 实线：线性下降至 -0.22，在 0 附近跳升，峰 0.2 后缓降
  let s3a = ()
  for i in range(0, 121) {
    let th = -calc.pi + calc.pi * i / 120
    s3a.push((X(2, th), Y(0.2 - 0.42 * (th + calc.pi) / calc.pi)))
  }
  pline(s3a, stroke: 1.5pt)
  drawcurve(2, ((0, -0.22), (0.12, 0.0), (0.25, 0.14), (0.45, 0.20), (0.8, 0.20), (1.4, 0.16), (2.2, 0.12), (calc.pi, 0.08)))
  draw.content(P(832, 53), text(size: 10.5pt)[x = 3x̄], anchor: "center")
})
