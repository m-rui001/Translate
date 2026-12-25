// 图 26.8：碱金属卤化物（CsI、KI、NaI、LiI）水团簇的光电子能谱（MI series 100 eV）
// 原图 1262×937 px；四条曲线纵向堆叠，结合能 0 至 -90 eV；水价轨道区与 I⁻ 4d 峰贯穿四条谱线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1262
#let H = 937
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

// 生成一条带噪声的能谱曲线：基线 base，特征峰列表 (x, amp, width)
#let spectrum(x0, x1, y0, y1, base, peaks, seed, npts: 420) = {
  let pts = ()
  for k in range(0, npts) {
    let e = -90 + k / (npts - 1) * 90
    let v = base
    for (c, amp, wdt) in peaks {
      v += amp * calc.exp(-calc.pow((e - c) / wdt, 2))
    }
    v += 55 * (rv(k * 3 + seed) - 0.5) + 20 * calc.sin(k * 0.8 + seed)
    let xx = x0 + (e + 90) / 90 * (x1 - x0)
    let yy = y1 - v / 6000 * (y1 - y0)
    pts.push(P(xx, yy))
  }
  draw.line(..pts, stroke: 1.1pt + black)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框：x 结合能 -90…0，y 0…6000
  let bx0 = 124
  let bx1 = 1150
  let by0 = 22
  let by1 = 768
  let X(e) = bx0 + (e + 90) / 90 * (bx1 - bx0)
  let Y(v) = by1 - v / 6000 * (by1 - by0)
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: 1.4pt + black)
  // y 轴刻度 0…6000，间隔 1000
  for k in range(0, 7) {
    let v = k * 1000
    draw.line(P(bx0, Y(v)), P(bx0 + 12, Y(v)), stroke: 1.1pt + black)
    draw.line(P(bx1, Y(v)), P(bx1 - 9, Y(v)), stroke: 0.9pt + black)
    draw.content(P(bx0 - 46, Y(v) - 9), text(size: 12pt, font: "Times New Roman")[#v])
  }
  // x 轴刻度 -90…0
  for e in range(-90, 1, step: 10) {
    draw.line(P(X(e), by1), P(X(e), by1 - 10), stroke: 1.0pt + black)
    if calc.rem(e, 20) == 0 {
      draw.content(P(X(e), by1 + 32), text(size: 12pt, font: "Times New Roman")[#if e == 0 [0] else [#e]])
    }
  }
  // 主刻度之间的细分刻度
  for e in range(-89, 0, step: 2) {
    draw.line(P(X(e), by1), P(X(e), by1 - 5), stroke: 0.7pt + black)
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 88), text(size: 15pt, font: "Times New Roman")[结合能（eV）])
  draw.content(P(42, 400), text(size: 15pt, font: "Times New Roman", rotate(-90deg, reflow: true)[光电子信号（任意单位）]))

  // ---- 四条谱线（自下而上：LiI, NaI, KI, CsI） ----
  // 公共特征：-54 处极强的 I⁻(4d) 双峰；-14~-19 水价轨道峰；-20~-25 宽包；-33 宽包；-64 相关峰。
  let i4d = ((-54.2, 1600, 0.9), (-52.0, 1750, 0.9))
  let water = ((-15.2, 720, 0.9), (-17.5, 620, 1.0), (-19.0, 360, 1.6))
  let broad = ((-33.0, 260, 3.2), (-66.0, 280, 4.0))

  // 3m LiI（基线约 90）
  spectrum(bx0, bx1, by0, by1, 90, i4d + water + broad + ((-72.0, 300, 3.0), (-62.0, 80, 1.2)), 11)
  // 3m NaI（基线约 1250）
  spectrum(bx0, bx1, by0, by1, 1250, i4d + water + broad + ((-72.0, 260, 3.0), (-64.0, 160, 1.5), (-34.0, 340, 1.3)), 37)
  // 3m KI（基线约 2130）
  spectrum(bx0, bx1, by0, by1, 2130, i4d + water + broad + ((-72.0, 320, 3.0), (-66.0, 620, 2.2), (-30.0, 130, 1.4)), 71)
  // 2m CsI（基线约 3050，含 -82 的 Cs⁺ 4d 强峰）
  spectrum(bx0, bx1, by0, by1, 3050, i4d + water + broad + ((-82.0, 1500, 1.3), (-78.5, 900, 1.5), (-70.0, 380, 2.5)), 109)

  // ---- 右侧样品标签 ----
  draw.content(P(bx1 + 24, Y(3800) - 20), text(size: 15pt, font: "Times New Roman")[2m CsI])
  draw.content(P(bx1 + 24, Y(2450) - 20), text(size: 15pt, font: "Times New Roman")[3m KI])
  draw.content(P(bx1 + 24, Y(1300) - 20), text(size: 15pt, font: "Times New Roman")[3m NaI])
  draw.content(P(bx1 + 24, Y(150) - 20), text(size: 15pt, font: "Times New Roman")[3m LiI])
  // 右上角标题
  draw.content(P(1085, 60), text(size: 16pt, font: "Times New Roman", weight: "bold")[MI 系列])
  draw.content(P(1090, 104), text(size: 16pt, font: "Times New Roman", weight: "bold")[100 eV])

  // ---- 峰标注与指引线 ----
  // Cs⁺(4d) 双峰
  draw.content(P(X(-86), Y(5750)), text(size: 13pt, font: "Times New Roman")[Cs#super[+] (4d)])
  draw.line(P(X(-82), Y(5550)), P(X(-82), Y(4700)), stroke: 1.0pt + black)
  // I⁻(4d)
  draw.content(P(X(-67), Y(5600)), text(size: 13pt, font: "Times New Roman")[I#super[−] (4d)])
  draw.line(P(X(-58), Y(5480)), P(X(-54.2), Y(4950)), stroke: 1.0pt + black)
  // I⁻(AE)
  draw.content(P(X(-68), Y(4580)), text(size: 12pt, font: "Times New Roman")[I#super[−] (AE)])
  draw.line(P(X(-66), Y(4480)), P(X(-66), Y(4100)), stroke: 1.0pt + black)
  // Na⁺(2s)
  draw.content(P(X(-86), Y(3250)), text(size: 12pt, font: "Times New Roman")[Na#super[+] (2s)])
  draw.line(P(X(-80), Y(3140)), P(X(-77), Y(2700)), stroke: 1.0pt + black)
  // Na⁺(2p)
  draw.content(P(X(-51), Y(2400)), text(size: 12pt, font: "Times New Roman")[Na#super[+] (2p)])
  draw.line(P(X(-48), Y(2330)), P(X(-34), Y(2100)), stroke: 1.0pt + black)
  // Li⁺(1s)
  draw.content(P(X(-76), Y(1550)), text(size: 12pt, font: "Times New Roman")[Li#super[+] (1s)])
  draw.line(P(X(-64), Y(1450)), P(X(-64), Y(1050)), stroke: 1.0pt + black)
  // K⁺(3p)
  draw.content(P(X(-33), Y(3380)), text(size: 12pt, font: "Times New Roman")[K#super[+] (3p)])
  draw.line(P(X(-27), Y(3280)), P(X(-24), Y(3000)), stroke: 1.0pt + black)
  // I⁻(5p)
  draw.content(P(X(-3.5), Y(4200)), text(size: 12pt, font: "Times New Roman")[I#super[−] (5p)])
  draw.line(P(X(-8), Y(4120)), P(X(-8), Y(3900)), stroke: 1.0pt + black)

  // ---- 水价轨道区（顶部括号与标签） ----
  draw.line(P(X(-42), by0 + 14), P(X(-42), by0 + 42), P(X(-18), by0 + 42), P(X(-18), by0 + 14), stroke: 1.2pt + black)
  draw.line(P(X(-24), by0 + 14), P(X(-24), by0 + 42), stroke: 1.0pt + black)
  draw.line(P(X(-21.5), by0 + 14), P(X(-21.5), by0 + 42), stroke: 1.0pt + black)
  draw.content(P(X(-34), by0 - 18), text(size: 12pt, font: "Times New Roman")[水价轨道])
  draw.content(P(X(-16), Y(5150)), text(size: 12pt, font: "Times New Roman")[1b#sub[1g]])
  draw.content(P(X(-10.5), Y(5100)), text(size: 12pt, font: "Times New Roman")[1b#sub[1]])
})
