// 图 3.32(a) —— 太阳黑子数据：近方形面板的折线图（原图 600×600，ggplot 风格）
// 横轴 year（1700–2000），纵轴 number（0–180）；展示约 11 年周期的太阳黑子数。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8 / W

// 年度太阳黑子数（按 11 年周期与若干峰值变化的合成近似）
#let ss(year) = {
  let phase = calc.rem(year - 1700.0, 11.1) / 11.1
  // 不对称周期形状：上升快、下降缓
  let base = if phase < 0.35 { calc.sin(phase / 0.35 * calc.pi / 2) } else { calc.cos((phase - 0.35) / 0.65 * calc.pi / 2) }
  let amp = 72 + 38 * calc.sin((year - 1700) * 0.061) + 22 * calc.sin((year - 1700) * 0.143 + 0.7)
  let spike = if year > 1940 and year < 1960 { 1.5 } else { 1.0 }
  base * amp * spike + 2 * calc.sin(year * 2.3)
}

#fig(W, H, u, P => {
  let px0 = 60
  let px1 = 580
  let py0 = 18
  let py1 = 540
  let x(year) = 72 + (year - 1700) * 2.48 // 1700..2000 → 72..568
  let y(v) = 520 - v * 2.85 // 0..175
  gpanel(P, px0, py0, px1, py1, xg: (x(1750), x(1800), x(1850), x(1900), x(1950), x(2000)), yg: (y(0), y(50), y(100), y(150)))
  // 折线
  let pts = ()
  for yr in range(1700, 2001) {
    pts.push((x(yr), y(ss(yr))))
  }
  ln(P, pts, paint: black, sw: 1.4pt)
  // 坐标轴标签
  for yr in (1700, 1800, 1900, 2000) {
    t(P, x(yr), py1 + 20, str(yr), size: 9pt, anchor: "center")
  }
  for v in (0, 50, 100, 150) {
    t(P, px0 - 6, y(v), str(v), size: 9pt, anchor: "end")
  }
  t(P, 320, 590, "year", size: 11pt, anchor: "center")
  t(P, 22, 280, "number", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
