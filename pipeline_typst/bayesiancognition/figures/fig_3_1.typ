// 图 3.1 —— 硬币偏置判断中的“巧合”与“后验”条件（原图 1040×662）
// 上：判断为巧合的比例；下：认为硬币有多大概率是“被影响”的评分。
#import "_kit.typ": *
#let W = 1040
#let H = 662
#let K = kit(W, H, wcm: 14.0)
#let (P, rect, txt, ln, circle, pl) = (K.P, K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let X = (224, 287, 350, 413, 476, 574, 846, 1018)
    let labels = ("47","51","55","59","63","70","87","99")
    let axes(y0, y1, ytick, ymax, title, ylabel) = {
      // 坐标框
      ln((118, y0), (118, y1), stroke: st(ink, 0.9pt)); ln((118, y0), (1018, y0), stroke: st(ink, 0.9pt))
      // 刻度
      for (i, x) in X.enumerate() {
        ln((x, y0), (x, y0 + 6), stroke: st(ink, 0.8pt))
        txt(x, y0 + 18, labels.at(i), size: 8.5pt)
      }
      for t in ytick {
        let y = y0 - t / ymax * (y0 - y1)
        ln((118, y), (112, y), stroke: st(ink, 0.8pt))
        txt(104, y, str(t), size: 8.5pt, anchor: "east")
      }
      txt(520, y0 + 42, [数量的头 (男性)], size: 9pt)
      txt(40, (y0 + y1) / 2, ylabel, size: 9pt, angle: -90deg)
      txt(530, y1 - 8, title, size: 9.5pt)
    }
    // ---------- 上面板 ----------
    axes(280, 76, (0, 0.2, 0.4, 0.6, 0.8, 1), 1.0, [Coincidence 条件], [比例 judged coincidence])
    let ymap(v, y0: 280, top: 76) = y0 - v * (y0 - top)
    let series(vals, y0, top, kind, col: rgb("#555555"), dash: none, err: 0.05) = {
      let pts = range(vals.len()).map(i => (X.at(i), y0 - vals.at(i) * (y0 - top)))
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: col, thickness: 1.0pt, dash: dash), fill: col)
      for (i, p) in pts.enumerate() {
        let v = vals.at(i)
        let ey = err * (y0 - top)
        let yy = p.at(1)
        ln((p.at(0), yy + ey * 0.45), (p.at(0), yy - ey), stroke: st(rgb("#444444"), 0.8pt))
        ln((p.at(0) - 5, yy + ey * 0.45), (p.at(0) + 5, yy + ey * 0.45), stroke: st(rgb("#444444"), 0.8pt))
        ln((p.at(0) - 5, yy - ey), (p.at(0) + 5, yy - ey), stroke: st(rgb("#444444"), 0.8pt))
        if kind == "fc" { circle(p.at(0), p.at(1), 4.5, fill: ink, stroke: none) }
        if kind == "fs" { (K.rect)(p.at(0) - 4, p.at(1) - 4, p.at(0) + 4, p.at(1) + 4, fill: ink, stroke: none) }
        if kind == "oc" { circle(p.at(0), p.at(1), 4.5, fill: white, stroke: st(ink, 1.0pt)) }
        if kind == "os" { (K.rect)(p.at(0) - 4, p.at(1) - 4, p.at(0) + 4, p.at(1) + 4, fill: white, stroke: st(ink, 1.0pt)) }
      }
    }
    series((0.97, 1.0, 1.0, 0.95, 0.82, 0.70, 0.36, 0.12), 280, 76, "fc")
    series((0.95, 0.97, 0.99, 0.95, 0.42, 0.22, 0.05, 0.0), 280, 76, "fs")
    series((0.95, 0.98, 0.99, 0.95, 0.83, 0.68, 0.36, 0.10), 280, 76, "oc", col: rgb("#777777"), dash: (2pt, 2pt))
    series((0.94, 0.96, 1.0, 0.90, 0.62, 0.22, 0.02, 0.0), 280, 76, "os", col: rgb("#777777"), dash: (2pt, 2pt))
    // 图例
    rect(703, 64, 1018, 156, fill: white, stroke: st(ink, 0.9pt))
    let leg(y, kind, txts) = {
      if kind == "fc" { circle(718, y, 4, fill: ink) }
      if kind == "fs" { rect(714, y - 4, 722, y + 4, fill: ink) }
      if kind == "oc" { circle(718, y, 4, fill: white, stroke: st(ink, 1.0pt)) }
      if kind == "os" { rect(714, y - 4, 722, y + 4, fill: white, stroke: st(ink, 1.0pt)) }
      txt(732, y, txts, size: 9pt, anchor: "west")
    }
    leg(82, "fc", [人类 – 念力]); leg(104, "fs", [人类 – 遗传学])
    leg(126, "oc", [贝叶斯 – 念力]); leg(148, "os", [贝叶斯 – 遗传学])
    // ---------- 下面板 ----------
    axes(587, 356, (0, 2, 4, 6, 8, 10), 10, [后验条件], [How 可能?])
    let ys(vals, kind, col: rgb("#555555"), dash: none) = {
      let pts = range(vals.len()).map(i => (X.at(i), 587 - vals.at(i) / 10 * 231))
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: col, thickness: 1.0pt, dash: dash), fill: col)
      for (i, p) in pts.enumerate() {
        let ey = 0.35 / 10 * 231
        ln((p.at(0), p.at(1) - ey), (p.at(0), p.at(1) + ey), stroke: st(rgb("#444444"), 0.8pt))
        ln((p.at(0) - 5, p.at(1) - ey), (p.at(0) + 5, p.at(1) - ey), stroke: st(rgb("#444444"), 0.8pt))
        ln((p.at(0) - 5, p.at(1) + ey), (p.at(0) + 5, p.at(1) + ey), stroke: st(rgb("#444444"), 0.8pt))
        if kind == "fc" { circle(p.at(0), p.at(1), 4.5, fill: ink) }
        if kind == "fs" { rect(p.at(0) - 4, p.at(1) - 4, p.at(0) + 4, p.at(1) + 4, fill: ink) }
        if kind == "oc" { circle(p.at(0), p.at(1), 4.5, fill: white, stroke: st(ink, 1.0pt)) }
        if kind == "os" { rect(p.at(0) - 4, p.at(1) - 4, p.at(0) + 4, p.at(1) + 4, fill: white, stroke: st(ink, 1.0pt)) }
      }
    }
    ys((1.0, 1.1, 1.3, 1.4, 2.8, 4.7, 5.6, 7.9), "fc")
    ys((1.1, 1.4, 2.0, 2.6, 5.3, 7.0, 8.8, 9.9), "fs")
    ys((1.1, 1.2, 1.2, 1.5, 2.2, 5.0, 5.7, 9.4), "oc", col: rgb("#777777"), dash: (2pt, 2pt))
    ys((1.2, 1.4, 2.0, 2.5, 5.4, 9.2, 9.9, 9.6), "os", col: rgb("#777777"), dash: (2pt, 2pt))
  })
}
