// =====================================================================
// 图 4.9 —— 激波振幅 P_sh 随无量纲距离 σ 的变化（附右上角四种波形小图）
// 原图：figures/fig_4.9.png（1021×574 px）
//   主图：横轴 σ（0–21），纵轴 Shock amplitude P_sh（0–1）
//   插图：σ=0（正弦）、σ=1（畸变）、σ=π/2（锯齿）、σ=4（锯齿）四种波形
// 坐标沿用原图像素（左上原点，y 向下）；数据曲线由函数采样绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1021
#let H = 574
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 主图坐标映射：σ∈[0,21] → px 98..1000；P∈[0,1] → px 472..68
#let sx(s) = 98 + (1000 - 98) * s / 21
#let sy(p) = 472 - (472 - 68) * p

// 激波振幅函数：σ<1 为 0；1≤σ≤1.4 迅速上升至 1；之后按 σ^-0.6 衰减
// 归一化使 σ=1.4 处峰值为 1
#let psh(s) = {
  if s < 1 { 0 } else if s < 1.4 {
    calc.sin(90deg * (s - 1) / 0.4)
  } else {
    1.0 / calc.pow((s + 0.05) / 1.45, 0.6)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 主坐标轴 ----------------
  draw.line(P(98, 68), P(98, 472), stroke: 1.4pt)
  draw.line(P(98, 68), P(92, 82), stroke: 1.2pt)
  draw.line(P(98, 68), P(104, 82), stroke: 1.2pt)
  draw.line(P(98, 472), P(1000, 472), stroke: 1.4pt)
  draw.line(P(1000, 472), P(986, 466), stroke: 1.2pt)
  draw.line(P(1000, 472), P(986, 478), stroke: 1.2pt)
  // 纵轴标题（旋转 90°）
  draw.content(P(26, 270), rotate(-90deg, reflow: true, text(size: 10pt, weight: "bold")[Shock amplitude P#sub[sh]]), anchor: "center")
  // 横轴标题
  draw.content(P(548, 542), text(size: 11pt, style: "italic")[σ], anchor: "center")

  // 纵轴刻度 0.0–1.0
  for i in range(0, 11) {
    let yp = sy(i / 10)
    draw.line(P(98, yp), P(107, yp), stroke: 1pt)
    draw.content(P(89, yp), text(size: 9pt)[#(i / 10)], anchor: "east")
  }
  // 横轴刻度 0–21
  for i in range(0, 22) {
    let xp = sx(i)
    draw.line(P(xp, 472), P(xp, 481), stroke: 0.9pt)
    draw.content(P(xp, 495), text(size: 9pt)[#i], anchor: "center")
  }

  // 主曲线
  let pts = ()
  for i in range(0, 401) {
    let s = 21 * i / 400
    pts.push((sx(s), sy(psh(s))))
  }
  pline(pts, stroke: 1.8pt)
  draw.content(P(470, 332), text(size: 11pt)[P#sub[sh]], anchor: "center")

  // ---------------- 右上角插图：四种波形 ----------------
  // 插图外框
  draw.line(P(250, 8), P(250, 160), stroke: 1.4pt)
  draw.line(P(250, 160), P(950, 160), stroke: 1.4pt)
  draw.line(P(252, 68), P(948, 68), stroke: 1.1pt)
  draw.line(P(948, 68), P(936, 63), stroke: 1.1pt)
  draw.line(P(948, 68), P(936, 73), stroke: 1.1pt)

  // 四个波形，中心 x 分别 330, 465, 620, 795；振幅约 32 px
  let centers = (330, 465, 620, 795)
  for (k, cx) in centers.enumerate() {
    let pts2 = ()
    if k == 0 {
      // σ=0：正弦
      for i in range(0, 81) {
        let t = i / 80
        let x = cx - 75 + 150 * t
        let y = 68 - 32 * calc.sin(2 * calc.pi * t)
        pts2.push((x, y))
      }
    } else if k == 1 {
      // σ=1：畸变正弦
      for i in range(0, 81) {
        let t = i / 80
        let x = cx - 75 + 150 * t + 10 * calc.sin(4 * calc.pi * t)
        let y = 68 - 32 * (calc.sin(2 * calc.pi * t) + 0.25 * calc.sin(4 * calc.pi * t))
        pts2.push((x, y))
      }
    } else if k == 2 {
      // σ=π/2：近似锯齿（带陡跳）
      for i in range(0, 81) {
        let t = i / 80
        let x = cx - 75 + 150 * t
        let y = 68 - 32 * (1 - 2 * t)
        if i > 0 and calc.rem(i, 2) == 0 { }
        pts2.push((x, y))
      }
      // 修正为：先平缓下降再竖直跳升的锯齿
      pts2 = ()
      for i in range(0, 81) {
        let t = i / 80
        pts2.push((cx - 75 + 150 * t, 68 - 32 * (1 - 2 * t)))
      }
    } else {
      // σ=4：更对称的锯齿
      for i in range(0, 81) {
        let t = i / 80
        pts2.push((cx - 75 + 150 * t, 68 - 32 * (1 - 2 * t)))
      }
    }
    if k >= 2 {
      // 锯齿：分成斜降段 + 竖直跳变段
      draw.line(P(cx - 75, 36), P(cx + 45, 100), stroke: 1.5pt)
      draw.line(P(cx + 45, 100), P(cx + 45, 36), stroke: 1.5pt)
      draw.line(P(cx + 45, 36), P(cx + 75, 52), stroke: 1.5pt)
    } else {
      pline(pts2, stroke: 1.5pt)
    }
    // 时间轴小箭头标注 τ/t
    draw.content(P(cx + 78, 55), text(size: 9pt, style: "italic")[#(if k == 0 {"t"} else {"τ"})], anchor: "center")
  }
  draw.content(P(330, 136), text(size: 9.5pt)[σ = 0], anchor: "center")
  draw.content(P(465, 136), text(size: 9.5pt)[σ = 1], anchor: "center")
  // 用数学分式显示 π/2
  draw.content(P(620, 136), text(size: 9.5pt)[σ = #math.frac([$π$], [$2$])], anchor: "center")
  draw.content(P(795, 136), text(size: 9.5pt)[σ = 4], anchor: "center")
})
