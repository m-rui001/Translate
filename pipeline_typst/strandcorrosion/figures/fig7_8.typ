// 图 7.8 数值模拟：a 有限元模型；b 混凝土单轴受压；c 单轴受拉；d 钢筋本构；e 钢绞线本构；f 黏结—滑移
#set page(width: 15cm, height: 8.7cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.7)

  // ---------- (a) 梁有限元模型（顶部通栏） ----------
  let ax = 0.85; let ay = 7.05; let aw = 5.8; let ah = 0.82
  rect((ax, ay), (ax + aw, ay + ah), fill: rgb("#e8f1ee"), stroke: 0.5pt + ink)
  for i in range(1, 24) { line((ax + i * aw / 24, ay), (ax + i * aw / 24, ay + ah), stroke: 0.22pt + luma(160)) }
  for j in range(1, 4) { line((ax, ay + j * ah / 4), (ax + aw, ay + j * ah / 4), stroke: 0.22pt + luma(160)) }
  for xx in (ax + 0.35, ax + aw - 0.35) { tri(xx, ay - 0.2, s: 0.22, fill: white, stroke: 0.5pt + ink) }
  arrow((ax + aw * 0.5, ay + ah + 0.5), (ax + aw * 0.5, ay + ah + 0.05), th: 0.65pt)
  arrow((ax + aw * 0.38, ay + ah + 0.42), (ax + aw * 0.38, ay + ah + 0.05), th: 0.55pt)
  arrow((ax + aw * 0.62, ay + ah + 0.42), (ax + aw * 0.62, ay + ah + 0.05), th: 0.55pt)
  line((ax, ay + ah * 0.42), (ax + aw, ay + ah * 0.42), stroke: 0.7pt + red)
  lbl(3.8, 8.42, [（a）梁有限元模型], size: 7.4pt)

  // ---------- (b) 混凝土单轴受压 ----------
  let mb = mapper(1.05, 4.15, 5.55, 2.35, (0, 0.004), (0, 1.6))
  axes(1.05, 4.15, 5.55, 2.35, xr: (0, 0.004), yr: (0, 1.6), xt: (0, 0.002, 0.004), yt: (0, 0.4, 0.8, 1.2, 1.6),
       xf: v => str(calc.round(v * 1000, digits: 0)), yf: v => str(calc.round(v, digits: 1)), fs: 5.4pt,
       xl: [$ε_c$], yl: [$σ_c$ (MPa)], yl-pos: (0.48, 5.32))
  let pc = ()
  for i in range(40) {
    let x = i * 0.0001
    let y = if x < 0.002 { 1.45 * (x / 0.002) * (2 - x / 0.002) } else { 1.45 * (1 - 0.18 * (x - 0.002) / 0.002) }
    pc.push((x, calc.max(0.2, y)))
  }
  curry(mb, pc, col: blue, th: 0.9pt)
  lbl(3.82, 6.78, [（b）受压应力—应变], size: 6.8pt)

  // ---------- (c) 混凝土单轴受拉 ----------
  let mc = mapper(8.45, 4.15, 5.55, 2.35, (0, 0.0002), (0, 3.0))
  axes(8.45, 4.15, 5.55, 2.35, xr: (0, 0.0002), yr: (0, 3.0), xt: (0, 0.0001, 0.0002), yt: (0, 1.0, 2.0, 3.0),
       xf: v => str(calc.round(v * 1e4, digits: 0)), yf: v => str(calc.round(v, digits: 0)), fs: 5.4pt,
       xl: [$ε_t$], yl: [$σ_t$ (MPa)], yl-pos: (7.88, 5.32))
  let pt = ()
  for i in range(30) {
    let x = i * 0.0002 / 29
    let y = if x < 0.00012 { 2.8 * (x / 0.00012) } else { 2.8 * calc.exp(-(x - 0.00012) / 0.00006) }
    pt.push((x, calc.max(0.05, y)))
  }
  curry(mc, pt, col: red, th: 0.9pt)
  lbl(11.22, 6.78, [（c）受拉应力—应变], size: 6.8pt)

  // ---------- (d) 钢筋应力—应变 ----------
  let md = mapper(0.85, 0.82, 3.35, 1.95, (0, 0.02), (0, 600))
  axes(0.85, 0.82, 3.35, 1.95, xr: (0, 0.02), yr: (0, 600), xt: (0, 0.01, 0.02), yt: (0, 200, 400, 600),
       xf: v => str(calc.round(v * 1000, digits: 0)), yf: v => str(calc.round(v, digits: 0)), fs: 5.2pt,
       xl: [$ε_s$], yl: [$σ_s$ (MPa)], yl-pos: (0.38, 1.8))
  curry(md, ((0, 0), (0.002, 400), (0.02, 560)), col: ink, th: 0.9pt)
  lbl(2.52, 3.05, [（d）钢筋应力—应变], size: 6.6pt)

  // ---------- (e) 钢绞线应力—应变 ----------
  let me = mapper(5.72, 0.82, 3.35, 1.95, (0, 0.03), (0, 2000))
  axes(5.72, 0.82, 3.35, 1.95, xr: (0, 0.03), yr: (0, 2000), xt: (0, 0.01, 0.02, 0.03), yt: (0, 500, 1000, 1500, 2000),
       xf: v => str(calc.round(v * 1000, digits: 0)), yf: v => str(calc.round(v, digits: 0)), fs: 5.2pt,
       xl: [$ε_p$], yl: [$σ_p$ (MPa)], yl-pos: (5.25, 1.8))
  curry(me, ((0, 0), (0.007, 1300), (0.015, 1650), (0.03, 1880)), col: red, th: 0.9pt)
  lbl(7.4, 3.05, [（e）钢绞线应力—应变], size: 6.6pt)

  // ---------- (f) 黏结—滑移 ----------
  let mf = mapper(10.65, 0.82, 3.35, 1.95, (0, 8), (0, 12))
  axes(10.65, 0.82, 3.35, 1.95, xr: (0, 8), yr: (0, 12), xt: (0, 2, 4, 6, 8), yt: (0, 3, 6, 9, 12),
       xf: v => str(calc.round(v, digits: 0)), yf: v => str(calc.round(v, digits: 0)), fs: 5.2pt,
       xl: [滑移（mm）], yl: [$τ$ (MPa)], yl-pos: (10.18, 1.8))
  let pb = ()
  for i in range(35) {
    let x = i * 8 / 34
    let y = if x < 0.9 { 9.2 * (x / 0.9) } else if x < 2.0 { 9.2 - 0.5 * (x - 0.9) } else { 8.6 - (x - 2.0) * 0.5 }
    pb.push((x, calc.max(4.5, y)))
  }
  curry(mf, pb, col: blue, th: 0.9pt)
  lbl(12.32, 3.05, [（f）黏结—滑移], size: 6.6pt)
})
