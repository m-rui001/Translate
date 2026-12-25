// =====================================================================
// 图 10.56 —— 努什-简（Nush-i Jan）"墓葬建筑"（Tomb Building）建筑平面图
// 原图：figures/fig_10.56.jpg（530×757）
// 说明：石砌/砖砌墙体以斜排线、砖纹与点纹填充；房间标注 Tomb I–V、
//       Room 5、Court A、Ivory mosaic、Tables、Goblets and stemmed dishes、
//       右侧 Tomb I 等；左上为图例（墙体、铺砖、烧砖、坑、柱、柱洞、排水等），
//       右下圆形为竖井/斜道，底部为比例尺、制图信息与探方网刻度（N3–N8）。
//       原图为扫描线图，墙线按原图逐条量取并以简化排线块重绘；图例小字极细，
//       按可辨字形近似。斜贯全图的细线为探方网。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 530
#let H = 757
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 7.8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let soft = rgb("#8a8a8a")
#let diag = rgb("#4a4a4a")

// 多边形内斜排线（45°），按多边形裁剪
#let hatch(pts, step: 5, th: 0.5pt, col: diag, fill: rgb("#efefef")) = {
  draw.line(close: true, ..pts.map(p => P(p.at(0), p.at(1))), fill: fill,
    stroke: (paint: ink, thickness: 0.9pt))
  let x0 = 1000; let x1 = 0; let y0 = 1000; let y1 = 0
  for p in pts {
    x0 = calc.min(x0, p.at(0)); x1 = calc.max(x1, p.at(0))
    y0 = calc.min(y0, p.at(1)); y1 = calc.max(y1, p.at(1))
  }
  // 斜线：x + y = c 族
  let c = x0 + y0
  let n = int((x1 - x0 + y1 - y0) / step)
  for i in range(n + 1) {
    // 沿斜线取若干点求与多边形的交段（参数化：P(c, s) 与 (s, c - s)）
    let inside = ()
    let m = pts.len()
    for k in range(m) {
      let a = pts.at(k)
      let b = pts.at(calc.rem(k + 1, m))
      let xa = a.at(0); let ya = a.at(1)
      let xb = b.at(0); let yb = b.at(1)
      // 求线段与 x + y = c 的交点
      let fa = xa + ya - (c)
      let fb = xb + yb - (c)
      if (fa > 0) != (fb > 0) {
        let t = fa / (fa - fb)
        inside.push((xa + t * (xb - xa), ya + t * (yb - ya)))
      }
    }
    // 两两成段，取斜线方向 (1,-1) 参数 x
    let xs = ()
    for p in inside { xs.push(p.at(0)) }
    xs = xs.sorted()
    let kk = 0
    while kk + 1 < xs.len() {
      let xa = xs.at(kk); let xb = xs.at(kk + 1)
      if xb - xa > 1.0 {
        draw.line(P(xa, c - xa), P(xb, c - xb), stroke: (paint: col, thickness: th))
      }
      kk += 2
    }
    c += step
  }
}
// 矩形排线墙
#let hw(x0, y0, x1, y1, step: 5) = {
  hatch(((x0, y0), (x1, y0), (x1, y1), (x0, y1)), step: step)
}
// 白底矩形（房间）
#let room(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.1pt))
}
// 砖纹块
#let brick(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#efefef"), stroke: (paint: ink, thickness: 0.9pt))
  let ny = int((y1 - y0) / 7)
  let nx = int((x1 - x0) / 10)
  for j in range(ny + 1) {
    let yy = y0 + j * 7
    if yy < y1 { draw.line(P(x0, yy), P(x1, yy), stroke: (paint: ink, thickness: 0.5pt)) }
    for i in range(nx + 1) {
      let xx = x0 + i * 10 + (if calc.even(j) { 5 } else { 0 })
      if xx < x1 and yy + 7 <= y1 {
        draw.line(P(xx, yy), P(xx, yy + 7), stroke: (paint: ink, thickness: 0.5pt))
      }
    }
  }
}
// 点纹块（灰底密点）
#let dots(x0, y0, x1, y1, n: 80) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e2e2e2"), stroke: (paint: ink, thickness: 0.7pt))
  let st = 17 + int(x0)
  for k in range(n) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    draw.circle(P(x0 + fx * (x1 - x0), y0 + fy * (y1 - y0)), radius: 0.7 * L, fill: ink, stroke: none)
  }
}
// 实心黑块（台/凳）
#let bench(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: ink, stroke: ink)
}
// 文字
#let t(x, y, s, sz: 9.0pt, anchor: "center", style: "normal", weight: "regular") = {
  draw.content(P(x, y), text(size: sz, style: style, weight: weight)[#s], anchor: anchor)
}
// 带白色衬底的文字（压在墙线/排线上时）
#let tw(x, y, s, w: 60, sz: 9.0pt, anchor: "center") = {
  let x0 = if anchor == "west" { x - 2 } else { x - w / 2 }
  let x1 = if anchor == "west" { x + w - 2 } else { x + w / 2 }
  draw.rect(P(x0, y - 7), P(x1, y + 7), fill: white, stroke: none)
  draw.content(P(x, y), text(size: sz)[#s], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 斜贯全图的探方网细线（只在页内） ====================
  for i in range(0, 8) {
    let tx = 40 + i * 90
    let bx = tx - 150
    if bx >= 0 {
      draw.line(P(tx, 0), P(bx, 757), stroke: (paint: soft, thickness: 0.35pt))
    } else {
      draw.line(P(tx, 0), P(0, 757 * tx / 150), stroke: (paint: soft, thickness: 0.35pt))
    }
  }
  for i in range(0, 7) {
    draw.line(P(0, 40 + i * 95), P(530, 75 + i * 95), stroke: (paint: soft, thickness: 0.35pt))
  }

  // ==================== 图例（左上） ====================
  t(85, 70, "L E G E N D", sz: 5.2pt)
  let lg = (
    ([墙 的 石灰岩 BLOCKS], "墙"),
    ([砖铺地面], "砖"),
    ([烧砖], "black"),
    ([坑], "坑"),
    ([POSTS], "柱"),
    ([柱洞], "柱洞"),
    ([排水沟], "排水沟"),
    ([炉渣], "炉渣"),
    ([灰烬], "灰烬"),
  )
  for (i, item) in lg.enumerate() {
    let yy = 92 + i * 13
    let (label, kind) = item
    if kind == "墙" {
      draw.rect(P(36, yy - 5), P(48, yy + 5), fill: rgb("#efefef"), stroke: (paint: ink, thickness: 0.7pt))
    } else if kind == "砖" {
      draw.rect(P(36, yy - 5), P(48, yy + 5), fill: rgb("#efefef"), stroke: (paint: ink, thickness: 0.7pt))
      for k in range(4) { draw.line(P(37 + k * 3, yy - 5), P(37 + k * 3, yy + 5), stroke: (paint: ink, thickness: 0.5pt)) }
    } else if kind == "black" {
      bench(36, yy - 5, 48, yy + 5)
    } else if kind == "坑" {
      draw.rect(P(36, yy - 5), P(44, yy + 3), fill: rgb("#efefef"), stroke: (paint: ink, thickness: 0.6pt))
      draw.line(close: true, P(42, yy - 3), P(48, yy - 6), P(48, yy + 1), fill: ink, stroke: none)
    } else if kind == "柱" {
      draw.circle(P(42, yy), radius: 3.4 * L, fill: ink, stroke: none)
    } else if kind == "柱洞" {
      draw.circle(P(42, yy), radius: 3.4 * L, fill: ink, stroke: none)
      draw.circle(P(42, yy - 0.6), radius: 1.0 * L, fill: white, stroke: none)
    } else if kind == "排水沟" {
      draw.line(P(38, yy - 4), P(38, yy + 2), P(47, yy + 2), stroke: (paint: ink, thickness: 1.0pt))
    } else if kind == "炉渣" {
      draw.line(P(37, yy), P(47, yy), stroke: (paint: soft, thickness: 1.0pt))
      draw.circle(P(40, yy - 2), radius: 1.0 * L, fill: ink, stroke: none)
      draw.circle(P(45, yy + 2), radius: 1.0 * L, fill: ink, stroke: none)
    } else {
      draw.line(P(37, yy + 3), P(47, yy - 3), stroke: (paint: soft, thickness: 0.8pt))
    }
    t(60, yy, label, sz: 5.0pt, anchor: "west")
  }

  // ==================== 上部：Tomb I / IV / III 与排线外墙 ====================
  // 外圈排线墙：顶部大矩形
  hw(125, 72, 490, 86, step: 5)
  hw(125, 86, 140, 215, step: 5)
  hw(475, 86, 490, 215, step: 5)
  hw(125, 205, 490, 220, step: 5)
  // 内部竖排线墙
  hw(155, 86, 170, 190, step: 5)
  hw(190, 86, 210, 190, step: 5)
  hw(225, 86, 240, 155, step: 5)
  hw(365, 86, 385, 195, step: 5)
  hw(395, 86, 410, 195, step: 5)
  hw(465, 90, 480, 190, step: 5)
  // 横排线墙
  hw(240, 86, 250, 170, step: 5)
  hw(250, 155, 370, 170, step: 5)
  hw(250, 195, 370, 208, step: 5)
  hw(410, 205, 465, 220, step: 5)
  hw(140, 250, 490, 265, step: 5)
  // 房间（白色内部）
  room(148, 90, 158, 190)     // 左长室
  room(168, 90, 192, 190)
  room(208, 90, 228, 155)
  room(242, 88, 265, 155)
  room(262, 88, 362, 155)     // 中上大室
  room(372, 90, 396, 195)
  room(408, 90, 466, 190)     // 右上长室
  room(140, 170, 250, 197)    // Tomb IV 所在长廊西段
  room(250, 170, 365, 196)    // Tomb IV 室
  room(140, 205, 486, 250)    // Tomb I – Tomb III 横向分布区（白底）
  // 其内部的排线隔墙（Tomb I、III 之间的墙墩）
  hw(150, 208, 205, 222, step: 5)
  hw(150, 240, 205, 252, step: 5)
  hw(160, 222, 175, 240, step: 5)
  hw(320, 208, 360, 225, step: 5)
  hw(320, 238, 360, 252, step: 5)
  hw(385, 208, 470, 222, step: 5)
  hw(385, 240, 470, 252, step: 5)
  hw(300, 225, 320, 250, step: 5)
  // 各墓室白框
  room(108, 222, 152, 248)
  room(175, 222, 300, 248)
  room(360, 222, 386, 248)
  room(470, 222, 482, 248)
  // 标注
  tw(330, 186, [墓 IV], w: 50, sz: 10pt)
  tw(158, 236, [墓 I], w: 44, sz: 10pt)
  tw(418, 236, [墓 III], w: 50, sz: 10pt)
  tw(98, 236, "A", w: 12, sz: 6pt)
  t(330, 95, "55.14", sz: 4.6pt)
  t(180, 95, "66.10", sz: 4.6pt)

  // ==================== 中部：Tables 区（长条墙墩与台） ====================
  // 长条排线墙墩
  hw(90, 262, 130, 276, step: 5)
  hw(135, 262, 190, 276, step: 5)
  hw(195, 262, 250, 276, step: 5)
  hw(255, 262, 300, 276, step: 5)
  hw(305, 262, 360, 276, step: 5)
  hw(365, 262, 420, 276, step: 5)
  hw(425, 262, 480, 276, step: 5)
  // 房间（Tables）
  room(92, 276, 190, 312)
  room(195, 276, 300, 300)
  room(255, 300, 300, 315)
  room(305, 276, 360, 305)
  room(365, 276, 425, 305)
  room(430, 276, 480, 305)
  // 台（黑块）
  bench(150, 296, 178, 308)
  bench(115, 300, 130, 312)
  bench(97, 290, 103, 296)
  // 标注
  tw(131, 290, [Tables], w: 40, sz: 8.4pt, anchor: "west")
  // 斜向墙带（沿 Tables 下缘）
  hatch(((95, 315), (300, 305), (300, 320), (95, 332)), step: 5)

  // ==================== 左侧：Room 5 及附属小室 ====================
  hw(68, 312, 80, 460, step: 5)
  hw(80, 312, 135, 325, step: 5)
  hw(122, 325, 135, 460, step: 5)
  hw(68, 452, 135, 464, step: 5)
  room(80, 325, 122, 452)
  // 小隔间
  hw(80, 360, 122, 372, step: 5)
  room(85, 340, 118, 358)
  bench(108, 380, 120, 400)
  tw(82, 437, [房间 5], w: 48, sz: 9pt, anchor: "west")
  // 其右小室（排线）
  hw(135, 315, 160, 330, step: 5)
  room(135, 330, 160, 390)
  hw(135, 388, 160, 400, step: 5)
  bench(140, 340, 148, 352)
  // 上缘排线墙（Room 5 与 Court A 之间）
  hw(160, 312, 300, 322, step: 5)
  // 下方虚线（未发掘/推测线）
  draw.line(close: true, P(68, 330), P(68, 630), P(90, 630), P(90, 330), stroke: (paint: soft, thickness: 0.5pt, dash: (2.5pt, 2pt)))

  // ==================== 中部：Court A 与 Ivory mosaic ====================
  room(95, 325, 310, 590)
  // 上缘斜排线墙
  hw(95, 325, 300, 337, step: 5)
  // 中柱位小方框
  draw.rect(P(210, 400), P(226, 414), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(218, 407), radius: 2.2 * L, fill: ink, stroke: none)
  // Ivory mosaic 位置（Court A 上缘）
  draw.rect(P(140, 318), P(170, 332), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  for k in range(4) {
    draw.line(P(144 + k * 7, 320), P(144 + k * 7, 330), stroke: (paint: ink, thickness: 0.5pt))
  }
  tw(196, 330, [象牙 镶嵌画], w: 72, sz: 8.6pt, anchor: "west")
  t(207, 493, [庭院 A], sz: 10pt)
  t(218, 421, "门道 门槛?", sz: 4.2pt)

  // ==================== 右侧：Tomb V、Tomb I（右）与房间群 ====================
  // 外圈排线墙
  hw(300, 300, 315, 500, step: 5)
  hw(465, 300, 480, 520, step: 5)
  hw(480, 290, 495, 480, step: 5)
  hw(495, 300, 510, 480, step: 5)
  // 房间（排线隔墙间白室）
  hw(315, 300, 465, 315, step: 5)
  room(315, 315, 350, 400)
  room(350, 315, 410, 345)
  hw(410, 315, 425, 400, step: 5)
  room(425, 315, 465, 395)
  hw(315, 398, 350, 412, step: 5)
  room(350, 345, 410, 420)
  hw(350, 418, 410, 430, step: 5)
  room(315, 430, 465, 500)   // Tomb V 所在大室
  hw(315, 500, 465, 514, step: 5)
  // 内部小隔墙与台
  hw(388, 340, 400, 400, step: 5)
  bench(430, 350, 462, 372)
  bench(438, 380, 448, 400)
  bench(470, 280, 490, 300)
  bench(478, 320, 490, 350)
  room(315, 492, 470, 545)
  bench(460, 492, 472, 502)
  // 标注
  tw(350, 440, [墓 V], w: 46, sz: 10pt)
  tw(476, 388, [墓 I], w: 40, sz: 10pt)

  // ==================== 下部：Goblets and stemmed dishes 区 ====================
  hw(95, 588, 310, 600, step: 5)
  room(95, 600, 190, 640)
  hw(190, 590, 205, 650, step: 5)
  room(205, 600, 300, 640)
  hw(300, 560, 315, 650, step: 5)
  hw(350, 545, 480, 558, step: 5)
  room(350, 558, 430, 640)
  room(430, 545, 470, 640)
  hw(315, 640, 470, 656, step: 5)
  hw(95, 638, 190, 652, step: 5)
  hw(205, 638, 300, 652, step: 5)
  // 右下角小室与通路
  hw(300, 560, 315, 640, step: 5)
  bench(400, 580, 430, 600)
  // 标注
  tw(146, 590, [高脚杯 与 stemmed dishes], w: 124, sz: 9pt)

  // ==================== 右下：圆形竖井/斜道 ====================
  draw.circle(P(452, 576), radius: 30 * L, fill: white, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(452, 576), radius: 24 * L, fill: none, stroke: (paint: ink, thickness: 0.6pt))
  // 斜向箭头与定位线
  draw.line(P(452, 546), P(452, 606), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(422, 576), P(482, 576), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(close: true, P(452, 612), P(447, 600), P(457, 600), fill: ink, stroke: none)

  // ==================== 底部：比例尺、信息、刻度 ====================
  // 比例尺 0–5 m
  let bx = 42
  let bw = 34
  draw.rect(P(bx, 668), P(bx + bw * 2, 674), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.rect(P(bx, 668), P(bx + bw, 674), fill: black, stroke: none)
  draw.rect(P(bx, 668), P(bx + bw * 2, 674), fill: none, stroke: (paint: ink, thickness: 0.8pt))
  t(bx + 2, 660, "0", sz: 6pt)
  t(bx + bw, 660, "2.5", sz: 6pt)
  t(bx + bw * 2 + 8, 660, "5 m", sz: 6pt)
  // 制图信息（字极小，按原图可辨近似）
  t(40, 700, [平面图 18 – NUSH-I JAN  墓 建筑], sz: 6.4pt, anchor: "west")
  t(370, 700, [线图 : 15. 7. 1970], sz: 5.2pt, anchor: "west")
  t(370, 712, [比例尺 1:50], sz: 5.2pt, anchor: "west")
  // 下方探方网刻度
  let ks = ("N8", "N7", "N6", "N5", "N4", "N3")
  for (i, s) in ks.enumerate() {
    t(60 + i * 80, 735, s, sz: 5.6pt)
  }
})
