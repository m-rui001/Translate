// =====================================================================
// 图 6.22 —— 血涂片显微照片示意：
//   (a) 非洲锥虫(Trypanosoma)锥鞭毛体（细长弯曲、紫染）
//   (b) 利什曼原虫(Leishmania)无鞭毛体寄生于巨噬细胞内（圆形小体密集）
// 原图：6.22.jpg（612×286）；两张图均带 10 µm 比例尺
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 612
#let H = 286
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, lang: "zh")

#let tryp = rgb("#6a4a9a")
#let tryp-d = rgb("#46306a")
#let tryp-l = rgb("#9a7ac0")
#let amas = rgb("#8a5a9a")
#let amas-d = rgb("#5a3a6a")
#let amas-l = rgb("#b890c8")
#let bgl = rgb("#fdf9f8")
#let bg2 = rgb("#dcd0e4")

// 锥鞭毛体（细长柳叶状，S 形弯曲，带鞭毛）
#let trypanosome(cx, cy, len: 30, rot: 0deg, s: 1) = {
  // 用旋转点生成柳叶体：中段宽、两端尖
  let pts = ()
  let n = 14
  for i in range(n + 1) {
    let t = i / n
    let x = (t - 0.5) * len
    let w = 5.5 * s * calc.sin(t * calc.pi)
    let bend = 4 * s * calc.sin(t * calc.pi * 2)
    let (rx, ry) = (x * calc.cos(rot) - bend * calc.sin(rot), x * calc.sin(rot) + bend * calc.cos(rot))
    pts.push((cx + rx, cy + ry + w))
  }
  for i in range(n + 1) {
    let t = 1 - i / n
    let x = (t - 0.5) * len
    let w = 5.5 * s * calc.sin(t * calc.pi)
    let bend = 4 * s * calc.sin(t * calc.pi * 2)
    let (rx, ry) = (x * calc.cos(rot) - bend * calc.sin(rot), x * calc.sin(rot) + bend * calc.cos(rot))
    pts.push((cx + rx, cy + ry - w))
  }
  curve(pts, fill: tryp, stroke: st(tryp-d, 1.1pt), close: true)
  // 内部亮斑（细胞核/动基体）
  circle(cx - 2 * s * calc.cos(rot), cy - 2 * s * calc.sin(rot), 3.4 * s, fill: tryp-l, stroke: none)
  circle(cx + 8 * s * calc.cos(rot), cy + 8 * s * calc.sin(rot), 2.2 * s, fill: rgb("#d0b8e4"), stroke: none)
  // 鞭毛（细丝）
  draw.line(P(cx - len * 0.46 * calc.cos(rot), cy - len * 0.46 * calc.sin(rot)),
            P(cx - len * 0.66 * calc.cos(rot), cy - len * 0.52 * calc.sin(rot)),
            stroke: st(tryp-d, 1.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 锥虫血涂片 =================
  draw.rect(P(8, 6), P(300, 250), fill: bgl, stroke: none)
  // 淡粉背景颗粒（红细胞碎片/血小板）
  for (dx, dy, rr) in ((40, 30, 3), (70, 66, 2), (96, 48, 3.4), (130, 40, 2), (180, 24, 2.6),
                       (214, 56, 2), (260, 40, 3), (280, 82, 2), (40, 100, 2.4), (66, 128, 3),
                       (100, 100, 2), (140, 96, 3.2), (180, 110, 2), (260, 112, 2.8), (288, 150, 2),
                       (50, 180, 2.6), (90, 200, 2), (142, 186, 2.6), (190, 210, 2.2), (240, 190, 2.4),
                       (270, 220, 2.8), (32, 230, 2), (112, 238, 2.4), (176, 236, 2), (220, 242, 2.6)) {
    circle(dx, dy, rr, fill: rgb("#e8d4d0"), stroke: none)
  }
  // 锥鞭毛体（散在，朝向各异）
  // 左上竖斜
  trypanosome(36, 76, len: 44, rot: -72deg, s: 1.0)
  // 上方中（顶部被上缘裁切，斜）
  trypanosome(196, 12, len: 34, rot: -50deg, s: 0.95)
  // 右上（横斜，靠上缘）
  trypanosome(240, 40, len: 34, rot: 20deg, s: 0.95)
  // 中上簇（3 条重叠）
  trypanosome(132, 84, len: 36, rot: 22deg, s: 1.0)
  trypanosome(156, 88, len: 34, rot: -14deg, s: 0.95)
  trypanosome(148, 74, len: 28, rot: 62deg, s: 0.85)
  // 中部小点状（短小体）
  trypanosome(84, 128, len: 12, rot: 10deg, s: 0.7)
  // 中下（弯月形）
  trypanosome(76, 176, len: 38, rot: 150deg, s: 1.0)
  // 左下角（近水平）
  trypanosome(36, 216, len: 30, rot: 16deg, s: 0.95)
  // 底部中（水平）
  trypanosome(102, 226, len: 32, rot: 4deg, s: 0.95)
  // 比例尺：10 µm
  draw.line(P(146, 224), P(202, 224), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(146, 216), P(146, 232), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(202, 216), P(202, 232), stroke: st(rgb("#2a2a2a"), 1.8pt))
  txt(174, 244, [10 µm], size: 8.8pt)
  txt(140, 274, [(a)], size: 8.8pt)

  // ================= (b) 利什曼原虫巨噬细胞涂片 =================
  draw.rect(P(314, 6), P(604, 250), fill: rgb("#e4d8e8"), stroke: none)
  // 背景淡色涂抹/细胞影
  for (bx, by, rx, ry) in ((344, 40, 26, 18), (360, 160, 22, 16), (464, 30, 26, 18),
                           (566, 36, 26, 20), (588, 110, 18, 16), (590, 180, 20, 16),
                           (444, 120, 22, 16)) {
    curve(((bx - rx, by), (bx - rx * 0.5, by - ry), (bx + rx * 0.5, by - ry), (bx + rx, by),
           (bx + rx * 0.5, by + ry), (bx - rx * 0.5, by + ry)),
          fill: rgb("#d8c8e0"), stroke: st(rgb("#c0b0cc"), 1pt), close: true)
  }
  // 背景中的游离小体（散在淡紫小圆）
  for (dx, dy, rr) in ((342, 24, 4), (440, 16, 4.2), (472, 44, 3.6), (580, 70, 4), (572, 142, 3.6),
                       (352, 190, 3.6), (436, 228, 4), (578, 208, 4)) {
    circle(dx, dy, rr, fill: rgb("#b8a4c8"), stroke: st(rgb("#9a84ac"), 1pt))
  }
  // 巨噬细胞（淡紫圆形，占大部分视野）
  circle(454, 124, 88, fill: rgb("#e8dcec"), stroke: st(rgb("#b8a4c8"), 1.6pt))
  // 细胞内密集的无鞭毛体（紫红色小圆，含深染核点）
  let rng-state = 0
  let amaspos = ((382, 84), (398, 68), (416, 60), (436, 56), (456, 58), (478, 64), (498, 72),
                 (512, 88), (520, 106), (524, 126), (520, 148), (510, 166), (494, 178), (476, 184),
                 (456, 186), (436, 184), (416, 178), (398, 168), (384, 152), (378, 134), (378, 112),
                 (390, 100), (404, 88), (420, 80), (438, 74), (458, 72), (478, 80), (494, 90),
                 (506, 108), (506, 128), (500, 148), (486, 162), (466, 166), (446, 166), (426, 160),
                 (410, 150), (400, 134), (400, 116), (412, 104), (428, 96), (446, 92), (464, 94),
                 (478, 104), (488, 118), (488, 136), (478, 150), (462, 154), (444, 152), (430, 144),
                 (420, 132), (422, 118), (434, 110), (450, 108), (464, 114), (470, 130), (462, 142),
                 (448, 138), (444, 124), (450, 120), (438, 130), (452, 158), (406, 142), (512, 120),
                 (492, 164), (470, 174), (428, 172), (394, 118), (408, 94), (424, 68), (448, 64),
                 (472, 70), (492, 82), (510, 138), (480, 152), (456, 176), (414, 162), (388, 140),
                 (404, 112), (430, 102), (458, 100), (476, 116), (472, 136), (450, 146), (432, 136),
                 (436, 120), (456, 126), (460, 138), (442, 130), (468, 160), (424, 148), (496, 148))
  for (i, (ax, ay)) in amaspos.enumerate() {
    circle(ax, ay, 4.6 + calc.rem(i * 0.37, 1.0) * 1.4, fill: amas, stroke: st(amas-d, 0.9pt))
    circle(ax - 1, ay - 1, 1.8, fill: amas-l, stroke: none)
  }
  // 细胞边缘小亮点
  circle(438, 170, 3, fill: rgb("#f0e8f4"), stroke: none)
  // 比例尺：10 µm
  draw.line(P(558, 224), P(590, 224), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(558, 216), P(558, 232), stroke: st(rgb("#2a2a2a"), 1.8pt))
  draw.line(P(590, 216), P(590, 232), stroke: st(rgb("#2a2a2a"), 1.8pt))
  txt(574, 244, [10 µm], size: 8.8pt)
  txt(450, 274, [(b)], size: 8.8pt)
})
