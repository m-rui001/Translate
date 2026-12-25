// =====================================================================
// 图 4.14 —— 有限振幅波的能量 I/I₀ 与吸收系数 α₁x̄ 随 σ 的变化
// 原图：figures/fig_4.14.png（567×779 px，上下两幅）
//   上幅：双纵轴，左 I/I₀（0–1.2）、右 α₁x̄（0–0.3），横轴 σ（0–10，线性）
//   下幅：双对数坐标，纵轴 α₁x（0.01–1）、横轴 σ（0.1–100）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似函数采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 567
#let H = 779
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ---------------- 上幅映射 ----------------
// σ∈[0,10] → px 88..470；左轴 I/I0∈[0,1.2] → px 380..24
#let sx1(s) = 88 + (470 - 88) * s / 10
#let syL(v) = 380 - (380 - 24) * v / 1.2
// 右轴 α₁x̄∈[0,0.3] → px 380..24
#let syR(v) = 380 - (380 - 24) * v / 0.3

// 上幅函数
#let IoverI0(s) = if s <= 1 { 1 } else { calc.exp(-0.35 * calc.pow(s - 1, 1.2)) }
#let a1xbar(s) = if s <= 1 { 0 } else { 0.27 * calc.sqrt(s - 1) * calc.exp(-0.25 * (s - 2)) }

// ---------------- 下幅双对数映射 ----------------
// σ∈[0.1,100] → px 88..470；α₁x∈[0.01,1] → px 690..408
#let sx2(s) = 88 + (470 - 88) * calc.log(s / 0.1, base: 10) / 3
#let sy2(v) = 690 - (690 - 408) * calc.log(v / 0.01, base: 10) / 2
#let a1x(s) = if s <= 1 { 0.01 } else { 1 - calc.exp(-1.2 * calc.pow(s - 1, 0.55)) }

#let pline1(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上幅 =================
  // 外框（含四边刻度）
  draw.rect(P(88, 24), P(470, 380), stroke: 1.1pt)
  // 下边刻度 0–10
  for i in range(0, 11) {
    let xp = sx1(i)
    draw.line(P(xp, 380), P(xp, 388), stroke: 1pt)
    draw.content(P(xp, 400), text(size: 9pt)[#i], anchor: "center")
  }
  // 上边刻度（对数/线性朝内短刻度）
  for i in range(1, 10) {
    let xp = sx1(i)
    draw.line(P(xp, 24), P(xp, 31), stroke: 0.8pt)
  }
  // 左轴 0–1.2
  for i in range(0, 7) {
    let v = i / 5
    let yp = syL(v)
    draw.line(P(88, yp), P(80, yp), stroke: 1pt)
    draw.content(P(73, yp), text(size: 9pt)[#(if i == 6 {1.2} else {v})], anchor: "east")
  }
  // 右轴 0–0.3
  for i in range(0, 7) {
    let v = i * 0.05
    let yp = syR(v)
    draw.line(P(470, yp), P(478, yp), stroke: 1pt)
    draw.content(P(482, yp), text(size: 9pt)[#(if i == 0 {0} else if i == 2 {0.1} else if i == 4 {0.2} else if i == 6 {0.3} else {""})], anchor: "west")
  }
  // 标题
  draw.content(P(34, 190), rotate(-90deg, reflow: true, text(size: 10pt)[I/I#sub[0]]), anchor: "center")
  draw.content(P(28, 300), rotate(-90deg, reflow: true, text(size: 10pt)[α#sub[1]x̄]), anchor: "center")
  draw.content(P(500, 180), rotate(-90deg, reflow: true, text(size: 10pt)[α#sub[1]x̄]), anchor: "center")
  draw.content(P(280, 425), text(size: 10.5pt, style: "italic")[σ], anchor: "center")

  // 曲线 1：I/I0（左轴）
  let cI = ()
  for i in range(0, 301) {
    let s = 10 * i / 300
    cI.push((sx1(s), syL(IoverI0(s))))
  }
  pline1(cI, stroke: 1.7pt)

  // 曲线 2：α₁x̄（右轴）
  let cA = ()
  for i in range(1, 301) {
    let s = 1 + 9 * i / 300
    cA.push((sx1(s), syR(a1xbar(s))))
  }
  pline1(cA, stroke: 1.7pt)

  // 曲线文字标注
  draw.content(P(268, 235), text(size: 10.5pt)[α#sub[1]x̄], anchor: "center")
  draw.content(P(170, 300), text(size: 10.5pt)[I/I#sub[0]], anchor: "center")

  // ================= 下幅（双对数） =================
  draw.rect(P(88, 408), P(470, 690), stroke: 1.1pt)
  // 横轴 0.1, 1, 10, 100
  for (lab, s) in (("0.1", 0.1), ("1", 1), ("10", 10), ("100", 100)) {
    draw.line(P(sx2(s), 690), P(sx2(s), 698), stroke: 1pt)
    draw.content(P(sx2(s), 726), text(size: 9.5pt)[#lab], anchor: "center")
  }
  // 纵轴 0.01, 0.1, 1
  for (lab, v) in (("0.01", 0.01), ("0.1", 0.1), ("1", 1)) {
    draw.line(P(88, sy2(v)), P(80, sy2(v)), stroke: 1pt)
    draw.content(P(73, sy2(v)), text(size: 9.5pt)[#lab], anchor: "east")
  }
  draw.content(P(30, 550), rotate(-90deg, reflow: true, text(size: 10pt)[α#sub[1]x]), anchor: "center")
  draw.content(P(280, 765), text(size: 10.5pt, style: "italic")[σ], anchor: "center")

  // 曲线：σ≤1 贴着底边 α₁x=0.01，之后对数坐标上陡升
  let cLog = ()
  for i in range(0, 301) {
    let s = 0.1 + 99.9 * i / 300
    if s < 1 {
      cLog.push((sx2(s), sy2(0.01)))
    } else {
      cLog.push((sx2(s), sy2(a1x(s))))
    }
  }
  pline1(cLog, stroke: 1.7pt)
})
