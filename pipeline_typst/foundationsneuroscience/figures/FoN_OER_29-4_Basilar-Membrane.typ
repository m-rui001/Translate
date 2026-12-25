// ============================================================
//  图：基底膜的频率定位（FoN_OER_29-4_Basilar-Membrane，1281x~650）
//  耳蜗螺旋：外圈鼓阶（蓝）、中圈中阶与基底膜（粉）、内圈前庭阶（绿），
//  标注不同频率（200 Hz–15000 Hz）与卵圆窗、圆窗、基底与顶端。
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

  // 耳蜗螺旋（约两圈）：用多条不同半径的螺旋折线模拟
  let cx = 520
  let cy = 340
  // 外圈（鼓阶，蓝）
  let outer = range(160).map(k => {
    let t = k / 159
    let a = -100deg + t * 640deg
    let r = 250 - t * 120
    P(cx + calc.cos(a) * r, cy + calc.sin(a) * r * 0.85)
  })
  draw.line(..outer, stroke: 26pt + rgb("#9fc8e8"))
  // 中圈（中阶 + 基底膜，粉）
  let middle = range(160).map(k => {
    let t = k / 159
    let a = -100deg + t * 640deg
    let r = 236 - t * 120
    P(cx + calc.cos(a) * r, cy + calc.sin(a) * r * 0.85)
  })
  draw.line(..middle, stroke: 14pt + rgb("#f0c0c8"))
  // 内圈（前庭阶，绿）
  let inner = range(160).map(k => {
    let t = k / 159
    let a = -100deg + t * 640deg
    let r = 222 - t * 120
    P(cx + calc.cos(a) * r, cy + calc.sin(a) * r * 0.85)
  })
  draw.line(..inner, stroke: 10pt + rgb("#bfe0c8"))
  // 螺旋线黑边
  draw.line(..outer, stroke: 1.6pt + black)
  draw.line(..middle, stroke: 1.2pt + black)
  draw.line(..inner, stroke: 1.2pt + black)

  // 基部（左下）：卵圆窗与圆窗
  draw.circle(P(360, 470), radius: (20 * u, 26 * u), fill: rgb("#3f8fd0"), stroke: 2pt + black)
  draw.circle(P(330, 520), radius: (16 * u, 20 * u), fill: rgb("#3f8fd0"), stroke: 2pt + black)
  // 顶端小圆
  draw.circle(P(520, 310), radius: 14 * u, fill: white, stroke: 2pt + black)
  draw.line(P(512, 310), P(528, 310), stroke: 1.4pt + black)
  T(P(520, 355), [顶端], size: 11pt)

  // 频率标注（沿螺旋）
  let freq(x, y, lab) = T(P(x, y), lab, size: 11pt)
  freq(640, 40, [2000 Hz])
  ARR(P(640, 58), P(640, 150), stroke: 1.2pt + black, scale: 0.4)
  freq(840, 235, [700 Hz])
  freq(660, 280, [200 Hz])
  freq(480, 570, [15000 Hz])
  freq(900, 540, [5000 Hz])

  // 标签
  T(P(420, 175), [振动位于], size: 10.5pt, anchor: "end")
  T(P(420, 203), [基底膜], size: 10.5pt, anchor: "end")
  T(P(420, 231), [(夸大)], size: 10.5pt, anchor: "end")
  ARR(P(425, 185), P(545, 190), stroke: 0.9pt + black, scale: 0.42)
  T(P(260, 365), [卵圆窗], size: 10.5pt, anchor: "end")
  ARR(P(265, 372), P(342, 464), stroke: 0.9pt + black, scale: 0.42)
  T(P(265, 430), [圆窗], size: 10.5pt, anchor: "end")
  T(P(265, 458), [窗], size: 10.5pt, anchor: "end")
  ARR(P(270, 440), P(320, 512), stroke: 0.9pt + black, scale: 0.42)
  T(P(390, 505), [基底], size: 10.5pt, anchor: "end")

  T(P(870, 120), [前庭阶], size: 11pt, anchor: "start")
  T(P(870, 148), [(内环)], size: 11pt, anchor: "start")
  ARR(P(865, 130), P(760, 150), stroke: 0.9pt + black, scale: 0.42)
  T(P(1000, 310), [中阶], size: 11pt, anchor: "start")
  T(P(1000, 338), [与], size: 11pt, anchor: "start")
  T(P(1000, 366), [基底膜], size: 11pt, anchor: "start")
  T(P(1000, 394), [(中环)], size: 11pt, anchor: "start")
  ARR(P(995, 320), P(770, 340), stroke: 0.9pt + black, scale: 0.42)
  T(P(1000, 480), [鼓阶], size: 11pt, anchor: "start")
  T(P(1000, 508), [(外环)], size: 11pt, anchor: "start")
  ARR(P(995, 490), P(770, 400), stroke: 0.9pt + black, scale: 0.42)
})
