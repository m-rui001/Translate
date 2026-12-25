// =====================================================================
//  图 ch03_fig08 —— 等离子体参数径向分布：(a) 能流 (b) 电子温度 k_B T_e
//  (c) 离子势 Φ_ri (d) 等离子体势 Φ_pl (e) 离子流密度 j_ion；
//  红：60 mm distance，蓝：80 mm distance
//  原图：figures/ch03_fig08.png（685×853），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 853, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 853 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let red = rgb("#d02020")
#let blue = rgb("#1f4ea8")

// 通用子图：px0..px1, py0..py1 绘图区；ymin..ymax；yticks；ylabel；两条带误差曲线
#let subplot(px0, px1, py0, py1, ymin, ymax, yticks, ylabel, red-pts, blue-pts) = {
  rect(px0, py0, px1, py1, stroke: st(ink, 1.0pt))
  let X(v) = px0 + (px1 - px0) * (v + 40) / 80
  let Y(v) = py1 - (py1 - py0) * (v - ymin) / (ymax - ymin)
  // 刻度（x）
  for v in (-40, -20, 0, 20, 40) {
    ln((X(v), py1), (X(v), py1 + 7), stroke: st(ink, 0.9pt))
    ln((X(v), py0), (X(v), py0 + 6), stroke: st(ink, 0.9pt))
    txt(X(v), py1 + 20, str(v), size: 9.5pt)
  }
  for v in (-30, -10, 10, 30) {
    ln((X(v), py1), (X(v), py1 + 4), stroke: st(ink, 0.8pt))
    ln((X(v), py0), (X(v), py0 + 4), stroke: st(ink, 0.8pt))
  }
  // y 刻度
  for v in yticks {
    ln((px0, Y(v)), (px0 - 7, Y(v)), stroke: st(ink, 0.9pt))
    ln((px1, Y(v)), (px1 + 7, Y(v)), stroke: st(ink, 0.9pt))
    txt(px0 - 12, Y(v), str(v), size: 9.5pt, anchor: "east")
  }
  txt(px0 - 42, (py0 + py1) / 2, ylabel, size: 12pt, angle: 90deg)
  txt((px0 + px1) / 2, py1 + 48, [径向位置（mm）], size: 12pt)
  // 曲线 + 误差棒
  let draw-series(pts, col) = {
    let line = ()
    for (v, val, err) in pts {
      line.push((X(v), Y(val)))
      if err > 0 {
        draw.line(P(X(v), Y(val - err)), P(X(v), Y(val + err)), stroke: st(col, 1.0pt))
        ln((X(v) - 5, Y(val - err)), (X(v) + 5, Y(val - err)), stroke: st(col, 1.0pt))
        ln((X(v) - 5, Y(val + err)), (X(v) + 5, Y(val + err)), stroke: st(col, 1.0pt))
      }
    }
    draw.catmull(..line.map(p => P(p.at(0), p.at(1))), stroke: st(col, 1.8pt))
    for (v, val, err) in pts {
      if err > 0 {
        draw.line(P(X(v), Y(val - err)), P(X(v), Y(val + err)), stroke: st(col, 1.0pt))
        ln((X(v) - 5, Y(val - err)), (X(v) + 5, Y(val - err)), stroke: st(col, 1.0pt))
        ln((X(v) - 5, Y(val + err)), (X(v) + 5, Y(val + err)), stroke: st(col, 1.0pt))
      }
      circle(X(v), Y(val), 3.4, fill: col, stroke: none)
    }
  }
  draw-series(blue-pts, blue)
  draw-series(red-pts, red)
  // 图例
  let ly = py0 + 26
  draw.line(P(px0 + 90, ly), P(px0 + 130, ly), stroke: st(red, 1.8pt))
  txt(px0 + 136, ly, [距离 60 mm], size: 9.5pt, anchor: "west")
  draw.line(P(px0 + 90, ly + 16), P(px0 + 130, ly + 16), stroke: st(blue, 1.8pt))
  txt(px0 + 136, ly + 16, [距离 80 mm], size: 9.5pt, anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, 853), fill: white, stroke: none)

  // ============ (a) ============
  txt(8, 18, [(a)], size: 12pt)
  subplot(58, 310, 42, 208, 0, 48, (0, 10, 20, 30, 40), [能流（mW/cm²）],
    ((-40, 19, 2), (-30, 24.2, 2), (-20, 30, 2), (-10, 35.4, 2.5), (0, 38.4, 3), (10, 34.4, 2), (20, 28.4, 2), (30, 24, 2), (40, 16.4, 1.6)),
    ((-40, 14.6, 1.6), (-30, 18.5, 1.6), (-20, 21.8, 1.6), (-10, 25.4, 1.8), (0, 28.8, 1.8), (10, 27, 1.6), (20, 23.4, 1.6), (30, 19.3, 1.6), (40, 13.5, 1.4)),
  )

  // ============ (b) ============
  txt(354, 18, [(b)], size: 12pt)
  subplot(384, 672, 42, 208, 0, 6, (0, 1, 2, 3, 4, 5, 6), [$k_B T_e$ (eV)],
    ((-40, 2.9, 0.5), (-30, 4.7, 0.5), (-20, 5.0, 0.4), (-10, 4.25, 0.35), (0, 3.4, 0.3), (10, 4.05, 0.35), (20, 4.6, 0.4), (30, 4.7, 0.45), (40, 2.3, 0.6)),
    ((-40, 0.7, 0.4), (-30, 3.5, 0.35), (-20, 4.15, 0.3), (-10, 3.95, 0.3), (0, 3.45, 0.3), (10, 3.6, 0.28), (20, 4.05, 0.3), (30, 4.15, 0.3), (40, 3.8, 0.3)),
  )

  // ============ (c) ============
  txt(8, 266, [(c)], size: 12pt)
  subplot(58, 310, 292, 478, -22, 2, (-20, -15, -10, -5, 0), [$Φ_"ri"$ (V)],
    ((-40, -8.6, 0), (-30, -12.6, 0), (-20, -16.6, 0), (-10, -18.5, 0), (0, -15.6, 0), (10, -15.5, 0), (20, -17, 0), (30, -16, 0), (40, -10.6, 0)),
    ((-40, -9.6, 0), (-30, -13.5, 0), (-20, -17.4, 0), (-10, -18.5, 0), (0, -16.4, 0), (10, -16.6, 0), (20, -17.5, 0), (30, -16.4, 0), (40, -14.5, 0)),
  )

  // ============ (d) ============
  txt(354, 266, [(d)], size: 12pt)
  subplot(384, 672, 292, 478, -2, 10, (-2, 0, 2, 4, 6, 8, 10), [$Φ_"pl"$ (V)],
    ((-40, 4.8, 0.4), (-30, 5.3, 2.1), (-20, 3.6, 1.8), (-10, 1.5, 1.5), (0, 0.5, 0.3), (10, 0.5, 0.3), (20, 2.0, 0.7), (30, 2.9, 1.0), (40, 1.8, 0.7)),
    ((-40, 2.1, 0.5), (-30, 3.6, 0.6), (-20, 2.6, 0.6), (-10, 1.3, 0.5), (0, 0.35, 0.3), (10, 0.4, 0.3), (20, 1.25, 0.5), (30, 1.9, 0.5), (40, 2.1, 0.5)),
  )

  // ============ (e) ============
  txt(8, 530, [(e)], size: 12pt)
  subplot(58, 310, 550, 760, 0, 2.1, (0, 0.5, 1, 1.5, 2), [$j_"ion"$ (A/m²)],
    ((-40, 0.12, 0.02), (-30, 0.36, 0.04), (-20, 0.62, 0.05), (-10, 1.22, 0.18), (0, 1.52, 0.2), (10, 1.25, 0.14), (20, 0.88, 0.08), (30, 0.36, 0.05), (40, 0.12, 0.03)),
    ((-40, 0.15, 0.02), (-30, 0.33, 0.04), (-20, 0.58, 0.05), (-10, 0.95, 0.12), (0, 1.36, 0.14), (10, 1.24, 0.12), (20, 0.82, 0.07), (30, 0.4, 0.04), (40, 0.2, 0.03)),
  )
})
