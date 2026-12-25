// =====================================================================
// 图 4.10 —— 口腔与邻近结构及唾液腺：
//             (a) 鼻腔、口腔、舌、咽、喉与食管剖面；
//             (b) 唾液腺（腮腺、下颌下腺、舌下腺）位置
// 原图：4.10.jpg（936×424）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 424
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let skin = rgb("#fbe4d4")
#let skin-d = rgb("#e0b8a0")
#let hairc = rgb("#e8c878")
#let hair-d = rgb("#b8944a")
#let tie = rgb("#8a8a90")
#let tie-d = rgb("#5a5a60")
#let muc = rgb("#f2a0a0")
#let muc-d = rgb("#c06868")
#let muc-dk = rgb("#c85252")
#let tongue = rgb("#e87068")
#let tongue-d = rgb("#b04038")
#let gland = rgb("#f0c080")
#let gland-d = rgb("#b88040")
#let tooth = rgb("#fbf8f0")

// 侧面头部（x0 为左端基准，s 缩放用固定坐标）
#let profile(x0, mouth_open: true) = {
  // ---- 头发（黄色，带马尾与灰色发圈）----
  let hl = ((x0 + 120, 30), (x0 + 176, 8), (x0 + 262, 6), (x0 + 332, 20), (x0 + 372, 56),
            (x0 + 392, 104), (x0 + 396, 156), (x0 + 380, 206), (x0 + 360, 196), (x0 + 356, 150),
            (x0 + 330, 118), (x0 + 288, 112), (x0 + 240, 126), (x0 + 196, 146), (x0 + 154, 148),
            (x0 + 120, 120), (x0 + 104, 78))
  curve(hl, fill: hairc, stroke: st(hair-d, 1.8pt), close: true)
  // 发丝线
  for i in range(6) {
    curve(((x0 + 130 + i * 8, 44 + i * 4), (x0 + 210, 26 + i * 8), (x0 + 300, 40 + i * 10), (x0 + 372, 80 + i * 10)),
          stroke: st(hair-d, 1pt))
  }
  // 马尾（向右下）
  curve(((x0 + 392, 120), (x0 + 430, 130), (x0 + 466, 170), (x0 + 476, 230), (x0 + 458, 268),
         (x0 + 436, 226), (x0 + 408, 176), (x0 + 388, 156)),
        fill: hairc, stroke: st(hair-d, 1.8pt), close: true)
  // 发圈（灰色）
  curve(((x0 + 372, 96), (x0 + 402, 84), (x0 + 412, 122), (x0 + 392, 146), (x0 + 368, 134)),
        fill: tie, stroke: st(tie-d, 1.8pt), close: true)

  // ---- 面部轮廓与颈部（肤色）----
  let face = ((x0 + 128, 22), (x0 + 96, 58), (x0 + 78, 96), (x0 + 60, 128), (x0 + 52, 150),
              (x0 + 36, 178), (x0 + 30, 198), (x0 + 42, 208), (x0 + 64, 206), (x0 + 68, 226),
              (x0 + 60, 252), (x0 + 68, 284), (x0 + 86, 304), (x0 + 120, 326), (x0 + 132, 358),
              (x0 + 146, 410), (x0 + 300, 410), (x0 + 296, 330), (x0 + 300, 250), (x0 + 320, 200),
              (x0 + 350, 150), (x0 + 360, 96), (x0 + 320, 44), (x0 + 240, 20), (x0 + 170, 16))
  curve(face, fill: skin, stroke: st(skin-d, 1.8pt), close: true)

  // ---- 眼睛 ----
  curve(((x0 + 76, 108), (x0 + 92, 98), (x0 + 112, 100)), stroke: st(rgb("#3a2a1e"), 2.4pt))
  circle(x0 + 98, 114, 2.6, fill: rgb("#3a2a1e"), stroke: none)
  for i in range(3) {
    draw.line(P(x0 + 76 + i * 6, 104 - i * 2), P(x0 + 66 + i * 6, 100 - i * 2), stroke: st(rgb("#3a2a1e"), 1.6pt))
  }
  // 眉毛
  curve(((x0 + 74, 98), (x0 + 92, 88), (x0 + 112, 90)), stroke: st(rgb("#8a6a4a"), 3pt))

  // ---- 鼻腔（粉红腔道）----
  let nasal = ((x0 + 40, 166), (x0 + 80, 150), (x0 + 140, 148), (x0 + 200, 160), (x0 + 224, 182),
               (x0 + 200, 196), (x0 + 140, 192), (x0 + 84, 196), (x0 + 48, 190))
  curve(nasal, fill: muc, stroke: st(muc-d, 1.6pt), close: true)
  // 鼻毛/鼻前庭（深色纹理）
  // 硬腭/软腭（分隔鼻腔与口腔）
  curve(((x0 + 56, 200), (x0 + 110, 192), (x0 + 180, 196), (x0 + 230, 204), (x0 + 250, 210)),
        stroke: st(muc-d, 5pt))

  // ---- 口腔与舌 ----
  if mouth_open {
    // 张口的空隙（深红）
    let cav = ((x0 + 60, 218), (x0 + 110, 208), (x0 + 180, 212), (x0 + 234, 226), (x0 + 248, 244),
               (x0 + 206, 252), (x0 + 140, 250), (x0 + 84, 256), (x0 + 58, 244))
    curve(cav, fill: rgb("#8a3a3a"), stroke: st(muc-d, 1.4pt), close: true)
  }
  // 舌（红色，带舌乳头纹理）
  let tg = ((x0 + 70, 244), (x0 + 100, 226), (x0 + 152, 222), (x0 + 200, 232), (x0 + 228, 250),
            (x0 + 210, 270), (x0 + 160, 280), (x0 + 110, 276), (x0 + 78, 264))
  curve(tg, fill: tongue, stroke: st(tongue-d, 1.8pt), close: true)
  for i in range(5) {
    curve(((x0 + 96 + i * 22, 238 + 4 * calc.sin(i)), (x0 + 108 + i * 22, 252), (x0 + 100 + i * 22, 266)),
          stroke: st(rgb("#f09088"), 1.4pt))
  }
  // 牙齿（上颌可见）
  for i in range(4) {
    draw.rect(P(x0 + 66 + i * 8, 208), P(x0 + 72 + i * 8, 222), fill: tooth, stroke: st(rgb("#c0b8a8"), 1pt))
  }
  // 下唇/上唇（肤色线）
  curve(((x0 + 52, 150), (x0 + 42, 176), (x0 + 34, 196), (x0 + 44, 206)), stroke: st(skin-d, 1.8pt))

  // ---- 悬雍垂（uvula，粉红小垂）----
  curve(((x0 + 240, 224), (x0 + 250, 232), (x0 + 252, 250), (x0 + 244, 254), (x0 + 238, 238)),
        fill: muc, stroke: st(muc-d, 1.4pt), close: true)

  // ---- 咽（pharynx，粉红后壁通道）----
  let ph = ((x0 + 250, 190), (x0 + 286, 196), (x0 + 288, 262), (x0 + 268, 300), (x0 + 240, 292),
            (x0 + 244, 240), (x0 + 236, 210))
  curve(ph, fill: rgb("#f4b0a8"), stroke: st(muc-d, 1.6pt), close: true)

  // ---- 喉与食管 ----
  // 喉（淡粉/浅灰软骨）
  let larynx = ((x0 + 138, 296), (x0 + 172, 288), (x0 + 196, 300), (x0 + 200, 344), (x0 + 166, 356), (x0 + 136, 338))
  curve(larynx, fill: rgb("#f8d0c8"), stroke: st(muc-d, 1.4pt), close: true)
  // 食管（粉红长管，自咽向下）
  let eso = ((x0 + 246, 296), (x0 + 276, 288), (x0 + 284, 344), (x0 + 286, 410), (x0 + 260, 410), (x0 + 256, 350))
  curve(eso, fill: rgb("#f4b0b0"), stroke: st(muc-d, 1.6pt), close: true)

  // ---- 下颌骨（jaw，浅色）----
  curve(((x0 + 70, 286), (x0 + 96, 310), (x0 + 130, 336), (x0 + 140, 356), (x0 + 124, 360), (x0 + 92, 328)),
        stroke: st(rgb("#d8c0a8"), 8pt))
  curve(((x0 + 70, 286), (x0 + 96, 310), (x0 + 130, 336), (x0 + 140, 356), (x0 + 124, 360), (x0 + 92, 328)),
        stroke: st(rgb("#f0e4d0"), 4pt))
}

// 唾液腺（分叶状，橙黄色）
#let gl = rgb("#f4c88a")
#let gl-d = rgb("#b88840")
#let gl-l = rgb("#fbe0b8")

#let glandcluster(cx, cy, blobs, ducts) = {
  for (dx, dy, r) in blobs {
    circle(cx + dx, cy + dy, r, fill: gl, stroke: st(gl-d, 1.6pt))
    circle(cx + dx - r * 0.25, cy + dy - r * 0.25, r * 0.4, fill: gl-l, stroke: none)
  }
  for pts in ducts {
    curve(pts, stroke: st(gl-d, 6pt))
    curve(pts, stroke: st(gl, 3.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  profile(0, mouth_open: true)
  txt(0, 96, [鼻], size: 8.2pt, anchor: "west")
  txt(0, 114, [腔], size: 8.2pt, anchor: "west")
  draw.line(P(54, 108), P(120, 158), stroke: st(ink, 1.2pt))
  txt(2, 200, [唇], size: 8.2pt, anchor: "west")
  draw.line(P(38, 208), P(48, 208), stroke: st(ink, 1.2pt))
  txt(24, 266, [颌], size: 8.2pt, anchor: "west")
  draw.line(P(56, 274), P(74, 290), stroke: st(ink, 1.2pt))
  txt(170, 98, [口], size: 8.2pt)
  txt(170, 116, [腔], size: 8.2pt)
  draw.line(P(176, 124), P(182, 210), stroke: st(ink, 1.2pt))
  txt(256, 178, [悬雍垂], size: 8.2pt, anchor: "west")
  draw.line(P(252, 186), P(246, 222), stroke: st(ink, 1.2pt))
  txt(290, 200, [咽], size: 8.2pt, anchor: "west")
  draw.line(P(286, 208), P(272, 226), stroke: st(ink, 1.2pt))
  txt(100, 312, [舌], size: 8.2pt, anchor: "west")
  draw.line(P(144, 304), P(140, 274), stroke: st(ink, 1.2pt))
  txt(96, 350, [喉], size: 8.2pt, anchor: "west")
  draw.line(P(150, 342), P(172, 310), stroke: st(ink, 1.2pt))
  txt(328, 322, [食管], size: 8.2pt, anchor: "west")
  draw.line(P(324, 330), P(280, 352), stroke: st(ink, 1.2pt))
  txt(216, 414, [(a)], size: 8.8pt)

  // ================= (b) =================
  profile(480, mouth_open: true)
  // 口腔内牙齿更明显（白色一排）
  for i in range(5) {
    draw.rect(P(566 + i * 9, 206), P(573 + i * 9, 222), fill: tooth, stroke: st(rgb("#c0b8a8"), 1pt))
    draw.rect(P(568 + i * 9, 236), P(575 + i * 9, 252), fill: tooth, stroke: st(rgb("#c0b8a8"), 1pt))
  }
  // 腮腺（大块，位于耳前）
  glandcluster(812, 156, ((0, 0, 18), (18, -10, 18), (14, 16, 18), (-4, 22, 18), (26, 6, 18), (-14, -14, 16), (-16, 12, 16)),
               (((776, 190), (750, 210), (720, 225)), ((776, 174), (746, 190), (716, 204))))
  // 下颌下腺（位于下颌下方）
  glandcluster(690, 282, ((0, 0, 16), (16, 8, 16), (8, -8, 16), (-12, 10, 15), (-6, -14, 14)),
               (((694, 262), (682, 240), (676, 224)),))
  // 舌下腺（较小，位于口底）
  glandcluster(626, 290, ((0, 0, 12), (12, -4, 12), (10, 10, 11), (-8, 8, 11)),
               (((632, 278), (640, 262), (646, 244)),))
  // 下颌骨
  draw.line(P(560, 300), P(600, 322), P(650, 340), P(690, 356), stroke: st(rgb("#e8d4b8"), 8pt))
  draw.line(P(560, 300), P(600, 322), P(650, 340), P(690, 356), stroke: st(rgb("#f8ecdc"), 4pt))

  // 标注
  txt(502, 250, [牙齿], size: 8.2pt, anchor: "west")
  draw.line(P(544, 258), P(582, 226), stroke: st(ink, 1.2pt))
  txt(822, 170, [腮腺], size: 8.2pt, anchor: "west")
  txt(822, 188, [腺体], size: 8.2pt, anchor: "west")
  draw.line(P(818, 178), P(812, 180), stroke: st(ink, 1.2pt))
  txt(764, 300, [下颌下], size: 8.2pt, anchor: "west")
  txt(764, 318, [腺体], size: 8.2pt, anchor: "west")
  draw.line(P(760, 310), P(716, 292), stroke: st(ink, 1.2pt))
  txt(592, 354, [舌下], size: 8.2pt, anchor: "west")
  txt(592, 372, [腺体], size: 8.2pt, anchor: "west")
  draw.line(P(626, 350), P(630, 304), stroke: st(ink, 1.2pt))
  txt(704, 414, [(b)], size: 8.8pt)
})
