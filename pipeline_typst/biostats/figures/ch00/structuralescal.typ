// 图 3 —— Tukey 迭代式数据结构化示意图（原图 1413×1254）
// 上方不规则整体数据块被逐步分解为梯形、三角形与星形“结构”碎片；
// 碎片内部用方形迷宫纹理表示数据的复杂结构（纹理为示意近似）。
#import "/figures/_vec_common.typ": *
#let W = 1413
#let H = 1254
#let u = 11 / W

// 方形迷宫纹理：在给定矩形内画同心方螺旋，模拟原图的手绘螺旋网纹
#let maze(P, x0, y0, x1, y1, n: 3, c: rgb("#3A3A3A"), sw: 0.7pt, dir: 1) = {
  let w = x1 - x0
  let h = y1 - y0
  let k = calc.min(w, h) / (2 * n + 1)
  for j in range(n) {
    let lx = x0 + j * k * 0.55
    let ly = y0 + j * k * 0.55
    let rx = x1 - j * k * 0.55
    let ry = y1 - j * k * 0.55
    if rx - lx > 2 and ry - ly > 2 {
      let pts = if dir > 0 {
        ((lx, ly), (rx, ly), (rx, ry), (lx + k * 0.4, ry), (lx + k * 0.4, ly + k * 0.4), (rx - k * 0.4, ly + k * 0.4), (rx - k * 0.4, ry - k * 0.4))
      } else {
        ((rx, ly), (lx, ly), (lx, ry), (rx - k * 0.4, ry), (rx - k * 0.4, ly + k * 0.4), (lx + k * 0.4, ly + k * 0.4), (lx + k * 0.4, ry - k * 0.4))
      }
      ln(P, pts, paint: c, sw: sw)
    }
  }
}

// 在给定矩形范围填满网格状迷宫纹理（用于大块多边形内部）
#let maze-field(P, x0, y0, x1, y1, rows: 3, cols: 3, c: rgb("#3A3A3A"), sw: 0.6pt) = {
  let cw = (x1 - x0) / cols
  let ch = (y1 - y0) / rows
  for r in range(rows) {
    for q in range(cols) {
      maze(P, x0 + q * cw + 2, y0 + r * ch + 2, x0 + (q + 1) * cw - 2, y0 + (r + 1) * ch - 2, n: 2, c: c, sw: sw, dir: if calc.rem(r + q, 2) == 0 { 1 } else { -1 })
    }
  }
}

#fig(W, H, u, P => {
  let ink = rgb("#262626")
  let paper = rgb("#E9E9E9")
  // ---------- 顶部整体数据块（不规则岛形） ----------
  let top = (
    (470, 85), (525, 52), (560, 60), (600, 40), (625, 58), (618, 110), (660, 135),
    (700, 180), (725, 205), (705, 250), (760, 340), (805, 385), (780, 410), (720, 435),
    (650, 420), (600, 455), (555, 430), (520, 445), (470, 420), (430, 390), (415, 330),
    (470, 255), (450, 195), (500, 160), (455, 150), (480, 115),
  )
  ln(P, top, closed: true, fill: paper, paint: ink, sw: 1.4pt)
  // 内部螺旋网纹（覆盖岛形主要区域）
  maze-field(P, 445, 70, 740, 430, rows: 4, cols: 4, c: rgb("#3A3A3A"), sw: 0.55pt)

  // ---------- 两条分解箭头 ----------
  arrow(P, 590, 452, 370, 585, paint: ink, sw: 1.6pt, hs: 20)
  arrow(P, 595, 452, 685, 555, paint: ink, sw: 1.6pt, hs: 20)

  // ---------- 左中梯形 ----------
  let trap1 = ((200, 598), (388, 598), (350, 838), (252, 838))
  ln(P, trap1, closed: true, fill: paper, paint: ink, sw: 1.4pt)
  maze(P, 215, 610, 372, 825, n: 3, c: rgb("#333333"), sw: 0.7pt, dir: 1)
  // 左中 → 左下 的箭头
  arrow(P, 300, 842, 300, 1015, paint: ink, sw: 1.6pt, hs: 20)

  // ---------- 左下梯形 ----------
  let trap2 = ((205, 1020), (388, 1020), (352, 1228), (262, 1228))
  ln(P, trap2, closed: true, fill: paper, paint: ink, sw: 1.4pt)
  maze(P, 220, 1032, 370, 1215, n: 3, c: rgb("#333333"), sw: 0.7pt, dir: -1)

  // ---------- 加号 ----------
  let plus(P, x, y, s: 30) = {
    seg(P, x - s, y, x + s, y, paint: ink, sw: 5pt)
    seg(P, x, y - s, x, y + s, paint: ink, sw: 5pt)
  }
  plus(P, 520, 695, s: 28)
  plus(P, 455, 1110, s: 26)
  plus(P, 800, 1110, s: 26)

  // ---------- 右中：带不规则纹理边框的梯形（内部空白） ----------
  let rmid = (
    (640, 572), (760, 520), (810, 535), (855, 600), (890, 605), (930, 760), (1000, 805),
    (940, 845), (895, 830), (865, 870), (800, 900), (700, 855), (610, 870), (600, 835),
    (660, 800), (640, 700), (675, 640),
  )
  ln(P, rmid, closed: true, fill: rgb("#4A4A4A"), paint: ink, sw: 1.4pt)
  // 内部白色梯形（露出背景）
  let inner = ((688, 638), (845, 638), (868, 818), (735, 818))
  ln(P, inner, closed: true, fill: white, paint: ink, sw: 1.2pt)
  // 边框上的螺旋纹理
  maze(P, 650, 565, 790, 630, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)
  maze(P, 700, 700, 860, 855, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: -1)
  maze(P, 620, 690, 690, 855, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)
  maze(P, 860, 650, 940, 840, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: -1)

  // 右中 → 底部两形状的箭头
  arrow(P, 790, 900, 640, 975, paint: ink, sw: 1.6pt, hs: 20)
  arrow(P, 790, 900, 960, 940, paint: ink, sw: 1.6pt, hs: 20)

  // ---------- 底部中间：三角形框架（内部空白） ----------
  let tri = ((500, 1200), (615, 945), (760, 1200))
  ln(P, tri, closed: true, fill: rgb("#5A5A5A"), paint: ink, sw: 1.4pt)
  let tri-in = ((575, 1175), (620, 1025), (688, 1175))
  ln(P, tri-in, closed: true, fill: white, paint: ink, sw: 1.2pt)
  maze(P, 540, 1010, 660, 1120, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)
  maze(P, 520, 1090, 590, 1190, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: -1)
  maze(P, 665, 1090, 745, 1190, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)

  // ---------- 底部右侧：星形/不规则多边形框架 ----------
  let star = (
    (865, 1050), (900, 950), (970, 900), (1010, 830), (1060, 825), (1105, 880),
    (1120, 980), (1165, 1020), (1180, 1100), (1140, 1170), (1060, 1210), (980, 1180),
    (900, 1230), (830, 1180), (840, 1100), (860, 1085),
  )
  ln(P, star, closed: true, fill: rgb("#4A4A4A"), paint: ink, sw: 1.4pt)
  let star-in = (
    (900, 1060), (960, 975), (1010, 950), (1035, 900), (1070, 910), (1090, 990),
    (1130, 1040), (1120, 1100), (1060, 1140), (1000, 1130), (940, 1140), (890, 1110),
  )
  ln(P, star-in, closed: true, fill: white, paint: ink, sw: 1.2pt)
  maze(P, 1040, 820, 1140, 930, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)
  maze(P, 840, 1060, 920, 1200, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: -1)
  maze(P, 1080, 1150, 1180, 1230, n: 2, c: rgb("#111111"), sw: 0.7pt, dir: 1)
}, font: ("Times New Roman", "Noto Serif SC"))
