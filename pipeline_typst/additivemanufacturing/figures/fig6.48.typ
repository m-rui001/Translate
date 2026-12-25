// =====================================================================
// 图 6.48 —— 牙科手术/铣削装置在牙颌模型上预备牙冠（矢量示意）
// 原图：figures/fig6.48.jpg（510×434）。灰色牙颌模型（带白色牙齿）
// 上装有象牙色牙桥；上方银色手机（牙科手机）斜向伸入，车针接触
// 牙桥；右下为金属支撑臂与铰链。照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 434
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g1 = rgb("#b0b0b0")
#let g2 = rgb("#d4d4d4")
#let g3 = rgb("#8a8a8a")
#let g4 = rgb("#5e5e5e")
#let metal = rgb("#c0c4c8")
#let ivory = rgb("#e8d8b4")
#let ivory2 = rgb("#d4c090")
#let bg = rgb("#f6f6f4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ============ 牙颌模型底座 ============
  // 底座（梯形阴影）
  pl(((46, 332), (330, 356), (346, 382), (160, 398), (32, 362)), close: true, fill: rgb("#c8c8c8"), stroke: st(g3, 0.7pt))
  pl(((42, 320), (308, 340), (330, 358), (150, 378), (28, 350)), close: true, fill: g1, stroke: st(g3, 0.7pt))
  // 牙弓模型（灰色块）
  pl(((74, 262), (150, 252), (300, 258), (330, 290), (334, 356), (310, 364), (120, 348), (72, 318)), close: true, fill: rgb("#9a9a9a"), stroke: st(g3, 0.7pt))
  // 左侧牙齿（白色小块）
  for k in range(5) {
    pl(((70 + k * 16, 270), (82 + k * 16, 254), (94 + k * 16, 268), (88 + k * 16, 294), (74 + k * 16, 294)), close: true, fill: g2, stroke: st(g3, 0.5pt))
  }
  // 后部高起牙块
  pl(((264, 236), (296, 228), (318, 252), (314, 284), (270, 280)), close: true, fill: g2, stroke: st(g3, 0.6pt))

  // ============ 象牙色牙桥 ============
  pl(((152, 284), (190, 264), (260, 260), (316, 272), (340, 300), (340, 330), (300, 344), (220, 342), (168, 328)), close: true, fill: ivory, stroke: st(ivory2, 0.8pt))
  // 牙桥分段线
  for k in range(5) {
    let x = 190 + k * 30
    ln((x, 270 + k * 2), (x - 2, 336 - k * 1), stroke: st(ivory2, 0.6pt))
  }
  // 牙桥高光
  pl(((180, 276), (240, 262), (300, 272), (260, 282), (200, 288)), close: true, fill: rgb("#f2e6c8"), stroke: none)

  // ============ 牙科手机（银色，斜向左上）============
  pl(((68, 0), (150, 0), (284, 148), (340, 196), (332, 226), (300, 226), (150, 110)), close: true, fill: metal, stroke: st(g3, 0.8pt))
  // 手机高光条
  pl(((98, 4), (128, 4), (250, 132), (272, 160), (250, 154)), close: true, fill: rgb("#ecedee"), stroke: none)
  // 手机尾部黑色环
  pl(((320, 180), (346, 190), (340, 228), (312, 220)), close: true, fill: rgb("#2a2a2a"), stroke: st(rgb("#111111"), 0.7pt))
  // 手机头（圆柱形）
  pl(((346, 192), (386, 190), (396, 216), (380, 236), (350, 230), (336, 214)), close: true, fill: g2, stroke: st(g3, 0.8pt))
  circle(370, 202, 12, fill: rgb("#9a9a9a"), stroke: st(g3, 0.6pt))
  circle(370, 202, 5, fill: rgb("#4a4a4a"), stroke: none)
  // 车针（细杆）
  ln((354, 224), (322, 276), stroke: st(rgb("#7a7a7a"), 3.0pt))
  ln((354, 224), (322, 276), stroke: st(rgb("#d0d0d0"), 1.4pt))
  // 车针尖端接触点
  circle(320, 280, 5, fill: rgb("#4a4a4a"), stroke: none)
  // 手机顶部细电缆/软管
  pl(((68, 0), (180, 0), (300, 128), (284, 148), (150, 20), (110, 0)), close: true, fill: rgb("#d8d8d8"), stroke: st(g3, 0.6pt))

  // ============ 支撑臂与铰链 ============
  pl(((328, 282), (486, 352), (494, 368), (340, 302)), close: true, fill: rgb("#8a8a8a"), stroke: st(g4, 0.8pt))
  pl(((328, 282), (486, 352), (482, 358), (330, 290)), close: true, fill: rgb("#a8a8a8"), stroke: none)
  circle(476, 362, 11, fill: g2, stroke: st(g4, 0.8pt))
  circle(476, 362, 4.5, fill: g4, stroke: none)
})
