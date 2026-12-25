// =====================================================================
// 图 7.51 —— 立方体试样 TiAl-08 P-4 的 CT 孔隙重建与团簇标注
// 原图：figures/fig7.51.jpg（778×335）。左：实心灰立方体“Cubo TiAl-08
// P-4” + Volume [mm³] 色标（0.0000–0.0080）；右：半透明大立方体，
// 逐层条纹 + 蓝/绿/红孔隙团簇，5 个黑色标签框 “Cluster #n Diameter
// 0.xxx mm”。CT 形貌以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 335
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let cmap(t) = {
  if t < 0.25 { rgb("#2a2aa8") } else if t < 0.5 { rgb("#3ab06a") } else if t < 0.75 { rgb("#e0a02a") } else { rgb("#d02020") }
}

// 黑色小标签框：中心 (x,y)，文字
#let tagbox(x, y, id, dia) = {
  let w = 62
  let h = 17
  rect(x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: rgb("#2a2a2a"), stroke: none, radius: 1pt)
  txt(x, y - 4, id, size: 4.0pt, fill: rgb("#e8e8e8"))
  txt(x, y + 4, dia, size: 3.8pt, fill: rgb("#e8e8e8"))
}

// 半透明立方体（灰色线框 + 层纹）
#let ghostcube(x0, y0, x1, y1, dx: 60, dy: 34) = {
  // 正面
  pl(((x0, y0), (x1, y0), (x1, y1), (x0, y1)), close: true, fill: rgb("#e0e0e0"), stroke: st(rgb("#b0b0b0"), 0.6pt))
  // 顶面
  pl(((x0, y0), (x0 + dx, y0 - dy), (x1 + dx, y0 - dy), (x1, y0)), close: true, fill: rgb("#ececec"), stroke: st(rgb("#b8b8b8"), 0.6pt))
  // 右侧面
  pl(((x1, y0), (x1 + dx, y0 - dy), (x1 + dx, y1 - dy), (x1, y1)), close: true, fill: rgb("#d4d4d4"), stroke: st(rgb("#a8a8a8"), 0.6pt))
  // 层状条纹（熔池层）
  for k in range(12) {
    let yy = y0 + (k + 1) * (y1 - y0) / 13
    ln((x0 + 2, yy), (x1 - 2, yy), stroke: st(rgb("#c0c0c0"), 0.35pt))
    ln((x1, yy), (x1 + dx - 2, yy - dy), stroke: st(rgb("#b8b8b8"), 0.35pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：题注 + 实心立方体 =================
  txt(62, 88, [TiAl-08 P-4 立方体], size: 10.5pt, fill: black)
  // 实心灰立方体（斜投影）
  let (x0, y0, x1, y1) = (24, 168, 170, 258)
  let (dx, dy) = (58, 42)
  pl(((x0, y0), (x1, y0), (x1, y1), (x0, y1)), close: true, fill: rgb("#b0b0b0"), stroke: st(rgb("#8a8a8a"), 0.7pt))
  pl(((x0, y0), (x0 + dx, y0 - dy), (x1 + dx, y0 - dy), (x1, y0)), close: true, fill: rgb("#9e9e9e"), stroke: st(rgb("#8a8a8a"), 0.7pt))
  pl(((x1, y0), (x1 + dx, y0 - dy), (x1 + dx, y1 - dy), (x1, y1)), close: true, fill: rgb("#c4c4c4"), stroke: st(rgb("#8a8a8a"), 0.7pt))
  // 底部粗糙熔池/支撑痕迹
  for k in range(9) {
    ln((x0 + 8 + k * 15, y1 - 2), (x0 + 16 + k * 15, y1 - 14), stroke: st(rgb("#8a8a8a"), 0.9pt))
  }

  // ================= 中：色标 =================
  txt(214, 54, [Volumen [mm³]], size: 5.0pt, fill: black)
  for i in range(48) {
    let y0 = 62 + i * 4.6
    let t = 1 - i / 47
    rect(210, y0, 218, y0 + 4.6, fill: if t < 0.2 { rgb("#2a2aa8") } else if t < 0.4 { rgb("#3ab06a") } else if t < 0.6 { rgb("#c8c83a") } else if t < 0.8 { rgb("#e08a2a") } else { rgb("#d02020") }, stroke: none)
  }
  for i in range(9) {
    let v = 0.0080 - i * 0.0010
    txt(221, 64 + i * 24.4, str(calc.round(v, digits: 4)), size: 4.2pt, fill: black, anchor: "west")
  }

  // ================= 右：半透明重建立方体 =================
  ghostcube(300, 122, 600, 316, dx: 60, dy: 44)
  // 层状起伏（顶部熔池纹）
  for k in range(10) {
    ln((306 + k * 29, 124), (320 + k * 29, 102), stroke: st(rgb("#c8c8c8"), 0.6pt))
  }
  // 分散的蓝色小孔
  let blues = (
    (330, 150), (345, 172), (360, 160), (378, 180), (392, 150), (410, 196), (430, 170),
    (450, 210), (476, 160), (500, 190), (520, 150), (548, 206), (566, 170), (580, 220),
    (350, 230), (386, 250), (420, 268), (460, 250), (500, 276), (540, 250), (566, 280),
    (310, 200), (334, 246), (368, 286), (402, 300), (456, 288), (486, 212), (528, 228),
  )
  for (px, py) in blues {
    circle(px, py, 1.7, fill: cmap(0.05), stroke: none)
  }
  // 彩色团簇：绿、红、橙
  circle(388, 152, 4, fill: cmap(0.45), stroke: none)
  circle(398, 150, 3, fill: cmap(0.45), stroke: none)
  circle(374, 168, 4.5, fill: cmap(0.95), stroke: none)
  circle(380, 178, 3.5, fill: cmap(0.95), stroke: none)
  circle(366, 176, 3, fill: cmap(0.9), stroke: none)
  circle(64, 178, 4, fill: cmap(0.78), stroke: none)
  circle(58, 182, 3, fill: cmap(0.78), stroke: none)
  circle(606, 246, 4, fill: cmap(0.4), stroke: none)
  circle(600, 254, 3, fill: cmap(0.4), stroke: none)
  circle(500, 300, 4, fill: cmap(0.4), stroke: none)

  // 5 个黑色团簇标签 + 引线
  let leader(ax, ay, bx, by) = ln((ax, ay), (bx, by), stroke: st(rgb("#b0b0b0"), 0.5pt))
  leader(420, 14, 392, 146)
  tagbox(420, 14, [簇 #1], [Diameter 0.112 mm])
  leader(560, 50, 404, 148)
  tagbox(560, 50, [簇 #2], [Diameter 0.111 mm])
  leader(690, 132, 606, 242)
  tagbox(690, 132, [簇 #3], [Diameter 0.100 mm])
  leader(588, 288, 504, 298)
  tagbox(588, 288, [簇 #4], [Diameter 0.100 mm])
  leader(300, 238, 64, 182)
  tagbox(300, 238, [簇 #5], [Diameter 0.130 mm])
})
