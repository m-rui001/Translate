// 图 3.27 不同保护层厚度与模拟方案下裂缝宽度—腐蚀损失曲线（Simulation A/B，C=40/50/60 mm）
#set page(width: 10.5cm, height: 8.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 8.2)
  let m = mapper(1.2, 1.0, 8.85, 6.55, (0, 3), (0, 0.5))
  axes(1.2, 1.0, 8.85, 6.55, xr: (0, 3), yr: (0, 0.5), xt: (0, 0.5, 1, 1.5, 2, 2.5, 3), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5),
       xf: v => str(calc.round(v, digits: 1)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失（%）], yl: [裂缝宽度（mm）], fs: 7.2pt, yl-pos: (0.48, 4.25))

  // 6 条曲线（x: 0~3%，y 按二次/指数上升）
  let curve(k, pts, col, kind) = {
    let mapped = pts.map(p => (p.at(0), p.at(1)))
    curry(m, mapped, col: col, th: 0.95pt)
    // 数据点符号
    for p in mapped {
      let (x, y) = m(p.at(0), p.at(1))
      if kind == "plus" { line((x - 0.05, y), (x + 0.05, y), stroke: 0.7pt + col); line((x, y - 0.05), (x, y + 0.05), stroke: 0.7pt + col) }
      else if kind == "circle" { circle((x, y), radius: 0.055, fill: white, stroke: 0.8pt + col) }
      else if kind == "x" { line((x - 0.045, y - 0.045), (x + 0.045, y + 0.045), stroke: 0.7pt + col); line((x - 0.045, y + 0.045), (x + 0.045, y - 0.045), stroke: 0.7pt + col) }
      else if kind == "diam" { diam(x, y, s: 0.055, fill: white, stroke: 0.7pt + col) }
      else if kind == "sq" { rect((x - 0.045, y - 0.045), (x + 0.045, y + 0.045), fill: white, stroke: 0.75pt + col) }
    }
  }
  let xs = (0.0, 0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0, 2.25, 2.5, 2.75, 3.0)
  // Simulation A：C=40（绿圆）、C=50（紫星）、C=60（黄+）
  curve(0, xs.map(x => (x, 0.38 * calc.pow(x / 3, 1.9))), green, "circle")
  curve(1, xs.map(x => (x, 0.42 * calc.pow(x / 3, 1.85))), purple, "plus")
  curve(2, xs.map(x => (x, 0.455 * calc.pow(x / 3, 1.85))), orange, "plus")
  // Simulation B：C=40（蓝菱）、C=50（红x）、C=60（黑方）
  curve(3, xs.map(x => (x, 0.19 * calc.pow(x / 3, 1.9))), blue, "diam")
  curve(4, xs.map(x => (x, 0.225 * calc.pow(x / 3, 1.85))), red, "x")
  curve(5, xs.map(x => (x, 0.165 * calc.pow(x / 3, 2.0))), ink, "sq")

  // 引线注释（原图竖直箭头 + 文字）
  let note(x, y, tx, ty, txt) = {
    arrow((x, y), (tx, ty), th: 0.65pt, col: if txt.starts-with("Simulation A") { ink } else { ink })
    content(((x + tx) / 2 + 0.05, (y + ty) / 2), anchor: "west", text(size: 6.3pt, txt))
  }
  // Simulation A 系列标注
  lbl(7.85, 7.75, [模拟 A], size: 6.6pt)
  lbl(7.85, 7.42, [(C=60mm)], size: 6.6pt)
  arrow((8.05, 7.28), (8.05, 4.9), th: 0.6pt)
  lbl(5.95, 7.05, [模拟 A], size: 6.6pt)
  lbl(5.95, 6.72, [(C=50mm)], size: 6.6pt)
  arrow((6.15, 6.58), (6.15, 4.45), col: blue, th: 0.6pt)
  lbl(4.35, 6.02, [模拟 A], size: 6.6pt)
  lbl(4.35, 5.69, [(C=40mm)], size: 6.6pt)
  arrow((4.55, 5.6), (4.55, 3.85), col: red, th: 0.6pt)
  // Simulation B 系列标注
  lbl(2.95, 5.45, [模拟 B], size: 6.6pt)
  lbl(2.95, 5.12, [(C=60mm)], size: 6.6pt)
  arrow((3.15, 5.0), (3.15, 3.25), col: green, th: 0.6pt)
  lbl(1.85, 4.75, [模拟 B], size: 6.6pt)
  lbl(1.85, 4.42, [(C=50mm)], size: 6.6pt)
  arrow((2.05, 4.3), (2.05, 2.45), col: purple, th: 0.6pt)
  lbl(0.95, 4.48, [模拟 B], size: 6.6pt)
  lbl(0.95, 4.15, [(C=40mm)], size: 6.6pt)
  arrow((1.05, 4.03), (1.05, 1.2), col: orange, th: 0.6pt)
})
