// 图 6.19 式 (6.111) 与空气实验数据的比较（Nu_x 随 Re_x 变化）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 13.21cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1580
#let ph = 1392
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
// 标记辅助
#let mark(shape, X, Y, fill: white, sz: 11, col: rgb("#222")) = {
  let pts = ()
  if shape == "o" {
    draw.circle(P(X, Y), radius: sz * u, fill: fill, stroke: 1.5pt + col)
  } else if shape == "d" {
    pts = ((X, Y - sz), (X + sz, Y), (X, Y + sz), (X - sz, Y))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.5pt + col)
  } else if shape == "s" {
    pts = ((X - sz * 0.85, Y - sz * 0.85), (X + sz * 0.85, Y - sz * 0.85), (X + sz * 0.85, Y + sz * 0.85), (X - sz * 0.85, Y + sz * 0.85))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.5pt + col)
  } else if shape == "t" {
    pts = ((X, Y - sz), (X + sz, Y + sz * 0.8), (X - sz, Y + sz * 0.8))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.5pt + col)
  } else if shape == "l" {
    pts = ((X - sz, Y - sz), (X + sz * 0.7, Y), (X - sz, Y + sz))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.5pt + col)
  } else if shape == "p" {
    pts = ()
    for k in range(0, 5) {
      let a = -calc.pi / 2 + 2 * calc.pi * k / 5
      pts.push((X + sz * calc.cos(a), Y + sz * calc.sin(a)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.5pt + col)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Re_x ∈ [4e4, 1e7]，Nu_x ∈ [1e2, 1e4]
  let x0 = 172.0
  let x1 = 1420.0
  let yt = 70.0
  let yb = 1215.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 4.6) / 2.4
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - 2.0) / 2.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.4pt)
  // 对数刻度与网格
  for p in range(5, 8) {
    let x = X(calc.pow(10, p))
    draw.line(P(x, yb), P(x, yb - 30), stroke: 2.0pt)
    draw.line(P(x, yt), P(x, yt + 30), stroke: 2.0pt)
    L(x, yb + 45, $10^#p$, size: 18pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, p - 1))
      if xm > x0 and xm < x1 {
        draw.line(P(xm, yb), P(xm, yb - 18), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 18), stroke: 1.4pt)
      }
    }
  }
  for p in (2, 3, 4) {
    let y = Y(calc.pow(10, p))
    draw.line(P(x0, y), P(x0 + 30, y), stroke: 2.0pt)
    draw.line(P(x1, y), P(x1 - 30, y), stroke: 2.0pt)
    L(x0 - 65, y + 4, $10^#p$, size: 18pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, p - 1))
      if ym > yt and ym < yb {
        draw.line(P(x0, ym), P(x0 + 18, ym), stroke: 1.4pt)
        draw.line(P(x1, ym), P(x1 - 18, ym), stroke: 1.4pt)
      }
    }
  }
  L(38, (yt + yb) / 2, [努塞尔数 $"Nu"_x$], size: 18pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 115, [雷诺数 $"Re"_x$], size: 18pt)
  // 相关式 Eqn.(6.111)+eqn(6.102)：Nu = 0.0296 Re^0.8 Pr^0.6（Pr=0.71）
  let red = rgb("#a4161a")
  let nus(r) = 0.0296 * calc.pow(r, 0.8) * calc.pow(0.71, 0.6)
  let line = ()
  for i in range(0, 81) {
    let lr = 4.6 + 2.3 * i / 80.0
    let r = calc.pow(10, lr)
    line = line + (P(X(r), Y(nus(r))),)
  }
  draw.line(..line, stroke: 2.6pt + red)
  // ±15% 虚线
  for fac in (0.85, 1.15) {
    let dl = ()
    for i in range(0, 61) {
      let lr = 4.7 + 2.2 * i / 60.0
      let r = calc.pow(10, lr)
      dl = dl + (P(X(r), Y(nus(r) * fac)),)
    }
    draw.line(..dl, stroke: 2.0pt + red, dash: (13pt, 8pt))
  }
  L(330, 1030, [±15%], size: 17pt, rot: 45deg)
  // ===== 图例 =====
  let ly = 90.0
  let lh = 53.0
  let lx = 300.0
  // 1 红色线
  draw.line(P(lx, ly), P(lx + 120, ly), stroke: 2.6pt + red)
  L(lx + 140, ly, [式 (6.111) 与式 (6.102)], size: 16pt, anchor: "start")
  // 2..12 标记项
  let items = (
    ("o", rgb("#6f7fc4"), "Seban 与 Doughty"),
    ("o", rgb("#e8e2c8"), "Reynolds 等，运行 1"),
    ("o", white, "Reynolds et al., Runs 2–4"),
    ("o", rgb("#e8e2c8"), "Reynolds et al., Runs 5–7"),
    ("o", white, "Reynolds 等，运行 8"),
    ("d", white, "Junkhan & Serovy, high u′_r/u∞"),
    ("t", rgb("#333"), "Kestin et al., low u′_r/u∞"),
    ("t", white, "Kestin et al., high u′_r/u∞"),
    ("p", rgb("#e07a2e"), "Blair, u′_r/u∞ ≃ 0.25%"),
    ("l", red, "Blair, u′_r/u∞ ≃ 1.0%"),
    ("d", rgb("#e04a1a"), "Blair, u′_r/u∞ ≃ 2.0%"),
  )
  for i in range(0, items.len()) {
    let it = items.at(i)
    let yy = ly + (i + 1) * lh
    mark(it.at(0), lx + 56, yy, fill: it.at(1), sz: 10, col: if it.at(0) in ("d", "l") { red } else { rgb("#222") })
    L(lx + 140, yy, if it.at(0) == "o" or it.at(0) == "d" or it.at(0) == "t" or it.at(0) == "p" or it.at(0) == "l" { it.at(2) } else { it.at(2) }, size: 16pt, anchor: "start")
  }
  // 数据点（沿相关线分布，形状/颜色与图例对应）
  let pts = (
    ("o", rgb("#6f7fc4"), 4.8e5, 0.96), ("o", rgb("#6f7fc4"), 6.2e5, 1.04), ("o", rgb("#6f7fc4"), 7.2e5, 1.02),
    ("o", rgb("#6f7fc4"), 8.5e5, 1.03), ("o", rgb("#6f7fc4"), 1.0e6, 1.05), ("o", rgb("#6f7fc4"), 1.2e6, 0.99),
    ("o", rgb("#6f7fc4"), 1.4e6, 1.02), ("o", rgb("#6f7fc4"), 6.9e5, 0.98), ("o", rgb("#6f7fc4"), 3.2e6, 1.02),
    ("o", white, 1.9e5, 0.93), ("o", white, 2.1e5, 0.98), ("o", white, 2.4e5, 1.0), ("o", white, 3.0e5, 0.94),
    ("o", white, 4.0e5, 0.99), ("o", white, 4.4e5, 1.03), ("o", rgb("#e8e2c8"), 5.5e5, 1.0),
    ("o", rgb("#e8e2c8"), 6.8e5, 0.94), ("o", rgb("#e8e2c8"), 8.0e5, 0.97), ("o", rgb("#e8e2c8"), 9.6e5, 1.03),
    ("o", rgb("#e8e2c8"), 1.1e6, 1.0), ("o", rgb("#e8e2c8"), 1.8e6, 1.02), ("o", rgb("#e8e2c8"), 2.5e6, 1.0),
    ("d", white, 1.8e5, 0.94), ("d", white, 2.2e5, 0.97), ("d", white, 2.6e5, 0.99), ("d", white, 3.6e5, 0.95),
    ("d", white, 4.8e5, 0.97), ("d", white, 6.5e5, 0.99),
    ("t", rgb("#333"), 6.0e5, 1.0), ("t", white, 7.8e5, 1.0), ("t", white, 9.0e5, 1.01), ("t", white, 1.5e6, 1.0),
    ("p", rgb("#e07a2e"), 4.0e5, 0.9), ("p", rgb("#e07a2e"), 5.0e5, 0.95), ("p", rgb("#e07a2e"), 6.0e5, 0.98),
    ("p", rgb("#e07a2e"), 8.0e5, 1.0), ("p", rgb("#e07a2e"), 9.5e5, 1.0), ("p", rgb("#e07a2e"), 1.2e6, 1.0),
    ("p", rgb("#e07a2e"), 1.6e6, 1.01), ("p", rgb("#e07a2e"), 2.0e6, 1.02), ("p", rgb("#e07a2e"), 2.6e6, 1.02),
    ("p", rgb("#e07a2e"), 3.0e6, 1.03), ("p", rgb("#e07a2e"), 4.5e5, 0.93), ("p", rgb("#e04a1a"), 3.5e5, 0.93),
    ("d", rgb("#e04a1a"), 4.9e5, 0.93), ("d", rgb("#e04a1a"), 6.1e5, 0.96), ("d", rgb("#e04a1a"), 7.1e5, 0.97),
    ("d", rgb("#e04a1a"), 8.2e5, 0.98), ("l", red, 9.6e5, 0.99), ("l", red, 1.1e6, 1.0),
  )
  for d in pts {
    let rr = d.at(2)
    let fac = d.at(3)
    // 将给定量转换成显示位置：若值小于 1e3 视为系数乘到相关线上
    let nx = if rr < 1e3 { calc.min(9.5e6, d.at(2) * 0) } else { rr }
    let ny = nus(rr) * fac
    // 若 x 坐标落在 1e3 以下，说明是 (Re 值在条目中直接给，纠正)
    mark(d.at(0), X(rr), Y(ny), fill: d.at(1), sz: 10, col: if d.at(0) in ("d", "l") { red } else { rgb("#222") })
  }
  // 右下角说明框
  draw.rect(P(1045, 1012), P(1392, 1135), stroke: 2.2pt, fill: white)
  L(1218, 1050, [Pr = 0.71（空气）], size: 17pt)
  L(1218, 1100, [$T_w$ 或 $q_w$ 恒定], size: 17pt)
})
