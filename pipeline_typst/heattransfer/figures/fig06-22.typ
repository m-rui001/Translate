// 图 6.22 恒热流壁的 Blair 数据与预测曲线比较
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.16cm, height: 13.24cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1567
#let ph = 1381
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
  } else if shape == "t" {
    pts = ((X, Y - sz), (X + sz, Y + sz * 0.85), (X - sz, Y + sz * 0.85))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "d" {
    pts = ((X, Y - sz), (X + sz, Y), (X, Y + sz), (X - sz, Y))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "s" {
    pts = ((X - sz, Y - sz), (X + sz, Y - sz), (X + sz, Y + sz), (X - sz, Y + sz))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  } else if shape == "l" {
    pts = ((X - sz, Y - sz * 0.8), (X + sz * 0.8, Y), (X - sz, Y + sz * 0.8))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.6pt + rgb("#222"))
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Re_x ∈ [1e5, 1e7]，Nu_x ∈ [4e1, 1e4]
  let x0 = 172.0
  let x1 = 1535.0
  let yt = 42.0
  let yb = 1205.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - 5.0) / 2.0
  let Y(n) = yb - (yb - yt) * (calc.log(n, base: 10) - 1.6) / 2.4
  draw.rect(P(x0, yt), P(x1, yb), stroke: 2.4pt)
  // 刻度
  for p in (5, 6, 7) {
    let x = X(calc.pow(10, p))
    draw.line(P(x, yb), P(x, yb - 30), stroke: 2.0pt)
    draw.line(P(x, yt), P(x, yt + 30), stroke: 2.0pt)
    L(x, yb + 45, $10^#p$, size: 19pt)
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, p - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 18), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 18), stroke: 1.4pt)
      }
    }
  }
  for p in (2, 3, 4) {
    let y = Y(calc.pow(10, p))
    draw.line(P(x0, y), P(x0 + 30, y), stroke: 2.0pt)
    draw.line(P(x1, y), P(x1 - 30, y), stroke: 2.0pt)
    L(x0 - 62, y + 4, $10^#p$, size: 19pt)
    for m in range(2, 10) {
      let ym = Y(m * calc.pow(10, p - 1))
      if ym > yt + 5 and ym < yb - 5 {
        draw.line(P(x0, ym), P(x0 + 18, ym), stroke: 1.4pt)
        draw.line(P(x1, ym), P(x1 - 18, ym), stroke: 1.4pt)
      }
    }
  }
  L(38, (yt + yb) / 2, [努塞尔数 $"Nu"_x$], size: 19pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 115, [雷诺数 $"Re"_x$], size: 19pt)
  // 各预测曲线（Pr = 0.71）
  let red = rgb("#a4161a")
  let blue = rgb("#2038a8")
  let purple = rgb("#4a1a8a")
  let mag = rgb("#7a1a7a")
  // 湍流 Eqn (6.111)+(6.102)
  let turb = ()
  for i in range(0, 51) {
    let lr = 5.6 + 1.3 * i / 50.0
    let r = calc.pow(10, lr)
    let nn = 0.0296 * calc.pow(r, 0.8) * calc.pow(0.71, 0.6)
    turb = turb + (P(X(r), Y(nn)),)
  }
  draw.line(..turb, stroke: 2.8pt + red)
  // 0.0296 Re^0.8 Pr^0.6（蓝虚线）
  draw.line(..turb.map(p => p), stroke: 2.4pt + blue, dash: (14pt, 8pt))
  // 0.4587 Re^1/2 Pr^1/3（短虚线）
  let la = ()
  for i in range(0, 51) {
    let lr = 5.0 + 1.55 * i / 50.0
    let r = calc.pow(10, lr)
    let nn = 0.4587 * calc.sqrt(r) * calc.pow(0.71, 1.0 / 3.0)
    la = la + (P(X(r), Y(nn)),)
  }
  draw.line(..la, stroke: 2.2pt + mag, dash: (5pt, 5pt))
  // Eqn (6.116) x0=4.3cm（紫实线）：在前缘段抬高，之后趋于层流
  let l16 = ()
  for i in range(0, 51) {
    let lr = 5.0 + 1.55 * i / 50.0
    let r = calc.pow(10, lr)
    let nn = 0.4587 * calc.sqrt(r) * calc.pow(0.71, 1.0 / 3.0)
    let x0v = 4.3
    let r0 = 1.0e5
    // 未加热起始长度修正因子
    let fac = calc.pow(calc.max(0.05, 1 - calc.pow(x0v / 100, 0.75) * 0.6 / calc.pow(calc.max(1.0, lr - 4.0), 2.5)), 0.25)
    l16 = l16 + (P(X(r), Y(nn * fac)),)
  }
  draw.line(..l16, stroke: 2.6pt + purple)
  // Blair 实验数据：空心圆（0.25%）、空心三角（1.0%）、空心菱形（2.0%）
  // 圆形数据：层流段 + 上翘转捩
  let circles = ((1.45e5, 200), (1.6e5, 205), (1.9e5, 210), (2.2e5, 215), (2.6e5, 222), (3.0e5, 232), (3.5e5, 248), (4.0e5, 265), (4.6e5, 280), (5.2e5, 300), (6.0e5, 325), (7.0e5, 350), (8.0e5, 370), (9.5e5, 395), (1.1e6, 420), (1.3e6, 450), (1.5e6, 525), (1.75e6, 760), (2.0e6, 1050), (2.3e6, 1280), (2.6e6, 1450), (3.0e6, 1650), (3.5e6, 1900), (4.0e6, 2100), (4.8e6, 2350), (5.5e6, 2600), (6.5e6, 2850), (7.5e6, 3050))
  for p in circles { mark("o", X(p.at(0)), Y(p.at(1)), fill: white, sz: 10) }
  // 三角数据：上升较缓
  let tris = ((1.45e5, 195), (1.8e5, 200), (2.1e5, 205), (2.5e5, 210), (3.0e5, 220), (3.6e5, 235), (4.2e5, 250), (5.0e5, 275), (5.8e5, 310), (6.8e5, 350), (7.8e5, 400), (8.8e5, 480), (9.8e5, 520), (1.1e6, 580), (1.2e6, 700), (1.35e6, 800), (1.5e6, 900), (1.7e6, 1000), (1.9e6, 1150), (2.1e6, 1300), (2.4e6, 1500), (2.8e6, 1750), (3.2e6, 2050), (3.7e6, 2300), (4.2e6, 2450))
  for p in tris { mark("t", X(p.at(0)), Y(p.at(1)), fill: white, sz: 12) }
  // 菱形数据：迅速上翘到湍流线
  let dias = ((1.45e5, 198), (1.6e5, 202), (1.8e5, 208), (2.1e5, 215), (2.5e5, 225), (3.0e5, 250), (3.3e5, 300), (3.6e5, 380), (3.8e5, 450), (4.0e5, 520), (4.3e5, 610), (4.6e5, 680), (5.0e5, 760), (5.4e5, 850), (5.8e5, 950), (6.2e5, 1050), (6.6e5, 1150), (7.0e5, 1250), (7.5e5, 1350), (8.0e5, 1450), (8.6e5, 1580), (9.2e5, 1680), (1.0e6, 1800), (1.1e6, 1950), (1.2e6, 2100), (1.3e6, 2250), (1.45e6, 2450), (1.6e6, 2600), (1.8e6, 2750), (2.0e6, 2900), (2.3e6, 3100), (2.6e6, 3300), (3.0e6, 3550), (3.5e6, 3800))
  for p in dias { mark("d", X(p.at(0)), Y(p.at(1)), fill: white, sz: 11) }
  // 标注
  L(700, 1005, [层流], size: 18pt, rot: -33deg)
  L(1220, 335, [湍流], size: 18pt, rot: -40deg)
  // 引线说明
  draw.circle(P(240, 1010), radius: 10 * u, fill: black, stroke: none)
  draw.line(P(285, 1010), P(360, 1060), P(420, 1060), stroke: 1.8pt)
  L(430, 1135, [未加热起始段], size: 18pt, anchor: "start")
  L(430, 1190, [使 h 增大], size: 18pt, anchor: "start")
  // 图例（左上）
  let lx = 250.0
  let ly = 35.0
  let lh = 52.0
  draw.line(P(lx, ly), P(lx + 110, ly), stroke: 2.8pt + red)
  L(lx + 128, ly, [式 (6.111) 与式 (6.102)], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + lh), P(lx + 110, ly + lh), stroke: 2.4pt + blue, dash: (14pt, 8pt))
  L(lx + 128, ly + lh, $0.0296 "Re"^0.8 "Pr"^0.6$, size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 2 * lh), P(lx + 110, ly + 2 * lh), stroke: 2.6pt + purple)
  L(lx + 128, ly + 2 * lh, [式 (6.116)，$x_0 = 4.3$ cm], size: 17pt, anchor: "start")
  draw.line(P(lx, ly + 3 * lh), P(lx + 110, ly + 3 * lh), stroke: 2.2pt + mag, dash: (5pt, 5pt))
  L(lx + 128, ly + 3 * lh, $0.4587 "Re"^(1\/2) "Pr"^(1\/3)$, size: 17pt, anchor: "start")
  mark("o", lx + 56, ly + 4 * lh, fill: white, sz: 10)
  L(lx + 128, ly + 4 * lh, [$u'_r \/ u_infinity = 0.25%$], size: 17pt, anchor: "start")
  mark("t", lx + 56, ly + 5 * lh, fill: white, sz: 12)
  L(lx + 128, ly + 5 * lh, [$u'_r \/ u_infinity = 1.0%$], size: 17pt, anchor: "start")
  mark("d", lx + 56, ly + 6 * lh, fill: white, sz: 11)
  L(lx + 128, ly + 6 * lh, [$u'_r \/ u_infinity = 2.0%$], size: 17pt, anchor: "start")
  // 右下说明框
  draw.rect(P(1060, 1005), P(1400, 1130), stroke: 2.2pt, fill: white)
  L(1230, 1045, [Pr = 0.71（空气）], size: 18pt)
  L(1230, 1095, [$q_w$ = 常数], size: 18pt)
})
