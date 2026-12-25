// ============================================================
//  图：视网膜→视神经→视交叉→视束（FoN_OER_23-5_Pathway-from-Retina，1281x~700）
//  上：双眼视野（左半橙、右半紫）；中：双眼与视网膜（橙/蓝）；
//  下：视神经在视交叉处交叉，形成视束。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 700 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 700), fill: white, stroke: none)

  let OR = rgb("#f0a050")
  let BL = rgb("#7a86c8")

  // 视野（上方大椭圆，左橙右紫）
  draw.circle(P(620, 150), radius: (300 * u, 105 * u), fill: white, stroke: 2.4pt + black)
  // 左半橙、右半紫
  draw.rect(P(322, 46), P(620, 254), fill: OR.transparentize(20%), stroke: none)
  draw.rect(P(620, 46), P(918, 254), fill: BL.transparentize(20%), stroke: none)
  // 重描椭圆与中线
  draw.circle(P(620, 150), radius: (300 * u, 105 * u), fill: none, stroke: 2.4pt + black)
  draw.line(P(620, 46), P(620, 254), stroke: 2.2pt + black)

  // 双眼
  draw.circle(P(540, 330), radius: 56 * u, fill: white, stroke: 1.8pt + black)
  draw.circle(P(720, 330), radius: 56 * u, fill: white, stroke: 1.8pt + black)
  // 视网膜弧（鼻侧蓝、颞侧橙）
  draw.arc(P(540, 330), start: 60deg, stop: 200deg, radius: 56 * u, stroke: 9pt + BL)
  draw.arc(P(540, 330), start: 200deg, stop: 300deg, radius: 56 * u, stroke: 9pt + OR)
  draw.arc(P(720, 330), start: 240deg, stop: 360deg, radius: 56 * u, stroke: 9pt + BL)
  draw.arc(P(720, 330), start: 360deg, stop: 420deg, radius: 56 * u, stroke: 9pt + OR)

  // 投影连线（视野 → 眼）
  draw.line(P(400, 250), P(510, 305), stroke: 1.4pt + black)
  draw.line(P(840, 250), P(750, 305), stroke: 1.4pt + black)
  draw.line(P(520, 255), P(690, 315), stroke: 1.4pt + black)
  draw.line(P(720, 255), P(570, 315), stroke: 1.4pt + black)

  // 视神经（自眼球后方下行）
  draw.line(P(500, 375), P(620, 480), stroke: 9pt + BL)
  draw.line(P(500, 375), P(620, 480), stroke: 1.8pt + black)
  draw.line(P(580, 378), P(620, 460), stroke: 9pt + OR)
  draw.line(P(580, 378), P(620, 460), stroke: 1.8pt + black)
  draw.line(P(760, 375), P(650, 480), stroke: 9pt + OR)
  draw.line(P(760, 375), P(650, 480), stroke: 1.8pt + black)
  draw.line(P(680, 378), P(640, 460), stroke: 9pt + BL)
  draw.line(P(680, 378), P(640, 460), stroke: 1.8pt + black)
  // 视交叉（中央椭圆环）
  draw.circle(P(630, 495), radius: (54 * u, 26 * u), fill: none, stroke: 2pt + black)
  // 视束（交叉后继续向下分开）
  draw.line(P(620, 520), P(500, 650), stroke: 9pt + BL)
  draw.line(P(620, 520), P(500, 650), stroke: 1.8pt + black)
  draw.line(P(640, 520), P(500, 680), stroke: 9pt + OR)
  draw.line(P(640, 520), P(500, 680), stroke: 1.8pt + black)
  draw.line(P(650, 520), P(760, 650), stroke: 9pt + OR)
  draw.line(P(650, 520), P(760, 650), stroke: 1.8pt + black)
  draw.line(P(630, 520), P(760, 680), stroke: 9pt + BL)
  draw.line(P(630, 520), P(760, 680), stroke: 1.8pt + black)

  // 标签
  T(P(830, 370), [视神经], size: 11pt, anchor: "start")
  ARR(P(825, 375), P(760, 390), stroke: 0.9pt + black, scale: 0.45)
  T(P(830, 470), [视交叉], size: 11pt, anchor: "start")
  ARR(P(825, 480), P(688, 495), stroke: 0.9pt + black, scale: 0.45)
  T(P(830, 560), [视束], size: 11pt, anchor: "start")
  ARR(P(825, 560), P(730, 570), stroke: 0.9pt + black, scale: 0.45)
})
