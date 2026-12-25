// ============================================================
//  图：外周敏化（FoN_OER_27-8_Peripheral-Sensitization，1281x~600）
//  组织损伤释放 ATP、H+、前列腺素（巨噬细胞），肥大细胞释放组胺；
//  伤害性感受器末梢被致敏，逆行释放 P 物质作用于血管。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 600 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 600), fill: white, stroke: none)

  // 皮肤/组织表面（粉红色带）
  draw.bezier(P(200, 150), P(450, 135), P(320, 140), P(400, 132), stroke: 14pt + rgb("#f0b0a8"))
  draw.bezier(P(450, 135), P(700, 150), P(550, 140), P(640, 148), stroke: 14pt + rgb("#f0b0a8"))
  // 组织损伤（红色星爆）
  let pts = ()
  for i in range(14) {
    let r = if calc.rem(i, 2) == 0 { 46 } else { 24 }
    let a = i * 180deg / 7
    pts.push(P(450 + calc.cos(a) * r, 130 + calc.sin(a) * r))
  }
  draw.line(..pts, close: true, fill: rgb("#d63030"), stroke: 1.4pt + DRED)
  T(P(450, 60), [组织损伤], size: 12pt)

  // 释放的炎症介质箭头
  T(P(360, 300), [ATP], size: 11pt)
  ARR(P(400, 210), P(370, 275), stroke: 1.4pt + black, scale: 0.45)
  T(P(440, 330), [前列腺素], size: 11pt)
  ARR(P(450, 210), P(445, 305), stroke: 1.4pt + black, scale: 0.45)
  T(P(520, 300), [H#super[+]], size: 11pt)
  ARR(P(500, 215), P(520, 275), stroke: 1.4pt + black, scale: 0.45)

  // 肥大细胞（青绿色）
  draw.circle(P(285, 250), radius: 0.6, fill: rgb("#8ac8c0"), stroke: 1.8pt + black)
  draw.circle(P(272, 240), radius: 0.22, fill: rgb("#5a9a92"), stroke: 1pt + black)
  T(P(285, 345), [肥大细胞], size: 11pt)
  T(P(320, 400), [组胺], size: 11pt)
  ARR(P(310, 290), P(365, 380), stroke: 1.4pt + black, scale: 0.45)

  // 巨噬细胞（紫灰色）
  draw.circle(P(650, 260), radius: 0.7, fill: rgb("#b8b0c8"), stroke: 1.8pt + black)
  draw.circle(P(640, 250), radius: 0.22, fill: rgb("#8a7a9a"), stroke: 1pt + black)
  T(P(650, 145), [巨噬细胞], size: 11pt)
  ARR(P(520, 145), P(610, 175), stroke: 0.9pt + black, scale: 0.4)

  // 血管（红色圆柱）
  draw.rect(P(190, 400), P(400, 440), fill: rgb("#c83020"), stroke: 1.8pt + black, radius: 0.22)
  draw.rect(P(190, 405), P(400, 420), fill: rgb("#e8604a"), stroke: none, radius: 0.15)
  T(P(230, 470), [血管], size: 11pt)

  // 伤害性感受器末梢（黑色分支）
  draw.bezier(P(470, 440), P(500, 500), P(480, 470), P(490, 490), stroke: 2.2pt + black)
  draw.bezier(P(470, 440), P(540, 360), P(510, 410), P(530, 380), stroke: 2.2pt + black)
  draw.bezier(P(540, 360), P(600, 310), P(570, 335), P(590, 320), stroke: 2.2pt + black)
  draw.bezier(P(470, 440), P(620, 430), P(540, 445), P(590, 435), stroke: 2.2pt + black)
  draw.bezier(P(620, 430), P(680, 470), P(650, 450), P(670, 462), stroke: 2.2pt + black)
  T(P(630, 390), [伤害感受器], size: 11pt)
  // 至脊髓
  draw.bezier(P(680, 470), P(730, 520), P(700, 495), P(720, 515), stroke: 2.2pt + black)
  ARR(P(720, 515), P(760, 560), stroke: 2.2pt + black, scale: 0.5)
  T(P(760, 545), [至脊髓], size: 11pt)
  // P 物质逆行释放
  T(P(400, 520), [P 物质], size: 11pt)
  ARR(P(430, 500), P(430, 455), stroke: 1.4pt + black, scale: 0.45)
})
