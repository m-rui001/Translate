// =====================================================================
// 图 34.1 —— 环境为函数时四种不同策略的损失（E = [0, 1]）
// 原图：figures/fig-34-1.png（570×476）
// 横轴 x ∈ [0,1]，纵轴为损失：四条曲线分别为线性增长、两条递减
// 以及一条在 x≈0.87 处有窄峰的函数；你会选择哪个策略？
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 570
#let H = 476
#let WCM = 10.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 曲线的像素坐标采样（由原图逐点量取）
#let c1 = ((16, 90), (60, 113), (100, 132), (150, 153), (200, 172), (250, 188), (300, 203), (350, 216), (400, 228), (450, 239), (500, 247), (553, 258))
#let c2 = ((16, 236), (60, 246), (100, 254), (150, 262), (200, 270), (250, 277), (300, 284), (350, 290), (400, 296), (450, 301), (500, 307), (553, 312))
// 第三个策略：窄峰（基线约 409，峰顶约 300，位于 x≈0.87 处）
#let c3 = ((16, 409), (400, 409), (412, 408), (418, 405), (424, 395), (429, 370), (433, 335), (436, 305), (438, 300), (452, 301), (456, 318), (460, 345), (464, 380), (468, 400), (472, 408), (480, 410), (553, 410))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四条策略损失曲线
  draw.line(..c1.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.6pt))
  draw.line(..c2.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.6pt))
  draw.line(P(72, 413), P(553, 18), stroke: st(ink, 3.0pt))
  draw.line(..c3.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.8pt))

  // 坐标框
  rect(16, 16, 553, 413, fill: none, stroke: st(ink, 1.1pt))

  // 刻度
  ln((16, 413), (16, 424), stroke: st(ink, 1pt))
  ln((553, 413), (553, 424), stroke: st(ink, 1pt))
  ln((16, 413), (27, 413), stroke: st(ink, 1pt))
  ln((553, 413), (542, 413), stroke: st(ink, 1pt))
  txt(16, 440, [0], size: 12pt)
  txt(553, 440, [1], size: 12pt)
  txt(8, 413, [0], size: 12pt, anchor: "east")
  txt(8, 16, [1], size: 12pt, anchor: "east")
})
