// =====================================================================
// 图 13.16 —— 不同频率与温度下的功耗（上：睡眠；下：4MHz）
// 原图：figures/13.16.png（765×1513）
// 多条彩色曲线区分各频率档位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 765
#let H = 1513
#let wcm = 11.9
#let K = kit(W, H, wcm)
#let (P, L, line, txt, axes, bg, st) = (K.P, K.L, K.line, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), lang: "zh", region: "cn")

#context canvas({
  bg()
  let cols = (rgb("#e03030"), rgb("#f08020"), rgb("#f0c020"), rgb("#80c020"), rgb("#20c040"), rgb("#10c080"), rgb("#10c0c0"), rgb("#1090e0"), rgb("#2060e0"), rgb("#6030d0"), rgb("#c020c0"), rgb("#e02080"), rgb("#a01040"))
  let x0 = 160
  let x1 = 620
  // 上面板：睡眠
  let yb1 = 640
  let yt1 = 40
  let X1(v) = x0 + (v - 20) / 45 * (x1 - x0)
  let Y1(v) = yb1 - (v - 30) / 300 * (yb1 - yt1)
  axes(x0, yb1, x1, yt1,
    xt: ((X1(20), "20"), (X1(30), "30"), (X1(40), "40"), (X1(50), "50"), (X1(60), "60")),
    yt: ((Y1(50), "50"), (Y1(100), "100"), (Y1(150), "150"), (Y1(200), "200"), (Y1(250), "250"), (Y1(300), "300")),
    w: 2.8, tick: 10, px: 24, xlabel: [温度（C）], ylabel: [功耗（mW）])
  txt(390, 90, [睡眠], px: 28)
  for k in range(12) {
    let pts = ()
    for i in range(8) {
      let t = 22 + i * 5.5
      let base = 55 + k * 13
      let v = base + (t - 22) * (0.9 + k * 0.12) + (if k == 10 or k == 11 { 120 * calc.exp(-calc.pow((t - 55) / 4, 2)) + 120 } else { 0 })
      pts.push((X1(t), Y1(calc.min(295, v))))
    }
    line(pts, c: cols.at(k), w: 2.2)
  }
  // 下面板：4MHz
  let yb2 = 1380
  let yt2 = 780
  let X2(v) = x0 + (v + 30) / 130 * (x1 - x0)
  let Y2(v) = yb2 - (v - 7.8) / 2.4 * (yb2 - yt2)
  axes(x0, yb2, x1, yt2,
    xt: ((X2(-20), "-20"), (X2(0), "0"), (X2(20), "20"), (X2(40), "40"), (X2(60), "60"), (X2(80), "80"), (X2(100), "100")),
    yt: ((Y2(8.0), "8.0"), (Y2(8.5), "8.5"), (Y2(9.0), "9.0"), (Y2(9.5), "9.5"), (Y2(10.0), "10.0")),
    w: 2.8, tick: 10, px: 24, xlabel: [温度（C）], ylabel: [功耗（mW）])
  txt(390, 830, [4MHz], px: 28)
  for k in range(12) {
    let pts = ()
    for i in range(8) {
      let t = -25 + i * 16
      let base = 8.2 + k * 0.06
      let v = base + (t + 25) * 0.008 * (1 + k * 0.08)
      pts.push((X2(t), Y2(calc.min(10.0, v))))
    }
    line(pts, c: cols.at(k), w: 2.2)
  }
})
