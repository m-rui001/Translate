// =====================================================================
// 图 2.45 —— 艾美耳球虫（Eimeria）的生活史：孢子生殖、裂殖生殖、配子生殖
// 原图：2.45.jpg（862×716）
// 说明：卵囊排出 → 外界孢子化 → 经口感染 → 肠内释放子孢子 → 裂殖体/滋养体
//       → 配子生殖 → 新卵囊排出。中央三色环示意三大阶段。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 862
#let H = 716
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.0pt, lang: "zh")

#let shell = rgb("#e0b888")
#let shell-d = rgb("#a8683a")
#let shell-l = rgb("#f4dcc0")
#let prot = rgb("#e8c8a0")
#let prot-d = rgb("#b88858")
#let blue = rgb("#3a5a9a")
#let red = rgb("#b83a48")
#let green = rgb("#6a9a4a")
#let gray = rgb("#8a6a4a")

// 卵囊（椭圆，双层壳）
#let oocyst(cx, cy, rx: 38, ry: 48, fill: shell) = {
  let pts = range(32).map(i => {
    let t = i / 32 * 2 * calc.pi
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  curve(pts, fill: fill, stroke: st(shell-d, 2pt), close: true)
  let p2 = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    (cx + (rx - 8) * calc.cos(t), cy + (ry - 8) * calc.sin(t))
  })
  curve(p2, fill: shell-l, stroke: st(shell-d, 1pt), close: true)
}
// 小孢子囊（内含 2 个子孢子）
#let sporocyst(cx, cy, rot: 0deg, sc: 1.0) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let p = range(18).map(i => {
    let t = i / 18 * 2 * calc.pi
    rp(14 * sc * calc.cos(t), 22 * sc * calc.sin(t))
  })
  curve(p, fill: prot, stroke: st(prot-d, 1.4pt), close: true)
  for s in (-1, 1) {
    let q = range(12).map(i => {
      let t = i / 12 * 2 * calc.pi
      rp(5 * sc * calc.cos(t), s * 7 * sc + 11 * sc * calc.sin(t) * 0.9)
    })
    curve(q, fill: shell-l, stroke: st(prot-d, 1pt), close: true)
  }
}
// 细长弯曲的子孢子/裂殖子
#let sporozoite(x, y, rot: 0deg, len: 42, thick: 6, fill: shell-l) = {
  let a = rot / 1rad
  let rp(xx, yy) = (x + xx * calc.cos(a) - yy * calc.sin(a), y + xx * calc.sin(a) + yy * calc.cos(a))
  let pts = ((rp(-len / 2, 0)), (rp(-len / 4, -thick)), (rp(len / 6, -thick * 0.8)), (rp(len / 2, 0)),
             (rp(len / 6, thick * 0.8)), (rp(-len / 4, thick)))
  curve(pts, fill: fill, stroke: st(prot-d, 1.2pt), close: true)
  circle(rp(len * 0.18, 0).at(0), rp(len * 0.18, 0).at(1), thick * 0.35, fill: rgb("#e0c0a0"), stroke: none)
}
// 灰色弧形流程箭头
#let flow(pts, tip, dir) = {
  curve(pts, stroke: st(gray, 5pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 8
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.8, by + py * s * 0.8), (bx - px * s * 0.8, by - py * s * 0.8)),
     fill: gray, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(478, 18, [艾美球虫生活史], size: 10.5pt, weight: "bold", style: "italic")

  // ================= 顶部：未孢子化 → 孢子化卵囊 =================
  // 9 点/左中：未孢子化卵囊（non-infectious）
  oocyst(268, 175, rx: 40, ry: 52)
  // 内部球形颗粒团
  for i in range(26) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    circle(270 + 22 * rr * calc.cos(a), 185 + 28 * rr * calc.sin(a), 3.4, fill: rgb("#f6ead0"), stroke: st(rgb("#d8c098"), 0.8pt))
  }
  txt(195, 62, [未孢子化卵囊], size: 8.2pt)
  txt(198, 80, [（非感染性）], size: 8.2pt)
  draw.line(P(230, 90), P(258, 128), stroke: st(ink, 1pt))

  // 孢子化卵囊（infectious）：椭圆内含 4 个孢子囊
  oocyst(460, 178, rx: 40, ry: 52)
  for (dx, dy, rot) in ((-11, -24, -12), (11, -24, 12), (-11, 24, 12), (11, 24, -12)) {
    sporocyst(460 + dx, 178 + dy, rot: rot * 1deg, sc: 0.82)
  }
  txt(470, 40, [孢子化卵囊], size: 8.2pt)
  txt(474, 58, [（感染性）], size: 8.2pt)
  txt(385, 248, [孢子化在宿主体外发生], size: 8.4pt)
  txt(402, 266, [（需数天且需氧）], size: 8.4pt)
  flow(((308, 158), (366, 146), (404, 152)), (420, 156), (0.9, 0.2))

  // ================= 右上：经口进入肠道，释放子孢子 =================
  // 肠道/组织块（肉色环状）
  let gut = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.12 * calc.sin(3 * t)
    (640 + 42 * r * calc.cos(t), 214 + 44 * r * calc.sin(t))
  })
  curve(gut, fill: shell, stroke: st(shell-d, 1.8pt), close: true)
  circle(636, 212, 20, fill: shell-l, stroke: st(shell-d, 1.2pt))
  // 释放出的孢子囊/子孢子
  sporocyst(672, 266, rot: 25deg, sc: 0.78)
  sporocyst(700, 292, rot: 40deg, sc: 0.78)
  sporocyst(662, 300, rot: -10deg, sc: 0.78)
  txt(676, 150, [卵囊], size: 8.2pt, anchor: "west")
  txt(676, 168, [进入肠道], size: 8.2pt, anchor: "west")
  txt(676, 186, [被吞食时], size: 8.2pt, anchor: "west")
  txt(735, 308, [卵囊], size: 8.2pt, anchor: "west")
  txt(735, 326, [释放], size: 8.2pt, anchor: "west")
  txt(735, 344, [孢子囊], size: 8.2pt, anchor: "west")
  draw.line(P(735, 300), P(706, 280), stroke: st(ink, 1pt))
  flow(((510, 196), (566, 200), (602, 210)), (618, 214), (0.9, 0.2))

  // ================= 右中：子孢子释放并侵入肠上皮 =================
  // 释放的细长孢子（从孢子囊）
  sporozoite(770, 390, rot: 65deg, len: 40, thick: 5)
  sporozoite(752, 432, rot: 70deg, len: 38, thick: 5)
  sporozoite(790, 470, rot: 80deg, len: 40, thick: 5)
  txt(812, 388, [孢子囊], size: 8.2pt, anchor: "west")
  txt(812, 406, [释放], size: 8.2pt, anchor: "west")
  txt(812, 424, [子孢子], size: 8.2pt, anchor: "west")
  txt(812, 478, [子孢子], size: 8.2pt, anchor: "west")
  txt(812, 496, [侵入肠细胞], size: 8.2pt, anchor: "west")
  flow(((708, 300), (756, 330), (770, 360)), (776, 372), (0.3, 0.9))
  flow(((770, 446), (736, 458), (700, 476)), (686, 484), (-0.7, 0.6))

  // ================= 右下：滋养体 → 裂殖体 =================
  // 滋养体（圆形，棕色核）
  oocyst(690, 538, rx: 28, ry: 28)
  circle(690, 538, 16, fill: prot, stroke: st(prot-d, 1.2pt))
  circle(688, 538, 8, fill: rgb("#8a5a3a"), stroke: none)
  txt(748, 548, [滋养体], size: 8.4pt)

  // 裂殖体（圆内含多个裂殖子）
  oocyst(590, 652, rx: 42, ry: 40)
  for (x, y, rot) in ((576, 640, 30deg), (596, 636, -20deg), (604, 658, 60deg), (580, 660, 10deg),
                      (594, 672, -40deg), (572, 656, 80deg)) {
    sporozoite(x, y, rot: rot, len: 26, thick: 5.2)
  }
  txt(612, 694, [裂殖体], size: 8.4pt)
  txt(752, 600, [裂体生殖], size: 8.4pt, anchor: "west")
  txt(752, 618, [（无性繁殖）], size: 8.4pt, anchor: "west")
  draw.line(P(748, 604), P(660, 610), stroke: st(ink, 1pt))
  flow(((690, 568), (686, 588), (634, 600)), (622, 606), (-1, 0.3))

  // ================= 底部中：裂殖子释放，再感染循环 =================
  let burst = range(28).map(i => {
    let t = i / 28 * 2 * calc.pi
    let r = 1 + 0.22 * calc.sin(5 * t)
    (448 + 34 * r * calc.cos(t), 590 + 32 * r * calc.sin(t))
  })
  curve(burst, fill: shell-l, stroke: st(prot-d, 1.4pt), close: true)
  for (x, y, rot) in ((430, 560, -60deg), (458, 550, -80deg), (484, 566, -50deg), (402, 588, 180deg), (410, 610, 160deg)) {
    sporozoite(x, y, rot: rot, len: 30, thick: 4.6)
  }
  txt(302, 610, [裂殖子], size: 8.4pt, anchor: "west")
  txt(302, 628, [释放自], size: 8.2pt, anchor: "west")
  txt(302, 646, [裂殖体], size: 8.2pt, anchor: "west")
  draw.line(P(398, 620), P(420, 594), stroke: st(ink, 1pt))
  // 再感染循环箭头（自裂殖子回到滋养体）
  flow(((492, 548), (560, 520), (620, 522)), (640, 526), (0.9, 0.2))
  txt(490, 624, [再感染周期], size: 8.2pt)
  flow(((494, 626), (536, 592), (560, 536)), (564, 524), (0.3, -0.9))

  // ================= 左侧：配子生殖（左中）=================
  // 雄/雌配子
  circle(300, 560, 16, fill: shell-l, stroke: st(prot-d, 1.2pt))
  let fem = range(16).map(i => {
    let t = i / 16 * 2 * calc.pi
    let r = 1 + 0.14 * calc.sin(6 * t)
    (350 + 18 * r * calc.cos(t), 536 + 16 * r * calc.sin(t))
  })
  curve(fem, fill: shell-l, stroke: st(prot-d, 1.2pt), close: true)
  sporozoite(348, 590, rot: 40deg, len: 30, thick: 4.6)
  txt(138, 572, [雄性和], size: 8.2pt)
  txt(138, 590, [雌性], size: 8.2pt)
  txt(138, 608, [配子], size: 8.2pt)
  draw.line(P(210, 586), P(280, 566), stroke: st(ink, 1pt))
  txt(50, 508, [配子融合], size: 8.2pt, anchor: "west")
  txt(50, 526, [（有性）], size: 8.2pt, anchor: "west")
  draw.line(P(60, 518), P(298, 504), stroke: st(ink, 1pt))
  // 合子/发育中的卵囊
  oocyst(180, 402, rx: 36, ry: 44)
  txt(2, 416, [发育中的], size: 8.2pt, anchor: "west")
  txt(24, 434, [卵囊], size: 8.2pt, anchor: "west")
  flow(((300, 520), (272, 480), (226, 446)), (214, 440), (-0.8, -0.5))

  // ================= 左中：卵囊随粪便排出 =================
  oocyst(215, 286, rx: 42, ry: 50)
  for i in range(20) {
    let a = i * 2.399
    let rr = calc.sqrt(calc.rem(i * 0.618, 1.0))
    circle(220 + 24 * rr * calc.cos(a), 292 + 30 * rr * calc.sin(a), 3.6, fill: rgb("#f6ead0"), stroke: st(rgb("#d8c098"), 0.8pt))
  }
  // 指向镜检照片（蓝绿色框）
  draw.rect(P(0, 76), P(134, 168), fill: rgb("#2a6a5a"), stroke: st(rgb("#1a4a3e"), 1.6pt))
  for (cx, cy) in ((30, 112), (76, 110), (54, 148), (112, 148)) {
    circle(cx, cy, 14, fill: rgb("#8ac8b0"), stroke: st(rgb("#4a8a78"), 1pt))
    circle(cx, cy, 9, fill: rgb("#c8e8dc"), stroke: none)
  }
  // 比例尺 30 µm
  draw.line(P(8, 152), P(56, 152), stroke: st(white, 2pt))
  draw.line(P(8, 147), P(8, 157), stroke: st(white, 2pt))
  draw.line(P(56, 147), P(56, 157), stroke: st(white, 2pt))
  txt(32, 166, [30 µm], size: 7.4pt, fill: white)
  txt(4, 190, [卵囊], size: 8.2pt, anchor: "west")
  txt(4, 206, [随粪便排出], size: 8.2pt, anchor: "west")
  // 弯曲空心箭头：发育卵囊 → 排出卵囊
  curve(((160, 330), (176, 306), (196, 292)), stroke: st(shell-d, 5pt))
  flow(((150, 330), (172, 300), (190, 288)), (198, 282), (0.5, -0.8))

  // ================= 中央三色阶段环 =================
  // 顺时针：上部蓝色（Environment sporogony），左下红（Sexual gametogony），右下绿（Asexual schizogony）
  let cx = 478
  let cy = 452
  let r = 112
  // 三色弧：以函数生成弧线点列（角度为屏幕系，0° 向右、90° 向下）
  let arcpts(a0, a1, n: 30) = range(n + 1).map(i => {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    (cx + r * calc.cos(t), cy + r * calc.sin(t))
  })
  let arctip(pts, col) = {
    let p = pts.at(pts.len() - 1)
    let q = pts.at(pts.len() - 2)
    let dx = p.at(0) - q.at(0)
    let dy = p.at(1) - q.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let (ux, uy) = (dx / l, dy / l)
    let (px, py) = (-uy, ux)
    let s = 11
    pl((p, (p.at(0) - ux * s + px * s * 0.75, p.at(1) - uy * s + py * s * 0.75),
        (p.at(0) - ux * s - px * s * 0.75, p.at(1) - uy * s - py * s * 0.75)),
       fill: col, stroke: none, close: true)
  }
  // 顶部蓝弧（自左向右）
  let pb = arcpts(200, 340)
  curve(pb, stroke: st(blue, 5pt))
  arctip(pb, blue)
  // 左下红弧（自下向上）
  let pr = arcpts(115, 200)
  curve(pr, stroke: st(red, 5pt))
  arctip(pr, red)
  // 右侧绿弧（自右上向右下）
  let pg = arcpts(-20, 75)
  curve(pg, stroke: st(green, 5pt))
  arctip(pg, green)
  // 环内文字
  txt(cx + 22, cy - 132, [环境], size: 8.8pt, weight: "bold")
  txt(cx + 30, cy - 114, [孢子生殖], size: 8.8pt, weight: "bold")
  txt(cx - 24, cy - 22, [有性], size: 8.8pt, weight: "bold")
  txt(cx - 16, cy - 4, [配子生殖], size: 8.8pt, weight: "bold")
  txt(cx + 92, cy - 22, [无性], size: 8.8pt, weight: "bold")
  txt(cx + 86, cy - 4, [裂体生殖], size: 8.8pt, weight: "bold")
})
