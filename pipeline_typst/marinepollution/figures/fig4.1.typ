// =====================================================================
// 图 4.1 —— 富营养化过程及其对海洋生态系统的影响
// 原图：figures/fig4.1.jpg（1007×600 px，书内中文版）
// 上半部：养分投入 → 基本影响 → 中间影响 → 结果症状 的因果链；
// 下半部：从“低”到“高”营养梯度的水体剖面（海草、叶绿素、藻华、
//         溶解氧、底栖大型藻类等变化）与五列症状描述、关键符号图例、
//         底部红色“影响因素（载荷和磁化率）”渐变箭头。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let px-w = 1007
#let px-h = 600
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1c1c1c")

// 颜色插值：在两个 RGB 之间按 t∈[0,1] 线性混合
#let mix(c1, c2, t) = {
  let a = c1.components()
  let b = c2.components()
  let f(i) = a.at(i) + (b.at(i) - a.at(i)) * t
  rgb(f(0), f(1), f(2))
}

// 居中文字
#let tc(x, y, body, sz: 7.5pt, fill: c-ink) = draw.content(P(x, y), anchor: "center",
  text(size: sz, fill: fill, body))
// 左对齐文字
#let tl(x, y, body, sz: 7.2pt, fill: c-ink) = draw.content(P(x, y), anchor: "west",
  text(size: sz, fill: fill, body))
// 多行居中文字
#let tcblock(x, y0, lines, dy: 15.5, sz: 6.4pt, fill: c-ink) = {
  for i in range(lines.len()) {
    tc(x, y0 + i * dy, lines.at(i), sz: sz, fill: fill)
  }
}

// 草叶丛（若干 V 形绿色叶片）
#let grass(x, y, h: 34, n: 5, fill: rgb("#2e9a50")) = {
  for i in range(n) {
    let dx = (i - (n - 1) / 2) * 5.5
    let hh = h * (0.75 + 0.25 * calc.rem(i * 7, 3) / 2)
    draw.line(P(x + dx, y), P(x + dx - 4, y - hh), stroke: (paint: fill, thickness: 2.2pt))
    draw.line(P(x + dx, y), P(x + dx + 4, y - hh * 0.85), stroke: (paint: fill, thickness: 2.2pt))
  }
}

// 藻团（圆形绿色斑块）
#let alga(x, y, r: 12, fill: rgb("#8fbd3f")) = {
  draw.circle(P(x, y), radius: L(r), fill: fill, stroke: none)
}

// O2 气泡（白圈 + O₂ 文字 + 可选红叉）
#let bubble(x, y, crossed: false) = {
  draw.circle(P(x, y), radius: L(18), fill: white, stroke: (paint: rgb("#3b9bd0"), thickness: 1.4pt))
  draw.content(P(x, y), anchor: "center", text(size: 6.5pt, fill: rgb("#3b9bd0"))[$"O"_2$])
  if crossed {
    draw.line(P(x - 15, y - 15), P(x + 15, y + 15), stroke: (paint: rgb("#d0342c"), thickness: 2.4pt))
    draw.line(P(x - 15, y + 15), P(x + 15, y - 15), stroke: (paint: rgb("#d0342c"), thickness: 2.4pt))
  }
}

// 圆形图例图标底色
#let iconbg(cy) = draw.circle(P(833, cy), radius: L(17), fill: rgb("#1f7fc0"), stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ==================== 上半部：因果链 ====================
  // 列标题
  tc(112, 18, [养分投入], sz: 9pt)
  tc(112, 42, [及加工], sz: 9pt)
  tc(325, 18, [基本的], sz: 9pt)
  tc(325, 42, [影响], sz: 9pt)
  tc(578, 18, [影响], sz: 9pt)
  tc(880, 18, [结果], sz: 9pt)
  tc(880, 42, [症状], sz: 9pt)
  // 四个文字块
  tc(80, 106, [增加], sz: 8.5pt)
  tc(80, 134, [南德普], sz: 8.5pt)
  tc(80, 162, [浓度], sz: 8.5pt)
  tc(330, 105, [高藻类产量], sz: 8.5pt)
  tc(330, 133, [水体失去透明度], sz: 8.5pt)
  tc(330, 161, [大型藻类问题], sz: 8.5pt)
  tc(603, 105, [丢失 SAV], sz: 8.5pt)
  tc(603, 133, [低溶解氧], sz: 8.5pt)
  tc(603, 161, [滋扰/有毒花朵], sz: 8.5pt)
  tc(893, 93, [鱼类死亡], sz: 8.5pt)
  tc(893, 121, [栖息地表失], sz: 8.5pt)
  tc(893, 149, [人类健康风险], sz: 8.5pt)
  tc(893, 177, [旅游损失], sz: 8.5pt)
  tc(893, 205, [封闭渔场], sz: 8.5pt)
  // 三个粗黑箭头
  for ax in (156, 444, 703) {
    draw.line(P(ax, 125), P(ax + 48, 125), stroke: (paint: c-ink, thickness: 9pt))
    draw.line(P(ax + 45, 111), P(ax + 77, 125), P(ax + 45, 139), close: true, fill: c-ink, stroke: none)
  }

  // ==================== 下半部：梯度剖面 ====================
  // 面板范围 x 67..802，水层 y 290..445，沉积层 y 445..530
  // 顶部波浪边界
  let x0 = 67
  let x1 = 802
  let ytop = 290
  let ymid = 445
  let ybot = 530
  // 水层：分段渐变（左蓝 → 右黄绿）
  let nseg = 40
  for i in range(nseg) {
    let xa = x0 + (x1 - x0) * i / nseg
    let xb = x0 + (x1 - x0) * (i + 1) / nseg
    let c = mix(rgb("#8fb9d0"), rgb("#b3c07a"), i / (nseg - 1))
    draw.rect(P(xa, ytop), P(xb, ymid), fill: c, stroke: none)
  }
  // 沉积层：分段渐变（左浅棕 → 右深棕）
  for i in range(nseg) {
    let xa = x0 + (x1 - x0) * i / nseg
    let xb = x0 + (x1 - x0) * (i + 1) / nseg
    let c = mix(rgb("#e0c8b0"), rgb("#a98f76"), i / (nseg - 1))
    draw.rect(P(xa, ymid), P(xb, ybot), fill: c, stroke: none)
  }
  // 水面波浪线（浅紫蓝）
  let wv = ()
  for i in range(0, 180) {
    let x = x0 + (x1 - x0) * i / 179
    wv.push(P(x, ytop + 4 * calc.sin((x - x0) * 2 * calc.pi / 26)))
  }
  draw.line(..wv, stroke: (paint: rgb("#6f8fb5"), thickness: 1.4pt))

  // 水体中的悬浮颗粒：棕色点（越多越靠右）
  let brown = rgb("#7d5a3a")
  let particles = (
    (300, 322), (318, 310), (338, 326), (352, 312), (368, 320), (290, 334),
    (402, 316), (418, 305), (432, 324), (448, 314), (470, 304), (486, 320),
    (505, 312), (525, 300), (545, 316), (565, 306), (580, 326), (600, 308),
    (615, 294), (640, 302), (655, 288), (675, 300), (690, 312), (705, 296),
    (730, 304), (745, 318), (760, 292), (775, 306), (588, 318), (632, 314),
  )
  for pt in particles {
    draw.circle(P(pt.at(0), pt.at(1)), radius: L(2.6), fill: brown, stroke: none)
  }
  // 高营养端聚集的绿色藻点
  let gdot = rgb("#8fbf2f")
  for i in range(26) {
    let x = 628 + calc.rem(i * 37, 145)
    let y = 292 + calc.rem(i * 23, 34)
    draw.circle(P(x, y), radius: L(2.4), fill: gdot, stroke: none)
  }

  // 底栖植物：左侧茂密高草，向右逐渐稀疏变矮
  for i in range(0, 16) {
    grass(92 + i * 24, ymid + 7, h: 46 + 12 * calc.rem(i * 5, 3) / 2, n: 4)
  }
  for i in range(0, 6) {
    grass(470 + i * 27, ymid + 7, h: 36, n: 4)
  }
  for i in range(0, 3) {
    grass(660 + i * 30, ymid + 7, h: 42, n: 3)
  }
  // 大型藻团伙（中右段）
  for pt in ((512, 428, 11), (536, 420, 13), (556, 430, 10), (592, 418, 12), (625, 428, 10), (745, 430, 10), (768, 422, 11)) {
    alga(pt.at(0), pt.at(1), r: pt.at(2))
  }
  // 中段更多散生小藻
  for i in range(16) {
    alga(470 + i * 19, ymid + 4 + calc.rem(i, 3) * 4, r: 5.5, fill: rgb("#79ad45"))
  }

  // O2 气泡（前两个正常，后两个打红叉）
  bubble(146, 350)
  bubble(290, 350)
  bubble(500, 350, crossed: true)
  bubble(722, 350, crossed: true)

  // 尺度标签
  tc(35, 265, [影响], sz: 7.6pt)
  tc(130, 265, [没问题/低], sz: 7.6pt)
  tc(287, 265, [中等低], sz: 7.6pt)
  tc(424, 265, [缓和], sz: 7.6pt)
  tc(560, 265, [中等高], sz: 7.6pt)
  tc(716, 265, [高], sz: 7.6pt)

  // 沉积物中的五列症状文字
  tcblock(130, 468, ([症状很少], [发生超过], [最低水平]), sz: 6.2pt)
  tcblock(289, 464, ([出现症状], [偶尔和/或], [过小到], [中等面积。]), sz: 6.2pt)
  tcblock(430, 464, ([出现症状], [不太规律], [和/或奥罗维拉], [中等面积。]), sz: 6.2pt)
  tcblock(572, 464, ([出现症状], [不太定期和/或], [超中到], [面积广阔。]), sz: 6.2pt)
  tcblock(718, 464, ([出现症状], [和/或定期或], [持续地和/或过度], [外延区域]), sz: 6.2pt)

  // 左下竖排标签
  draw.content(P(14, 415), anchor: "center",
    text(size: 6.2pt, rotate(-90deg, reflow: true)[富营养化症状]))

  // ==================== 右侧关键符号 ====================
  tc(864, 264, [关键符号：], sz: 8pt)
  // 1) 水生植物：蓝底 + 沙底 + 草叶
  iconbg(302)
  draw.line(..(0, 1, 2, 3, 4).map(i => {
    let a = 180deg + 180deg * i / 4
    P(833 + 17 * calc.cos(a), 302 - 17 * calc.sin(a))
  }), stroke: none)
  // 圆内上半为水、下半为沙（用裁剪近似：半圆沙面 + 草）
  draw.line(P(817, 304), P(822, 306), P(833, 308), P(844, 306), P(849, 304),
    stroke: (paint: rgb("#d9c39a"), thickness: 9pt))
  for dx in (-6, -2, 3, 7) {
    draw.line(P(833 + dx, 303), P(833 + dx - 2, 291), stroke: (paint: rgb("#3aa05a"), thickness: 2.0pt))
    draw.line(P(833 + dx, 303), P(833 + dx + 3, 292), stroke: (paint: rgb("#3aa05a"), thickness: 2.0pt))
  }
  tl(882, 291, [濯], sz: 7.5pt)
  tl(882, 313, [水生植物], sz: 7.5pt)
  // 2) 叶绿素：蓝底 + 绿色小点
  iconbg(353)
  for i in range(15) {
    let a = i * 137deg
    let r = 3 + 11 * calc.rem(i * 5, 7) / 6
    draw.circle(P(833 + r * calc.cos(a), 353 + r * calc.sin(a)), radius: L(1.8), fill: rgb("#8fd06a"), stroke: none)
  }
  tl(882, 353, [叶绿素], sz: 7.5pt)
  // 3) 滋扰/有毒开花：蓝底 + 棕色点
  iconbg(407)
  for i in range(11) {
    let a = i * 137deg
    let r = 4 + 10 * calc.rem(i * 3, 5) / 4
    draw.circle(P(833 + r * calc.cos(a), 407 + r * calc.sin(a)), radius: L(2.2), fill: rgb("#9a5a2c"), stroke: none)
  }
  tl(882, 394, [滋扰/有毒], sz: 7.2pt)
  tl(882, 416, [开花], sz: 7.5pt)
  // 4) 大型藻类：蓝底 + 绿色藻团
  iconbg(461)
  for (dx, dy, r) in ((0, 0, 7), (-7, -4, 5), (7, -5, 5), (-5, 6, 5), (6, 6, 5)) {
    draw.circle(P(833 + dx, 461 + dy), radius: L(r), fill: rgb("#8bbf3c"), stroke: none)
  }
  tl(882, 461, [大型藻类], sz: 7.5pt)
  // 5) 溶解氧：蓝底 + 白色 O2 圆
  iconbg(508)
  draw.circle(P(833, 508), radius: L(9), fill: white, stroke: none)
  draw.content(P(833, 508), anchor: "center", text(size: 5.2pt, fill: rgb("#1f7fc0"))[$"O"_2$])
  tl(882, 508, [溶解氧], sz: 7.5pt)

  // ==================== 底部渐变箭头 ====================
  let nst = 36
  for i in range(nst) {
    let xa = 72 + (742 - 72) * i / nst
    let xb = 72 + (742 - 72) * (i + 1) / nst
    let c = mix(rgb("#f6e2e2"), rgb("#b94745"), i / (nst - 1))
    draw.rect(P(xa, 556), P(xb, 584), fill: c, stroke: none)
  }
  draw.line(P(742, 538), P(814, 570), P(742, 598), close: true, fill: rgb("#b94745"), stroke: none)
  tc(648, 561, [影响因素], sz: 7.2pt, fill: white)
  tc(648, 577, [(载荷和磁化率)], sz: 6.4pt, fill: white)
})
