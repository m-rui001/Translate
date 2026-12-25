// =====================================================================
// 图 12.10 —— 克莱布施三次曲面实点的三个仿射限制及 27 条直线（CeTZ 手绘）
// 原图：fig-89.png（1260×364 px）—— 三个并排的橙黄色三叶曲面片，每片上覆盖
//       若干黑色直母线。这里以三个 120° 对称的曲面叶片 + 直线族作矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 12 / 1260
#let Wp = 1260
#let Hp = 364
#let W = Wp * u
#let H = Hp * u
#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#let P(x, y) = (x * u, (Hp - y) * u)
#let c-orange = rgb("#e89020")
#let c-dark = rgb("#7a3a00")
#let c-yellow = rgb("#ffd633")
// 绘制一片曲面叶片：从中心沿角度 φ 方向展开的弯曲扇形
#let petal(cx, cy, R, phi, spread: 42deg, hole: 0.0) = {
  let n = 24
  let pts = ()
  for i in range(0, n + 1) {
    let a = phi - spread + 2 * spread * i / n
    let rr = R * (0.55 + 0.45 * calc.cos(3 * (a - phi))) * (0.88 + 0.12 * calc.sin(4 * a))
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  // 回到中心（或中心孔）
  let inner = ()
  if hole > 0 {
    for j in range(0, n + 1) {
      let i = n - j
      let a = phi + spread - 2 * spread * i / n
      inner.push((cx + hole * R * calc.cos(a), cy + hole * R * calc.sin(a)))
    }
  } else {
    inner = ((cx, cy),)
  }
  pts + inner
}
// 绘制一个面板（三叶片 + 直母线）
#let panel(cx, cy, R, hole: 0.0, seed: 0) = {
  // 中心连接盘（带孔面板则留出白色圆孔）
  let disk = range(0, 41).map(i => {
    let a = 360deg * i / 40
    (cx + 0.42 * R * calc.cos(a), cy + 0.42 * R * calc.sin(a))
  })
  draw.line(..disk.map(p => P(p.at(0), p.at(1))), closed: true, fill: c-orange, stroke: none)
  if hole > 0 {
    let hole-pts = range(0, 41).map(i => {
      let a = 360deg * i / 40
      (cx + hole * R * calc.cos(a), cy + hole * R * calc.sin(a))
    })
    draw.line(..hole-pts.map(p => P(p.at(0), p.at(1))), closed: true, fill: white, stroke: (paint: c-dark, thickness: 0.5pt))
  }
  for k in range(0, 3) {
    let phi = 90deg + 120deg * k
    let poly = petal(cx, cy, R, phi, spread: 68deg, hole: hole)
    draw.line(
      ..poly.map(p => P(p.at(0), p.at(1))),
      closed: true,
      fill: c-orange.transparentize(4%),
      stroke: (paint: c-dark, thickness: 0.5pt),
    )
  }
  // 黑色直母线：在叶片范围内画出若干条不同方向的直线段（示意 27 条直线）
  for k in range(0, 9) {
    let a = (15 + 40 * k + seed) * 1deg
    let off = 12 + 7 * k
    let d = (
      cx + off * calc.cos(a + 90deg),
      cy + off * calc.sin(a + 90deg),
    )
    let dir = (calc.cos(a), calc.sin(a))
    let L = R * (0.55 + 0.07 * calc.rem(k, 4))
    let p0 = (d.at(0) - L * dir.at(0), d.at(1) - L * dir.at(1))
    let p1 = (d.at(0) + L * dir.at(0), d.at(1) + L * dir.at(1))
    draw.line(
      P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
      stroke: (paint: rgb("#2a2a2a"), thickness: 0.75pt),
    )
  }
}
#context canvas({
  draw.rect((0, 0), (W, H), fill: white, stroke: none)
  // 左：带中心孔的仿射片（三条叶瓣）
  panel(205, 190, 175, hole: 0.22, seed: 0)
  // 中：光滑片
  panel(625, 188, 165, hole: 0, seed: 11)
  // 右：光滑片
  panel(1040, 188, 165, hole: 0, seed: 23)
})
