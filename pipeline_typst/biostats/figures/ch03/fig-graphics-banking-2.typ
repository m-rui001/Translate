// 图 3.32(b) —— 太阳黑子数据：采用 banking 斜率后的扁宽面板（原图 600×600，ggplot 风格）
// 与 (a) 相同的数据，但面板被压扁（约 4:1 宽高比），折线起伏只占面板下方一小条带。
#import "/figures/_vec_common.typ": *
#let W = 600
#let H = 600
#let u = 8 / W

#let ss(year) = {
  let phase = calc.rem(year - 1700.0, 11.1) / 11.1
  let base = if phase < 0.35 { calc.sin(phase / 0.35 * calc.pi / 2) } else { calc.cos((phase - 0.35) / 0.65 * calc.pi / 2) }
  let amp = 72 + 38 * calc.sin((year - 1700) * 0.061) + 22 * calc.sin((year - 1700) * 0.143 + 0.7)
  base * amp + 2 * calc.sin(year * 2.3)
}

#fig(W, H, u, P => {
  // 扁宽面板：x 130..560，y（数据 0..180）220..350
  let px0 = 130
  let px1 = 560
  let py0 = 220
  let py1 = 350
  let x(year) = 140 + (year - 1700) * 1.37
  let y(v) = 335 - v * 0.55
  gpanel(P, px0, py0, px1, py1, xg: (x(1750), x(1800), x(1850), x(1900), x(1950), x(2000)), yg: (y(0), y(50), y(100), y(150)))
  let pts = ()
  for yr in range(1700, 2001) {
    pts.push((x(yr), y(ss(yr))))
  }
  ln(P, pts, paint: black, sw: 1.3pt)
  // 压缩后的 y 刻度标签（原图左侧文字略有重叠）
  for v in (0, 50, 100, 150) {
    t(P, px0 - 6, y(v), str(v), size: 7pt, anchor: "end")
  }
  for yr in (1700, 1800, 1900, 2000) {
    t(P, x(yr), py1 + 20, str(yr), size: 9pt, anchor: "center")
  }
  t(P, 340, 440, "year", size: 11pt, anchor: "center")
  t(P, 84, 285, "number", size: 11pt, anchor: "center", rot: 90deg)
}, size: 8pt)
