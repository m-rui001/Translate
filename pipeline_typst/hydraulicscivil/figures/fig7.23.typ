// =====================================================================
// 图 7.23 —— 倒置奶瓶浸入水槽：瓶内液面与吸管中液面（h、h₁、h_WL in straw）
// 原图：figures/fig7.23.png（590×715）
// 左：悬空倒置瓶；右：置于水槽中的倒置瓶与插入吸管。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 590
#let H = 715
#let k = kit(W, H, wcm: 9.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 9.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#1f77b4")
#let red = rgb("#e81010")
#let wfill = rgb("#bfe0f2")

#let wtri(x, y) = {
  draw.line(P(x - 10, y - 8), P(x + 10, y - 8), P(x, y + 3), close: true,
    fill: none, stroke: st(blue, 2.0pt))
  draw.line(P(x - 7, y + 5), P(x + 7, y + 5), stroke: st(blue, 1.5pt))
  draw.line(P(x - 4, y + 9), P(x + 4, y + 9), stroke: st(blue, 1.5pt))
}

// 倒置瓶：中心 cx，顶 y0，瓶口 y1；缩放 s
#let bottle(cx, y0, y1, s: 1.0, label: true) = {
  let w = 50 * s
  // 瓶身轮廓（对称）：顶部圆顶 → 细颈 → 外扩 → 收腰 → 瓶口
  let right = ((cx, y0), (cx + 32 * s, y0 + 12 * s), (cx + 45 * s, y0 + 45 * s),
    (cx + 42 * s, y0 + 82 * s), (cx + 35 * s, y0 + 118 * s), (cx + 30 * s, y0 + 150 * s),
    (cx + 38 * s, y0 + 190 * s), (cx + 58 * s, y0 + 230 * s), (cx + 70 * s, y0 + 265 * s),
    (cx + 66 * s, y0 + 300 * s), (cx + 48 * s, y0 + 335 * s), (cx + 40 * s, y0 + 355 * s),
    (cx + 44 * s, y0 + 382 * s))
  let left = right.map(p => (2 * cx - p.at(0), p.at(1))).rev()
  draw.line(..(right + left).map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.6pt))
  // 红色标签
  draw.rect(P(cx - 50 * s, y0 + 165 * s), P(cx + 48 * s, y0 + 235 * s), fill: red, stroke: none)
  // 瓶口圆环
  draw.line(..range(33).map(i => {
    let a = i * 360deg / 32
    P(cx + 46 * s * calc.cos(a), y0 + 385 * s + 13 * s * calc.sin(a))
  }), close: true, stroke: st(ink, 2.4pt))
  draw.line(P(cx - 30 * s, y0 + 388 * s), P(cx + 30 * s, y0 + 388 * s), stroke: st(red, 6pt))
  draw.line(P(cx - 44 * s, y0 + 382 * s), P(cx + 44 * s, y0 + 382 * s), stroke: st(ink, 2.0pt))
}

// 吸管（梯形管带横隔）
#let straw(cx, y0, y1, w: 11) = {
  draw.rect(P(cx - w, y0), P(cx + w, y1), stroke: st(ink, 1.8pt))
  let y = y0 + 8
  while y < y1 - 6 {
    draw.line(P(cx - w, y), P(cx + w, y), stroke: st(ink, 1.4pt))
    y += 18
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：悬空倒置瓶 =================
  bottle(85, 35, 420, s: 1.0)
  straw(85, 430, 660, w: 11)

  // ================= 右：水槽 + 倒置瓶 =================
  // 水槽（整体位于 590 画布内：x 235..580）
  draw.rect(P(235, 290), P(580, 690), fill: wfill, stroke: none)
  draw.line(P(232, 210), P(232, 690), P(580, 690), P(580, 210), stroke: st(ink, 2.4pt))
  draw.line(P(235, 290), P(580, 290), stroke: st(blue, 2.4pt))
  wtri(280, 290)
  // 水槽中的瓶
  bottle(365, 35, 420, s: 0.82)
  straw(365, 356, 660, w: 10)

  // ================= 尺寸与标注 =================
  // h：水槽水面到槽底
  draw.line(P(250, 292), P(250, 686), stroke: st(ink, 2.2pt))
  draw.line(P(240, 300), P(260, 284), stroke: st(ink, 2.4pt))
  draw.line(P(240, 694), P(260, 678), stroke: st(ink, 2.4pt))
  txt(268, 480, [$h$], size: 20pt)
  // h1：水槽水面到吸管中液面；h_WL：吸管液面到底部
  draw.line(P(432, 292), P(432, 686), stroke: st(ink, 2.0pt))
  draw.line(P(422, 300), P(442, 284), stroke: st(ink, 2.4pt))
  draw.line(P(422, 528), P(442, 512), stroke: st(ink, 2.4pt))
  draw.line(P(422, 694), P(442, 678), stroke: st(ink, 2.4pt))
  txt(446, 400, [h#sub[1]], size: 13pt, anchor: "west")
  txt(446, 600, [h#sub[WL in straw]], size: 8pt, anchor: "west")
  // 吸管中液面（蓝色）与虚线
  draw.line(P(352, 520), P(378, 520), stroke: st(blue, 2.0pt))
  draw.line(P(378, 520), P(430, 520), stroke: st(ink, 1.6pt, dash: (4pt, 3pt)))
  draw.line(P(378, 520), P(378, 525), stroke: st(blue, 2.0pt))
  // 水槽中的吸管标记
  draw.line(P(356, 520), P(374, 520), stroke: st(blue, 2.0pt))
})
