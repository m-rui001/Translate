// =====================================================================
// 图 5.54 —— 频域响应：车身加速度 |z̈_b←n| (a) 与轮载 |F_w←n| (b)
//             被动（灰）与主动（黑）对比（0~25 Hz）
// 原图：figures/fig05-54.png（871×358）
// 说明：谱线含高频毛刺，按原图峰位/峰值与衰减趋势近似重建。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 358
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.53 * 1cm + 0.57 * 1cm, height: H * u * 1cm + 0.53 * 1cm + 0.57 * 1cm, margin: 0.55cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let interp(x, tab) = {
  if x <= tab.at(0).at(0) { return tab.at(0).at(1) }
  for i in range(tab.len() - 1) {
    let a = tab.at(i)
    let b = tab.at(i + 1)
    if x <= b.at(0) {
      let k = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + k * (b.at(1) - a.at(1))
    }
  }
  return tab.at(tab.len() - 1).at(1)
}

// 左图坐标：f 0~25 Hz；|z̈_b←n| 0~0.2 m/s²
#let XL(f) = 96 + f / 25 * 330
#let YL(v) = 315 - v / 0.2 * 285
// 右图坐标：f 0~25 Hz；|F_w←n| 0~80 N
#let XR(f) = 556 + f / 25 * 300
#let YR(v) = 315 - v / 80 * 285

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 车身加速度谱 ============
  draw.line(P(96, 315), P(430, 315), stroke: st(1pt, black))
  draw.line(P(96, 315), P(96, 26), stroke: st(1pt, black))
  for f in (0, 5, 10, 15, 20, 25) {
    let px = XL(f)
    draw.line(P(px, 315), P(px, 321), stroke: st(0.8pt, black))
    txt(px, 329, str(f), size: 10.5pt)
  }
  // 显式刻度文字，避免 str(float) 出现 0.15000000000000002
  for (i, lab) in ("0", "0.05", "0.1", "0.15", "0.2").enumerate() {
    let v = i * 0.05
    draw.line(P(96, YL(v)), P(88, YL(v)), stroke: st(0.8pt, black))
    txt(74, YL(v), lab, size: 11.5pt)
  }
  txt(264, 348, [频率（Hz）], size: 11.5pt, style: "italic")
  draw.content(P(34, 170), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[$|dot(dot(z))_b arrow.l n|$ in m/s#super[2]]), anchor: "center", padding: 0pt)

  // 被动桥（灰）：低频尖峰 + 平台 + 10.5Hz 隆起
  let pas-a = ((0, 0.005), (1, 0.04), (1.5, 0.145), (2.0, 0.10), (2.4, 0.075), (3.0, 0.06),
    (4.0, 0.062), (5.0, 0.056), (6.5, 0.06), (8.0, 0.060), (9.5, 0.068), (10.5, 0.075),
    (11.5, 0.070), (13.0, 0.060), (15.0, 0.048), (17.0, 0.036), (20.0, 0.022), (23.0, 0.012), (25.0, 0.007))
  let act-a = ((0, 0.005), (1, 0.02), (1.5, 0.045), (2.2, 0.03), (3.0, 0.035), (4.0, 0.048),
    (5.0, 0.050), (6.5, 0.052), (8.0, 0.058), (9.5, 0.066), (10.5, 0.078), (11.5, 0.074),
    (13.0, 0.064), (15.0, 0.050), (17.0, 0.038), (20.0, 0.025), (23.0, 0.015), (25.0, 0.010))
  let draw-spec(tab, col, noise: 0.004, seed: 0, t: 0.9pt) = {
    let pts = ()
    for i in range(0, 1250) {
      let f = i * 0.02
      let v = interp(f, tab)
      let n = noise * (calc.sin(f * 17 + seed) + 0.7 * calc.sin(f * 39 + seed * 2) + 0.5 * calc.sin(f * 73 + seed * 3))
      pts.push(P(XL(f), YL(calc.max(0, v + n))))
    }
    draw.line(..pts, stroke: st(t, col))
  }
  draw-spec(pas-a, rgb("#a8a8a8"), noise: 0.0045, seed: 1)
  draw-spec(act-a, rgb("#222222"), noise: 0.0045, seed: 2)

  txt(244, 116, [被动], size: 12.5pt, style: "italic")
  draw.line(P(232, 128), P(154, 224), stroke: st(0.8pt, black))
  txt(256, 158, [主动], size: 12.5pt, style: "italic")
  draw.line(P(246, 170), P(192, 236), stroke: st(0.8pt, black))

  // ============ (b) 轮载谱 ============
  draw.line(P(556, 315), P(860, 315), stroke: st(1pt, black))
  draw.line(P(556, 315), P(556, 26), stroke: st(1pt, black))
  for f in (0, 5, 10, 15, 20, 25) {
    let px = XR(f)
    draw.line(P(px, 315), P(px, 321), stroke: st(0.8pt, black))
    txt(px, 329, str(f), size: 10.5pt)
  }
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(556, YR(v)), P(548, YR(v)), stroke: st(0.8pt, black))
    txt(534, YR(v), str(v), size: 11.5pt)
  }
  txt(710, 348, [频率（Hz）], size: 11.5pt, style: "italic")
  draw.content(P(492, 170), text(size: 12.5pt, style: "italic", rotate(-90deg, reflow: true)[$|F_w arrow.l n|$ in N]), anchor: "center", padding: 0pt)

  let pas-b = ((0, 2), (1, 10), (1.5, 45), (2.0, 35), (2.5, 26), (3.5, 25), (5, 28), (7, 38),
    (9, 52), (10.5, 62), (11.5, 65), (13, 58), (15, 44), (18, 28), (21, 20), (25, 14))
  let act-b = ((0, 2), (1, 8), (2, 15), (3, 20), (4, 24), (5, 27), (7, 36), (9, 50),
    (10.5, 61), (11.5, 67), (13, 60), (15, 46), (18, 30), (21, 21), (25, 14))
  let draw-spec2(tab, col, noise: 3.0, seed: 0, t: 0.9pt) = {
    let pts = ()
    for i in range(0, 1250) {
      let f = i * 0.02
      let v = interp(f, tab)
      let n = noise * (calc.sin(f * 17 + seed) + 0.7 * calc.sin(f * 39 + seed * 2) + 0.5 * calc.sin(f * 73 + seed * 3))
      pts.push(P(XR(f), YR(calc.max(0, v + n))))
    }
    draw.line(..pts, stroke: st(t, col))
  }
  draw-spec2(pas-b, rgb("#a8a8a8"), noise: 2.4, seed: 4)
  draw-spec2(act-b, rgb("#222222"), noise: 2.4, seed: 5)
})
