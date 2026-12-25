// =====================================================================
// 图 6.74 —— 增材制造金属泵体/壳体零件（矢量示意）
// 原图：figures/fig6.74.jpg（510×707）。整体呈长颈 Y 形：左上为带
// 内孔的圆柱形接口，中部为法兰盘，下部为涡壳体与底部轴承座，
// 右侧伸出带螺纹的管接头。灰色铸态表面 + 银色机加工面。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 707
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g0 = rgb("#7a7a7a")   // 铸态灰
#let g1 = rgb("#8e8e8e")
#let g2 = rgb("#a8a8a8")
#let g3 = rgb("#c8c8c8")   // 亮面
#let s1 = rgb("#d8dade")   // 机加工银
#let s2 = rgb("#b0b4b8")
#let s3 = rgb("#6a6e72")
#let bg = rgb("#f3f3f2")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ================= 长颈（连接上接口与下壳体）=================
  pl(((34, 186), (66, 194), (128, 380), (120, 440), (70, 420), (26, 214)), close: true, fill: g1, stroke: st(g0, 0.7pt))
  // 颈部高光
  pl(((50, 200), (66, 202), (116, 380), (104, 388)), close: true, fill: rgb("#a0a0a0"), stroke: none)

  // ================= 左上：带孔圆柱接口 =================
  // 外圆柱
  pl(((16, 22), (36, 8), (150, 16), (170, 44), (176, 110), (166, 164), (150, 184), (36, 172), (12, 144), (6, 74)), close: true, fill: s2, stroke: st(s3, 0.8pt))
  // 顶部开口端面（椭圆环）
  ell(96, 58, 78, 52, ang: -4, fill: s1, stroke: st(s3, 0.8pt))
  ell(96, 58, 60, 40, ang: -4, fill: rgb("#9a9a9a"), stroke: st(s3, 0.7pt))
  // 内孔（深灰）
  ell(96, 58, 42, 28, ang: -4, fill: rgb("#5a5a5a"), stroke: st(s3, 0.7pt))
  ell(100, 62, 28, 18, ang: -4, fill: rgb("#3a3a3a"), stroke: none)
  // 内孔底部亮环
  ell(96, 150, 52, 20, ang: -4, fill: none, stroke: st(s1, 2.0pt))
  // 端面小螺孔
  for (hx, hy) in ((40, 72), (130, 42), (52, 108)) {
    circle(hx, hy, 4, fill: rgb("#4a4a4a"), stroke: st(s3, 0.5pt))
  }
  // 圆柱侧面纵向高光
  pl(((30, 60), (50, 52), (60, 160), (36, 150)), close: true, fill: rgb("#e8eaec"), stroke: none)

  // ================= 中部法兰盘 =================
  pl(((82, 378), (288, 352), (322, 366), (300, 396), (270, 412), (240, 432), (112, 452), (88, 430)), close: true, fill: s2, stroke: st(s3, 0.8pt))
  // 法兰亮边
  pl(((92, 384), (286, 358), (312, 368), (284, 380), (100, 402)), close: true, fill: s1, stroke: none)
  // 法兰上的长圆槽孔
  ell(214, 388, 34, 10, ang: -8, fill: rgb("#5a5a5a"), stroke: st(s3, 0.6pt))
  ell(286, 368, 12, 7, ang: -8, fill: rgb("#4a4a4a"), stroke: none)
  // 法兰下缘暗面
  pl(((112, 452), (240, 432), (262, 442), (128, 468)), close: true, fill: g0, stroke: none)

  // ================= 下部壳体 =================
  // 壳体主体
  pl(((160, 452), (250, 440), (286, 462), (306, 520), (296, 580), (274, 600), (210, 610), (184, 580), (168, 520)), close: true, fill: g1, stroke: st(g0, 0.8pt))
  // 壳体曲面高光
  pl(((196, 466), (222, 464), (234, 560), (208, 578)), close: true, fill: rgb("#a2a2a2"), stroke: none)
  // 中部银色环带
  pl(((170, 500), (292, 492), (296, 522), (176, 530)), close: true, fill: s2, stroke: st(s3, 0.7pt))
  ln((176, 508), (288, 500), stroke: st(s1, 1.6pt))
  ln((180, 514), (294, 506), stroke: st(s1, 1.6pt))
  // 底部凹腔
  ell(226, 590, 44, 20, fill: rgb("#9a9a9a"), stroke: st(g0, 0.7pt))

  // ================= 右侧管接头 =================
  // 管体
  pl(((252, 470), (446, 452), (450, 520), (264, 552)), close: true, fill: g0, stroke: st(rgb("#5a5a5a"), 0.8pt))
  // 管体亮面
  pl(((260, 476), (430, 460), (434, 474), (268, 496)), close: true, fill: rgb("#9a9a9a"), stroke: none)
  // 螺纹端（银色）
  pl(((440, 456), (482, 452), (490, 512), (448, 520)), close: true, fill: s1, stroke: st(s3, 0.8pt))
  // 螺纹线
  for k in range(5) {
    ln((444 + k * 8, 458 - k * 1), (450 + k * 8, 516 - k * 1), stroke: st(s3, 0.9pt))
  }
  // 端面圆孔
  ell(470, 490, 16, 26, ang: -6, fill: s2, stroke: st(s3, 0.8pt))
  ell(470, 490, 9, 16, ang: -6, fill: rgb("#2a2a2a"), stroke: none)
  // 红色 O 形圈
  ln((462, 474), (470, 506), stroke: st(rgb("#c04040"), 1.6pt))

  // ================= 底部接口 =================
  pl(((186, 566), (270, 554), (292, 582), (294, 640), (270, 672), (214, 690), (180, 668), (174, 606)), close: true, fill: s2, stroke: st(s3, 0.8pt))
  // 底部端面
  ell(230, 644, 48, 30, ang: -8, fill: s1, stroke: st(s3, 0.8pt))
  ell(230, 644, 30, 18, ang: -8, fill: rgb("#9a9a9a"), stroke: st(s3, 0.6pt))
  // 中心深孔
  ell(238, 622, 16, 22, ang: -8, fill: rgb("#3a3a3a"), stroke: st(s3, 0.7pt))
  ell(238, 622, 9, 13, ang: -8, fill: rgb("#1e1e1e"), stroke: none)
  // 底部亮面
  pl(((190, 580), (210, 576), (214, 650), (194, 648)), close: true, fill: rgb("#eceef0"), stroke: none)
})
