// =====================================================================
// 图 10-16 —— 2000–2100 年大气 CO₂ 浓度情景（SSP1-1.9 至 SSP5-8.5）
// 原图：figures/ch10_fig16.png（1200×660）
// 绿色：历史（至 2014）；青色/深蓝/橙/红/深红：五条 SSP 路径。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 660
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: 11.65cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")

#let X(yr) = 95 + (yr - 2000) * (940 - 95) / 100.0
#let Y(v) = 852 - (v - 300) * (852 - 15) / 900.0

#let c-green = rgb("#4a7a4a")
#let c-cyan = rgb("#2c9ab8")
#let c-dblue = rgb("#2c3f68")
#let c-orange = rgb("#e08a2a")
#let c-red = rgb("#d9302a")
#let c-dred = rgb("#8a1a1a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 网格
  for v in range(300, 1201, step: 100) {
    ln((95, Y(v)), (940, Y(v)), stroke: st(rgb("#d0d0d0"), 0.6pt))
    txt(84, Y(v), str(v), size: 7.6pt, anchor: "east")
    txt(952, Y(v), str(v), size: 7.6pt, anchor: "west")
  }
  for yr in range(2000, 2101, step: 10) {
    ln((X(yr), 15), (X(yr), 852), stroke: st(rgb("#d0d0d0"), 0.6pt))
    txt(X(yr), 878, str(yr), size: 7.6pt)
  }
  ln((95, 852), (940, 852), stroke: st(ink, 0.8pt))
  ln((95, 15), (95, 852), stroke: st(ink, 0.8pt))
  ln((940, 15), (940, 852), stroke: st(ink, 0.8pt))
  ln((95, 15), (940, 15), stroke: st(ink, 0.8pt))
  txt(18, 420, [CO₂ 浓度（ppm）], size: 8.6pt, angle: 90deg)
  txt(518, 915, [年份], size: 9.4pt)

  // 历史线 2000–2014
  let hist = ((2000, 369), (2005, 379), (2010, 389), (2014, 398))
  pl(hist.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-green, 1.2pt))

  // 各 SSP 路径控制点
  let ssp119 = ((2014, 398), (2020, 410), (2030, 422), (2040, 435), (2050, 441), (2060, 440), (2070, 432), (2080, 420), (2090, 405), (2100, 393))
  let ssp126 = ((2014, 398), (2020, 411), (2030, 428), (2040, 443), (2050, 458), (2060, 469), (2070, 473), (2080, 470), (2090, 462), (2100, 446))
  let ssp245 = ((2014, 398), (2020, 411), (2030, 436), (2040, 463), (2050, 489), (2060, 514), (2070, 543), (2080, 570), (2090, 590), (2100, 603))
  let ssp370 = ((2014, 398), (2020, 411), (2030, 440), (2040, 473), (2050, 513), (2060, 558), (2070, 613), (2080, 674), (2090, 758), (2100, 860))
  let ssp585 = ((2014, 398), (2020, 412), (2030, 444), (2040, 480), (2050, 534), (2060, 590), (2070, 665), (2080, 756), (2090, 870), (2100, 1140))

  let draw-ssp(ctrl, col, t: 1.0pt) = {
    pl(ctrl.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(col, t))
  }
  draw-ssp(ssp119, c-cyan, t: 1.2pt)
  draw-ssp(ssp126, c-dblue, t: 1.2pt)
  draw-ssp(ssp245, c-orange, t: 1.2pt)
  draw-ssp(ssp370, c-red, t: 1.2pt)
  draw-ssp(ssp585, c-dred, t: 1.2pt)

  // 右侧图例
  let leg = ((c-dred, "SSP5-8.5"), (c-red, "SSP3-7.0"), (c-orange, "SSP2-4.5"), (c-dblue, "SSP1-2.6"), (c-cyan, "SSP1-1.9"), (c-green, "历史（−2014）"))
  for i in range(leg.len()) {
    let y = 300 + i * 42
    ln((1015, y), (1050, y), stroke: st(leg.at(i).at(0), 1.4pt))
    txt(1055, y, leg.at(i).at(1), size: 7.8pt, anchor: "west")
  }
})
