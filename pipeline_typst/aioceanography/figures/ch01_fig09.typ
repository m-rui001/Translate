// =====================================================================
// 图 ch01_fig09 —— 卷积操作与零填充示意
// 原图 925×530：a 卷积核共享参数与多通道特征图卷积；b 卷积核滑动位置；
// c 零填充（蓝色外圈为 padding，绿色为原特征图）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 530
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

// 绘制 n×n 网格（起点 x0,y0，单元尺寸 s，底色 fillc，可指定若干黄色单元）
#let grid(x0, y0, n, s, fillc, stroke: 0.7pt) = {
  rect(x0, y0, x0 + n * s, y0 + n * s, fill: fillc, stroke: stroke)
  for i in range(1, n) {
    ln(((x0 + i * s, y0), (x0 + i * s, y0 + n * s)), stroke: stroke)
    ln(((x0, y0 + i * s), (x0 + n * s, y0 + i * s)), stroke: stroke)
  }
}
// 在网格中涂黄色 2×2 / 指定区域
#let paint(x0, y0, s, r0, c0, rn, cn, fillc) = {
  rect(x0 + c0 * s, y0 + r0 * s, x0 + (c0 + cn) * s, y0 + (r0 + rn) * s, fill: fillc, stroke: 0.7pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= a：卷积核共享与多通道卷积 =================
  let yel = rgb("#f5e642")
  let x = 18; let y = 130; let s = 29
  // 3×3 卷积核
  grid(x, y, 3, s, yel)
  txt(x + 1.5 * s, 258, [卷积], size: 8.5pt, weight: "bold")
  txt(x + 1.5 * s, 276, [卷积核], size: 8.5pt, weight: "bold")
  // 箭头 1
  arr((116, 164), (218, 164), stroke: 1.2pt, fill: rgb("#4a86e8"), scale: 0.6)
  txt(164, 128, [共享参数], size: 8pt)
  txt(164, 146, [按通道], size: 8pt)
  // 三个通道卷积核
  for i in range(2) {
    grid(234 + i * 12, 118 + i * 12, 3, s, yel)
  }
  grid(234, 118, 3, s, yel)
  txt(292, 258, [卷积], size: 8.5pt, weight: "bold")
  txt(292, 276, [卷积核], size: 8.5pt, weight: "bold")
  // 箭头 2
  arr((352, 164), (406, 164), stroke: 1.2pt, fill: rgb("#4a86e8"), scale: 0.6)
  txt(380, 128, [卷积], size: 8pt)
  txt(380, 146, [运算], size: 8pt)
  // 输入多通道特征图（橙/红/绿/蓝 立体堆叠）
  let fxs = 470
  rect(fxs, 92, fxs + 92, 204, fill: rgb("#e05a3a"), stroke: 0.8pt)   // 红
  rect(fxs + 20, 76, fxs + 112, 188, fill: rgb("#e8a020"), stroke: 0.8pt) // 橙
  rect(fxs + 62, 84, fxs + 112, 160, fill: rgb("#3d9c4a"), stroke: 0.8pt) // 绿
  rect(fxs + 86, 82, fxs + 116, 152, fill: rgb("#2c6fb5"), stroke: 0.8pt) // 蓝
  // 网格线示意
  for i in range(1, 5) {
    ln(((fxs + i * 20, 92), (fxs + i * 20, 204)), stroke: (paint: rgb("#a03020"), thickness: 0.5pt))
    ln(((fxs, 92 + i * 22), (fxs + 92, 92 + i * 22)), stroke: (paint: rgb("#a03020"), thickness: 0.5pt))
  }
  txt(520, 236, [输入特征图], size: 9.5pt, weight: "bold")
  // 卷积核高亮区域及指向输出单元的黄色箭头
  rect(fxs + 20, 76, fxs + 80, 136, fill: rgb("#f5e642"), stroke: 0.8pt)
  arr((fxs + 80, 100), (714, 112), stroke: 1.6pt, fill: rgb("#f0c020"), scale: 0.8)
  // 输出 4×4 特征图
  grid(732, 88, 4, 30, white)
  paint(732, 88, 30, 0, 0, 1, 1, yel)
  txt(792, 226, [4 x 4], size: 9.5pt)
  txt(792, 246, [输出特征图], size: 9.5pt, weight: "bold")
  arr((616, 164), (708, 164), stroke: 1.2pt, fill: rgb("#4a86e8"), scale: 0.6)
  txt(662, 128, [输出], size: 8.5pt, weight: "bold")
  txt(492, 292, [a], size: 11pt, weight: "bold")

  // ================= b：卷积核在特征图上的滑动 =================
  let green = rgb("#1e9e48")
  let gs = 13
  // 6 个 6×6 绿色网格（顶部 3 个 + 底部 3 个），黄色块位置不同
  let embs = (
    (36, 330, 0, 0), (140, 324, 0, 1), (320, 320, 0, 4),
    (36, 438, 4, 0), (140, 436, 4, 0), (320, 430, 4, 4),
  )
  for e in embs {
    grid(e.at(0), e.at(1), 6, gs, green, stroke: 0.5pt)
    paint(e.at(0), e.at(1), gs, e.at(2), e.at(3), 2, 2, yel)
  }
  // 省略号（横向、纵向）
  for dx in range(3) { circ(262 + dx * 12, 350, 1.6, fill: rgb("#1e9e48"), stroke: none) }
  for dx in range(3) { circ(262 + dx * 12, 462, 1.6, fill: rgb("#1e9e48"), stroke: none) }
  for dy in range(3) { circ(78, 394 + dy * 10, 1.6, fill: rgb("#1e9e48"), stroke: none) }
  for dy in range(3) { circ(366, 390 + dy * 10, 1.6, fill: rgb("#1e9e48"), stroke: none) }
  txt(240, 514, [b], size: 11pt, weight: "bold")

  // ================= c：零填充后的特征图 =================
  let blue = rgb("#a8c6e8")
  let cs = 19
  let cx0 = 520; let cy0 = 300
  grid(cx0, cy0, 9, cs, blue)
  // 中心 5×5 原特征图
  rect(cx0 + 2 * cs, cy0 + 2 * cs, cx0 + 7 * cs, cy0 + 7 * cs, fill: green, stroke: 0.7pt)
  for i in range(1, 5) {
    ln(((cx0 + 2 * cs + i * cs, cy0 + 2 * cs), (cx0 + 2 * cs + i * cs, cy0 + 7 * cs)), stroke: 0.5pt)
    ln(((cx0 + 2 * cs, cy0 + 2 * cs + i * cs), (cx0 + 7 * cs, cy0 + 2 * cs + i * cs)), stroke: 0.5pt)
  }
  // 左上 3×3 卷积核框（黄）
  rect(cx0, cy0, cx0 + 3 * cs, cy0 + 3 * cs, fill: none, stroke: (paint: rgb("#f0c020"), thickness: 1.6pt))
  txt(650, 514, [c], size: 11pt, weight: "bold")
})
