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

#set page(width: 16.75cm, height: 10.12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")

#let c-box = rgb("#d9d9d9")
#let c-orange = rgb("#e08a2e")
#let c-blue = rgb("#3f6fb5")
#let c-cloud = rgb("#7a9fd0")

// 橙色粗箭头（向右）
#let arrow_r(x0, x1, y, h, col) = {
  let xm = x1 - 26
  pl(((x0, y - h), (xm, y - h), (xm, y - h * 1.8), (x1, y), (xm, y + h * 1.8), (xm, y + h), (x0, y + h)), fill: col, stroke: st(rgb("#4a4a4a"), 0.8pt), close: true)
}
// 加号
#let plus(x, y, s, col) = {
  draw.line(P(x - s, y), P(x + s, y), stroke: st(col, 7pt))
  draw.line(P(x, y - s), P(x, y + s), stroke: st(col, 7pt))
  // 白色内芯（描边效果）
  draw.line(P(x - s + 2, y), P(x + s - 2, y), stroke: st(white, 2.4pt))
  draw.line(P(x, y - s + 2), P(x, y + s - 2), stroke: st(white, 2.4pt))
}
// 减号（蓝色小条）
#let minus(x, y, w) = {
  rect(x - w, y - 7, x + w, y + 7, fill: c-blue, stroke: st(rgb("#1a3a6a"), 1.2pt), radius: 2pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) ============
  txt(210, 22, [(a)], size: 18pt)
  rect(385, 26, 780, 298, fill: c-box, stroke: st(ink, 2.0pt))
  // In / Out 箭头
  arrow_r(290, 392, 160, 20, c-orange)
  arrow_r(705, 850, 160, 20, c-blue)
  txt(320, 140, [在], size: 15pt)
  txt(775, 112, [输出], size: 15pt)
  // Production / Destruction
  txt(415, 255, [产生], size: 17pt)
  plus(492, 210, 22, c-orange)
  txt(610, 76, [破坏], size: 17pt)
  minus(612, 112, 28)

  // ============ (b) ============
  txt(210, 330, [(b)], size: 18pt)
  rect(247, 348, 922, 720, fill: c-box, stroke: st(ink, 2.0pt))
  // 左侧文字
  txt(285, 390, [陆地蒸发], size: 15pt)
  txt(285, 420, [与水体], size: 15pt)
  txt(285, 450, [增加水汽], size: 15pt)
  txt(285, 480, [箱内含量], size: 15pt)
  txt(285, 510, [（“产生”）], size: 15pt)
  // 右侧云 + 雨
  for (dx, dy, r) in ((0, 0, 40), (-45, 8, 30), (45, 8, 32), (-20, -25, 28), (25, -22, 26)) {
    circle(682 + dx, 420 + dy, r, fill: c-cloud, stroke: st(rgb("#3a5a8a"), 0.8pt))
  }
  for i in range(6) {
    let x = 600 + i * 32
    for k in range(4) {
      let y = 470 + k * 22
      draw.line(P(x, y), P(x + 14, y + 18), stroke: st(rgb("#3f6fb5"), 1.4pt))
    }
  }
  minus(830, 468, 22)
  txt(650, 560, [云的形成], size: 15pt)
  txt(650, 590, [与降水], size: 15pt)
  txt(650, 620, [减少水汽], size: 15pt)
  txt(650, 650, [箱内含量], size: 15pt)
  txt(650, 680, [（“破坏”）], size: 15pt)
  // 左产生（+ 与蒸发箭头）
  plus(320, 640, 22, c-orange)
  for i in range(4) {
    let x = 390 + i * 22
    draw.line(P(x, 695), P(x, 640), stroke: st(c-orange, 2.4pt), mark: (end: "stealth", scale: 0.7, fill: c-orange))
  }
  // 左输入箭头与文字
  arrow_r(100, 238, 592, 18, c-orange)
  txt(0, 490, [风带来水汽], size: 15pt, anchor: "west")
  txt(0, 520, [水汽进入箱内], size: 15pt, anchor: "west")
  // 右输出箭头与文字
  arrow_r(932, 1072, 592, 18, c-blue)
  txt(945, 490, [风推动水体], size: 15pt, anchor: "west")
  txt(945, 520, [水汽离开箱内], size: 15pt, anchor: "west")

  // 底部公式
  txt(590, 765, [变化 =（产生 − 破坏）+（输入 − 输出）], size: 16pt)
})
