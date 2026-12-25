// =====================================================================
//  图 ch14_fig03 —— 夜蛾胸/腹听器的结构、解剖与细胞外电位记录
//  (a) 成虫外形照片（示意）；(b) 鼓膜听器 SEM 照片（示意，标尺 20 μm）；
//  (c) 听器示意：EN、Stalk、LLE、ULE、Crystal、Extracellular electrode、
//      Projecting screen；引线指向 (d) 时的细胞外电位（0.5 mV 标尺，1 s）
//  原图：figures/ch14_fig03.png（685×349）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 349, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, curve, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.curve, kit.u)
#set page(width: 14.0cm, height: 349 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 由分隔符 "." 递增伪随机
#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#context canvas({
  draw.rect(P(0, 0), P(685, 349), fill: white, stroke: none)

  // ================= (a) 蛾体照片（矢量示意） =================
  txt(4, 16, [(a)], size: 10pt)
  rect(8, 24, 118, 168, fill: rgb("#9a8a6a"), stroke: st(rgb("#555555"), 0.8pt))
  // 翅与身体
  draw.line(P(30, 40), P(85, 40), P(104, 80), P(84, 136), P(50, 150), P(30, 110), close: true, fill: rgb("#c8b888"), stroke: st(rgb("#776644"), 1pt))
  draw.line(P(74, 42), P(106, 88), P(98, 130), P(70, 120), close: true, fill: rgb("#d8c898"), stroke: st(rgb("#776644"), 0.9pt))
  // 腹部与头
  draw.line(P(42, 48), P(60, 44), P(72, 60), P(70, 96), P(56, 112), P(40, 94), close: true, fill: rgb("#6a5a3a"), stroke: st(ink, 1pt))
  circle(72, 48, 10, fill: rgb("#4a3a2a"), stroke: st(ink, 0.9pt))
  // 听器位置标注（两处）
  circle(62, 86, 3, fill: rgb("#c04040"), stroke: none)
  txt(88, 92, [ULE], size: 7pt)
  txt(88, 132, [LLE], size: 7pt)
  arr((84, 96), (66, 88), col: ink, t: 0.5pt, scale: 0.35)
  arr((84, 128), (68, 100), col: ink, t: 0.5pt, scale: 0.35)
  // 标尺 100 μm
  draw.line(P(62, 156), P(112, 156), stroke: st(rgb("#e0e0e0"), 2pt))
  txt(88, 168, [100 μm], size: 6.5pt)

  // ================= (b) SEM 图（矢量示意） =================
  txt(126, 16, [(b)], size: 10pt)
  rect(130, 24, 258, 168, fill: rgb("#d8d8d0"), stroke: st(rgb("#666666"), 0.8pt))
  // 卵圆形鼓膜结构
  draw.circle(P(192, 102), radius: 48 * u, fill: rgb("#c8c8c0"), stroke: st(rgb("#333333"), 1.6pt))
  for i in range(28) {
    let ang = i * 12.85deg
    let r = 16 + (i * 7) * 1.0
    let x = 192 + r * calc.cos(ang) * 0.95
    let y = 102 + r * calc.sin(ang) * 0.95
    circle(x, y, 2.0, fill: rgb("#9a9a90"), stroke: st(rgb("#555555"), 0.4pt))
  }
  draw.circle(P(192, 102), radius: 13 * u, fill: rgb("#888880"), stroke: st(rgb("#333333"), 1pt))
  // 标注引线 EN
  txt(224, 46, [EN], size: 7pt)
  txt(206, 52, [EN], size: 7pt)
  arr((210, 58), (206, 82), col: ink, t: 0.5pt, scale: 0.35)
  // 右侧红色箭头与标尺 20 μm
  arr((232, 88), (246, 110), col: rgb("#c02020"), t: 1.6pt, scale: 0.5)
  txt(220, 162, [20 μm], size: 6.5pt)

  // ================= (c) 听器示意 =================
  txt(264, 16, [(c)], size: 10pt)
  // 胞外电极
  draw.line(P(300, 32), P(278, 62), stroke: st(ink, 1.6pt))
  draw.line(P(300, 32), P(310, 20), stroke: st(ink, 1.4pt))
  txt(304, 40, [细胞外], size: 6.5pt, anchor: "west")
  txt(304, 48, [电极], size: 6.5pt, anchor: "west")
  // 外部结构（呼吸管状）
  draw.line(P(292, 82), P(320, 66), P(338, 76), P(312, 94), close: true, fill: rgb("#e8e8e8"), stroke: st(ink, 1pt))
  txt(310, 102, [EN], size: 7pt)
  // Stalk
  draw.line(P(320, 94), P(330, 112), stroke: st(ink, 1.6pt))
  txt(336, 108, [柄], size: 7pt)
  // LLE / ULE 两个半球
  draw.line(P(310, 138), P(336, 122), P(362, 138), P(360, 166), P(334, 174), P(308, 160), close: true, fill: rgb("#f0f0f0"), stroke: st(ink, 1.1pt))
  circle(336, 148, 10, fill: rgb("#d8d8d8"), stroke: st(ink, 0.9pt))
  txt(310, 128, [ULE], size: 7pt)
  txt(292, 164, [LLE], size: 7pt)
  txt(346, 160, [晶体], size: 7pt)
  arr((344, 156), (340, 152), col: ink, t: 0.5pt, scale: 0.35)
  // 投射屏
  draw.line(P(386, 118), P(420, 108), P(424, 168), P(390, 178), close: true, fill: rgb("#303030"), stroke: st(ink, 0.8pt))
  txt(406, 196, [投射], size: 6.5pt)
  txt(406, 204, [屏], size: 6.5pt)
  // 红色激光/引线
  draw.line(P(302, 36), P(400, 150), stroke: st(rgb("#c02020"), 0.7pt, dash: (3pt, 2pt)))

  // ================= (d) 细胞外电位记录 =================
  txt(4, 214, [(d)], size: 10pt)
  // 基线
  draw.line(P(10, 250), P(668, 250), stroke: st(ink, 0.6pt))
  // 垂直刻度 0.5 mV
  draw.line(P(16, 236), P(16, 264), stroke: st(ink, 0.8pt))
  txt(22, 232, [0.5 mV], size: 6.5pt)
  // 时间标尺 1 s
  draw.line(P(20, 290), P(110, 290), stroke: st(ink, 1.2pt))
  txt(60, 304, [1 s], size: 7pt)
  // 神经脉冲（周期性尖峰 + 小幅波动）
  let spikes = (60, 148, 236, 322, 408, 496, 584, 652)
  for sx in spikes {
    let pts = ((sx - 8, 250), (sx - 2, 250), (sx, 224), (sx + 3, 262), (sx + 6, 250), (sx + 12, 250))
    pl(pts, stroke: st(ink, 0.9pt))
    // 红色标记三角
    draw.line(P(sx - 4, 206), P(sx + 4, 206), P(sx, 214), close: true, fill: rgb("#c02020"), stroke: none)
    // 微弱前驱/后随波
    draw.line(P(sx - 26, 250), P(sx - 14, 246), P(sx - 8, 250), stroke: st(ink, 0.5pt))
  }
  // 顶部红色引线箭头指向第二个脉冲
  arr((330, 246), (330, 196), col: rgb("#c02020"), t: 0.8pt, scale: 0.4)
})