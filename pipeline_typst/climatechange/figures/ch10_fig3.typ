// =====================================================================
// 图 10-3 —— 箱式模型：输入—输出与产生—消亡守恒
// 原图：figures/ch10_fig3.png（1181×790）
// (a) 一般箱式模型：流入（橙）、流出（蓝）、产生（+）、消亡（−）；
// (b) 水汽箱实例：风输入/输出水汽，蒸发产生、成云降水消亡。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1181
#let H = 790
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 15.0cm, height: 790 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-box = rgb("#d9d9d9")
#let c-orange = rgb("#e08a2e")
#let c-blue = rgb("#3f6fb5")
#let c-cloud = rgb("#7a9fd0")

// 右向粗箭头（外框描边）
#let arrow_r(x0, x1, y, h, col) = {
  let xm = x1 - 26
  pl(((x0, y - h), (xm, y - h), (xm, y - h * 1.8), (x1, y), (xm, y + h * 1.8), (xm, y + h), (x0, y + h)), fill: col, stroke: st(rgb("#4a4a4a"), 0.8pt), close: true)
}
// 加号
#let plus(x, y, s, col) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: st(col, 4.2pt))
  draw.line(P(x, y - s), P(x, y + s), stroke: st(col, 4.2pt))
  draw.line(P(x - s + 2, y), P(x + s - 2, y), stroke: st(white, 1.4pt))
  draw.line(P(x, y - s + 2), P(x, y + s - 2), stroke: st(white, 1.4pt))
}
// 减号（蓝色小条）
#let minus(x, y, w) = {
  rect(x - w, y - 6, x + w, y + 6, fill: c-blue, stroke: st(rgb("#1a3a6a"), 1.0pt), radius: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 一般箱式模型 ============
  txt(205, 24, [(a)], size: 12pt)
  rect(385, 26, 780, 298, fill: c-box, stroke: st(ink, 2.0pt))
  // 输入 / 输出箭头及标签
  arrow_r(290, 392, 160, 18, c-orange)
  arrow_r(705, 860, 160, 18, c-blue)
  txt(320, 128, [输入], size: 10.5pt)
  txt(780, 128, [输出], size: 10.5pt)
  // 产生 / 破坏
  plus(490, 190, 18, c-orange)
  txt(455, 255, [产生], size: 12pt)
  txt(615, 74, [破坏], size: 12pt)
  minus(615, 110, 24)

  // ============ (b) 水汽箱实例 ============
  txt(205, 332, [(b)], size: 12pt)
  rect(247, 348, 940, 720, fill: c-box, stroke: st(ink, 2.0pt))

  // 左侧箱内：陆地与水体蒸发
  txt(385, 388, [陆地与水体蒸发], size: 9.5pt)
  txt(385, 415, [使箱内], size: 9.5pt)
  txt(385, 442, [水汽含量增加], size: 9.5pt)
  txt(385, 469, [（“产生”）], size: 9.5pt)

  // 右侧箱内上方：云 + 雨
  for (dx, dy, r) in ((0, 0, 34), (-40, 7, 26), (40, 7, 28), (-18, -22, 24), (22, -19, 23)) {
    circle(680 + dx, 408 + dy, r, fill: c-cloud, stroke: st(rgb("#3a5a8a"), 0.8pt))
  }
  for i in range(6) {
    let x = 605 + i * 30
    for k in range(3) {
      let y = 460 + k * 18
      draw.line(P(x, y), P(x + 12, y + 14), stroke: st(rgb("#3f6fb5"), 1.2pt))
    }
  }
  minus(835, 455, 22)

  // 右侧箱内下方：云的形成与降水
  txt(690, 566, [云的形成与降水], size: 9.5pt)
  txt(690, 593, [减少箱内], size: 9.5pt)
  txt(690, 620, [水汽含量], size: 9.5pt)
  txt(690, 647, [（“破坏”）], size: 9.5pt)

  // 左下：产生（+ 与蒸发箭头）
  plus(320, 640, 18, c-orange)
  for i in range(4) {
    let x = 390 + i * 22
    draw.line(P(x, 700), P(x, 636), stroke: st(c-orange, 2.2pt), mark: (end: "stealth", scale: 0.65, fill: c-orange))
  }

  // 左外侧：输入文字与箭头
  txt(115, 512, [风带来水汽], size: 10pt)
  txt(115, 540, [进入箱内], size: 10pt)
  arrow_r(85, 245, 600, 17, c-orange)

  // 右外侧：输出文字与箭头
  txt(1035, 512, [风推动水汽], size: 10pt)
  txt(1035, 540, [离开箱内], size: 10pt)
  arrow_r(942, 1100, 600, 17, c-blue)

  // 底部公式
  txt(590, 765, [变化 =（产生 − 破坏）+（输入 − 输出）], size: 11.5pt)
})
