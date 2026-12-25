// ============================================================
//  图：耳石器官与头部倾斜（FoN_OER_31-4_Otolith-Organ-Head-Tilt，1281x~500）
//  左：静息时倏（macula）上覆耳石（otoconia），毛细胞直立；
//  右：头前倾时耳石滑移、纤毛束偏转（向/离动纤毛）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 500 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 斑（macula）剖面：x0,y0 为左上角；tilt 为前倾角度（度）；otoconia 为是否画耳石
#let macula(x0, y0, w, tilt: 0, otoconia: true, row: 4) = {
  // 用切变模拟倾斜：手动计算点
  let T(x, y) = {
    let dx = (y - y0) * calc.tan(tilt * 1deg)
    (x + dx, y)
  }
  // 底层（浅黄）
  draw.line(..(T(x0, y0 + 160), T(x0 + w, y0 + 160), T(x0 + w, y0 + 230), T(x0, y0 + 230)).map(p => P(..p)), close: true, fill: rgb("#f4f0d0"), stroke: 2pt + black)
  // 顶层（粉白）
  draw.line(..(T(x0, y0 + 100), T(x0 + w, y0 + 100), T(x0 + w, y0 + 160), T(x0, y0 + 160)).map(p => P(..p)), close: true, fill: rgb("#f4e8f0"), stroke: 2pt + black)
  // 耳石（黑色小圆粒）
  if otoconia {
    for i in range(16) {
      let x = x0 + 8 + i * (w - 16) / 16
      let (px, py) = T(x, y0 + 96)
      draw.circle(P(px, py), radius: 0.06, fill: rgb("#555555"), stroke: 1pt + black)
    }
  }
  // 毛细胞（蓝色柱状，每列含纤毛）
  for i in range(row) {
    let x = x0 + 40 + i * (w - 80) / (row - 1)
    let (px, py) = T(x, y0 + 120)
    // 纤毛束（黑线）
    for k in range(3) {
      draw.line(P(px - 10 + k * 6 + (py - (y0 + 120)) * 0.3, py), P(px - 12 + k * 7 + (py - (y0 + 120)) * 0.3, py - 45), stroke: 1.6pt + black)
    }
    // 细胞体
    draw.rect(P(px - 18, py), P(px + 18, py + 55), radius: 0.08, fill: rgb("#8ac0e0"), stroke: 1.6pt + black)
    // 细胞核
    draw.circle(P(px, py + 30), radius: 0.07, fill: rgb("#6a9ab8"), stroke: 1pt + black)
    // 前庭神经纤维（绿色）
    draw.line(P(px, py + 55), P(px, y0 + 245), stroke: 5pt + rgb("#3fa87a"))
    draw.line(P(px, py + 55), P(px, y0 + 245), stroke: 1.2pt + black)
    draw.circle(P(px, y0 + 245), radius: 0.055, fill: rgb("#3fa87a"), stroke: 1pt + black)
  }
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 500), fill: white, stroke: none)

  // ---------- 左：静息 ----------
  macula(200, 130, 300, tilt: 0)
  // ---------- 右：前倾 ----------
  macula(580, 130, 280, tilt: -12)

  // ---------- 标签 ----------
  T(P(200, 50), [动纤毛], size: 9pt, anchor: "west")
  draw.line(P(225, 66), P(270, 180), stroke: 1.4pt + black)
  T(P(385, 50), [微纹], size: 9pt, anchor: "west")
  draw.line(P(405, 66), P(405, 160), stroke: 1.4pt + black)
  T(P(545, 50), [耳石], size: 9pt, anchor: "west")
  draw.line(P(565, 66), P(500, 196), stroke: 1.4pt + black)
  T(P(160, 180), [斑], size: 9pt, anchor: "east")
  draw.line(..(P(170, 130), P(184, 130), P(184, 230), P(170, 230)), stroke: 1.2pt + black)
  T(P(160, 236), [毛], size: 9pt, anchor: "east")
  T(P(160, 260), [细胞], size: 9pt, anchor: "east")
  draw.line(P(164, 248), P(270, 262), stroke: 1.4pt + black)
  T(P(160, 330), [前庭], size: 9pt, anchor: "east")
  T(P(160, 354), [神经纤维], size: 9pt, anchor: "east")
  draw.line(P(164, 342), P(300, 372), stroke: 1.4pt + black)

  // 右图标签
  T(P(575, 400), [朝向], size: 9pt, anchor: "west")
  T(P(575, 424), [动纤毛], size: 9pt, anchor: "west")
  T(P(735, 400), [远离], size: 9pt, anchor: "west")
  T(P(735, 424), [动纤毛], size: 9pt, anchor: "west")
  // 下方括线
  T(P(360, 470), [静息], size: 13pt)
  T(P(715, 470), [头向前倾], size: 13pt)
})
