// =====================================================================
// 图 2.24 —— 蜱血淋巴(tick hemolymph)细胞内的立氏立克次体
//   (Rickettsia rickettsii，落基山斑点热病原体)：蓝染血淋巴细胞，
//   胞质内散在紫红色短杆菌
// 原图：2.24.jpg（598×396）；显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 598
#let H = 396
#let k = kit(W, H, wcm: 11.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 11.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, lang: "zh")

#let bg = rgb("#d8d8f0")
#let cellc = rgb("#8ab0e8")
#let celld = rgb("#5a80c0")
#let celll = rgb("#b8d0f4")
#let nuclc = rgb("#3a6ac8")
#let nucl-d = rgb("#2a4a98")
#let rick = rgb("#8a2a5a")

// 立克次体小短杆（成对/散在）
#let rickettsia(cx, cy, ang: 20deg, len: 7) = {
  draw.line(P(cx, cy), P(cx + len * calc.cos(ang), cy + len * calc.sin(ang)), stroke: st(rick, 3pt))
}

// 血淋巴细胞（不规则圆，蓝色胞质含空泡/颗粒）
#let hemocyte(cx, cy, r: 72, seed: 1) = {
  let pts = ()
  for i in range(24) {
    let a = i * 15deg
    let rr = r * (1 + 0.09 * calc.sin(i * 1.9 + seed) + 0.05 * calc.cos(i * 2.7 + seed * 2))
    pts.push((cx + rr * calc.cos(a), cy + rr * 0.95 * calc.sin(a)))
  }
  curve(pts, fill: cellc, stroke: st(celld, 2pt), close: true)
  // 胞质内浅色空泡与颗粒
  for i in range(14) {
    let a = i * 25.7deg + seed * 13deg
    let rr = r * (0.45 + 0.3 * calc.rem(i * 0.37, 1.0))
    circle(cx + rr * calc.cos(a), cy + rr * calc.sin(a), 4 + calc.rem(i, 3) * 2, fill: rgb("#a8c4f0"), stroke: st(rgb("#7a9cd8"), 0.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 显微照片底（左，淡蓝紫）=================
  draw.rect(P(0, 0), P(430, 396), fill: bg, stroke: none)
  // 背景淡染斑块
  for i in range(26) {
    circle(10 + calc.rem(i * 67, 408), 12 + calc.rem(i * 47, 368), 8 + calc.rem(i, 3) * 5,
           fill: rgb("#cfcff0"), stroke: none)
  }

  // ================= 左上血淋巴细胞（大）=================
  hemocyte(120, 110, r: 76, seed: 1)
  // 细胞核（深蓝，偏左）
  circle(82, 108, 26, fill: nuclc, stroke: st(nucl-d, 1.8pt))
  circle(76, 100, 10, fill: rgb("#5a88d8"), stroke: none)
  // 散在立克次体（少量，左上细胞）
  for (dx, dy, ang) in ((146, 66, 40deg), (160, 88, 100deg), (140, 130, 20deg), (158, 140, 70deg),
                        (116, 160, 110deg), (96, 164, 30deg), (60, 142, 80deg), (50, 78, 20deg),
                        (124, 52, 130deg), (168, 108, 50deg)) {
    rickettsia(dx, dy, ang: ang)
  }

  // ================= 右下血淋巴细胞（破裂/含大量立克次体）=================
  hemocyte(310, 292, r: 74, seed: 2)
  // 细胞核（偏右）
  circle(344, 270, 28, fill: nuclc, stroke: st(nucl-d, 1.8pt))
  circle(338, 262, 10, fill: rgb("#5a88d8"), stroke: none)
  // 胞质内大量立克次体（散布短杆，紫红）
  for (dx, dy, ang) in ((220, 256, 30deg), (234, 242, 100deg), (250, 262, 60deg), (262, 240, 20deg),
                        (276, 284, 140deg), (252, 306, 80deg), (236, 328, 40deg), (256, 342, 110deg),
                        (282, 330, 60deg), (298, 222, 130deg), (320, 216, 30deg), (334, 338, 80deg),
                        (360, 332, 20deg), (382, 306, 120deg), (390, 278, 50deg), (370, 236, 90deg),
                        (310, 250, 140deg), (290, 260, 20deg), (270, 220, 70deg), (228, 272, 120deg),
                        (242, 286, 30deg), (264, 306, 100deg), (288, 312, 40deg), (318, 314, 80deg),
                        (348, 296, 20deg), (364, 274, 130deg), (302, 334, 60deg), (272, 338, 110deg),
                        (226, 300, 50deg), (254, 226, 20deg)) {
    rickettsia(dx, dy, ang: ang)
  }
  // 黑色框（标出立克次体簇）
  draw.rect(P(184, 236), P(228, 282), fill: none, stroke: st(ink, 2.2pt))

  // ================= 标注 =================
  // tick hemolymph cells（两条箭头指向两个细胞）
  txt(448, 56, [蜱], size: 9.6pt, anchor: "west")
  txt(448, 74, [血淋巴], size: 9.6pt, anchor: "west")
  txt(448, 92, [细胞], size: 9.6pt, anchor: "west")
  draw.line(P(442, 66), P(198, 78), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))
  draw.line(P(442, 84), P(332, 184), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))
  // R. rickettsii（斜体，箭头指向黑框）
  txt(438, 308, text(size: 9.6pt)[#emph[立氏立克次体]], anchor: "west")
  draw.line(P(432, 308), P(234, 286), stroke: st(ink, 1.6pt), mark: (end: "triangle", fill: ink, scale: 1.4))

  // ================= 比例尺 20 µm（右下）=================
  draw.line(P(332, 352), P(386, 352), stroke: st(ink, 2pt))
  draw.line(P(332, 344), P(332, 360), stroke: st(ink, 2pt))
  draw.line(P(386, 344), P(386, 360), stroke: st(ink, 2pt))
  txt(359, 374, [20 µm], size: 9.2pt)
})
