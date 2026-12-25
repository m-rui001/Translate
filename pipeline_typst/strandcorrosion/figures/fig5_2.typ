// 图 5.2 高度为 dz 的钢绞线微段示意图（七丝钢绞线：中心丝 + 6 根外层丝）
#set page(width: 14cm, height: 4.64cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14, 4.64)

  // 外层 6 根螺旋钢丝截面（斜向圆柱用椭圆叠加表示）
  let centers = ((2.35, 3.15), (3.55, 3.35), (4.65, 2.75), (4.55, 1.75), (3.35, 1.35), (2.2, 1.95))
  // 先画中心丝
  circle((3.35, 2.35), radius: 0.42, fill: rgb("#d8cfa8"), stroke: 0.7pt + ink)
  // 外层钢丝（高为 dz 的短圆柱：上下椭圆 + 侧边）
  let wire(cx, cy) = {
    let rx = 0.55
    let ry = 0.26
    let dz = 0.75
    // 侧面
    poly(((cx - rx, cy), (cx - rx, cy + dz), (cx + rx, cy + dz), (cx + rx, cy)), fill: rgb("#e5dcb8"), col: ink, th: 0.65pt, close: true)
    // 上椭圆
    let pts = ()
    for i in range(24) {
      let t = i / 24 * 2 * calc.pi
      pts.push((cx + rx * calc.cos(t), cy + dz + ry * calc.sin(t)))
    }
    line(..pts, close: true, fill: rgb("#ece3c2"), stroke: 0.65pt + ink)
    // 下椭圆
    let pts2 = ()
    for i in range(24) {
      let t = i / 24 * 2 * calc.pi
      pts2.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t)))
    }
    line(..pts2, close: true, fill: rgb("#e5dcb8"), stroke: 0.65pt + ink)
  }
  // 后画的前后钢丝（按上/下位置）
  wire(2.55, 2.95)
  wire(3.75, 3.05)
  wire(4.65, 2.45)
  wire(4.45, 1.55)
  wire(3.25, 1.45)
  wire(2.15, 2.15)
  // 中心钢丝（上表面椭圆）
  let cp = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    cp.push((3.35 + 0.42 * calc.cos(t), 2.35 + 0.22 * calc.sin(t)))
  }
  line(..cp, close: true, fill: rgb("#d0c69c"), stroke: 0.65pt + ink)

  // 微段高度 dz 标注
  line((5.65, 3.45), (5.65, 4.2), stroke: 0.5pt + ink)
  line((5.55, 3.45), (5.75, 3.45), stroke: 0.5pt + ink)
  line((5.55, 4.2), (5.75, 4.2), stroke: 0.5pt + ink)
  lbl(5.95, 3.82, [$dif z$], size: 7.6pt, style: "italic")
  // 圆弧半径/角度标注
  line((3.35, 2.35), (4.6, 2.4), stroke: 0.5pt + ink, dash: "dashed")
  lbl(4.15, 2.62, [$R_o$], size: 7.6pt, style: "italic")
  lbl(3.28, 2.72, [$R_c$], size: 7.6pt, style: "italic")
  // 受力微元
  line((2.55, 3.3), (2.55, 4.08), stroke: 0.8pt + red)
  arrow((2.55, 3.3), (2.55, 4.15), col: red, th: 0.8pt)
  lbl(2.1, 3.9, [$d A$], size: 7.5pt, style: "italic", fill: red)
  // 纵向/扭转标注
  line((0.45, 4.15), (1.35, 4.15), stroke: 0.8pt + ink)
  arrow((0.45, 4.15), (1.5, 4.15), th: 0.8pt)
  lbl(0.45, 4.45, [纵向], size: 7pt)
  lbl(4.9, 4.35, [钢丝], size: 7.4pt)
  arrow((4.4, 4.25), (3.85, 3.85), th: 0.55pt)
  lbl(3.35, 0.95, [中心丝], size: 7.4pt)
  arrow((3.35, 1.15), (3.35, 1.9), th: 0.55pt)
  // 切出微段轮廓（红色虚线）
  rect((1.6, 1.75), (5.15, 4.35), stroke: (paint: red, thickness: 0.6pt, dash: "dashed"), fill: none)
})
