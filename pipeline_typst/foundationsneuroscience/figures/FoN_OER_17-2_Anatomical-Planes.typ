// ============================================================
//  图：解剖学切面（FoN_OER_17-2_Anatomical-Planes，1281x851）
//  三行：Frontal or coronal plane（冠状面）、Sagittal plane（矢状面）、
//  Horizontal plane（水平面）。每行左侧为脑轮廓 + 红色虚线切面，
//  右侧为对应的脑切面示意。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 851 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 侧面脑轮廓（小图），cx/cy 为中心
#let brain-side(cx, cy, s: 1) = {
  draw.circle(P(cx, cy), radius: (88 * s * u, 62 * s * u), fill: white, stroke: 2pt + black)
  // 脑干与小脑
  draw.bezier(P(cx + 30 * s, cy + 30 * s), P(cx + 75 * s, cy + 70 * s), P(cx + 45 * s, cy + 62 * s), P(cx + 68 * s, cy + 68 * s), stroke: 8pt + rgb("#8a8a8a"))
  draw.circle(P(cx + 45 * s, cy + 40 * s), radius: 26 * s * u, fill: rgb("#b0b0b0"), stroke: 1.4pt + black)
  // 脑沟
  for i in range(5) {
    let y = cy - 40 * s + i * 16 * s
    draw.bezier(P(cx - 60 * s, y), P(cx - 20 * s, y + 8 * s), P(cx - 45 * s, y + 6 * s), P(cx - 25 * s, y + 2 * s), stroke: 1.1pt + black)
    draw.bezier(P(cx + 5 * s, y), P(cx + 45 * s, y + 6 * s), P(cx + 20 * s, y + 2 * s), P(cx + 38 * s, y + 5 * s), stroke: 1.1pt + black)
  }
}
// 切面示意（米棕色脑组织 + 脑回轮廓），type: "coronal"/"sagittal"/"horizontal"
#let section(cx, cy, w, h, kind) = {
  if kind == "sagittal" {
    draw.bezier(P(cx - w / 2, cy), P(cx - w / 4, cy - h / 2), P(cx - w / 3, cy - h / 3), P(cx, cy - h / 2), stroke: 2pt + black)
    draw.bezier(P(cx, cy - h / 2), P(cx + w / 2, cy - h / 2), P(cx + w / 3, cy - h / 2), P(cx + w / 2, cy - h / 4), stroke: 2pt + black)
    draw.bezier(P(cx + w / 2, cy - h / 4), P(cx + w / 2, cy + h / 4), P(cx + w / 2, cy), P(cx + w / 3, cy + h / 3), stroke: 2pt + black)
    draw.bezier(P(cx + w / 3, cy + h / 3), P(cx + w / 5, cy + h / 2), P(cx + w / 3, cy + h / 2), P(cx + w / 8, cy + h / 2), stroke: 2pt + black)
    draw.bezier(P(cx + w / 8, cy + h / 2), P(cx - w / 5, cy + h / 2), P(cx - w / 10, cy + h / 2), P(cx - w / 4, cy + h / 3), stroke: 2pt + black)
    draw.bezier(P(cx - w / 4, cy + h / 3), P(cx - w / 2, cy + h / 6), P(cx - w / 2, cy + h / 4), P(cx - w / 2, cy), stroke: 2pt + black)
    // 胼胝体与脑干
    draw.bezier(P(cx - w / 5, cy), P(cx, cy - h / 6), P(cx - w / 8, cy - h / 8), P(cx + w / 8, cy - h / 8), stroke: 10pt + rgb("#c9a26a"))
    draw.bezier(P(cx + w / 5, cy), P(cx + w / 4, cy + h / 3), P(cx + w / 4, cy + h / 6), P(cx + w / 5, cy + h / 2), stroke: 16pt + rgb("#c9a26a"))
    draw.circle(P(cx + w / 4, cy + h / 3), radius: 34 * u, fill: rgb("#c9a26a"), stroke: 1.5pt + black)
  } else if kind == "horizontal" {
    draw.line(..(
      P(cx - w / 2, cy), P(cx - w / 3, cy - h / 2), P(cx - w / 8, cy - h / 2), P(cx + w / 6, cy - h / 2),
      P(cx + w / 2, cy - h / 4), P(cx + w / 2, cy + h / 4), P(cx + w / 6, cy + h / 2),
      P(cx - w / 8, cy + h / 2), P(cx - w / 3, cy + h / 2),
    ), close: true, fill: rgb("#c9a26a"), stroke: 2pt + black)
    // 脑回弯曲
    for i in range(12) {
      let x = cx - w / 2 + 20 + i * (w - 40) / 12
      draw.bezier(P(x, cy - h / 2 + 10), P(x + 12, cy - h / 4), P(x + 8, cy - h / 3), P(x + 4, cy - h / 4), stroke: 1.4pt + black)
      draw.bezier(P(x, cy + h / 2 - 10), P(x + 12, cy + h / 4), P(x + 8, cy + h / 3), P(x + 4, cy + h / 4), stroke: 1.4pt + black)
    }
  } else {
    // 冠状面：左右两半对称，带裂与脑室
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), radius: 0.5, fill: rgb("#c9a26a"), stroke: 2pt + black)
    // 外缘脑回（白边曲折）
    draw.bezier(P(cx - w / 2 + 10, cy - h / 4), P(cx - w / 2 + 20, cy), P(cx - w / 2 + 14, cy - h / 8), P(cx - w / 2 + 24, cy + 10), stroke: 1.4pt + black)
    draw.bezier(P(cx + w / 2 - 10, cy - h / 4), P(cx + w / 2 - 20, cy), P(cx + w / 2 - 14, cy - h / 8), P(cx + w / 2 - 24, cy + 10), stroke: 1.4pt + black)
    // 中央纵裂与胼胝体
    draw.line(P(cx, cy - h / 2 + 8), P(cx, cy - h / 6), stroke: 2pt + black)
    draw.circle(P(cx, cy + h / 5), radius: 12 * u, fill: white, stroke: 1.5pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 851), fill: white, stroke: none)

  // 行分隔线
  for y in (290, 570) {
    draw.line(P(40, y), P(1260, y), stroke: 1.2pt + black)
  }

  // ① 冠状面
  T(P(90, 115), [额状或], size: 10.5pt)
  T(P(100, 155), [冠状面], size: 10.5pt)
  brain-side(260, 150, s: 0.85)
  draw.line(P(300, 60), P(300, 245), stroke: (paint: DRED, thickness: 2.4pt, dash: (3pt, 3pt)))
  section(700, 150, 230, 190, "coronal")
  // 脑回纹理（示意）
  for i in range(8) {
    let a = i * 45deg
    draw.circle(P(700 + calc.cos(a) * 60, 150 + calc.sin(a) * 35), radius: 0.12, fill: rgb("#b08a55"), stroke: 0.8pt + black)
  }

  // ② 矢状面
  T(P(95, 390), [矢状面], size: 10.5pt)
  brain-side(260, 410, s: 0.85)
  draw.line(P(160, 410), P(360, 410), stroke: (paint: DRED, thickness: 2.4pt, dash: (3pt, 3pt)))
  section(720, 410, 280, 210, "sagittal")

  // ③ 水平面
  T(P(95, 670), [水平面], size: 10.5pt)
  brain-side(260, 700, s: 0.85)
  draw.line(P(160, 690), P(360, 690), stroke: (paint: DRED, thickness: 2.4pt, dash: (3pt, 3pt)))
  section(720, 690, 300, 190, "horizontal")
})
