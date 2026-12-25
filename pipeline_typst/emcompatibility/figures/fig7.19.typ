// 图 7.19 差分信号（Differential signal）：V+ / V-、V_DM 与 V_CM
#import "./_kit.typ": *
#fig(471, 169, 11.0, u => {
  let hi = 26.0
  let lo = 96.0
  ln(u, (8, hi), (428, hi), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (8, (hi + lo) / 2), (428, 124), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  ln(u, (8, lo), (428, lo), stroke: 0.5pt + gray, dash: (4pt, 3pt))
  // 两条互补梯形波（蓝=正端，灰=负端）
  let w = 78.0
  let x0 = 28.0
  let build(inv: false) = {
    let pts = ((x0, if inv { hi } else { lo }),)
    for k in range(0, 5) {
      let xb = x0 + k * w
      let from = if calc.even(k) != inv { hi } else { lo }
      let to = if calc.even(k) != inv { lo } else { hi }
      if k == 0 {
        pts.push((xb + 6, from))
        pts.push((xb + 14, to))
      } else {
        pts.push((xb - 6, from))
        pts.push((xb + 2, to))
      }
      pts.push((xb + 46, to))
    }
    pts.push((440, if inv { hi } else { lo }))
    pts
  }
  // 灰色互补波（负端）
  pl(u, build(inv: true), stroke: 0.9pt + gray)
  // 蓝色正端
  pl(u, build(inv: false), stroke: 1.2pt + blue)
  txt(u, 190, 10, "差分信号", size: 8pt)
  for (i, x) in (50.0, 128.0, 206.0, 284.0, 362.0).enumerate() {
    txt(u, x, (hi + lo) / 2, if calc.even(i) { "1" } else { "0" }, size: 7.5pt)
  }
  // 右侧标注
  txt(u, 438, hi, "$V+$", size: 7pt, anchor: "left")
  txt(u, 438, lo, "$V-$", size: 7pt, anchor: "left")
  ln(u, (446, hi), (446, lo), stroke: 0.7pt + ink, mark: (start: "stealth", end: "stealth", scale: 0.32, fill: ink))
  txt(u, 454, (hi + lo) / 2, "$V_\"DM\"$", size: 7pt, anchor: "left")
  // V_CM 到地
  ln(u, (446, (hi + lo) / 2), (446, 118), stroke: 0.5pt + ink)
  txt(u, 440, 110, "$V_\"CM\"$", size: 7pt, anchor: "right")
  ln(u, (432, 118), (460, 118), stroke: 0.8pt + ink)
  ln(u, (437, 124), (455, 124), stroke: 0.8pt + ink)
  ln(u, (442, 130), (450, 130), stroke: 0.8pt + ink)
})
