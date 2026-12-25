// =====================================================================
// 图 3-4 —— 全球平均气温与海表温度变化（1850–2024）
// 原图：figures/ch3_fig4.png（1200×1040）
// 上面板：北半球（蓝）与南半球（绿）气温距平（相对 1971–2000）；
// 下面板：全球平均海表温度距平（棕）。橙色框标注 1940–1970 平台期与
// 1975 年后增暖期，橙色虚线标注 20 世纪初增暖起点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 1040
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.6pt, lang: "zh", region: "cn")

#let c-blue = rgb("#3f6fb5")
#let c-green = rgb("#4f9e3a")
#let c-brown = rgb("#7a4a2a")
#let orange = rgb("#d97a3a")
#let gridc = rgb("#e0e0e0")

#let X(yr) = 68 + (yr - 1850) * (1132 - 68) / 175.0

// 分段线性插值
#let interp(pts, yr) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (y0, v0) = pts.at(i)
    let (y1, v1) = pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
  }
  v
}

// 控制点（距平，°C）
#let nh = ((1880, -0.42), (1890, -0.45), (1900, -0.35), (1910, -0.62), (1920, -0.35), (1930, -0.25), (1940, 0.0), (1950, -0.15), (1960, -0.15), (1970, -0.15), (1975, -0.20), (1980, 0.0), (1990, 0.15), (2000, 0.30), (2010, 0.48), (2015, 0.72), (2020, 0.92), (2024, 0.80))
#let sh = ((1880, -0.42), (1890, -0.48), (1900, -0.45), (1910, -0.60), (1920, -0.42), (1930, -0.45), (1940, -0.05), (1950, -0.45), (1960, -0.45), (1970, -0.42), (1975, -0.30), (1980, -0.05), (1990, 0.02), (2000, 0.12), (2010, 0.22), (2015, 0.30), (2020, 0.36), (2024, 0.40))
#let sst = ((1850, -0.25), (1860, -0.30), (1870, -0.32), (1880, -0.30), (1890, -0.34), (1900, -0.36), (1910, -0.52), (1915, -0.55), (1920, -0.35), (1930, -0.24), (1940, 0.0), (1945, 0.12), (1950, -0.03), (1960, 0.0), (1970, -0.05), (1975, -0.10), (1980, 0.08), (1990, 0.16), (2000, 0.30), (2008, 0.32), (2015, 0.42), (2016, 0.60), (2020, 0.55), (2024, 0.58))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上面板：气温距平 =================
  let t-top = 50
  let t-bot = 440
  let YT(v) = t-bot - (v + 1.0) * (t-bot - t-top) / 2.0
  for i in range(-5, 6) {
    let v = i * 0.2
    if i != 0 and calc.rem(i, 2) == 0 { ln((68, YT(v)), (1136, YT(v)), stroke: st(gridc, 0.5pt)) }
    txt(58, YT(v), if v == 0.0 { "0" } else { str(calc.round(v, digits: 1)) }, size: 6.6pt, anchor: "east")
  }
  ln((68, t-top), (68, t-bot), stroke: st(luma(80), 0.8pt))
  ln((68, t-bot), (1136, t-bot), stroke: st(luma(80), 0.8pt))
  for yr in range(1850, 2026, step: 25) {
    ln((X(yr), t-bot), (X(yr), t-bot + 6), stroke: st(luma(100), 0.6pt))
    txt(X(yr), t-bot + 18, str(yr), size: 7.2pt)
  }
  for yr in range(1850, 2026, step: 5) {
    if calc.rem(yr, 25) != 0 { ln((X(yr), t-bot), (X(yr), t-bot + 3), stroke: st(luma(120), 0.4pt)) }
  }
  txt(18, 245, [温度变化（°C）], size: 7.6pt, angle: 90deg)
  txt(602, t-bot + 38, [年], size: 7.8pt)

  // 橙色时段框
  rect(X(1940), t-top, X(1970), t-bot, fill: orange.transparentize(72%), stroke: st(orange, 0.8pt))
  rect(X(1975), t-top, X(2024), t-bot, fill: orange.transparentize(72%), stroke: st(orange, 0.8pt))
  ln((X(1910), t-top + 60), (X(1910), t-bot), stroke: st(orange, 1.1pt, dash: "dashed"))

  // 标题与图例
  txt(88, 76, [全球平均气温变化], size: 8.6pt, anchor: "west")
  txt(140, 100, [（相对于 1971—2000 年平均值）], size: 8.6pt, anchor: "west")
  ln((130, 132), (165, 132), stroke: st(c-blue, 1.4pt))
  txt(174, 132, [北半球], size: 7.6pt, anchor: "west")
  ln((130, 160), (165, 160), stroke: st(c-green, 1.4pt))
  txt(174, 160, [南半球], size: 7.6pt, anchor: "west")

  // 说明文字
  txt(X(1910) + 8, YT(-0.05), [约早], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1910) + 8, YT(-0.14), [20 世纪], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1910) + 8, YT(-0.23), [变暖], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1945), YT(0.10), [1940 年至约 1970 年的平台期], size: 7.0pt)
  txt(X(2000), YT(0.68), [1975 年后的变暖], size: 7.0pt)

  // 生成逐年序列并绘制
  let yearly(ctrl, start, amp1, amp2) = {
    let pts = ()
    for yr in range(start, 2025) {
      let v = interp(ctrl, yr) + amp1 * calc.sin(yr * 2.37) + amp2 * calc.sin(yr * 0.71 + 0.6) + amp2 * calc.sin(yr * 1.33 + 1.9)
      pts.push((X(yr), YT(v)))
    }
    pts
  }
  pl(yearly(nh, 1880, 0.055, 0.045), stroke: st(c-blue, 1.15pt))
  pl(yearly(sh, 1880, 0.045, 0.035), stroke: st(c-green, 1.15pt))

  // ================= 下面板：海表温度距平 =================
  let b-top = 560
  let b-bot = 960
  let YB(v) = b-bot - (v + 0.6) * (b-bot - b-top) / 1.3
  for i in range(-6, 8) {
    let v = i * 0.1
    if i != 0 and calc.rem(i, 2) == 0 { ln((68, YB(v)), (1136, YB(v)), stroke: st(gridc, 0.5pt)) }
    txt(58, YB(v), if v == 0.0 { "0" } else { str(calc.round(v, digits: 1)) }, size: 6.6pt, anchor: "east")
  }
  ln((68, b-top), (68, b-bot), stroke: st(luma(80), 0.8pt))
  ln((68, b-bot), (1136, b-bot), stroke: st(luma(80), 0.8pt))
  for yr in range(1850, 2026, step: 25) {
    ln((X(yr), b-bot), (X(yr), b-bot + 6), stroke: st(luma(100), 0.6pt))
    txt(X(yr), b-bot + 18, str(yr), size: 7.2pt)
  }
  for yr in range(1850, 2026, step: 5) {
    if calc.rem(yr, 25) != 0 { ln((X(yr), b-bot), (X(yr), b-bot + 3), stroke: st(luma(120), 0.4pt)) }
  }
  txt(18, 755, [SST 变化（°C）], size: 7.6pt, angle: 90deg)
  txt(600, b-bot + 38, [年份], size: 7.8pt)

  rect(X(1940), b-top, X(1970), b-bot, fill: orange.transparentize(72%), stroke: st(orange, 0.8pt))
  rect(X(1975), b-top, X(2024), b-bot, fill: orange.transparentize(72%), stroke: st(orange, 0.8pt))
  ln((X(1910), b-top + 150), (X(1910), b-bot), stroke: st(orange, 1.1pt, dash: "dashed"))

  txt(88, 586, [全球平均海表温度（SST）变化], size: 8.6pt, anchor: "west")
  txt(140, 612, [（相对于 1971—2000 年平均值）], size: 8.6pt, anchor: "west")

  txt(X(1910) + 8, YB(-0.12), [约早], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1910) + 8, YB(-0.20), [20 世纪], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1910) + 8, YB(-0.28), [变暖], size: 6.8pt, fill: orange, anchor: "west")
  txt(X(1945), YB(0.10), [1940 年至约 1970 年的平台期], size: 7.0pt)
  txt(X(2000), YB(0.50), [1975 年后的变暖], size: 7.0pt)

  let ssts = ()
  for yr in range(1850, 2025) {
    let v = interp(sst, yr) + 0.055 * calc.sin(yr * 2.11) + 0.04 * calc.sin(yr * 0.83 + 0.4) + 0.035 * calc.sin(yr * 1.47 + 2.0)
    ssts.push((X(yr), YB(v)))
  }
  pl(ssts, stroke: st(c-brown, 1.25pt))
})
