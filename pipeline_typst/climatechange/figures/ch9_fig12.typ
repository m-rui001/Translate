// =====================================================================
// 图 9-12 —— 内部气候响应：全球 CO₂ 与海表温度（过去 800 kyr）
// 原图：figures/ch9_fig12.png（1200×722）
// 左：CO₂（0–350 ppm）；右：SST（0–18 °C）。每幅上方为总响应曲线
// （蓝色/黑色 + 虚线），下方依次为 100-kyr、41-kyr、23-kyr 分量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 722
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-dblue = rgb("#3f6fb5")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============= 左面板：CO2 =============
  let lx0 = 72
  let lx1 = 585
  let lyT = 88
  let lyB = 610
  let LX(a) = lx0 + a * (lx1 - lx0) / 800.0
  let LY(v) = lyB - v * (lyB - lyT) / 350.0
  txt(330, 22, [内部气候响应], size: 13pt)
  txt(330, 50, [全球 CO₂], size: 13pt)
  rect(lx0, lyT, lx1, lyB, stroke: st(luma(160), 0.8pt))
  for v in range(0, 351, step: 50) {
    ln((lx0, LY(v)), (lx0 - 6, LY(v)), stroke: st(luma(100), 0.7pt))
    txt(lx0 - 12, LY(v), str(v), size: 6.8pt, anchor: "east")
  }
  txt(24, 350, [CO₂（ppmv）], size: 8.0pt, angle: 90deg)
  for a in range(0, 801, step: 100) {
    ln((LX(a), lyB), (LX(a), lyB + 6), stroke: st(luma(100), 0.7pt))
    txt(LX(a), lyB + 18, str(a), size: 6.8pt)
  }
  txt(330, lyB + 44, [年龄（距今千年）], size: 8.0pt)

  // CO2 总响应曲线：100 kyr 周期 + 41 ky + 23 ky + 噪声
  let co2 = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    // 100 kyr 冰期旋回（锯齿）
    let saw = calc.rem(a + 20, 100.0) / 100.0
    let base = 185 + 95 * calc.pow(saw, 1.6) * (1 - 0.12 * calc.sin(a * 0.03))
    let v = base + 14 * calc.sin(a * 2 * calc.pi / 41.0 + 0.5) + 9 * calc.sin(a * 2 * calc.pi / 23.0 + 1.2) + 7 * calc.sin(a * 0.73) + 5 * calc.sin(a * 1.71 + 0.4)
    co2.push((LX(a), LY(calc.min(345, v))))
  }
  pl(co2, stroke: st(c-blue, 0.8pt))
  // 虚线拟合/滤波
  let co2d = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let saw = calc.rem(a + 20, 100.0) / 100.0
    let base = 190 + 88 * calc.pow(saw, 1.5)
    let v = base + 10 * calc.sin(a * 2 * calc.pi / 41.0 + 0.2) + 6 * calc.sin(a * 2 * calc.pi / 23.0)
    co2d.push((LX(a), LY(v)))
  }
  pl(co2d, stroke: st(luma(120), 0.7pt, dash: "dashed"))

  // 100-kyr 分量
  let c100 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 145 + 25 * calc.sin(a * 2 * calc.pi / 100.0 - 0.6)
    c100.push((LX(a), LY(v)))
  }
  pl(c100, stroke: st(ink, 0.8pt))
  txt(455, LY(118), [10 万年周期贡献], size: 7.0pt)
  // 41-kyr 分量
  let c41 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 48 + 10 * calc.sin(a * 2 * calc.pi / 41.0)
    c41.push((LX(a), LY(v)))
  }
  pl(c41, stroke: st(ink, 0.8pt))
  txt(465, LY(70), [4.1 万年周期贡献], size: 7.0pt)
  // 23-kyr 分量
  let c23 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 45 + 9 * calc.sin(a * 2 * calc.pi / 23.0 + 0.4)
    c23.push((LX(a), LY(v)))
  }
  pl(c23, stroke: st(ink, 0.8pt))
  txt(450, LY(22), [2.3 万年周期贡献], size: 7.0pt)

  // ============= 右面板：SST =============
  let rx0 = 650
  let rx1 = 1165
  let RY(v) = lyB - v * (lyB - lyT) / 18.0
  let RX(a) = rx0 + a * (rx1 - rx0) / 800.0
  txt(915, 22, [内部气候响应], size: 13pt)
  txt(915, 50, [全球海表温度], size: 13pt)
  rect(rx0, lyT, rx1, lyB, stroke: st(luma(160), 0.8pt))
  for v in range(0, 19, step: 2) {
    ln((rx0, RY(v)), (rx0 - 6, RY(v)), stroke: st(luma(100), 0.7pt))
    txt(rx0 - 12, RY(v), str(v), size: 6.8pt, anchor: "east")
  }
  txt(600, 350, [SST（°C）], size: 8.0pt, angle: 90deg)
  for a in range(0, 801, step: 100) {
    ln((RX(a), lyB), (RX(a), lyB + 6), stroke: st(luma(100), 0.7pt))
    txt(RX(a), lyB + 18, str(a), size: 6.8pt)
  }
  txt(915, lyB + 44, [年龄（距今千年）], size: 8.0pt)

  // SST 总响应
  let sst = ()
  for i in range(0, 1601) {
    let a = i * 0.5
    let v = 14.6 + 1.3 * calc.sin(a * 2 * calc.pi / 100.0 - 0.6) + 0.6 * calc.sin(a * 2 * calc.pi / 41.0 + 0.5) + 0.4 * calc.sin(a * 2 * calc.pi / 23.0 + 1.2) + 0.35 * calc.sin(a * 1.1) + 0.25 * calc.sin(a * 2.3 + 0.5)
    sst.push((RX(a), RY(v)))
  }
  pl(sst, stroke: st(c-blue, 0.8pt))
  let sstd = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 14.7 + 1.1 * calc.sin(a * 2 * calc.pi / 100.0 - 0.9) + 0.45 * calc.sin(a * 2 * calc.pi / 41.0)
    sstd.push((RX(a), RY(v)))
  }
  pl(sstd, stroke: st(luma(120), 0.7pt, dash: "dashed"))

  // 100 kyr 分量
  let s100 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 8.5 + 0.8 * calc.sin(a * 2 * calc.pi / 100.0 - 0.5)
    s100.push((RX(a), RY(v)))
  }
  pl(s100, stroke: st(ink, 0.8pt))
  txt(770, RY(10.4), [10 万年周期贡献], size: 7.0pt)
  // 41 kyr
  let s41 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 4.2 + 0.4 * calc.sin(a * 2 * calc.pi / 41.0)
    s41.push((RX(a), RY(v)))
  }
  pl(s41, stroke: st(ink, 0.8pt))
  txt(790, RY(5.4), [4.1 万年周期贡献], size: 7.0pt)
  // 23 kyr
  let s23 = ()
  for i in range(0, 801) {
    let a = i * 1.0
    let v = 2.4 + 0.35 * calc.sin(a * 2 * calc.pi / 23.0 + 0.4)
    s23.push((RX(a), RY(v)))
  }
  pl(s23, stroke: st(ink, 0.8pt))
  txt(800, RY(0.9), [2.3 万年周期贡献], size: 7.0pt)
})
