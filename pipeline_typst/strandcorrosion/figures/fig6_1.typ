// 图 6.1 钢绞线腐蚀引起的混凝土开裂（环形混凝土保护层内锈胀裂缝与分区）
#set page(width: 10cm, height: 9.84cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10, 9.84)
  let cx = 5.0
  let cy = 5.0

  // 未开裂区（外圈，灰色）与开裂区（内圈，浅橙色）
  circle((cx, cy), radius: 4.35, fill: rgb("#e9e9ee"), stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  circle((cx, cy), radius: 3.05, fill: rgb("#fbe2cf"), stroke: rgb("#d9a37a"))
  // 实际混凝土开裂部分（红色花瓣状区域）
  let p = ()
  for i in range(61) {
    let t = i / 60 * 2 * calc.pi
    let r = 1.75 + 0.55 * calc.pow(calc.abs(calc.cos(3 * t)), 0.6)
    p.push((cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  line(..p, close: true, fill: rgb("#f7c6a2"), stroke: 0.5pt + red)
  // 红色径向裂缝（3 组，每组 2 条）
  for k in range(3) {
    let a = (30 + k * 120) * calc.pi / 180
    for d in (-0.16, 0.16) {
      let p0 = (cx + 1.15 * calc.cos(a + d), cy + 1.15 * calc.sin(a + d))
      let p1 = (cx + 4.1 * calc.cos(a + d * 0.9), cy + 4.1 * calc.sin(a + d * 0.9))
      line(p0, p1, stroke: 0.8pt + red)
    }
  }
  // 中央 7 丝钢绞线
  let rc = 0.34
  let ro = 0.58
  circle((cx, cy), radius: rc, fill: rgb("#e8edf6"), stroke: 0.7pt + ink)
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    circle((cx + ro * calc.cos(a), cy + ro * calc.sin(a)), radius: rc, fill: rgb("#e8edf6"), stroke: 0.7pt + ink)
  }
  // 半径标注
  line((cx, cy), (cx - 0.9, cy + 0.6), stroke: 0.5pt + ink)
  lbl(cx - 1.15, cy + 0.85, [$R_i$], size: 7.6pt, style: "italic")
  line((cx, cy), (cx + 1.65, cy + 1.2), stroke: 0.5pt + ink)
  lbl(cx + 1.95, cy + 0.95, [$R_o$], size: 7.6pt, style: "italic")
  line((cx, cy), (cx + 2.6, cy - 1.55), stroke: 0.5pt + ink)
  lbl(cx + 2.6, cy - 1.75, [$R_u$], size: 7.6pt, style: "italic")
  line((cx, cy), (cx - 2.4, cy - 1.95), stroke: 0.5pt + ink)
  lbl(cx - 2.45, cy - 2.15, [$R_c$], size: 7.6pt, style: "italic")
  // 保护层厚度 C（未开裂区外边界到开裂区内边界的径向尺寸）
  let xC = 6.55
  let yOut = 5.0 + calc.sqrt(4.35 * 4.35 - (xC - 5.0) * (xC - 5.0))
  let yIn = 5.0 + calc.sqrt(3.05 * 3.05 - (xC - 5.0) * (xC - 5.0))
  line((xC, yIn + 0.04), (xC, yOut - 0.04), stroke: 0.5pt + ink)
  line((xC - 0.1, yOut - 0.04), (xC + 0.1, yOut - 0.04), stroke: 0.5pt + ink)
  line((xC - 0.1, yIn + 0.04), (xC + 0.1, yIn + 0.04), stroke: 0.5pt + ink)
  lbl(xC + 0.2, (yIn + yOut) / 2, [$C$], size: 8pt, style: "italic")

  // 中文标注（与图中区域一一对应）
  lbl(5.0, 8.66, [未开裂区], size: 7.8pt)
  lbl(3.15, 1.72, [混凝土结构], size: 7.4pt)
  lbl(5.0, 2.32, [开裂区], size: 7.8pt)
  lbl(5.0, 3.45, [钢绞线], size: 7.8pt)
  line((5.0, 3.95), (5.0, 3.62), stroke: 0.45pt + ink)
  lbl(7.5, 7.4, [内部裂缝], size: 7.8pt, fill: red)
  arrow((7.35, 7.15), (6.85, 6.62), th: 0.55pt, col: red)
})
