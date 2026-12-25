// ============================================================
//  图：痛觉纤维 Aδ 与 C（FoN_OER_27-2_Pain-Fibers，1281x~650）
//  上：Aδ 纤维（薄髓鞘）与 C 纤维（无髓鞘）横断面；
//  中：Axon type / Myelination / Sensation 对照表；
//  下：疼痛强度随时间变化曲线（第一痛尖锐、第二痛宽缓）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // ---------- 顶部：两种轴突横断面 ----------
  // Aδ（有薄髓鞘）
  draw.circle(P(500, 90), radius: (28 * u), fill: rgb("#1f9b4f"), stroke: 1.6pt + black)
  draw.circle(P(500, 90), radius: (36 * u), fill: none, stroke: 1.2pt + black)
  draw.circle(P(500, 90), radius: (44 * u), fill: none, stroke: 1.2pt + black)
  T(P(300, 55), [轴突], size: 11pt, anchor: "end")
  ARR(P(305, 55), P(475, 80), stroke: 0.9pt + black, scale: 0.42)
  T(P(300, 115), [髓鞘], size: 11pt, anchor: "end")
  ARR(P(305, 112), P(462, 105), stroke: 0.9pt + black, scale: 0.42)
  // C（无髓鞘）
  draw.circle(P(780, 90), radius: (28 * u), fill: rgb("#1f9b4f"), stroke: 1.6pt + black)

  // ---------- 表格 ----------
  T(P(150, 210), [轴突类型], size: 11pt, anchor: "end")
  T(P(500, 210), [Aδ], size: 11pt)
  T(P(780, 210), [C], size: 11pt)

  T(P(150, 285), [髓鞘化], size: 11pt, anchor: "end")
  T(P(500, 285), [细], size: 11pt)
  T(P(780, 285), [无], size: 11pt)

  T(P(150, 360), [感觉], size: 11pt, anchor: "end")
  T(P(500, 360), [第一痛], size: 11pt)
  T(P(780, 360), [第二痛], size: 11pt)

  // ---------- 底部：疼痛强度曲线 ----------
  draw.line(P(360, 460), P(360, 620), stroke: 2pt + black)
  draw.line(P(360, 620), P(920, 620), stroke: 2pt + black)
  // 尖锐的第一痛峰
  draw.bezier(P(390, 615), P(450, 460), P(420, 600), P(440, 500), stroke: 2pt + black)
  draw.bezier(P(450, 460), P(490, 615), P(460, 500), P(480, 610), stroke: 2pt + black)
  // 宽缓的第二痛
  draw.bezier(P(490, 615), P(650, 530), P(550, 560), P(620, 520), stroke: 2pt + black)
  draw.bezier(P(650, 530), P(850, 615), P(760, 540), P(820, 600), stroke: 2pt + black)
  // 轴标签
  vtext(u, 330, 540, [疼痛强度], size: 10pt)
  T(P(640, 645), [时间], size: 11pt)
})
