// =====================================================================
//  图 ch13_fig05 —— 相关型运动检测器（Hassenstein-Reichardt 模型）
//  (a) 两个输入通道（光感受器/光电二极管）经 τ 延迟与非线性 NL 后交叉相关，
//      输出 Motion Information；存在优选方向（右箭头）与零方向
//  (b) 输出幅值随速度呈非单调（先负后正、高速下降）调谐曲线
//  原图：figures/ch13_fig05.png（685×477）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 477, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, curve, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.curve, kit.u)
#set page(width: 14.0cm, height: 477 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 477), fill: white, stroke: none)

  txt(8, 16, [a], size: 11pt)
  // ---------- 顶部：运动方向指示 ----------
  // 左球与右球（光感受器/光子）
  circle(280, 55, 32, fill: rgb("#9a9a9a"), stroke: st(ink, 1.4pt))
  txt(280, 55, [O], size: 14pt)
  txt(340, 35, [→], size: 24pt)
  // 右箭头
  draw.line(P(370, 50), P(430, 50), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.6, fill: ink))

  // ---------- 检测器电路 ----------
  // 左右两个输入三角（复眼小眼）
  let sensor(cx) = {
    draw.line(P(cx - 28, 36), P(cx, 18), P(cx + 28, 36), stroke: st(ink, 1.6pt), fill: rgb("#eeeeee"))
    draw.line(P(cx - 28, 36), P(cx, 54), P(cx + 28, 36), stroke: st(ink, 1.6pt), fill: rgb("#eeeeee"))
  }
  sensor(220)
  sensor(470)
  // 每个通道的延迟 τ 与非线性 NL
  let channel(cx) = {
    draw.line(P(cx, 36), P(cx, 76), stroke: st(ink, 1pt))
    rect(cx - 22, 76, cx + 22, 110, fill: rgb("#f2f2f2"), stroke: st(ink, 1pt))
    txt(cx, 93, [τ], size: 11pt)
    draw.line(P(cx, 110), P(cx, 148), stroke: st(ink, 1pt))
    rect(cx - 24, 148, cx + 24, 184, fill: rgb("#f2f2f2"), stroke: st(ink, 1pt))
    txt(cx, 166, [NL], size: 10pt)
  }
  channel(220)
  channel(470)
  // 交叉相关：左 NL 输出 → 右乘法器；右 NL 输出 → 左乘法器
  // 左侧乘法器
  rect(170, 214, 214, 250, fill: rgb("#e8ecf8"), stroke: st(ink, 1pt))
  txt(192, 232, [×], size: 14pt)
  // 右侧乘法器
  rect(456, 214, 500, 250, fill: rgb("#e8ecf8"), stroke: st(ink, 1pt))
  txt(478, 232, [×], size: 14pt)
  // 连线
  draw.line(P(220, 184), P(220, 200), stroke: st(ink, 1pt))
  draw.line(P(220, 200), P(478, 214), stroke: st(ink, 1pt))
  draw.line(P(470, 184), P(470, 200), stroke: st(ink, 1pt))
  draw.line(P(470, 200), P(192, 214), stroke: st(ink, 1pt))
  // 下方求和
  draw.line(P(192, 250), P(192, 278), P(478, 278), P(478, 250), stroke: st(ink, 1pt))
  rect(300, 286, 372, 322, fill: rgb("#f2f2f2"), stroke: st(ink, 1pt))
  txt(336, 304, [运动信息], size: 9pt)
  draw.line(P(336, 278), P(336, 286), stroke: st(ink, 1pt))

  // ================= (b) 速度调谐曲线 =================
  txt(30, 390, [b], size: 11pt)
  let x0 = 180
  let x1 = 560
  let y0 = 392
  let y1 = 466
  let Xv(v) = x0 + (v + 1) / 2 * (x1 - x0)
  let Yv(m) = y1 - (m - 0.2) / 1.0 * (y1 - y0)
  draw.line(P(x0, y0), P(x1, y0), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P((x0 + x1) / 2, y1), P((x0 + x1) / 2, y0 - 6), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(370, 386, [速度], size: 10pt)
  txt(166, 422, [大小], size: 10pt, angle: 90deg)
  // 曲线：负速度处负值 -> 过零 -> 正峰 -> 高速下降
  let pts = ()
  for i in range(61) {
    let v = -1 + i * 2 / 60
    let m = 0.25 + 0.62 * v * calc.exp(-v * 1.6) + 0.10 * v
    pts.push((Xv(v), Yv(m)))
  }
  curve(pts, stroke: st(ink, 1.4pt))
})