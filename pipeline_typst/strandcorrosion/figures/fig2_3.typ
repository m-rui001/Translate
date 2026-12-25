// =====================================================================
// 图 2.3 —— 锈蚀钢绞线表面形貌（a 0 天；b 第 7 天；c 第 14 天；d 第 30 天）
// 原图：figures/img/fig2_3.png（1550×388 px）
// 说明：四张照片为 2×2 排布的钢绞线表面近摄；以水平方向的多股钢丝
// 棱线、金属高光与锈层色带示意近似：a 未锈蚀（灰褐金属色）、b 初期
// 橙褐锈斑、c 中期深褐黑锈层、d 后期黑褐致密锈层并带银白反光。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1550
#let H = 388
#let u = 15.0 / W
#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 一幅钢绞线表面条带照片：x0..x1、y0..y1；tone 为锈蚀阶段（0–3）
// seed 用于确定性布置斑驳纹理（不依赖随机数）
#let strand-photo(x0, y0, x1, y1, tone, seed) = {
  let w = x1 - x0
  let h = y1 - y0
  // 底色随锈蚀阶段变化
  let base = (rgb("#b3a78f"), rgb("#8a5a2c"), rgb("#3d2c22"), rgb("#2a2420")).at(tone)
  let dark = (rgb("#8d826b"), rgb("#5a3416"), rgb("#231a16"), rgb("#161312")).at(tone)
  let hi = (rgb("#d8d2c2"), rgb("#d2b98e"), rgb("#cfc4b4"), rgb("#c8c2b8")).at(tone)
  draw.rect(P(x0, y0), P(x1, y1), fill: base, stroke: none)
  // 七股钢丝的起伏棱线：每隔约 h/7 画一条明暗带
  let wire = h / 7.0
  for k in range(0, 7) {
    let yy = y0 + k * wire + wire * 0.55
    // 钢丝暗部
    draw.line(P(x0, yy - wire * 0.18), P(x1, yy - wire * 0.10), stroke: wire * 0.34 * u * 1cm + dark.transparentize(25%))
    // 受光高光
    draw.line(P(x0, yy + wire * 0.10), P(x1, yy + wire * 0.16), stroke: (if tone == 0 { 1.4pt } else { 1.0pt }) + hi.transparentize(if tone == 0 { 45% } else { 30% }))
  }
  // 斜向扭转纹理（钢绞线捻制方向）
  for i in range(0, 26) {
    let xx = x0 + (i * w / 26 + (calc.rem(seed * 17 + i * 7, 13)) * 2)
    draw.line(P(xx, y0), P(xx + 18, y1), stroke: 0.5pt + dark.transparentize(70%))
  }
  // 锈斑/亮点（确定性伪随机分布）
  for i in range(0, 60) {
    let rx = x0 + calc.rem(i * 53 + seed * 31, int(w - 8)) + 4
    let ry = y0 + calc.rem(i * 29 + seed * 13, int(h - 6)) + 3
    let r = 1.2 + calc.rem(i * 7 + seed, 5) * 0.7
    if tone == 0 {
      if calc.even(i) { draw.circle(P(rx, ry), radius: r * u, fill: rgb("#8a7d62").transparentize(60%), stroke: none) }
    } else if tone == 1 {
      if calc.even(i) { draw.circle(P(rx, ry), radius: r * u, fill: rgb("#c07a28").transparentize(35%), stroke: none) }
      else { draw.circle(P(rx, ry), radius: r * 0.7 * u, fill: rgb("#e6d8b8").transparentize(45%), stroke: none) }
    } else if tone == 2 {
      if calc.even(i) { draw.circle(P(rx, ry), radius: r * u, fill: rgb("#d8d0c0").transparentize(25%), stroke: none) }
      else { draw.circle(P(rx, ry), radius: r * 1.1 * u, fill: rgb("#120e0c").transparentize(35%), stroke: none) }
    } else {
      if calc.even(i) { draw.circle(P(rx, ry), radius: r * 0.8 * u, fill: rgb("#dcd8d0").transparentize(35%), stroke: none) }
      else { draw.circle(P(rx, ry), radius: r * u, fill: rgb("#3a2a20").transparentize(45%), stroke: none) }
    }
  }
  // 阶段 c 顶部较厚的白锈/氧化壳
  if tone == 2 {
    draw.line(P(x0, y0), P(x1, y0), P(x1, y0 + 22), P(x0, y0 + 26), close: true, fill: rgb("#d6cfc2").transparentize(25%), stroke: none)
    for i in range(0, 40) {
      let rx = x0 + calc.rem(i * 37, int(w - 6)) + 3
      draw.circle(P(rx, y0 + 10 + calc.rem(i * 11, 12)), radius: 1.6 * u, fill: rgb("#f0ece4").transparentize(20%), stroke: none)
    }
  }
  // 阶段 d 的斜向银白高光带
  if tone == 3 {
    draw.line(P(x0 + w * 0.35, y0 + h * 0.52), P(x0 + w * 0.78, y0 + h * 0.30), stroke: 5pt + rgb("#d8d4cc").transparentize(30%))
    draw.line(P(x0 + w * 0.5, y0 + h * 0.62), P(x0 + w * 0.9, y0 + h * 0.46), stroke: 3pt + rgb("#c0bab0").transparentize(40%))
  }
  // 暗角 \u4e0e边框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.4pt + rgb("#8a8274"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四幅照片（2×2）
  strand-photo(28, 34, 762, 140, 0, 1)
  strand-photo(790, 34, 1524, 140, 1, 2)
  strand-photo(28, 176, 762, 296, 2, 3)
  strand-photo(790, 176, 1524, 296, 3, 4)

  // 子图标签
  for (x, y, s) in ((395, 164, [a]), (1157, 164, [b]), (395, 330, [c]), (1157, 330, [d])) {
    draw.content(P(x, y), anchor: "center", text(font: "Times New Roman", size: 16pt, fill: rgb("#1c1c1c"))[(#s)])
  }
})
