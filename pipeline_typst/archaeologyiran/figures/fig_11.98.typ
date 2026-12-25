// =====================================================================
// 图 11.98 —— 努什-伊·詹（Nush-i Jan）主中位层平面重建：剖面与立面（向北看）
// 原图：figures/fig_11.98.jpg（986×716）
// 说明：点划线以上为复原重建部分：左侧带大拱门的砖墙（顶部有弓箭手与
//       雉堞）、中央四柱大厅（后墙四座带雉堞门楣的门与高窗、屋顶檐口及
//       一排雉堞）、右侧砖塔与残墙；地面以下为剖面：斜向下的坡道/阶梯
//       （点状填土）通向底部，周围以人字形晕滃线表示生土。人物为简笔示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 986
#let H = 716
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#1c1c1c")
#let soft = rgb("#777777")

// ---------- 砖墙填充：矩形轮廓 + 水平砖缝 + 错缝竖缝 ----------
#let brick(x0, y0, x1, y1, rowh: 7, brickw: 15) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  let y = y0 + rowh
  let r = 0
  while y < y1 - 0.5 {
    draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 0.32pt))
    // 错缝竖缝
    let x = x0 + (if calc.rem(r, 2) == 0 { brickw * 0.5 } else { brickw })
    while x < x1 - 1 {
      draw.line(P(x, y - rowh), P(x, y), stroke: (paint: ink, thickness: 0.3pt))
      x += brickw
    }
    y += rowh
    r += 1
  }
}

// ---------- 雉堞（merlons） ----------
#let crenels(x0, x1, ytop, ybot, w: 16, gap: 8) = {
  let x = x0
  while x < x1 - 2 {
    let x2 = calc.min(x + w, x1)
    draw.rect(P(x, ytop), P(x2, ybot), fill: white, stroke: (paint: ink, thickness: 0.55pt))
    x += w + gap
  }
}

// ---------- 砖砌拱门 ----------
#let arch-gate(cx, ybase, w, h, thick: 10) = {
  let hw = w / 2
  let spring = ybase - h + hw
  // 外拱与内拱之间的砖券带
  let n = 18
  let outer = ()
  let inner = ()
  for i in range(n + 1) {
    let t = i / n
    let a = calc.pi * (1 - t)
    outer.push(P(cx + (hw + thick) * calc.cos(a), spring - (hw + thick) * calc.sin(a)))
    inner.push(P(cx + hw * calc.cos(a), spring - hw * calc.sin(a)))
  }
  // 砖券：沿径向画砖缝
  for i in range(n) {
    let t0 = i / n
    let t1 = (i + 1) / n
    let a0 = calc.pi * (1 - t0)
    let a1 = calc.pi * (1 - t1)
    draw.line(
      P(cx + hw * calc.cos(a0), spring - hw * calc.sin(a0)),
      P(cx + (hw + thick) * calc.cos(a0), spring - (hw + thick) * calc.sin(a0)),
      stroke: (paint: ink, thickness: 0.35pt),
    )
  }
  // 拱券轮廓
  draw.line(..outer, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(..inner, stroke: (paint: ink, thickness: 0.6pt))
  // 门洞内部留白
  let fillpts = ()
  for p in inner { fillpts.push(p) }
  fillpts.push(P(cx + hw, ybase))
  fillpts.push(P(cx - hw, ybase))
  draw.line(..fillpts, close: true, fill: white, stroke: none)
  // 拱心石
  draw.line(P(cx - 4, spring - hw - thick), P(cx + 4, spring - hw - thick), P(cx + 4, spring - hw), P(cx - 4, spring - hw), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
}

// ---------- 简笔人物（头 + 躯体 + 四肢） ----------
#let person(x, y, s: 1.0, pose: "座") = {
  // 头
  draw.circle(P(x, y - 11 * s), radius: 3.2 * s * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 躯干（梯形长袍）
  draw.line(P(x - 2 * s, y - 8 * s), P(x + 2 * s, y - 8 * s), P(x + 4.5 * s, y + 8 * s), P(x - 4.5 * s, y + 8 * s), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 腿
  draw.line(P(x - 2.5 * s, y + 8 * s), P(x - 3 * s, y + 17 * s), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(x + 2.5 * s, y + 8 * s), P(x + 3 * s, y + 17 * s), stroke: (paint: ink, thickness: 1.0pt))
  if pose == "弓手" {
    // 持弓的手臂与弓
    draw.line(P(x + 2 * s, y - 5 * s), P(x + 13 * s, y - 9 * s), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x - 2 * s, y - 5 * s), P(x + 8 * s, y - 9 * s), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x + 13 * s, y - 20 * s), P(x + 17 * s, y - 9 * s), P(x + 13 * s, y + 2 * s), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(x + 13 * s, y - 20 * s), P(x + 13 * s, y + 2 * s), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(x + 8 * s, y - 9 * s), P(x + 24 * s, y - 11 * s), stroke: (paint: ink, thickness: 0.6pt))
  } else if pose == "stick" {
    draw.line(P(x + 4 * s, y - 5 * s), P(x + 12 * s, y - 2 * s), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x + 12 * s, y - 2 * s), P(x + 12 * s, y + 19 * s), stroke: (paint: ink, thickness: 0.7pt))
  } else if pose == "raise" {
    draw.line(P(x + 3 * s, y - 7 * s), P(x + 10 * s, y - 18 * s), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x - 3 * s, y - 6 * s), P(x - 9 * s, y - 2 * s), stroke: (paint: ink, thickness: 1.0pt))
  } else if pose == "walk" {
    draw.line(P(x - 3 * s, y - 4 * s), P(x - 8 * s, y + 3 * s), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x + 3 * s, y - 4 * s), P(x + 8 * s, y + 2 * s), stroke: (paint: ink, thickness: 1.0pt))
  }
}

// ---------- 人字形铺地（herringbone 晕滃） ----------
#let herringbone(x0, y0, x1, y1, cell: 15) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: none)
  let nx = int((x1 - x0) / cell) + 1
  let ny = int((y1 - y0) / cell) + 1
  for j in range(ny) {
    for i in range(nx) {
      let xa = x0 + i * cell
      let ya = y0 + j * cell
      if calc.rem(i, 2) == 0 {
        // “\” 向双线
        draw.line(P(xa + 1, ya + 1), P(xa + cell - 1, ya + cell - 1), stroke: (paint: ink, thickness: 0.35pt))
        draw.line(P(xa + cell * 0.35, ya), P(xa + cell, ya + cell * 0.65), stroke: (paint: ink, thickness: 0.35pt))
        draw.line(P(xa, ya + cell * 0.35), P(xa + cell * 0.65, ya + cell), stroke: (paint: ink, thickness: 0.35pt))
      } else {
        // “/” 向双线
        draw.line(P(xa + cell - 1, ya + 1), P(xa + 1, ya + cell - 1), stroke: (paint: ink, thickness: 0.35pt))
        draw.line(P(xa + cell * 0.65, ya), P(xa, ya + cell * 0.65), stroke: (paint: ink, thickness: 0.35pt))
        draw.line(P(xa + cell, ya + cell * 0.35), P(xa + cell * 0.35, ya + cell), stroke: (paint: ink, thickness: 0.35pt))
      }
    }
  }
}

// ---------- 点状填土（坡道/台地剖面） ----------
#let stipple-poly(pts, n: 260, seed: 3) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 在包围盒内随机撒点，仅落在多边形内（射线法）
  let xs = pts.map(p => p.at(0))
  let ys = pts.map(p => p.at(1))
  let x0 = calc.min(..xs)
  let x1 = calc.max(..xs)
  let y0 = calc.min(..ys)
  let y1 = calc.max(..ys)
  for k in range(n) {
    let h1 = calc.sin(k * 12.9898 + seed * 78.233) * 43758.5453
    let h2 = calc.sin(k * 4.1414 + seed * 13.7) * 23421.631
    let px = x0 + (h1 - calc.floor(h1)) * (x1 - x0)
    let py = y0 + (h2 - calc.floor(h2)) * (y1 - y0)
    // 射线法判断点是否在多边形内
    let inside = false
    for i in range(pts.len()) {
      let a = pts.at(i)
      let b = pts.at(calc.rem(i + 1, pts.len()))
      if (a.at(1) > py) != (b.at(1) > py) {
        let xx = a.at(0) + (py - a.at(1)) / (b.at(1) - a.at(1)) * (b.at(0) - a.at(0))
        if px < xx { inside = not inside }
      }
    }
    if inside {
      draw.circle(P(px, py), radius: 0.8 * u, fill: ink, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 生土：人字形晕滃（整幅底部，后被坡道与台地覆盖） =================
  herringbone(0, 330, 986, 716, cell: 16)
  // 右侧地面下降处（平台右方）：先盖白，再画地面线
  draw.line(P(880, 330), P(986, 330), P(986, 372), P(880, 368), close: true, fill: white, stroke: none)
  draw.line(P(760, 360), P(880, 368), P(986, 372), stroke: (paint: ink, thickness: 0.9pt))

  // ================= 坡道 / 阶梯（白底点状填土） =================
  let ramp = ((66, 690), (560, 286), (760, 286), (760, 360), (640, 356), (104, 714))
  stipple-poly(ramp, n: 420, seed: 7)
  // 坡道上缘阶梯状边线
  draw.line(P(66, 690), P(555, 286), stroke: (paint: ink, thickness: 0.9pt))
  // 坡道底缘粗糙锯齿（土石）
  let rough = ()
  for i in range(40) {
    let t = i / 39
    rough.push(P(104 + t * 656 + 2 * calc.sin(i * 1.7), 714 - t * 356 + 2 * calc.cos(i * 2.3)))
  }
  draw.line(..rough, stroke: (paint: ink, thickness: 0.8pt))
  // 平台与坡道交接线
  draw.line(P(555, 286), P(760, 286), stroke: (paint: ink, thickness: 0.9pt))

  // ================= 左侧砖墙与拱门 =================
  // 墙体主体（从左缘到 x=290）
  brick(22, 150, 170, 330, rowh: 7, brickw: 14)
  // 大拱门（覆盖砖纹）
  arch-gate(108, 326, 92, 176, thick: 12)
  // 拱门内三个小龛
  for (ax, ay, ar) in ((88, 300, 11), (118, 286, 9), (140, 306, 10)) {
    draw.line(P(ax - ar, ay + ar * 0.8), P(ax - ar, ay), P(ax, ay - ar), P(ax + ar, ay), P(ax + ar, ay + ar * 0.8), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  }
  // 左墙顶部雉堞（拱门上方）
  brick(22, 128, 170, 150, rowh: 7, brickw: 14)
  crenels(26, 168, 112, 128, w: 15, gap: 8)
  // 左上角小塔垛
  brick(22, 112, 44, 128, rowh: 7, brickw: 11)
  // 右侧墙体（x 170-250）与雉堞
  brick(170, 150, 250, 330, rowh: 7, brickw: 14)
  crenels(172, 248, 132, 150, w: 15, gap: 8)
  // 二层小拱窗（砖墙上的拱形凹窗）
  for (wx, wy) in ((214, 190), (214, 238), (214, 286)) {
    draw.line(P(wx - 12, wy + 16), P(wx - 12, wy), P(wx, wy - 14), P(wx + 12, wy), P(wx + 12, wy + 16), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  }
  // 右上残墙：阶梯状残缺部分 + 第二列小拱窗
  draw.line(P(250, 150), P(290, 150), P(290, 195), P(272, 195), P(272, 240), P(290, 240), P(290, 330), P(250, 330), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 残墙上的小拱窗
  for (wx, wy) in ((262, 176), (262, 226)) {
    draw.line(P(wx - 10, wy + 14), P(wx - 10, wy), P(wx, wy - 12), P(wx + 10, wy), P(wx + 10, wy + 14), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  }
  // 缺口断面（斜线阴影）
  draw.line(P(250, 150), P(272, 170), P(272, 190), P(250, 172), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  for k in range(5) {
    draw.line(P(252 + k * 4, 154 + k * 7), P(258 + k * 4, 152 + k * 7), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 右侧小雉堞（残墙上方）
  crenels(252, 290, 118, 132, w: 12, gap: 7)
  draw.line(P(250, 132), P(250, 150), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(290, 132), P(290, 150), stroke: (paint: ink, thickness: 0.6pt))
  // 墙脚基座（左段稍宽）
  draw.line(P(16, 330), P(300, 330), stroke: (paint: ink, thickness: 1.0pt))

  // ================= 塔楼与楼梯（左侧与大厅之间） =================
  // 高塔（x 336-358，带楼梯横档）
  brick(336, 24, 358, 150, rowh: 6, brickw: 20)
  for k in range(12) {
    draw.line(P(339, 32 + k * 9), P(355, 32 + k * 9), stroke: (paint: ink, thickness: 0.8pt))
  }
  brick(336, 150, 368, 285, rowh: 7, brickw: 14)
  // 大厅左墙（x 356-370）
  brick(356, 24, 370, 285, rowh: 7, brickw: 12)

  // ================= 大厅：后墙、门与窗 =================
  // 后墙（x 370-850, y 75-285）
  brick(370, 75, 850, 285, rowh: 8, brickw: 18)
  // 四座门：带雉堞门楣
  for (dx, w) in ((398, 40), (500, 38), (600, 38), (702, 38)) {
    // 门洞白底
    draw.rect(P(dx, 172), P(dx + w, 228), fill: white, stroke: (paint: ink, thickness: 0.7pt))
    // 门内小门套
    draw.rect(P(dx + 7, 190), P(dx + w - 7, 228), fill: white, stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(dx + w / 2, 196), P(dx + w / 2, 216), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(dx + w / 2 - 5, 206), P(dx + w / 2 - 5, 214), stroke: (paint: ink, thickness: 0.5pt))
    // 门楣雉堞
    crenels(dx - 4, dx + w + 4, 158, 172, w: 7, gap: 4)
    draw.rect(P(dx - 4, 172), P(dx + w + 4, 182), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  }
  // 高窗（三扇）
  for (wx, wy) in ((462, 92), (566, 90), (668, 88)) {
    draw.rect(P(wx, wy), P(wx + 8, wy + 22), fill: white, stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(wx + 4, wy), P(wx + 4, wy + 22), stroke: (paint: ink, thickness: 0.4pt))
  }

  // ================= 四根立柱 =================
  for cx in (455, 552, 650, 748) {
    // 柱身
    draw.rect(P(cx - 3, 92), P(cx + 3, 280), fill: rgb("#e9e9e9"), stroke: (paint: ink, thickness: 0.7pt))
    // 柱头与柱础
    draw.rect(P(cx - 8, 84), P(cx + 8, 94), fill: white, stroke: (paint: ink, thickness: 0.7pt))
    draw.rect(P(cx - 9, 276), P(cx + 9, 286), fill: white, stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(cx - 1.5, 96), P(cx - 1.5, 274), stroke: (paint: ink, thickness: 0.4pt))
  }

  // ================= 屋顶檐口与雉堞 =================
  // 檐口横带（带密集斜纹/小方格）
  draw.rect(P(356, 58), P(872, 76), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  for k in range(60) {
    draw.line(P(358 + k * 8.5, 60), P(364 + k * 8.5, 74), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(364 + k * 8.5, 60), P(358 + k * 8.5, 74), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 檐口下方线脚
  draw.line(P(356, 76), P(872, 76), stroke: (paint: ink, thickness: 1.1pt))
  draw.line(P(356, 84), P(850, 84), stroke: (paint: ink, thickness: 0.5pt))
  // 屋顶雉堞（一排，y 22-58）
  crenels(372, 852, 22, 58, w: 28, gap: 20)
  // 雉堞底部横线
  draw.line(P(360, 58), P(865, 58), stroke: (paint: ink, thickness: 0.8pt))
  // 最左侧屋顶小塔垛
  draw.rect(P(370, 20), P(392, 58), fill: white, stroke: (paint: ink, thickness: 0.6pt))

  // ================= 右侧砖塔与残墙 =================
  brick(868, 20, 910, 290, rowh: 7, brickw: 14)
  // 塔顶小垛与底部线脚
  crenels(868, 910, 8, 20, w: 14, gap: 6)
  draw.rect(P(864, 18), P(914, 28), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 塔右侧残墙（x 910-962）
  brick(910, 62, 958, 160, rowh: 7, brickw: 14)
  brick(910, 160, 948, 290, rowh: 7, brickw: 14)
  // 残墙上部雉堞
  crenels(912, 958, 46, 62, w: 14, gap: 7)
  // 右侧墙顶残缺
  draw.line(P(958, 62), P(962, 110), P(952, 116), stroke: (paint: ink, thickness: 0.6pt))

  // ================= 大厅前基座（栏墙） =================
  brick(300, 285, 560, 330, rowh: 7, brickw: 16)
  draw.line(P(300, 285), P(560, 285), stroke: (paint: ink, thickness: 1.0pt))
  // 坡道上方的平台边缘（右侧砖墙）
  brick(760, 285, 880, 360, rowh: 7, brickw: 16)
  draw.line(P(760, 285), P(986, 285), stroke: (paint: ink, thickness: 1.0pt))

  // ================= 点划线（重建与现状分界 / 地面线） =================
  let dashline = ((36, 270), (150, 228), (300, 240), (470, 262), (640, 268), (820, 240), (986, 178))
  // 折线以长点划线绘制
  draw.line(..dashline.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (6pt, 3pt, 1pt, 3pt)))
  // 左墙外坡地线
  draw.line(P(0, 310), P(20, 300), stroke: (paint: ink, thickness: 0.6pt))

  // ================= 人物 =================
  person(92, 106, s: 1.1, pose: "弓手")       // 墙顶弓箭手
  person(350, 486, s: 0.95, pose: "walk")        // 坡道上的行人
  person(84, 696, s: 0.95, pose: "座")        // 坡道底端人物
  person(572, 262, s: 1.05, pose: "stick")       // 平台上持杖者
  person(614, 274, s: 0.7, pose: "座")        // 平台上的小孩
  person(692, 270, s: 1.0, pose: "raise")        // 平台右侧举手者
  // 平台上的小杂物（篮/罐）
  draw.line(P(600, 282), P(612, 282), P(608, 274), P(604, 274), close: true, fill: rgb("#555555"), stroke: none)
})
