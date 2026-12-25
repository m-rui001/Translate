// =====================================================================
// 图 5.3 —— 不同传播距离处压力波形 p/p₀ 随相位 ω₀τ 的演化（耗散小/弱）
// 原图：figures/fig_5.3.png（1042×371 px）
//   三幅：x=x̄、x=2x̄、x=3x̄；横轴 ω₀τ ∈[-π, π]，纵轴 p/p₀ ∈[-1,1]
//   实线：实际耗散波形；虚线：无耗散对照（激波陡化）
// 坐标沿用原图像素（左上原点，y 向下）；曲线由关键点平滑插值绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1042
#let H = 371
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

// 关键点（相位角 θ∈[-π,π]，幅值 y∈[-1,1]）经余弦插值生成平滑曲线
#let smooth(keys, n: 200) = {
  let out = ()
  for i in range(0, n) {
    let th = -calc.pi + 2 * calc.pi * i / (n - 1)
    // 找到 key 区间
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

// 面板：三个框 x0 分别 72, 430, 790，宽 300；y 范围 30..290
#let panels = ((72, 372), (430, 730), (790, 1002))
#let YT = 30
#let YB = 288
#let X(i, th) = panels.at(i).at(0) + (panels.at(i).at(1) - panels.at(i).at(0)) * (th + calc.pi) / (2 * calc.pi)
#let Y(y) = YB - (YB - YT) * (y + 1) / 2

// 把各面板的关键点画出来
#let drawcurve(i, keys, dash: ()) = {
  let pts = smooth(keys, n: 240).map(q => (X(i, q.at(0)), Y(q.at(1))))
  pline(pts, stroke: 1.5pt, dash: dash)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (i, (x0, x1)) in panels.enumerate() {
    draw.rect(P(x0, YT), P(x1, YB), stroke: 1.1pt)
    // x 刻度 -π, 0, π
    for (lab, th) in (("−π", -calc.pi), ("0", 0), ("π", calc.pi)) {
      let px = X(i, th)
      draw.line(P(px, YB), P(px, YB + 8), stroke: 1pt)
      draw.content(P(px, YB + 25), text(size: 10pt)[#lab], anchor: "center")
    }
    // y 刻度 -1, 0, 1
    for (lab, yv) in (("-1", -1), ("0", 0), ("1", 1)) {
      draw.line(P(x0, Y(yv)), P(x0 - 8, Y(yv)), stroke: 1pt)
      draw.content(P(x0 - 12, Y(yv)), text(size: 9.5pt)[#lab], anchor: "east")
    }
    draw.content(P((x0 + x1) / 2, YB + 45), text(size: 10pt)[ω#sub[0]τ], anchor: "center")
  }
  draw.content(P(26, 140), text(size: 10.5pt)[#math.frac([$p$], [$p_0$])], anchor: "center")

  // ================= 面板 1：x = x̄ =================
  // 虚线（无耗散、更强的畸变）
  drawcurve(0, ((-calc.pi, 0), (-2.5, -0.55), (-1.6, -0.78), (-0.9, -0.9), (-0.45, -1.0), (-0.18, -0.82), (-0.02, -0.25), (0.12, 0.45), (0.32, 0.92), (0.65, 1.0), (1.4, 0.74), (2.2, 0.42), (calc.pi, 0)), dash: (8pt, 5pt))
  // 实线（耗散后稍平缓）
  drawcurve(0, ((-calc.pi, 0), (-2.5, -0.46), (-1.5, -0.69), (-0.7, -0.83), (-0.32, -0.74), (0.0, -0.25), (0.22, 0.38), (0.52, 0.71), (0.9, 0.75), (1.7, 0.54), (2.4, 0.30), (calc.pi, 0)))
  draw.content(P(118, 55), text(size: 10.5pt)[x = x̄], anchor: "center")

  // ================= 面板 2：x = 2x̄ =================
  // 虚线：线性斜坡 → 竖直激波跃升 → 线性下降
  let d2 = ((-calc.pi, 0), (-0.35, -1.0))
  draw.line(..d2.map(q => P(X(1, q.at(0)), Y(q.at(1)))), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(1, 0), Y(-1)), P(X(1, 0), Y(1)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(1, 0), Y(1)), P(X(1, calc.pi), Y(0)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  // 实线：斜坡到 -0.6，竖直跳到 0.4，圆滑峰后衰减
  draw.line(P(X(1, -calc.pi), Y(0)), P(X(1, -0.55), Y(-0.62)), stroke: 1.5pt)
  draw.line(P(X(1, -0.55), Y(-0.62)), P(X(1, -0.55), Y(0.36)), stroke: 1.5pt)
  drawcurve(1, ((-0.55, 0.36), (-0.2, 0.44), (0.25, 0.47), (0.8, 0.42), (1.6, 0.28), (2.4, 0.14), (calc.pi, 0)))
  draw.content(P(472, 55), text(size: 10.5pt)[x = 2x̄], anchor: "center")

  // ================= 面板 3：x = 3x̄ =================
  // 虚线：斜坡到 -0.85 → 跃升至 0.85 → 线性降至 0
  draw.line(P(X(2, -calc.pi), Y(0)), P(X(2, -0.8), Y(-0.85)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(2, -0.8), Y(-0.85)), P(X(2, -0.8), Y(0.85)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  draw.line(P(X(2, -0.8), Y(0.85)), P(X(2, calc.pi), Y(0)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 5pt)))
  // 实线：斜坡到 -0.45 → 跃升至 0.25 → 平台缓降
  draw.line(P(X(2, -calc.pi), Y(0)), P(X(2, -0.75), Y(-0.48)), stroke: 1.5pt)
  draw.line(P(X(2, -0.75), Y(-0.48)), P(X(2, -0.75), Y(0.22)), stroke: 1.5pt)
  drawcurve(2, ((-0.75, 0.22), (-0.2, 0.30), (0.3, 0.34), (0.9, 0.31), (1.7, 0.23), (2.5, 0.12), (calc.pi, 0)))
  draw.content(P(832, 55), text(size: 10.5pt)[x = 3x̄], anchor: "center")
})
