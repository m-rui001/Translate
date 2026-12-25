// =====================================================================
// 图 5.2 —— 不同耗散参数 D 下的压力波形 p/p₀（横轴 τ/(D t_r)）
// 原图：figures/fig_5.2.png（1048×376 px）
//   三幅子图：D=2（平滑过渡）、D=1（临界/陡峭上升）、D=0.5（激波后接阶跃）
//   横轴范围 -5–10，纵轴范围 -1–1
// 坐标沿用原图像素（左上原点，y 向下）；曲线按分段函数采样，虚线为对照分支。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1048
#let H = 376
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt, dash: ()) = {
  if dash.len() > 0 {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: dash))
  } else {
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
  }
}

// 面板几何：三个框的 x 范围与公共 y 范围
#let panels = ((24, 330), (382, 685), (724, 1032))
#let YT = 22
#let YB = 310

// 把数据坐标 (x∈[-5,10], y∈[-1,1]) 映射到框内像素
#let X(i, x) = panels.at(i).at(0) + (panels.at(i).at(1) - panels.at(i).at(0)) * (x + 5) / 15
#let Y(y) = YB - (YB - YT) * (y + 1) / 2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三幅子图外框与坐标标注
  for (i, (x0, x1)) in panels.enumerate() {
    draw.rect(P(x0, YT), P(x1, YB), stroke: 1.1pt)
    // 横轴刻度 -5, 0, 5, 10
    for (lab, xv) in (("-5", -5), ("0", 0), ("5", 5), ("10", 10)) {
      let px = X(i, xv)
      draw.line(P(px, YB), P(px, YB + 8), stroke: 1pt)
      draw.content(P(px, YB + 24), text(size: 9.5pt)[#lab], anchor: "center")
    }
    // 纵轴刻度 -1, 0, 1
    for (lab, yv) in (("-1", -1), ("0", 0), ("1", 1)) {
      draw.line(P(x0, Y(yv)), P(x0 - 8, Y(yv)), stroke: 1pt)
      draw.content(P(x0 - 13, Y(yv)), text(size: 9.5pt)[#lab], anchor: "east")
    }
    draw.content(P((x0 + x1) / 2, YB + 48), text(size: 10pt)[τ/Dt#sub[r]], anchor: "center")
  }
  // 左图纵轴标题 p/p0
  draw.content(P(30, 110), text(size: 11pt)[#math.frac([$p$], [$p_0$])], anchor: "center")

  // ---------------- 上方标注 D = 2, 1, 0.5 ----------------
  draw.content(P(100, 62), text(size: 11pt)[D = 2], anchor: "center")
  draw.content(P(440, 62), text(size: 11pt)[D = 1], anchor: "center")
  draw.content(P(768, 62), text(size: 11pt)[D = 0.5], anchor: "center")

  // ---------------- 子图 1：D = 2（光滑 S 形） ----------------
  let p1 = ()
  for i in range(0, 301) {
    let x = -5 + 15 * i / 300
    let y = calc.tanh(0.72 * x)
    p1.push((X(0, x), Y(y)))
  }
  pline(p1, stroke: 1.7pt)

  // ---------------- 子图 2：D = 1（更快上升的 S 形） ----------------
  let p2 = ()
  for i in range(0, 301) {
    let x = -5 + 15 * i / 300
    let y = calc.tanh(0.85 * (x + 0.25))
    p2.push((X(1, x), Y(y)))
  }
  pline(p2, stroke: 1.7pt)

  // ---------------- 子图 3：D = 0.5（实线 + 虚线分支） ----------------
  // 实线：x<0 平坦 -1，x≥0 从 0 起按 sqrt 型快速回升到 +1
  let p3 = ()
  for i in range(0, 60) {
    let x = -5 + 5 * i / 60
    p3.push((X(2, x), Y(-1)))
  }
  for i in range(0, 5) {
    let x = 5 * i / 5
    p3.push((X(2, x), Y(-1 + i / 5)))
  }
  for i in range(1, 241) {
    let x = 10 * i / 240
    let y = 1 - calc.exp(-0.8 * calc.sqrt(x))
    p3.push((X(2, x), Y(y)))
  }
  pline(p3, stroke: 1.7pt)
  // 虚线：x<0 平坦 -1，x≥0 从 0 起迅速衰减回 -1
  let p3d = ()
  for i in range(0, 61) {
    let x = -5 + 5 * i / 60
    p3d.push((X(2, x), Y(-1)))
  }
  let p3jump = ((X(2, 0), Y(-1)), (X(2, 0), Y(0)))
  draw.line(..p3jump.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (7pt, 5pt)))
  for i in range(0, 121) {
    let x = 10 * i / 120
    let y = -1 + calc.exp(-3.0 * x)
    p3d.push((X(2, x), Y(y)))
  }
  pline(p3d, stroke: 1.5pt, dash: (7pt, 5pt))
})
