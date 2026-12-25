// 图 1.19：频率 100 Hz 时表面声道问题的部分模态曲线图
// AI 手写 CeTZ 矢量重绘（面板坐标按原图量取；曲线用解析函数高密度采样，保证平滑，无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1131
#let H = 913
#let u = 0.01079
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 六个并排模态面板：Mode 1/20/41/42/80/180，深度 0–4000 m（原图框线像素坐标）
  let panels = (
    (x0: 106, x1: 225, base: 106.0, lab: "模态 1"),
    (x0: 284, x1: 403, base: 350.0, lab: "模态 20"),
    (x0: 463, x1: 582, base: 471.5, lab: "模态 41"),
    (x0: 642, x1: 761, base: 701.5, lab: "模态 42"),
    (x0: 820, x1: 939, base: 879.0, lab: "模态 80"),
    (x0: 999, x1: 1118, base: 1060.5, lab: "模态 180"),
  )
  let yt = 19
  let yb = 830
  let blue = rgb("#2a5aa0")
  let clamp01(x) = calc.max(0.0, calc.min(1.0, x))
  // 平滑阶跃，避免包络在截止处出现折角
  let ramp(x) = { let t = clamp01(x); t * t * (3 - 2 * t) }
  let yof(d) = yt + d / 4000 * (yb - yt)

  for pn in panels {
    let (x0, x1, base) = (pn.x0, pn.x1, pn.base)
    box(P, x0, yt, x1, yb, fill: white, stroke: luma(90), sw: 0.65pt)
    tx(P, (x0 + x1) / 2, yb + 24, pn.lab, size: 9pt)
    // 零线（Mode 1 的零线在左框线上；正好与框线重合）
    if base > x0 + 2 {
      ln(P, ((base, yt), (base, yb)), paint: luma(140), thick: 0.55pt)
    }
    for d in rstep(0, 4001, 500) {
      let y = yof(d)
      ln(P, ((x0, y), (x0 + 7, y)), thick: 0.5pt)
    }
  }
  // 纵轴深度标签（仅最左）
  for d in rstep(0, 4001, 500) {
    tx(P, 92, yof(d), str(d), size: 8pt, anchor: "east")
  }
  tx(P, 34, 420, "深度 (m)", size: 9pt, rot: -90deg)

  // 高密度解析采样：每个模态都画成平滑曲线（≥1200 采样点/面板）
  let draw-mode(base, amp-fn, phase-fn, n: 1600, thick: 0.9pt) = {
    let pts = ()
    for i in range(n) {
      let d = 4000 * i / (n - 1)
      let t = d / 4000
      let a = amp-fn(d)
      let ph = phase-fn(d)
      pts.push((base + a * calc.sin(ph), yof(d)))
    }
    draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: blue, thickness: thick))
  }

  // Mode 1：局限在约 500 m 的单个平滑正峰（无相位振荡）
  let m1 = ()
  for i in range(900) {
    let d = 4000 * i / 899
    let a = 55 * calc.exp(-calc.pow((d - 520) / 175, 2))
    m1.push((106 + a, yof(d)))
  }
  ln(P, m1, paint: blue, thick: 1.05pt)

  // Mode 20：被 SOFAR 声道俘获，约 9.5 个周期，在 1700 m 附近振幅略增
  draw-mode(350.0,
    d => (15 + 13 * calc.exp(-calc.pow((d - 1700) / 330, 2))) * ramp((d - 170) / 160) * (1 - ramp((d - 1960) / 190)),
    d => 2 * calc.pi * 9.5 * clamp01((d - 200) / 1850),
    n: 1600, thick: 0.95pt)

  // Mode 41：表面声道模态——海面附近强正峰，向下为小幅振荡，约 17 个周期
  let m41 = ()
  for i in range(1800) {
    let d = 4000 * i / 1799
    let surf = 52 * calc.exp(-calc.pow((d - 42) / 112, 2))
    let body = (
      (3.4 + 2.8 * calc.exp(-calc.pow((d - 2350) / 300, 2)))
      * ramp((d - 230) / 110) * (1 - ramp((d - 2620) / 180))
    )
    let ph = 2 * calc.pi * 17 * clamp01((d - 250) / 2350)
    m41.push((471.5 + surf + body * calc.sin(ph), yof(d)))
  }
  ln(P, m41, paint: blue, thick: 0.85pt)

  // Mode 42：SOFAR 模态，约 19 个周期，2500 m 附近出现大振幅
  draw-mode(701.5,
    d => (15 + 12 * calc.exp(-calc.pow((d - 2470) / 260, 2))) * ramp((d - 90) / 180) * (1 - ramp((d - 2700) / 210)),
    d => 2 * calc.pi * 19 * clamp01((d - 100) / 2700),
    n: 1800, thick: 0.9pt)

  // Mode 80：从海面到约 3800 m 的过渡模态，约 36 个周期
  draw-mode(879.0,
    d => (10.5 + 6.5 * calc.exp(-calc.pow((d - 3220) / 300, 2))) * ramp((d - 10) / 150) * (1 - ramp((d - 3560) / 250)),
    d => 2 * calc.pi * 36 * clamp01(d / 3800),
    n: 2400, thick: 0.8pt)

  // Mode 180：整个水柱内振荡，约 87 个周期；采样密度足够高，避免锯齿状折线
  draw-mode(1060.5,
    d => 28.5 * ramp(d / 160) * (1 - ramp((d - 3700) / 300)),
    d => 2 * calc.pi * 87 * d / 4000,
    n: 4200, thick: 0.72pt)

  // 面板底刻度标签（按原图位置）
  tx(P, 110, yb + 60, "0", size: 7pt)
  tx(P, 216, yb + 60, "0.04", size: 7pt)
  tx(P, 350, yb + 60, "0", size: 7pt)
  tx(P, 471, yb + 60, "0", size: 7pt)
  tx(P, 511, yb + 60, "0.05", size: 7pt)
  tx(P, 551, yb + 60, "0.1", size: 7pt)
  tx(P, 668, yb + 60, "−0.05", size: 7pt)
  tx(P, 701, yb + 60, "0", size: 7pt)
  tx(P, 735, yb + 60, "0.05", size: 7pt)
  tx(P, 842, yb + 60, "−0.05", size: 7pt)
  tx(P, 879, yb + 60, "0", size: 7pt)
  tx(P, 916, yb + 60, "0.05", size: 7pt)
  tx(P, 1060, yb + 60, "0", size: 7pt)
})
