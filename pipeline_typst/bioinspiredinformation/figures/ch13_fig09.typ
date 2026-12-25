// =====================================================================
//  图 ch13_fig09 —— 振荡器两节点的锯齿波相位关系
//  上：Knee 1 (Anode) 电压在 0–100 s 内周期上升至 ~2.5 V 后骤降；
//  下：Knee 2 (Gate) 维持在 ~1.8 V，在 Anode 骤降时刻出现窄负脉冲
//  原图：figures/ch13_fig09.png（685×357）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 357, wcm: 13.0)
#let (P, rect, txt, pl, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.u)
#set page(width: 13.0cm, height: 357 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let panel(x0, y0, x1, y1, title, col) = {
  txt((x0 + x1) / 2, y0 - 10, title, size: 8pt)
  rect(x0, y0, x1, y1, fill: white, stroke: st(rgb("#cccccc"), 0.6pt))
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.7pt))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.7pt))
  // 刻度
  for (i, t) in ((0, 0), (1, 20), (2, 40), (3, 60), (4, 80), (5, 100)) {
    let x = x0 + t / 100 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 14, [#t], size: 7pt)
  }
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    let y = y1 - v / 2.5 * (y1 - y0)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 6, y, [#(calc.round(v, digits: 1))], size: 7pt, anchor: "east")
  }
  txt(x0 - 28, (y0 + y1) / 2, [电压（V）], size: 8pt, angle: 90deg)
  txt((x0 + x1) / 2, y1 + 32, [时间（s）], size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 357), fill: white, stroke: none)

  // ================= 上图：Knee 1 (Anode) =================
  let (ax0, ay0, ax1, ay1) = (90, 26, 662, 150)
  panel(ax0, ay0, ax1, ay1, [拐点 1（阳极）], rgb("#c04040"))
  let AX(t) = ax0 + t / 100 * (ax1 - ax0)
  let AY(v) = ay1 - v / 2.5 * (ay1 - ay0)
  let redc = rgb("#c04040")
  // 锯齿：上升至 2.5 后骤降；周期 ~40s（在 40, 95 处跳变）
  let pts = ((0, 0.15), (39.5, 2.45), (40, 0.1), (60, 1.25), (94, 2.3), (95, 0.2), (100, 0.55))
  pl(pts.map(p => (AX(p.at(0)), AY(p.at(1)))), stroke: st(redc, 1.0pt))

  // ================= 下图：Knee 2 (Gate) =================
  let (bx0, by0, bx1, by1) = (90, 196, 662, 320)
  panel(bx0, by0, bx1, by1, [拐点 2（栅极）], rgb("#3070b0"))
  let BX(t) = bx0 + t / 100 * (bx1 - bx0)
  let BY(v) = by1 - v / 2.5 * (by1 - by0)
  let bluec = rgb("#3070b0")
  let pts2 = ((0, 1.78), (37.5, 1.80), (38, 0.55), (38.6, 1.72), (39.5, 1.80), (84.5, 1.80), (85, 0.5), (85.8, 1.75), (87, 1.80), (100, 1.80))
  pl(pts2.map(p => (BX(p.at(0)), BY(p.at(1)))), stroke: st(bluec, 1.0pt))
})