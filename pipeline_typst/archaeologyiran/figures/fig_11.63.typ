// =====================================================================
// 图 11.63 —— 巴巴詹（Baba Jan）：三级堡垒与彩绘室的等距重建
// 原图：figures/fig_11.63.jpg（1041×476）
// 说明：两幅等距（轴测）复原线图：左为堡垒（高墙、雉堞、角楼、内部
//       陡梯、点状庭院与人物）；右为彩绘室建筑群（中央四柱大厅、多个
//       点状地面房间、柱列与人物）。两幅底部各有 0–5 m 比例尺，右下角
//       标注 RECONSTRUCTION。所有构件为手写等距几何示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 476
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#161616")
#let dark = rgb("#1f1f1f")

// 等距投影：世界坐标 (x,y,z) → 屏幕像素，s 为缩放，cx/cy 为定位
#let iso(cx, cy, s, x, y, z) = (cx + (x - y) * 0.866 * s, cy + (x + y) * 0.5 * s - z * s)
#let Q(cx, cy, s, x, y, z) = P(iso(cx, cy, s, x, y, z).at(0), iso(cx, cy, s, x, y, z).at(1))

// 多边形填充（世界坐标点列）
#let poly(cx, cy, s, pts, fill: white, stroke: ink, th: 0.5pt) = {
  let pp = pts.map(p => Q(cx, cy, s, p.at(0), p.at(1), p.at(2)))
  if stroke == none {
    draw.line(..pp, close: true, fill: fill, stroke: none)
  } else {
    draw.line(..pp, close: true, fill: fill, stroke: (paint: stroke, thickness: th))
  }
}

// 墙体：从 (ax,ay) 到 (bx,by) 的竖直墙面（z 从 base 到 base+h）
#let wall(cx, cy, s, ax, ay, bx, by, h, base: 0, t: 5, dark-face: true, crenel: false, cw: 4, ch: 3.2, gap: 4.5) = {
  let dx = bx - ax
  let dy = by - ay
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = if calc.abs(dx) >= calc.abs(dy) { 0 } else { -t }
  let ny = if calc.abs(dx) >= calc.abs(dy) { -t } else { 0 }
  // 正面（朝向观察者的面）
  poly(cx, cy, s, ((ax, ay, base), (bx, by, base), (bx, by, base + h), (ax, ay, base + h)), fill: if dark-face { dark } else { rgb("#e6e6e6") }, stroke: ink, th: 0.5pt)
  // 顶面（沿法向向内偏移 t 的窄条 → 表现墙厚）
  poly(cx, cy, s, ((ax, ay, base + h), (bx, by, base + h), (bx + nx, by + ny, base + h), (ax + nx, ay + ny, base + h)), fill: white, stroke: ink, th: 0.5pt)
  // 雉堞
  if crenel {
    let n = int(len / (cw + gap))
    for k in range(n) {
      let f0 = (k * (cw + gap)) / len
      let f1 = (k * (cw + gap) + cw) / len
      if f1 <= 1.0 {
        let x0 = ax + dx * f0
        let y0 = ay + dy * f0
        let x1 = ax + dx * f1
        let y1 = ay + dy * f1
        poly(cx, cy, s, ((x0, y0, base + h), (x1, y1, base + h), (x1, y1, base + h + ch), (x0, y0, base + h + ch)), fill: dark, stroke: ink, th: 0.45pt)
        poly(cx, cy, s, ((x0, y0, base + h + ch), (x1, y1, base + h + ch), (x1 + nx, y1 + ny, base + h + ch), (x0 + nx, y0 + ny, base + h + ch)), fill: white, stroke: ink, th: 0.45pt)
      }
    }
  }
}

// 地面（点状/点刻填充的平行四边形）
#let floor(cx, cy, s, x0, y0, x1, y1, z: 0, dots: 90, seed: 1, fill: white) = {
  poly(cx, cy, s, ((x0, y0, z), (x1, y0, z), (x1, y1, z), (x0, y1, z)), fill: fill, stroke: ink, th: 0.55pt)
  let xs = calc.min(x0, x1)
  let xe = calc.max(x0, x1)
  let ys = calc.min(y0, y1)
  let ye = calc.max(y0, y1)
  for k in range(dots) {
    let h1 = calc.sin(k * 12.9898 + seed * 78.233) * 43758.5453
    let h2 = calc.sin(k * 4.1414 + seed * 13.7) * 23421.631
    let px = xs + (h1 - calc.floor(h1)) * (xe - xs)
    let py = ys + (h2 - calc.floor(h2)) * (ye - ys)
    draw.circle(Q(cx, cy, s, px, py, z), radius: 0.55 * u, fill: ink, stroke: none)
  }
}

// 简笔人物（等距场景中的小比例剪影）
#let figure(cx, cy, s, x, y, z, h: 6) = {
  let p = iso(cx, cy, s, x, y, z)
  draw.circle(P(p.at(0), p.at(1) - (h * 0.85) * s), radius: 0.9 * s * u, fill: ink, stroke: none)
  draw.line(P(p.at(0), p.at(1) - (h * 0.65) * s), P(p.at(0), p.at(1)), stroke: (paint: ink, thickness: 1.5pt * s / 2))
  draw.line(P(p.at(0), p.at(1)), P(p.at(0) - 0.9 * s, p.at(1) + 1.2 * s), stroke: (paint: ink, thickness: 1.1pt * s / 2))
  draw.line(P(p.at(0), p.at(1)), P(p.at(0) + 1.0 * s, p.at(1) + 1.2 * s), stroke: (paint: ink, thickness: 1.1pt * s / 2))
}

// 比例尺 0–5 m（黑白相间小条）
#let scalebar(x, y, w: 160, label: "m") = {
  let seg = w / 5
  for i in range(5) {
    draw.rect(P(x + i * seg, y - 2.5), P(x + (i + 1) * seg, y + 2.5), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
  for i in range(6) {
    draw.content(P(x + i * seg, y - 9), text(size: 4.8pt)[#(if i == 0 { "0" } else if i == 5 { "5" } else { str(i) })], anchor: "center")
  }
  draw.content(P(x + w + 8, y - 9), text(size: 4.8pt)[#label], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================================================================
  // 左图：三级堡垒（Fortress）
  // =================================================================
  let lx = 235
  let ly = 150
  let ls = 2.7
  // 庭院地面（点状）
  floor(lx, ly, ls, 18, 18, 98, 70, z: 0, dots: 240, seed: 2)
  // 前墙（沿 x 轴，y=70）与右墙（沿 y 轴，x=98）
  wall(lx, ly, ls, 8, 70, 98, 70, 20, t: 6, crenel: true)
  wall(lx, ly, ls, 98, 8, 98, 70, 20, t: 6, crenel: true)
  // 左墙（沿 y，x=8）
  wall(lx, ly, ls, 8, 8, 8, 70, 20, t: 6, crenel: true)
  // 后墙（沿 x，y=8）
  wall(lx, ly, ls, 8, 8, 98, 8, 20, t: 6, crenel: true)
  // 角楼（四角加高方块）
  for (tx, ty) in ((8, 8), (98, 8), (8, 70), (98, 70)) {
    poly(lx, ly, ls, ((tx - 4, ty - 4, 0), (tx + 4, ty - 4, 0), (tx + 4, ty + 4, 0), (tx - 4, ty + 4, 0), (tx - 4, ty + 4, 26), (tx + 4, ty + 4, 26), (tx + 4, ty - 4, 26), (tx - 4, ty - 4, 26)), fill: white, stroke: ink, th: 0.5pt)
    poly(lx, ly, ls, ((tx - 4, ty + 4, 0), (tx + 4, ty + 4, 0), (tx + 4, ty + 4, 26), (tx - 4, ty + 4, 26)), fill: dark, stroke: ink, th: 0.5pt)
  }
  // 内部高台/主堡（左侧大块体）
  floor(lx, ly, ls, 18, 22, 62, 58, z: 12, dots: 140, seed: 4)
  wall(lx, ly, ls, 18, 58, 62, 58, 16, base: 0, t: 5, dark-face: true, crenel: true)
  wall(lx, ly, ls, 62, 22, 62, 58, 16, base: 0, t: 5, dark-face: true)
  wall(lx, ly, ls, 18, 22, 62, 22, 16, base: 0, t: 5, dark-face: false)
  wall(lx, ly, ls, 18, 22, 18, 58, 16, base: 0, t: 5, dark-face: false)
  // 前部入口墙与门洞（黑开口）
  wall(lx, ly, ls, 62, 58, 88, 58, 15, t: 5, crenel: true)
  wall(lx, ly, ls, 88, 22, 88, 58, 15, t: 5)
  // 门洞（黑色矩形）
  poly(lx, ly, ls, ((70, 58, 0), (78, 58, 0), (78, 58, 10), (70, 58, 10)), fill: ink, stroke: none)
  // 右侧长墙（斜向观者的城墙）
  wall(lx, ly, ls, 98, 8, 118, 28, 18, t: 5, crenel: true)
  // 内部陡梯（两跑）
  for k in range(8) {
    let zz = k * 1.5
    poly(lx, ly, ls, ((64, 38, zz), (74, 38, zz), (74, 42, zz + 1.5), (64, 42, zz + 1.5)), fill: rgb("#d0d0d0"), stroke: ink, th: 0.45pt)
  }
  for k in range(8) {
    let zz = 12 + k * 1.2
    poly(lx, ly, ls, ((50, 60, zz), (62, 60, zz), (62, 66, zz + 1.2), (50, 66, zz + 1.2)), fill: dark, stroke: ink, th: 0.45pt)
  }
  // 人物
  figure(lx, ly, ls, 40, 46, 12, h: 6)
  figure(lx, ly, ls, 75, 62, 0, h: 6)
  figure(lx, ly, ls, 88, 40, 0, h: 6)
  figure(lx, ly, ls, 58, 40, 0, h: 6)
  figure(lx, ly, ls, 20, 30, 0, h: 6)
  // 比例尺（左下）
  scalebar(22, 446, w: 150, label: "m")

  // =================================================================
  // 右图：彩绘室建筑群（Painted Room complex）—— RECONSTRUCTION
  // =================================================================
  let rx = 710
  let ry = 115
  let rs = 2.6
  // 点状庭院/室内地面（多个）
  floor(rx, ry, rs, 14, 26, 54, 62, z: 0, dots: 150, seed: 6)
  floor(rx, ry, rs, 62, 26, 100, 62, z: 0, dots: 150, seed: 8)
  floor(rx, ry, rs, 34, 62, 74, 96, z: 0, dots: 180, seed: 10)
  floor(rx, ry, rs, 78, 66, 116, 104, z: 0, dots: 200, seed: 12)
  floor(rx, ry, rs, 16, 8, 48, 22, z: 0, dots: 60, seed: 14)

  // 墙体：围合各个房间（低墙，白顶黑侧面）
  // 主厅（右侧大房间）四壁
  wall(rx, ry, rs, 78, 66, 116, 66, 18, t: 5, dark-face: true, crenel: false)
  wall(rx, ry, rs, 116, 66, 116, 104, 18, t: 5, dark-face: true)
  wall(rx, ry, rs, 78, 104, 116, 104, 18, t: 5, dark-face: true)
  wall(rx, ry, rs, 78, 66, 78, 104, 18, t: 5, dark-face: false)
  // 主厅内四根柱
  for (px, py) in ((90, 78), (102, 78), (90, 92), (102, 92)) {
    poly(rx, ry, rs, ((px - 1.6, py - 1.6, 0), (px + 1.6, py - 1.6, 0), (px + 1.6, py + 1.6, 0), (px - 1.6, py + 1.6, 0), (px - 1.6, py + 1.6, 17), (px + 1.6, py + 1.6, 17), (px + 1.6, py - 1.6, 17), (px - 1.6, py - 1.6, 17)), fill: white, stroke: ink, th: 0.45pt)
    draw.line(Q(rx, ry, rs, px + 1.6, py + 1.6, 0), Q(rx, ry, rs, px + 1.6, py + 1.6, 17), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 左厅墙
  wall(rx, ry, rs, 14, 26, 54, 26, 16, t: 5, dark-face: true)
  wall(rx, ry, rs, 54, 26, 54, 62, 16, t: 5, dark-face: false)
  wall(rx, ry, rs, 14, 62, 54, 62, 16, t: 5, dark-face: true)
  wall(rx, ry, rs, 14, 26, 14, 62, 16, t: 5, dark-face: false)
  // 中厅墙
  wall(rx, ry, rs, 62, 26, 100, 26, 16, t: 5, dark-face: true)
  wall(rx, ry, rs, 62, 62, 100, 62, 16, t: 5, dark-face: true)
  wall(rx, ry, rs, 62, 26, 62, 62, 16, t: 5, dark-face: true)
  wall(rx, ry, rs, 100, 26, 100, 62, 16, t: 5, dark-face: false)
  // 下厅墙
  wall(rx, ry, rs, 34, 62, 74, 62, 14, t: 5, dark-face: true)
  wall(rx, ry, rs, 34, 96, 74, 96, 14, t: 5, dark-face: true)
  wall(rx, ry, rs, 34, 62, 34, 96, 14, t: 5, dark-face: false)
  wall(rx, ry, rs, 74, 62, 74, 96, 14, t: 5, dark-face: false)
  // 顶部小房间
  wall(rx, ry, rs, 16, 8, 48, 8, 12, t: 4, dark-face: true)
  wall(rx, ry, rs, 48, 8, 48, 22, 12, t: 4, dark-face: false)
  wall(rx, ry, rs, 16, 22, 48, 22, 12, t: 4, dark-face: true)
  wall(rx, ry, rs, 16, 8, 16, 22, 12, t: 4, dark-face: false)
  // 右侧外廊/残墙
  wall(rx, ry, rs, 116, 66, 128, 80, 14, t: 4, dark-face: true)
  wall(rx, ry, rs, 128, 80, 122, 108, 14, t: 4, dark-face: true)
  // 前部台阶/坡道（黑色长条）
  for k in range(6) {
    poly(rx, ry, rs, ((52, 106, k * 1.4), (66, 110, k * 1.4), (66, 113, k * 1.4 + 1.4), (52, 109, k * 1.4 + 1.4)), fill: dark, stroke: ink, th: 0.4pt)
  }
  // 主厅与柱厅的人物小剪影
  for (fx, fy, fz) in ((86, 74, 0), (96, 86, 0), (108, 94, 0), (70, 44, 0), (46, 50, 0), (40, 80, 0), (84, 108, 0), (30, 40, 0)) {
    figure(rx, ry, rs, fx, fy, fz, h: 6)
  }
  // 右下角残墙/基座（带缺口）
  wall(rx, ry, rs, 96, 114, 112, 114, 8, t: 4, dark-face: true)
  wall(rx, ry, rs, 112, 98, 112, 114, 8, t: 4, dark-face: false)

  // 比例尺（右图左下）
  scalebar(556, 456, w: 140, label: "m")
  // RECONSTRUCTION 文字
  draw.content(P(1032, 462), text(size: 6.4pt)[复原], anchor: "east")
})
