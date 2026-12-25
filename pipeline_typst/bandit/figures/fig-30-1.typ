// =====================================================================
// 图 30.1 —— 布达佩斯与悉尼之间的最短路径问题
// 原图：figures/fig-30-1.png（953×454）
// 节点：布达佩斯、法兰克福、阿布扎比、新加坡、悉尼；细线为可航线路
// （数字为飞行小时），粗箭头为学习者实际选择的路径（1 + 12 + 8 = 21 小时）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 953
#let H = 454
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13.5pt, lang: "zh", region: "cn")

#let gfill = rgb("#d9d9d9")

// 粗箭头（手绘实心三角箭头）
#let thick-arrow(a, b, w: 3.2pt, size: 16) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  draw.line(P(x0, y0), P(x1 - ux * size * 0.8, y1 - uy * size * 0.8), stroke: st(ink, w))
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.45, by + py * size * 0.45), P(bx - px * size * 0.45, by - py * size * 0.45), fill: ink, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 航线路网（细线） ----
  // 顶部新加坡 → 布达佩斯（12）
  draw.line(P(425, 9), P(214, 150), stroke: st(ink, 1.3pt))
  // 顶部新加坡 → 法兰克福（13）
  draw.line(P(425, 12), P(197, 290), stroke: st(ink, 1.3pt))
  // 顶部新加坡 → 阿布扎比（7）
  draw.line(P(452, 10), P(452, 258), stroke: st(ink, 1.3pt))
  // 顶部新加坡 → 悉尼（13）
  draw.line(P(457, 10), P(815, 445), stroke: st(ink, 1.3pt))
  // 布达佩斯 → 阿布扎比（10）
  draw.line(P(250, 197), P(388, 246), stroke: st(ink, 1.3pt))
  // 法兰克福 → 阿布扎比（11）
  draw.line(P(208, 299), P(432, 267), stroke: st(ink, 1.3pt))
  // 阿布扎比 → 悉尼（10）
  draw.line(P(490, 283), P(803, 438), stroke: st(ink, 1.3pt))

  // ---- 实际选择的路径（粗箭头） ----
  thick-arrow((180, 232), (180, 302))
  thick-arrow((255, 330), (366, 350))
  thick-arrow((532, 383), (756, 433))

  // ---- 线路时间标签 ----
  txt(318, 56, [12], size: 14pt)
  txt(322, 118, [13], size: 14pt)
  txt(466, 132, [7], size: 14pt)
  txt(635, 190, [13], size: 14pt)
  txt(318, 203, [10], size: 14pt)
  txt(313, 267, [11], size: 14pt)
  txt(620, 325, [10], size: 14pt)
  txt(158, 255, [1], size: 14pt)
  txt(312, 368, [12], size: 14pt)
  txt(650, 438, [8], size: 14pt)

  // ---- 城市名称 ----
  txt(483, 14, [新加坡], size: 13.5pt)
  txt(200, 178, [布达佩斯], size: 13.5pt)
  txt(180, 322, [法兰克福], size: 13.5pt)
  txt(445, 272, [阿布扎比], size: 13.5pt)
  txt(445, 378, [新加坡], size: 13.5pt)
  txt(825, 444, [悉尼], size: 13.5pt)

  // ---- 布达佩斯国会大厦（灰阶示意近似） ----
  rect(18, 62, 201, 134, fill: rgb("#efefef"), stroke: none)
  // 建筑主体
  rect(24, 104, 196, 130, fill: gfill, stroke: st(luma(90), 0.8pt))
  // 中央穹顶
  draw.line(P(108, 104), P(108, 92), P(104, 92), P(104, 84), P(112, 78), P(120, 84), P(120, 92), P(116, 92), P(116, 104), fill: gfill, stroke: st(luma(80), 0.8pt))
  draw.line(P(112, 78), P(112, 68), stroke: st(luma(80), 0.9pt))
  // 两侧尖塔
  for x in (40, 54, 68, 150, 164, 178) {
    draw.line(P(x, 104), P(x, 90), P(x + 3, 84), P(x + 6, 90), P(x + 6, 104), fill: gfill, stroke: st(luma(90), 0.7pt))
  }
  // 立面窗格
  for x in range(28, 194, step: 10) {
    draw.line(P(x, 112), P(x, 126), stroke: st(luma(110), 0.5pt))
  }
  // 天空与水面灰带
  rect(18, 62, 201, 76, fill: rgb("#e4e4e4"), stroke: none)
  rect(18, 130, 201, 134, fill: rgb("#cfcfcf"), stroke: none)

  // ---- 悉尼歌剧院剪影（黑色示意近似） ----
  for (x, w, h) in ((808, 26, 30), (832, 24, 26), (854, 24, 22), (876, 26, 20), (900, 22, 17)) {
    draw.line(P(x, 440), P(x + w * 0.5, 440 - h), P(x + w, 440), fill: ink, stroke: none, close: true)
  }
  draw.line(P(800, 441), P(932, 441), stroke: st(ink, 1.4pt))
  for x in range(812, 930, step: 16) {
    draw.line(P(x, 445), P(x + 10, 445), stroke: st(ink, 0.6pt))
  }
})
