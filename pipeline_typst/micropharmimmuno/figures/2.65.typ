// =====================================================================
// 图 2.65 —— 根霉属(Rhizopus)霉菌：
//   (a) 乳酸酚棉蓝染色显微照片示意：无隔菌丝(hyphae)与孢子囊(sporangium)；
//   (b) 面包上的菌丝体照片 + 放大示意：菌丝顶端黑色小点状孢子囊
// 原图：2.65.jpg（940×254）；照片/显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 940
#let H = 254
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let mbg = rgb("#dce2f0")
#let hyblue = rgb("#3a6ab0")
#let hyblue-d = rgb("#234a88")
#let hyblue-l = rgb("#6a98d0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 棉蓝染色显微照片示意 =================
  draw.rect(P(4, 8), P(286, 224), fill: mbg, stroke: none)
  // 背景颗粒
  for i in range(40) {
    circle(8 + calc.rem(i * 37, 274), 12 + calc.rem(i * 53, 208), 1.4, fill: rgb("#c0c8dc"), stroke: none)
  }
  // 宽大无隔菌丝（蓝色带状管，斜穿视野）
  let hypha(pts) = {
    curve(pts, stroke: st(hyblue-d, 12pt))
    curve(pts, stroke: st(hyblue, 7pt))
    curve(pts, stroke: st(hyblue-l, 2pt))
  }
  hypha(((118, 224), (140, 170), (188, 104), (236, 40), (260, 8)))
  hypha(((160, 108), (162, 150), (150, 196), (168, 224)))
  hypha(((150, 134), (120, 120), (104, 144)))  // 孢子囊梗
  hypha(((240, 70), (250, 110), (258, 150)))
  hypha(((268, 60), (276, 100), (284, 140)))
  hypha(((60, 196), (120, 204), (190, 198), (260, 188)))
  // 孢子囊（蓝色圆球，中央深蓝，周边颗粒状）
  circle(108, 148, 26, fill: rgb("#8ab0e0"), stroke: st(hyblue-d, 1.8pt))
  circle(108, 148, 13, fill: rgb("#2a5aa0"), stroke: st(hyblue-d, 1.8pt))
  // 底部另一孢子囊（近底部边缘，含大量孢子）
  circle(232, 200, 24, fill: rgb("#7aa4d8"), stroke: st(hyblue-d, 1.8pt))
  for i in range(16) {
    let a = i * 22.5deg
    circle(232 + 13 * calc.cos(a), 200 + 13 * calc.sin(a), 4.4, fill: rgb("#4a7cc0"), stroke: st(hyblue-d, 1pt))
  }
  // 游离孢子团（圆形散开的小球）
  for i in range(18) {
    let a = i * 20deg
    let rr = 10 + calc.rem(i * 5, 12)
    circle(198 + rr * calc.cos(a), 146 + rr * calc.sin(a), 4.2, fill: rgb("#6a98d0"), stroke: st(hyblue-d, 1pt))
  }
  // 标注
  txt(100, 20, [菌丝], size: 9pt, anchor: "west")
  draw.line(P(140, 30), P(156, 82), stroke: st(ink, 1.4pt))
  draw.line(P(140, 30), P(126, 70), stroke: st(ink, 1.4pt))
  txt(8, 120, [孢子囊], size: 9pt, anchor: "west")
  draw.line(P(78, 128), P(94, 138), stroke: st(ink, 1.4pt))
  // 比例尺 25 µm
  draw.line(P(16, 196), P(48, 196), stroke: st(ink, 1.8pt))
  draw.line(P(16, 190), P(16, 202), stroke: st(ink, 1.8pt))
  draw.line(P(48, 190), P(48, 202), stroke: st(ink, 1.8pt))
  txt(32, 212, [25 µm], size: 8.6pt)
  txt(146, 244, [(a)], size: 9pt)

  // ================= (b) 面包霉 + 放大圆示意 =================
  // 面包片（棕色，带烤色）
  curve(((342, 14), (430, 8), (520, 12), (590, 18), (612, 60), (618, 120), (606, 176), (596, 220),
         (520, 224), (430, 222), (352, 218), (340, 160), (336, 80)),
        fill: rgb("#a87648"), stroke: st(rgb("#7a4e26"), 1.6pt), close: true)
  // 面包纹理斑块（深浅棕）
  for i in range(14) {
    let px = 352 + calc.rem(i * 53, 244)
    let py = 22 + calc.rem(i * 41, 186)
    circle(px, py, 10 + calc.rem(i, 3) * 6, fill: rgb("#966438"), stroke: none)
  }
  // 霉斑（灰绿色绒毛状，中心偏左）
  circle(430, 120, 78, fill: rgb("#b8c0b0"), stroke: none)
  circle(420, 128, 62, fill: rgb("#d8dcd0"), stroke: none)
  // 绒毛细丝（放射状细线）
  for i in range(60) {
    let a = i * 6deg
    let rr = 40 + calc.rem(i * 7, 40)
    let x0 = 434 + 16 * calc.cos(a * 3)
    let y0 = 122 + 14 * calc.sin(a * 2)
    let x1 = 434 + rr * calc.cos(a)
    let y1 = 122 + rr * 0.86 * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(rgb("#eef0e8"), 1.4pt))
  }
  for i in range(40) {
    let a = i * 9deg
    circle(434 + 20 * calc.cos(a), 122 + 17 * calc.sin(a), 1.6, fill: rgb("#5a6a5a"), stroke: none)
  }
  // 白色小圆圈（放大取景）
  circle(490, 104, 14, fill: none, stroke: st(rgb("#f4f4f4"), 2.6pt))
  // 白色粗弧箭头（自小圆圈 → 右侧放大圆）
  let arc = ((506, 98), (580, 70), (660, 60), (710, 72))
  curve(arc, stroke: st(rgb("#4a4a4a"), 14pt))
  curve(arc, stroke: st(rgb("#fbfbfb"), 9pt))
  pl(((700, 58), (740, 78), (704, 96)), fill: rgb("#fbfbfb"), stroke: st(rgb("#4a4a4a"), 2pt), close: true)

  // 放大圆（面包表面，布满直立菌丝与黑色孢子囊小点）
  circle(820, 148, 108, fill: rgb("#d8b890"), stroke: st(rgb("#3a3a3a"), 2.4pt))
  // 面包表面纹理
  for i in range(40) {
    let px = 730 + calc.rem(i * 47, 180)
    let py = 60 + calc.rem(i * 31, 176)
    let r = 6 + calc.rem(i, 4) * 3
    // 避开圆外
    let d = calc.sqrt((px - 820) * (px - 820) + (py - 148) * (py - 148))
    if d < 94 {
      circle(px, py, r, fill: rgb("#c8a478"), stroke: none)
    }
  }
  // 菌丝细线与黑色孢子囊小点
  for i in range(90) {
    let a = i * 1.7deg
    let rr = 12 + calc.rem(i * 11, 88)
    let px = 820 + rr * calc.cos(a)
    let py = 148 + rr * 0.9 * calc.sin(a)
    let d = calc.sqrt((px - 820) * (px - 820) + (py - 148) * (py - 148))
    if d < 96 {
      draw.line(P(px, py), P(px + 3, py - 8), stroke: st(rgb("#9a8a70"), 1.2pt))
      if calc.rem(i, 3) == 0 {
        circle(px + 3, py - 9, 2.2, fill: rgb("#2a2420"), stroke: none)
      }
    }
  }
  // 标注 sporangium
  txt(876, 18, [孢子囊], size: 9.2pt, anchor: "west")
  draw.line(P(872, 26), P(844, 116), stroke: st(ink, 1.4pt))
  txt(628, 244, [(b)], size: 9pt)
})
