// =====================================================================
// 图 1.21 —— 初次与再次免疫应答的抗体浓度随时间变化曲线
// 原图：1.21.jpg（628×338）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 628
#let H = 338
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let rust = rgb("#b5502a")

// 曲线由分段光滑点列构成（按原图像素量取）
#let pts = (
  (40, 296), (62, 295), (86, 292), (112, 284), (140, 268), (170, 246), (200, 224),
  (232, 208), (262, 198), (290, 194), (316, 200), (340, 214), (360, 234), (378, 254),
  (396, 268), (412, 270), (428, 262), (444, 242), (458, 208), (470, 164), (482, 116),
  (494, 80), (506, 56), (520, 46), (536, 48), (552, 62), (568, 88), (584, 114),
  (600, 136), (616, 146), (628, 150),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(30, 6), P(30, 292), P(628, 292), stroke: st(ink, 1.6pt))

  // 抗体浓度曲线
  curve(pts, stroke: st(rust, 4.6pt))

  // 初次暴露（箭头指向时间轴起始处）
  txt(36, 66, [初次], size: 8.6pt, anchor: "west")
  txt(36, 86, [暴露], size: 8.6pt, anchor: "west")
  draw.line(P(58, 98), P(58, 282), stroke: st(ink, 1.5pt),
    mark: (end: "triangle", fill: ink, scale: 1.6))

  // 初次免疫应答（第一峰标注）
  txt(250, 158, [初次], size: 8.6pt)
  txt(250, 178, [免疫], size: 8.6pt)
  txt(250, 198, [应答], size: 8.6pt)

  // 再次暴露（箭头指向第二峰前的低谷）
  txt(402, 52, [再次], size: 8.6pt)
  txt(402, 72, [暴露], size: 8.6pt)
  draw.line(P(400, 86), P(400, 256), stroke: st(ink, 1.5pt),
    mark: (end: "triangle", fill: ink, scale: 1.6))

  // 再次免疫应答（第二峰标注）
  txt(524, 12, [再次], size: 8.2pt)
  txt(524, 28, [免疫应答], size: 8.2pt)

  // 轴标题
  txt(12, 150, [抗体浓度], size: 8.8pt, angle: -90deg)
  txt(316, 326, [时间], size: 8.8pt)
})
