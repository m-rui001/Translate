// 图 3.21 1/4 对称砂浆块有限元模型及钢绞线/砂浆界面示意
#set page(width: 12.5cm, height: 7.23cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.5, 7.23)

  // ---------- 左侧：1/4 砂浆块三维模型 ----------
  // 外露骨料/砂浆块。斜二测立方体：正面矩形 + 顶面 + 右侧面
  let A = (0.8, 0.75)   // 前左下
  let B = (4.35, 0.75)  // 前右下
  let C = (4.35, 4.15)  // 前右上
  let D = (0.8, 4.15)   // 前左上
  let dx = 1.35
  let dy = 0.95
  // 前面
  poly((A, B, C, D), fill: luma(236), col: ink, th: 0.85pt)
  // 顶面
  poly((D, C, (C.at(0) + dx, C.at(1) + dy), (D.at(0) + dx, D.at(1) + dy)), fill: luma(246), col: ink, th: 0.85pt)
  // 右面
  poly((B, C, (C.at(0) + dx, C.at(1) + dy), (B.at(0) + dx, B.at(1) + dy)), fill: luma(224), col: ink, th: 0.85pt)
  // 内部网格线（前面竖向分格）
  for i in range(1, 6) {
    let x = A.at(0) + i * (B.at(0) - A.at(0)) / 6
    line((x, A.at(1)), (x, D.at(1)), stroke: 0.35pt + mgray)
  }
  for j in range(1, 5) {
    let y = A.at(1) + j * (D.at(1) - A.at(1)) / 5
    line((A.at(0), y), (B.at(0), y), stroke: 0.35pt + mgray)
  }
  // 内部钢绞线（中心孔道，虚线圆 + 阴影）
  circle((2.55, 2.35), radius: 0.42, fill: luma(205), stroke: 0.7pt + ink)
  circle((2.55, 2.35), radius: 0.3, fill: luma(160), stroke: 0.5pt + ink, )
  // 钢绞线钢丝（7 丝）示意
  for (ax, ay) in ((0, 0), (0.16, 0), (-0.16, 0), (0.08, 0.14), (-0.08, 0.14), (0.08, -0.14), (-0.08, -0.14)) {
    dot(2.55 + ax, 2.35 + ay, r: 0.055, fill: luma(70))
  }
  // 对称边界条件（y=0、x=0 面）标注
  lbl(2.55, 0.35, [对称面], size: 7pt)
  arrow((4.9, 0.4), (4.38, 0.72), th: 0.55pt)
  lbl(5.0, 0.35, [砂浆块], anchor: "west", size: 7pt)

  // ---------- 右侧：界面局部放大（钢绞线与砂浆接触面） ----------
  // 放大圆弧段：左为钢绞线钢丝表面，右为砂浆
  let cx = 9.55
  let cy = 4.0
  // 砂浆区域（右半月）
  let R = 2.55
  let r = 1.15
  // 圆弧点
  let arcpts(cx, cy, rr, a0, a1, n) = {
    let ps = ()
    for i in range(n + 1) {
      let th = a0 + (a1 - a0) * i / n
      ps.push((cx + rr * calc.cos(th), cy + rr * calc.sin(th)))
    }
    ps
  }
  let outer = arcpts(cx, cy, R, -70deg, 70deg, 30)
  let inner = arcpts(cx, cy, r, -70deg, 70deg, 30)
  // 砂浆扇形环
  poly(outer + inner.rev(), fill: luma(232), col: ink, th: 0.75pt)
  // 钢绞线钢丝（半圆，左侧）
  poly(arcpts(cx, cy, r, 70deg, 290deg, 30), fill: luma(175), col: ink, th: 0.8pt)
  // 钢丝外表面锈层（同心薄环，橙色）
  let outer2 = arcpts(cx, cy, r + 0.13, -70deg, 70deg, 30)
  let inner2 = arcpts(cx, cy, r, 70deg, -70deg, 30)
  poly(outer2 + arcpts(cx, cy, r, 70deg, 290deg, 30), fill: rgb("#f0c69a"), col: luma(120), th: 0.45pt)
  // 细钢丝纹理（左侧钢丝内点）
  for i in range(9) {
    let th = (110 + i * 18) * calc.pi / 180
    dot(cx + 0.68 * calc.cos(th), cy + 0.68 * calc.sin(th), r: 0.04, fill: luma(90))
  }
  // 界面粘结/法向标注
  arrow((cx + 0.15, cy + 1.62), (cx + 0.48, cy + 1.9), th: 0.55pt)
  lbl(cx + 0.5, cy + 1.98, [砂浆], anchor: "west", size: 7pt)
  arrow((cx - 0.55, cy - 1.25), (cx - 0.95, cy - 1.72), th: 0.55pt)
  lbl(cx - 1.0, cy - 1.82, [钢绞线], anchor: "east", size: 7pt)
  arrow((cx + 0.62, cy - 0.22), (cx + 0.15, cy - 0.45), th: 0.55pt)
  lbl(cx + 0.65, cy - 0.25, [锈层], anchor: "west", size: 7pt)
  lbl(cx, 0.5, [界面局部放大], size: 7pt)

  // 左侧标签 (a) 与右侧 (b)
  lbl(2.7, 5.35, [(a)], size: 9.5pt)
  lbl(9.9, 6.75, [(b)], size: 9.5pt)
})
