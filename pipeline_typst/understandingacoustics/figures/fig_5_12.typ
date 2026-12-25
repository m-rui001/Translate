// =====================================================================
// 图 5.12 —— 弹性体中横波传播的三维网格示意（左半部波动、右半部静止）
// 原图：pipeline_typst/understandingacoustics/figures/fig_5_12.png（796×252 px）
// 黑色网格线表示位移场；红色圆圈与两个箭头表示质点的圆偏振运动方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 796
#let Hp = 252
#let Wc = 13.5
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "en")

#let ink = luma(15)
#let st = 1.5pt + ink
#let red = rgb("#c0392b")

// 波面位移幅值：左段（x<470）为正弦波，向右平滑衰减到 0
#let amp(x) = {
  if x >= 470 { 0 }
  else {
    let decay = 1
    if x > 400 { decay = 1 - (x - 400) / 70 }
    decay * calc.sin(2 * calc.pi * (x - 40) / 145)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 块体尺寸参数：正面 x 45..650，y 底 236、顶 118；深度偏移 (48,-26)
  let x0 = 45; let x1 = 650; let yb = 236; let yt = 118
  let dx = 48; let dy = 26
  let nseg = 96
  let amp0 = 30

  // ---------- 正面：横向网格线（随波形起伏） ----------
  let nv = 9
  for j in range(0, nv + 1) {
    let f = j / nv // 0 底 → 1 顶
    let pts = ()
    for i in range(0, nseg + 1) {
      let x = x0 + (x1 - x0) * i / nseg
      let y = yb - (yb - yt) * f - amp0 * f * amp(x)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: st, smooth: true)
  }
  // ---------- 正面：竖向网格线 ----------
  let nh = 9
  for i in range(0, nh + 1) {
    let x = x0 + (x1 - x0) * i / nh
    let a = amp0 * amp(x)
    draw.line(P(x, yb), P(x, yt - a), stroke: st)
  }

  // ---------- 顶面：沿深度方向的斜线 + 后方横向波线 ----------
  // 顶面前缘曲线
  let topedge = ()
  for i in range(0, nseg + 1) {
    let x = x0 + (x1 - x0) * i / nseg
    topedge.push(P(x, yt - amp0 * amp(x)))
  }
  draw.line(..topedge, stroke: st, smooth: true)
  // 顶面后缘曲线（平移 (dx,-dy)）
  let backedge = ()
  for i in range(0, nseg + 1) {
    let x = x0 + (x1 - x0) * i / nseg
    backedge.push(P(x + dx, yt - amp0 * amp(x) - dy))
  }
  draw.line(..backedge, stroke: st, smooth: true)
  // 顶面纵向分隔线
  for i in range(0, nh + 1) {
    let x = x0 + (x1 - x0) * i / nh
    let a = amp0 * amp(x)
    draw.line(P(x, yt - a), P(x + dx, yt - a - dy), stroke: st)
  }
  // 顶面内部横向线（深度中间位置）
  for k in range(1, 3) {
    let f = k / 3
    let pts = ()
    for i in range(0, nseg + 1) {
      let x = x0 + (x1 - x0) * i / nseg
      pts.push(P(x + dx * f, yt - amp0 * amp(x) - dy * f))
    }
    draw.line(..pts, stroke: 1.1pt + ink, smooth: true)
  }

  // ---------- 右侧面 ----------
  draw.line(P(x1, yb), P(x1 + dx, yb - dy), stroke: st)
  draw.line(P(x1, yt), P(x1 + dx, yt - dy), stroke: st)
  for j in range(1, nv) {
    let y = yb - (yb - yt) * j / nv
    draw.line(P(x1, y), P(x1 + dx, y - dy), stroke: 1.1pt + ink)
  }
  for k in range(1, 3) {
    draw.line(P(x1 + dx * k / 3, yb - dy * k / 3), P(x1 + dx * k / 3, yt - dy * k / 3), stroke: 1.1pt + ink)
  }

  // ---------- 红色圆与运动方向箭头 ----------
  let cx = 245; let cy = 118; let r = 36
  draw.circle(P(cx, cy), radius: r * u, stroke: 1.8pt + red, fill: none)
  // 上部弧形箭头（逆时针方向）
  let a1 = ()
  for i in range(0, 9) {
    let a = calc.pi / 3 + i / 8 * calc.pi / 2
    a1.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..a1, stroke: 2.0pt + ink, smooth: true, mark: (end: "stealth", scale: 0.55))
  // 下部弧形箭头（顺时针方向）
  let a2 = ()
  for i in range(0, 9) {
    let a = -calc.pi / 4 - i / 8 * calc.pi / 3
    a2.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..a2, stroke: 2.0pt + ink, smooth: true, mark: (end: "stealth", scale: 0.55))
})
