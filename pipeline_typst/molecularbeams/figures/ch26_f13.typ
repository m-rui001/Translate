// 图 26.13　N 1s 与 C 1s 的 X 射线光电子能谱随 pH 的变化
// (a)(b) N 1s（pH 2.6 / 10.5），(c)(d) C 1s（pH 2.6 / 10.5）；粉色噪声线为实测，黑虚线为拟合，灰点线为分峰。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 946
#let H = 749
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let pink = rgb("#e8506e")
  let gray = rgb("#9a9a9a")
  // 两个大框
  draw.rect(P(55, 8), P(488, 618), stroke: 1.0pt + ink, fill: none)
  draw.rect(P(512, 8), P(940, 618), stroke: 1.0pt + ink, fill: none)

  let gauss(x, mu, s, a) = a * calc.exp(-0.5 * calc.pow((x - mu) / s, 2))
  // N1s 面板 (a)：409..401 eV 反向，峰在 405.5 eV
  let XN(e) = 75 + (409.2 - e) / 9.2 * 395
  // (a) pH 2.6，单峰 405.5
  let ya(v) = 445 - v * 120
  let ca = ()
  for k in range(0, 260) {
    let e = 409 - k * 0.032
    let mu = 405.55
    let v = gauss(e, mu, 0.55, 1.65) + 0.012 * calc.sin(k * 2.1) * calc.sin(k * 0.41)
    ca.push(P(XN(e), ya(v)))
  }
  draw.line(..ca, stroke: 1.2pt + pink)
  // 拟合黑虚线
  let fa = ()
  for k in range(0, 130) {
    let e = 409 - k * 0.064
    fa.push(P(XN(e), ya(gauss(e, 405.55, 0.55, 1.65))))
  }
  draw.line(..fa, stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  // 灰色分峰
  let da = ()
  for k in range(0, 100) {
    let e = 407.5 - k * 0.045
    da.push(P(XN(e), ya(gauss(e, 405.35, 0.75, 0.72))))
  }
  draw.line(..da, stroke: (paint: gray, thickness: 0.8pt, dash: "dotted"))
  draw.content(P(XN(405.55), 40), text(size: 7pt)[(N¹, N¹)])
  draw.line(P(XN(405.55), 52), P(XN(405.55), 85), stroke: 0.8pt + ink)
  draw.content(P(90, 72), text(size: 7.5pt)[N1s])
  draw.content(P(90, 100), text(size: 7.5pt)[pH 2.6])
  draw.content(P(460, 42), text(size: 8pt)[(a)])

  // (b) N1s pH 10.5：双峰 405.5 与 403.6
  let yb(v) = 592 - v * 120
  let cb = ()
  for k in range(0, 260) {
    let e = 409 - k * 0.032
    let v = gauss(e, 405.5, 0.62, 1.05) + gauss(e, 403.55, 0.62, 1.02) + 0.025 * calc.sin(k * 2.3) * calc.sin(k * 0.47)
    cb.push(P(XN(e), yb(v)))
  }
  draw.line(..cb, stroke: 1.2pt + pink)
  let fb = ()
  for k in range(0, 130) {
    let e = 409 - k * 0.064
    fb.push(P(XN(e), yb(gauss(e, 405.5, 0.62, 1.05) + gauss(e, 403.55, 0.62, 1.02))))
  }
  draw.line(..fb, stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  for (mu, a) in ((405.45, 0.95), (403.6, 0.92)) {
    let d = ()
    for k in range(0, 90) {
      let e = mu + 1.6 - k * 0.036
      d.push(P(XN(e), yb(gauss(e, mu, 0.68, a))))
    }
    draw.line(..d, stroke: (paint: gray, thickness: 0.8pt, dash: "dotted"))
  }
  draw.content(P(XN(405.45), 312), text(size: 7pt)[(N¹)])
  draw.content(P(XN(403.6), 312), text(size: 7pt)[(N²)])
  draw.line(P(XN(405.45), 324), P(XN(405.45), 355), stroke: 0.8pt + ink)
  draw.line(P(XN(403.6), 324), P(XN(403.6), 355), stroke: 0.8pt + ink)
  draw.content(P(90, 395), text(size: 7.5pt)[N1s])
  draw.content(P(90, 423), text(size: 7.5pt)[pH 10.5])
  draw.content(P(460, 328), text(size: 8pt)[(b)])

  // C1s 面板 (c)：291..287 eV 反向，主峰 290.7
  let XC(e) = 530 + (296.2 - e) / 9.2 * 395
  let yc(v) = 445 - v * 120
  let cc = ()
  for k in range(0, 260) {
    let e = 296 - k * 0.032
    let v = gauss(e, 290.45, 0.48, 1.75) + gauss(e, 291.65, 0.62, 0.78) + 0.02 * calc.sin(k * 2.2) * calc.sin(k * 0.43)
    cc.push(P(XC(e), yc(v)))
  }
  draw.line(..cc, stroke: 1.2pt + pink)
  let fc = ()
  for k in range(0, 130) {
    let e = 296 - k * 0.064
    fc.push(P(XC(e), yc(gauss(e, 290.45, 0.48, 1.75) + gauss(e, 291.65, 0.62, 0.78))))
  }
  draw.line(..fc, stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  for (mu, a, s) in ((291.75, 0.78, 0.62), (290.35, 0.80, 0.55)) {
    let d = ()
    for k in range(0, 100) {
      let e = mu + 1.8 - k * 0.036
      d.push(P(XC(e), yc(gauss(e, mu, s, a))))
    }
    draw.line(..d, stroke: (paint: gray, thickness: 0.8pt, dash: "dotted"))
  }
  draw.content(P(XC(291.1), 40), text(size: 7pt)[(C¹, C²)])
  draw.content(P(XC(291.9), 92), text(size: 7pt)[(C¹)])
  draw.line(P(XC(290.7), 52), P(XC(290.7), 85), stroke: 0.8pt + ink)
  draw.line(P(XC(291.75), 60), P(XC(291.1), 88), stroke: 0.8pt + ink)
  draw.content(P(545, 72), text(size: 7.5pt)[C1s])
  draw.content(P(545, 100), text(size: 7.5pt)[pH 2.6])
  draw.content(P(915, 42), text(size: 8pt)[(c)])

  // (d) C1s pH 10.5：宽三峰
  let yd(v) = 592 - v * 120
  let cd = ()
  for k in range(0, 260) {
    let e = 296 - k * 0.032
    let v = gauss(e, 290.9, 0.62, 0.95) + gauss(e, 292.1, 0.48, 0.62) + gauss(e, 289.9, 0.5, 0.55) + 0.02 * calc.sin(k * 2.4) * calc.sin(k * 0.4)
    cd.push(P(XC(e), yd(v)))
  }
  draw.line(..cd, stroke: 1.2pt + pink)
  let fd = ()
  for k in range(0, 130) {
    let e = 296 - k * 0.064
    fd.push(P(XC(e), yd(gauss(e, 290.9, 0.62, 0.95) + gauss(e, 292.1, 0.48, 0.62) + gauss(e, 289.9, 0.5, 0.55))))
  }
  draw.line(..fd, stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  for (mu, a, s) in ((292.2, 0.7, 0.38), (290.9, 0.68, 0.38), (289.6, 0.5, 0.36)) {
    let d = ()
    for k in range(0, 100) {
      let e = mu + 1.7 - k * 0.036
      d.push(P(XC(e), yd(gauss(e, mu, s, a))))
    }
    draw.line(..d, stroke: (paint: gray, thickness: 0.8pt, dash: "dotted"))
  }
  draw.content(P(XC(292.3), 310), text(size: 6.5pt)[(C¹)])
  draw.content(P(XC(291.0), 310), text(size: 6.5pt)[(C²)])
  draw.content(P(XC(289.7), 310), text(size: 6.5pt)[(C³)])
  draw.line(P(XC(292.3), 330), P(XC(292.6), 356), stroke: 0.8pt + ink)
  draw.line(P(XC(291.0), 330), P(XC(291.0), 356), stroke: 0.8pt + ink)
  draw.line(P(XC(289.7), 330), P(XC(289.4), 356), stroke: 0.8pt + ink)
  draw.content(P(545, 395), text(size: 7.5pt)[C1s])
  draw.content(P(545, 423), text(size: 7.5pt)[pH 10.5])
  draw.content(P(915, 328), text(size: 8pt)[(d)])

  // 横轴刻度与标签
  let xticks(x0, x1, e0, e1) = {
    for k in range(0, 5) {
      let e = e0 - 2 * k
      let x = x0 + (e0 - e) / (e0 - e1) * (x1 - x0)
      draw.line(P(x, 618), P(x, 640), stroke: 0.9pt + ink)
      draw.content(P(x - 2, 668), text(size: 8pt)[#e])
    }
  }
  xticks(75, 470, 410, 402)
  xticks(530, 925, 296, 288)
  draw.content(P(270, 720), text(size: 9.5pt)[电子结合能（eV）])
  // 纵轴标题
  draw.content(P(18, 320), text(size: 9pt, rotate(-90deg, reflow: true)[光电子信号（任意单位）]))
})
