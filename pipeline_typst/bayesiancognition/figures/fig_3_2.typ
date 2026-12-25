// 图 3.2 —— 人类与贝叶斯模型的平均泛化判断（原图 1040×651）
// 12 个直方图：Class I/II/III × 两个 X 集合；星号标出训练样例位置。
#import "_kit.typ": *
#let W = 1040
#let H = 651
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let blue = rgb("#1b2a5a")
    // 单个直方图：x0,y0 绘图区左上角，宽 320，高 110
    let panel(x0, y0, peak, xs, stars: (), title: none) = {
      let w = 320; let h = 118
      // 轴
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.7pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.7pt))
      for t in (0, 0.5, 1) {
        let yy = y0 + h - t * h
        ln((x0 - 4, yy), (x0, yy), stroke: st(ink, 0.7pt))
        txt(x0 - 8, yy, str(t), size: 6.2pt, anchor: "east")
      }
      for v in range(10, 101, step: 10) {
        let xx = x0 + v / 100 * w
        ln((xx, y0 + h), (xx, y0 + h + (if calc.rem(v, 20) == 0 { 5 } else { 2.5 })), stroke: st(ink, 0.6pt))
        if calc.rem(v, 20) == 0 { txt(xx, y0 + h + 10, str(v), size: 6pt) }
      }
      // 柱子：以给定峰值位置为中心，高度按确定性公式生成
      let nb = 50
      for i in range(nb) {
        let pos = (i + 0.5) / nb
        let d1 = calc.abs(pos - peak)
        let d2 = calc.abs(pos - (peak + 0.17))
        let hh = calc.max(0, 1 - d1 * 9) * 0.9 + calc.max(0, 1 - d2 * 22) * 0.35
        let jitter = calc.rem(i * 37 + 11, 17) / 40.0
        let hh2 = if hh > 0.05 { calc.min(1, hh + jitter * 0.6) } else { if calc.rem(i * 13 + 5, 23) < 6 { 0.35 + jitter * 0.4 } else { 0.04 } }
        if hh2 > 0.06 {
          let bx = x0 + (i / nb) * w
          rect(bx, y0 + h - hh2 * h, bx + w / nb - 0.5, y0 + h, fill: blue, stroke: none)
        }
      }
      for s in stars { txt(x0 + s / 100 * w, y0 + h + 8, [✱], size: 12pt, fill: rgb("#2040a0")) }
      if title != none { txt(x0 + w - 36, y0 - 8, title, size: 8pt, anchor: "east") }
      txt(x0 + w / 2, y0 + h + 22, [数量的特征], size: 6.2pt)
    }
    let xsA = (16, 8, 2, 64, 16, 23, 19, 20)
    let xsB = (60, 80, 10, 30, 60, 52, 57, 55)
    // 左列与右列
    let rows = (0, 1, 2, 3, 4, 5)
    let leftX = (16, 16, 16, 16, 16, 16)
    let rightX = (60, 60, 60, 60, 60, 60)
    let leftSt = ((16,), (16, 8, 2, 64), (16, 23, 19, 20), (16,), (16, 8, 2, 64), (16, 23, 19, 20))
    let rightSt = ((60,), (60, 80, 10, 30), (60, 52, 57, 55), (60,), (60, 80, 10, 30), (60, 52, 57, 55))
    let peaksL = (0.16, 0.12, 0.22, 0.16, 0.14, 0.22)
    let peaksR = (0.60, 0.28, 0.60, 0.60, 0.30, 0.58)
    for r in range(6) {
      let y0 = 78 + r * 83
      panel(139, y0, peaksL.at(r), (), stars: leftSt.at(r), title: [X = ] + str(leftX.at(r)))
      panel(700, y0, peaksR.at(r), (), stars: rightSt.at(r), title: [X = ] + str(rightX.at(r)))
    }
    txt(20, 28, [(一只)], size: 10pt); txt(90, 32, [平均泛化判断], size: 9.5pt, weight: "bold")
    txt(20, 340, [(b)], size: 10pt); txt(90, 344, [贝叶斯模型], size: 9.5pt, weight: "bold")
    txt(52, 92, [类别 I], size: 8pt, anchor: "east"); txt(52, 258, [类别 II], size: 8pt, anchor: "east")
    txt(52, 424, [类别 III], size: 8pt, anchor: "east")
    txt(52, 175, [概率], size: 7pt, angle: 90deg)
  })
}
