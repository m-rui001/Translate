// ============================================================
//  图：来自躯体的痛觉通路（FoN_OER_27-5_Pain-Pathway-from-Body，1281x~750）
//  左侧人体与伤害性感受器纤维；右侧：腰髓（A，输入交叉）→
//  颈髓（B）→ 延髓尾端（C）→ 脊髓丘脑束 → 丘脑腹后外侧核与皮层（D）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 750 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let body-simple(cx) = {
  let oc = 1.6pt + black
  draw.circle(P(cx, 95), radius: 38 * u, fill: white, stroke: oc)
  draw.line(P(cx - 15, 130), P(cx - 18, 160), stroke: oc)
  draw.line(P(cx + 15, 130), P(cx + 18, 160), stroke: oc)
  draw.line(..(P(cx - 18, 160), P(cx - 62, 185), P(cx - 66, 300), P(cx - 58, 430), P(cx - 30, 460), P(cx + 30, 460), P(cx + 58, 430), P(cx + 66, 300), P(cx + 62, 185), P(cx + 18, 160)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx - 62, 185), P(cx - 95, 250), P(cx - 105, 360), P(cx - 90, 410), P(cx - 75, 400), P(cx - 82, 300), P(cx - 66, 230)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 62, 185), P(cx + 95, 250), P(cx + 105, 360), P(cx + 90, 410), P(cx + 75, 400), P(cx + 82, 300), P(cx + 66, 230)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx - 30, 460), P(cx - 42, 560), P(cx - 36, 690), P(cx - 14, 692), P(cx - 10, 560), P(cx - 2, 470)), close: true, fill: white, stroke: oc)
  draw.line(..(P(cx + 30, 460), P(cx + 42, 560), P(cx + 36, 690), P(cx + 14, 692), P(cx + 10, 560), P(cx + 2, 470)), close: true, fill: white, stroke: oc)
}
#let cord-small(cx, cy, r: 85) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#b9b9b9"), stroke: 1.8pt + black)
  let w = r * 0.32
  let h = r * 0.45
  draw.line(..(P(cx - w, cy - h), P(cx - w * 0.2, cy - h * 0.4), P(cx, cy - h * 0.2), P(cx + w * 0.2, cy - h * 0.4), P(cx + w, cy - h), P(cx + w * 1.2, cy + h * 0.3), P(cx + w * 0.6, cy + h * 0.6), P(cx, cy + h * 0.2), P(cx - w * 0.6, cy + h * 0.6), P(cx - w * 1.2, cy + h * 0.3)), close: true, fill: rgb("#5a7a9a"), stroke: 1.4pt + black)
}
#let rcol = rgb("#c02a2a")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 750), fill: white, stroke: none)

  // 左侧人体
  body-simple(110)
  T(P(20, 430), [伤害感受器], size: 10pt)
  T(P(20, 458), [纤维], size: 10pt)
  ARR(P(95, 420), P(120, 390), stroke: 0.9pt + black, scale: 0.4)
  T(P(115, 30), [D], size: 11pt, weight: "bold")
  T(P(60, 100), [C], size: 11pt, weight: "bold")
  T(P(130, 175), [B], size: 11pt, weight: "bold")
  T(P(115, 340), [A], size: 11pt, weight: "bold")
  draw.line(P(110, 140), P(110, 460), stroke: 4pt + rgb("#d8d8d8"))
  // 背根神经节
  draw.circle(P(300, 560), radius: 0.14, fill: rcol, stroke: 1pt + black)
  T(P(220, 510), [背根], size: 10pt, anchor: "end")
  T(P(220, 538), [神经节], size: 10pt, anchor: "end")
  ARR(P(230, 525), P(292, 555), stroke: 0.9pt + black, scale: 0.4)

  // ---------- A：腰髓（下方，输入交叉） ----------
  cord-small(320, 640, r: 75)
  T(P(320, 740), [A], size: 11pt, weight: "bold")
  T(P(345, 730), [腰段脊髓], size: 10.5pt, anchor: "start")
  T(P(345, 748), [(输入交叉)], size: 10.5pt, anchor: "start")

  // ---------- B：颈髓（中部） ----------
  cord-small(430, 465, r: 85)
  T(P(520, 555), [B], size: 11pt, weight: "bold")
  T(P(545, 545), [颈段脊髓], size: 10.5pt, anchor: "start")
  T(P(545, 562), [(输入交叉)], size: 10.5pt, anchor: "start")
  // 脊髓丘脑束（蓝色上行）
  draw.line(P(445, 440), P(445, 300), stroke: 6pt + rgb("#3f6fa8"))

  // ---------- C：延髓尾端（中上） ----------
  draw.circle(P(560, 330), radius: (100 * u, 72 * u), fill: rgb("#b9b9b9"), stroke: 1.8pt + black)
  // 脊髓丘脑束（蓝色，位于外侧）
  draw.circle(P(500, 320), radius: 0.24, fill: rgb("#3f6fa8"), stroke: 1.2pt + black)
  T(P(680, 385), [C], size: 11pt, weight: "bold")
  T(P(700, 375), [尾侧延髓], size: 10.5pt, anchor: "start")
  // 脊髓丘脑束标签与引线
  T(P(930, 400), [脊髓丘脑束], size: 10.5pt, anchor: "start")
  draw.line(P(880, 405), P(540, 320), stroke: 1.6pt + black)

  // ---------- D：丘脑与皮层（右上） ----------
  draw.circle(P(770, 160), radius: (150 * u, 130 * u), fill: rgb("#e6d2b8"), stroke: 2pt + black)
  for i in range(9) {
    let a = i * 40deg
    let x0 = 770 + calc.cos(a) * 130
    let y0 = 160 + calc.sin(a) * 110
    let x1 = 770 + calc.cos(a + 0.3rad) * 95
    let y1 = 160 + calc.sin(a + 0.3rad) * 80
    draw.bezier(P(x0, y0), P((x0 + x1) / 2 + 10, (y0 + y1) / 2 - 8), P((x0 + x1) / 2 - 10, (y0 + y1) / 2 + 8), P(x1, y1), stroke: 1.2pt + black)
  }
  draw.circle(P(790, 165), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.circle(P(870, 115), radius: 0.13, fill: rcol, stroke: 1pt + black)
  draw.line(P(790, 165), P(870, 115), stroke: 2pt + black)
  T(P(940, 160), [D], size: 11pt, weight: "bold")
  T(P(960, 150), [躯体感觉皮层], size: 10.5pt, anchor: "start")
  T(P(940, 210), [腹后外侧], size: 10.5pt, anchor: "start")
  T(P(940, 235), [丘脑核团], size: 10.5pt, anchor: "start")
  ARR(P(935, 220), P(805, 170), stroke: 0.9pt + black, scale: 0.4)
  ARR(P(935, 155), P(882, 122), stroke: 0.9pt + black, scale: 0.4)
})
