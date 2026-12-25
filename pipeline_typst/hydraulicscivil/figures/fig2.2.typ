// =====================================================================
// 图 2.2 —— 力的分解：F = F_x + F_z
// 原图：figures/fig2.2.png（363×249）
// 直角坐标系中，力矢量 F 沿 x、z 两方向分解为 F_x 与 F_z。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 363
#let H = 249
#let k = kit(W, H, wcm: 8.5)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 8.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴：z 轴向上、x 轴向右
  arr((46, 214), (46, 34), t: 2.0pt, scale: 1.1)
  arr((46, 214), (312, 214), t: 2.0pt, scale: 1.1)
  txt(27, 33, [z], size: 16pt)
  txt(333, 210, [x], size: 16pt)

  // 合力 F 及其两个分量 F_x、F_z（构成矩形）
  arr((117, 138), (225, 92), t: 1.8pt, scale: 1.1)    // F
  arr((117, 138), (247, 138), t: 1.8pt, scale: 1.1)   // F_x（水平）
  arr((225, 138), (225, 92), t: 1.8pt, scale: 1.1)    // F_z（竖直）

  // 标注
  txt(160, 86, [F], size: 16pt)
  draw.line(P(138, 82), P(182, 82), stroke: st(ink, 1.2pt),
    mark: (end: "triangle", scale: 0.5, fill: ink))   // F 上方矢量箭头
  txt(266, 104, [F#sub[z]], size: 16pt)
  txt(190, 160, [F#sub[x]], size: 16pt)
})
