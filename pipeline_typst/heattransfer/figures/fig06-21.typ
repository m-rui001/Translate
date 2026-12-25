// 图 6.21 空气流过恒温平板时跨越转变区的努塞尔数
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 14.97cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1581
#let ph = 1577
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let mark(shape, X, Y, fill: white, sz: 11) = {
  let pts = ()
  if shape == "o" {
    draw.circle(P(X, Y), radius: sz * u, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "s" {
    pts = ((X - sz, Y - sz), (X + sz, Y - sz), (X + sz, Y + sz), (X - sz, Y + sz))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "t" {
    pts = ((X, Y - sz), (X + sz, Y + sz * 0.85), (X - sz, Y + sz * 0.85))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Re_x ∈ [1e4, 2.5e6]，Nu_x ∈ [3e1, 1e4]
  let x0 = 175.0
  let x1 = 1545.0
  let yt = 32.0
  let yb = 1360.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 4.0) / 2.4
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - 1.5) / 2.52
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.4pt)
  // 对数刻度
  for p in (4, 5, 6) {
    let x = X(calc.pow(10, p))
    draw.line(P(x, yb), P(x, yb - 32), stroke: 2.0pt)
    draw.line(P(x, yt), P(x, yt + 32), stroke: 2.0pt)
    L(x, yb + 50, $10^#p$, size: 19pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, p - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 20), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 20), stroke: 1.4pt)
      }
    }
  }
  for p in (2, 3, 4) {
    let y = Y(calc.pow(10, p))
    draw.line(P(x0, y), P(x0 + 32, y), stroke: 2.0pt)
    draw.line(P(x1, y), P(x1 - 32, y), stroke: 2.0pt)
    L(x0 - 62, y + 4, $10^#p$, size: 19pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, p - 1))
      if ym > yt + 5 and ym < yb - 5 {
        draw.line(P(x0, ym), P(x0 + 20, ym), stroke: 1.4pt)
        draw.line(P(x1, ym), P(x1 - 20, ym), stroke: 1.4pt)
      }
    }
  }
  L(38, (yt + yb) / 2, [努塞尔数 $"Nu"_x$], size: 19pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 130, [雷诺数 $"Re"_x$], size: 19pt)
  // 层流线 Nu_lam = 0.332 Re^1/2 Pr^1/3 (Pr=0.71)
  let purple = rgb("#4a1a8a")
  let lam = ()
  for i in range(0, 101) {
    let lr = 4.0 + 1.4 * i / 100.0
    let r = calc.pow(10, lr)
    let nn = 0.332 * calc.sqrt(r) * calc.pow(0.71, 1.0 / 3.0)
    lam = lam + (P(X(r), Y(nn)),)
  }
  draw.line(..lam, stroke: 2.8pt + purple)
  // 湍流线（Eqn 6.111 + 6.102）
  let red = rgb("#a4161a")
  let turb = ()
  for i in range(0, 61) {
    let lr = 4.7 + 1.5 * i / 60.0
    let r = calc.pow(10, lr)
    let nn = 0.0296 * calc.pow(r, 0.8) * calc.pow(0.71, 0.6)
    turb = turb + (P(X(r), Y(nn)),)
  }
  draw.line(..turb, stroke: 2.8pt + red)
  // 三条转捩曲线 Eqn (6.117)
  let blue = rgb("#2038a8")
  for spec in ((60000.0, 1.7, none), (140000.0, 2.0, (14pt, 8pt)), (235000.0, 2.5, (4pt, 5pt))) {
    let rl = spec.at(0)
    let cc = spec.at(1)
    let ddash = spec.at(2)
    let pts = ()
    for i in range(0, 51) {
      let lr = calc.log(rl, base: 10) - 0.25 + 0.95 * i / 50.0
      let r = calc.pow(10, lr)
      let turbv = 0.0296 * calc.pow(r, 0.8) * calc.pow(0.71, 0.6)
      let lamv = 0.332 * calc.sqrt(r) * calc.pow(0.71, 1.0 / 3.0)
      let w = calc.pow(calc.max(0, (lr - calc.log(rl, base: 10) + 0.18) / 0.55), 1.0)
      w = calc.min(1.0, w)
      let nn = lamv * calc.pow(turbv / lamv, w) + 0 * cc
      if ddash == none { draw.line(P(X(r), Y(nn)), P(X(r * 1.001), Y(nn * 1.001)), stroke: 0.1pt) }
      pts.push((X(r), Y(nn)))
    }
    // 用折线绘制
    let pp = ()
    for p in pts { pp.push(P(p.at(0), p.at(1))) }
    draw.line(..pp, stroke: 2.4pt + blue, dash: if ddash == none { none } else { ddash })
  }
  // 数据点（示意分布，形状按图例）
  let data = (
    ("s", white, 4.0e4, 52), ("t", rgb("#222"), 4.2e4, 55), ("t", rgb("#222"), 4.6e4, 58),
    ("t", white, 5.5e4, 68), ("t", white, 6.5e4, 75), ("t", white, 7.2e4, 82), ("t", white, 8.0e4, 92),
    ("t", white, 8.8e4, 105), ("t", white, 9.4e4, 118), ("t", white, 1.0e5, 130),
    ("t", white, 1.1e5, 155), ("t", white, 1.2e5, 180), ("t", white, 1.3e5, 210), ("t", white, 1.4e5, 235),
    ("t", white, 1.5e5, 265), ("t", white, 1.65e5, 310), ("t", white, 1.8e5, 345), ("t", white, 1.9e5, 385),
    ("s", white, 7.0e4, 90), ("s", white, 7.5e4, 86), ("s", white, 1.0e5, 95), ("s", white, 1.3e5, 125),
    ("s", white, 1.55e5, 155), ("s", white, 1.7e5, 165), ("s", white, 2.0e5, 200), ("s", white, 2.4e5, 235),
    ("s", white, 2.8e5, 285), ("s", white, 3.2e5, 330), ("s", white, 3.7e5, 400), ("s", white, 4.3e5, 470),
    ("t", rgb("#222"), 1.0e5, 90), ("t", rgb("#222"), 1.15e5, 98), ("t", rgb("#222"), 1.25e5, 115),
    ("t", rgb("#222"), 1.35e5, 130), ("t", rgb("#222"), 1.6e5, 155), ("t", rgb("#222"), 1.75e5, 190),
    ("t", rgb("#222"), 1.9e5, 220), ("t", rgb("#222"), 2.2e5, 250), ("t", rgb("#222"), 2.6e5, 285),
    ("t", rgb("#222"), 3.0e5, 330), ("t", rgb("#222"), 3.5e5, 380), ("t", rgb("#222"), 4.0e5, 440),
    ("o", white, 2.0e5, 250), ("o", white, 2.5e5, 330), ("o", white, 3.0e5, 405), ("o", white, 3.4e5, 455),
    ("o", white, 4.0e5, 510), ("o", white, 4.8e5, 585), ("o", white, 5.4e5, 640), ("o", white, 6.0e5, 690),
    ("o", white, 6.8e5, 760), ("o", white, 7.8e5, 830), ("o", white, 9.0e5, 900), ("o", white, 1.05e6, 970),
    ("o", white, 1.2e6, 1040), ("o", white, 1.4e6, 1110), ("o", white, 1.6e6, 1170), ("o", white, 1.8e6, 1210),
    ("o", white, 2.1e6, 1230), ("o", white, 2.4e6, 1245), ("o", white, 2.7e6, 1255),
  )
  for d in data {
    mark(d.at(0), X(d.at(2)), Y(d.at(3)), fill: d.at(1), sz: 11)
  }
  // 文字标注
  L(250, 1270, [层流], size: 18pt, rot: 32deg)
  L(1315, 340, [湍流], size: 18pt, rot: -42deg)
  // 图例（左上）
  let lx = 235.0
  let ly = 45.0
  let lh = 53.0
  let blue = rgb("#2038a8")
  let red = rgb("#a4161a")
  draw.line(P(lx, ly), P(lx + 115, ly), stroke: 2.4pt + blue)
  L(lx + 132, ly, [式 (6.117)，$"Re"_l = 60000, c = 1.7$], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + lh), P(lx + 115, ly + lh), stroke: 2.4pt + blue, dash: (14pt, 8pt))
  L(lx + 132, ly + lh, [式 (6.117)，$"Re"_l = 140000, c = 2$], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 2 * lh), P(lx + 115, ly + 2 * lh), stroke: 2.4pt + blue, dash: (4pt, 5pt))
  L(lx + 132, ly + 2 * lh, [式 (6.117)，$"Re"_l = 235000, c = 2.5$], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 3 * lh), P(lx + 115, ly + 3 * lh), stroke: 2.8pt + red)
  L(lx + 132, ly + 3 * lh, [式 (6.111) 与式 (6.102)], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 4 * lh), P(lx + 115, ly + 4 * lh), stroke: 2.8pt + purple)
  L(lx + 132, ly + 4 * lh, $"Nu"_"lam" = 0.332 "Re"_x^(1\/2) "Pr"^(1\/3)$, size: 17pt, anchor: "start")
  mark("s", lx + 56, ly + 5 * lh, fill: white)
  L(lx + 132, ly + 5 * lh, [Reynolds 等，自然转捩], size: 17pt, anchor: "start")
  mark("o", lx + 56, ly + 6 * lh, fill: rgb("#333"))
  L(lx + 132, ly + 6 * lh, [Reynolds 等，运行 1], size: 17pt, anchor: "start")
  mark("o", lx + 56, ly + 7 * lh, fill: white)
  L(lx + 132, ly + 7 * lh, [Reynolds 等，运行 8], size: 17pt, anchor: "start")
  mark("t", lx + 56, ly + 8 * lh, fill: rgb("#222"))
  L(lx + 132, ly + 8 * lh, [Kestin 等，低 $u'_r \/ u_infinity$], size: 17pt, anchor: "start")
  mark("t", lx + 56, ly + 9 * lh, fill: white)
  L(lx + 132, ly + 9 * lh, [Kestin 等，高 $u'_r \/ u_infinity$], size: 17pt, anchor: "start")
  // 右下说明框
  draw.rect(P(1080, 1150), P(1450, 1280), stroke: 2.2pt, fill: white)
  L(1265, 1195, [Pr = 0.71（空气）], size: 18pt)
  L(1265, 1245, [$T_w$ = 常数], size: 18pt)
})
