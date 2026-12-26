// =====================================================================
// 图 5.57 —— (a) 频响函数 |G_y^RL|, |G_y^RLC| 随频率变化（对数纵轴）；
//             (b) 参数概率密度与 Σ/Q^95 分位标注
// 原图：figures/fig05-57.png（871×414）
// 说明：曲线/直方图按原图峰位、峰值与带宽特征近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 452
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.89 * 1cm, height: H * u * 1cm + 0.89 * 1cm, margin: 0.44cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.7pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))

// 左图坐标：f 100~300 Hz（px 112..436）；对数纵轴 0.2~200（py 382..26）
#let XL(f) = 116 + (f - 100) / 200 * 320
#let YL(v) = 382 - (calc.log(v, base: 10) - calc.log(0.2, base: 10)) / 3.0 * 356

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 频响函数 ============
  draw.line(P(116, 382), P(436, 382), stroke: st(1pt, black))
  draw.line(P(116, 382), P(116, 24), stroke: st(1pt, black))
  // 纵轴为对数刻度：0.2 位于轴底 y=382，200 位于轴顶 y=26
  draw.line(P(116, 382), P(108, 382), stroke: st(0.8pt, black))
  txt(88, 382, "0.2", size: 12pt)
  draw.line(P(116, 26), P(108, 26), stroke: st(0.8pt, black))
  txt(88, 26, "200", size: 12pt)
  // 横轴刻度 100 / 300
  for (f, lab) in ((100, "100"), (300, "300")) {
    draw.line(P(XL(f), 382), P(XL(f), 390), stroke: st(0.8pt, black))
    txt(XL(f), 405, lab, size: 12pt)
  }
  txt(276, 428, [频率 $f$（Hz）], size: 12pt, style: "italic")
  draw.content(P(30, 200), text(size: 12.5pt)[#rotate(-90deg, reflow: true)[$|G_y^"RL"|, |G_y^"RLC"|$ in m/s#super[2]/V]], anchor: "center", padding: 0pt)

  // 水平参考虚线
  for (v, label) in ((140, [$hat(G)_y$]), (55, [$hat(G)_y^"RL"$]), (14, [$hat(G)_y^"RLC"$])) {
    let py = YL(v)
    draw.line(P(120, py), P(436, py), stroke: (paint: black, thickness: 0.7pt, dash: (7pt, 4pt)))
    draw.content(P(128, py - 12), text(size: 12pt)[#label], anchor: "west", padding: 0pt)
  }

  // 曲线：以线性模型 + 峰叠加后转对数
  let curve(fn, t: 1pt, col: black, dash: none) = {
    let pts = ()
    for i in range(0, 800) {
      let f = 100 + i * 0.25
      let v = calc.max(0.205, fn(f))
      pts.push(P(XL(f), YL(v)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: t, dash: dash))
  }
  let base(f) = 0.225 * calc.exp((f - 100) * 0.0052)
  // 灰细实线
  curve(f => base(f) + 7.5 * calc.exp(-((f - 160) / 15) * ((f - 160) / 15)) + 2.2 * calc.exp(-((f - 222) / 22) * ((f - 222) / 22)),
    t: 0.9pt, col: rgb("#8a8a8a"))
  // 灰虚线
  curve(f => base(f) + 18 * calc.exp(-((f - 166) / 11) * ((f - 166) / 11)) + 7 * calc.exp(-((f - 226) / 16) * ((f - 226) / 16)),
    t: 0.9pt, col: rgb("#8a8a8a"), dash: (5pt, 3pt))
  // 黑虚线
  curve(f => base(f) + 36 * calc.exp(-((f - 168) / 9) * ((f - 168) / 9)) + 13 * calc.exp(-((f - 231) / 12) * ((f - 231) / 12)),
    t: 1pt, col: rgb("#222222"), dash: (5pt, 3pt))
  // 黑点线
  curve(f => base(f) + 55 * calc.exp(-((f - 170) / 5.5) * ((f - 170) / 5.5)) + 17 * calc.exp(-((f - 230) / 10) * ((f - 230) / 10)),
    t: 1pt, col: rgb("#222222"), dash: (1.2pt, 2.2pt))
  // 黑粗实线（主峰最高）
  curve(f => base(f) + 118 * calc.exp(-((f - 170) / 6.0) * ((f - 170) / 6.0)) + 10.5 * calc.exp(-((f - 230) / 10) * ((f - 230) / 10)),
    t: 1.4pt, col: rgb("#111111"))
  txt(276, 451, [(a)], size: 12pt)

  // ============ (b) 概率密度直方图 ============
  let x0 = 580
  let x1 = 850
  let yb = 382
  let yt = 28
  // 坐标换算：x 0~50；y 0~0.3
  let XB(v) = x0 + v / 50 * (x1 - x0)
  let YB(v) = yb - v / 0.3 * (yb - yt)
  draw.line(P(x0, yb), P(x1, yb), stroke: st(1pt, black))
  draw.line(P(x0, yb), P(x0, yt), stroke: st(1pt, black))
  draw.line(P(x0, yt), P(x0 - 8, yt), stroke: st(0.8pt, black))
  txt(x0 - 26, yt, "0.3", size: 12pt)
  txt(x0 - 14, yb, "0", size: 12pt, anchor: "east")
  // 横轴刻度 0 / 50
  for (v, lab) in ((0, "0"), (50, "50")) {
    draw.line(P(XB(v), yb), P(XB(v), yb + 8), stroke: st(0.8pt, black))
    txt(XB(v), 405, lab, size: 12pt)
  }
  txt((x0 + x1) / 2, 428, [$tilde(G)_y^"RL", tilde(G)_y^"RLC"$ in m/s#super[2]/V], size: 11pt, style: "italic")
  draw.content(P(496, 200), text(size: 12.5pt)[#rotate(-90deg, reflow: true)[$p(tilde(G)_y^"RL"), p(tilde(G)_y^"RLC")$]], anchor: "center", padding: 0pt)

  // 直方图柱（两组分布的混合）
  let nb = 68
  let bw = 50 / nb
  for i in range(nb) {
    let xc = (i + 0.5) * bw
    let h1 = 0.255 * calc.exp(-0.5 * ((xc - 7.0) / 2.0) * ((xc - 7.0) / 2.0))
    let h2 = 0.066 * calc.exp(-0.5 * ((xc - 28.5) / 6.0) * ((xc - 28.5) / 6.0))
    let h = h1 + h2 + 0.004 * (calc.sin(i * 12.9) * 0.5 + 0.5) * (if xc > 15 and xc < 45 { 1 } else { 0.2 })
    if h > 0.002 {
      draw.rect(P(XB(i * bw), YB(h)), P(XB((i + 1) * bw) - 0.6, yb), fill: rgb("#bcbcbc"), stroke: st(0.25pt, rgb("#555555")))
    }
  }
  // 竖线（Σ 与 Q^95）
  for (v, label, lx) in ((4.0, [$Sigma_"RLC"$], XB(4.0)), (15.5, [$Q_"RLC"^"95"$], XB(15.5)),
      (29.0, [$Sigma_"RL"$], XB(29.0)), (39.0, [$Q_"RL"^"95"$], XB(39.0))) {
    draw.line(P(XB(v), yt), P(XB(v), yb), stroke: st(0.7pt, rgb("#555555")))
    draw.content(P(lx, 14), text(size: 9.5pt)[#label], anchor: "center", padding: 0pt)
  }
  txt(716, 451, [(b)], size: 12pt)
})
