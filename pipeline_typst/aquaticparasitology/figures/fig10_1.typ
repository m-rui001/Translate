// 图 10.1 两种实验水槽装置示意图（a / b）
// a：两路进水（Inlet）垂直下泄，经中央导流隔板后进入漏斗形生长槽，底部由 Drain 排水；
// b：两路进水以斜向 V 形汇入漏斗，其余结构相同。
// 左侧水槽养有鱼（寄生虫的终末宿主），漏斗槽中央为寄生桡足类（带卵囊的雌体），上下水色一致。
#set page(width: 13.6cm, height: 8.497cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 781
#let u = 13.6cm / W
// 像素坐标（左上原点，y 向下）→ CeTZ
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(P(x, y), text(size: size, fill: fill, font: "Arial", weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

// 配色
#let water-top = rgb(214, 236, 243)
#let water-deep = rgb(196, 227, 238)
#let line-col = rgb(18, 18, 18)

#context canvas({
  draw.rect((0pt, 0pt), (13.6cm, -8.497cm), fill: white, stroke: none)

  // 鱼（黄条拟鲈类）：金色流线形体、深橄榄色背带、乳白腹侧、体侧 7 条浅色波状纵带；
  // 第一背鳍为低矮硬棘部，第二背鳍为扇形软条部，尾鳍叉形；局部坐标以吻端为原点，体长约 172。
  let fish(ox, oy) = {
    let s = 0.78
    let F(x, y) = P(ox + x * s, oy + y * s)
    // 体高与体中轴函数（沿体轴中段最高、头尾收敛）
    let hh(x) = 26 * calc.sqrt(calc.max(0, calc.sin(calc.pi * (x - 6) / 138)))
    let yc(x) = 45 + 1.5 * calc.sin(calc.pi * x / 170)
    // 1) 尾鳍（半透明黄，先画；叉形，上叶略短）
    draw.line(F(140, 38), F(166, 2), F(173, 4), F(158, 43), F(173, 82), F(166, 84), F(140, 54), close: true,
      fill: rgb(228, 214, 128), stroke: (paint: rgb(130, 120, 70), thickness: 0.5pt))
    for k in range(6) {
      let yy = -12 + k * 5
      draw.line(F(148, 46 + yy * 0.25), F(166 + k * 0.6, 40 + yy * 2.4), stroke: (paint: rgb(150, 138, 80), thickness: 0.4pt))
    }
    // 2) 第一背鳍（硬棘部：低矮的连续棘状轮廓 + 鳍棘线）
    let d1 = ()
    let d1b = ()
    let spine = ()
    for k in range(8) {
      let x = 44 + k * 8.0
      let yb = yc(x) - hh(x) + 1.5
      let yt = yb - (11 - k * 0.7) - 1.6 * calc.sin(k * 1.1)
      d1.push(F(x, yt))
      d1b.push(F(x, yb))
      spine.push((x, yb, yt))
    }
    let d1poly = ()
    for p in d1 { d1poly.push(p) }
    for k in range(8) { d1poly.push(d1b.at(7 - k)) }
    draw.line(..d1poly, close: true, fill: rgb(214, 198, 88), stroke: (paint: rgb(120, 108, 40), thickness: 0.5pt))
    for (x, yb, yt) in spine {
      draw.line(F(x, yb), F(x + 1.2, yt), stroke: (paint: rgb(140, 126, 45), thickness: 0.45pt))
    }
    // 3) 第二背鳍（软条部，扇形圆鳍）
    draw.line(F(100, 21), F(108, 8), F(124, 8), F(137, 26), F(134, 31), F(118, 25), close: true,
      fill: rgb(216, 200, 90), stroke: (paint: rgb(120, 108, 40), thickness: 0.5pt))
    for k in range(5) {
      draw.line(F(106 + k * 6, 23), F(111 + k * 6.5, 11 + k * 3.4), stroke: (paint: rgb(150, 136, 55), thickness: 0.4pt))
    }
    // 4) 臀鳍与腹鳍
    draw.line(F(92, 67), F(106, 80), F(122, 73), F(114, 64), close: true,
      fill: rgb(216, 200, 90), stroke: (paint: rgb(120, 108, 40), thickness: 0.5pt))
    draw.line(F(50, 67), F(57, 80), F(66, 84), F(62, 66), close: true,
      fill: rgb(216, 200, 90), stroke: (paint: rgb(120, 108, 40), thickness: 0.5pt))
    // 5) 躯干（金色流线形）
    draw.line(F(3, 46), F(8, 32), F(36, 18), F(78, 17), F(112, 18), F(134, 28), F(143, 40), F(147, 41),
      F(147, 51), F(142, 54), F(112, 64), F(60, 72), F(30, 65), F(10, 56), F(3, 49), close: true,
      fill: rgb(214, 190, 66),
      stroke: (paint: rgb(90, 84, 40), thickness: 0.6pt))
    // 5a) 背部深橄榄色带（沿上轮廓内缩）
    let back = ()
    for k in range(0, 21) {
      let x = 22 + k * 5.4
      back.push(F(x, yc(x) - 0.92 * hh(x)))
    }
    for k in range(0, 22) {
      let x = 134 - k * 5.4
      back.push(F(x, yc(x) - 0.55 * hh(x)))
    }
    draw.line(..back, close: true, fill: rgb(184, 166, 56), stroke: none)
    // 5b) 腹侧乳白色带（沿下轮廓内缩）
    let belly = ()
    for k in range(0, 20) {
      let x = 28 + k * 5.3
      belly.push(F(x, yc(x) + 0.66 * hh(x)))
    }
    for k in range(0, 21) {
      let x = 129 - k * 5.3
      belly.push(F(x, yc(x) + 0.97 * hh(x)))
    }
    draw.line(..belly, close: true, fill: rgb(244, 237, 172), stroke: none)
    // 6) 体侧浅色波状纵带（7 条，沿体轴随体高收缩）
    for (off, ph) in ((-17, 0.3), (-11, 1.1), (-5, 0.0), (1, 0.6), (7, 1.4), (13, 0.2), (19, 0.9)) {
      let pts = ()
      for k in range(0, 30) {
        let x = 25 + k * 3.9
        let h = hh(x)
        if h < 4 { continue }
        let y = yc(x) + off * (h / 26) + 1.0 * calc.sin(k * 0.8 + ph)
        pts.push(F(x, y))
      }
      if pts.len() > 2 { draw.line(..pts, stroke: (paint: rgb(253, 246, 198), thickness: 1.1pt * s)) }
    }
    // 7) 鳃盖与口（微张口裂）
    draw.bezier(F(34, 26), F(40, 38), F(40, 50), F(34, 61), stroke: (paint: rgb(110, 96, 45), thickness: 0.65pt))
    draw.bezier(F(4, 47), F(8, 49), F(12, 50), F(15, 50), stroke: (paint: rgb(80, 70, 35), thickness: 0.6pt))
    draw.bezier(F(6, 51.5), F(9, 51.5), F(12, 51.5), F(15, 51), stroke: (paint: rgb(80, 70, 35), thickness: 0.45pt))
    // 8) 胸鳍（半透明黄）
    draw.line(F(38, 47), F(56, 44), F(62, 55), F(47, 56), close: true,
      fill: rgb(234, 222, 146), stroke: (paint: rgb(140, 128, 70), thickness: 0.45pt))
    // 9) 眼：外白圈 + 淡蓝虹膜 + 黑瞳 + 高光
    draw.circle(F(27, 33), radius: 4.9 * s * u, fill: rgb(240, 238, 210), stroke: (paint: rgb(70, 65, 40), thickness: 0.55pt))
    draw.circle(F(27, 33), radius: 3.5 * s * u, fill: rgb(150, 190, 200), stroke: none)
    draw.circle(F(27.4, 33), radius: 2.0 * s * u, fill: rgb(20, 20, 22), stroke: none)
    draw.circle(F(26.5, 32), radius: 0.8 * s * u, fill: white, stroke: none)
  }

  // ---------- 通用工具 ----------
  // 水槽：白底 + 波浪水面以下的浅蓝水体 + 黑色边框；有鱼时调用 fish()
  let tank(x0, y0, x1, y1, fish-on: false, fx: 0, fy: 0) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: line-col, thickness: 0.85pt))
    // 水体：顶部为周期性波浪线，向下填满至槽底
    let pts = ()
    let wy = y0 + 13
    for k in range(0, 70) {
      let x = x0 + 1 + (x1 - x0 - 2) * k / 69
      pts.push(P(x, wy + 6 * calc.sin(2 * calc.pi * (x - x0) / 88)))
    }
    pts.push(P(x1 - 1, y1 - 1))
    pts.push(P(x0 + 1, y1 - 1))
    draw.line(..pts, close: true, fill: rgb(211, 234, 242), stroke: none)
    // 水体下部略深的一条横向浅带，模拟原图水色渐变
    draw.line(P(x0 + 2, y1 - 38), P(x1 - 2, y1 - 38), P(x1 - 2, y1 - 2), P(x0 + 2, y1 - 2), close: true, fill: rgb(200, 228, 238), stroke: none)
    draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: line-col, thickness: 0.85pt))
    if fish-on { fish(fx, fy) }
  }

  // 管道：沿中心线采样 cubic Bezier 折线，用「黑粗线 + 白稍细线」叠出双线空心管道
  let bez(p0, p1, p2, p3, n) = {
    let pts = ()
    for k in range(n + 1) {
      let t = k / n
      let mt = 1 - t
      let x = mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0)
      let y = mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1)
      pts.push(P(x, y))
    }
    pts
  }
  // segs 为 4 的倍数个控制点，每 4 点构成一段 cubic Bezier
  let pipe(segs) = {
    let pts = ()
    for q in range(0, segs.len(), step: 4) {
      let b = bez(segs.at(q), segs.at(q + 1), segs.at(q + 2), segs.at(q + 3), 14)
      for p in b { pts.push(p) }
    }
    draw.line(..pts, stroke: (paint: rgb(18, 18, 18), thickness: 5.2pt))
    draw.line(..pts, stroke: (paint: white, thickness: 3.2pt))
  }

  // 块状箭头（进水 Inlet / 出水 Drain）：尖端在 (tx,ty)，ang 为指向（屏幕角度，90=向下）。
  // 结构：矩形标签盒 + 三角形箭头，填浅蓝、黑描边；文字沿箭头方向旋转。
  let block-arrow(tx, ty, ang, hl, hw, bl, bw, txt, label-dir: 1) = {
    let a = ang * 1deg
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    let pt(lx, ly) = P(tx + lx * ca - ly * sa, ty + lx * sa + ly * ca)
    let poly = ((0, 0), (-hl, -hw), (-hl, -bw), (-(hl + bl), -bw), (-(hl + bl), bw), (-hl, bw), (-hl, hw))
    let pts = ()
    for (lx, ly) in poly { pts.push(pt(lx, ly)) }
    draw.line(..pts, close: true, fill: rgb(214, 236, 243), stroke: (paint: line-col, thickness: 0.85pt))
    let lx = -(hl + bl / 2)
    let lp = pt(lx, 0)
    draw.content(lp, text(size: 6.0pt, weight: "bold", font: "Arial", fill: line-col, rotate(label-dir * ang * 1deg, reflow: true, txt)), anchor: "center")
  }

  // 寄生虫（寄生桡足类雌体）：头胸部 + 触角、红褐色膨大躯干、分节腹部与叉尾、三对胸足
  let copepod(cx, cy) = {
    let C(x, y) = P(cx + x, cy + y)
    // 三对胸足（细灰褐分节弯肢）
    for (yy, spread) in ((-40, 1.0), (-22, 1.15), (-4, 0.95)) {
      for side in (-1, 1) {
        let x0 = side * 12
        draw.bezier(C(x0, yy), C(x0 + side * 12 * spread, yy - 5), C(x0 + side * 17 * spread, yy + 5), C(x0 + side * 14 * spread, yy + 14),
          stroke: (paint: rgb(120, 110, 100), thickness: 1.3pt))
        draw.line(C(x0 + side * 14 * spread, yy + 14), C(x0 + side * 19 * spread, yy + 17),
          stroke: (paint: rgb(120, 110, 100), thickness: 1.0pt))
      }
    }
    // 分节腹部（浅灰，6 节，向下渐窄）
    for k in range(7) {
      let w = 8.5 - k * 0.6
      let y0 = 4 + k * 5.2
      draw.rect(C(-w, y0), C(w, y0 + 5.4), fill: rgb(222, 216, 206), stroke: (paint: rgb(110, 102, 94), thickness: 0.55pt), radius: 0.06cm)
    }
    // 叉尾（尾叉两枚尖突）
    draw.line(C(-4, 41), C(-7, 50), C(-3, 52), C(0, 42), C(3, 52), C(7, 50), C(4, 41), close: true,
      fill: rgb(214, 208, 198), stroke: (paint: rgb(100, 94, 86), thickness: 0.55pt))
    // 头胸部
    draw.circle(C(0, -48), radius: (12.5 * u, 10.5 * u), fill: rgb(224, 218, 208), stroke: (paint: rgb(100, 94, 86), thickness: 0.6pt))
    // 一对深色复眼
    draw.circle(C(-4.6, -50), radius: 2.4 * u, fill: rgb(52, 40, 34), stroke: none)
    draw.circle(C(4.6, -50), radius: 2.4 * u, fill: rgb(52, 40, 34), stroke: none)
    // 第一触角（两侧向上弯的角状突起）与额突
    draw.bezier(C(-8, -55), C(-12, -62), C(-17, -66), C(-16, -72), stroke: (paint: rgb(110, 102, 94), thickness: 1.3pt))
    draw.bezier(C(8, -55), C(13, -62), C(17, -66), C(15, -72), stroke: (paint: rgb(110, 102, 94), thickness: 1.3pt))
    draw.line(C(-3, -58), C(-5, -68), stroke: (paint: rgb(110, 102, 94), thickness: 1.0pt))
    draw.line(C(3, -58), C(5, -68), stroke: (paint: rgb(110, 102, 94), thickness: 1.0pt))
    // 红褐色膨大躯干（卵囊/生殖节）
    draw.circle(C(0, -20), radius: (15.5 * u, 27 * u), fill: rgb(158, 74, 60), stroke: (paint: rgb(96, 40, 32), thickness: 0.6pt))
    draw.circle(C(-4, -26), radius: (8 * u, 14 * u), fill: rgb(184, 104, 88), stroke: none)
  }

  // 水槽（a 组）
  tank(6, 56, 203, 176, fish-on: true, fx: 24, fy: 78)
  tank(290, 56, 486, 176)
  // 水槽（b 组）
  tank(566, 57, 763, 176, fish-on: true, fx: 584, fy: 79)
  tank(1040, 57, 1236, 176)

  // 中间分隔竖线
  draw.line(P(535, 135), P(535, 690), stroke: (paint: line-col, thickness: 0.85pt))

  // ---------- a 组 ----------
  // 两根进水弯管
  pipe(((101, 173), (101, 200), (98, 222), (128, 228), (128, 228), (160, 233), (183, 233), (183, 258)))
  pipe(((390, 173), (390, 200), (395, 222), (362, 228), (362, 228), (330, 233), (305, 233), (303, 258)))
  // 漏斗壁：竖直侧壁 + 下部收拢斜壁
  let funnel-al(xl, xr, ytop, ybend, yb, xbl, xbr) = {
    draw.line(P(xl, ytop), P(xl, ybend), P(xbl, yb), stroke: (paint: line-col, thickness: 0.85pt))
    draw.line(P(xr, ytop), P(xr, ybend), P(xbr, yb), stroke: (paint: line-col, thickness: 0.85pt))
  }
  funnel-al(160, 349, 265, 608, 690, 210, 294)
  // 中央导流隔板
  draw.line(P(251.5, 265), P(251.5, 385), stroke: (paint: line-col, thickness: 0.85pt))
  // 两个垂直进水箭头
  block-arrow(183, 352, 90, 52, 44, 55, 31.5, [进水])
  block-arrow(272, 352, 90, 52, 44, 55, 31.5, [进水])
  // 底部排水箭头
  block-arrow(252, 752, 90, 22, 44, 58, 27.5, [排水])
  copepod(252, 502)

  // ---------- b 组 ----------
  // 两根进水弯管（S 形）
  pipe(((626, 173), (626, 198), (622, 214), (648, 221), (648, 221), (692, 231), (738, 222), (754, 254)))
  pipe(((1135, 173), (1135, 198), (1140, 214), (1112, 221), (1112, 221), (1078, 229), (1052, 230), (1051, 254)))
  // 斜向进水箭头（左 52°、右 128°）
  block-arrow(820, 340, 52, 52, 44, 58, 27, [进水], label-dir: 1)
  block-arrow(985, 340, 128, 52, 44, 58, 27, [进水], label-dir: -1)
  // 漏斗壁：由箭头尖端斜向 V 汇入，再折入竖直壁
  draw.line(P(825, 372), P(825, 608), P(870, 690), stroke: (paint: line-col, thickness: 0.85pt))
  draw.line(P(988, 372), P(988, 608), P(949, 690), stroke: (paint: line-col, thickness: 0.85pt))
  // 进水口处的 V 形导流线
  draw.line(P(820, 342), P(908, 408), P(985, 342), stroke: (paint: line-col, thickness: 0.85pt))
  // 右进水箭头尾部到漏斗壁的连接短线
  draw.line(P(985, 342), P(988, 372), stroke: (paint: line-col, thickness: 0.85pt))
  draw.line(P(820, 342), P(825, 372), stroke: (paint: line-col, thickness: 0.85pt))
  // 底部排水箭头
  block-arrow(910, 752, 90, 22, 44, 58, 27.5, [排水])
  copepod(902, 505)

  // ---------- 分图标签 ----------
  T(18, 16, [a], size: 13pt, weight: "bold")
  T(548, 16, [b], size: 13pt, weight: "bold")
})
