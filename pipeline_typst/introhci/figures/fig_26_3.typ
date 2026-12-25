// ============================================================
// 图 26.3 —— 三列过滤/推荐列表（AltaVista、Green、Toronto）中的
// 高亮项与鼠标指针位置，示意“自动补全/预测”候选的移动
// 原图：figures/fig_26_3.png（1402×872 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1402
#let H = 872
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let cream = rgb("#efefe8")
#let blue = rgb("#9fd8ef")
#let st = (paint: ink, thickness: 1.4pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 7.6pt)

// 鼠标指针（黑色实心箭头 + 细柄），尖端在 (tipx, tipy)
#let cursor(tipx, tipy, s: 1) = {
  let pts = ((0, 0), (0, 34), (9, 26), (16, 42), (22, 39), (15, 23), (27, 23))
  draw.line(..pts.map(((x, y)) => P(tipx + x * s, tipy + y * s)),
    fill: ink, stroke: (paint: ink, thickness: 0.8pt), close: true)
}
// 文字助手
#let t(x, y, body, size: 7.6pt, weight: "regular") = {
  draw.content(P(x, y), anchor: "west", text(size: size, weight: weight, fill: ink)[#body])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第一列：AltaVista =================
  draw.rect(P(8, 8), P(428, 862), fill: cream, stroke: (paint: rgb("#b8b8a8"), thickness: 1pt))
  draw.rect(P(14, 15), P(216, 62), fill: rgb("#b4b4b4"), stroke: st)
  t(28, 38, [菜单], size: 11pt)
  t(350, 44, [AltaVista], size: 10.4pt)
  draw.rect(P(22, 66), P(422, 852), fill: white, stroke: st)
  t(54, 90, [Google])
  t(46, 131, [Yahoo])
  // 高亮 AltaVista
  draw.rect(P(23, 150), P(421, 348), fill: blue, stroke: none)
  t(46, 255, [AltaVista], size: 18.5pt)
  cursor(178, 268)
  t(44, 368, [Lycos])
  draw.line(P(22, 386), P(422, 386), stroke: st)
  t(56, 416, [McDonalds], size: 9pt)
  t(46, 456, [Wendys])
  t(48, 506, [KFC], size: 13.5pt)
  t(52, 556, [CarlsJr])
  t(56, 594, [TacoTime], size: 9pt)
  draw.line(P(22, 614), P(422, 614), stroke: st)
  t(48, 654, [红色], size: 16.5pt)
  t(56, 710, [黄色], size: 9pt)
  t(50, 750, [绿色])
  t(46, 790, [蓝色], size: 10.4pt)
  t(44, 828, [紫色])

  // ================= 第二列：Green =================
  draw.rect(P(482, 8), P(902, 862), fill: cream, stroke: (paint: rgb("#b8b8a8"), thickness: 1pt))
  draw.rect(P(490, 15), P(692, 62), fill: rgb("#b4b4b4"), stroke: st)
  t(504, 38, [菜单], size: 11pt)
  t(838, 44, [绿色], size: 10.4pt)
  draw.rect(P(498, 66), P(898, 852), fill: white, stroke: st)
  t(530, 90, [Google])
  t(520, 131, [Yahoo])
  t(522, 255, [AltaVista], size: 18.5pt)
  t(520, 368, [Lycos])
  draw.line(P(498, 386), P(898, 386), stroke: st)
  t(532, 416, [McDonalds], size: 9pt)
  t(520, 456, [Wendys])
  t(524, 506, [KFC], size: 13.5pt)
  t(524, 556, [CarlsJr])
  t(528, 594, [TacoTime], size: 9pt)
  draw.line(P(498, 614), P(898, 614), stroke: st)
  t(524, 654, [红色], size: 16.5pt)
  t(530, 710, [黄色], size: 9pt)
  // 高亮 Green
  draw.rect(P(499, 728), P(897, 768), fill: blue, stroke: none)
  t(526, 750, [绿色])
  cursor(600, 738)
  t(520, 790, [蓝色], size: 10.4pt)
  t(520, 828, [紫色])

  // ================= 第三列：Toronto =================
  draw.rect(P(940, 8), P(1400, 862), fill: cream, stroke: (paint: rgb("#b8b8a8"), thickness: 1pt))
  draw.rect(P(940, 15), P(1140, 62), fill: rgb("#b4b4b4"), stroke: st)
  t(952, 38, [菜单], size: 11pt)
  t(1260, 42, [Toronto], size: 10.4pt)
  draw.rect(P(950, 66), P(1392, 852), fill: white, stroke: st)
  t(974, 88, [Calgary], size: 9.8pt)
  t(974, 130, [KFC], size: 10.4pt)
  t(974, 178, [方块], size: 9.8pt)
  draw.line(P(950, 198), P(1392, 198), stroke: st)
  t(978, 220, [黑桃], size: 9pt)
  t(974, 266, [红桃], size: 9pt)
  t(974, 312, [梅花], size: 9pt)
  t(974, 358, [方块], size: 9.8pt)
  draw.line(P(950, 378), P(1392, 378), stroke: st)
  t(974, 410, [McDonalds], size: 10.4pt)
  t(970, 454, [Wendys], size: 9.8pt)
  t(974, 500, [KFC], size: 10.4pt)
  t(974, 546, [CarlsJr], size: 9.8pt)
  t(974, 590, [TacoTime], size: 10.4pt)
  draw.line(P(950, 610), P(1392, 610), stroke: st)
  // 高亮 Toronto
  draw.rect(P(951, 622), P(1391, 662), fill: blue, stroke: none)
  t(974, 650, [Toronto], size: 9.8pt)
  cursor(1044, 646)
  t(974, 690, [Victoria], size: 9.8pt)
  t(974, 735, [Calgary], size: 9.8pt)
  t(974, 780, [McGill], size: 9.8pt)
  t(974, 822, [Dalhousie], size: 9.8pt)
}, length: 1cm)
