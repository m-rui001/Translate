// =====================================================================
// 图 6.105 —— 增材制造金属套筒/法兰件（矢量示意）
// 原图：figures/fig6.105.jpg（376×246）。灰色金属圆柱套筒，顶部带
// 方形法兰盘与安装孔，侧面有铸造成形的凸台与凹槽。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 376
#let H = 246
#let kit = kit(W, H, wcm: 9.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g1 = rgb("#8a8a8a")
#let g2 = rgb("#a8a8a8")
#let g3 = rgb("#6a6a6a")
#let g4 = rgb("#c4c4c4")
#let bg = rgb("#f4f4f4")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 地面投影
  ell(150, 218, 130, 16, fill: rgb("#e0e0de"), stroke: none)

  // ============ 圆柱主体 ============
  // 筒身（侧面渐变用两段近似）
  pl(((52, 82), (72, 62), (244, 62), (228, 84), (228, 190), (240, 206), (68, 206), (52, 190)), close: true, fill: g1, stroke: st(g3, 0.8pt))
  // 亮面
  pl(((70, 76), (110, 68), (110, 200), (70, 190)), close: true, fill: g2, stroke: none)
  // 顶部椭圆端面
  ell(150, 66, 96, 30, fill: g4, stroke: st(g3, 0.8pt))
  ell(150, 66, 82, 23, fill: rgb("#d4d4d4"), stroke: st(rgb("#9a9a9a"), 0.6pt))
  // 中心深孔（椭圆）
  ell(168, 62, 30, 14, fill: rgb("#3e3e3e"), stroke: st(g3, 0.8pt))
  ell(168, 60, 22, 9, fill: rgb("#1e1e1e"), stroke: none)

  // ============ 顶部法兰（右侧伸出）============
  pl(((226, 24), (356, 12), (370, 62), (242, 80)), close: true, fill: g4, stroke: st(g3, 0.8pt))
  // 法兰厚度侧面
  pl(((226, 24), (242, 80), (242, 96), (226, 40)), close: true, fill: g3, stroke: st(rgb("#4a4a4a"), 0.7pt))
  // 法兰孔
  ell(300, 40, 12, 5, ang: -6, fill: rgb("#5a5a5a"), stroke: st(g3, 0.5pt))
  ell(336, 52, 8, 4, ang: -6, fill: rgb("#5a5a5a"), stroke: st(g3, 0.5pt))
  // 法兰根部过渡圆角
  pl(((232, 78), (256, 74), (262, 92), (238, 96)), close: true, fill: g2, stroke: st(g3, 0.6pt))

  // ============ 侧面凸台与凹槽 ============
  // 侧壁凸台
  pl(((118, 110), (176, 104), (184, 150), (126, 158)), close: true, fill: g2, stroke: st(g3, 0.7pt))
  // 凸台内凹孔
  ell(152, 130, 16, 12, fill: rgb("#7a7a7a"), stroke: st(g3, 0.6pt))
  ell(152, 130, 9, 7, fill: rgb("#3a3a3a"), stroke: none)
  // 下缘环槽
  ln((62, 182), (232, 180), stroke: st(g3, 1.4pt))
  ln((66, 172), (230, 170), stroke: st(g4, 1.0pt))
  // 底部小凸耳
  pl(((196, 178), (244, 172), (252, 198), (206, 206)), close: true, fill: g1, stroke: st(g3, 0.7pt))
})
