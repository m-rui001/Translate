// =====================================================================
// 图 11.40 —— SPEC2006 整数性能与处理器速度/内存传输速率
// 原图：figures/11.40.png（759×2354，裁去上方留白，保留三幅散点图）
// 上：原始数据（棕色 +）；中：按性能着色；下：与内存峰值传输速率对比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 759
#let H = 1490
#let oy = 860
#let wcm = 7.5
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, txt, mark, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.mark, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let brn = rgb("#c07060")
  let cols = (rgb("#0000ff"), rgb("#00c000"), rgb("#d8e800"), rgb("#ff8000"), rgb("#ff0000"), rgb("#a000a0"))
  let col(yv) = {
    if yv < 18 { cols.at(0) } else if yv < 27 { cols.at(1) } else if yv < 36 { cols.at(2) } else if yv < 45 { cols.at(3) } else if yv < 57 { cols.at(4) } else { cols.at(5) }
  }

  // 两幅 CPU 散点图
  for pi in range(2) {
    let yb = if pi == 0 { 480 } else { 980 }
    let yt = yb - 430
    let x0 = 92
    let x1 = 748
    let X(v) = x0 + (v - 1400) / 3600 * (x1 - x0)
    let Y(v) = yb - (v - 4) / 68 * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: ((X(1500), "1500"), (X(2500), "2500"), (X(3500), "3500"), (X(4500), "4500")),
      yt: ((Y(10), "10"), (Y(20), "20"), (Y(30), "30"), (Y(40), "40"), (Y(50), "50"), (Y(60), "60"), (Y(70), "70")),
      w: 2.2, tick: 8, px: 22, xlabel: [处理器速度 MHz], ylabel: [SPEC2006 int])
    let seed = 11
    for i in range(550) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let sp = 1600 + seed / 2147483648 * 3000
      if sp > 3650 { sp = 1600 + seed / 2147483648 * 2000 }
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let r = seed / 2147483648
      let base = 0.0155 * (sp - 1400) + 4
      let yv = calc.max(5, calc.min(67, base + (r - 0.5) * (16 + 0.012 * (sp - 1400))))
      // 右侧少数孤立高性能处理器
      if i > 535 { yv = 18 + (i - 535) * 5.5; sp = 4100 + (i - 535) * 95 }
      let colr = if pi == 0 { brn } else { col(yv) }
      mark(X(sp), Y(yv), kind: "plus", r: 10, c: colr, w: 2.6)
    }
  }

  // 第三幅：内存峰值传输速率
  let yb3 = 1450
  let yt3 = 1020
  let X3(v) = 92 + (v - 3500) / 15000 * (748 - 92)
  let Y3(v) = yb3 - (v - 4) / 68 * (yb3 - yt3)
  axes(92, yb3, 748, yt3,
    xt: ((X3(4000), "4000"), (X3(8000), "8000"), (X3(12000), "12000"), (X3(16000), "16000")),
    yt: ((Y3(10), "10"), (Y3(20), "20"), (Y3(30), "30"), (Y3(40), "40"), (Y3(50), "50"), (Y3(60), "60"), (Y3(70), "70")),
    w: 2.2, tick: 8, px: 22, xlabel: [内存峰值传输速率（MB/秒）], ylabel: [SPEC2006 int])
  let strips = ((4200, 60), (5000, 65), (5600, 63), (8200, 62), (10800, 64), (12600, 62), (14800, 62), (16500, 60))
  for (sx, n) in strips {
    let seed = 37
    for i in range(n) {
      seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
      let yv = 8 + seed / 2147483648 * 62
      let colr = col(yv)
      mark(X3(sx + 120), Y3(yv), kind: "plus", r: 8.5, c: colr, w: 2.3)
    }
  }
  // 额外离群点
  for (sx, yv) in ((18000, 62), (16400, 34), (17300, 40), (17900, 34), (3600, 16), (3900, 10)) {
    mark(X3(sx), Y3(yv), kind: "plus", r: 9, c: col(yv), w: 2.4)
  }
})
