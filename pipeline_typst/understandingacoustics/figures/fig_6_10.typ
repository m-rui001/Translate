// =====================================================================
// 图 6.10 —— 圆形膜（圆板）的九种振动模态三维网格图及特征频率比
// 原图：pipeline_typst/understandingacoustics/figures/fig_6_10.png（952×673 px）
// 曲面 z = J_m(k_{mn} r)·cos(mθ)（极坐标），灰度填充+网格线，按远近排序绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 952
#let Hp = 673
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "en")

#let ink = luma(30)

// 阶乘与第一类贝塞尔函数
#let fact(n) = {
  let r = 1.0
  for k in range(1, n + 1) { r *= k }
  r
}
#let bessel(n, x) = {
  let s = 0.0
  for k in range(0, 22) {
    let p = x / 2
    let term = if p == 0 {
      if 2 * k + n == 0 { 1.0 } else { 0.0 }
    } else {
      calc.pow(p, 2 * k + n) / (fact(k) * fact(k + n))
    }
    if calc.rem(k, 2) == 0 { s += term } else { s -= term }
  }
  s
}

// 绘制一个圆膜模态
#let mode(cx, cy, m, alpha) = {
  let nr = 8
  let nt = 24
  let a = 108
  let b = 46
  let c = 52
  let quads = ()
  for ir in range(0, nr) {
    let r0 = ir / nr
    let r1 = (ir + 1) / nr
    for it in range(0, nt) {
      let t0 = 2 * calc.pi * it / nt
      let t1 = 2 * calc.pi * (it + 1) / nt
      let pr(r, t) = {
        let z = bessel(m, alpha * r) * calc.cos(m * t)
        (
          cx + r * calc.cos(t) * a,
          cy + r * calc.sin(t) * b - z * c,
        )
      }
      let p00 = pr(r0, t0)
      let p10 = pr(r1, t0)
      let p11 = pr(r1, t1)
      let p01 = pr(r0, t1)
      let rm = (r0 + r1) / 2
      let tm = (t0 + t1) / 2
      let zm = bessel(m, alpha * rm) * calc.cos(m * tm)
      // 深度：屏幕 y 越大越靠前，后画
      quads.push((
        depth: rm * calc.sin(tm),
        zm: zm,
        pts: (p00, p10, p11, p01),
      ))
    }
  }
  for q in quads.sorted(key: q => q.depth) {
    let g = calc.round(calc.clamp(150 + 95 * q.zm, 55, 250))
    let gi = int(g)
    let col = rgb(gi, int(g * 0.995), int(g * 0.985))
    let (p0, p1, p2, p3) = q.pts
    draw.line(
      P(..p0), P(..p1), P(..p2), P(..p3),
      close: true, fill: col,
      stroke: (paint: luma(60), thickness: 0.35pt),
    )
  }
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 三行三列模态
  let cols = (160, 476, 792)
  let rows = (118, 336, 556)
  // 第一行：m = 0（轴对称）
  mode(cols.at(0), rows.at(0), 0, 2.40483)
  mode(cols.at(1), rows.at(0), 0, 5.52008)
  mode(cols.at(2), rows.at(0), 0, 8.65373)
  // 第二行：m = 1（偶极）
  mode(cols.at(0), rows.at(1), 1, 3.83171)
  mode(cols.at(1), rows.at(1), 1, 7.01559)
  mode(cols.at(2), rows.at(1), 1, 10.1735)
  // 第三行：更高阶（原图标签被裁去）
  mode(cols.at(0), rows.at(2), 2, 5.13562)
  mode(cols.at(1), rows.at(2), 3, 6.38016)
  mode(cols.at(2), rows.at(2), 2, 8.41724)

  // 第一行文字
  draw.content(P(cols.at(0), 262), text(size: 8pt)[$k_(0 1) a = 2.40483$], anchor: "center")
  draw.content(P(cols.at(0), 280), text(size: 8pt)[$f_(0 1) \/ f_(0 1) = 1.0000$], anchor: "center")
  draw.content(P(cols.at(1), 262), text(size: 8pt)[$k_(0 2) a = 5.52008$], anchor: "center")
  draw.content(P(cols.at(1), 280), text(size: 8pt)[$f_(0 2) \/ f_(0 1) = 2.29541$], anchor: "center")
  draw.content(P(cols.at(2), 262), text(size: 8pt)[$k_(0 3) a = 8.65373$], anchor: "center")
  draw.content(P(cols.at(2), 280), text(size: 8pt)[$f_(0 3) \/ f_(0 1) = 3.59848$], anchor: "center")
  // 第二行文字
  draw.content(P(cols.at(0), 478), text(size: 8pt)[$k_(1 1) a = 3.83171$], anchor: "center")
  draw.content(P(cols.at(0), 496), text(size: 8pt)[$f_(1 1) \/ f_(0 1) = 1.59334$], anchor: "center")
  draw.content(P(cols.at(1), 478), text(size: 8pt)[$k_(1 2) a = 7.01559$], anchor: "center")
  draw.content(P(cols.at(1), 496), text(size: 8pt)[$f_(1 2) \/ f_(0 1) = 2.91729$], anchor: "center")
  draw.content(P(cols.at(2), 478), text(size: 8pt)[$k_(1 3) a = 10.1735$], anchor: "center")
  draw.content(P(cols.at(2), 496), text(size: 8pt)[$f_(1 3) \/ f_(0 1) = 4.23044$], anchor: "center")
})
