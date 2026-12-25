// =====================================================================
// 图 4.22 —— 弹簧-阻尼器集总参数力学模型（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_22.png（717×406 px）
//
// 质量-弹簧(K1)-粘性阻尼器(Rm)串联系统：左端为参考点/质点，
// 右端固定于刚性墙；虚线框表示系统边界；标出位移变量 X1、X2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 717
#let H = 406
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.8pt)
#let thin = stroke(paint: ink, thickness: 1.2pt)
#let dash = (paint: ink, thickness: 1.6pt, dash: (8pt, 7pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 虚线系统边界 ----------
  draw.line(P(120, 10), P(668, 10), stroke: dash)
  draw.line(P(120, 10), P(120, 390), stroke: dash)
  draw.line(P(120, 390), P(668, 390), stroke: dash)

  // ---------- 左侧质点 ----------
  draw.circle(P(14, 163), radius: 6 * u, fill: ink, stroke: none)
  draw.line(P(14, 163), P(212, 163), stroke: st)

  // ---------- 弹簧 K1（螺旋线） ----------
  // 两端直线段 + 中间 5 个圈
  let coil = ()
  let x0 = 214
  let x1 = 430
  let n = 5
  let span = x1 - x0
  let per = span / n
  let cy = 165
  let amp = 31
  coil.push(P(x0, cy))
  for i in range(0, n) {
    let xc = x0 + (i + 0.5) * per
    // 每个圈为竖直椭圆（上半后、前下）
    let c = ()
    for k in range(0, 33) {
      let a = 2 * calc.pi * k / 32
      c.push(P(xc + (per / 2 - 2) * calc.cos(a), cy - amp + amp * calc.sin(a) + 16))
    }
    if i == 0 {
      // 首圈从水平线接入：上方弧
      coil.push(P(x0, cy))
    }
  }
  // 用更简单可靠的方式绘制：正弦式螺旋（上弧与前弧交替）
  let spring = ()
  let xa = 210
  let xb = 430
  let turns = 5
  let seg = (xb - xa) / turns
  spring.push(P(xa, cy))
  for i in range(0, turns) {
    let xs = xa + i * seg
    // 后半弧：从下到上（经过左侧）
    for k in range(0, 13) {
      let t = k / 12
      let a = calc.pi * t
      spring.push(P(xs + seg * 0.25 * (1 - calc.cos(a)) + 0, cy - 24 + 30 * calc.sin(a) * 0 + 0))
    }
  }
  // 重画：采用六个竖直椭圆环（与 parser 的 K1 螺旋一致）
  let loops = ()
  loops.push(P(210, cy))
  for i in range(0, turns) {
    let xc = 210 + (i + 0.5) * seg
    let arc = ()
    for k in range(0, 25) {
      let a = (calc.pi - 2 * calc.pi * k / 24) * 1deg
      arc.push(P(xc + (seg * 0.5 - 2) * calc.cos(a), cy + 28 * calc.sin(a)))
    }
    draw.line(..arc, stroke: st)
    if i < turns - 1 {
      let xnext = 210 + (i + 1) * seg
      // 从底部到下一圈底部
      draw.line(P(xc + seg * 0.25, cy + 26), P(xnext - seg * 0.25, cy + 26), stroke: st)
    }
  }
  draw.line(P(210, cy), P(430, cy), stroke: st)
  draw.line(P(430, 163), P(460, 163), stroke: st)
  draw.line(P(430, 163), P(470, 163), stroke: st)
  draw.content(P(285, 222), text(size: 13pt, fill: ink, $K_1$), anchor: "center")

  // ---------- 阻尼器 Rm ----------
  // 活塞杆
  draw.line(P(430, 163), P(525, 163), stroke: st)
  // 活塞板
  draw.line(P(525, 130), P(525, 200), stroke: st)
  // 缸筒（右侧封闭，左侧有杆孔缺口）
  draw.line(P(490, 120), P(612, 120), stroke: st)
  draw.line(P(612, 120), P(612, 205), stroke: st)
  draw.line(P(490, 205), P(612, 205), stroke: st)
  draw.line(P(490, 120), P(490, 150), stroke: st)
  draw.line(P(490, 178), P(490, 205), stroke: st)
  draw.content(P(540, 238), text(size: 13pt, fill: ink, $R_m$), anchor: "center")
  // 右侧连杆到墙
  draw.line(P(612, 163), P(672, 163), stroke: st)

  // ---------- 固定墙 ----------
  draw.line(P(672, 20), P(672, 280), stroke: st)
  for i in range(0, 6) {
    let y = 50 + i * 42
    draw.line(P(672, y), P(712, y - 36), stroke: st)
  }

  // ---------- 位移箭头 X1 ----------
  draw.line(P(20, 222), P(20, 312), stroke: thin)
  draw.line(P(20, 312), P(68, 312), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(96, 322), text(size: 14pt, fill: ink, $X_1$), anchor: "center")

  // ---------- 位移箭头 X2 ----------
  draw.line(P(445, 165), P(445, 315), stroke: thin)
  draw.line(P(445, 315), P(522, 315), stroke: thin, mark: (end: "stealth", scale: 0.85))
  draw.content(P(552, 322), text(size: 14pt, fill: ink, $X_2$), anchor: "center")
})
