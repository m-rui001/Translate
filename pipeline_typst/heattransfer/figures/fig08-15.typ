// 图 8.15 竖直板上的膜状凝结（水数据，Pr = 2.2 ± 20%）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 7.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1730
#let ph = 824
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 双对数图：Re_c ∈ [2e2, 2e3]，Nu_L ∈ [1e3, 1e4]
  let x0 = 210.0
  let x1 = 1660.0
  let yt = 120.0
  let yb = 655.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - calc.log(200, base: 10)) / 1.0
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - 3.0) / 1.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.6pt)
  // x 对数刻度：2,4,6,8 ×10^2, 2..8×10^3? 原图 2..2×10^3（一个十倍程 200→2000）
  let xt = (200, 300, 400, 500, 600, 700, 800, 900, 1000, 2000)
  for v in xt {
    let xx = X(v)
    draw.line(P(xx, yb), P(xx, yb - (if v in (200, 400, 600, 800, 1000, 2000) { 30 } else { 18 })), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + (if v in (200, 400, 600, 800, 1000, 2000) { 30 } else { 18 })), stroke: 2.0pt)
  }
  L(X(200), yb + 42, [2], size: 17pt)
  L(X(400), yb + 42, [4], size: 17pt)
  L(X(600), yb + 42, [6], size: 17pt)
  L(X(800), yb + 42, [8], size: 17pt)
  L(X(1000) + 30, yb + 42, $10^3$, size: 17pt)
  L(X(2000), yb + 42, [2], size: 17pt)
  L((x0 + x1) / 2, yb + 95, [$"Re"_c = Gamma_c \/ mu$], size: 18pt)
  // y 刻度 1e3..1e4
  for v in (1000, 2000, 3000, 4000, 5000, 6000, 7000, 8000, 9000, 10000) {
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + (if v in (1000, 2000, 4000, 6000, 8000, 10000) { 30 } else { 18 }), yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - (if v in (1000, 2000, 4000, 6000, 8000, 10000) { 30 } else { 18 }), yy), stroke: 2.0pt)
  }
  L(x0 - 32, Y(10000) - 6, $10^4$, size: 17pt)
  L(x0 - 32, Y(8000), [8], size: 16pt)
  L(x0 - 32, Y(6000), [6], size: 16pt)
  L(x0 - 32, Y(4000), [4], size: 16pt)
  L(x0 - 32, Y(2000), [2], size: 16pt)
  L(x0 - 38, Y(1000) + 6, $10^3$, size: 17pt)
  L(95, (yt + yb) / 2, [$overline("Nu")_L$], size: 18pt, rot: -90deg)
  // 数据虚线：沿实测趋势（Re 300→0.7e3 下降，之后回升）
  let dpts = ((230, 7600), (280, 6800), (330, 6300), (380, 5900), (430, 5600), (480, 5300), (530, 5000), (580, 4800), (630, 4600), (680, 4400), (730, 4200), (780, 4000), (830, 3900), (880, 3800), (930, 3700), (980, 3600), (1100, 3100), (1300, 2650), (1500, 2400), (1750, 2050), (1950, 1700), (2000, 1700))
  let dp = ()
  for p in dpts { dp.push(P(X(p.at(0)), Y(p.at(1)))) }
  // 分隔虚线段（Re 900-1000 之间）
  draw.line(..dp, stroke: 2.6pt, dash: (14pt, 9pt))
  // 实测回升段（实线+空心圆）
  let real = ((950, 2250), (1050, 2350), (1200, 2300), (1350, 1950), (1500, 1700), (1700, 2050), (1900, 2150), (2000, 2150))
  // 注意：图中实线段在下方（Nusselt 线）到 Re~1400 结束，上方实测回升段在 1e3 附近
  // Nusselt 理论线（实直斜线，向下）
  let nl = ((1000, 10000 / 1.0), (0, 0))
  let npts = ()
  for i in range(0, 51) {
    let lx = calc.log(200, base: 10) + 0.95 * i / 50.0
    let r = calc.pow(10, lx)
    // Nu ∝ Re^-0.25 近似
    let nn = 6000 * calc.pow(r / 300.0, -0.42)
    npts.push((X(r), Y(calc.max(1000, calc.min(10000, nn)))))
  }
  draw.line(..npts.map(q => P(q.at(0), q.at(1))), stroke: 2.6pt)
  // 图例注记
  // 10% error 箭头与文字（Re~800 处）
  L(1090, 250, [10% 误差], size: 17pt, anchor: "start")
  draw.line(P(1080, 255), P(1030, 255), P(1000, 310), stroke: 2.2pt)
  arrow((1030, 255), (990, 300), stroke: 2.2pt)
  draw.line(P(940, 320), P(1060, 320), stroke: 2.4pt)
  draw.line(P(1010, 340), P(1010, 400), stroke: 2.4pt)
  arrow((1010, 400), (1010, 470), stroke: 2.4pt)
  // Nusselt 理论标注
  L(560, 450, $(overline("Nu")_L)_("Nusselt")$, size: 17pt, anchor: "start")
  draw.line(P(760, 445), P(840, 445), P(930, 415), stroke: 2.2pt)
  arrow((840, 445), (955, 420), stroke: 2.2pt)
  // Laminar / Turbulent range 文字（顶部）
  draw.line(P(960, 42), P(960, 150), stroke: 2.4pt)
  arrow((1140, 38), (1650, 38), stroke: 2.4pt)
  arrow((890, 38), (660, 38), stroke: 2.4pt)
  L(1040, 38, [层流范围], size: 17pt)
  L(1590, 38, [湍流], size: 17pt)
  L(1585, 85, [范围], size: 17pt)
  // 数据点：空心圆（沿总趋势分布）
  let centers = ((245, 7600), (285, 7000), (330, 6400), (380, 6000), (450, 5600), (520, 5200), (580, 4900), (640, 4600), (700, 4400), (780, 4200), (880, 3900), (1000, 3600), (1120, 3100), (1350, 2650), (1550, 2400), (1750, 2050), (1980, 1700), (1980, 2100), (1850, 2150), (1650, 2000), (1500, 1750), (1350, 1900), (1250, 2300), (1100, 2400), (1000, 2300), (930, 2250), (900, 3800), (840, 3800))
  for c in centers {
    draw.circle(P(X(c.at(0)), Y(c.at(1))), radius: 12 * u, fill: white, stroke: 2.8pt)
  }
})
