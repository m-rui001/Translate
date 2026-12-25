// =====================================================================
// 图 11.42 —— SPECint 二次模型中各解释变量的单独贡献
// 原图：figures/11.42.png（750×1613，裁去顶部留白，保留三幅曲线）
// 上：f(Processor.MHz)；中：f(mem_rate)；下：f(mem_freq)。
// 灰色点为观测，蓝线为模型预测，灰带为置信区间。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, blue

#let W = 750
#let H = 1580
#let oy = 20
#let wcm = 10.8
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, circle, txt, rtxt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.rtxt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(22), lang: "zh", region: "cn")

#context canvas({
  bg()
  let gry = rgb("#7f7f7f")
  let bandc = rgb("#d9d9d9")
  let bluec = rgb("#1e90ff")

  // (y0, y1, x0, x1, xmin, xmax, ymin, ymax, xticks, yticks, xlabel, ylabel)
  let panels = (
    (545, 70, 88, 740, 1500, 4900, 15, 51,
      ((1500, "1500"), (2000, "2000"), (2500, "2500"), (3000, "3000"), (3500, "3500"), (4000, "4000"), (4500, "4500")),
      ((20, "20"), (25, "25"), (30, "30"), (35, "35"), (40, "40"), (45, "45"), (50, "50")),
      "Processor.MHz", "f(Processor.MHz)"),
    (1080, 610, 88, 740, 3200, 17400, 5, 44,
      ((4000, "4000"), (8000, "8000"), (12000, "12000"), (16000, "16000")),
      ((10, "10"), (15, "15"), (20, "20"), (25, "25"), (30, "30"), (35, "35"), (40, "40")),
      "mem_rate", "f(mem_rate)"),
    (1560, 1090, 88, 740, 650, 1920, 15, 45,
      ((800, "800"), (1000, "1000"), (1200, "1200"), (1400, "1400"), (1600, "1600"), (1800, "1800")),
      ((20, "20"), (25, "25"), (30, "30"), (35, "35"), (40, "40")),
      "内存频率", "f(mem_freq)"),
  )

  for (pi, (yb, yt, x0, x1, xmin, xmax, ymin, ymax, xt, ytks, xlab, ylab)) in panels.enumerate() {
    let X(v) = x0 + (v - xmin) / (xmax - xmin) * (x1 - x0)
    let Y(v) = yb - (v - ymin) / (ymax - ymin) * (yb - yt)
    axes(x0, yb, x1, yt,
      xt: xt.map(p => (X(p.at(0)), p.at(1))),
      yt: ytks.map(p => (Y(p.at(0)), p.at(1))),
      w: 2.4, tick: 8, px: 22, xlabel: xlab, ylabel: ylab)

    // 灰色数据点（按列聚集）
    let seed = 19 + pi * 7
    if pi == 0 {
      for i in range(160) {
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let sp = 1650 + seed / 2147483648 * 2500
        seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
        let r = seed / 2147483648
        let yv = 23 + 0.012 * (sp - 1500) + (r - 0.5) * 13
        if i > 150 { yv = 14 + (i - 150) * 4; sp = 3900 + (i - 150) * 120 }
        circle(X(sp), Y(calc.max(17, calc.min(49, yv))), 5.6, fill: gry, c: gry, w: 0.3)
      }
      // 置信带与蓝色拟合
      let up = ()
      let lo = ()
      let mid = ()
      for i in range(61) {
        let v = 1550 + i / 60 * 3250
        let yv = 23.4 + 18.2 * (1 - calc.exp(-(v - 1550) / 1400))
        mid.push((X(v), Y(yv)))
        up.push((X(v), Y(yv + 1.2 + 0.001 * (v - 1550))))
        lo.push((X(v), Y(yv - 1.6)))
      }
      line(up + lo.rev(), close: true, fill: bandc, c: bandc, w: 0.3)
      line(mid, c: bluec, w: 3.2)
    } else if pi == 1 {
      let cols = (3300, 4200, 5500, 6600, 8500, 10800, 13000, 15000, 16800)
      let ns = (10, 35, 15, 30, 55, 50, 85, 35, 60)
      for ci in range(9) {
        let cx = cols.at(ci)
        let n = ns.at(ci)
        for i in range(n) {
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let yv = 6 + seed / 2147483648 * 37
          circle(X(cx + 110), Y(yv), 4.0, fill: gry, c: gry, w: 0.3)
        }
      }
      let up = ()
      let lo = ()
      let mid = ()
      for i in range(61) {
        let v = 3300 + i / 60 * 13900
        let yv = 8.0 + 31.0 * (1 - calc.exp(-(v - 3300) / 5200))
        mid.push((X(v), Y(yv)))
        up.push((X(v), Y(yv + 0.7 + 0.0012 * (v - 3300))))
        lo.push((X(v), Y(yv - 0.7 - 0.0008 * (v - 3300))))
      }
      line(up + lo.rev(), close: true, fill: bandc, c: bandc, w: 0.3)
      line(mid, c: bluec, w: 3.2)
    } else {
      let cols = (680, 820, 1050, 1130, 1330, 1600)
      let ns = (30, 40, 45, 40, 45, 35)
      for ci in range(6) {
        let cx = cols.at(ci)
        let n = ns.at(ci)
        for i in range(n) {
          seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
          let yv = 17 + seed / 2147483648 * 27
          circle(X(cx + 10), Y(yv), 4.0, fill: gry, c: gry, w: 0.3)
        }
      }
      let up = ()
      let lo = ()
      let mid = ()
      for i in range(61) {
        let v = 680 + i / 60 * 1240
        let yv = 23.4 + 19.0 * (1 - calc.exp(-(v - 680) / 1600))
        mid.push((X(v), Y(yv)))
        up.push((X(v), Y(yv + 1.0 + 0.0006 * (v - 680))))
        lo.push((X(v), Y(yv - 1.0 - 0.0006 * (v - 680))))
      }
      line(up + lo.rev(), close: true, fill: bandc, c: bandc, w: 0.3)
      line(mid, c: bluec, w: 3.2)
    }
  }
})
