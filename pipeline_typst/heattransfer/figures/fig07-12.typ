// 图 7.12 圆柱的斯特劳哈尔数–雷诺数关系
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16.48cm, height: 8.62cm, margin: (left: 0.01cm, top: -0.02cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1894
#let ph = 1030
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：Re_D ∈ [40, 1e7] 对数；Str ∈ [0, 0.47] 线性
  let x0 = 165.0
  let x1 = 1825.0
  let yt = 28.0
  let yb = 815.0
  let X(r) = x0 + (x1 - x0) * (calc.log(r, base: 10) - calc.log(40, base: 10)) / (7.0 - calc.log(40, base: 10))
  let Y(s) = yb - (yb - yt) * s / 0.47
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // x 轴刻度
  for pp in range(2, 8) {
    let xx = X(calc.pow(10, pp))
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 26), stroke: 2.0pt)
    if pp in (2, 3, 4, 5, 6, 7) {
      L(xx, yb + 42, $10^#pp$, size: 16pt)
    }
    for m in range(2, 10) {
      let xm = X(m * calc.pow(10, pp - 1))
      if xm > x0 + 5 and xm < x1 - 5 {
        draw.line(P(xm, yb), P(xm, yb - 18), stroke: 1.4pt)
        draw.line(P(xm, yt), P(xm, yt + 18), stroke: 1.4pt)
      }
    }
  }
  L(x0, yb + 42, [40], size: 16pt)
  L(x0 - 40, yb + 4, [0], size: 15pt)
  // y 轴刻度 0.1..0.47
  for k in range(0, 5) {
    let y = Y(k * 0.1)
    draw.line(P(x0, y), P(x0 + 26, y), stroke: 2.0pt)
    draw.line(P(x1, y), P(x1 - 26, y), stroke: 2.0pt)
    if k > 0 { L(x0 - 40, y + 4, str(k * 0.1), size: 15pt) }
  }
  let y47 = Y(0.47)
  draw.line(P(x0, y47), P(x0 + 26, y47), stroke: 2.0pt)
  draw.line(P(x1, y47), P(x1 - 26, y47), stroke: 2.0pt)
  L(x0 - 46, y47 + 4, [0.47], size: 15pt)
  // y 轴次刻度（每 0.01）
  for k in range(1, 47) {
    let y = Y(k * 0.01)
    if calc.rem(k, 10) != 0 {
      draw.line(P(x0, y), P(x0 + 12, y), stroke: 1.2pt)
      draw.line(P(x1, y), P(x1 - 12, y), stroke: 1.2pt)
    }
  }
  L(50, (yt + yb) / 2, [$"Strouhal number, Str" equiv f_v D \/ u_infinity$], size: 15pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 110, [$"Reynolds number, Re"_D = u_infinity D \/ nu$], size: 15pt)
  // ===== 主带（斜线阴影带，层流边界层区） =====
  // 上下边界：Str ≈ 0.21 缓慢下降到 0.18，左端 40→0.11，右端 1e5→0.17
  let band_top = ()
  let band_bot = ()
  let samples = ((40, 0.11, 0.10), (60, 0.145, 0.128), (90, 0.168, 0.148), (130, 0.185, 0.168), (200, 0.198, 0.178), (300, 0.208, 0.19), (500, 0.213, 0.203), (1000, 0.214, 0.205), (3000, 0.211, 0.201), (10000, 0.205, 0.195), (30000, 0.198, 0.186), (70000, 0.19, 0.176), (100000, 0.185, 0.172), (140000, 0.203, 0.178), (200000, 0.245, 0.19))
  for s in samples {
    band_top.push((X(s.at(0)), Y(s.at(1))))
    band_bot.push((X(s.at(0)), Y(s.at(2))))
  }
  // 填充阴影带
  let poly = ()
  for p in band_top { poly.push(P(p.at(0), p.at(1))) }
  for i in range(0, band_bot.len()) {
    let p = band_bot.at(band_bot.len() - 1 - i)
    poly.push(P(p.at(0), p.at(1)))
  }
  draw.line(..poly, close: true, fill: rgb("#d8d8d8"), stroke: none)
  let tt = ()
  let bb = ()
  for p in band_top { tt.push(P(p.at(0), p.at(1))) }
  for p in band_bot { bb.push(P(p.at(0), p.at(1))) }
  draw.line(..tt, stroke: 2.6pt)
  draw.line(..bb, stroke: 2.6pt)
  // 右侧虚线分支（高 Re）
  let dtop = ()
  let dbot = ()
  let d2 = ()
  let d2b = ()
  let hs = ((200000, 0.20), (350000, 0.25), (500000, 0.37), (600000, 0.42), (750000, 0.445), (1000000, 0.465), (1300000, 0.46), (1600000, 0.42), (1900000, 0.33), (2200000, 0.27), (2600000, 0.258), (3000000, 0.255), (4000000, 0.26), (6000000, 0.275), (10000000, 0.29))
  for s in hs { dtop.push((X(s.at(0)), Y(s.at(1)))) }
  // 下支虚线：从 (1.8e5, 0.172) 缓升到右端 0.255
  let hs2 = ((160000, 0.175), (200000, 0.18), (300000, 0.19), (500000, 0.20), (800000, 0.213), (1200000, 0.225), (2000000, 0.24), (3500000, 0.255), (5000000, 0.262), (7000000, 0.27), (10000000, 0.278))
  for s in hs2 { dbot.push((X(s.at(0)), Y(s.at(1)))) }
  let pd1 = ()
  for p in dtop { pd1.push(P(p.at(0), p.at(1))) }
  let pd2 = ()
  for p in dbot { pd2.push(P(p.at(0), p.at(1))) }
  draw.line(..pd1, stroke: 2.6pt, dash: (16pt, 10pt))
  draw.line(..pd2, stroke: 2.6pt, dash: (16pt, 10pt))
  // 右端斜线阴影带（Re 2e6..1e7 之间）
  let rt = ()
  let rb = ()
  for i in range(0, 11) {
    let rs = 2.6e6 + (1e7 - 2.6e6) * i / 10.0
    rt.push((X(rs), Y(0.26 + 0.029 * i / 10.0)))
    rb.push((X(rs), Y(0.252 + 0.012 * i / 10.0)))
  }
  let poly2 = ()
  for p in rt { poly2.push(P(p.at(0), p.at(1))) }
  for i in range(0, rb.len()) {
    let p = rb.at(rb.len() - 1 - i)
    poly2.push(P(p.at(0), p.at(1)))
  }
  draw.line(..poly2, close: true, fill: rgb("#d8d8d8"), stroke: none)
  // 竖向分界线与竖排标签
  let vlines = (60, 90, 140, 260, 180000, 420000, 4500000)
  for vl in vlines {
    draw.line(P(X(vl), yt + 20), P(X(vl), Y(0.2) + 40), stroke: 2.0pt)
  }
  let rlab(x, s) = L(x, (yt + 400) / 2 + 75, s, size: 15pt, rot: 90deg)
  // 竖排标签需要 y 向下位置正确：直接逐个指定
  L(X(62), 470, [非稳定涡区], size: 15pt, rot: 90deg)
  L(X(96), 430, [层流涡区], size: 15pt, rot: 90deg)
  L(X(150), 480, [发展中的湍流], size: 15pt, rot: 90deg)
  L(X(205), 500, [自由涡层中], size: 15pt, rot: 90deg)
  L(X(200000), 465, [边界层层流—湍流], size: 15pt, rot: 90deg)
  L(X(240000), 500, [转捩], size: 15pt, rot: 90deg)
  L(X(4800000), 620, [区域], size: 15pt, rot: 90deg)
  L(X(5200000), 660, [湍流涡], size: 15pt, rot: 90deg)
  // 区域文字
  L(580, 190, [湍流涡尾迹区。], size: 16pt, anchor: "start")
  L(580, 235, [圆柱上的层流边界层], size: 16pt, anchor: "start")
  // 右下说明
  L(1250, 655, [仅能以频谱中], size: 15pt)
  L(1250, 700, [主频定义涡脱落], size: 15pt)
  L(1250, 745, [频率的区域], size: 15pt)
  L(1250, 790, [], size: 15pt)
  L(1250, 835, [], size: 15pt)
})
