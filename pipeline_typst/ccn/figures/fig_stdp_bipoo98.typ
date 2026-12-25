// STDP（Bi & Poo 1998）：EPSC 变化百分比 vs 脉冲时间差，含 Δt<0 / Δt>0 插图
#set page(width: 15cm, height: 13.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1292, 1122, wcm: 15.0)
#let (P, txt, arr, ln, circle, rect, dash, pl) = (K.P, K.txt, K.arr, K.ln, K.circle, K.rect, K.dash, K.pl)
#context canvas({
  draw.rect(P(0,0), P(1292,1122), fill: white, stroke: none)
  // 插图：Δt < 0 与 Δt > 0 波形
  txt(120, 30, [Δt < 0], size: 11pt)
  txt(700, 30, [Δt > 0], size: 11pt)
  // 波形（ΔΔ 后放电）
  pl(((110, 200), (130, 200), (138, 150), (146, 240), (154, 200), (260, 200), (330, 200), (338, 180), (346, 200), (480, 200)), stroke: st(ink, 1.4pt))
  pl(((700, 200), (720, 200), (728, 160), (736, 240), (744, 200), (800, 200), (880, 200), (888, 180), (896, 200), (1020, 200)), stroke: st(ink, 1.4pt))
  // 坐标轴
  let ox = 130.0; let oy = 640.0
  arr((ox, oy), (1040, oy), scale: 0.6)
  arr((540, oy + 300), (540, 280), scale: 0.6)
  txt(520, 1020, [峰电位时间（ms）], size: 11pt)
  txt(44, 420, [EPSC 幅值变化（%）], size: 11pt, angle: -90deg)
  // x 刻度 -80..80
  for v in (-80, -40, 0, 40, 80) {
    let x = ox + (v + 100) * 4.6
    ln((x, oy), (x, oy + 8), stroke: st(ink, 1.0pt)); txt(x, oy + 24, [#v], size: 9pt)
  }
  // y 刻度 -60..100
  for v in (-60, -40, -20, 0, 20, 40, 60, 80, 100) {
    let y = oy - v * 3.0
    ln((ox - 8, y), (ox, y), stroke: st(ink, 1.0pt)); txt(ox - 16, y, [#v], size: 9pt, anchor: "end")
  }
  dash((ox, oy), (1040, oy))
  dash((540, oy + 300), (540, 280))
  // 散点：左侧负变化/接近零，右侧正变化
  let pts = ((-85, 0), (-75, 2), (-65, -8), (-55, 5), (-45, 0), (-35, -14), (-25, -6), (-18, -24), (-12, -32), (-8, -20),
             (-5, 22), (-2, 2), (2, 88), (5, 82), (8, 70), (12, 52), (16, 42), (20, 38), (24, 22), (28, 18), (34, 28),
             (40, 12), (48, 20), (56, 4), (64, 8), (72, -2), (82, 6))
  for p in pts { circle(ox + (p.at(0) + 100) * 4.6, oy - p.at(1) * 3.0, 6, fill: white, stroke: st(ink, 1.2pt)) }
})
