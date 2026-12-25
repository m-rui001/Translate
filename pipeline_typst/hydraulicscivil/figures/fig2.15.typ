// =====================================================================
// 图 2.15 —— 底部凹槽（cavity）中的流线与回流涡（x/h 0–9，y/h 0–3.035）
// 原图：figures/fig2.15.png（906×387）
// 上方主流流线近似水平，底部凹槽内形成封闭回流涡；
// 流线由“底壁 y_b(x) 与顶壁 3.035 之间按流函数比例插值”生成（定性重绘）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 906
#let H = 387
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 绘图区：x/h 0..9，y/h 0..3.035
#let X0 = 117.0
#let X1 = 873.0
#let YT = 42.0
#let YB = 297.0
#let S = (YB - YT) / 3.035     // 每单位 y/h 的像素数
#let Ht = 3.035
#let Q(xd, yd) = (X0 + xd * (X1 - X0) / 9.0, YB - yd * S)

// 光滑阶跃：t∈[0,1] → 0..1（三次 smoothstep）
#let ss(t) = {
  let c = calc.clamp(t, 0, 1)
  c * c * (3 - 2 * c)
}
// 底壁轮廓 y_b(x)（量纲 x/h）：左侧高台 1.0，中部凹槽 0，右侧回升到 1.0
#let yb(x) = {
  if x < 0.30 { return 1.0 }
  if x < 1.85 { return 1.0 - ss((x - 0.30) / 1.55) }
  if x < 7.15 { return 0.0 }
  if x < 8.85 { return ss((x - 7.15) / 1.70) }
  return 1.0
}

// 生成一条流线（流函数比例 f）
#let stream(f) = {
  let pts = ()
  for i in range(0, 91) {
    let xd = i * 0.1
    // 在线性插值基础上，叠加热点回流区（x≈0.8–3.8）的抬升，
    // 使主流线绕过回流涡上方而不是穿过涡心
    let w = ss((xd - 0.75) / 1.1) * ss((4.8 - xd) / 1.8)
    let lift = calc.pow(1 - f, 1.5) * 0.78 * w
    let yd = yb(xd) + f * (Ht - yb(xd)) + lift
    pts.push(Q(xd, yd))
  }
  draw.line(..pts.map(p => (p.at(0) * u, -p.at(1) * u)), stroke: st(ink, 0.7pt))
}

// 回流涡：倾斜椭圆
#let ell(cx, cy, a, b, ang, t) = {
  let pts = ()
  for i in range(61) {
    let th = i * calc.pi / 30
    let ex = a * calc.cos(th)
    let ey = b * calc.sin(th)
    let xd = cx + ex * calc.cos(ang) - ey * calc.sin(ang)
    let yd = cy + ex * calc.sin(ang) + ey * calc.cos(ang)
    pts.push(Q(xd, yd))
  }
  draw.line(..pts.map(p => (p.at(0) * u, -p.at(1) * u)), stroke: st(ink, t))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 矩形外框（薄）与顶部粗线
  let (xa, ya) = Q(0, Ht)
  let (xb, ybm) = Q(9, 0)
  draw.rect(P(xa, ya), P(xb, ybm), stroke: st(ink, 0.9pt))
  draw.line(P(xa, ya), P(xb, ya), stroke: st(ink, 1.8pt))

  // 主流流线（共 21 条，自下而上）
  for i in range(23) {
    let f = 0.030 + i * 0.0432
    stream(f)
  }

  // 底壁粗曲线（含左右高台）
  let wall = ()
  for i in range(0, 181) {
    let xd = i * 0.05
    wall.push(Q(xd, yb(xd)))
  }
  draw.line(..wall.map(p => (p.at(0) * u, -p.at(1) * u)), stroke: st(ink, 1.9pt))

  // 凹槽内回流涡：外圈逐渐收紧，核心加粗
  let cx = 2.25
  let cy = 0.47
  let a0 = 1.02
  let b0 = 0.33
  let ang = -5deg
  for s in (1.0, 0.88) { ell(cx, cy, a0 * s, b0 * s, ang, 0.8pt) }
  for s in (0.72, 0.62, 0.53, 0.46) { ell(cx, cy, a0 * s, b0 * s, ang, 1.0pt) }
  ell(cx, cy, a0 * 0.34, b0 * 0.34, ang, 1.5pt)

  // 坐标轴：x 刻度 0..9（底边下方），y 刻度标注（左侧）
  for i in range(10) {
    let (px, py) = Q(i, 0)
    draw.line(P(px, py), P(px, py + 7), stroke: st(ink, 0.9pt))
    txt(px, py + 18, str(i), size: 10pt)
  }
  txt((X0 + X1) / 2, YB + 48, [x/h], size: 11pt)
  for v in (0.0, 1.0, 2.0, 3.0) {
    let yv = if v == 3.0 { Ht } else { v }
    let (_, py) = Q(0, yv)
    draw.line(P(X0, py), P(X0 - 7, py), stroke: st(ink, 0.9pt))
    txt(X0 - 12, py + 4, if v == 3.0 { "3.035" } else { str(v) }, size: 10pt, anchor: "east")
  }
  txt(53, 155, [y/h], size: 11pt)
})
