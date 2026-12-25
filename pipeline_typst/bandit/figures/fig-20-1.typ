// =====================================================================
// 图 20.1 —— Laplace 近似的示意图
// 原图：figures/fig-20-1.png（1071×437，R 风格绘图）
// f(x) = cos(x)·exp(−x²/20)，x0 = 0 处取最大值，q = −f″(x0) = 11/10。
// 实线：exp(s·f(x))/exp(s·f(x0))；点线：exp(−s·q·x²/2)。
// 左面板 s = 1，右面板 s = 3；横轴 x ∈ [−10, 10]。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1071
#let H = 437
#let WCM = 15.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 14pt, lang: "zh", region: "cn")

// 高斯形状函数 f(x) = cos(x) exp(−x²/20)
#let f(x) = calc.cos(x) * calc.exp(-(x * x) / 20)

// 单个面板：x0 为左边界，cx 为 x=0 的像素位置，y0 为 y=0 的像素位置，s 为尺度
#let panel(x0, x1, cx, y0, s, ytop) = {
  let xpx(x) = cx + 24.6 * x
  let ypx(v) = y0 - 342 * v
  // 实线：exp(s(f(x) − f(0)))
  let solid = ()
  let dotted = ()
  let n = 240
  for i in range(n + 1) {
    let x = -10 + 20 * i / n
    solid.push((xpx(x), ypx(calc.exp(s * (f(x) - 1)))))
    dotted.push((xpx(x), ypx(calc.exp(-s * 0.55 * x * x))))
  }
  draw.line(..dotted.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.0pt, dash: (1.8pt, 3.4pt)))
  draw.line(..solid.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2.6pt))
  // 边框
  rect(x0, 16, x1, 420, fill: none, stroke: st(ink, 1.1pt))
  // 顶部与底部刻度
  for xv in (-5, 0, 5) {
    let x = xpx(xv)
    ln((x, 16), (x, 27), stroke: st(ink, 1pt))
    ln((x, 420), (x, 409), stroke: st(ink, 1pt))
  }
  // 左侧刻度
  for (v, lab) in ((1, "1"), (0, "0")) {
    let y = ypx(v)
    ln((x0, y), (x0 + 12, y), stroke: st(ink, 1pt))
    ln((x1, y), (x1 - 12, y), stroke: st(ink, 1pt))
    txt(x0 - 6, y, lab, size: 14pt, anchor: "east")
  }
  // 底部刻度标签（原图底部略有裁切）
  txt(xpx(-5), 431, [−5], size: 14pt)
  txt(xpx(0), 431, [0], size: 14pt)
  txt(xpx(5), 431, [5], size: 14pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  panel(16, 507, 262, 390, 1, 48)
  txt(385, 132, [$s = 1$], size: 16pt)

  panel(563, 1054, 809, 387, 3, 45)
  txt(932, 132, [$s = 3$], size: 16pt)
})
