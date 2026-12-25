// ============================================================
// 图 9.6 针对不同研究样本量和真实效果的 P 曲线（3×3 直方图）
// 原图：ch09_ch09-0236_0_pcurve-1.png（2304×1728）
// 行：θ = 0 / 0.2 / 0.5；列：n = 20 / 50 / 100。
// 纵轴 Percentage，横轴 p value（0.00–0.05，每箱宽 0.0025）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 2304
#let H = 1728
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 面板参数：(列, 行, 标题, A, b, c, ymax, yticks)
#let panels = (
  (0, 0, [$theta = 0 quad n = 20$], 0.0, 0.0, 4.0, 4.6, (0, 1, 2, 3, 4)),
  (1, 0, [$theta = 0 quad n = 50$], 0.0, 0.0, 4.0, 5.3, (0, 1, 2, 3, 4, 5)),
  (2, 0, [$theta = 0 quad n = 100$], 0.0, 0.0, 4.0, 4.8, (0, 1, 2, 3, 4)),
  (0, 1, [$theta = 0.2 quad n = 20$], 6.7, 0.42, 2.5, 9.5, (0, 2, 4, 6, 8)),
  (1, 1, [$theta = 0.2 quad n = 50$], 15.0, 0.75, 1.8, 17.0, (0, 5, 10, 15)),
  (2, 1, [$theta = 0.2 quad n = 100$], 22.0, 1.4, 1.3, 27.5, (0, 5, 10, 15, 20, 25)),
  (0, 2, [$theta = 0.5 quad n = 20$], 26.0, 1.4, 1.3, 34.0, (0, 5, 10, 15, 20, 25, 30)),
  (1, 2, [$theta = 0.5 quad n = 50$], 63.0, 3.0, 0.8, 76.0, (0, 10, 20, 30, 40, 50, 60, 70)),
  (2, 2, [$theta = 0.5 quad n = 100$], 95.0, 4.2, 0.1, 100.0, (0, 20, 40, 60, 80, 100)),
)
#let colx = (130, 914, 1702)
#let rowy = (415, 1000, 1580)
#let rowt = (140, 728, 1301)
#let pw = 532

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for p in panels {
    let (col, row, title, A, b, c, ymax, yticks) = p
    let x0 = colx.at(col)
    let ybase = rowy.at(row)
    let ytop = rowt.at(row)
    let title-y = ytop - 90

    // 标题
    txt(x0 + pw / 2, title-y, title, size: 15pt)
    // 坐标轴
    ln((x0, ytop - 10), (x0, ybase), stroke: st(ink, 0.9pt))
    ln((x0, ybase), (x0 + pw, ybase), stroke: st(ink, 0.9pt))
    // 柱
    let bw = pw / 20
    for i in range(20) {
      let h = c + A * calc.exp(-b * i)
      if h < 0.3 { h = 0.3 }
      if col == 0 and row == 0 { h = 3.8 + 0.45 * calc.sin(i * 1.9) }
      if col == 1 and row == 0 { h = 3.9 + 0.55 * calc.sin(i * 1.7 + 1) }
      if col == 2 and row == 0 { h = 3.9 + 0.5 * calc.sin(i * 2.1 + 2) }
      let bh = h / ymax * (ybase - ytop)
      draw.rect(P(x0 + i * bw + 1.5, ybase - bh), P(x0 + (i + 1) * bw - 1.5, ybase),
        fill: rgb("#9c9c9c"), stroke: st(ink, 0.7pt))
    }
    // x 轴刻度
    for (t, lab) in ((0.0, "0.00"), (0.01, "0.01"), (0.02, "0.02"), (0.03, "0.03"), (0.04, "0.04"), (0.05, "0.05")) {
      let x = x0 + t / 0.05 * pw
      ln((x, ybase), (x, ybase + 10), stroke: st(ink, 0.8pt))
      txt(x, ybase + 34, lab, size: 10pt)
    }
    txt(x0 + pw / 2, ybase + 70, [$p$ value], size: 11pt)
    // y 轴刻度与标题
    for t in yticks {
      let y = ybase - t / ymax * (ybase - ytop)
      ln((x0 - 9, y), (x0, y), stroke: st(ink, 0.8pt))
      txt(x0 - 20, y, str(t), size: 9pt, angle: -90deg)
    }
    txt(x0 - 66, (ytop + ybase) / 2, [Percentage], size: 11pt, angle: -90deg)
  }
})
