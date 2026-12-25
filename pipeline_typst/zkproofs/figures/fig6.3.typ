// =====================================================================
// 图 6.3 —— 输入 x 与执行轨迹送入电路 C 校验
// 原图：figures/fig6.3.png（793×308）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 793
#let H = 308
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, ln, arr, pl, txt) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt)

#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let lw = st(ink, 1.0pt)
  // 顶部输入框与轨迹框
  rect(30, 12, 125, 42, stroke: lw)
  txt(78, 27, [x], size: 11pt, weight: "bold")
  rect(125, 12, 730, 42, stroke: lw)
  txt(428, 27, [M 在输入 x 上声称的执行轨迹], size: 11pt, weight: "bold")
  // 向下箭头
  arr((70, 44), (70, 73), t: 1.4pt, scale: 0.55)
  arr((345, 44), (345, 73), t: 1.4pt, scale: 0.55)

  // 六边形电路 C
  pl(((15, 138), (58, 75), (700, 75), (740, 138), (700, 240), (58, 240)), fill: white, stroke: lw, close: true)
  txt(378, 114, [电路 C 校验该轨迹是否确实对应], size: 11pt, weight: "bold")
  txt(378, 151, [M 在 x 上的执行], size: 11pt, weight: "bold")
  txt(378, 190, [（需要 T \* polylog(T) 个门）], size: 10.5pt, weight: "bold")

  // 向下箭头与输出框
  arr((345, 242), (345, 266), t: 1.4pt, scale: 0.55)
  rect(30, 268, 740, 298, stroke: lw)
  txt(385, 283, [当且仅当轨迹正确且以 M 输出 1 结束时，输出 1], size: 11pt, weight: "bold")
})
