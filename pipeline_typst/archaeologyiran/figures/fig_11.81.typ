// =====================================================================
// 图 11.81 —— 圆形青铜器（盘/盾）刻纹拓描图：同心环带图案与右侧提梁
// 原图：figures/fig_11.81.jpg（758×757）
// 说明：以圆心 (383,378) 为基准的同心环带（由内向外）：
//   ① 中央莲瓣/花心（14 瓣）；② 奔跑动物环（犬、羊）；③ 珠链纹带；
//   ④ 小型奔人环；⑤ 厚编绳纹带；⑥ 持盾武士/矛兵环；⑦ 叶纹边带；
//   ⑧ 宽幅宴饮与狩猎环（棕榈、坐饮者、几案、狮、行者）；
//   ⑨ 厚编绳纹带；⑩ 外环（斯芬克斯、持杖人、马车、舞者、棕榈、乐舞队列）；
//   ⑪ 外缘双线；右侧为提梁/环耳（竖绳纹柱 + U 形环 + 横棱 + 圆钮）；
//   右下与底部为残片散线（白色缺口）；左下附 0–5 cm 比例尺。
//   环内人物、动物、车马、棕榈均为手绘示意性矢量重绘，位置/环带/纹样语义照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 758
#let H = 757
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm
#let cx = 383
#let cy = 378

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let dk = rgb("#262626")
#let gy = rgb("#6f6f6f")

// 极坐标 → 像素（a 为屏幕角，0=右，90°=下）
#let G(a, r) = (cx + r * calc.cos(a), cy + r * calc.sin(a))
// 极坐标点 → CeTZ 坐标
#let GP(a, r) = {
  let p = G(a, r)
  P(p.at(0), p.at(1))
}
// 圆环线
#let circ(r, th: 0.7pt, col: ink, dash: none) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: col, thickness: th, dash: dash))
}
// 局部坐标框架：在角 a、半径 r 处，dx 沿切线（顺时针为正），dy 沿径向向外（即人物“向上”）
#let frame(a, r) = {
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  ((dx, dy) => P(cx + (r + dy) * ca - dx * sa, cy + (r + dy) * sa + dx * ca))
}

// 编绳纹带：两向斜线交叉 + 上下边界圆
#let rope(r0, r1, n, th: 1.4pt, col: dk) = {
  for i in range(n) {
    let a = i * 360deg / n
    let b = (i + 1) * 360deg / n
    draw.line(GP(a, r0 - 1), GP(b, r1 + 1), stroke: (paint: col, thickness: th))
    draw.line(GP(b, r0 - 1), GP(a, r1 + 1), stroke: (paint: col, thickness: th))
  }
  circ(r0, th: 0.6pt)
  circ(r1, th: 0.6pt)
}

// 珠链/联珠纹带：沿中线排列小圆珠
#let beadband(r0, r1, step: 6.2, rad: 2.2) = {
  let rm = (r0 + r1) / 2
  let n = int(2 * calc.pi * rm / step)
  for i in range(n) {
    let a = i * 360deg / n
    let p = G(a, rm)
    draw.circle(P(p.at(0), p.at(1)), radius: rad * L, fill: dk, stroke: none)
  }
  circ(r0, th: 0.55pt)
  circ(r1, th: 0.55pt)
}

// 叶纹/鳞纹细边带：密排短斜线
#let leafband(r0, r1, n: 150) = {
  for i in range(n) {
    let a = i * 360deg / n
    let b = (i + 1) * 360deg / n
    draw.line(GP(a, r0 + 1), GP(b, r1 - 1), stroke: (paint: ink, thickness: 0.5pt))
  }
  circ(r0, th: 0.55pt)
  circ(r1, th: 0.55pt)
}

// ---------- 环内母题（Q 为 frame 返回的局部坐标函数） ----------
// 小奔人（最内人物环）
#let runner(Q, s, flip: 0) = {
  draw.circle(Q(flip * 0.25 * s, 0.82 * s), radius: 0.14 * s * L, fill: ink, stroke: none)
  draw.line(Q(flip * 0.15 * s, 0.66 * s), Q(flip * 0.1 * s, 0.34 * s), stroke: (paint: ink, thickness: 0.65pt))
  draw.line(Q(flip * 0.12 * s, 0.55 * s), Q(-0.32 * s, 0.4 * s), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(Q(flip * 0.1 * s, 0.55 * s), Q(0.38 * s, 0.72 * s), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(Q(flip * 0.1 * s, 0.34 * s), Q(-0.32 * s, 0.08 * s), stroke: (paint: ink, thickness: 0.65pt))
  draw.line(Q(flip * 0.1 * s, 0.34 * s), Q(0.34 * s, 0.06 * s), stroke: (paint: ink, thickness: 0.65pt))
  // 飘起的短裙
  draw.line(Q(flip * 0.05 * s, 0.55 * s), Q(flip * 0.42 * s, 0.3 * s), Q(flip * 0.12 * s, 0.28 * s), close: true, fill: dk, stroke: none)
}

// 持盾武士（第 6 环）
#let warrior(Q, s, flip: 0, kneel: false, shield: true) = {
  let yy = if kneel { 0.62 } else { 0.0 }
  // 长矛
  draw.line(Q(0.42 * s, (0.2 + yy) * s), Q(-0.5 * s, (1.32 + yy) * s), stroke: (paint: ink, thickness: 0.85pt))
  // 头
  draw.circle(Q(flip * 0.1 * s, (0.86 + yy) * s), radius: 0.15 * s * L, fill: ink, stroke: none)
  // 躯干
  draw.line(Q(flip * 0.06 * s, (0.72 + yy) * s), Q(0, (0.42 + yy) * s), stroke: (paint: ink, thickness: 0.9pt))
  // 短裙（深色）
  draw.line(Q(-0.16 * s, (0.46 + yy) * s), Q(0.18 * s, (0.46 + yy) * s), Q(0.26 * s, (0.24 + yy) * s), Q(-0.2 * s, (0.24 + yy) * s), close: true, fill: dk, stroke: none)
  // 双腿
  if kneel {
    draw.line(Q(0.05 * s, (0.26 + yy) * s), Q(0.3 * s, 0.14 * s), Q(0.24 * s, 0.02 * s), stroke: (paint: ink, thickness: 0.8pt))
    draw.line(Q(-0.08 * s, (0.26 + yy) * s), Q(-0.34 * s, 0.12 * s), stroke: (paint: ink, thickness: 0.8pt))
  } else {
    draw.line(Q(0.06 * s, 0.26 * s), Q(0.34 * s, 0.0 * s), stroke: (paint: ink, thickness: 0.8pt))
    draw.line(Q(-0.08 * s, 0.26 * s), Q(-0.32 * s, 0.02 * s), stroke: (paint: ink, thickness: 0.8pt))
  }
  // 圆盾（深色盾面 + 白色同心环与十字）
  if shield {
    let sx = flip * 0.3 * s
    let sy = (0.56 + yy) * s
    draw.circle(Q(sx, sy), radius: 0.3 * s * L, fill: dk, stroke: (paint: ink, thickness: 0.6pt))
    draw.circle(Q(sx, sy), radius: 0.21 * s * L, fill: none, stroke: (paint: rgb("#e8e8e8"), thickness: 0.65pt))
    draw.line(Q(sx - 0.3 * s, sy), Q(sx + 0.3 * s, sy), stroke: (paint: rgb("#e8e8e8"), thickness: 0.55pt))
    draw.circle(Q(sx, sy), radius: 0.07 * s * L, fill: rgb("#e8e8e8"), stroke: none)
  }
}

// 棕榈树
#let palm(Q, s, lean: 0) = {
  let top = (0.16 * s + lean * 0.4 * s, 1.02 * s)
  draw.bezier(Q(0.02 * s, 0.02 * s), Q(0.06 * s, 0.34 * s), Q(0.1 * s + lean * 0.2 * s, 0.68 * s), Q(top.at(0), top.at(1)), stroke: (paint: ink, thickness: 1.0pt))
  // 树干纹理
  for i in range(4) {
    let t = 0.2 + i * 0.2
    draw.line(Q(0.02 * s + t * 0.12 * s, t * 0.98 * s), Q(0.07 * s + t * 0.12 * s, t * 0.98 * s + 0.03 * s), stroke: (paint: ink, thickness: 0.45pt))
  }
  // 冠叶（7 片放射状叶）
  for i in range(7) {
    let ang = -150deg + i * 42deg
    let ex = top.at(0) + 0.4 * s * calc.cos(ang)
    let ey = top.at(1) + 0.34 * s * calc.sin(ang) + 0.06 * s
    let mx = top.at(0) + 0.2 * s * calc.cos(ang)
    let my = top.at(1) + 0.24 * s * calc.sin(ang) + 0.02 * s
    draw.bezier(Q(top.at(0), top.at(1)), Q(mx + 0.04 * s, my + 0.08 * s), Q(ex, ey - 0.08 * s), Q(ex, ey), stroke: (paint: ink, thickness: 0.85pt))
    draw.bezier(Q(top.at(0), top.at(1)), Q(mx - 0.04 * s, my + 0.08 * s), Q(ex, ey - 0.04 * s), Q(ex, ey), stroke: (paint: ink, thickness: 0.85pt))
  }
  // 果穗
  draw.circle(Q(top.at(0), top.at(1) - 0.05 * s), radius: 0.05 * s * L, fill: dk, stroke: none)
}

// 坐饮者（侧坐于凳，面向左，举杯）
#let seated(Q, s, flip: 0) = {
  // 凳
  draw.line(Q(flip * 0.34 * s, 0.42 * s), Q(flip * 0.34 * s, 0.02 * s), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(Q(flip * 0.24 * s, 0.42 * s), Q(flip * 0.44 * s, 0.42 * s), stroke: (paint: ink, thickness: 0.8pt))
  // 头
  draw.circle(Q(flip * 0.06 * s, 0.86 * s), radius: 0.14 * s * L, fill: ink, stroke: none)
  // 躯干
  draw.line(Q(flip * 0.08 * s, 0.72 * s), Q(flip * 0.14 * s, 0.44 * s), stroke: (paint: ink, thickness: 1.1pt))
  // 大腿与小腿（屈膝）
  draw.line(Q(flip * 0.14 * s, 0.44 * s), Q(-flip * 0.3 * s, 0.42 * s), Q(-flip * 0.34 * s, 0.06 * s), stroke: (paint: ink, thickness: 1.0pt))
  // 衣袍
  draw.line(Q(flip * 0.16 * s, 0.52 * s), Q(flip * 0.42 * s, 0.34 * s), Q(flip * 0.3 * s, 0.1 * s), Q(flip * 0.12 * s, 0.16 * s), close: true, fill: dk, stroke: none)
  // 举杯的手臂 + 杯
  draw.line(Q(flip * 0.04 * s, 0.68 * s), Q(-flip * 0.24 * s, 0.78 * s), Q(-flip * 0.32 * s, 0.94 * s), stroke: (paint: ink, thickness: 0.85pt))
  draw.line(Q(-flip * 0.38 * s, 0.92 * s), Q(-flip * 0.26 * s, 0.92 * s), Q(-flip * 0.28 * s, 1.04 * s), Q(-flip * 0.36 * s, 1.04 * s), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
}

// 几案（矮桌 + 器皿）
#let table(Q, s) = {
  draw.line(Q(-0.3 * s, 0.44 * s), Q(0.3 * s, 0.44 * s), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(Q(-0.24 * s, 0.44 * s), Q(-0.24 * s, 0.14 * s), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(Q(0.24 * s, 0.44 * s), Q(0.24 * s, 0.14 * s), stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(Q(-0.1 * s, 0.54 * s), radius: 0.07 * s * L, fill: white, stroke: (paint: ink, thickness: 0.65pt))
  draw.line(Q(0.04 * s, 0.44 * s), Q(0.16 * s, 0.44 * s), Q(0.1 * s, 0.58 * s), close: true, fill: dk, stroke: none)
}

// 狮/猛兽（侧身行进）
#let lion(Q, s, flip: 0) = {
  // 躯干
  draw.line(Q(-flip * 0.34 * s, 0.52 * s), Q(0, 0.5 * s), Q(flip * 0.34 * s, 0.56 * s), Q(flip * 0.36 * s, 0.38 * s), Q(0, 0.32 * s), Q(-flip * 0.34 * s, 0.34 * s), close: true, fill: dk, stroke: none)
  // 鬃毛与头
  draw.circle(Q(flip * 0.38 * s, 0.62 * s), radius: 0.18 * s * L, fill: dk, stroke: none)
  draw.circle(Q(flip * 0.44 * s, 0.68 * s), radius: 0.1 * s * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 腿（四条，迈步）
  draw.line(Q(-flip * 0.28 * s, 0.32 * s), Q(-flip * 0.36 * s, 0.04 * s), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(Q(-flip * 0.16 * s, 0.32 * s), Q(-flip * 0.18 * s, 0.06 * s), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(Q(flip * 0.18 * s, 0.34 * s), Q(flip * 0.24 * s, 0.04 * s), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(Q(flip * 0.3 * s, 0.38 * s), Q(flip * 0.40 * s, 0.12 * s), stroke: (paint: ink, thickness: 1.0pt))
  // 尾
  draw.bezier(Q(-flip * 0.36 * s, 0.5 * s), Q(-flip * 0.52 * s, 0.56 * s), Q(-flip * 0.54 * s, 0.74 * s), Q(-flip * 0.44 * s, 0.8 * s), stroke: (paint: ink, thickness: 0.9pt))
}

// 行者/持杖人
#let strider(Q, s, flip: 0, staff: true) = {
  draw.circle(Q(flip * 0.04 * s, 0.86 * s), radius: 0.14 * s * L, fill: ink, stroke: none)
  draw.line(Q(flip * 0.04 * s, 0.72 * s), Q(0, 0.42 * s), stroke: (paint: ink, thickness: 1.0pt))
  // 短衣
  draw.line(Q(-0.14 * s, 0.46 * s), Q(0.18 * s, 0.46 * s), Q(0.22 * s, 0.2 * s), Q(-0.16 * s, 0.2 * s), close: true, fill: dk, stroke: none)
  // 迈步
  draw.line(Q(0.02 * s, 0.42 * s), Q(flip * 0.34 * s, 0.0 * s), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(Q(0, 0.42 * s), Q(-flip * 0.3 * s, 0.04 * s), stroke: (paint: ink, thickness: 0.9pt))
  // 手臂与杖
  if staff {
    draw.line(Q(-flip * 0.4 * s, 0.04 * s), Q(flip * 0.34 * s, 1.06 * s), stroke: (paint: ink, thickness: 0.95pt))
    draw.line(Q(flip * 0.02 * s, 0.66 * s), Q(-flip * 0.06 * s, 0.54 * s), stroke: (paint: ink, thickness: 0.8pt))
  } else {
    draw.line(Q(0, 0.66 * s), Q(flip * 0.34 * s, 0.86 * s), stroke: (paint: ink, thickness: 0.8pt))
  }
}

// 斯芬克斯（狮身人面 + 翼）
#let sphinx(Q, s, flip: 0) = {
  // 狮身
  draw.line(Q(-flip * 0.34 * s, 0.44 * s), Q(0, 0.4 * s), Q(flip * 0.3 * s, 0.46 * s), Q(flip * 0.32 * s, 0.28 * s), Q(0, 0.24 * s), Q(-flip * 0.34 * s, 0.26 * s), close: true, fill: dk, stroke: none)
  // 前腿（抬起/伏卧）
  draw.line(Q(-flip * 0.26 * s, 0.26 * s), Q(-flip * 0.38 * s, 0.06 * s), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(Q(flip * 0.18 * s, 0.26 * s), Q(flip * 0.2 * s, 0.04 * s), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(Q(flip * 0.3 * s, 0.3 * s), Q(flip * 0.38 * s, 0.1 * s), stroke: (paint: ink, thickness: 1.0pt))
  // 人面与头巾
  draw.circle(Q(flip * 0.26 * s, 0.72 * s), radius: 0.16 * s * L, fill: white, stroke: (paint: ink, thickness: 0.85pt))
  draw.line(Q(flip * 0.12 * s, 0.86 * s), Q(flip * 0.26 * s, 0.94 * s), Q(flip * 0.42 * s, 0.84 * s), Q(flip * 0.38 * s, 0.66 * s), stroke: (paint: ink, thickness: 0.9pt))
  // 翼（向上扬起的弧形）
  draw.bezier(Q(flip * 0.04 * s, 0.62 * s), Q(-flip * 0.1 * s, 1.0 * s), Q(-flip * 0.34 * s, 1.1 * s), Q(-flip * 0.4 * s, 0.86 * s), stroke: (paint: ink, thickness: 0.9pt))
  draw.bezier(Q(flip * 0.02 * s, 0.66 * s), Q(-flip * 0.14 * s, 0.94 * s), Q(-flip * 0.28 * s, 0.96 * s), Q(-flip * 0.32 * s, 0.78 * s), stroke: (paint: ink, thickness: 0.7pt))
}

// 马车（马 + 辐轮 + 御者）
#let chariot(Q, s, flip: 0) = {
  // 马身
  draw.line(Q(-flip * 0.42 * s, 0.5 * s), Q(-flip * 0.1 * s, 0.48 * s), Q(flip * 0.06 * s, 0.62 * s), Q(flip * 0.12 * s, 0.78 * s), Q(flip * 0.04 * s, 0.8 * s), Q(-flip * 0.04 * s, 0.62 * s), Q(-flip * 0.36 * s, 0.6 * s), close: true, fill: dk, stroke: none)
  // 马颈与头
  draw.line(Q(flip * 0.02 * s, 0.62 * s), Q(flip * 0.22 * s, 0.84 * s), Q(flip * 0.16 * s, 0.9 * s), Q(-flip * 0.04 * s, 0.74 * s), close: true, fill: dk, stroke: none)
  // 马腿
  for (lx, ldx) in ((-0.34, -0.42), (-0.22, -0.18), (-0.06, 0.06), (0.02, 0.16)) {
    draw.line(Q(flip * lx * s, 0.32 * s), Q(flip * ldx * s, 0.02 * s), stroke: (paint: ink, thickness: 1.1pt))
  }
  // 车辕（斜拉杆）
  draw.line(Q(-flip * 0.44 * s, 0.44 * s), Q(flip * 0.08 * s, 0.54 * s), stroke: (paint: ink, thickness: 0.9pt))
  // 车厢
  draw.line(Q(-flip * 0.48 * s, 0.6 * s), Q(-flip * 0.86 * s, 0.6 * s), Q(-flip * 0.86 * s, 0.38 * s), Q(-flip * 0.5 * s, 0.38 * s), close: true, fill: white, stroke: (paint: ink, thickness: 0.95pt))
  // 御者
  draw.circle(Q(-flip * 0.66 * s, 0.88 * s), radius: 0.11 * s * L, fill: ink, stroke: none)
  draw.line(Q(-flip * 0.66 * s, 0.78 * s), Q(-flip * 0.68 * s, 0.6 * s), stroke: (paint: ink, thickness: 0.9pt))
  // 辐轮
  draw.circle(Q(-flip * 0.66 * s, 0.26 * s), radius: 0.26 * s * L, fill: white, stroke: (paint: ink, thickness: 0.95pt))
  draw.circle(Q(-flip * 0.66 * s, 0.26 * s), radius: 0.07 * s * L, fill: dk, stroke: none)
  for i in range(8) {
    let t = i * 45deg
    draw.line(Q(-flip * 0.66 * s + 0.07 * s * calc.cos(t), 0.26 * s + 0.07 * s * calc.sin(t)), Q(-flip * 0.66 * s + 0.25 * s * calc.cos(t), 0.26 * s + 0.25 * s * calc.sin(t)), stroke: (paint: ink, thickness: 0.55pt))
  }
}

// 舞者（张开的喇叭裙）
#let dancer(Q, s, flip: 0) = {
  draw.circle(Q(flip * 0.04 * s, 0.88 * s), radius: 0.13 * s * L, fill: ink, stroke: none)
  draw.line(Q(flip * 0.04 * s, 0.74 * s), Q(0, 0.5 * s), stroke: (paint: ink, thickness: 0.9pt))
  // 喇叭形长裙
  draw.line(Q(-0.08 * s, 0.52 * s), Q(0.1 * s, 0.52 * s), Q(flip * 0.4 * s, 0.14 * s), Q(-flip * 0.38 * s, 0.12 * s), close: true, fill: dk, stroke: none)
  // 裙上白线
  for i in range(4) {
    draw.line(Q(-0.04 * s + i * 0.04 * s, 0.5 * s), Q(-flip * 0.28 * s + i * 0.16 * s, 0.16 * s), stroke: (paint: rgb("#e8e8e8"), thickness: 0.5pt))
  }
  // 举起的双臂
  draw.line(Q(0.02 * s, 0.7 * s), Q(-flip * 0.3 * s, 0.94 * s), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(Q(0.04 * s, 0.7 * s), Q(flip * 0.32 * s, 0.86 * s), stroke: (paint: ink, thickness: 0.8pt))
  // 双足
  draw.line(Q(0, 0.14 * s), Q(-flip * 0.14 * s, 0.02 * s), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(Q(0, 0.14 * s), Q(flip * 0.12 * s, 0.02 * s), stroke: (paint: ink, thickness: 0.8pt))
}

// 动物（羊/犬，最内动物环）
#let animal(Q, s, horn: true) = {
  // 躯干
  draw.line(Q(-0.38 * s, 0.42 * s), Q(0, 0.4 * s), Q(0.34 * s, 0.44 * s), Q(0.34 * s, 0.3 * s), Q(0, 0.26 * s), Q(-0.4 * s, 0.28 * s), close: true, fill: dk, stroke: none)
  // 颈与头
  draw.line(Q(0.22 * s, 0.4 * s), Q(0.4 * s, 0.62 * s), Q(0.56 * s, 0.6 * s), Q(0.52 * s, 0.5 * s), Q(0.36 * s, 0.44 * s), close: true, fill: dk, stroke: none)
  // 腿（奔跑）
  draw.line(Q(-0.32 * s, 0.28 * s), Q(-0.44 * s, 0.02 * s), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(Q(-0.22 * s, 0.28 * s), Q(-0.14 * s, 0.08 * s), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(Q(0.14 * s, 0.28 * s), Q(0.24 * s, 0.04 * s), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(Q(0.24 * s, 0.3 * s), Q(0.42 * s, 0.12 * s), stroke: (paint: ink, thickness: 1.0pt))
  // 尾
  draw.bezier(Q(-0.4 * s, 0.4 * s), Q(-0.52 * s, 0.5 * s), Q(-0.56 * s, 0.62 * s), Q(-0.46 * s, 0.68 * s), stroke: (paint: ink, thickness: 0.85pt))
  // 角/耳
  if horn {
    draw.bezier(Q(0.46 * s, 0.6 * s), Q(0.46 * s, 0.8 * s), Q(0.3 * s, 0.86 * s), Q(0.24 * s, 0.74 * s), stroke: (paint: ink, thickness: 0.85pt))
    draw.bezier(Q(0.52 * s, 0.6 * s), Q(0.6 * s, 0.74 * s), Q(0.5 * s, 0.84 * s), Q(0.42 * s, 0.8 * s), stroke: (paint: ink, thickness: 0.8pt))
  } else {
    draw.line(Q(0.4 * s, 0.6 * s), Q(0.36 * s, 0.74 * s), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(Q(0.46 * s, 0.6 * s), Q(0.52 * s, 0.72 * s), stroke: (paint: ink, thickness: 0.9pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= ① 中央莲瓣花心 =================
  circ(15.5, th: 0.8pt)
  circ(20, th: 1.0pt)
  circ(22.5, th: 0.6pt)
  // 14 片花瓣：以平滑叶形轮廓采样点绘制（白底黑线），中线为花瓣筋
  for i in range(14) {
    let a0 = (i * 360 / 14) * 1deg
    let hw = 8.8deg
    let pts = ()
    for j in range(9) {
      let t = j / 8
      let sw = calc.sin(calc.pi * t)
      let w = hw * sw * (0.72 + 0.28 * sw)
      pts.push(P(..G(a0 + w, 26 + 27 * t)))
    }
    for j in range(9) {
      let t = 1 - j / 8
      let sw = calc.sin(calc.pi * t)
      let w = hw * sw * (0.72 + 0.28 * sw)
      pts.push(P(..G(a0 - w, 26 + 27 * t)))
    }
    draw.line(close: true, ..pts, fill: white, stroke: (paint: ink, thickness: 0.95pt))
    draw.line(P(..G(a0, 30)), P(..G(a0, 46)), stroke: (paint: ink, thickness: 0.5pt))
  }
  circ(56, th: 1.1pt)
  circ(58.5, th: 0.6pt)

  // ================= ② 奔跑动物环（r 63–100）=================
  for i in range(20) {
    let a = (i * 18 + 4) * 1deg
    let Q = frame(a, 80)
    animal(Q, 14.5, horn: calc.even(i))
  }
  // 动物之间的空地小点
  for i in range(20) {
    let a = (i * 18 + 13) * 1deg
    draw.circle(GP(a, 68), radius: 1.2 * L, fill: ink, stroke: none)
  }
  circ(101, th: 0.7pt)

  // ================= ③ 珠链纹带（r 103–114）=================
  beadband(104, 114, step: 6.4, rad: 2.3)

  // ================= ④ 小型奔人环（r 117–134）=================
  for i in range(26) {
    let a = (i * 360 / 26) * 1deg
    let Q = frame(a, 120)
    runner(Q, 15.0, flip: if calc.even(i) { 1 } else { -1 })
  }
  circ(135, th: 0.65pt)

  // ================= ⑤ 厚编绳纹带（r 136–150）=================
  rope(137, 149, 112, th: 1.35pt)

  // ================= ⑥ 持盾武士环（r 152–195）=================
  for i in range(18) {
    let a = (i * 20 + 6) * 1deg
    let Q = frame(a, 168)
    let flip = if i == 5 or i == 11 { -1 } else if calc.even(i) { 1 } else { -1 }
    warrior(Q, 27, flip: flip, kneel: (i == 8 or i == 15), shield: (i != 3 and i != 12))
  }
  circ(195, th: 0.7pt)
  circ(198, th: 0.6pt)

  // ================= ⑦ 叶纹细边带（r 199–206）=================
  leafband(199.5, 205.5, n: 150)

  // ================= ⑧ 宽幅宴饮/狩猎环（r 207–280）=================
  // 各角度母题（a 为角度，r 为基准半径）
  let motifs = (
    (20, "棕榈"), (38, "坐姿"), (54, "狮"), (72, "坐姿"), (88, "棕榈"),
    (104, "坐姿"), (120, "舞者"), (136, "棕榈"), (150, "棕榈"), (163, "棕榈"),
    (176, "坐姿"), (190, "棕榈"), (203, "strider"), (216, "狮"), (229, "坐姿"),
    (242, "棕榈"), (255, "坐姿"), (268, "坐姿"), (281, "table"), (293, "舞者"),
    (306, "狮"), (320, "坐姿"), (334, "strider"), (348, "坐姿"), (4, "棕榈"),
    (12, "棕榈"), (46, "strider"), (80, "棕榈"), (112, "table"), (145, "棕榈"), (183, "舞者"),
    (209, "坐姿"), (236, "棕榈"), (263, "棕榈"), (287, "棕榈"), (313, "棕榈"), (341, "舞者"),
  )
  for (deg, kind) in motifs {
    let a = deg * 1deg
    let Q = frame(a, 216)
    if kind == "棕榈" { palm(Q, 46, lean: if calc.even(deg) { 1 } else { -1 }) }
    if kind == "坐姿" { seated(Q, 44, flip: if calc.even(deg) { 1 } else { -1 }) }
    if kind == "狮" { lion(Q, 44, flip: if deg > 180 or deg < 90 { 1 } else { -1 }) }
    if kind == "舞者" { dancer(Q, 44, flip: if calc.even(deg) { 1 } else { -1 }) }
    if kind == "strider" { strider(Q, 44, flip: if calc.even(deg) { 1 } else { -1 }) }
    if kind == "table" { table(Q, 32) }
  }
  // 宴饮组合：坐饮者旁配几案（补足环带密度，对应原图成组宴饮）
  for deg in (30, 62, 96, 128, 222, 248, 272, 300, 326, 354) {
    let Q = frame(deg * 1deg, 216)
    table(Q, 30)
  }
  circ(278, th: 0.7pt)

  // ================= ⑨ 厚编绳纹带（r 282–294）=================
  rope(282.5, 293, 226, th: 1.45pt)

  // ================= ⑩ 外环（r 297–353）=================
  // 外环上缘与下缘先画边界圆
  circ(297, th: 0.7pt)
  circ(352.5, th: 0.8pt)

  // 顶部乐舞队列（约 258°–305°，7 人，牵手/舞动）
  for i in range(7) {
    let a = (260 + i * 7.3) * 1deg
    let Q = frame(a, 306)
    dancer(Q, 48, flip: if calc.even(i) { 1 } else { -1 })
  }
  // 右上：树木/狮兽与坐饮（约 315°–338°）
  let q1 = frame(318deg, 302)
  palm(q1, 44, lean: -1)
  lion(frame(330deg, 302), 48, flip: -1)
  seated(frame(340deg, 302), 48, flip: 1)

  // 左上：斯芬克斯（2 只，约 233°/246°）、持杖人（222°）
  sphinx(frame(234deg, 302), 48, flip: -1)
  sphinx(frame(247deg, 302), 48, flip: 1)
  strider(frame(221deg, 302), 48, flip: -1, staff: true)

  // 左：马车（约 205°）与舞者（约 187°）
  chariot(frame(205deg, 302), 48, flip: -1)
  dancer(frame(186deg, 302), 48, flip: 1)

  // 左下：棕榈与坐饮（约 165°–130°）
  palm(frame(163deg, 302), 48, lean: 1)
  seated(frame(151deg, 302), 48, flip: -1)
  palm(frame(139deg, 302), 48, lean: -1)
  seated(frame(126deg, 302), 48, flip: 1)

  // 底：马车与人物（约 104°）
  chariot(frame(101deg, 302), 48, flip: 1)
  strider(frame(84deg, 302), 48, flip: 1, staff: false)

  // 右下残片区的零散母题（约 70°–30°）：狮、舞者、持杖人
  lion(frame(68deg, 302), 48, flip: 1)
  dancer(frame(50deg, 302), 48, flip: -1)
  strider(frame(34deg, 302), 48, flip: 1, staff: true)
  palm(frame(40deg, 302), 48, lean: 1)

  // ================= ⑪ 外缘双线（缺口：右下 58°，右上 344°）=================
  // 使用多段折线画圆弧，避开右侧提梁缺口
  for rr in (355.5, 360) {
    let pts = ()
    for i in range(0, 150) {
      let a = (58 + i * (344 - 58) / 149) * 1deg
      pts.push(P(..G(a, rr)))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: if rr == 355.5 { 1.0pt } else { 0.65pt }))
  }

  // ================= 右侧提梁/环耳 =================
  // 先以白底清除该处与外环重叠的图形
  draw.line(close: true, ..((662, 348), (758, 348), (758, 585), (662, 585)).map(p => P(p.at(0), p.at(1))), fill: white, stroke: none)
  // 竖绳纹柱（x 672–692, y 356–560）
  for yy in range(0, 204, step: 3) {
    draw.line(P(672, 358 + yy), P(692, 358 + yy + 5), stroke: (paint: dk, thickness: 1.2pt))
    draw.line(P(692, 358 + yy), P(672, 358 + yy + 5), stroke: (paint: dk, thickness: 1.2pt))
  }
  draw.line(P(672, 356), P(672, 562), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(692, 356), P(692, 562), stroke: (paint: ink, thickness: 0.8pt))
  // U 形环耳：从竖柱两侧伸出并向右弯合（多条平行弧线）
  for k in range(5) {
    let yy0 = 362 + k * 3.2
    let yy1 = 480 - k * 3.2
    draw.bezier(P(694, yy0), P(736 + k * 2, yy0), P(746 + k * 1.5, 392), P(746 + k * 1.5, 420), stroke: (paint: ink, thickness: if k == 0 or k == 4 { 0.9pt } else { 0.6pt }))
    draw.bezier(P(706, yy0 + 2), P(726 + k * 2, yy0 + 6), P(730 + k * 1.5, 396), P(730 + k * 1.5, 420), stroke: (paint: ink, thickness: 0.55pt))
    draw.bezier(P(694, yy1), P(736 + k * 2, yy1), P(746 + k * 1.5, 458), P(746 + k * 1.5, 442), stroke: (paint: ink, thickness: if k == 0 or k == 4 { 0.9pt } else { 0.6pt }))
  }
  // 横棱（环内 5 条横档）
  for k in range(5) {
    let yy = 378 + k * 16
    draw.line(P(694, yy), P(738, yy), stroke: (paint: ink, thickness: 1.6pt))
    draw.line(P(694, yy + 3), P(738, yy + 3), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 圆钮（联接环与柱）
  draw.circle(P(734, 430), radius: 11 * L, fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(734, 430), radius: 4 * L, fill: dk, stroke: none)
  // 环耳下方的人口/杆件（约 y 480–560）
  draw.line(P(694, 492), P(740, 520), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(694, 500), P(730, 542), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(694, 506), P(724, 552), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(710, 514), radius: 6 * L, fill: dk, stroke: none)
  draw.line(P(704, 520), P(700, 548), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(712, 520), P(720, 550), stroke: (paint: ink, thickness: 0.9pt))
  // 提梁右缘外弧（照片边缘亮弧）
  draw.bezier(P(750, 356), P(757, 430), P(757, 490), P(750, 562), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(758, 350), P(758, 575), stroke: (paint: ink, thickness: 0.6pt))

  // ================= 右下与底部：残片缺口与散线 =================
  // 底部几处白色缺口（覆盖环带线条，模拟残片缺失）
  let gap(pts) = draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), fill: white, stroke: none)
  gap(((508, 626), (556, 610), (566, 660), (520, 676)))
  gap(((596, 566), (640, 552), (648, 600), (604, 612)))
  gap(((414, 690), (452, 680), (462, 726), (422, 736)))
  // 缺口及散落残片上的短黑线/弧（按原图零散笔触示意）
  let st = 12345
  for i in range(46) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    let px = 400 + fx * 260
    let py = 560 + fy * 170
    let rr = calc.sqrt((px - cx) * (px - cx) + (py - cy) * (py - cy))
    if rr > 300 and rr < 350 and py > 560 and px > 380 and not (px > 560 and py < 610 and px < 650) {
      let ln = 6 + fx * 10
      let ang = (fy - 0.5) * 3.0
      draw.line(P(px, py), P(px + ln * calc.cos(ang), py + ln * calc.sin(ang)), stroke: (paint: ink, thickness: 0.7pt))
    }
  }
  // 右下外缘外的两段残弧（原图右下残留边线）
  draw.bezier(P(650, 668), P(662, 690), P(668, 712), P(668, 730), stroke: (paint: ink, thickness: 0.8pt))
  draw.bezier(P(632, 690), P(642, 710), P(644, 730), P(642, 742), stroke: (paint: ink, thickness: 0.6pt))

  // ================= 左下比例尺（0–5 cm）=================
  // 上黑条（中间两段灰色），下白条 + 边框
  draw.rect(P(106, 736), P(215, 744), fill: rgb("#1c1c1c"), stroke: none)
  draw.rect(P(126, 737), P(155, 740), fill: rgb("#8a8a8a"), stroke: none)
  draw.rect(P(168, 737), P(196, 740), fill: rgb("#8a8a8a"), stroke: none)
  draw.rect(P(106, 744), P(215, 750), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(106, 736), P(215, 750), fill: none, stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(145, 744), P(176, 750), fill: white, stroke: none)
  draw.content(P(160, 747), text(size: 6.0pt, weight: "bold")[5 cm], anchor: "center")
})
