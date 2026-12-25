// =====================================================================
// 图 1-7 —— 全球平均地表温度变化及未来五条共享社会经济路径（SSP）
// 原图：figures/ch1_fig7.png（1200×608）
// 1950–2020 为历史观测/重建（青色线 + 灰色不确定性带），
// 2020 之后为 SSP1-1.9、SSP1-2.6、SSP2-4.5、SSP3-7.0、SSP5-8.5 预估。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 608
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, curve, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve, kit.circle)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

#let c-red = rgb("#c0392b")
#let c-orange = rgb("#e07b28")
#let c-gold = rgb("#d4a72c")
#let c-teal = rgb("#17a398")
#let c-dteal = rgb("#1b6f7a")
#let c-hist = rgb("#5fc2c9")
#let gridc = rgb("#d7d7d7")

#let X(yr) = 42 + (yr - 1950) * (905 - 42) / 150.0
#let Y(t) = 520 - t * (520 - 12) / 6.0

// 历史观测曲线（1950–2020，逐段量取）
#let hist = ((1950, 0.30), (1955, 0.28), (1960, 0.27), (1963, 0.10), (1968, 0.22), (1972, 0.14), (1976, 0.20), (1980, 0.38), (1985, 0.38), (1988, 0.44), (1990, 0.62), (1992, 0.36), (1995, 0.48), (1998, 0.62), (2000, 0.66), (2003, 0.82), (2006, 0.90), (2009, 0.95), (2012, 1.06), (2016, 1.18), (2020, 1.23))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格线与纵轴刻度
  for i in range(0, 13) {
    let t = i * 0.5
    ln((42, Y(t)), (905, Y(t)), stroke: st(gridc, 0.5pt))
    if calc.rem(i, 2) == 0 {
      txt(32, Y(t), if i == 0 { "0" } else { str(i / 2) }, size: 5.8pt, fill: luma(110), anchor: "east")
    } else {
      txt(32, Y(t), str(i / 2), size: 5.8pt, fill: luma(110), anchor: "east")
    }
  }
  ln((42, Y(0)), (905, Y(0)), stroke: st(luma(100), 0.8pt))

  // 横轴年份刻度
  for yr in range(1950, 2101, step: 10) {
    ln((X(yr), Y(0)), (X(yr), Y(0) + 7), stroke: st(luma(100), 0.5pt))
    txt(X(yr), 548, str(yr), size: 5.8pt, fill: luma(110))
  }

  // 标题与纵轴说明
  txt(42, 18, [全球地表温度（°C）], size: 6.4pt, fill: luma(95), anchor: "west")
  txt(72, 38, [相对于 1850—1900 年], size: 6.4pt, fill: luma(95), anchor: "west")
  txt(450, 30, [未来变暖路径，], size: 6.8pt, fill: ink, anchor: "west")
  txt(450, 53, [或“共享社会经济路径”（SSP）。], size: 6.8pt, fill: ink, anchor: "west")

  // 历史段不确定性灰带（围绕历史曲线的上下包络）
  let up = hist.map(p => (X(p.at(0)), Y(p.at(1) + 0.28)))
  let dn = hist.map(p => (X(p.at(0)), Y(p.at(1) - 0.28)))
  pl(up + dn.rev(), fill: rgb("#e3e3e3"), stroke: none, close: true)
  // 历史观测曲线
  curve(hist.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-hist, 1.4pt))

  // 巴黎协定目标区间 1.5–2.0 °C
  rect(42, Y(2.0), 905, Y(1.5), fill: rgb("#dbe7ec").transparentize(20%), stroke: none)
  ln((42, Y(2.0)), (905, Y(2.0)), stroke: st(luma(120), 0.6pt, dash: "dashed"))
  ln((42, Y(1.5)), (905, Y(1.5)), stroke: st(luma(120), 0.6pt, dash: "dashed"))
  txt(60, Y(1.74), [《巴黎协定》目标], size: 6.2pt, fill: luma(70), anchor: "west")
  txt(275, Y(2.08), [2.0°], size: 6.0pt, fill: luma(80), anchor: "west")
  txt(275, Y(1.40), [1.5°], size: 6.0pt, fill: luma(80), anchor: "west")

  // 未来五条路径（2020 起点约 1.23 °C）
  let yr = (2020, 2030, 2040, 2050, 2060, 2070, 2080, 2090, 2100)
  // 不确定性阴影带（先画在后层）
  let band(series, top, bot, col) = {
    let a = series.enumerate().map(p => (X(yr.at(p.at(0))), Y(top.at(p.at(0)))))
    let b = series.enumerate().map(p => (X(yr.at(p.at(0))), Y(bot.at(p.at(0)))))
    pl(a + b.rev(), fill: col, stroke: none, close: true)
  }
  let vh = (1.23, 1.75, 2.25, 2.8, 3.35, 3.85, 4.35, 4.6, 4.78)
  let hi = (1.23, 1.65, 2.05, 2.5, 2.95, 3.4, 3.7, 3.85, 3.92)
  let mid = (1.23, 1.5, 1.75, 2.05, 2.3, 2.5, 2.62, 2.68, 2.72)
  let low = (1.23, 1.45, 1.62, 1.73, 1.78, 1.78, 1.76, 1.74, 1.72)
  let vl = (1.23, 1.38, 1.5, 1.55, 1.55, 1.52, 1.47, 1.43, 1.4)
  let vhT = (1.23, 2.1, 2.9, 3.7, 4.5, 5.2, 5.6, 5.85, 6.0)
  let vhB = (1.23, 1.45, 1.7, 2.05, 2.5, 2.95, 3.35, 3.6, 3.75)
  let hiT = (1.23, 1.85, 2.4, 3.0, 3.55, 4.05, 4.4, 4.65, 4.78)
  let hiB = (1.23, 1.45, 1.68, 2.0, 2.35, 2.7, 2.95, 3.1, 3.18)
  let midT = (1.23, 1.6, 1.9, 2.25, 2.55, 2.78, 2.95, 3.08, 3.18)
  let midB = (1.23, 1.38, 1.55, 1.75, 1.95, 2.12, 2.25, 2.32, 2.38)
  let lowT = (1.23, 1.55, 1.78, 1.95, 2.05, 2.08, 2.1, 2.12, 2.14)
  let lowB = (1.23, 1.35, 1.45, 1.5, 1.5, 1.48, 1.46, 1.44, 1.42)
  let vlT = (1.23, 1.48, 1.68, 1.78, 1.82, 1.83, 1.85, 1.88, 1.9)
  let vlB = (1.23, 1.28, 1.28, 1.22, 1.18, 1.14, 1.1, 1.07, 1.05)
  band(yr, vhT, vhB, rgb("#f4c6bb").transparentize(15%))
  band(yr, hiT, hiB, rgb("#f9d9a8").transparentize(15%))
  band(yr, midT, midB, rgb("#f6e8a8").transparentize(5%))
  band(yr, lowT, lowB, rgb("#bfe8dd").transparentize(15%))
  band(yr, vlT, vlB, rgb("#b9dfea").transparentize(15%))

  // 五条路径主曲线
  pl(vh.enumerate().map(p => (X(yr.at(p.at(0))), Y(p.at(1)))), stroke: st(c-red, 1.5pt))
  pl(hi.enumerate().map(p => (X(yr.at(p.at(0))), Y(p.at(1)))), stroke: st(c-orange, 1.4pt))
  pl(mid.enumerate().map(p => (X(yr.at(p.at(0))), Y(p.at(1)))), stroke: st(c-gold, 1.3pt))
  pl(low.enumerate().map(p => (X(yr.at(p.at(0))), Y(p.at(1)))), stroke: st(c-teal, 1.3pt))
  pl(vl.enumerate().map(p => (X(yr.at(p.at(0))), Y(p.at(1)))), stroke: st(c-dteal, 1.3pt))

  // 2020 年标记竖线与圆圈
  ln((X(2020), 212), (X(2020), Y(1.23)), stroke: st(luma(70), 0.9pt))
  txt(X(2020) - 22, 196, [2020], size: 7.4pt)
  draw.circle(P(X(2020), Y(1.23)), radius: 14 * u, stroke: st(ink, 0.9pt), fill: none)

  // 右侧路径名称
  txt(908, Y(4.7), [极高排放], size: 5.8pt, fill: c-red, anchor: "west")
  txt(908, Y(3.85), [高排放], size: 5.8pt, fill: c-orange, anchor: "west")
  txt(908, Y(2.62), [中等排放], size: 5.8pt, fill: c-gold, anchor: "west")
  txt(908, Y(1.74), [低排放], size: 5.8pt, fill: c-teal, anchor: "west")
  txt(908, Y(1.40), [极低排放], size: 5.8pt, fill: c-dteal, anchor: "west")

  // 最右侧说明文字
  txt(1052, 140, [无减缓措施], size: 5.8pt, fill: c-red, anchor: "west")
  txt(1052, 162, [努力], size: 5.8pt, fill: c-red, anchor: "west")
  txt(1052, 262, [如果《巴黎气候], size: 5.8pt, fill: rgb("#7a6a1c"), anchor: "west")
  txt(1052, 284, [承诺], size: 5.8pt, fill: rgb("#7a6a1c"), anchor: "west")
  txt(1052, 306, [相遇], size: 5.8pt, fill: rgb("#7a6a1c"), anchor: "west")
  txt(1052, 390, [需要净], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
  txt(1052, 412, [零排放], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
  txt(1052, 434, [到约 2050—], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
  txt(1052, 456, [2080 年及], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
  txt(1052, 478, [碳], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
  txt(1052, 500, [移除。], size: 5.8pt, fill: rgb("#2c4f8a"), anchor: "west")
})
