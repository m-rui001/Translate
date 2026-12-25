// =====================================================================
// 图 5.49 —— 单自由度质量—弹簧模型与叉形（T 形）转子等效质量/转动惯量对比表
// 原图：figures/fig05-49.png（901×551）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 901
#let H = 551
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm + 0.65 * 1cm, height: H * u * 1cm + 0.50 * 1cm + 0.65 * 1cm, margin: 0.58cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let mathc(x, y, body, size: 12pt) = draw.content(
  P(x, y), text(size: size)[$#body$], anchor: "center", padding: 0pt,
)
#let ln(a, b, t: 0.9pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let harr(x0, x1, y, t: 0.8pt) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(t, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
}
#let varr(x, y0, y1, t: 0.8pt) = {
  draw.line(P(x, y0), P(x, y1), stroke: st(t, black), mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42))
}
// 弹簧（水平锯齿折线）
#let spring(x, y0, y1, w: 26, n: 5) = {
  let pts = (P(x, y0),)
  for i in range(n * 2) {
    let yy = y0 + (y1 - y0) * (i + 0.5) / (n * 2)
    let xx = x + (if calc.rem(i, 2) == 0 { -w / 2 } else { w / 2 })
    pts.push(P(xx, yy))
  }
  pts.push(P(x, y1))
  draw.line(..pts, stroke: st(0.9pt, black))
}
// 接地支座（竖线 + 斜线阴影）
#let ground(cx, y, w: 46) = {
  ln((cx - w / 2, y), (cx + w / 2, y), t: 1pt)
  for i in range(6) {
    let xx = cx - w / 2 + i * w / 5
    ln((xx, y), (xx - 8, y + 12), t: 0.7pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左上：单自由度模型 ============
  draw.rect(P(260, 98), P(392, 182), fill: rgb("#8c8c8c"), stroke: st(0.9pt, black))
  txt(326, 140, [$m$], size: 13pt, style: "italic", fill: white)
  ln((326, 182), (326, 208), t: 0.9pt)
  spring(326, 208, 252)
  ln((326, 252), (326, 272), t: 0.9pt)
  ground(326, 272, w: 56)
  // z / z0 箭头
  draw.line(P(224, 160), P(224, 108), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(212, 125, [$z$], size: 12pt, style: "italic")
  draw.line(P(252, 268), P(252, 216), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(240, 235, [$z_0$], size: 12pt, style: "italic")
  txt(360, 240, [$k$], size: 13pt, style: "italic")

  // ============ 右上：T 形转子 ============
  // 顶翼缘、腹板、底翼缘
  draw.rect(P(580, 22), P(720, 38), fill: rgb("#b4b4b4"), stroke: st(0.9pt, black))
  draw.rect(P(636, 38), P(664, 180), fill: rgb("#b4b4b4"), stroke: st(0.9pt, black))
  draw.rect(P(580, 180), P(720, 200), fill: rgb("#b4b4b4"), stroke: st(0.9pt, black))
  // 两侧支承（斜线阴影，仅顶部/底部示意）
  for k in range(4) {
    ln((572, 22 + k * 5), (580, 22 + k * 5), t: 0.6pt)
    ln((720, 22 + k * 5), (728, 22 + k * 5), t: 0.6pt)
    ln((572, 200 + k * 5), (580, 200 + k * 5), t: 0.6pt)
    ln((720, 200 + k * 5), (728, 200 + k * 5), t: 0.6pt)
  }
  
  mathc(692, 215, "m_P", size: 12pt)
  // 质量块 mP（填在底翼缘内）
  draw.rect(P(582, 182), P(718, 198), fill: rgb("#a8a8a8"), stroke: none)
  txt(655, 191, [$m_P$], size: 11pt, style: "italic")
  // 弹簧与支座
  ln((650, 200), (650, 222), t: 0.9pt)
  spring(650, 222, 252)
  ln((650, 252), (650, 274), t: 0.9pt)
  ground(650, 274, w: 46)
  txt(684, 242, [$k$], size: 13pt, style: "italic")
  // z / z0 箭头
  draw.line(P(560, 196), P(560, 144), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(548, 162, [$z$], size: 12pt, style: "italic")
  draw.line(P(576, 270), P(576, 218), stroke: st(1pt, black), mark: (end: "stealth", fill: black, scale: 0.45))
  txt(564, 236, [$z_0$], size: 12pt, style: "italic")
  // 尺寸 A、L、a、l
  harr(580, 720, 8)
  txt(650, 26, [$A$], size: 12pt, style: "italic")
  varr(566, 38, 96)
  txt(546, 66, [$L$], size: 12pt, style: "italic")
  harr(636, 580, 112)
  txt(606, 130, [$a$], size: 12pt, style: "italic")
  varr(772, 46, 180)
  txt(786, 112, [$l$], size: 12pt, style: "italic")

  // 右侧公式
  mathc(858, 108, "alpha = A / a", size: 13pt)
  mathc(858, 182, "beta = L / l", size: 13pt)
  mathc(830, 272, "m_F = rho l a", size: 13pt)

  // ============ 下方表格 ============
  // 外框（三行三列 + 行标签列）
  let tx0 = 8
  let tx1 = 892
  let ty0 = 310
  let r1 = 368
  let r2 = 434
  let r3 = 502
  let ty1 = 540
  let c1 = 190
  let c2 = 478
  // 水平线
  for y in (ty0, r1, r2, r3) {
    ln((tx0, y), (tx1, y), t: 1pt)
  }
  // 竖线
  ln((c1, ty0), (c1, ty1), t: 1pt)
  ln((c2, ty0), (c2, ty1), t: 1pt)
  // 行标签
  txt(tx0 + 52, ty0 + 60, [质量], size: 13pt, style: "italic")
  txt(tx0 + 48, r1 + 28, [$"inertia " theta$], size: 13pt, style: "italic")
  txt(tx0 + 42, r2 + 12, [$"inertia"$], size: 13pt, style: "italic")
  ln((tx0 + 18, r2 + 20), (tx0 + 78, r2 + 20), t: 0.8pt)
  txt(tx0 + 42, r2 + 42, [质量], size: 13pt, style: "italic")
  // 第一模型列
  mathc((c1 + c2) / 2, ty0 + 60, "m", size: 14pt)
  mathc((c1 + c2) / 2, r1 + 28, "m", size: 14pt)
  mathc((c1 + c2) / 2, r2 + 28, "1", size: 14pt)
  // T 形模型列
  mathc((c2 + tx1) / 2, ty0 + 60, "m_P + m_F (2 alpha beta + 1)", size: 13pt)
  mathc((c2 + tx1) / 2, r1 + 28, "m_P + m_F (2 alpha beta + alpha^2)", size: 13pt)
  // 分数
  let fx = (c2 + tx1) / 2
  draw.content(P(fx, r2 + 18), text(size: 12pt)[$(m_P + m_F (2 alpha beta + alpha^2)) / (m_P + m_F (2 alpha beta + 1))$], anchor: "center", padding: 0pt)
})
