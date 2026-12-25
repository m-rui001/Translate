// 图 K.29 IEC 61000-4-4 EFT/群脉冲测试装置（横向内容旋转 90° 排布，与原图一致）
// CeTZ 手绘：接地参考平面、EUT、AE、耦合/去耦网络、容性耦合钳、EFT 发生器与尺寸标注。
#import "./_kit.typ": *

#fig(367, 688, 10.5, u => {
  let Wp = 688.0
  let Q(x, y) = (y * u, -(Wp - x) * u)
  let L(a, b, t: 1pt, col: black, dash: none) = {
    let s = if dash == none { t + col } else { (paint: col, thickness: t, dash: dash) }
    draw.line(Q(a.at(0), a.at(1)), Q(b.at(0), b.at(1)), stroke: s)
  }
  let R(x0, y0, x1, y1, t: 1pt, col: black, fill: none) = {
    let p = ((x0, y0), (x1, y0), (x1, y1), (x0, y1))
    draw.line(..p.map(q => Q(q.at(0), q.at(1))), close: true, stroke: t + col, fill: fill)
  }
  let T(x, y, body, size: 6.8pt, anchor: "center") = {
    let a = if anchor == "left" { "south" } else if anchor == "right" { "north" } else { "center" }
    draw.content(Q(x, y), anchor: a, text(size: size, rotate(-90deg, reflow: true, body)))
  }
  let bl = rgb("#1f5fa8")
  // 接地参考平面（GRP）
  R(40, 285, 640, 360, t: 1.4pt, col: rgb("#333333"), fill: rgb("#eeeeee"))
  T(560, 325, [地面参考平面 (GRP)], size: 7.4pt, anchor: "left")
  // 桌面（绝缘支撑 h=0.1m）
  R(130, 245, 430, 285, t: 1pt, col: rgb("#555555"), fill: rgb("#f4f4f4"))
  T(300, 268, [绝缘支撑 h=0.1m], size: 6.8pt)
  // EUT 蓝色
  R(210, 160, 295, 245, t: 1.5pt, col: bl, fill: rgb("#e8f0fb"))
  T(252, 202, [EUT], size: 8.4pt)
  // AE 设备（大小两个白色盒）
  R(145, 155, 195, 245, t: 1.2pt, col: rgb("#333333"), fill: white)
  T(170, 200, [AE], size: 7.6pt)
  R(185, 125, 235, 175, t: 1.2pt, col: rgb("#333333"), fill: white)
  T(210, 150, [AE], size: 7.6pt)
  // 耦合/去耦网络
  R(90, 190, 140, 245, t: 1.2pt, col: rgb("#333333"), fill: rgb("#f8f8f8"))
  T(115, 217, [联轴器/], size: 6.4pt)
  // AC Mains Supply（带插孔的排）
  R(60, 105, 85, 235, t: 1pt, col: rgb("#333333"), fill: rgb("#e8e8e8"))
  T(72, 170, [交流电源], size: 6.4pt)
  R(400, 105, 425, 200, t: 1pt, col: rgb("#333333"), fill: rgb("#e8e8e8"))
  T(412, 150, [交流电源], size: 6.4pt)
  // 容性耦合钳
  R(330, 220, 445, 246, t: 1.2pt, col: rgb("#333333"), fill: rgb("#dcdcdc"))
  T(388, 233, [电容耦合钳], size: 7pt)
  // EFT 发生器 A / B
  R(95, 250, 150, 282, t: 1pt, col: rgb("#333333"), fill: rgb("#e2e2e2"))
  T(122, 266, [EFT/突发 \ 发生器 (A)], size: 6.2pt)
  R(470, 200, 525, 245, t: 1pt, col: rgb("#333333"), fill: rgb("#e2e2e2"))
  T(497, 222, [EFT/突发 \ 发生器 (B)], size: 6.2pt)
  // 电缆（接地/互连）
  draw.catmull(..((252, 245), (255, 290), (290, 300), (345, 300)).map(q => Q(q.at(0), q.at(1))), stroke: 1.4pt + bl)
  draw.catmull(..((295, 180), (330, 190), (420, 180), (440, 230)).map(q => Q(q.at(0), q.at(1))), stroke: 1.4pt + bl)
  draw.catmull(..((170, 245), (185, 270), (255, 285), (270, 330)).map(q => Q(q.at(0), q.at(1))), stroke: 1.2pt + rgb("#444444"))
  // 尺寸标注 >0.5m, 1.0m, 0.1m
  let dim(a, b, lab) = {
    L(a, b, t: 0.7pt, col: rgb("#444444"))
    let mx = (a.at(0) + b.at(0)) / 2
    let my = (a.at(1) + b.at(1)) / 2
    T(mx + 8, my, lab, size: 6.6pt)
  }
  dim((145, 130), (185, 130), [$> 0.5m$])
  dim((430, 130), (470, 130), [$> 0.5m$])
  dim((295, 120), (330, 120), [1.0m])
  dim((130, 255), (130, 285), [0.1m])
  // 其他说明
  T(350, 390, [根据制造商的规范进行接地连接。 \ 长度在测试计划中指定。], size: 6.8pt, anchor: "left")
  T(490, 300, [接触地面\参考平面 (GRP)], size: 7pt, anchor: "left")
  L((480, 310), (430, 300), t: 0.6pt, col: ink)
  T(100, 330, [接地\电缆], size: 7pt, anchor: "left")
})
