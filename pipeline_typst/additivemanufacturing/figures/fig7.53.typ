// =====================================================================
// 图 7.53 —— X-Y 截面镶嵌试样 TiAl-08 的 CT 孔隙重建与团簇标注
// 原图：figures/fig7.53.jpg（778×269）。顶部标题 “Muestra embutida
// TiAl-08 X-Y”；左侧四个小体积块（TiAl-08/P7、P9、P6、P8）与色标；
// 右侧半透明重建体与 5 个黑色 “Cluster #n Diameter 0.xxx mm” 标签。
// CT 形貌以矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 269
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

#let block(cx, cy, s) = {
  let w = 32 * s
  let h = 22 * s
  let dx = 18 * s
  let dy = 12 * s
  pl(((cx - w, cy), (cx, cy - h * 0.35), (cx + w, cy), (cx, cy + h)), close: true, fill: rgb("#d8d8d8"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  pl(((cx - w, cy), (cx - w + dx, cy - dy), (cx + dx, cy - h * 0.35 - dy), (cx, cy - h * 0.35)), close: true, fill: rgb("#ececec"), stroke: st(rgb("#c0c0c0"), 0.5pt))
  pl(((cx + w, cy), (cx + w + dx, cy - dy), (cx + dx, cy - h * 0.35 - dy), (cx, cy - h * 0.35)), close: true, fill: rgb("#cfcfcf"), stroke: st(rgb("#b8b8b8"), 0.5pt))
  for k in range(5) {
    let t = (k + 1) / 6
    ln((cx - w + 2, cy + t * h), (cx + w - 2, cy + t * h), stroke: st(rgb("#c0c0c0"), 0.3pt))
  }
  for k in range(4) {
    circle(cx - 10 * s + k * 7 * s, cy + 4 * s + calc.rem(k, 2) * 7 * s, 1.3, fill: rgb("#2a2aa8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(66, 20, [镶嵌试样 TiAl-08 X-Y], size: 9.5pt, fill: black)

  // ================= 左侧四个小体积块及文字 =================
  block(88, 120, 1.25)
  txt(64, 186, [TiAl-08/P7], size: 7.0pt, fill: black)
  block(196, 58, 1.05)
  txt(226, 92, [TiAl-08/P6], size: 6.6pt, fill: black)
  block(230, 196, 1.05)
  txt(250, 236, [TiAl-08/P9], size: 6.6pt, fill: black)
  // 色标
  txt(330, 28, [Volumen [mm³]], size: 4.6pt, fill: black)
  for i in range(38) {
    let y0 = 34 + i * 3.7
    let t = 1 - i / 37
    rect(326, y0, 333, y0 + 3.7, fill: if t < 0.2 { rgb("#2a2aa8") } else if t < 0.4 { rgb("#3ab06a") } else if t < 0.6 { rgb("#c8c83a") } else if t < 0.8 { rgb("#e08a2a") } else { rgb("#d02020") }, stroke: none)
  }
  // P8（右上）
  block(452, 62, 1.1)
  txt(474, 88, [TiAl-08/P8], size: 6.6pt, fill: black)

  // ================= 右侧：半透明重建体（左大块 + 右上块） =================
  // 左块：带层纹大块
  pl(((348, 74), (470, 48), (520, 120), (520, 214), (420, 248), (344, 196)), close: true, fill: rgb("#e2e2e2"), stroke: st(rgb("#a8a8a8"), 0.6pt))
  for k in range(10) {
    ln((352, 88 + k * 13), (470, 62 + k * 13), stroke: st(rgb("#c4c4c4"), 0.35pt))
    ln((470, 62 + k * 13), (516, 128 + k * 13), stroke: st(rgb("#c8c8c8"), 0.35pt))
  }
  // 右上块
  pl(((474, 40), (590, 26), (668, 66), (668, 158), (562, 190), (474, 150)), close: true, fill: rgb("#dcdcdc"), stroke: st(rgb("#a8a8a8"), 0.6pt))
  // 块内圆柱形凹坑/截面
  ell(574, 88, 70, 50, ang: -8, fill: rgb("#d0d0d0"), stroke: st(rgb("#a0a0a0"), 0.7pt))
  ell(574, 88, 56, 38, ang: -8, fill: rgb("#e4e4e4"), stroke: st(rgb("#b0b0b0"), 0.5pt))
  for k in range(6) {
    ln((486, 52 + k * 14), (586, 38 + k * 14), stroke: st(rgb("#c4c4c4"), 0.35pt))
    ln((586, 38 + k * 14), (660, 76 + k * 14), stroke: st(rgb("#c8c8c8"), 0.35pt))
  }
  // 蓝色孔隙点
  let blues = (
    (372, 94), (392, 116), (414, 138), (438, 106), (460, 128), (482, 150), (506, 168),
    (384, 164), (408, 186), (434, 206), (462, 190), (488, 212), (512, 228),
    (520, 110), (544, 130), (566, 152), (590, 132), (614, 112), (636, 134),
    (540, 84), (560, 66), (582, 76), (606, 62), (628, 80), (650, 102), (584, 170), (608, 188),
  )
  for (px, py) in blues {
    circle(px, py, 1.6, fill: rgb("#2a2aa8"), stroke: none)
  }
  // 彩色团簇（左上蓝绿、右上紫红、中部绿）
  circle(398, 70, 4, fill: rgb("#2a2aa8"), stroke: none)
  circle(404, 76, 3, fill: rgb("#3ab06a"), stroke: none)
  circle(404, 88, 4.2, fill: rgb("#d02020"), stroke: none)
  circle(412, 92, 4, fill: rgb("#8a1a8a"), stroke: none)
  circle(406, 98, 3.6, fill: rgb("#d02020"), stroke: none)
  circle(414, 100, 3.2, fill: rgb("#8a1a8a"), stroke: none)
  circle(416, 118, 4, fill: rgb("#3ab06a"), stroke: none)
  circle(424, 122, 3, fill: rgb("#2a2aa8"), stroke: none)

  // ================= 黑色团簇标签 + 引线 =================
  let leader(ax, ay, bx, by) = ln((ax, ay), (bx, by), stroke: st(rgb("#b0b0b0"), 0.5pt))
  leader(394, 26, 396, 62)
  tagbox(394, 26, [簇 #1], [Diameter 0.062 mm])
  leader(612, 28, 420, 50)
  tagbox(612, 28, [簇 #2], [Diameter 0.063 mm])
  leader(724, 110, 418, 84)
  tagbox(724, 110, [簇 #3], [Diameter 0.083 mm])
  leader(676, 210, 424, 100)
  tagbox(676, 210, [簇 #4], [Diameter 0.060 mm])
  leader(556, 236, 430, 120)
  tagbox(556, 236, [簇 #5], [Diameter 0.060 mm])
})
