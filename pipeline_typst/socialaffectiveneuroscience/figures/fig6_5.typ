// =====================================================================
// 图 6.5 —— 呈现痛苦婴儿表情后，按观看者组别在 OL/OR 记录的 ERP
// 原图：fig6_5.png（597×371 px）
// 左 OL、右 OR 两个波形面板；四组曲线：mothers（红）、fathers（绿）、
// women（黄）、men（蓝）；右上为婴儿痛苦表情照片（灰阶矢量示意）；
// 下方为组别图例、时间轴（0–800 ms）与 -3 μV 标尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 597
#let PH = 371
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 7.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-mother = rgb("#c00000")
#let c-father = rgb("#1e8a3a")
#let c-women = rgb("#ead91e")
#let c-men = rgb("#2040a8")

// 基准 ERP 波形（相对面板左端 x 与基线 y 的偏移，正值为向下）
#let base = ((0,8),(10,2),(18,8),(26,22),(32,50),(37,88),(42,55),(47,24),(52,46),(58,62),
  (64,42),(72,18),(82,12),(92,30),(102,58),(112,75),(124,70),(136,58),(148,50),(160,42),
  (172,34),(184,26),(196,16),(208,6),(220,-6),(230,-16))

// 画一条波形
#let wave(ox, oy, amp, col, yshift: 0) = {
  let pts = ()
  for (dx, dy) in base {
    // 末段整体上抬，表现基线恢复后正向偏移
    let endshift = if dx > 190 { -(dx - 190) * 0.28 } else { 0 }
    pts.push(P(ox + dx, oy + dy * amp + yshift + endshift))
  }
  draw.catmull(..pts, stroke: (paint: col, thickness: 1.5pt))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(230, 16), text(size: 10pt, weight: "bold", style: "italic")[对痛苦婴儿的 ERP], anchor: "center")

  // ---------- 基线、面板标签 ----------
  draw.line(P(35, 115), P(285, 115), stroke: (paint: black, thickness: 1pt))
  draw.line(P(300, 115), P(550, 115), stroke: (paint: black, thickness: 1pt))
  draw.content(P(20, 80), text(size: 10pt, weight: "bold")[枕左], anchor: "center")
  draw.content(P(290, 80), text(size: 10pt, weight: "bold")[枕右], anchor: "center")

  // ---------- 左面板 OL ----------
  wave(45, 120, 1.12, c-mother, yshift: 6)
  wave(45, 120, 0.92, c-father, yshift: 2)
  wave(45, 120, 0.82, c-women, yshift: 0)
  wave(45, 120, 1.00, c-men, yshift: 4)

  // ---------- 右面板 OR ----------
  wave(310, 120, 1.10, c-mother, yshift: 4)
  wave(310, 120, 0.90, c-father, yshift: 0)
  wave(310, 120, 0.84, c-women, yshift: 0)
  wave(310, 120, 1.02, c-men, yshift: 2)

  // ---------- 右上：痛苦婴儿照片（灰阶矢量示意） ----------
  draw.rect(P(498, 2), P(595, 145), fill: rgb("#1a1a1a"), stroke: none)
  draw.line(P(545, 12), P(575, 22), P(592, 55), P(592, 100), P(575, 135), P(545, 150), P(510, 145),
    P(495, 112), P(492, 65), P(505, 25), close: true, fill: rgb("#cfcfcf"), stroke: none)
  draw.line(P(505, 32), P(540, 18), P(575, 30), P(586, 55), stroke: (paint: rgb("#8a8a8a"), thickness: 3pt))
  // 紧闭的眼与皱眉
  draw.line(P(510, 68), P(528, 75), stroke: (paint: rgb("#2a2a2a"), thickness: 2.6pt))
  draw.line(P(558, 75), P(578, 68), stroke: (paint: rgb("#2a2a2a"), thickness: 2.6pt))
  // 号哭的嘴
  draw.circle(P(544, 108), radius: (15 * u, 12 * u), fill: rgb("#3a2222"), stroke: (paint: rgb("#6a4a4a"), thickness: 1.4pt))

  // ---------- 图例 ----------
  let leg(y, col, name) = {
    draw.line(P(10, y), P(60, y), stroke: (paint: col, thickness: 2pt))
    draw.content(P(70, y), text(size: 9pt)[#name], anchor: "west")
  }
  leg(285, c-mother, [母亲])
  leg(308, c-father, [父亲])
  leg(331, c-women, [女性])
  leg(354, c-men, [男性])

  // ---------- 时间轴与标尺 ----------
  draw.line(P(275, 335), P(475, 335), stroke: (paint: black, thickness: 1pt))
  for (x, t) in ((282, "0"), (330, "200"), (378, "400"), (426, "600"), (470, "800")) {
    draw.line(P(x, 329), P(x, 341), stroke: (paint: black, thickness: 1pt))
    draw.content(P(x, 350), text(size: 7.4pt)[#t], anchor: "center")
  }
  draw.content(P(495, 350), text(size: 7.4pt)[女士], anchor: "center")
  // -3 uV 标尺
  draw.line(P(490, 300), P(490, 332), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(485, 300), P(495, 300), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(485, 332), P(495, 332), stroke: (paint: black, thickness: 1.2pt))
  draw.content(P(500, 315), text(size: 7.4pt)[-3uV], anchor: "west")
})
