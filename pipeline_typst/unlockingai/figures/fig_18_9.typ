// =====================================================================
// 图 18.9  用于图像块分割的 3D 编码器—解码器网络（U-Net / V-Net 变体）
// 原图：fig_18_9.png（972×631 px）。重新排布为清晰的编码—瓶颈—解码结构：
// 青绿色竖条 = 3D 特征块；橙 = 3×3×3 卷积+ReLU；绿 = 1×1×1 卷积；
// 红 = 2×2×2 最大池化；蓝 = 2×2×2 上卷积；黑 = 复制并裁剪。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 972
#let H = 740
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#let teal = rgb("#17a08a")
#let orange = rgb("#f08a24")
#let green = rgb("#8fc78a")
#let red = rgb("#d02020")
#let blue = rgb("#3a5ad0")
#let ink = rgb("#111111")

#let feat(x, yb, w, h, ch) = {
  draw.rect(P(x, yb - h), P(x + w, yb), fill: teal, stroke: none)
  draw.content(P(x + w / 2, yb - h - 11), text(size: 7.5pt)[#ch], anchor: "center")
}
#let spatial(x, y, t) = draw.content(P(x, y), text(size: 7pt)[#rotate(-90deg)[#t]], anchor: "center")
#let arw(pts, col, t: 2.4pt, sc: 0.6) = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp, stroke: t + col, mark: (end: ">", fill: col, scale: sc))
}

#canvas({
  draw.rect(P(0, 0), P(972, 740), fill: white, stroke: none)

  // 输入标题
  draw.content(P(55, 288), text(size: 10pt)[输入], anchor: "center")
  draw.content(P(55, 312), text(size: 10pt)[图像块], anchor: "center")

  // ===== 编码路径 =====
  // 第 1 级：128³
  spatial(94, 285, [$128^3$])
  feat(116, 340, 28, 110, [1]); feat(166, 340, 28, 110, [32]); feat(216, 340, 28, 110, [32])
  arw(((146, 300), (164, 300)), orange); arw(((196, 300), (214, 300)), orange)
  // 第 2 级：64³
  spatial(266, 428, [$64^3$])
  feat(290, 470, 26, 85, [64]); feat(338, 470, 26, 85, [64]); feat(386, 470, 26, 85, [64])
  arw(((318, 435), (336, 435)), orange); arw(((366, 435), (384, 435)), orange)
  // 第 3 级：32³
  spatial(421, 555, [$32^3$])
  feat(445, 590, 24, 70, [128]); feat(491, 590, 24, 70, [128]); feat(537, 590, 24, 70, [128])
  arw(((471, 555), (489, 555)), orange); arw(((517, 555), (535, 555)), orange)
  // 瓶颈：256
  feat(592, 665, 28, 36, [256])
  draw.rect(P(586, 608), P(626, 630), fill: white, stroke: none)
  draw.content(P(606, 680), text(size: 7.5pt)[256], anchor: "center")
  // 瓶颈通道标签置于条下方，避开复制箭头

  // 红色最大池化
  arw(((246, 352), (246, 378), (282, 378), (282, 398)), red, t: 2.2pt, sc: 0.5)
  arw(((414, 482), (414, 508), (442, 508), (442, 532)), red, t: 2.2pt, sc: 0.5)
  arw(((563, 602), (563, 630), (598, 630), (598, 642)), red, t: 2.2pt, sc: 0.5)

  // ===== 解码路径（自下而上）=====
  // 第 3 级解码：32³
  spatial(694, 572, [$32^3$])
  feat(710, 590, 24, 60, [384]); feat(756, 590, 24, 60, [128]); feat(802, 590, 24, 60, [128])
  arw(((736, 560), (754, 560)), orange); arw(((782, 560), (800, 560)), orange)
  // 第 2 级解码：64³
  spatial(644, 435, [$64^3$])
  feat(660, 450, 26, 60, [192]); feat(706, 450, 26, 60, [64]); feat(752, 450, 26, 60, [64])
  arw(((688, 420), (704, 420)), orange); arw(((734, 420), (750, 420)), orange)
  // 第 1 级解码：128³
  spatial(614, 240, [$128^3$])
  feat(630, 260, 28, 65, [96]); feat(686, 260, 28, 65, [32]); feat(742, 260, 28, 65, [32]); feat(798, 260, 28, 65, [2])
  arw(((660, 228), (684, 228)), orange); arw(((716, 228), (740, 228)), orange)
  // 绿色 1×1×1 卷积 → 输出
  arw(((826, 225), (856, 225)), green, t: 2.4pt, sc: 0.6)
  draw.content(P(914, 212), text(size: 10pt)[分割掩码], anchor: "center")
  draw.content(P(914, 236), text(size: 10pt)[输出], anchor: "center")

  // 橙色卷积：瓶颈
  arw(((620, 646), (640, 646)), orange)
  // 蓝色上卷积
  arw(((640, 646), (682, 646), (682, 594)), blue, t: 2.2pt, sc: 0.5)
  arw(((842, 560), (842, 420), (780, 420)), blue, t: 2.2pt, sc: 0.5)
  arw(((842, 340), (842, 286), (818, 286), (818, 268)), blue, t: 2.2pt, sc: 0.5)

  // 黑色复制并裁剪箭头（与对应层级特征块中部对齐）
  arw(((250, 250), (620, 205)), black, t: 2.6pt, sc: 0.65)
  arw(((416, 430), (650, 400)), black, t: 2.6pt, sc: 0.65)
  arw(((567, 555), (700, 535)), black, t: 2.6pt, sc: 0.65)

  // ===== 图例 =====
  draw.content(P(60, 500), text(size: 9pt, weight: "bold")[图例], anchor: "west")
  let ly = (530, 558, 586, 614, 642)
  arw(((58, ly.at(0)), (94, ly.at(0))), black, t: 2.4pt, sc: 0.6)
  draw.content(P(106, ly.at(0)), text(size: 8pt)[复制并裁剪], anchor: "west")
  arw(((58, ly.at(1)), (94, ly.at(1))), orange, t: 2.4pt, sc: 0.6)
  draw.content(P(106, ly.at(1)), text(size: 8pt)[3×3×3 卷积 + ReLU], anchor: "west")
  arw(((58, ly.at(2)), (94, ly.at(2))), green, t: 2.4pt, sc: 0.6)
  draw.content(P(106, ly.at(2)), text(size: 8pt)[1×1×1 卷积], anchor: "west")
  arw(((74, ly.at(3) - 10), (74, ly.at(3) + 6)), red, t: 2.2pt, sc: 0.5)
  draw.content(P(106, ly.at(3)), text(size: 8pt)[2×2×2 最大池化], anchor: "west")
  arw(((74, ly.at(4) + 10), (74, ly.at(4) - 6)), blue, t: 2.2pt, sc: 0.5)
  draw.content(P(106, ly.at(4)), text(size: 8pt)[2×2×2 上卷积], anchor: "west")
})
