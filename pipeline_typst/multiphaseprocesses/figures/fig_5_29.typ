// =====================================================================
// 图 5.29 —— 分配系数预测误差 MAE_i 随训练样本量的收敛（三面板半对数图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_29.png（1047×838 px）
//
// 左上：K_{n-decane}；右上：K_{DMF}；左下：K_{1-dodecene}。
// 每个面板对比 LHS（红）与 Adaptive 采样（蓝）两种策略，纵轴为对数坐标 MAE_i。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1047
#let H = 838
#let u = 19 / W
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Serif", "Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-red = rgb("#E0292B")
#let c-blu = rgb("#2E8FD0")
#let c-ink = rgb("#1A1A1A")
#let c-grid = rgb("#BFBFBF")

#let ast = stroke(paint: c-ink, thickness: 1.0pt)
#let tickst = stroke(paint: c-ink, thickness: 0.8pt)

// 单个面板：几何 + 数据（`series` 为 (颜色, 点列, 标记类型, 误差列) 的数组）
//   x：0~1000；y：对数 5e-4 ~ 0.09
#let panel(x0, y0, x1, y1, leg-labels, series-list, leg-pos) = {
  let lx(v) = x0 + v * (x1 - x0) / 1000
  let ylo = calc.log(5.0e-4, base: 10)
  let yhi = calc.log(0.09, base: 10)
  let ly(v) = y1 - (calc.log(v, base: 10) - ylo) / (yhi - ylo) * (y1 - y0)

  // 网格：纵向每 100；横向主刻度 1e-3、1e-2（次刻度 2~9）
  for k in range(1, 10) {
    draw.line(P(lx(k * 100), y0), P(lx(k * 100), y1), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  for e in (1e-3, 1e-2) {
    draw.line(P(x0, ly(e)), P(x1, ly(e)), stroke: stroke(paint: c-grid, thickness: 0.8pt))
  }
  // 次刻度（仅左右轴上的短刻度，不画横线）
  for base in (1e-4, 1e-3, 1e-2) {
    for m in range(2, 10) {
      let v = base * m
      if v > 5.5e-4 and v < 0.085 {
        let y = ly(v)
        draw.line(P(x0, y), P(x0 + 4, y), stroke: tickst)
        draw.line(P(x1 - 4, y), P(x1, y), stroke: tickst)
      }
    }
  }
  // 边框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: ast)
  // x 刻度与数字（0,200,...,1000）
  for k in range(0, 6) {
    let x = lx(k * 200)
    draw.line(P(x, y1), P(x, y1 + 7), stroke: tickst)
    draw.line(P(x, y0), P(x, y0 - 7), stroke: tickst)
    draw.content(P(x, y1 + 21), text(size: 8.6pt)[#str(k * 200)], anchor: "center")
  }
  // y 主刻度数字（10^-2、10^-3）
  for (e, lab) in ((1e-2, [10#super[−2]]), (1e-3, [10#super[−3]])) {
    draw.line(P(x0, ly(e)), P(x0 - 7, ly(e)), stroke: tickst)
    draw.content(P(x0 - 11, ly(e)), text(size: 8.6pt)[#lab], anchor: "east")
  }
  // 轴标签
  draw.content(P(x0 - 64, (y0 + y1) / 2), rotate(-90deg, reflow: true, text(size: 9.6pt)[MAE#sub[i]]), anchor: "center")
  draw.content(P((x0 + x1) / 2, y1 + 46), text(size: 9.6pt)[training sample size], anchor: "center")

  // 误差棒与数据序列
  for (col, pts, kind, errs) in series-list {
    // 误差棒
    for (i, p) in pts.enumerate() {
      let x = lx(p.at(0))
      let y = ly(p.at(1))
      let e = if i < errs.len() { errs.at(i) } else { 1.0 }
      let ya = ly(calc.min(p.at(1) * e, 0.085))
      let yb = ly(calc.max(p.at(1) / e, 5.5e-4))
      draw.line(P(x, ya), P(x, yb), stroke: stroke(paint: col, thickness: 0.9pt))
      draw.line(P(x - 4, ya), P(x + 4, ya), stroke: stroke(paint: col, thickness: 0.9pt))
      draw.line(P(x - 4, yb), P(x + 4, yb), stroke: stroke(paint: col, thickness: 0.9pt))
    }
    // 连线
    draw.line(..pts.map(p => P(lx(p.at(0)), ly(p.at(1)))), stroke: stroke(paint: col, thickness: 1.1pt))
    // 标记
    for p in pts {
      let x = lx(p.at(0))
      let y = ly(p.at(1))
      if kind == "x" {
        draw.line(P(x - 4, y - 4), P(x + 4, y + 4), stroke: stroke(paint: col, thickness: 1.3pt))
        draw.line(P(x - 4, y + 4), P(x + 4, y - 4), stroke: stroke(paint: col, thickness: 1.3pt))
      } else if kind == "plus" {
        draw.line(P(x - 5, y), P(x + 5, y), stroke: stroke(paint: col, thickness: 1.3pt))
        draw.line(P(x, y - 5), P(x, y + 5), stroke: stroke(paint: col, thickness: 1.3pt))
      } else if kind == "sq" {
        draw.rect(P(x - 3.2, y - 3.2), P(x + 3.2, y + 3.2), fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
      } else if kind == "dia" {
        draw.line(P(x, y - 4.5), P(x + 4.5, y), P(x, y + 4.5), P(x - 4.5, y), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
      } else if kind == "star" {
        draw.line(P(x - 5, y), P(x + 5, y), stroke: stroke(paint: col, thickness: 1.2pt))
        draw.line(P(x, y - 5), P(x, y + 5), stroke: stroke(paint: col, thickness: 1.2pt))
        draw.line(P(x - 3.5, y - 3.5), P(x + 3.5, y + 3.5), stroke: stroke(paint: col, thickness: 1.1pt))
        draw.line(P(x - 3.5, y + 3.5), P(x + 3.5, y - 3.5), stroke: stroke(paint: col, thickness: 1.1pt))
      } else if kind == "circ" {
        draw.circle(P(x, y), radius: 4.2 * u, fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
      }
    }
  }

  // 图例框（面板内右上或左上）
  let (lx0, ly0, lx1, ly1) = leg-pos
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: white, stroke: ast, radius: 6 * u)
  for (i, (col, lab, kind)) in leg-labels.enumerate() {
    let cy = ly0 + 18 + i * 24
    let cx = lx0 + 30
    draw.line(P(lx0 + 14, cy), P(lx0 + 48, cy), stroke: stroke(paint: col, thickness: 1.1pt))
    if kind == "x" {
      draw.line(P(cx - 4, cy - 4), P(cx + 4, cy + 4), stroke: stroke(paint: col, thickness: 1.3pt))
      draw.line(P(cx - 4, cy + 4), P(cx + 4, cy - 4), stroke: stroke(paint: col, thickness: 1.3pt))
    } else if kind == "plus" {
      draw.line(P(cx - 5, cy), P(cx + 5, cy), stroke: stroke(paint: col, thickness: 1.3pt))
      draw.line(P(cx, cy - 5), P(cx, cy + 5), stroke: stroke(paint: col, thickness: 1.3pt))
    } else if kind == "sq" {
      draw.rect(P(cx - 3.2, cy - 3.2), P(cx + 3.2, cy + 3.2), fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
    } else if kind == "dia" {
      draw.line(P(cx, cy - 4.5), P(cx + 4.5, cy), P(cx, cy + 4.5), P(cx - 4.5, cy), close: true, fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
    } else if kind == "star" {
      draw.line(P(cx - 5, cy), P(cx + 5, cy), stroke: stroke(paint: col, thickness: 1.2pt))
      draw.line(P(cx, cy - 5), P(cx, cy + 5), stroke: stroke(paint: col, thickness: 1.2pt))
      draw.line(P(cx - 3.5, cy - 3.5), P(cx + 3.5, cy + 3.5), stroke: stroke(paint: col, thickness: 1.1pt))
      draw.line(P(cx - 3.5, cy + 3.5), P(cx + 3.5, cy - 3.5), stroke: stroke(paint: col, thickness: 1.1pt))
    } else if kind == "circ" {
      draw.circle(P(cx, cy), radius: 4.2 * u, fill: white, stroke: stroke(paint: col, thickness: 1.3pt))
    }
    draw.content(P(lx0 + 54, cy), text(size: 8.2pt)[#lab], anchor: "west")
  }
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let xs = (10, 20, 30, 40, 50, 75, 100, 125, 150, 250, 360, 500, 720, 1000)
  let mk(ys) = xs.slice(0, ys.len()).enumerate().map(((i, x)) => (x, ys.at(i)))

  // ---------- 左上：K_{n-decane} ----------
  panel(80, 13, 507, 347,
    ((c-red, [LHS: K#sub[n-decane]], "plus"), (c-blu, [Adaptive: K#sub[n-decane]], "x")),
    (
      (c-red, mk((0.015, 0.013, 0.012, 0.011, 0.011, 0.0085, 0.0075, 0.0095, 0.0075, 0.0032, 0.0026, 0.0022, 0.0018, 0.0011)), "plus", (1.5, 1.4, 1.5, 1.4, 1.5, 1.6, 1.4, 1.8, 1.5, 1.5, 1.4, 1.5, 1.4, 1.3)),
      (c-blu, mk((0.019, 0.0125, 0.009, 0.011, 0.008, 0.0105, 0.0065, 0.0060, 0.0048, 0.0025, 0.0016, 0.00105, 0.00085)), "x", (1.5, 1.5, 1.5, 1.6, 1.8, 1.6, 1.5, 1.4, 1.5, 1.5, 1.4, 1.4, 1.4)),
    ),
    (252, 28, 456, 82),
  )

  // ---------- 右上：K_{DMF} ----------
  panel(593, 13, 1020, 347,
    ((c-red, [LHS: K#sub[DMF]], "sq"), (c-blu, [Adaptive: K#sub[DMF]], "dia")),
    (
      (c-red, mk((0.016, 0.013, 0.011, 0.0095, 0.0085, 0.008, 0.0065, 0.0068, 0.0055, 0.0048, 0.0042, 0.0040, 0.0043, 0.0012)), "sq", (1.4, 1.4, 1.4, 1.6, 1.5, 1.5, 1.4, 1.6, 1.5, 1.4, 1.4, 1.5, 1.4, 1.4)),
      (c-blu, mk((0.015, 0.0115, 0.0095, 0.0075, 0.0065, 0.0045, 0.0055, 0.0042, 0.0037, 0.0022, 0.0016, 0.0015, 0.0013)), "dia", (1.5, 1.5, 1.5, 1.4, 1.4, 1.5, 1.4, 1.5, 1.5, 1.5, 1.4, 1.4, 1.6)),
    ),
    (757, 25, 1017, 78),
  )

  // ---------- 左下：K_{1-dodecene} ----------
  panel(80, 442, 507, 775,
    ((c-red, [LHS: K#sub[1-dodecene]], "star"), (c-blu, [Adaptive: K#sub[1-dodecene]], "circ")),
    (
      (c-red, mk((0.018, 0.012, 0.009, 0.006, 0.009, 0.0065, 0.0082, 0.0075, 0.005, 0.0028, 0.0023, 0.0020, 0.0018, 0.0010)), "star", (1.4, 1.4, 1.3, 1.5, 1.4, 1.4, 1.5, 1.4, 1.5, 1.5, 1.4, 1.5, 1.4, 1.3)),
      (c-blu, mk((0.016, 0.013, 0.0075, 0.006, 0.0085, 0.0042, 0.0055, 0.0035, 0.0045, 0.0020, 0.0014, 0.0010, 0.0008)), "circ", (1.4, 1.4, 1.4, 1.4, 1.4, 1.5, 1.4, 1.5, 1.4, 1.5, 1.4, 1.4, 1.5)),
    ),
    (252, 472, 496, 526),
  )
})
