// 全书插图（CeTZ 重绘，图中文字中文化）
#import "@preview/cetz:0.3.4": canvas, draw

#let _ink = rgb("#1f1f1f")
#let _axis = luma(80)
#let _gray = luma(150)
#let _accent = rgb("#a8431c")
#let _teal = rgb("#2b6f77")
#let _olive = rgb("#a8a94f")

#let _axes(xmax, ymax, xl, yl) = {
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[#xl])
  draw.content((0, ymax + 0.38), text(size: 8pt, _ink)[#yl])
}

// 图 2.1 共有与私有均衡效用之比
#let fig-2-1() = canvas(length: 0.92cm, {
  let al = 0.3
  let be = 0.3
  let ga = 0.3
  let mu = 0.6
  let n = 5
  let umin = 0.885
  let umax = 1.08
  let xmax = 6.6
  let ymax = 4.6
  let fy(r) = (r - umin) / (umax - umin) * ymax
  let fx(b) = b * xmax
  let ratio(b) = {
    let bb = calc.max(b, 0.0001)
    let d1 = al * mu + bb + n * ga
    let d2 = n * al * mu + bb + n * ga
    // Ucom/Upriv
    let t1 = al * mu / d1
    let g1 = bb / d1
    let l1 = n * ga / d1
    let uc = calc.pow(n, mu - 1) * calc.pow(t1, mu)
    let uc = calc.pow(uc, al) * calc.pow(n * g1, bb) * calc.pow(l1, ga)
    let t2 = n * al * mu / d2
    let g2 = bb / d2
    let l2 = n * ga / d2
    let up = calc.pow(n, mu - 1) * calc.pow(t2, mu)
    let up = calc.pow(up, al) * calc.pow(n * g2, bb) * calc.pow(l2, ga)
    uc / up
  }
  // 坐标轴
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  // 水平参考线 1.0 与竖直参考线 0.55
  draw.line((0, fy(1.0)), (xmax, fy(1.0)), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((fx(0.55), 0), (fx(0.55), ymax), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  // 曲线
  let pts = range(0, 61).map(i => {
    let b = i / 60
    (fx(b), fy(ratio(b)))
  })
  draw.line(..pts, stroke: 1.15pt + _accent)
  // 刻度
  for v in (0.9, 1.0, 1.1) {
    draw.line((-0.13, fy(v)), (0, fy(v)), stroke: 0.45pt + _axis)
    draw.content((-0.42, fy(v)), text(size: 7.5pt, _ink)[#v])
  }
  for b in (0.0, 0.55, 1.0) {
    draw.line((fx(b), 0), (fx(b), -0.13), stroke: 0.45pt + _axis)
    draw.content((fx(b), -0.38), text(size: 7.5pt, _ink)[#b])
  }
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[$beta$])
  draw.content((0.0, ymax + 0.38), text(size: 8pt, _ink)[$U_"com" \/ U_"priv"$])
})

// 图 3.1 共有、归属感与私有均衡效用之比
#let fig-3-1() = canvas(length: 0.96cm, {
  let al = 0.3
  let be = 0.3
  let ga = 0.3
  let mu = 0.6
  let n = 5
  let rmin = 0.93
  let rmax = 1.2
  let xmax = 5.5
  let ymax = 4.6
  let fy(r) = (r - rmin) / (rmax - rmin) * ymax
  let fx(s) = s / 0.5 * xmax
  let upriv = {
    let d2 = n * al * mu + be + n * ga
    let t2 = n * al * mu / d2
    let g2 = be / d2
    let l2 = n * ga / d2
    calc.pow(calc.pow(n, mu - 1) * calc.pow(t2, mu), al) * calc.pow(n * g2, be) * calc.pow(l2, ga)
  }
  let ucom = {
    let d1 = al * mu + be + n * ga
    let t1 = al * mu / d1
    let g1 = be / d1
    let l1 = n * ga / d1
    calc.pow(calc.pow(n, mu - 1) * calc.pow(t1, mu), al) * calc.pow(n * g1, be) * calc.pow(l1, ga)
  }
  let ubel(s) = {
    let rho = 1 + (n - 1) * s
    let d = al * mu * rho + be * rho + n * ga
    let t = al * mu * rho / d
    let g = be * rho / d
    let l = n * ga / d
    calc.pow(calc.pow(n, mu - 1) * calc.pow(t, mu), al) * calc.pow(n * g, be) * calc.pow(l, ga)
  }
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, fy(ucom / upriv)), (xmax, fy(ucom / upriv)), stroke: (paint: _teal, thickness: 0.85pt, dash: "dashed"))
  let pts = range(0, 51).map(i => {
    let s = i / 50 * 0.5
    (fx(s), fy(ubel(s) / upriv))
  })
  draw.line(..pts, stroke: 1.15pt + _accent)
  draw.content((fx(0.42), fy(ubel(0.42) / upriv) + 0.45), text(size: 8pt, _accent)[$U_"bel" \/ U_"priv"$])
  draw.content((fx(0.22), fy(ucom / upriv) + 0.42), text(size: 8pt, _teal)[$U_"com" \/ U_"priv"$])
  for r in (0.95, 1.0, 1.2) {
    draw.line((-0.13, fy(r)), (0, fy(r)), stroke: 0.45pt + _axis)
    draw.content((-0.42, fy(r)), text(size: 7.5pt, _ink)[#r])
  }
  for s in (0.0, 0.5) {
    draw.line((fx(s), 0), (fx(s), -0.13), stroke: 0.45pt + _axis)
    draw.content((fx(s), -0.38), text(size: 7.5pt, _ink)[#s])
  }
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[$sigma$])
})

// 图 3.2 私有与归属感均衡的食物产出
#let fig-3-2() = canvas(length: 0.96cm, {
  let al = 0.3
  let be = 0.3
  let ga = 0.3
  let mu = 0.6
  let n = 5
  let ymin = 0.55
  let ymax = 1.42
  let xmax = 6.2
  let ymaxc = 4.6
  let fy(q) = (q - ymin) / (ymax - ymin) * ymaxc
  let fx(s) = s * xmax
  let qpriv = n * calc.pow(1 / n, 1 - mu) * calc.pow((n * al * mu) / (n * al * mu + be + n * ga), mu)
  let qbel(s) = {
    let rho = 1 + (n - 1) * s
    calc.pow((n * al * mu) / (al * mu + be + n * ga / rho), mu)
  }
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymaxc), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, fy(qpriv)), (xmax, fy(qpriv)), stroke: (paint: _teal, thickness: 0.9pt, dash: "dashed"))
  let pts = range(0, 51).map(i => {
    let s = i / 50
    (fx(s), fy(qbel(s)))
  })
  draw.line(..pts, stroke: 1.15pt + _accent)
  draw.content((1.65, fy(qpriv) + 0.38), text(size: 8pt, _teal)[私有财产均衡])
  draw.content((4.35, fy(qbel(0.9)) + 0.45), text(size: 8pt, _accent)[归属感均衡])
  draw.line((fx(1.0), -0.13), (fx(1.0), 0), stroke: 0.45pt + _axis)
  draw.content((fx(1.0), -0.38), text(size: 7.5pt, _ink)[1.0])
  draw.content((0, -0.38), text(size: 7.5pt, _ink)[0])
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[$sigma$])
  draw.content((0, ymaxc + 0.38), text(size: 8pt, _ink)[产出])
})

// 图 7.1 历史创伤强度与稳态归属感
#let fig-7-1() = canvas(length: 0.98cm, {
  let sc = 0.86
  let xmax = 5.1
  let ymax = 4.8
  let low(x) = 0.85 + 1.32 * calc.sqrt(x)
  let high(x) = 0.38 + 0.92 * calc.sqrt(x)
  // 坐标轴
  draw.line((0, 0), (xmax * sc, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax * sc), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  // 45 度线
  let xp = 4.2
  draw.line((0, 0), (xp * sc, xp * sc), stroke: 0.95pt + _teal)
  draw.content((xp * sc + 0.30, xp * sc + 0.05), text(size: 8pt, _ink)[$P$])
  draw.content((-0.32, -0.20), text(size: 8pt, _ink)[$O$])
  // 低创伤与高创伤曲线
  let xlow = 4.55
  let xhigh = 3.95
  let ptslow = range(0, 61).map(i => {
    let x = xlow * i / 60
    (x * sc, low(x) * sc)
  })
  let ptshigh = range(0, 61).map(i => {
    let x = xhigh * i / 60
    (x * sc, high(x) * sc)
  })
  draw.line(..ptslow, stroke: 1.05pt + _axis)
  draw.line(..ptshigh, stroke: 1.05pt + _axis)
  // 交点
  let sol(f) = {
    let lo = 0.0
    let hi = 5.0
    for _ in range(0, 40) {
      let mid = (lo + hi) / 2
      if f(mid) > mid { lo = mid } else { hi = mid }
    }
    (lo + hi) / 2
  }
  let xe = sol(low)
  let xg = sol(high)
  draw.circle((xe * sc, xe * sc), radius: 0.085, fill: _ink, stroke: none)
  draw.circle((xg * sc, xg * sc), radius: 0.085, fill: _ink, stroke: none)
  draw.content((xe * sc + 0.30, xe * sc + 0.16), text(size: 8pt, _ink)[$E$])
  draw.content((xg * sc - 0.30, xg * sc + 0.20), text(size: 8pt, _ink)[$G$])
  // 垂足与虚线
  draw.line((xe * sc, xe * sc), (xe * sc, 0), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.line((xg * sc, xg * sc), (xg * sc, 0), stroke: (paint: _gray, thickness: 0.45pt, dash: "dashed"))
  draw.content((xe * sc, -0.38), text(size: 8pt, _ink)[$F$])
  draw.content((xg * sc, -0.38), text(size: 8pt, _ink)[$H$])
  // 端点标记
  draw.content((-0.32, low(0) * sc), text(size: 8pt, _ink)[$A$])
  draw.content((-0.32, high(0) * sc), text(size: 8pt, _ink)[$C$])
  draw.content((xlow * sc + 0.30, low(xlow) * sc + 0.04), text(size: 8pt, _ink)[$B$])
  draw.content((xhigh * sc + 0.30, high(xhigh) * sc + 0.04), text(size: 8pt, _ink)[$D$])
  // 中文标注与箭头
  draw.content((1.05, low(2.2) * sc + 0.35), text(size: 8pt, _accent)[低创伤])
  draw.line((1.50, low(2.2) * sc + 0.18), (1.00, low(1.0) * sc + 0.05), stroke: 0.55pt + _accent, mark: (end: "stealth", scale: 0.35))
  draw.content((2.25, high(2.0) * sc - 0.32), text(size: 8pt, _accent)[高创伤])
  draw.line((2.35, high(2.0) * sc - 0.12), (1.85, high(1.4) * sc - 0.02), stroke: 0.55pt + _accent, mark: (end: "stealth", scale: 0.35))
  draw.content((0, ymax * sc + 0.38), text(size: 8pt, _ink)[集体活动（$C$）])
  draw.content((xmax * sc + 0.48, 0), text(size: 8pt, _ink)[归属感 $sigma$])
})

// 图 9.1 创伤后文化随时间的增强与衰落
#let fig-9-1() = canvas(length: 0.98cm, {
  let xmax = 6.0
  let ymax = 4.3
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  // 临界线
  let ycrit = 2.0
  draw.line((0, ycrit), (xmax, ycrit), stroke: (paint: _gray, thickness: 0.55pt, dash: "dashed"))
  draw.content((xmax - 1.05, ycrit + 0.32), text(size: 7.6pt, fill: luma(70))[临界值 $beta_c$])
  // 韧性文化：上升并趋缓
  let up(x) = 2.28 + 1.55 * (1 - calc.exp(-0.8 * x))
  let ptsup = range(0, 61).map(i => {
    let x = 6.0 * i / 60
    (x * 0.95, up(x))
  })
  draw.line(..ptsup, stroke: 1.15pt + _teal)
  draw.content((3.65, up(4.2) + 0.30), text(size: 8pt, _teal)[韧性文化])
  // 衰落文化：下降至接近 0
  let down(x) = 1.58 * calc.exp(-0.55 * x)
  let ptsdown = range(0, 61).map(i => {
    let x = 6.0 * i / 60
    (x * 0.95, down(x))
  })
  draw.line(..ptsdown, stroke: 1.15pt + _accent)
  draw.content((3.25, 0.72), text(size: 8pt, _accent)[衰败文化])
  draw.content((0, ymax + 0.38), text(size: 8pt, _ink)[文化参数 $beta$])
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[时间])
  draw.content((0, -0.36), text(size: 7.5pt, _ink)[0])
})

// 图 9.2 青年自杀率与自治政府指标数量
#let fig-9-2() = canvas(length: 0.95cm, {
  let xmax = 6.4
  let ymax = 4.7
  let vals = (130, 115, 110, 80, 62, 22, 0)
  let bw = 0.62
  let gap = 0.28
  let yscale = 140
  let yv(v) = v / yscale * ymax
  draw.line((0, 0), (xmax, 0), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  draw.line((0, 0), (0, ymax), stroke: 0.6pt + _axis, mark: (end: "stealth", scale: 0.38))
  for k in range(0, 8) {
    let v = k * 20
    let y = yv(v)
    draw.line((-0.1, y), (0, y), stroke: 0.45pt + _axis)
    draw.content((-0.38, y), text(size: 7.4pt, _ink)[#v])
  }
  for k in range(0, 7) {
    let x0 = 0.38 + k * (bw + gap)
    let h = yv(vals.at(k))
    if h > 0 {
      draw.rect((x0, 0), (x0 + bw, h), fill: _olive, stroke: (paint: _axis, thickness: 0.45pt))
    }
    draw.content((x0 + bw / 2, -0.34), text(size: 7.6pt, _ink)[#k])
  }
  draw.content((xmax + 0.42, 0), text(size: 8pt, _ink)[指标数量])
  draw.content((0, ymax + 0.42), text(size: 8pt, _ink)[每 10 万人自杀人数])
})
