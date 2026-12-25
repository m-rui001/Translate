// 图 13.1  开展研究的科学方法循环示意
// 原图 1063×879
#import "_kit.typ": *
#fig(1063, 879, wcm: 13, h => {
  let (P, rect, circle, ellipse, txt, ln, pl, arr, curve) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl, h.arr, h.curve)
  let blue = rgb("#2b4f9e")
  let light = rgb("#9db4dd")
  // 画一条带箭头的粗弧形箭头（用多边形近似）
  let thick-arrow(p0, p1, p2, w) = {
    // 沿二次贝塞尔曲线采样
    let n = 24
    let left = ()
    let right = ()
    for i in range(0, n + 1) {
      let t = i / n
      let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * p1.at(0) + t * t * p2.at(0)
      let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * p1.at(1) + t * t * p2.at(1)
      // 切线方向
      let dx = 2 * (1 - t) * (p1.at(0) - p0.at(0)) + 2 * t * (p2.at(0) - p1.at(0))
      let dy = 2 * (1 - t) * (p1.at(1) - p0.at(1)) + 2 * t * (p2.at(1) - p1.at(1))
      let len = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / len
      let ny = dx / len
      left.push((x + nx * w, y + ny * w))
      right.push((x - nx * w, y - ny * w))
    }
    // 箭杆
    pl(left + right.rev(), fill: blue, stroke: none, close: true)
    // 箭头（取末端切向）
    let e = left.at(n)
    let s = right.at(n)
    let bx = (e.at(0) + s.at(0)) / 2
    let by = (e.at(1) + s.at(1)) / 2
    let tx = p2.at(0) - p1.at(0)
    let ty = p2.at(1) - p1.at(1)
    let tl = calc.sqrt(tx * tx + ty * ty)
    let ux = tx / tl
    let uy = ty / tl
    let px = -uy
    let py = ux
    pl(((bx + ux * 68, by + uy * 68), (e.at(0) - ux * 6, e.at(1) - uy * 6), (s.at(0) - ux * 6, s.at(1) - uy * 6)),
      fill: blue, stroke: none, close: true)
  }
  // 五个循环箭头
  thick-arrow((470, 48), (560, 10), (604, 62), 18)   // 结论 -> 观察
  thick-arrow((832, 238), (888, 300), (850, 386), 18) // 观察 -> 假设
  thick-arrow((760, 604), (700, 698), (622, 706), 18) // 假设 -> 收集
  thick-arrow((404, 720), (280, 704), (256, 606), 18) // 收集 -> 分析
  thick-arrow((196, 392), (150, 290), (212, 228), 18) // 分析 -> 结论
  // ---------- 图标 ----------
  // 1. 网络/结论（左上）
  let net = (148, 126)
  for (dx, dy) in ((0, -46), (-44, -26), (44, -26), (-44, 30), (44, 30), (0, 8)) {
    ln(net, (net.at(0) + dx, net.at(1) + dy), stroke: st(blue, 3pt))
  }
  for (dx, dy, r) in ((0, -46, 11), (-44, -26, 11), (44, -26, 11), (-44, 50, 11), (44, 50, 11)) {
    circle(net.at(0) + dx, net.at(1) + dy, r, fill: blue, stroke: none)
  }
  circle(net.at(0), net.at(1), 13, fill: blue, stroke: none)
  // 2. 头部与齿轮（右上）
  circle(916, 112, 44, fill: blue, stroke: none)
  pl(((950, 128), (968, 150), (968, 172), (940, 172), (920, 160)), fill: blue, stroke: none, close: true)
  // 齿轮（白色）
  let gear(cx, cy, r) = {
    circle(cx, cy, r, fill: white, stroke: none)
    for i in range(0, 8) {
      let a = i * 45deg
      ln((cx + r * 0.75 * calc.cos(a), cy + r * 0.75 * calc.sin(a)),
         (cx + r * 1.25 * calc.cos(a), cy + r * 1.25 * calc.sin(a)), stroke: st(white, 4pt))
    }
    circle(cx, cy, r * 0.35, fill: blue, stroke: none)
  }
  gear(910, 100, 13)
  gear(918, 130, 10)
  // 3. 放大镜与脉冲（右中）
  circle(988, 486, 36, fill: white, stroke: st(blue, 6pt))
  ln((1014, 512), (1046, 546), stroke: st(blue, 12pt))
  pl(((956, 486), (970, 486), (974, 468), (980, 504), (986, 478), (992, 494), (998, 486), (1018, 486)), stroke: st(blue, 4pt))
  // 4. 人群（底部）
  let person(cx, cy, s) = {
    circle(cx, cy - 20 * s, 7 * s, fill: blue, stroke: none)
    pl(((cx - 9 * s, cy + 16 * s), (cx - 8 * s, cy - 8 * s), (cx + 8 * s, cy - 8 * s), (cx + 9 * s, cy + 16 * s)), fill: blue, stroke: none, close: true)
  }
  // 三排人形（1、3、5）
  let row(y, n, x0, dx) = {
    for i in range(0, n) {
      person(x0 + i * dx, y, 0.9)
    }
  }
  row(790, 1, 530, 0)
  row(830, 3, 505, 25)
  row(870, 5, 480, 25)
  // 5. 折线图（左中）
  ln((18, 470), (18, 560), stroke: st(blue, 6pt))
  ln((18, 560), (96, 560), stroke: st(blue, 6pt))
  pl(((22, 548), (48, 514), (70, 530), (92, 476)), stroke: st(blue, 5pt))
  for (x, y) in ((22, 548), (48, 514), (70, 530), (92, 476)) {
    circle(x, y, 8, fill: blue, stroke: none)
  }
  // ---------- 文字 ----------
  txt(362, 108, "绘制", size: 28pt, fill: blue)
  txt(362, 160, "结论", size: 28pt, fill: blue)
  txt(770, 110, "观测/", size: 28pt, fill: blue)
  txt(770, 162, "理论", size: 28pt, fill: blue)
  txt(880, 480, "生成", size: 28pt, fill: blue)
  txt(880, 534, "假设", size: 28pt, fill: blue)
  txt(532, 716, "收集", size: 28pt, fill: blue)
  txt(532, 768, "数据", size: 28pt, fill: blue)
  txt(210, 488, "分析", size: 28pt, fill: blue)
  txt(210, 542, "数据", size: 28pt, fill: blue)
})
