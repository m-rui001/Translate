// =====================================================================
// 图 11.100 —— 青铜/金属螺旋饰件与透雕圆盘（照片图版）
// 原图：figures/fig_11.100.jpg（1104×329）
// 说明：左侧为岩面上遗留的圆形透雕盘状器（"圆盘/灯"）照片，附白黑相间小比例尺；
//       右侧为出土金属器照片：眼镜形双螺旋别针（成对螺旋 + 顶部小环/别针）、
//       竖向双螺旋长针、成组排列的螺旋饰片（2×2 与三联）、竖立环形饰片、
//       折叠螺旋宽带等。照片以灰阶/深色线条的简化矢量示意近似重绘，
//       保持各件器物的排列、数量与相对位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1104
#let H = 329
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let metal = rgb("#222222")
#let metalHi = rgb("#6a6a6a")
#let rockg = rgb("#9c9c9c")
#let rockd = rgb("#6e6e6e")

// 阿基米德螺旋（n 圈，顺时针/逆）
#let spiral(cx, cy, r, turns: 3.0, dir: 1, th: 1.8pt, col: metal) = {
  let pts = ()
  let n = int(turns * 26)
  for i in range(n + 1) {
    let t = i / n
    let a = dir * t * turns * 360deg
    let rr = r * (0.08 + 0.92 * t)
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, stroke: (paint: col, thickness: th))
}
// 双螺旋别针（两螺旋 + 顶部拱环）
#let spectacle(x1, y1, r1, x2, y2, r2, arch: true) = {
  spiral(x1, y1, r1, turns: 3.0, dir: 1)
  spiral(x2, y2, r2, turns: 3.0, dir: -1)
  // 两螺旋之间的连接颈
  draw.line(P(x1 + r1 * 0.2, y1 - r1), P(x2 - r2 * 0.2, y2 - r2), stroke: (paint: metal, thickness: 2.0pt))
  if arch {
    // 顶部小拱/环
    let mx = (x1 + x2) / 2
    let my = calc.min(y1 - r1, y2 - r2) - 2
    draw.line(close: true, ..range(13).map(k => {
      let a = 180deg + k * 15deg
      P(mx + 10 * calc.cos(a), my + 8 * calc.sin(a))
    }), stroke: (paint: metal, thickness: 1.6pt))
    draw.line(P(mx - 10, my), P(mx + 10, my), stroke: (paint: metal, thickness: 1.6pt))
  }
}
// 竖立环形饰片
#let loopstrip(cx, y0, y1, w, open: false, th: 2.2pt) = {
  let h = y1 - y0
  let ym = (y0 + y1) / 2
  if open {
    // 开口环（C 形）
    draw.line(close: true, ..range(15).map(k => {
      let a = 60deg + k * 15deg
      P(cx + w * calc.cos(a), ym + (h / 2) * calc.sin(a))
    }), stroke: (paint: metal, thickness: th))
    draw.line(close: true, ..range(15).map(k => {
      let a = 60deg + k * 15deg
      P(cx + (w - 6) * calc.cos(a), ym + ((h - 6) / 2) * calc.sin(a))
    }), stroke: (paint: metal, thickness: th * 0.7))
  } else {
    draw.line(close: true, ..range(21).map(k => {
      let a = k * 18deg
      P(cx + w * calc.cos(a), ym + (h / 2) * calc.sin(a))
    }), stroke: (paint: metal, thickness: th))
    draw.line(close: true, ..range(21).map(k => {
      let a = k * 18deg
      P(cx + (w - 6) * calc.cos(a), ym + ((h - 6) / 2) * calc.sin(a))
    }), stroke: (paint: metal, thickness: th * 0.7))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左：岩面上的透雕圆盘照片（灰阶示意） ====================
  // 岩面底色
  draw.rect(P(0, 0), P(332, 329), fill: rockg, stroke: none)
  // 岩面明暗斑块（简化）
  draw.line(close: true, P(0, 0), P(180, 0), P(140, 40), P(60, 90), P(0, 110),
    fill: rgb("#b4b4b4"), stroke: none)
  draw.line(close: true, P(0, 240), P(80, 220), P(180, 250), P(250, 300), P(290, 329), P(0, 329),
    fill: rgb("#8a8a8a"), stroke: none)
  // 右下角深色岩石
  draw.line(close: true, P(268, 180), P(300, 150), P(332, 160), P(332, 329), P(280, 329), P(286, 260), P(264, 220),
    fill: rockd, stroke: (paint: rgb("#555"), thickness: 0.7pt))
  // 纹理细线（岩面裂隙）
  let rk = ((20, 20, 90, 60), (40, 120, 120, 150), (30, 300, 110, 270), (140, 230, 240, 210),
    (150, 290, 260, 310), (230, 100, 300, 80), (250, 40, 310, 20))
  for (a, b0, c, d) in rk {
    draw.line(P(a, b0), P(c, d), stroke: (paint: rgb("#7a7a7a"), thickness: 0.6pt))
  }
  // 中央浅色圆形区（磨光面）
  draw.circle(P(176, 112), radius: 60 * L, fill: rgb("#c9c9c9"), stroke: (paint: rgb("#a0a0a0"), thickness: 0.8pt))
  draw.circle(P(176, 112), radius: 54 * L, fill: rgb("#d6d6d6"), stroke: none)
  // 圆形透雕盘（外环 + 内孔 + 径向裂）
  draw.circle(P(176, 112), radius: 40 * L, fill: rgb("#e4e4e4"), stroke: (paint: rgb("#4a4a4a"), thickness: 2.0pt))
  draw.circle(P(176, 112), radius: 32 * L, fill: rgb("#bdbdbd"), stroke: (paint: rgb("#5a5a5a"), thickness: 1.2pt))
  // 盘上镂空的不规则孔与纹
  let holes = ((158, 100, 8, 6), (176, 92, 9, 7), (196, 100, 8, 6), (204, 118, 7, 8),
    (190, 132, 8, 6), (170, 136, 9, 6), (154, 122, 7, 8), (178, 112, 12, 9))
  for (hx, hy, rx, ry) in holes {
    draw.line(close: true, ..range(14).map(k => {
      let a = k * 25.7deg
      P(hx + rx * calc.cos(a), hy + ry * calc.sin(a))
    }), fill: rgb("#efefef"), stroke: (paint: rgb("#5a5a5a"), thickness: 0.9pt))
  }
  draw.circle(P(178, 112), radius: 3.5 * L, fill: rgb("#4a4a4a"), stroke: none)
  // 裂纹细线
  draw.line(P(140, 96), P(160, 100), stroke: (paint: rgb("#4a4a4a"), thickness: 0.8pt))
  draw.line(P(150, 128), P(168, 118), stroke: (paint: rgb("#4a4a4a"), thickness: 0.8pt))
  // 比例尺（白黑相间 6 格）
  for i in range(6) {
    draw.rect(P(120 + i * 12, 190), P(120 + (i + 1) * 12, 199),
      fill: if calc.even(i) { white } else { rgb("#3a3a3a") }, stroke: (paint: rgb("#3a3a3a"), thickness: 0.6pt))
  }

  // ==================== 右：金属饰件（照片简化示意） ====================
  // ---- 第 1 行：两副小双螺旋别针 ----
  spectacle(414, 52, 18, 454, 52, 18, arch: true)
  // 第二副：稍靠右，顶部有别针杆
  spectacle(528, 56, 18, 568, 52, 18, arch: false)
  draw.line(P(538, 30), P(552, 20), P(566, 32), stroke: (paint: metal, thickness: 2.0pt))
  draw.circle(P(552, 18), radius: 5 * L, fill: none, stroke: (paint: metal, thickness: 1.6pt))
  // ---- 竖向双螺旋长针（第 1 行右） ----
  // 上端双盘
  spiral(696, 30, 14, turns: 2.5, dir: 1)
  spiral(722, 38, 13, turns: 2.5, dir: -1)
  // 扭转长杆（之字形）
  let zz = ()
  for i in range(11) {
    zz.push(P(704 + (if calc.even(i) { -8 } else { 8 }), 52 + i * 10))
  }
  draw.line(..zz, stroke: (paint: metal, thickness: 2.0pt))
  // 下端环形
  draw.line(close: true, ..range(15).map(k => {
    let a = k * 24deg
    P(706 + 12 * calc.cos(a), 164 + 16 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 2.4pt))
  draw.line(close: true, ..range(15).map(k => {
    let a = k * 24deg
    P(706 + 6 * calc.cos(a), 164 + 9 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 1.4pt))

  // ---- 第 2 行：两副大双螺旋 ----
  spectacle(398, 140, 28, 464, 134, 26, arch: false)
  draw.line(P(416, 108), P(440, 100), stroke: (paint: metal, thickness: 2.2pt))
  draw.line(P(436, 104), P(454, 110), stroke: (paint: metal, thickness: 2.2pt))
  // 第二副：多枚螺旋簇
  spiral(522, 136, 22, turns: 3.0, dir: 1)
  spiral(566, 126, 18, turns: 2.8, dir: -1)
  spiral(542, 162, 18, turns: 2.6, dir: 1)
  spiral(590, 156, 12, turns: 2.2, dir: -1)
  draw.line(P(536, 112), P(548, 104), stroke: (paint: metal, thickness: 2.0pt))
  draw.line(P(552, 114), P(560, 106), stroke: (paint: metal, thickness: 2.0pt))

  // ---- 第 3 行：螺旋饰片组（2×2 / 三联）与环片 ----
  // 组 1：2×2
  for (dx, dy, r, dir) in ((0, 0, 16, 1), (34, 0, 16, -1), (0, 42, 16, 1), (34, 42, 16, -1)) {
    spiral(398 + dx, 222 + dy, r, turns: 2.6, dir: dir, th: 1.5pt)
  }
  draw.line(P(398, 206), P(398, 198), P(432, 198), P(432, 206), stroke: (paint: metal, thickness: 1.6pt))
  draw.line(P(398, 264), P(398, 272), P(432, 272), P(432, 264), stroke: (paint: metal, thickness: 1.6pt))
  // 组 2：2×2（略小）
  for (dx, dy, r, dir) in ((0, -2, 15, 1), (32, -2, 15, -1), (0, 40, 15, 1), (32, 40, 15, -1)) {
    spiral(506 + dx, 222 + dy, r, turns: 2.6, dir: dir, th: 1.5pt)
  }
  draw.line(P(506, 207), P(506, 199), P(538, 199), P(538, 207), stroke: (paint: metal, thickness: 1.6pt))
  draw.line(P(506, 263), P(506, 271), P(538, 271), P(538, 263), stroke: (paint: metal, thickness: 1.6pt))
  // 组 3：三联（两上下一小）
  spiral(598, 216, 15, turns: 2.6, dir: 1, th: 1.5pt)
  spiral(632, 216, 12, turns: 2.4, dir: -1, th: 1.5pt)
  spiral(602, 256, 15, turns: 2.6, dir: 1, th: 1.5pt)
  draw.line(P(598, 201), P(598, 194), P(630, 194), P(630, 204), stroke: (paint: metal, thickness: 1.6pt))
  // ---- 竖立环片三枚 ----
  loopstrip(690, 200, 292, 16, open: false)
  loopstrip(792, 202, 292, 17, open: false)
  loopstrip(900, 206, 290, 18, open: true)

  // ---- 右上：折叠螺旋宽带 ----
  // 用粗折线带（两三层）表现折叠的宽带螺旋
  let rib = ((852, 40), (900, 32), (990, 40), (1048, 48), (1060, 58), (1042, 76), (980, 88),
    (900, 80), (868, 74), (858, 80), (862, 96), (900, 106), (980, 114), (1046, 116), (1062, 128),
    (1052, 144), (1000, 152), (930, 150), (876, 144), (860, 152))
  draw.line(..rib.map(p => P(p.at(0), p.at(1))), stroke: (paint: metal, thickness: 7pt, join: "round"))
  // 高光细线（带面反光）
  draw.line(P(870, 40), P(990, 46), P(1046, 54), stroke: (paint: metalHi, thickness: 1.4pt))
  draw.line(P(866, 82), P(900, 92), P(980, 102), P(1046, 108), stroke: (paint: metalHi, thickness: 1.2pt))
  draw.line(P(868, 136), P(930, 142), P(1000, 144), stroke: (paint: metalHi, thickness: 1.2pt))
  // 折叠处的弯曲端（左侧折头）
  draw.line(close: true, ..range(12).map(k => {
    let a = 150deg + k * 20deg
    P(852 + 14 * calc.cos(a), 40 + 12 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 4.0pt))
  draw.line(close: true, ..range(12).map(k => {
    let a = 160deg + k * 20deg
    P(856 + 13 * calc.cos(a), 100 + 14 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 4.0pt))
  // 右端折回
  draw.line(close: true, ..range(12).map(k => {
    let a = -70deg + k * 20deg
    P(1050 + 12 * calc.cos(a), 62 + 10 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 4.0pt))
  draw.line(close: true, ..range(12).map(k => {
    let a = -80deg + k * 20deg
    P(1048 + 12 * calc.cos(a), 132 + 12 * calc.sin(a))
  }), stroke: (paint: metal, thickness: 4.0pt))
})
