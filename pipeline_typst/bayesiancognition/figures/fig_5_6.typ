// 图 5.6 —— 两类标准 A/B 与随机扭曲样例，以及分类正确率随对数似然比的变化（原图 1028×1401）
#import "_kit.typ": *
#let W = 1028
#let H = 1401
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, arr) = (K.rect, K.txt, K.ln, K.circle, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 8×8 图案生成：用行列散列得到黑白块（示意标准 A、B 及其扭曲）
    let pat(x, y, s, kind: 0, seed: 0) = {
      let n = 8
      rect(x, y, x + s, y + s, fill: white, stroke: st(ink, 1.0pt))
      for r in range(n) { for c in range(n) {
        let v = calc.rem(r * 13 + c * 7 + r * c * 3 + seed * 11 + kind * 5, 19)
        let on = if kind == 0 { v < 8 } else { v < 9 }
        if on { rect(x + c * s / n, y + r * s / n, x + (c + 1) * s / n, y + (r + 1) * s / n, fill: ink, stroke: none) }
      }}
    }
    txt(50, 40, [(一只)], size: 11pt)
    txt(460, 34, [STANDARDS], size: 12pt)
    pat(176, 82, 200, kind: 0, seed: 1)
    pat(724, 82, 200, kind: 0, seed: 4)
    txt(276, 74, [一只], size: 11pt); txt(824, 74, [B], size: 11pt)
    // 箭头与概率
    arr((250, 300), (176, 400), col: ink, t: 1.0pt, scale: 0.5); txt(186, 344, [.07], size: 9pt)
    arr((330, 302), (360, 400), col: ink, t: 1.0pt, scale: 0.5); txt(374, 344, [.15], size: 9pt)
    arr((764, 300), (690, 400), col: ink, t: 1.0pt, scale: 0.5); txt(700, 344, [.07], size: 9pt)
    arr((844, 300), (878, 400), col: ink, t: 1.0pt, scale: 0.5); txt(892, 344, [.15], size: 9pt)
    // 四个随机扭曲样例
    pat(42, 408, 200, kind: 1, seed: 2)
    pat(266, 408, 200, kind: 1, seed: 3)
    pat(578, 408, 200, kind: 1, seed: 5)
    pat(804, 408, 200, kind: 1, seed: 6)
    txt(470, 640, [示例的随机 DISTORTIONS], size: 12pt)
    // (b) 折线图
    txt(48, 700, [(b)], size: 11pt)
    let ax0 = 126; let ax1 = 1016; let ay0 = 1290; let ay1 = 710
    ln((ax0, ay0), (ax1 + 12, ay0), stroke: st(ink, 1.0pt))
    ln((ax0, ay0), (ax0, ay1), stroke: st(ink, 1.0pt))
    for t in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110) {
      let xx = ax0 + (t + 5) / 120 * (ax1 - ax0)
      ln((xx, ay0), (xx, ay0 + 6), stroke: st(ink, 0.8pt)); txt(xx, ay0 + 22, str(t), size: 9pt)
    }
    for t in (10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
      let yy = ay0 - t / 105 * (ay0 - ay1)
      ln((ax0, yy), (ax0 - 6, yy), stroke: st(ink, 0.8pt)); txt(ax0 - 56, yy, str(t), size: 9pt)
    }
    txt(560, ay0 + 52, [对数似然比例在 favor 的 the 正确类别], size: 9.5pt)
    txt(58, 1010, [均值百分比正确], size: 9.5pt, angle: -90deg)
    let xp(v) = ax0 + (v + 5) / 120 * (ax1 - ax0)
    let yp(v) = ay0 - v / 105 * (ay0 - ay1)
    let series(vals, kind) = {
      let pts = vals.map(q => (xp(q.at(0)), yp(q.at(1))))
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.0pt, dash: if kind == "dash" { (4pt, 3pt) } else { none }))
      for p in pts {
        if kind == "open" or kind == "odash" { circle(p.at(0), p.at(1), 6, fill: white, stroke: st(ink, 1.1pt)) }
        else { circle(p.at(0), p.at(1), 6, fill: ink, stroke: none) }
      }
    }
    series(((-3, 52), (20, 58), (44, 73), (63, 83)), "open")
    series(((-3, 44), (20, 50), (45, 61), (63, 70), (92, 76), (108, 86)), "solid")
    series(((-3, 38), (20, 47), (44, 60), (63, 68), (92, 71), (108, 76)), "odash")
    series(((-3, 45), (20, 60), (45, 62), (63, 73), (92, 77)), "dash")
    // 图例
    let ly = 1120
    let leg(y, kind, s) = {
      draw.line((K.P)(630, y), (K.P)(688, y), stroke: (paint: ink, thickness: 1.0pt, dash: if kind == "dash" or kind == "odash" { (4pt, 3pt) } else { none }))
      if kind == "open" or kind == "odash" { circle(630, y, 5, fill: white, stroke: st(ink, 1.1pt)); circle(688, y, 5, fill: white, stroke: st(ink, 1.1pt)) }
      else { circle(630, y, 5, fill: ink); circle(688, y, 5, fill: ink) }
      txt(704, y, s, size: 9pt, anchor: "west")
    }
    leg(ly, "open", [高方差, 反馈])
    leg(ly + 26, "solid", [高方差, 无反馈])
    leg(ly + 52, "odash", [低方差, 反馈])
    leg(ly + 78, "dash", [低方差, 无反馈])
  })
}
