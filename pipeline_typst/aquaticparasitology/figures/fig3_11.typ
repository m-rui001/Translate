// =====================================================================
// 图 3.11  鲑科鱼类马拉卡孢子虫（Tetracapsuloides 类）生活史示意图
// 原图 1250 x 1230 px；坐标沿用原图像素（左上原点，y 向下）。
// 水体（浅蓝）与底质（棕色）；鱼体内黏孢子/马拉卡孢子；
// 底栖端足类、分节蠕虫、黑色分枝状生物与孢子去向虚线。
// =====================================================================
#set page(width: 16cm, height: 15.744cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1230
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 空心三角箭头（白色填充、黑色描边）
#let tri(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 2.2pt + rgb("#1e1e1e"))

// 方形点线：沿路径按弧长间隔绘制小方块（col 灰或粉）
#let dotline(pts, col: rgb("#8a8a8a"), step: 4, size: 13) = {
  let sm = smooth(pts, closed: false, n: 12)
  for ii in range(int(sm.len() / step)) {
    let p = sm.at(ii * step)
    draw.rect(P(p.at(0) - size / 2, p.at(1) - size / 2), P(p.at(0) + size / 2, p.at(1) + size / 2), fill: col, stroke: none)
  }
}
// 黏孢子图标（紫色椭圆，内含 2 个极囊）
#let myx-cyst(cx, cy, rx, ry) = {
  ell(cx, cy, rx, ry, fill: rgb("#9a86b8"), stroke: rgb("#3a2e52"), sw: 1.6pt)
  for side in (-1, 1) {
    ell(cx + side * rx * 0.3, cy - ry * 0.15, rx * 0.26, ry * 0.34, fill: rgb("#cfc4e4"), stroke: rgb("#3a2e52"), sw: 1.1pt)
    for k in range(3) {
      draw.line(P(cx + side * rx * 0.3 - rx * 0.16, cy - ry * 0.3 + k * ry * 0.12), P(cx + side * rx * 0.3 + rx * 0.16, cy - ry * 0.28 + k * ry * 0.12), stroke: 1pt + rgb("#2e2442"))
    }
  }
  ell(cx, cy + ry * 0.32, rx * 0.42, ry * 0.24, fill: rgb("#b8a8d0"), stroke: rgb("#3a2e52"), sw: 0.9pt)
}
// 粉色孢子图标（近圆形，顶部两个黑点，内部 2 个带圈的极囊）
#let pink-spore(cx, cy, r) = {
  blob(((cx, cy - r), (cx + r * 0.82, cy - r * 0.5), (cx + r * 0.74, cy + r * 0.52), (cx, cy + r * 0.9), (cx - r * 0.74, cy + r * 0.52), (cx - r * 0.82, cy - r * 0.5)), fill: rgb("#f0a8a8"), stroke: 1.6pt + rgb("#2e2e2e"))
  circ(cx - r * 0.22, cy - r * 0.68, r * 0.16, fill: rgb("#1e1e1e"))
  circ(cx + r * 0.22, cy - r * 0.68, r * 0.16, fill: rgb("#1e1e1e"))
  // 内部两枚带同心圈的极囊
  for side in (-1, 1) {
    let px = cx + side * r * 0.32
    let py = cy - r * 0.02
    circ(px, py, r * 0.3, fill: rgb("#f7d8d0"), stroke: rgb("#2e2e2e"), sw: 1.4pt)
    circ(px, py, r * 0.17, fill: rgb("#fdeee8"), stroke: rgb("#2e2e2e"), sw: 1.1pt)
    circ(px, py, r * 0.06, fill: rgb("#2e2e2e"))
  }
  ell(cx, cy + r * 0.5, r * 0.5, r * 0.26, fill: rgb("#f7c8c0"), stroke: rgb("#2e2e2e"), sw: 1.2pt)
}
// 端足类（Gammarus 样，淡紫，三叶状轮廓 + 触角）
#let amphipod(cx, cy, sc: 1.0, ang: 0deg) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + (dx * calc.cos(r) - dy * calc.sin(r)) * sc, cy + (dx * calc.sin(r) + dy * calc.cos(r)) * sc)
  let pts = ((0, -46), (22, -26), (18, 4), (34, 30), (14, 44), (0, 26), (-14, 44), (-34, 30), (-18, 4), (-22, -26))
  blob(pts.map(p => tr(p.at(0), p.at(1))), fill: rgb("#c8bcd8"), stroke: 1.6pt + rgb("#3a2e52"))
  // 刚毛/触角
  for q in ((16, -24, 26, -42), (-16, -24, -26, -42), (20, 10, 40, 6), (-20, 10, -40, 6), (0, 30, 0, 54)) {
    let a = tr(q.at(0), q.at(1))
    let b = tr(q.at(2), q.at(3))
    curve((a, ((a.at(0) + b.at(0)) / 2 + 4, (a.at(1) + b.at(1)) / 2), b), stroke: 1.4pt + rgb("#3a2e52"))
  }
  let e = tr(0, -12)
  circ(e.at(0), e.at(1), 2.6 * sc, fill: rgb("#2e2442"))
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -15.744cm), fill: white, stroke: none)

  // ===================== 1. 背景：水体与底质 =====================
  // 水体（浅蓝）
  draw.rect(P(0, 70), P(1250, 820), fill: rgb("#d4edf2"), stroke: none)
  // 顶部波浪状白色边界
  blob(((0, 0), (400, 0), (800, 0), (1250, 0), (1250, 80), (1100, 60), (900, 68), (700, 48), (500, 74), (300, 42), (120, 80), (0, 60)), fill: white, stroke: none)
  // 左侧白色小角
  blob(((0, 70), (14, 70), (14, 360), (0, 360)), fill: white, stroke: none)
  // 上层泥沙（浅棕）
  blob(((0, 840), (30, 790), (120, 760), (300, 742), (500, 716), (700, 700), (900, 686), (1080, 702), (1190, 722), (1250, 742), (1250, 1230), (0, 1230)), fill: rgb("#a89080"), stroke: none)
  // 下层深层泥沙（深棕）
  blob(((0, 990), (60, 958), (180, 950), (360, 930), (560, 918), (760, 938), (980, 952), (1160, 942), (1250, 956), (1250, 1230), (0, 1230)), fill: rgb("#7e6a5a"), stroke: none)

  // ===================== 2. 鱼（鲑科） =====================
  // 背鳍
  blob(((552, 334), (600, 272), (640, 246), (676, 250), (682, 320), (662, 342)), fill: rgb("#88a688"), stroke: 2pt + rgb("#1e1e1e"))
  // 脂鳍
  blob(((880, 342), (902, 302), (934, 300), (954, 340)), fill: rgb("#88a688"), stroke: 2pt + rgb("#1e1e1e"))
  // 尾鳍
  blob(((942, 380), (1010, 344), (1080, 312), (1122, 308), (1120, 366), (1100, 420), (1120, 466), (1090, 496), (1010, 476), (946, 462)), fill: rgb("#88a688"), stroke: 2pt + rgb("#1e1e1e"))
  // 腹鳍、臀鳍
  blob(((618, 520), (662, 592), (700, 606), (712, 548), (690, 512)), fill: rgb("#88a688"), stroke: 2pt + rgb("#1e1e1e"))
  blob(((792, 530), (820, 604), (862, 620), (892, 576), (880, 526)), fill: rgb("#88a688"), stroke: 2pt + rgb("#1e1e1e"))
  // 躯干
  let fish = (
    (272, 412), (300, 382), (380, 358), (470, 344), (560, 332), (640, 336), (700, 342), (780, 340),
    (850, 346), (920, 356), (948, 380), (948, 462), (910, 490), (860, 516), (800, 532), (740, 524),
    (676, 502), (600, 490), (510, 474), (420, 460), (340, 440), (292, 428),
  )
  blob(fish, fill: rgb("#88a688"), stroke: 2.2pt + rgb("#1e1e1e"))
  // 背侧浅色高光
  blob(((330, 392), (450, 366), (580, 350), (720, 356), (840, 360), (760, 374), (600, 370), (460, 386), (360, 406)), fill: rgb("#9bb89b"), stroke: none)
  // 鳃盖弧线
  curve(((392, 380), (420, 420), (424, 452), (406, 462)), stroke: 1.8pt + rgb("#1e1e1e"))
  // 眼
  circ(322, 400, 13, fill: rgb("#e8eef0"), stroke: rgb("#1e1e1e"), sw: 1.6pt)
  circ(322, 400, 7, fill: rgb("#1e1e1e"))
  // 口
  curve(((274, 414), (296, 420), (318, 424)), stroke: 1.8pt + rgb("#1e1e1e"))
  // 侧线（白色弧线）
  curve(((452, 420), (520, 428), (600, 438), (668, 448), (712, 452)), stroke: 4pt + white)
  // 胸鳍
  blob(((480, 458), (540, 470), (580, 504), (564, 530), (508, 512), (476, 482)), fill: rgb("#88a688"), stroke: 1.8pt + rgb("#1e1e1e"))
  // 体表小斑点
  for i in range(26) {
    let a = i * 2.4
    circ(600 + calc.cos(a) * 280, 420 + calc.sin(a) * 62, 3.2, fill: rgb("#5e7e5e"))
  }

  // 鱼体内的紫色黏孢子（2 枚）与粉色孢子（2 枚）
  myx-cyst(452, 448, 36, 50)
  myx-cyst(668, 466, 34, 48)
  pink-spore(542, 392, 33)
  pink-spore(586, 462, 33)

  // ===================== 3. 右上：紫色卵囊与孢子团 =====================
  ell(940, 236, 74, 86, fill: rgb("#c0b2d4"), stroke: rgb("#2e2e2e"), sw: 2pt)
  // 其内两个小囊（含 2 个小圆核）
  for p in ((928, 206, 16, 22, -20deg), (944, 268, 16, 22, 14deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#d9cfe6"), stroke: rgb("#2e2e2e"), sw: 1.3pt, angle: p.at(4))
    circ(p.at(0) - 2, p.at(1) - 4, 4, fill: rgb("#2e2e2e"))
    circ(p.at(0) + 3, p.at(1) + 6, 4, fill: rgb("#2e2e2e"))
  }
  // 箭头：卵囊 → 孢子团
  draw.line(P(1014, 236), P(1044, 236), stroke: 2pt + rgb("#1e1e1e"))
  tri(((1076, 236), (1040, 220), (1040, 252)))
  // 孢子团圆盘（11 枚灰色孢子）
  circ(1092, 326, 82, fill: rgb("#e6e0ea"), stroke: rgb("#2e2e2e"), sw: 2pt)
  circ(1092, 326, 74, fill: rgb("#f2eef6"), stroke: rgb("#2e2e2e"), sw: 1pt)
  for p in ((1062, 298, -20), (1088, 292, 10), (1120, 296, 24), (1046, 326, -10), (1076, 322, 0), (1102, 324, 8), (1130, 326, 20), (1058, 352, -16), (1088, 350, 0), (1116, 352, 14), (1142, 350, 24)) {
    ell(p.at(0), p.at(1), 14, 24, fill: rgb("#b8a8c8"), stroke: rgb("#2e2e2e"), sw: 1.2pt, angle: p.at(2) * 1deg)
    circ(p.at(0) - 2, p.at(1) - 6, 5, fill: rgb("#2e2e2e"))
    circ(p.at(0) + 2, p.at(1) + 6, 5, fill: rgb("#2e2e2e"))
  }
  // 箭头：卵囊 → 鱼
  draw.line(P(884, 300), P(714, 376), stroke: 2pt + rgb("#1e1e1e"))
  tri(((704, 392), (730, 350), (696, 362)))

  // ===================== 4. 中右：粉红孢子 + 紫色孢子 =====================
  pink-spore(968, 532, 30)
  ell(1048, 492, 26, 34, fill: rgb("#c0b2d4"), stroke: rgb("#2e2e2e"), sw: 1.6pt)
  // 其内极囊
  ell(1042, 486, 9, 16, fill: rgb("#e4dcec"), stroke: rgb("#2e2e2e"), sw: 1pt, angle: -20deg)
  ell(1054, 496, 8, 15, fill: rgb("#e4dcec"), stroke: rgb("#2e2e2e"), sw: 1pt, angle: 14deg)
  for p in ((1042, 478), (1054, 488), (1040, 492), (1052, 502), (1046, 510)) {
    circ(p.at(0), p.at(1), 2.2, fill: rgb("#2e2e2e"))
  }

  // ===================== 5. 底栖生物 =====================
  // --- 黑色分枝状生物（中央）---
  // 主干与分枝（实心黑）
  blob(((556, 930), (560, 840), (562, 760), (566, 700), (540, 716), (512, 700), (530, 668), (562, 640), (574, 600), (590, 560), (610, 556), (622, 600), (636, 650), (654, 666), (676, 640), (672, 590), (680, 548), (704, 540), (718, 586), (730, 640), (760, 666), (776, 700), (752, 716), (722, 700), (716, 760), (708, 840), (700, 930), (668, 912), (642, 930), (614, 940), (590, 922)),
    fill: rgb("#141414"), stroke: 2pt + rgb("#141414"))
  // 顶端及侧向刚毛扇（细黑线）
  for fan in ((600, 590, 560, 530, 9, -10deg), (686, 580, 730, 520, 8, 10deg), (540, 700, 450, 690, 8, -30deg), (762, 690, 860, 680, 8, 20deg)) {
    let bx = fan.at(0)
    let by = fan.at(1)
    for k in range(fan.at(4)) {
      let a = (fan.at(5) / 1deg + (k - (fan.at(4) - 1) / 2) * 7) * 1deg
      let len = 80 + calc.rem(k * 17, 30)
      curve(((bx, by), (bx + calc.sin(a) * len * 0.6, by - len * 0.5), (bx + calc.sin(a) * len + 8 * calc.rem(k, 2), by - len * 0.86)), stroke: 2.2pt + rgb("#1e1e1e"))
    }
  }
  // 黑色分枝上的两个粉色孢子
  pink-spore(608, 806, 32)
  pink-spore(616, 862, 32)

  // --- 左侧端足类 ---
  amphipod(122, 824, sc: 0.8, ang: -10deg)
  // --- 黑色圆圈内的端足类 ---
  circ(766, 1044, 100, fill: rgb("#7e6a5a"), stroke: rgb("#1e1e1e"), sw: 2pt)
  amphipod(742, 1060, sc: 1.1, ang: -12deg)
  // 其细长触角/附肢
  for p in ((770, 1010, 790, 960), (780, 1010, 830, 1000), (786, 1004, 860, 1034), (764, 1004, 744, 984)) {
    curve(((p.at(0), p.at(1)), ((p.at(0) + p.at(2)) / 2 + 6, (p.at(1) + p.at(3)) / 2 - 8), (p.at(2), p.at(3))), stroke: 2pt + rgb("#3a2e52"))
  }

  // --- 底部：分节蠕虫（S 形） ---
  let worm = ((402, 1104), (470, 1090), (540, 1070), (590, 1098), (580, 1140), (540, 1168), (590, 1186), (680, 1194), (760, 1202))
  let ws = smooth(worm, closed: false, n: 16)
  draw.line(..ws.map(p => P(p.at(0), p.at(1))), stroke: 22pt + rgb("#2e3e3a"))
  for ii in range(int(ws.len() / 5)) {
    let p = ws.at(ii * 5)
    let q = ws.at(calc.min(ii * 5 + 2, ws.len() - 1))
    let a = calc.atan2(q.at(1) - p.at(1), q.at(0) - p.at(0)) + 90deg
    draw.line(P(p.at(0) - calc.cos(a) * 9, p.at(1) - calc.sin(a) * 9), P(p.at(0) + calc.cos(a) * 9, p.at(1) + calc.sin(a) * 9), stroke: 2pt + rgb("#7e8e86"))
  }
  // 蠕虫 → 圆圈内端足类的黑色小箭头
  draw.line(P(604, 1128), P(660, 1110), stroke: 2pt + rgb("#1e1e1e"))
  tri(((672, 1104), (650, 1092), (654, 1118)))

  // ===================== 6. 方形点线（生活史路径） =====================
  let grey = rgb("#8a8a8a")
  let pink = rgb("#e89088")
  // 鱼尾 → 紫色孢子（灰，向下）
  dotline(((938, 388), (976, 440), (1048, 480)), col: grey)
  // 紫色孢子 → 底部端足类（灰，右侧长弧）
  dotline(((1070, 480), (1120, 620), (1150, 800), (1150, 980), (1080, 1080), (882, 1092)), col: grey)
  tri(((856, 1094), (886, 1078), (886, 1110)))
  // 鱼尾 → 粉色孢子（粉，短）
  dotline(((936, 470), (952, 500), (962, 504)), col: pink)
  // 粉色孢子 → 黑色分枝上的孢子（粉，右弧）
  dotline(((966, 560), (1010, 660), (1000, 780), (900, 850), (760, 870), (700, 884)), col: pink)
  tri(((672, 888), (700, 870), (704, 902)))
  // 鱼腹 → 左侧粉孢（粉，向左下）
  dotline(((520, 500), (430, 620), (340, 740), (322, 756)), col: pink)
  // 左侧粉孢 → 黑色分枝底部（粉，向右下）
  dotline(((344, 820), (420, 880), (520, 900), (568, 902)), col: pink)
  // 鱼头 → 左侧端足类（灰，长弧）
  dotline(((250, 478), (140, 640), (86, 760), (110, 786)), col: grey)
  // 左侧端足类 → 底部蠕虫（灰，斜向右下）
  dotline(((140, 850), (230, 960), (330, 1050), (388, 1090)), col: grey)

  // 鱼头下方的小空心箭头（指向鱼）
  tri(((218, 600), (180, 638), (222, 650)))
  tri(((264, 566), (224, 596), (262, 612)))
})
