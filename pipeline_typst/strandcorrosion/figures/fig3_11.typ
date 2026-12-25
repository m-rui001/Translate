// 图 3.11 不同预应力水平下锈蚀产物的红外光谱（FTIR，400~1600 cm⁻¹）
#set page(width: 12.2cm, height: 9.9cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.2, 9.9)
  let m = mapper(1.45, 1.15, 10.2, 7.7, (400, 1600), (0, 100))
  axes(1.45, 1.15, 10.2, 7.7, xr: (400, 1600), yr: (0, 100), xt: (400, 600, 800, 1000, 1200, 1400, 1600),
       yt: (0, 20, 40, 60, 80, 100), xl: [波数 / cm⁻¹], yl: [透过率 / %], fs: 7.4pt, yl-pos: (0.55, 5.0))

  // 生成含特征吸收谷的光谱折线：base 曲线 + 若干高斯吸收谷
  let spec(base, valleys) = {
    let pts = ()
    for i in range(121) {
      let x = 400 + i * 10
      let y = base
      for (cx, amp, wid) in valleys {
        y -= amp * calc.exp(-0.5 * ((x - cx) / wid) * ((x - cx) / wid))
      }
      pts.push((x, y))
    }
    pts
  }
  // 未锈蚀（0）：黑色实线，位于最上方
  let v0 = ((430, 6, 28), (560, 4, 35), (880, 5, 30), (1035, 8, 22), (1400, 6, 45), (1580, 2, 40))
  let s0 = spec(98, v0)
  // 各预应力水平曲线
  let v1 = ((430, 2, 30), (900, 4, 30), (1030, 12, 20), (1430, 18, 40), (1550, 6, 40))
  let s1 = spec(93, v1)
  let v2 = ((430, 3, 30), (560, 4, 40), (900, 6, 30), (1030, 16, 18), (1430, 20, 40), (1540, 4, 40))
  let s2 = spec(92, v2)
  let v3 = ((430, 2, 30), (660, 14, 26), (1030, 20, 18), (1430, 14, 40))
  let s3 = spec(92, v3)

  // 0.75f_p（红虚线）：400~1000 低透过率，约 1000 处抬升
  let pts3 = ()
  for i in range(121) {
    let x = 400 + i * 10
    let y = if x < 620 { 7 + (x - 400) * 0.03 } else if x < 900 { 30 + (x - 620) * 0.17 } else if x < 1030 { 75 + (x - 900) * 0.15 } else { 86 - 0.002 * (x - 1030) }
    // 叠加特征吸收谷
    y -= 8 * calc.exp(-0.5 * ((x - 560) / 28) * ((x - 560) / 28))
    y -= 5 * calc.exp(-0.5 * ((x - 480) / 30) * ((x - 480) / 30))
    y -= 16 * calc.exp(-0.5 * ((x - 780) / 26) * ((x - 780) / 26))
    y -= 10 * calc.exp(-0.5 * ((x - 860) / 22) * ((x - 860) / 22))
    y -= 18 * calc.exp(-0.5 * ((x - 1025) / 16) * ((x - 1025) / 16))
    y -= 5 * calc.exp(-0.5 * ((x - 1550) / 30) * ((x - 1550) / 30))
    pts3.push((x, y))
  }
  // 0.5f_p（绿点划线）
  let pts2 = ()
  for i in range(121) {
    let x = 400 + i * 10
    let y = if x < 620 { 11 + (x - 400) * 0.03 } else if x < 900 { 31 + (x - 620) * 0.19 } else if x < 1030 { 84 + (x - 900) * 0.12 } else { 92 - 0.002 * (x - 1030) }
    y -= 6 * calc.exp(-0.5 * ((x - 440) / 30) * ((x - 440) / 30))
    y -= 4 * calc.exp(-0.5 * ((x - 560) / 30) * ((x - 560) / 30))
    y -= 12 * calc.exp(-0.5 * ((x - 780) / 26) * ((x - 780) / 26))
    y -= 8 * calc.exp(-0.5 * ((x - 860) / 22) * ((x - 860) / 22))
    y -= 15 * calc.exp(-0.5 * ((x - 1025) / 15) * ((x - 1025) / 15))
    y -= 5 * calc.exp(-0.5 * ((x - 1550) / 30) * ((x - 1550) / 30))
    pts2.push((x, y))
  }
  // 0.25f_p（蓝虚线）
  let pts1 = ()
  for i in range(121) {
    let x = 400 + i * 10
    let y = if x < 600 { 32 + (x - 400) * 0.015 } else if x < 900 { 44 + (x - 600) * 0.2 } else if x < 1030 { 88 + (x - 900) * 0.07 } else { 94 - 0.003 * (x - 1030) }
    y -= 5 * calc.exp(-0.5 * ((x - 520) / 28) * ((x - 520) / 28))
    y -= 4 * calc.exp(-0.5 * ((x - 560) / 30) * ((x - 560) / 30))
    y -= 12 * calc.exp(-0.5 * ((x - 1025) / 15) * ((x - 1025) / 15))
    y -= 22 * calc.exp(-0.5 * ((x - 1445) / 22) * ((x - 1445) / 22))
    y -= 4 * calc.exp(-0.5 * ((x - 1600) / 35) * ((x - 1600) / 35))
    pts1.push((x, y))
  }
  curry(m, s0, col: ink, th: 1.1pt)
  curry(m, pts1, col: blue, th: 1.0pt, dash: "dashed")
  curry(m, pts2, col: green, th: 1.0pt, dash: "dash-dotted")
  curry(m, pts3, col: red, th: 1.0pt, dash: "dashed")

  // 峰位标注（黑色/彩色，带引线箭头）
  lbl(1.55, 8.55, [Fe₃O₄], size: 7.2pt)
  lbl(2.75, 8.55, [α-Fe₂O₃], size: 7.2pt)
  arrow((2.35, 8.32), (2.65, 7.15), th: 0.55pt)
  lbl(4.75, 8.85, [α-FeOOH], size: 7.2pt)
  lbl(5.95, 9.25, [β-FeOOH], size: 7.2pt)
  lbl(7.15, 9.25, [γ-FeOOH], size: 7.2pt)
  // 曲线标签 0 / 0.25fp / 0.5fp / 0.75fp
  lbl(2.2, 6.35, [0], size: 7.6pt)
  arrow((3.85, 5.35), (4.65, 5.95), th: 0.55pt, col: blue)
  lbl(4.75, 5.3, [0.25$f_p$], size: 7.6pt)
  arrow((4.75, 4.35), (5.6, 5.05), th: 0.55pt, col: green)
  lbl(5.7, 4.3, [0.5$f_p$], size: 7.6pt)
  arrow((6.15, 4.55), (6.9, 5.35), th: 0.55pt, col: red)
  lbl(7.0, 4.5, [0.75$f_p$], size: 7.6pt)
})
