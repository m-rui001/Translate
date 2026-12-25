// =====================================================================
// 图 5.3 —— 地球表面潮汐势的频谱，以潮汐谐波的振幅表示（引自 Agnew 2007）
// 上：全频段大型谐波；中：全日潮；下：半日潮
// 原图：figures/fig-5-3.png（680×788）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_we.typ": kit, ink, gray, lgray, gridc, mblue, dblue, dred, green, orange, ocher, sand, waterc, rockc, st
#let W = 680
#let H = 788
#let (u, P, rect, circle, ln, arr, pl, curve, txt, axis) = kit(W, H, wcm: 14.0)
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 8pt, lang: "zh", region: "cn")
#let fs = 8pt
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部：全频段振幅谱 ----------
  let x0 = 64; let x1 = 650
  let yt = 44; let yb = 246
  rect(x0, yt, x1, yb, stroke: st(ink, 0.7pt))
  txt((x0 + x1) / 2, 26, [潮汐势：振幅谱], size: 10pt, weight: "bold")
  txt(34, (yt + yb) / 2, [振幅], size: fs, angle: -90deg)
  let top-ylabs = ("0", "0.2", "0.4", "0.6")
  for i in range(0, 4) {
    let yy = yb - i * (yb - yt) / 3
    ln((x0, yy), (x1, yy), stroke: st(gridc, 0.5pt, dash: (2pt, 2pt)))
    txt(x0 - 6, yy, [#top-ylabs.at(i)], size: fs - 1pt, anchor: "east")
  }
  let top-xlabs = ("0", "0.5", "1.0", "1.5", "2.0")
  for i in range(0, 5) {
    let xx = x0 + i * (x1 - x0) / 4
    ln((xx, yb), (xx, yb + 4), stroke: st(ink, 0.6pt))
    txt(xx, yb + 13, [#top-xlabs.at(i)], size: fs - 1pt)
  }
  txt((x0 + x1) / 2, yb + 25, [频率（周期 / 天）], size: fs - 0.5pt)
  ln((x0, yb), (x1, yb), stroke: st(ink, 0.8pt))
  ln((x0, yt), (x0, yb), stroke: st(ink, 0.8pt))

  // 背景谐波簇（确定性的微小尖峰）
  for k in range(60) {
    let f = 0.05 + k * 0.034
    let h = 0.03 + 0.05 * calc.abs(calc.sin(k * 1.7)) + 0.03 * calc.abs(calc.cos(k * 0.61))
    if f > 0.8 and f < 1.1 { h += 0.04 }
    if f > 1.8 and f < 2.05 { h += 0.06 }
    let xx = x0 + f / 2.1 * (x1 - x0)
    ln((xx, yb), (xx, yb - h / 0.6 * (yb - yt)), stroke: st(mblue, 0.7pt))
  }
  let top-spike(f, amp) = {
    let xx = x0 + f / 2.1 * (x1 - x0)
    ln((xx, yb), (xx, yb - amp / 0.6 * (yb - yt)), stroke: st(dblue, 1.3pt))
  }
  top-spike(0.074, 0.16)
  top-spike(0.93, 0.20)
  top-spike(1.003, 0.22)
  top-spike(1.90, 0.12)
  top-spike(1.93, 0.58)
  top-spike(2.00, 0.24)
  txt(x0 + 0.074 / 2.1 * (x1 - x0), yb - 48, [Mf], size: fs - 1pt)
  txt(x0 + 0.93 / 2.1 * (x1 - x0) - 8, yb - 58, [O1], size: fs - 1pt)
  txt(x0 + 1.003 / 2.1 * (x1 - x0) + 8, yb - 84, [K1 / P1], size: fs - 1pt)
  txt(x0 + 1.90 / 2.1 * (x1 - x0), yb - 42, [N2], size: fs - 1pt)
  txt(x0 + 1.93 / 2.1 * (x1 - x0), yb - 165, [M2], size: fs - 1pt)
  txt(x0 + 2.00 / 2.1 * (x1 - x0), yb - 68, [S2], size: fs - 1pt)

  // ---------- 中部：全日潮 ----------
  let x0 = 82; let x1 = 650
  let yt = 326; let yb = 536
  let fmin = 0.80; let fmax = 1.14
  rect(x0, yt, x1, yb, stroke: st(ink, 0.7pt))
  txt((x0 + x1) / 2, 308, [全日潮], size: 10pt, weight: "bold")
  txt(38, (yt + yb) / 2, [振幅（对数）], size: fs, angle: -90deg)
  for i in range(0, 4) {
    let yy = yb - i * (yb - yt) / 3
    ln((x0, yy), (x1, yy), stroke: st(gridc, 0.5pt, dash: (2pt, 2pt)))
    txt(x0 - 6, yy, [$10^(#(i * -2))$], size: fs - 1pt, anchor: "east")
  }
  let mid-xlabs = ("0.80", "0.85", "0.90", "0.95", "1.00", "1.05", "1.10")
  for i in range(0, 7) {
    let f = 0.80 + i * 0.05
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    ln((xx, yb), (xx, yb + 4), stroke: st(ink, 0.6pt))
    txt(xx, yb + 12, [#mid-xlabs.at(i)], size: fs - 1.5pt)
  }
  txt((x0 + x1) / 2, yb + 27, [频率（周期 / 天）], size: fs - 0.5pt)
  ln((x0, yb), (x1, yb), stroke: st(ink, 0.8pt))
  ln((x0, yt), (x0, yb), stroke: st(ink, 0.8pt))
  for k in range(55) {
    let f = 0.84 + k * 0.0053
    let logv = -4.5 + 2.3 * calc.abs(calc.sin(k * 2.1 + 0.4)) + 1.5 * calc.exp(-18 * ((f - 0.995) * (f - 0.995)))
    if f > 0.97 and f < 1.02 { logv += 1.2 }
    let h = (logv + 6) / 8
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    ln((xx, yb), (xx, yb - h * (yb - yt)), stroke: st(mblue, 0.7pt))
  }
  let mid-spike(f, logv) = {
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    let h = (logv + 6) / 8
    ln((xx, yb), (xx, yb - h * (yb - yt)), stroke: st(dblue, 1.2pt))
  }
  mid-spike(0.85, -4.2); mid-spike(0.89, -3.4); mid-spike(0.93, -1.2)
  mid-spike(0.967, -2.2); mid-spike(0.997, -0.8); mid-spike(1.003, -1.0)
  mid-spike(1.04, -2.6); mid-spike(1.055, -3.0); mid-spike(1.075, -3.2); mid-spike(1.11, -4.0)
  txt(x0 + (0.85 - fmin) / (fmax - fmin) * (x1 - x0), yb - 38, [2Q1], size: fs - 1.5pt)
  txt(x0 + (0.89 - fmin) / (fmax - fmin) * (x1 - x0), yb - 56, [Q1], size: fs - 1.5pt)
  txt(x0 + (0.93 - fmin) / (fmax - fmin) * (x1 - x0), yb - 74, [O1], size: fs - 1.5pt)
  txt(x0 + (0.967 - fmin) / (fmax - fmin) * (x1 - x0), yb - 48, [$rho_1$], size: fs - 1.5pt)
  txt(x0 + (1.0 - fmin) / (fmax - fmin) * (x1 - x0), yb - 96, [K1 / P1], size: fs - 1.5pt)
  txt(x0 + (1.04 - fmin) / (fmax - fmin) * (x1 - x0), yb - 64, [M1], size: fs - 1.5pt)
  txt(x0 + (1.055 - fmin) / (fmax - fmin) * (x1 - x0), yb - 82, [J1], size: fs - 1.5pt)
  txt(x0 + (1.075 - fmin) / (fmax - fmin) * (x1 - x0), yb - 42, [OO1], size: fs - 1.5pt)

  // ---------- 底部：半日潮 ----------
  let x0 = 82; let x1 = 650
  let yt = 608; let yb = 738
  let fmin = 1.78; let fmax = 2.10
  rect(x0, yt, x1, yb, stroke: st(ink, 0.7pt))
  txt((x0 + x1) / 2, 590, [半日潮], size: 10pt, weight: "bold")
  txt(38, (yt + yb) / 2, [振幅（对数）], size: fs, angle: -90deg)
  for i in range(0, 4) {
    let yy = yb - i * (yb - yt) / 3
    ln((x0, yy), (x1, yy), stroke: st(gridc, 0.5pt, dash: (2pt, 2pt)))
    txt(x0 - 6, yy, [$10^(#(1 - i * 2))$], size: fs - 1pt, anchor: "east")
  }
  let bot-xlabs = ("1.80", "1.85", "1.90", "1.95", "2.00", "2.05", "2.10")
  for i in range(0, 7) {
    let f = 1.80 + i * 0.05
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    ln((xx, yb), (xx, yb + 4), stroke: st(ink, 0.6pt))
    txt(xx, yb + 12, [#bot-xlabs.at(i)], size: fs - 1.5pt)
  }
  txt((x0 + x1) / 2, yb + 27, [频率（周期 / 天）], size: fs - 0.5pt)
  ln((x0, yb), (x1, yb), stroke: st(ink, 0.8pt))
  ln((x0, yt), (x0, yb), stroke: st(ink, 0.8pt))
  for k in range(60) {
    let f = 1.79 + k * 0.005
    let logv = -3.6 + 2.2 * calc.abs(calc.sin(k * 1.9 + 1.1)) + 1.8 * calc.exp(-25 * ((f - 1.93) * (f - 1.93)))
    if f > 1.89 and f < 1.98 { logv += 1.1 }
    if f > 1.99 and f < 2.02 { logv += 1.3 }
    let h = (logv + 5) / 6
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    ln((xx, yb), (xx, yb - h * (yb - yt)), stroke: st(mblue, 0.7pt))
  }
  let bot-spike(f, logv) = {
    let xx = x0 + (f - fmin) / (fmax - fmin) * (x1 - x0)
    let h = (logv + 5) / 6
    ln((xx, yb), (xx, yb - h * (yb - yt)), stroke: st(dblue, 1.2pt))
  }
  bot-spike(1.86, -2.8); bot-spike(1.90, -1.8); bot-spike(1.93, 0.8)
  bot-spike(1.96, -2.0); bot-spike(1.98, -2.4); bot-spike(2.00, -0.2); bot-spike(2.045, -2.6)
  txt(x0 + (1.86 - fmin) / (fmax - fmin) * (x1 - x0), yb - 38, [2N2], size: fs - 1.5pt)
  txt(x0 + (1.90 - fmin) / (fmax - fmin) * (x1 - x0), yb - 56, [N2], size: fs - 1.5pt)
  txt(x0 + (1.93 - fmin) / (fmax - fmin) * (x1 - x0), yb - 84, [M2], size: fs - 1.5pt)
  txt(x0 + (1.96 - fmin) / (fmax - fmin) * (x1 - x0), yb - 42, [$nu_2$], size: fs - 1.5pt)
  txt(x0 + (1.98 - fmin) / (fmax - fmin) * (x1 - x0), yb - 64, [L2], size: fs - 1.5pt)
  txt(x0 + (2.00 - fmin) / (fmax - fmin) * (x1 - x0), yb - 44, [S2], size: fs - 1.5pt)
  txt(x0 + (2.045 - fmin) / (fmax - fmin) * (x1 - x0), yb - 60, [K2], size: fs - 1.5pt)
})
