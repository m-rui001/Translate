// =====================================================================
//  图 ch15_fig18 —— 振荡器关键节点时序：阳极/栅极电压 V_a1、V_a2 与 V_g1、V_g2
//  上两组波形在 V_aL 与 V_aH/V_aH1 之间三角爬升并周期性复位；
//  下两组 V_g 在复位时刻出现向下尖脉冲至 V_gp1，其余保持 V_gH；另标 V_gL
//  关键时间点 t0、t1、t1d；水平虚线给出各电平参考
//  原图：figures/ch15_fig18.png（685×395）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 395, wcm: 14.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 14.0cm, height: 395 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let greenc = rgb("#1a9a6a")
#let blue2 = rgb("#6a9ad0")

#context canvas({
  draw.rect(P(0, 0), P(685, 395), fill: white, stroke: none)

  // 时间轴
  draw.line(P(36, 332), P(628, 332), stroke: st(ink, 1.1pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(636, 332, [t], size: 13pt, style: "italic")
  // 时间点刻度
  for (x, lab) in ((196, [t₀]), (280, [t₁]), (304, [t₁d])) {
    draw.line(P(x, 300), P(x, 336), stroke: st(ink, 0.8pt))
    txt(x, 354, lab, size: 10pt, style: "italic")
  }

  // 各电平参考虚线
  let lvl(y, lab) = {
    draw.line(P(34, y), P(620, y), stroke: st(rgb("#555555"), 0.6pt, dash: (3pt, 3pt)))
    txt(30, y, lab, size: 9pt, anchor: "east")
  }
  // 上区：V_a 电平
  lvl(34, [V_aH])
  lvl(56, [V_aH1])
  lvl(118, [V_aL])
  // 下区：V_g 电平
  lvl(190, [V_gH])
  lvl(212, [V_gp1])
  lvl(274, [V_gL])

  // ============ V_a1（蓝实线）与 V_a2（蓝虚线）三角波 ============
  // 周期呈阶梯式复位：缓慢上升到 V_aH，复位到 V_aL
  let make-saw(start, period, top, bottom) = {
    let pts = ()
    let t = 0
    while t < 600 {
      let x0 = 60 + calc.rem(t, 560)
      let rise = period * 0.86
      pts.push((x0, bottom))
      pts.push((x0 + rise, top))
      pts.push((x0 + rise + 2, bottom))
      t += period
    }
    pts
  }
  let saw1 = make-saw(0, 152, 34, 118)
  let saw2 = make-saw(20, 168, 56, 118)
  pl(saw2, stroke: st(blue2, 1.1pt, dash: (4pt, 3pt)))
  pl(saw1, stroke: st(bluec, 1.4pt))

  // ============ V_g1（蓝实线）与 V_g2（绿实线）下凹脉冲 ============
  // 在 V_a 复位时刻向下窄脉冲
  let vg-line = ()
  for i in range(4) {
    let xr = 60 + i * 152 + 131
    vg-line += ((xr - 12, 190), (xr - 3, 190), (xr, 212), (xr + 4, 212), (xr + 8, 190), (xr + 60, 190))
  }
  pl(vg-line, stroke: st(bluec, 1.4pt))
  let vg2-line = ()
  for i in range(4) {
    let xr = 60 + 20 + i * 168 + 145
    vg2-line += ((xr - 12, 190), (xr - 3, 190), (xr, 212), (xr + 4, 212), (xr + 8, 190), (xr + 70, 190))
  }
  pl(vg2-line, stroke: st(greenc, 1.4pt))

  // 右侧图例
  draw.line(P(640, 52), P(664, 52), stroke: st(bluec, 1.2pt))
  txt(668, 52, [V_a1], size: 9pt, anchor: "west")
  draw.line(P(640, 76), P(664, 76), stroke: st(blue2, 1.2pt, dash: (4pt, 3pt)))
  txt(668, 76, [V_a2], size: 9pt, anchor: "west")
  draw.line(P(640, 206), P(664, 206), stroke: st(bluec, 1.2pt))
  txt(668, 206, [V_g1], size: 9pt, anchor: "west")
  draw.line(P(640, 230), P(664, 230), stroke: st(greenc, 1.2pt))
  txt(668, 230, [V_g2], size: 9pt, anchor: "west")
})