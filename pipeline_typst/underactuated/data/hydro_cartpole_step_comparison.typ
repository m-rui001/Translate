// =====================================================================
// 图 hydro_cartpole_step_comparison —— 倒立摆阶跃响应对比曲线（仿真图近似）
// 原图：data/hydro_cartpole_step_comparison.png（1041×781）
// 含两组时间曲线（蓝/橙）与坐标轴。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 1041
#let H = 781
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, pl, curve, txt) = (k.P, k.rect, k.ln, k.pl, k.curve, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans",), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 两个子图坐标框
  for (x0, y0, x1, y1) in ((90, 70, 500, 360), (570, 70, 980, 360)) {
    pl(((x0, y0), (x0, y1), (x1, y1)), stroke: st(ink, 1.2pt))
    for i in range(1, 5) { ln((x0 + i * (x1 - x0) / 5, y1), (x0 + i * (x1 - x0) / 5, y1 + 6), stroke: st(ink, 0.8pt)) }
  }
  // 左图：位置阶跃曲线
  curve(((100, 330), (180, 330), (220, 200), (260, 160), (330, 150), (420, 150), (490, 150)), stroke: st(rgb("#1f77b4"), 2.6pt))
  curve(((100, 320), (180, 320), (230, 190), (280, 165), (350, 155), (420, 155), (490, 155)), stroke: st(rgb("#ff7f0e"), 2.4pt))
  // 右图：摆角曲线
  curve(((580, 150), (650, 150), (690, 250), (730, 320), (770, 300), (820, 200), (880, 160), (970, 155)), stroke: st(rgb("#1f77b4"), 2.6pt))
  curve(((580, 160), (650, 160), (700, 255), (740, 330), (785, 305), (835, 210), (890, 165), (970, 160)), stroke: st(rgb("#ff7f0e"), 2.4pt))
  // 图例
  ln((640, 420), (700, 420), stroke: st(rgb("#1f77b4"), 2.4pt))
  txt(710, 420, [Cartpole], size: 10pt, anchor: "west")
  ln((640, 450), (700, 450), stroke: st(rgb("#ff7f0e"), 2.4pt))
  txt(710, 450, [Reference], size: 10pt, anchor: "west")
  txt(520, 40, [Step response comparison], size: 11pt)
})
