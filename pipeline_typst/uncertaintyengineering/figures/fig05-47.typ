// =====================================================================
// 图 5.47 —— 加速阶段车身 x/y 方向加速度时间曲线（反向点、90° 相移、
//             向心分量标注）
// 原图：figures/fig05-47.png（871×607）
// 说明：上图为 x 向（-55~0），下图为 y 向（0~60）；横轴 0~5 s。
//       高频段采用正弦近似重建，曲线形态与关键点按原图特征保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 871
#let H = 607
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.58 * 1cm, height: H * u * 1cm + 0.58 * 1cm, margin: 0.29cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal", rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
// 时间 t(s) → x
#let X(t) = 78 + t / 5 * 772

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上：x 方向加速度 ============
  // y 映射：0 → 56；-40 → 196；-60 → 266（4.7 px per m/s²）
  let Yt(a) = 56 - a * 3.5
  draw.line(P(78, 288), P(850, 288), stroke: st(1pt, black))
  draw.line(P(78, 288), P(78, 8), stroke: st(1pt, black))
  for a in (0, -20, -40) {
    draw.line(P(78, Yt(a)), P(70, Yt(a)), stroke: st(0.8pt, black))
    // 负号用 ASCII 连字符，避免 str() 的 U+2212 在 Times 字体中缺字形
    txt(68, Yt(a), if a < 0 { "-" + str(-a) } else { str(a) }, size: 10.5pt, anchor: "east")
  }
  // 纵轴两行标题并排（旋转 −90°，沿轴向自下而上阅读；两行各占约 20 px）
  draw.content(P(6, 150), text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[acceleration in m/s#super[2]]), anchor: "center", padding: 0pt)
  draw.content(P(23, 150), text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[$x$ 方向]), anchor: "center", padding: 0pt)
  // 上曲线
  let pts = ()
  for i in range(0, 1400) {
    let t = i / 280.0
    if t > 5.0 { break }
    let a = 0
    if t < 0.28 { a = 0 }
    else if t < 0.36 { a = -44.5 * (t - 0.28) / 0.08 }
    else if t < 2.28 { a = -44.5 + 4.6 * calc.sin((t - 0.36) * 2 * calc.pi * 7.2) * calc.min(1, (t - 0.36) / 0.15) }
    else if t < 2.44 { a = -44.5 + 35 * calc.sin((t - 2.28) / 0.16 * 90deg) }
    else if t < 2.58 { a = -44.5 - 5 * calc.sin((t - 2.44) / 0.14 * 180deg) }
    else if t < 4.40 { a = -45.5 + 4.8 * calc.sin((t - 2.58) * 2 * calc.pi * 7.2) }
    else if t < 4.56 { a = -41 * (1 - (t - 4.40) / 0.16) }
    else { a = 0 }
    pts.push(P(X(t), Yt(a)))
  }
  draw.line(..pts, stroke: st(0.8pt, black))
  // 上虚线参考
  for (a, b) in ((0.18, 0.56), (0.62, 2.26), (2.60, 4.42), (4.62, 5.0)) {
    draw.line(P(X(a), Yt(-43)), P(X(b), Yt(-43)), stroke: (paint: black, thickness: 0.5pt, dash: (6pt, 3pt, 1pt, 3pt)))
  }

  // ============ 下：y 方向加速度 ============
  // 0 → 540；20 → 476；40 → 412；60 → 348
  let Yb(a) = 540 - a * 3.2
  draw.line(P(78, 548), P(850, 548), stroke: st(1pt, black))
  draw.line(P(78, 548), P(78, 310), stroke: st(1pt, black))
  for a in (0, 20, 40, 60) {
    draw.line(P(78, Yb(a)), P(70, Yb(a)), stroke: st(0.8pt, black))
    txt(68, Yb(a), str(a), size: 10.5pt, anchor: "east")
  }
  draw.content(P(6, 412), text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[acceleration in m/s#super[2]]), anchor: "center", padding: 0pt)
  draw.content(P(23, 412), text(size: 8.5pt, style: "italic", rotate(-90deg, reflow: true)[$y$ 方向]), anchor: "center", padding: 0pt)
  // 下曲线
  let pts2 = ()
  for i in range(0, 1400) {
    let t = i / 280.0
    if t > 5.0 { break }
    let a2 = 0
    if t < 0.28 { a2 = 0 }
    else if t < 0.38 { a2 = 52 * (t - 0.28) / 0.10 }
    else if t < 2.28 { a2 = 52 + 5.2 * calc.sin((t - 0.38) * 2 * calc.pi * 7.2) * calc.min(1, (t - 0.38) / 0.15) }
    else if t < 2.44 { a2 = 52 - 49 * calc.sin((t - 2.28) / 0.16 * 90deg) }
    else if t < 2.60 { a2 = 52 - 5 * calc.sin((t - 2.44) / 0.16 * 180deg) }
    else if t < 4.40 { a2 = 52.5 + 5.0 * calc.sin((t - 2.60) * 2 * calc.pi * 7.2) }
    else if t < 4.56 { a2 = 48 * (1 - (t - 4.40) / 0.16) }
    else { a2 = 0 }
    pts2.push(P(X(t), Yb(a2)))
  }
  draw.line(..pts2, stroke: st(0.8pt, black))
  for (a, b) in ((0.16, 0.56), (0.62, 2.26), (2.60, 4.42), (4.62, 5.0)) {
    draw.line(P(X(a), Yb(52)), P(X(b), Yb(52)), stroke: (paint: black, thickness: 0.5pt, dash: (6pt, 3pt, 1pt, 3pt)))
  }

  // ============ 公共时间轴 ============
  for t in (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5) {
    let px = X(t)
    draw.line(P(px, 288), P(px, 296), stroke: st(0.8pt, black))
    draw.line(P(px, 548), P(px, 556), stroke: st(0.8pt, black))
    txt(px, 316, if calc.fract(t) == 0 { str(int(t)) } else { str(t) }, size: 11pt)
    txt(px, 580, if calc.fract(t) == 0 { str(int(t)) } else { str(t) }, size: 11pt)
  }
  txt(440, 603, [时间 $t$（s）], size: 12pt, style: "italic")

  // ============ 标注 ============
  // 上：换向点（引线指向 t≈2.44 s 的波峰）
  txt(300, 34, [换向点], size: 12pt, style: "italic")
  draw.line(P(330, 44), P(448, 82), stroke: st(0.8pt, black))
  // 上/下：相位偏移 90°（竖直虚线位于 t≈0.63 s，贯通两幅子图）
  txt(300, 78, [90° 相位偏移], size: 12pt, style: "italic")
  draw.line(P(242, 88), P(184, 132), stroke: st(0.8pt, black))
  draw.line(P(175.3, 88), P(175.3, 564), stroke: (paint: black, thickness: 0.6pt, dash: (4pt, 3pt)))
  // 上：向心分量（引线指向峰值后的陡降段）
  txt(596, 120, [向心], size: 12pt, style: "italic")
  txt(596, 146, [分量], size: 12pt, style: "italic")
  draw.line(P(566, 112), P(457, 214), stroke: st(0.8pt, black))
  // 下：换向点（引线指向 t≈2.44 s 的波谷）
  txt(330, 496, [换向点], size: 12pt, style: "italic")
  draw.line(P(358, 500), P(451, 526), stroke: st(0.8pt, black))
  // 下：向心分量（引线指向波谷后的陡升段）
  txt(604, 458, [向心], size: 12pt, style: "italic")
  txt(604, 484, [分量], size: 12pt, style: "italic")
  draw.line(P(578, 452), P(466, 390), stroke: st(0.8pt, black))
})
