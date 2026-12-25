// 图 3.14 裂缝宽度、腐蚀损失与预应力水平的三维关系（a 试验；b 预测）
#set page(width: 12.5cm, height: 9.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.5, 9.3)

  // 三维斜投影：x=腐蚀损失(%) 向右，y=裂缝宽度(mm) 向上，z=预应力水平(MPa) 斜向左上
  let O = (4.4, 2.0)
  let ex = (11.5, 2.0)     // x 轴屏幕方向
  let ey = (4.4, 8.2)      // y 轴屏幕方向
  let ez = (-3.0, 1.35)    // z 轴屏幕方向（指向左后）

  // 三个坐标平面的浅色底板/网格
  // x-y 底面（z=0）
  poly((O, ex, (ex.at(0) + ez.at(0), ex.at(1) + ez.at(1)), (O.at(0) + ez.at(0), O.at(1) + ez.at(1))), fill: luma(248), col: lgray, th: 0.5pt)
  // x-z 底面前侧? 竖面（y=0 处）：x 向右、z 斜左上
  // 坐标轴
  arrow(O, ex, th: 1.1pt)
  arrow(O, ey, th: 1.1pt)
  arrow(O, (O.at(0) + ez.at(0), O.at(1) + ez.at(1)), th: 1.1pt)
  // x 轴刻度：0~7%
  for i in range(8) {
    let t = i / 7
    let p = (O.at(0) + (ex.at(0) - O.at(0)) * t, O.at(1) + (ex.at(1) - O.at(1)) * t)
    line(p, (p.at(0), p.at(1) - 0.07), stroke: 0.55pt + ink)
    content((p.at(0), p.at(1) - 0.1), anchor: "north", text(size: 5.8pt, str(i)))
  }
  lbl(8.0, 1.45, [腐蚀损失（%）], size: 7pt)
  // y 轴刻度：0~0.8
  for i in range(5) {
    let t = i / 4
    let p = (O.at(0), O.at(1) + (ey.at(1) - O.at(1)) * t)
    line((p.at(0) - 0.07, p.at(1)), p, stroke: 0.55pt + ink)
    content((p.at(0) - 0.1, p.at(1)), anchor: "east", text(size: 5.8pt, str(calc.round(i * 0.2, digits: 1))))
  }
  content((O.at(0) - 0.55, 5.2), anchor: "center", text(size: 7pt, trot([裂缝宽度（mm）])))
  // z 轴刻度：预应力水平（0、0.25f_p、0.5f_p、0.75f_p）
  for (i, lab) in ([0], [0.25$f_p$], [0.5$f_p$], [0.75$f_p$]).enumerate() {
    let t = i / 3
    let p = (O.at(0) + ez.at(0) * t, O.at(1) + ez.at(1) * t)
    line((p.at(0) - 0.07, p.at(1)), p, stroke: 0.55pt + ink)
    content((p.at(0) - 0.12, p.at(1)), anchor: "east", text(size: 5.8pt, lab))
  }
  content((0.75, 4.25), anchor: "center", text(size: 7pt, trot([预应力水平])))

  // 沿 z 方向不同预应力水平的数据层：每层一个 (x,y) 散点序列（试验值近似）
  let layers = (
    // (t_z, x偏移, 散点 (x%, y mm), 拟合线)
    (0.0, 0.0, ((0.3, 0.05), (0.55, 0.08), (0.85, 0.12), (1.25, 0.17), (1.6, 0.21), (2.1, 0.27), (2.6, 0.32), (3.2, 0.4), (3.8, 0.46), (4.4, 0.54), (5.0, 0.6), (5.6, 0.68), (6.2, 0.74))),
    (0.33, 0.0, ((0.35, 0.06), (0.7, 0.1), (1.05, 0.15), (1.45, 0.2), (1.9, 0.26), (2.4, 0.32), (2.95, 0.39), (3.5, 0.45), (4.1, 0.52), (4.7, 0.58), (5.3, 0.65), (5.9, 0.71))),
    (0.66, 0.0, ((0.25, 0.04), (0.6, 0.09), (0.95, 0.13), (1.3, 0.18), (1.75, 0.23), (2.2, 0.29), (2.7, 0.35), (3.25, 0.42), (3.8, 0.48), (4.35, 0.55), (4.9, 0.61), (5.5, 0.68))),
    (1.0, 0.0, ((0.2, 0.03), (0.5, 0.07), (0.82, 0.11), (1.15, 0.16), (1.55, 0.21), (2.0, 0.27), (2.45, 0.33), (2.95, 0.4), (3.5, 0.46), (4.0, 0.53), (4.6, 0.6), (5.2, 0.66))),
  )
  let map3(tz, xp, yp) = {
    // 基准 O 处；x 方向按概率比例、y 方向按裂缝宽度（0~0.8 映射到 ey 长度）
    let sx = xp / 7.0
    let sy = yp / 0.8
    (O.at(0) + ex.at(0) * sx + ez.at(0) * tz - O.at(0) * 0, O.at(1) + (ey.at(1) - O.at(1)) * sy + ez.at(1) * tz)
  }
  // 注意：mapper 中 x 轴长度取 ex-O
  let map3(tz, xp, yp) = {
    let sx = xp / 7.0
    let sy = yp / 0.8
    (O.at(0) + (ex.at(0) - O.at(0)) * sx + ez.at(0) * tz, O.at(1) + (ey.at(1) - O.at(1)) * sy + ez.at(1) * tz)
  }
  for (tz, _, pts) in layers {
    for p in pts { dot(..map3(tz, p.at(0), p.at(1)), r: 0.045, fill: ink) }
    // 拟合直线
    let a = map3(tz, 0.0, 0.01)
    let b = map3(tz, 6.4, 0.78)
    line(a, b, stroke: 0.75pt + red)
  }
  // 曲面/层间细线连接（表现三维趋势面）
  // 四个角点连线
  for xp in (0.0, 6.4) {
    line(map3(0, xp, 0.02), map3(1, xp, 0.012), stroke: 0.45pt + mgray, dash: "dashed")
  }
  lbl(6.6, 8.7, [试验值], size: 8pt)
  lbl(6.6, 8.25, [三层散点按预应力水平排列], size: 6.2pt, fill: gray)
})
