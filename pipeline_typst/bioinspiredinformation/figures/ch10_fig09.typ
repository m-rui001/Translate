// =====================================================================
//  图 ch10_fig09 —— 光刻工艺示意：(a) 曝光 (b) 硬烘交联 (c) 泛曝光 (d) 显影反转结构
//  (e) 沉积 TiO2 薄膜 (~100 nm) (f) 丙酮剥离（lift-off）获得 TiO2 线条
//  原图：figures/ch10_fig09.png（685×497），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 497, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 497 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let beige = rgb("#f0dca8")
#let surf = rgb("#d8d8d8")
#let pinkc = rgb("#e89ab0")
#let uvc = rgb("#4f7fd0")
#let uvdc = rgb("#2f5fa8")
#let pinkarrow = rgb("#e070a0")

// 斜线填充的矩形区域（负性/交联光刻胶）
#let hatch(x0, y0, x1, y1, step: 6, lw: 0.7pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e9d9ae"), stroke: none)
  let x = x0 - (y1 - y0)
  while x < x1 {
    let ax = calc.max(x0, x)
    let ay = y1 - (ax - x)
    let bx = calc.min(x1, x + (y1 - y0))
    let by = y0
    // 只画落在矩形内的部分
    if x + (y1 - y0) >= x0 and x <= x1 {
      draw.line(P(ax, y1), P(bx, y0), stroke: st(ink, lw))
    }
    x += step
  }
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: st(ink, 0.8pt))
}

// 向下的 UV 箭头列
#let uvarrows(x0, x1, y0, y1, step: 18, col: uvc) = {
  let x = x0
  while x <= x1 {
    arr((x, y0), (x, y1), col: col, t: 3.2pt, scale: 0.4)
    x += step
  }
}
// 向上的粉色逸出箭头列
#let uparrows(x0, x1, y0, y1, step: 18, col: pinkarrow) = {
  let x = x0
  while x <= x1 {
    arr((x, y1), (x, y0), col: col, t: 3.0pt, scale: 0.4)
    x += step
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 497), fill: white, stroke: none)

  // ================= (a) Exposure =================
  txt(8, 26, [紫外], size: 11pt, weight: "bold")
  uvarrows(108, 336, 10, 30)
  // 掩膜
  draw.rect(P(34, 34), P(94, 52), fill: white, stroke: st(ink, 1.0pt))
  txt(64, 43, [掩模], size: 9pt)
  draw.rect(P(96, 34), P(314, 52), fill: white, stroke: st(ink, 1.0pt))
  // 掩膜黑色遮光条
  for (a, b) in ((116, 186), (200, 228), (250, 272), (288, 310)) {
    draw.rect(P(a, 42), P(b, 48), fill: ink, stroke: none)
  }
  // 光刻胶与基底
  draw.rect(P(16, 64), P(94, 82), fill: beige, stroke: st(ink, 0.8pt))
  txt(55, 73, [光刻胶], size: 9pt)
  draw.rect(P(2, 88), P(94, 104), fill: surf, stroke: st(ink, 0.8pt))
  txt(48, 96, [玻璃衬底], size: 8.5pt)
  draw.rect(P(96, 64), P(350, 82), fill: beige, stroke: none)
  // 曝光区域（hatch）
  for (a, b) in ((96, 186), (200, 228), (250, 272), (288, 350)) { hatch(a, 64, b, 82) }
  draw.rect(P(96, 82), P(350, 98), fill: surf, stroke: st(ink, 0.8pt))
  draw.line(P(96, 64), P(350, 64), stroke: st(ink, 0.8pt))
  // 侧边标注
  txt(358, 48, [可溶], size: 9.5pt)
  draw.line(P(330, 52), P(330, 44), P(354, 44), stroke: st(ink, 1.0pt))
  txt(358, 96, [不溶], size: 9.5pt)
  draw.line(P(350, 74), P(366, 74), P(366, 88), P(354, 88), stroke: st(ink, 1.0pt))
  txt(196, 118, [(a) 曝光], size: 10.5pt)

  // ================= (b) Hard bake =================
  txt(430, 20, [CO₂], size: 11pt)
  uparrows(446, 462, 34, 54)
  uparrows(486, 502, 34, 54)
  uparrows(576, 592, 34, 54)
  uparrows(634, 650, 34, 54)
  uparrows(664, 680, 34, 54)
  // Insoluble 框
  draw.rect(P(512, 4), P(606, 20), fill: white, stroke: st(ink, 1.0pt))
  txt(559, 12, [不溶], size: 10pt)
  arr((548, 22), (548, 52), col: ink, t: 1.4pt, scale: 0.35)
  arr((618, 22), (618, 52), col: ink, t: 1.4pt, scale: 0.35)
  // 交联后的光刻胶（厚 hatch 块）
  draw.rect(P(424, 68), P(682, 84), fill: rgb("#f0dca8"), stroke: none)
  for (a, b) in ((430, 484), (496, 520), (556, 596), (634, 680)) { hatch(a, 54, b, 84, step: 5) }
  draw.rect(P(424, 84), P(682, 102), fill: surf, stroke: st(ink, 0.8pt))
  draw.line(P(424, 68), P(682, 68), stroke: st(ink, 0.8pt))
  txt(545, 118, [(b) 温度高于 90°C 的坚膜处理导致], size: 8pt)
  txt(545, 131, [交联，使曝光区域], size: 8pt)
  txt(545, 144, [变为不溶], size: 8pt)

  // ================= (c) Flood exposure =================
  uvarrows(46, 270, 164, 186, step: 17)
  txt(310, 158, [保持不溶], size: 10pt)
  // 胶层：hatch 块 + beige 间隙
  draw.rect(P(50, 198), P(302, 214), fill: beige, stroke: st(ink, 0.8pt))
  for (a, b) in ((50, 104), (112, 138), (196, 226), (252, 300)) { hatch(a, 196, b, 214, step: 5) }
  draw.rect(P(50, 214), P(302, 232), fill: surf, stroke: st(ink, 0.8pt))
  draw.line(P(268, 196), P(304, 196), stroke: st(ink, 1.0pt))
  arr((304, 196), (304, 174), col: ink, t: 1.2pt, scale: 0.35)
  txt(310, 222, [可溶], size: 10pt)
  draw.line(P(298, 212), P(322, 212), stroke: st(ink, 1.0pt))
  arr((322, 212), (322, 208), col: ink, t: 1.0pt, scale: 0.3)
  txt(196, 250, [(c) 交联后的泛曝光导致], size: 8pt)
  txt(196, 263, [正性光刻胶表现得像负性光刻胶], size: 8pt)

  // ================= (d) Development =================
  draw.rect(P(430, 204), P(682, 224), fill: surf, stroke: st(ink, 0.8pt))
  for (a, b) in ((436, 480), (492, 528), (548, 598), (636, 680)) { hatch(a, 188, b, 204, step: 5) }
  draw.line(P(430, 204), P(682, 204), stroke: st(ink, 0.8pt))
  txt(546, 250, [(d) 高分辨率反向结构], size: 8pt)
  txt(546, 263, [显影后获得], size: 8pt)

  // ================= (e) TiO2 deposition =================
  draw.rect(P(14, 336), P(64, 354), fill: white, stroke: st(ink, 1.0pt))
  txt(39, 345, [TiO₂], size: 10pt)
  uvarrows(96, 330, 340, 360, step: 18, col: pinkarrow)
  // 薄膜 ~100 nm
  txt(300, 364, [≈100nm], size: 8.5pt)
  draw.line(P(256, 368), P(256, 372), stroke: st(ink, 1.0pt))
  draw.line(P(256, 372), P(360, 372), stroke: st(ink, 0.8pt))
  draw.rect(P(64, 372), P(362, 378), fill: pinkc, stroke: none)
  // 光刻胶 + 基底
  draw.rect(P(64, 378), P(362, 398), fill: beige, stroke: st(ink, 0.8pt))
  for (a, b) in ((74, 130), (148, 176), (240, 264), (276, 302)) { hatch(a, 378, b, 398, step: 5) }
  draw.rect(P(64, 398), P(362, 416), fill: surf, stroke: st(ink, 0.8pt))
  txt(196, 440, [(e) 沉积 TiO₂ 薄膜（约 100 nm）], size: 8.5pt)

  // ================= (f) Lift off =================
  draw.rect(P(380, 366), P(444, 382), fill: white, stroke: st(ink, 1.0pt))
  txt(412, 374, [TiO₂ 线条], size: 9.5pt)
  draw.rect(P(380, 388), P(450, 404), fill: white, stroke: st(ink, 1.0pt))
  txt(415, 396, [玻璃衬底], size: 9pt)
  // 基底 + TiO2 线条
  draw.rect(P(456, 388), P(682, 408), fill: surf, stroke: st(ink, 0.8pt))
  for (a, b) in ((468, 512), (536, 580), (600, 644)) {
    draw.rect(P(a, 366), P(b, 388), fill: pinkc, stroke: st(ink, 0.6pt))
  }
  ln((444, 374), (464, 376), stroke: st(ink, 0.8pt))
  txt(545, 440, [(f) 丙酮剥离后，得到高分辨率], size: 8pt)
  txt(545, 453, [获得结构化衬底], size: 8pt)
})
