// =====================================================================
// 图 7.52 —— X-Z 截面镶嵌试样 TiAl-08 的 CT 孔隙重建与团簇标注
// 原图：figures/fig7.52.jpg（772×262）。顶部标题 “Muestra embutida
// TiAl-08 X-Z”；左侧四个小体积块（TiAl-08/P7、P9、P6、P8）与色标；
// 右侧半透明重建体与 5 个黑色 “Cluster #n Diameter 0.xxx mm” 标签。
// CT 形貌以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 772
#let H = 262
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let tagbox(x, y, id, dia) = {
  let w = 62
  let h = 17
  rect(x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: rgb("#2a2a2a"), stroke: none, radius: 1pt)
  txt(x, y - 4, id, size: 4.0pt, fill: rgb("#e8e8e8"))
  txt(x, y + 4, dia, size: 3.8pt, fill: rgb("#e8e8e8"))
}

// 小体积块（灰度示意）：斜投影方块，带层纹
#let block(cx, cy, s) = {
  let w = 34 * s
  let h = 24 * s
  let dx = 18 * s
  let dy = 12 * s
  pl(((cx - w, cy), (cx, cy - h * 0.35), (cx + w, cy), (cx, cy + h)), close: true, fill: rgb("#d8d8d8"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  pl(((cx - w, cy), (cx - w + dx, cy - dy), (cx + dx, cy - h * 0.35 - dy), (cx, cy - h * 0.35)), close: true, fill: rgb("#ececec"), stroke: st(rgb("#c0c0c0"), 0.5pt))
  pl(((cx + w, cy), (cx + w + dx, cy - dy), (cx + dx, cy - h * 0.35 - dy), (cx, cy - h * 0.35)), close: true, fill: rgb("#cfcfcf"), stroke: st(rgb("#b8b8b8"), 0.5pt))
  // 层纹
  for k in range(5) {
    let t = (k + 1) / 6
    ln((cx - w + 2, cy + t * h), (cx + w - 2, cy + t * h), stroke: st(rgb("#c0c0c0"), 0.3pt))
  }
  // 少量蓝点
  for k in range(4) {
    circle(cx - 12 * s + k * 8 * s, cy + 4 * s + calc.rem(k, 2) * 8 * s, 1.4, fill: rgb("#2a2aa8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(64, 20, [镶嵌试样 TiAl-08 X-Z], size: 9.5pt, fill: black)

  // ================= 左侧四个小体积块及文字 =================
  // P7（左中）
  block(96, 134, 1.35)
  txt(84, 190, [TiAl-08/P7], size: 7.4pt, fill: black)
  // P6（右中）
  block(268, 82, 1.1)
  txt(272, 96, [TiAl-08/P6], size: 7.0pt, fill: black)
  // P9（左下，第二个小块）
  block(104, 200, 1.05)
  txt(94, 240, [TiAl-08/P9], size: 7.0pt, fill: black)
  // 额外两个无标签小块（原图中的其他试样）
  block(196, 140, 1.0)
  block(242, 218, 0.95)
  // 色标（中部偏左）
  txt(332, 30, [Volumen [mm³]], size: 4.6pt, fill: black)
  for i in range(36) {
    let y0 = 36 + i * 3.6
    let t = 1 - i / 35
    rect(328, y0, 335, y0 + 3.6, fill: if t < 0.2 { rgb("#2a2aa8") } else if t < 0.4 { rgb("#3ab06a") } else if t < 0.6 { rgb("#c8c83a") } else if t < 0.8 { rgb("#e08a2a") } else { rgb("#d02020") }, stroke: none)
  }
  // P8（右上）
  block(478, 70, 1.15)
  txt(486, 90, [TiAl-08/P8], size: 7.0pt, fill: black)

  // ================= 右侧：半透明重建体（两个相邻块） =================
  // 左块（大）
  pl(((352, 96), (462, 62), (540, 110), (540, 214), (430, 246), (352, 196)), close: true, fill: rgb("#e2e2e2"), stroke: st(rgb("#b0b0b0"), 0.6pt))
  for k in range(8) {
    ln((356, 112 + k * 14), (462, 78 + k * 14), stroke: st(rgb("#c4c4c4"), 0.35pt))
    ln((462, 78 + k * 14), (536, 124 + k * 14), stroke: st(rgb("#c8c8c8"), 0.35pt))
  }
  // 右块（上身）
  pl(((468, 62), (572, 40), (660, 80), (660, 176), (560, 204), (466, 164)), close: true, fill: rgb("#dcdcdc"), stroke: st(rgb("#a8a8a8"), 0.6pt))
  for k in range(7) {
    ln((470, 74 + k * 14), (572, 52 + k * 14), stroke: st(rgb("#c0c0c0"), 0.35pt))
    ln((572, 52 + k * 14), (656, 90 + k * 14), stroke: st(rgb("#c4c4c4"), 0.35pt))
  }
  // 蓝色孔隙点
  let blues = (
    (380, 110), (400, 130), (420, 150), (448, 120), (470, 140), (490, 160), (515, 130), (528, 180),
    (390, 180), (416, 200), (444, 212), (476, 196), (506, 208), (530, 220), (560, 120), (584, 140),
    (600, 108), (620, 130), (640, 150), (570, 170), (598, 184), (626, 170), (648, 120), (476, 96),
    (500, 80), (524, 92), (548, 70), (580, 64), (606, 82),
  )
  for (px, py) in blues {
    circle(px, py, 1.6, fill: rgb("#2a2aa8"), stroke: none)
  }
  // 彩色团簇（绿、橙）
  circle(548, 62, 4, fill: rgb("#3ab06a"), stroke: none)
  circle(542, 68, 3, fill: rgb("#3ab06a"), stroke: none)
  circle(490, 160, 4, fill: rgb("#a8782a"), stroke: none)
  circle(480, 168, 3.5, fill: rgb("#a8782a"), stroke: none)
  circle(498, 168, 3, fill: rgb("#a8782a"), stroke: none)

  // ================= 黑色团簇标签 + 引线 =================
  let leader(ax, ay, bx, by) = ln((ax, ay), (bx, by), stroke: st(rgb("#b0b0b0"), 0.5pt))
  leader(374, 22, 476, 92)
  tagbox(374, 22, [簇 #1], [Diameter 0.056 mm])
  leader(548, 18, 548, 56)
  tagbox(548, 18, [簇 #2], [Diameter 0.070 mm])
  leader(722, 60, 644, 116)
  tagbox(722, 60, [簇 #3], [Diameter 0.056 mm])
  leader(714, 200, 548, 148)
  tagbox(714, 200, [簇 #4], [Diameter 0.060 mm])
  leader(624, 240, 508, 164)
  tagbox(624, 240, [簇 #5], [Diameter 0.060 mm])
})
