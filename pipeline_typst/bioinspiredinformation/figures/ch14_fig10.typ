// =====================================================================
//  图 ch14_fig10 —— 耦合振荡器网络的刺激与响应时序
//  自上而下：Stimulus 1 (V1)、Stimulus 2 (V2)（0/20 V 方波脉冲）；
//  ON / OFF 振荡器频率（Hz）；Sync Oscillator 输出电压（在 48–55 s 出现高频脉冲串）
//  原图：figures/ch14_fig10.png（685×705）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 705, wcm: 13.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 13.0cm, height: 705 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 705), fill: white, stroke: none)

  let x0 = 84
  let x1 = 632
  let X(t) = x0 + t / 70 * (x1 - x0)

  // 通用面板
  let panel(y0, y1, title, ymax, yticks) = {
    txt((x0 + x1) / 2, y0 - 12, title, size: 8pt)
    rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#999999"), 0.7pt))
    draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt))
    draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt))
    let Y(v) = y1 - v / ymax * (y1 - y0)
    for v in yticks {
      draw.line(P(x0, Y(v)), P(x0 - 4, Y(v)), stroke: st(ink, 0.6pt))
      txt(x0 - 6, Y(v), [#v], size: 6.5pt, anchor: "east")
    }
    for t in (0, 10, 20, 30, 40, 50, 60, 70) {
      draw.line(P(X(t), y1), P(X(t), y1 + 4), stroke: st(ink, 0.6pt))
      txt(X(t), y1 + 12, [#t], size: 6.5pt)
    }
    txt(x0 - 28, (y0 + y1) / 2, [电压（V）], size: 7.5pt, angle: 90deg)
    txt((x0 + x1) / 2, y1 + 26, [时间（s）], size: 7.5pt)
  }

  // ---------- 1. Stimulus 1 ----------
  let Y1(v) = 150 - v / 25 * 120
  panel(30, 150, [刺激 1（V1）], 25, (0, 10, 20))
  // V1: 0-20 s 高 20V，20-44 低 0，44-58 高，58-70 低
  let v1 = ((0, 0), (2, 0), (2, 20), (20, 20), (20, 0), (44, 0), (44, 20), (58, 20), (58, 0), (70, 0))
  pl(v1.map(p => (X(p.at(0)), Y1(p.at(1)))), stroke: st(rgb("#5a7ab0"), 0.9pt))

  // ---------- 2. Stimulus 2 ----------
  let Y2(v) = 275 - v / 25 * 100
  panel(155, 275, [刺激 2（V2）], 25, (0, 10, 20))
  // V2: 0-2 低，2-22 高，22-52 低，52-62 高，62-70 低
  let v2 = ((0, 0), (2, 0), (2, 20), (22, 20), (22, 0), (52, 0), (52, 20), (62, 20), (62, 0), (70, 0))
  pl(v2.map(p => (X(p.at(0)), Y2(p.at(1)))), stroke: st(rgb("#2f9a4a"), 0.9pt))

  // ---------- 3. Frequency ON / OFF ----------
  let Y3(v) = 400 - v / 25 * 100
  panel(280, 400, [ON 与 OFF 振荡器], 25, (0, 10, 20))
  // ON 振荡器：低 ~15 Hz / 高 ~24 Hz 随刺激切换
  let onpts = ()
  for i in range(140) {
    let t = i / 139 * 70
    let f = if (t < 20 or (t > 44 and t < 58)) { 24 } else { 15 }
    onpts.push((X(t), Y3(f)))
  }
  pl(onpts, stroke: st(rgb("#2f9a4a"), 0.9pt))
  // OFF 振荡器：反相（高 23，低 14）
  let offpts = ()
  for i in range(140) {
    let t = i / 139 * 70
    let f = if (t < 2 or (t > 22 and t < 52) or t > 62) { 23 } else { 14 }
    offpts.push((X(t), Y3(f)))
  }
  pl(offpts, stroke: st(rgb("#5a7ab0"), 0.9pt))
  // 图例
  draw.line(P(480, 292), P(500, 292), stroke: st(rgb("#2f9a4a"), 0.9pt))
  txt(504, 292, [ON 振荡器], size: 6.5pt, anchor: "west")
  draw.line(P(480, 304), P(500, 304), stroke: st(rgb("#5a7ab0"), 0.9pt))
  txt(504, 304, [OFF 振荡器], size: 6.5pt, anchor: "west")

  // ---------- 4. Sync Oscillator ----------
  let Y4(v) = 555 - v / 6 * 95
  panel(410, 555, [同步振荡器], 6, (0, 5))
  // 红色脉冲串：仅在 ~48–55 s 高频出现
  for i in range(40) {
    let t = 48 + i * 0.18
    draw.line(P(X(t), Y4(0)), P(X(t), Y4(5)), stroke: st(rgb("#d04040"), 1.0pt))
  }
  draw.line(P(X(0), Y4(0)), P(X(70), Y4(0)), stroke: st(rgb("#d04040"), 0.7pt))
})