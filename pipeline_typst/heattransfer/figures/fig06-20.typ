// 图 6.20 水流过恒热流平板时跨越转变区的努塞尔数（Žukauskas–Šlančiauskas 数据）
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
#let pent(X, Y, fill: white, sz: 12, col: rgb("#222")) = {
  let pts = ()
  for k in range(0, 5) {
    let a = -calc.pi / 2 + 2 * calc.pi * k / 5
    pts.push((X + sz * calc.cos(a), Y + sz * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + col)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Re_x ∈ [4e3, 4e5]，Nu_x ∈ [4e1, 4e3]
  let x0 = 170.0
  let x1 = 1560.0
  let yt = 20.0
  let yb = 1205.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 3.6) / 2.0
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - 1.6) / 2.0
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.4pt)
  // 刻度
  for p in (4, 5) {
    let x = X(calc.pow(10, p))
    draw.line(P(x, yb), P(x, yb - 30), stroke: 2.0pt)
    draw.line(P(x, yt), P(x, yt + 30), stroke: 2.0pt)
    L(x, yb + 45, $10^#p$, size: 18pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, p - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 18), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 18), stroke: 1.4pt)
      }
    }
  }
  for p in (2, 3) {
    let y = Y(calc.pow(10, p))
    draw.line(P(x0, y), P(x0 + 30, y), stroke: 2.0pt)
    draw.line(P(x1, y), P(x1 - 30, y), stroke: 2.0pt)
    L(x0 - 65, y + 4, $10^#p$, size: 18pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, p - 1))
      if ym > yt + 5 and ym < yb - 5 {
        draw.line(P(x0, ym), P(x0 + 18, ym), stroke: 1.4pt)
        draw.line(P(x1, ym), P(x1 - 18, ym), stroke: 1.4pt)
      }
    }
  }
  L(38, (yt + yb) / 2, [努塞尔数 $"Nu"_x$], size: 18pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 115, [雷诺数 $"Re"_x$], size: 18pt)
  // 层流线：Nu = 0.4587 Re^0.5 Pr^1/3
  let purple = rgb("#4a1a8a")
  let laminar = ()
  for i in range(0, 101) {
    let lr = 3.6 + 1.5 * i / 100.0
    let r = calc.pow(10, lr)
    let nn = 0.4587 * calc.sqrt(r) * calc.pow(6.6, 1.0 / 3.0)
    laminar = laminar + (P(X(r), Y(nn)),)
  }
  draw.line(..laminar, stroke: 3.0pt + purple)
  // 湍流线（红）：Eqn.(6.111) with eqn.(6.102)
  let red = rgb("#a4161a")
  let turb = ()
  for i in range(0, 61) {
    let lr = 4.7 + 1.2 * i / 60.0
    let r = calc.pow(10, lr)
    let nn = 0.0296 * calc.pow(r, 0.8) * calc.pow(6.6, 0.6)
    turb = turb + (P(X(r), Y(nn)),)
  }
  draw.line(..turb, stroke: 3.0pt + red)
  // 转捩线（蓝 Eqn.6.117）
  let blue = rgb("#2038a8")
  let trans = ()
  for i in range(0, 41) {
    let lr = 4.65 + 0.5 * i / 40.0
    let r = calc.pow(10, lr)
    let nn = 0.0296 * calc.pow(r, 0.8) * calc.pow(6.6, 0.6) * (1 - 0.9 * calc.exp(-(lr - 4.65) * 9))
    trans = trans + (P(X(r), Y(nn)),)
  }
  draw.line(..trans, stroke: 2.6pt + blue)
  // 虚线 Eqn(6.114b) 与 c = 1.75
  let dash1 = ()
  for i in range(0, 31) {
    let lr = 4.65 + 0.3 * i / 30.0
    let r = calc.pow(10, lr)
    let nn = 0.4587 * calc.sqrt(r) * calc.pow(6.6, 1.0 / 3.0) * calc.pow(r / 6.5e4, 0.35)
    dash1 = dash1 + (P(X(r), Y(nn)),)
  }
  draw.line(..dash1, stroke: 2.4pt + rgb("#111"), dash: (14pt, 9pt))
  L(830, 1020, [c = 1.75], size: 17pt, rot: 68deg)
  // 数据点：五边形（灰填充与白填充）
  let data = (
    (2.0e4, 55, false), (2.6e4, 48, true), (9.0e3, 68, true), (9.5e3, 66, false),
    (1.0e4, 86, true), (1.05e4, 85, false), (3.4e4, 140, true), (3.5e4, 140, false),
    (5.0e4, 190, true), (5.1e4, 190, false), (5.9e4, 215, true), (5.9e4, 210, false),
    (6.0e4, 225, true), (6.1e4, 205, false), (6.25e4, 235, true), (6.3e4, 205, false),
    (6.9e4, 250, true), (7.0e4, 330, true), (7.2e4, 250, false), (7.4e4, 300, true),
    (7.8e4, 390, true), (8.2e4, 440, true), (8.8e4, 480, true), (9.3e4, 520, true),
    (9.8e4, 560, true), (1.05e5, 650, true), (1.1e5, 690, true), (1.15e5, 760, true),
    (1.2e5, 830, true), (1.25e5, 880, true), (1.3e5, 940, true), (1.38e5, 1000, true),
    (1.42e5, 1100, true), (1.48e5, 1180, true), (1.55e5, 1250, true), (1.62e5, 1380, true),
  )
  for d in data {
    pent(X(d.at(0)), Y(d.at(1)), fill: if d.at(2) { rgb("#9a9a9a") } else { white }, sz: 12)
  }
  // 标注 laminar 与 turbulent
  L(620, 1000, [层流], size: 18pt, rot: -34deg)
  L(955, 480, [湍流], size: 18pt, rot: -33deg)
  // 图例（左上）
  let lx = 260.0
  let ly = 45.0
  let lh = 52.0
  draw.line(P(lx, ly), P(lx + 110, ly), stroke: 2.6pt + blue)
  L(lx + 128, ly, [式 (6.117)，$"Re"_l = 68000, c = 1.75$], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + lh), P(lx + 110, ly + lh), stroke: 2.6pt + red)
  L(lx + 128, ly + lh, [式 (6.111) 与式 (6.102)], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 2 * lh), P(lx + 110, ly + 2 * lh), stroke: 2.6pt + purple)
  L(lx + 128, ly + 2 * lh, $"Nu"_"lam" = 0.4587 "Re"^(1\/2) "Pr"^(1\/3)$, size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 3 * lh), P(lx + 110, ly + 3 * lh), stroke: 2.2pt + rgb("#111"), dash: (12pt, 8pt))
  L(lx + 128, ly + 3 * lh, [式 (6.114b)], size: 17pt, anchor: "start")
  pent(lx + 55, ly + 4 * lh, fill: rgb("#9a9a9a"), sz: 12)
  L(lx + 128, ly + 4 * lh, [Ž&&Š, Tab. 22, Run 7], size: 17pt, anchor: "start")
  pent(lx + 55, ly + 5 * lh, fill: white, sz: 12)
  L(lx + 128, ly + 5 * lh, [Ž&&Š, Tab. 22, Run 8], size: 17pt, anchor: "start")
  // 右下角说明
  draw.rect(P(1075, 1000), P(1450, 1125), stroke: 2.2pt, fill: white)
  L(1262, 1040, [Pr = 6.6（水）], size: 17pt)
  L(1262, 1090, [$q_w$ = 常数], size: 17pt)
})
