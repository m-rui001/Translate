// 图 3.5 位移控制层中的剪切变形与滑移系示意
// 原图 604×593 px；按像素坐标（左上原点、y 向下）量取重绘。
// (a) 未变形块体 Lz×Lx，顶部为“位移控制层”；(b) 变形后块体：位移 A、剪切带厚 λ、剪切角 γ，
//      中部为两个应变梯度层夹一层剪切区，速度箭头 v；(c) 两种案例（case-1 / case-2）的滑移系。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 604
#let H = 593
#let P(x, y) = (x * u, -y * u)
// 像素长度 → 长度
#let px(k) = k * u * 1cm

#let ink = rgb("#1a1a1a")
#let c-body-a = rgb("#b4b4b4")   // (a) 块体主色
#let c-strip = rgb("#a4a4a4")    // (a) 上下条带（位移控制层）
#let c-body-b = rgb("#a4a4a4")   // (b) 块体主色
#let c-band = rgb("#737373")     // 应变梯度层（深灰）
#let c-shear = rgb("#bebebe")    // 剪切区（浅灰）
#let c-thin = rgb("#cfcfcf")     // 面板 (c) 灰色晶格线
#let c-dim = rgb("#333333")

#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 10pt, lang: "zh", region: "cn")

#let sans(body, size: 11pt) = text(font: "Arial", size: size, body)

// 线段
#let seg(a, b, w: 1.2pt, c: ink, dash: none) = {
  if dash == none {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w))
  } else {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w, dash: dash))
  }
}
// 折线/闭合多边形
#let poly(pts, w: 1.2pt, c: ink, fill: none, closed: false) = {
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), close: closed, fill: fill, stroke: (paint: c, thickness: w))
}
// 实心三角箭头（像素坐标方向）
#let ahead(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let qx = -uy * hw
  let qy = ux * hw
  poly(((tip.at(0), tip.at(1)), (bx - qx, by - qy), (bx + qx, by + qy)), w: 0.5pt, c: c, fill: c, closed: true)
}
// 单箭头（杆 + 头）
#let arrow(a, b, w: px(3), head: 12, hw: 6, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  seg(a, (b.at(0) - dx / n * head * 0.8, b.at(1) - dy / n * head * 0.8), w: w, c: c)
  ahead(b, (dx, dy), head, hw, c: c)
}
// 双箭头（用于尺寸线）
#let darrow(a, b, w: 1.3pt, head: 11, hw: 4, c: c-dim) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  seg((a.at(0) + dx / n * head * 0.7, a.at(1) + dy / n * head * 0.7), (b.at(0) - dx / n * head * 0.7, b.at(1) - dy / n * head * 0.7), w: w, c: c)
  ahead(a, (-dx, -dy), head, hw, c: c)
  ahead(b, (dx, dy), head, hw, c: c)
}
// 双线绘制晶格连线（面板 c 灰线）
#let wire(pts) = {
  for i in range(pts.len() - 1) {
    seg(pts.at(i), pts.at(i + 1), w: px(1.1), c: c-thin)
  }
}
// 原子：实心（深灰）或浅灰
#let atom(c, dark: true, r: 8.2) = {
  if dark {
    draw.circle(P(c.at(0), c.at(1)), radius: px(r), fill: rgb("#444444"), stroke: (paint: rgb("#111111"), thickness: px(1.6)))
  } else {
    draw.circle(P(c.at(0), c.at(1)), radius: px(r), fill: rgb("#c2c2c2"), stroke: (paint: rgb("#444444"), thickness: px(1.8)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(604, 593), fill: white, stroke: none)

  // ============ 顶部：位移控制层文字 + 两支下指箭头 ============
  draw.content(P(280, 20), sans(size: 12pt)[位移控制层])
  arrow((192, 32), (186, 50), w: px(1.6), head: 7, hw: 3.2, c: ink)
  arrow((363, 33), (367, 52), w: px(1.6), head: 7, hw: 3.2, c: ink)
  draw.content(P(27, 65), text(size: 14pt)[(a)])
  draw.content(P(307, 65), text(size: 14pt)[(b)])
  draw.content(P(121, 427), text(size: 14pt)[(c)])

  // ============ 面板 (a)：未变形块体 ============
  // 内部填色：主色 + 上下位移控制层条带
  draw.rect(P(83.5, 70.5), P(245, 339.5), fill: c-body-a, stroke: none)
  draw.rect(P(83.5, 70.5), P(245, 90), fill: c-strip, stroke: none)
  draw.rect(P(83.5, 320), P(245, 339.5), fill: c-strip, stroke: none)
  // 外框粗线
  draw.rect(P(79, 66.5), P(249.5, 343.5), fill: none, stroke: (paint: ink, thickness: px(9)))

  // 尺寸 Lz（左）与 Lx（下）
  darrow((56, 66), (56, 343))
  seg((42, 66), (70, 66), w: 1.3pt, c: c-dim)
  seg((42, 343), (70, 343), w: 1.3pt, c: c-dim)
  draw.content(P(33, 215), text(size: 13pt, style: "italic")[$L_z$])
  darrow((79, 359), (249.5, 359))
  seg((79, 347), (79, 371), w: 1.3pt, c: c-dim)
  seg((249.5, 347), (249.5, 371), w: 1.3pt, c: c-dim)
  draw.content(P(164, 376), text(size: 13pt, style: "italic")[$L_x$])

  // (a) → (b) 空心块箭头（灰线轮廓）
  poly(((281, 198), (293, 198), (293, 187), (315, 209), (293, 228), (293, 220), (281, 220)), w: px(1.8), c: rgb("#555555"), fill: white, closed: true)

  // ============ 面板 (b)：变形后块体 ============
  // 块体中心线多边形：上部 332..505，经斜剪切过渡平移至下部 365..538
  let bl = ((332, 66), (505, 66), (505, 213), (538, 268), (538, 343), (365, 343), (365, 263), (332, 216))
  poly(bl, w: 0, c: c-body-b, fill: c-body-b, closed: true)
  // 三明治条带：上应变梯度层（深）— 剪切区（浅）— 下应变梯度层（深）
  // 左右边界随斜边移动
  let xl(yy) = 332 + 0.70 * calc.max(0, yy - 216)
  let xr(yy) = 505 + 0.60 * calc.max(0, yy - 213)
  poly(((xl(207), 207), (xr(207), 207), (xr(224), 224), (xl(224), 224)), fill: c-band, c: c-band, closed: true, w: 0.1pt)
  poly(((xl(224), 224), (xr(224), 224), (xr(255), 255), (xl(255), 255)), fill: c-shear, c: c-shear, closed: true, w: 0.1pt)
  poly(((xl(255), 255), (xr(255), 255), (xr(275), 275), (xl(275), 275)), fill: c-band, c: c-band, closed: true, w: 0.1pt)
  // 左角部白色楔形（剪切带入口处）与剪切角 γ
  poly(((350, 214), (381, 242), (350, 242)), fill: white, c: white, closed: true, w: 0.1pt)
  seg((350, 214), (381, 242), w: px(1.6), c: rgb("#333333"))
  draw.content(P(367, 231), text(size: 11pt, style: "italic")[$gamma$])
  // 块体外框粗线
  poly(bl, w: px(10), c: ink, closed: true)

  // 条带文字（Arial，深色带内白描边不必要；原图为深色字）
  draw.content(P(411, 219), sans(size: 10.5pt)[应变梯度])
  draw.content(P(419, 238), sans(size: 10.5pt)[剪切区])
  draw.content(P(439, 266), sans(size: 10.5pt)[应变梯度])

  // 虚线：变形前左下角位置
  seg((322, 214), (322, 290), w: 1.4pt, c: c-dim, dash: (4pt, 3pt))
  seg((322, 290), (360, 290), w: 1.4pt, c: c-dim, dash: (4pt, 3pt))

  // 位移 A 尺寸（右上）
  seg((508, 192), (508, 214), w: 1.3pt, c: c-dim)
  seg((546, 192), (546, 214), w: 1.3pt, c: c-dim)
  darrow((508, 204), (546, 204))
  draw.content(P(527, 188), text(size: 11pt, style: "italic")[$A$])

  // 剪切带厚 λ 尺寸（右侧，竖排）
  seg((537, 212), (563, 212), w: 1.3pt, c: c-dim)
  seg((537, 270), (563, 270), w: 1.3pt, c: c-dim)
  darrow((554, 212), (554, 270))
  draw.content(P(569, 241), text(size: 11pt, style: "italic", rotate(-90deg, reflow: true)[$lambda$]))

  // 速度矢量 v（块内向上粗箭头）
  arrow((421, 201), (421, 124), w: px(5), head: 17, hw: 9, c: ink)
  draw.content(P(441, 178), text(size: 12pt, style: "italic")[$v$])

  // 坐标系三轴（右上角）：z 向上、x 向右、y 斜指左下
  arrow((540, 116), (540, 72), w: px(3.2), head: 12, hw: 6, c: ink)
  arrow((540, 116), (602, 116), w: px(3.2), head: 12, hw: 6, c: ink)
  draw.content(P(551, 62), text(size: 12pt, style: "italic")[$z$])
  draw.content(P(584, 108), text(size: 12pt, style: "italic")[$x$])
  draw.content(P(524, 121), text(size: 12pt, style: "italic")[$y$])

  // ============ 面板 (c)：两种滑移系案例 ============
  // ---------- case-1 ----------
  // 灰色晶格线：外六边形 + 中心到六个顶点的连线
  let hex1 = ((200, 433), (245, 434), (265, 472), (242, 512), (201, 512), (181, 472))
  for i in range(6) {
    wire((hex1.at(i), hex1.at(calc.rem(i + 1, 6))))
    wire(((223, 471), hex1.at(i)))
  }
  // 原子：6 个外围 + 1 个中心为深色，3 个为浅色
  for c in ((200, 433), (245, 434), (265, 472), (242, 512), (201, 512), (181, 472), (223, 471)) {
    atom(c, dark: true)
  }
  for c in ((223, 445), (202, 487), (245, 487)) {
    atom(c, dark: false)
  }
  // 左下三支细灰箭头（滑移方向）
  arrow((158, 532), (185, 476), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  arrow((176, 528), (201, 489), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  arrow((192, 525), (212, 482), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  // 粗箭头：水平（iii）、右上斜（i）、右下斜（ii）
  arrow((170, 459), (290, 459), w: px(5), head: 16, hw: 8, c: ink)
  arrow((210, 522), (271, 430), w: px(5), head: 16, hw: 8, c: ink)
  arrow((193, 446), (243, 522), w: px(5), head: 16, hw: 8, c: ink)
  // 罗马数字标注
  draw.content(P(166, 459), anchor: "east", sans(size: 10.5pt)[iii])
  draw.content(P(273, 416), sans(size: 10.5pt)[i])
  draw.content(P(247, 530), sans(size: 10.5pt)[ii])
  draw.content(P(189, 548), sans(size: 11pt)[滑移系])
  draw.content(P(233, 573), sans(size: 13pt)[情况 1])

  // ---------- case-2 ----------
  let hex2 = ((382, 424), (432, 446), (430, 492), (390, 516), (355, 492), (348, 448))
  for i in range(6) {
    wire((hex2.at(i), hex2.at(calc.rem(i + 1, 6))))
    wire(((392, 470), hex2.at(i)))
  }
  for c in ((382, 424), (432, 446), (430, 492), (390, 516), (355, 492), (348, 448), (392, 470)) {
    atom(c, dark: true)
  }
  for c in ((380, 448), (372, 492), (420, 470)) {
    atom(c, dark: false)
  }
  // 左下三支细灰箭头
  arrow((338, 530), (352, 495), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  arrow((356, 524), (370, 496), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  arrow((374, 521), (386, 517), w: px(1.4), head: 8, hw: 3.4, c: rgb("#555555"))
  // 粗箭头：竖直向下（III）、右上斜（II）、左上斜（I）
  arrow((405, 416), (405, 522), w: px(5), head: 16, hw: 8, c: ink)
  arrow((335, 488), (431, 437), w: px(5), head: 16, hw: 8, c: ink)
  arrow((460, 512), (340, 441), w: px(5), head: 16, hw: 8, c: ink)
  // 罗马数字标注
  draw.content(P(385, 414), anchor: "south-east", sans(size: 10.5pt)[III])
  draw.content(P(328, 466), anchor: "east", sans(size: 10.5pt)[II])
  draw.content(P(450, 512), sans(size: 10.5pt)[I])
  draw.content(P(381, 548), sans(size: 11pt)[滑移系])
  draw.content(P(400, 573), sans(size: 13pt)[情况 2])
})
