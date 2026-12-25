// ============================================================
// 图 3-12（PNG 名 ch03_fig12）：立方体贴图展开为十字形全景
// 原图 ch03_fig12.png（849×634）：白底上的立方体贴图十字展开——
// 上面为暮色天空（紫色云层与新月），中条为古神庙广场全景（金色神庙、
// 立柱、雕像与石板广场、水面与倒影），下面为石质地面；底部深绿色分隔线。
// 渲染全景为矢量示意近似（保留十字形布局、暮色配色与主要建筑元素）。
// ============================================================
#set page(width: 849pt, height: 634pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let sky = rgb(58, 46, 86)
#let gold = rgb(206, 160, 86)
#let gold-hi = rgb(244, 214, 150)
#let gold-lo = rgb(150, 104, 52)
#let stone = rgb(222, 188, 142)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(22) {
    let t = i / 22 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
#let rect(x0, y0, x1, y1, fill, stroke: none, w: 0pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: if stroke == none { none } else { w + stroke })
}
// 平滑云带
#let cloud-band(cx, cy, rx, ry, col, rot: 0deg) = {
  oval(cx, cy, rx, ry, col, rot: rot)
  oval(cx - rx * 0.35, cy - ry * 0.2, rx * 0.5, ry * 0.5, col, rot: rot)
  oval(cx + rx * 0.38, cy + ry * 0.15, rx * 0.45, ry * 0.4, col, rot: rot)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 634), fill: white, stroke: none)

  // =========================================================
  // 上面（x 425..625, y 16..204）：暮色天空 + 新月 + 云
  // =========================================================
  for i in range(14) {
    let t = i / 13
    let c = color.mix((rgb(38, 34, 74), 100% * (1 - t)), (rgb(128, 108, 138), 100% * t))
    draw.rect(P(425, 16 + t * 13.4), P(625, 16 + (t + 1) * 13.6), fill: c, stroke: none)
  }
  // 紫红色云团
  for c in (
    (455, 38, 26, 9, rgb(108, 86, 126), 8deg), (492, 30, 30, 10, rgb(124, 100, 142), -6deg),
    (560, 42, 32, 11, rgb(112, 92, 132), 5deg), (600, 64, 26, 10, rgb(134, 108, 148), -10deg),
    (445, 92, 24, 9, rgb(120, 96, 138), 12deg), (486, 108, 30, 10, rgb(142, 118, 152), 4deg),
    (548, 102, 34, 12, rgb(128, 104, 146), -8deg), (604, 124, 28, 10, rgb(148, 124, 158), 6deg),
    (458, 150, 28, 10, rgb(136, 112, 150), -4deg), (512, 146, 32, 11, rgb(150, 128, 160), 8deg),
    (566, 158, 34, 11, rgb(140, 118, 154), -6deg), (608, 176, 22, 8, rgb(120, 100, 140), 10deg),
    (470, 184, 32, 10, rgb(126, 104, 146), 3deg), (540, 190, 36, 10, rgb(118, 98, 138), -5deg),
  ) {
    cloud-band(c.at(0), c.at(1), c.at(2) * 1.45, c.at(3) * 0.85, c.at(4), rot: c.at(5))
  }
  // 云层亮边（粉紫）
  for c in ((470, 62, 22, 5), (520, 82, 26, 5), (590, 110, 24, 5), (460, 132, 20, 4),
    (540, 140, 24, 5), (610, 150, 18, 4), (500, 170, 22, 4)) {
    oval(c.at(0), c.at(1), c.at(2), c.at(3), rgb(206, 176, 196, 150), rot: -6deg)
  }
  // 新月（用背景色圆叠加形成月牙）
  draw.circle(P(508, 52), radius: 12, fill: rgb(246, 238, 214), stroke: none)
  draw.circle(P(514, 47), radius: 11, fill: rgb(46, 40, 84), stroke: none)
  // 星点
  for i in range(32) {
    let fx = calc.rem(i * 0.6180339887 + 0.07, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.19, 1)
    draw.circle(P(428 + fx * 194, 18 + fy * 180), radius: 0.8 + 0.7 * calc.abs(calc.sin(i * 2.1)),
      fill: rgb(230, 224, 240, 180), stroke: none)
  }
  // 顶部面板边框细线
  draw.rect(P(425, 16), P(625, 204), fill: none, stroke: 0.8pt + rgb(30, 26, 44))

  // =========================================================
  // 中条（x 17..825, y 204..398）：神庙广场全景
  // =========================================================
  // 暮色天空（上紫下粉橙）
  for i in range(12) {
    let t = i / 11
    let c = color.mix((rgb(64, 50, 92), 100% * (1 - t)), (rgb(206, 154, 150), 100% * t))
    draw.rect(P(17, 204 + t * 7.6), P(825, 204 + (t + 1) * 7.8), fill: c, stroke: none)
  }
  // 中条天空里的云
  for c in (
    (60, 228, 44, 9, rgb(170, 144, 170)), (150, 240, 46, 8, rgb(190, 160, 180)),
    (250, 222, 42, 8, rgb(156, 134, 166)), (340, 246, 46, 9, rgb(196, 168, 184)),
    (430, 232, 40, 8, rgb(176, 150, 174)), (640, 236, 44, 9, rgb(190, 162, 180)),
    (740, 224, 44, 9, rgb(164, 140, 170)), (800, 246, 36, 8, rgb(192, 164, 180)),
    (120, 262, 42, 7, rgb(210, 176, 178)), (300, 274, 44, 7, rgb(218, 184, 182)),
    (540, 270, 48, 7, rgb(214, 180, 180)), (690, 276, 42, 7, rgb(208, 176, 178)),
    (780, 268, 38, 7, rgb(216, 182, 182)),
  ) {
    oval(c.at(0), c.at(1), c.at(2), c.at(3), c.at(4), rot: 4deg)
  }
  // 远处海面/地平线（左侧一段淡蓝）
  draw.rect(P(17, 288), P(120, 300), fill: rgb(118, 134, 168), stroke: none)
  draw.line(P(17, 294), P(120, 294), stroke: 1.4pt + rgb(190, 200, 220))
  // 远处金色树林/建筑剪影
  draw.rect(P(200, 284), P(825, 300), fill: rgb(148, 112, 82), stroke: none)
  for i in range(38) {
    let x = 210 + i * 16 + 4 * calc.sin(i * 1.7)
    let h = 6 + 8 * calc.abs(calc.sin(i * 2.3))
    oval(x, 288 - h * 0.5, 7, h, rgb(190, 150, 96))
  }
  // 广场地面（金色石面，近处更亮）
  for i in range(10) {
    let t = i / 9
    draw.rect(P(17, 300 + t * 9.8), P(825, 300 + (t + 1) * 10), fill: color.mix((rgb(196, 158, 112), 100% * (1 - t)), (rgb(232, 198, 150), 100% * t)), stroke: none)
  }
  // 广场远处阴影与台阶
  draw.rect(P(17, 300), P(825, 312), fill: rgb(150, 118, 86), stroke: none)
  draw.rect(P(200, 312), P(700, 320), fill: rgb(206, 168, 118), stroke: none)
  // 左侧暗色台基
  draw.rect(P(17, 300), P(52, 334), fill: rgb(84, 72, 58), stroke: none)
  draw.rect(P(17, 300), P(52, 306), fill: rgb(52, 44, 36), stroke: none)

  // --- 中央神庙立面 ---
  // 神庙台基
  draw.rect(P(484, 290), P(578, 298), fill: rgb(170, 124, 72), stroke: none)
  draw.rect(P(490, 282), P(572, 290), fill: rgb(214, 172, 106), stroke: none)
  // 柱廊（6 根金柱）
  for i in range(6) {
    let x = 496 + i * 12.4
    draw.rect(P(x, 256), P(x + 7, 282), fill: gold, stroke: 0.8pt + gold-lo)
    draw.rect(P(x, 256), P(x + 2.4, 282), fill: gold-hi, stroke: none)
    draw.rect(P(x - 1.6, 254), P(x + 8.6, 258), fill: gold-hi, stroke: 0.6pt + gold-lo)
  }
  // 柱间暗空间与中央门
  draw.rect(P(506, 258), P(558, 282), fill: rgb(78, 50, 38), stroke: none)
  draw.rect(P(524, 266), P(548, 282), fill: rgb(120, 62, 42), stroke: none)
  // 额枋与山花
  draw.rect(P(488, 246), P(574, 256), fill: gold-hi, stroke: 1pt + gold-lo)
  draw.line(..(P(486, 246), P(531, 232), P(576, 246), P(576, 250), P(531, 237), P(486, 250)), close: true, fill: gold, stroke: 1pt + gold-lo)
  // 山花内浮雕（小圆点）
  for i in range(5) {
    draw.circle(P(516 + i * 7.5, 243 - (if i == 2 { 4 } else if i == 1 or i == 3 { 2 } else { 0 })), radius: 1.8, fill: gold-lo, stroke: none)
  }

  // --- 两侧高大立柱 ---
  for c in ((378, 212, 292), (788, 214, 292)) {
    draw.rect(P(c.at(0) - 7, c.at(1) + 8), P(c.at(0) + 7, c.at(2)), fill: gold, stroke: 1pt + gold-lo)
    draw.rect(P(c.at(0) - 5, c.at(1) + 8), P(c.at(0) - 1, c.at(2)), fill: gold-hi, stroke: none)
    draw.rect(P(c.at(0) - 10, c.at(1)), P(c.at(0) + 10, c.at(1) + 8), fill: gold-hi, stroke: 1pt + gold-lo)
    draw.rect(P(c.at(0) - 9, c.at(2) - 4), P(c.at(0) + 9, c.at(2)), fill: gold-lo, stroke: none)
  }
  // --- 两侧雕像（立像 + 基座） ---
  for s in ((462, 228, 292), (786, 232, 294)) {
    let (sx, sy0, sy1) = s
    draw.rect(P(sx - 12, sy1 - 10), P(sx + 12, sy1), fill: rgb(214, 172, 108), stroke: 1pt + gold-lo)
    // 躯干长袍
    draw.line(P(sx, sy0 + 4), P(sx, sy1 - 10), stroke: 16pt + gold)
    draw.line(P(sx - 2, sy0 + 6), P(sx - 2, sy1 - 12), stroke: 5pt + gold-hi)
    // 头
    draw.circle(P(sx, sy0 - 2), radius: 7, fill: gold-hi, stroke: 1pt + gold-lo)
    // 手臂
    draw.line(P(sx - 6, sy0 + 18), P(sx - 14, sy0 + 34), stroke: 5pt + gold)
    draw.line(P(sx + 6, sy0 + 18), P(sx + 13, sy0 + 10), stroke: 5pt + gold)
  }
  // --- 低矮栏墙/石台（左右两侧） ---
  for w in ((240, 286, 364, 300), (622, 286, 700, 300), (800, 300, 825, 318), (50, 300, 200, 308)) {
    draw.rect(P(w.at(0), w.at(1)), P(w.at(2), w.at(3)), fill: rgb(198, 162, 116), stroke: 1pt + rgb(128, 98, 66))
    for k in range(int((w.at(2) - w.at(0)) / 12)) {
      draw.rect(P(w.at(0) + k * 12 + 2, w.at(1) + 2), P(w.at(0) + k * 12 + 10, w.at(3) - 2), fill: rgb(160, 124, 86), stroke: none)
    }
  }
  // --- 中央圆形祭坛/水池 ---
  oval(536, 320, 44, 10, rgb(176, 136, 92), stroke: 1pt + gold-lo)
  oval(536, 316, 38, 8, rgb(226, 190, 140), stroke: 1pt + gold-lo)
  oval(536, 314, 24, 5, rgb(196, 158, 112), stroke: none)
  draw.rect(P(532, 306), P(540, 316), fill: gold, stroke: none)
  oval(536, 304, 6, 4, gold-hi)
  // --- 广场上的长投影（自建筑向右下） ---
  draw.line(..(P(560, 324), P(660, 350), P(676, 346), P(574, 318)), close: true, fill: rgb(88, 68, 54, 170), stroke: none)
  draw.line(..(P(470, 322), P(560, 344), P(572, 340), P(482, 318)), close: true, fill: rgb(96, 74, 58, 150), stroke: none)

  // 中条边框与拼接竖缝（立方体贴图接缝）
  draw.rect(P(17, 204), P(825, 398), fill: none, stroke: 0.8pt + rgb(40, 34, 40))
  for sx in (218, 425, 625) {
    draw.line(P(sx, 204), P(sx, 398), stroke: 0.8pt + rgb(76, 66, 62, 160))
  }

  // =========================================================
  // 下面（x 425..625, y 398..585）：石质地面
  // =========================================================
  for i in range(12) {
    let t = i / 11
    let c = color.mix((rgb(226, 188, 140), 100% * (1 - t)), (rgb(196, 152, 108), 100% * t))
    draw.rect(P(425, 398 + t * 15.6), P(625, 398 + (t + 1) * 15.8), fill: c, stroke: none)
  }
  // 石板接缝（水平与斜向透视线）
  for i in range(6) {
    let y = 408 + i * 30
    draw.line(P(425, y), P(625, y + 4 * calc.sin(i)), stroke: 1.2pt + rgb(160, 118, 78, 150))
  }
  for i in range(6) {
    let x = 440 + i * 36
    draw.line(P(x, 398), P(x + (x - 525) * 0.28, 585), stroke: 1.2pt + rgb(160, 118, 78, 130))
  }
  // 裂纹与斑驳
  for c in (((470, 430), (486, 460), (478, 492), (492, 520), (486, 560)),
    ((548, 410), (560, 446), (552, 478), (566, 512), (560, 552)),
    ((514, 470), (532, 486), (540, 512), (556, 530)),
    ((590, 430), (584, 462), (598, 490), (592, 530))) {
    let q = ()
    for p in c { q += (P(p.at(0), p.at(1)),) }
    draw.catmull(..q, stroke: (paint: rgb(134, 96, 60, 170), thickness: 1.4pt, cap: "round"))
  }
  for i in range(30) {
    let fx = calc.rem(i * 0.6180339887 + 0.03, 1)
    let fy = calc.rem(i * 0.7548776662 + 0.17, 1)
    oval(432 + fx * 186, 404 + fy * 174, 8 + 10 * fx, 5 + 6 * fy, rgb(214, 174, 128, 120), rot: i * 23deg)
  }
  draw.rect(P(425, 398), P(625, 585), fill: none, stroke: 0.8pt + rgb(40, 34, 40))

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 624), P(836, 624), stroke: 5pt + rgb(0, 71, 49))
})
