// ============================================================
// 图 26-1：光追 LOD 交叉淡化（三个过渡阶段）的天使雕像场景
// 原图 ch26_fig01.png（849×674）：上排 3 幅全景（左=最高 LOD，
// 中=半程交叉淡化，右=低 LOD），下排 3 幅面部特写；蓝天背景、
// 深色地面与远处天际线，雕像立于灰色基座上。底部深绿色分隔线。
// 渲染画面为矢量示意近似（保留构图、明暗与 LOD 细节递变）。
// ============================================================
#set page(width: 849pt, height: 674pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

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
#let blob(pts, fill, stroke: none) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: true, fill: fill, stroke: stroke)
}
#let stroke(pts, paint, w) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, stroke: (paint: paint, thickness: w, cap: "round"))
}

// ===== 上排全景：天空 + 雕像 + 基座（cx 为面板中心，level 0..2 表示 LOD 由高到低） =====
#let statue-scene(cx, level) = {
  // 天空（上深下浅的蓝）
  for i in range(8) {
    let t = i / 7
    let c = (color.mix((rgb(74, 112, 146), 100% * (1 - t)), (rgb(206, 220, 232), 100% * t)))
    draw.rect(P(cx - 92, 15 + t * 42), P(cx + 92, 15 + (t + 1) * 42), fill: c, stroke: none)
  }
  // 远处城市天际线（暗灰蓝剪影）
  draw.rect(P(cx - 92, 322), P(cx + 92, 345), fill: rgb(76, 82, 88), stroke: none)
  for b in ((-80, 302, 14, 24), (-62, 296, 10, 30), (-48, 308, 12, 18), (-28, 300, 8, 26),
    (-8, 310, 12, 16), (18, 296, 10, 30), (34, 306, 12, 20), (52, 300, 8, 26),
    (68, 312, 14, 14)) {
    draw.rect(P(cx + b.at(0), b.at(1)), P(cx + b.at(0) + b.at(2), 345), fill: rgb(86, 90, 96), stroke: none)
  }
  // 深色地面
  draw.rect(P(cx - 92, 344), P(cx + 92, 379), fill: rgb(30, 30, 30), stroke: none)
  // 基座（圆柱台）
  draw.rect(P(cx - 57, 352), P(cx + 57, 378), fill: rgb(176, 172, 162), stroke: none)
  oval(cx, 352, 57, 12, rgb(196, 192, 182), stroke: 0.8pt + rgb(140, 136, 126))
  oval(cx, 378, 57, 9, rgb(138, 134, 126), stroke: none)

  // ===== 雕像 =====
  let body-hi = rgb(232, 230, 224)
  let body-mid = rgb(202, 200, 194)
  let body-lo = rgb(170, 168, 162)
  // 翅膀（两侧向上收拢呈心形拱）
  let wing = if level == 0 { 4 } else if level == 1 { 2 } else { 1 }
  for side in (-1, 1) {
    // 外翼
    let p0 = (cx + side * 20, 104)
    let p1 = (cx + side * 62, 44)
    let p2 = (cx + side * 70, 122)
    let p3 = (cx + side * 34, 188)
    stroke((p0, p1, p2, p3, p0), body-mid, 13pt)
    stroke(((cx + side * 22, 104), (cx + side * 56, 58), (cx + side * 62, 124), (cx + side * 36, 176)), body-hi, 7pt)
    // 内侧小翼/羽片
    stroke(((cx + side * 17, 118), (cx + side * 38, 90), (cx + side * 44, 140), (cx + side * 28, 176)), body-hi, 7pt)
    // 羽毛刻线（随 LOD 降低而减少/变粗）
    for k in range(wing * 2) {
      let t = (k + 1) / (wing * 2 + 1)
      let ax = cx + side * (24 + t * 34)
      let ay = 50 + t * 84
      stroke(((ax, ay), (ax + side * 10, ay + 44), (ax - side * 4, ay + 90)), body-lo, if level == 2 { 4.2pt } else { 2.4pt })
    }
  }
  // 长袍身体
  blob(((cx - 26, 100), (cx - 40, 150), (cx - 48, 250), (cx - 54, 346),
    (cx + 54, 346), (cx + 48, 250), (cx + 40, 150), (cx + 26, 100)),
    body-hi, stroke: 1pt + rgb(150, 148, 142))
  // 长袍右侧暗部
  blob(((cx + 8, 104), (cx + 26, 100), (cx + 40, 150), (cx + 48, 250), (cx + 54, 346),
    (cx + 20, 346), (cx + 18, 240), (cx + 14, 150)), body-mid)
  // 长袍垂直褶皱（LOD 越低越少越粗）
  let folds = if level == 0 { 9 } else if level == 1 { 5 } else { 3 }
  for k in range(folds) {
    let t = k / (folds - 1)
    let x0 = cx - 20 + t * 40
    stroke(((x0, 130 + 8 * calc.sin(k * 1.5)), (x0 * 1 + (t - 0.5) * 14, 230), (cx - 42 + t * 84, 344)),
      if level == 2 { body-lo } else { rgb(186, 184, 178) }, if level == 2 { 5pt } else { 2.6pt })
  }
  // 双臂（前伸/下垂）
  stroke(((cx - 26, 128), (cx - 34, 180), (cx - 30, 230)), body-mid, if level == 2 { 12pt } else { 9pt })
  stroke(((cx + 26, 128), (cx + 34, 180), (cx + 30, 230)), body-mid, if level == 2 { 12pt } else { 9pt })
  // 头顶蓬乱发丝/冠饰
  for k in range(if level == 0 { 10 } else if level == 1 { 5 } else { 2 }) {
    let a = -1.2 + k * 0.5
    stroke(((cx + 4 * calc.cos(a), 72 + 4 * calc.sin(a)),
      (cx + 22 * calc.cos(a), 50 + 18 * calc.sin(a)),
      (cx + 26 * calc.cos(a + 0.2), 34 + 14 * calc.sin(a))),
      rgb(150, 146, 138), 3pt)
  }
  // 头部
  oval(cx, 82, 20, 24, body-hi, stroke: 1pt + rgb(140, 138, 132))
  oval(cx + 4, 86, 12, 16, body-mid)
  oval(cx - 6, 78, 6, 8, rgb(244, 242, 238))
  // 头部暗侧与颈部
  oval(cx, 106, 12, 10, body-mid)
}

// ===== 下排面部特写（cx 面板中心，level 0..2） =====
#let face-scene(cx, level) = {
  // 背景（深灰蓝，上部略亮）
  for i in range(6) {
    let t = i / 5
    let c = 66 + 34 * t
    draw.rect(P(cx - 92, 398 + t * 38), P(cx + 92, 398 + (t + 1) * 38), fill: rgb(int(c), int(c + 4), int(c + 8)), stroke: none)
  }
  // 基座顶部
  draw.rect(P(cx - 44, 590), P(cx + 44, 625), fill: rgb(190, 186, 176), stroke: none)
  oval(cx, 590, 44, 9, rgb(214, 210, 200), stroke: 0.8pt + rgb(150, 146, 136))
  // 头部（大椭圆，淡蓝灰肤色）
  let skin = rgb(206, 216, 228)
  let skin-hi = rgb(234, 240, 246)
  let skin-lo = rgb(152, 168, 186)
  oval(cx + 4, 520, 60, 86, skin, stroke: 1pt + rgb(120, 132, 146), rot: 6deg)
  oval(cx - 6, 500, 48, 70, skin-hi)
  // 面颊与下巴暗部
  oval(cx + 24, 548, 38, 52, skin-lo, rot: 6deg)
  oval(cx + 8, 578, 30, 26, rgb(176, 190, 206))
  // 头发（左上方垂落的灰白发束）
  let strands = if level == 0 { 12 } else if level == 1 { 6 } else { 3 }
  for k in range(strands) {
    let x0 = cx - 58 + k * 7 + 4 * calc.sin(k * 2.1)
    let y0 = 412 + 10 * calc.sin(k * 1.3)
    stroke(((x0, y0), (x0 - 8 + 6 * calc.sin(k), y0 + 40), (x0 - 2 + 8 * calc.sin(k * 1.7), y0 + 78)),
      if calc.rem(k, 2) == 0 { rgb(210, 214, 220) } else { rgb(150, 158, 170) }, if level == 2 { 5pt } else { 3.2pt })
  }
  // 头顶发际暗带
  blob(((cx - 50, 448), (cx - 34, 426), (cx - 4, 418), (cx + 34, 430), (cx + 56, 460),
    (cx + 50, 486), (cx + 28, 458), (cx - 6, 448), (cx - 32, 460), (cx - 46, 486)), rgb(128, 140, 156))
  // 眉弓
  stroke(((cx - 34, 486), (cx - 18, 476), (cx + 2, 478)), rgb(120, 134, 150), if level == 2 { 5pt } else { 3.6pt })
  stroke(((cx + 12, 476), (cx + 28, 470), (cx + 44, 478)), rgb(120, 134, 150), if level == 2 { 5pt } else { 3.6pt })
  // 眼窝与眼睛（半闭）
  oval(cx - 16, 500, 15, 9, rgb(176, 190, 204))
  oval(cx + 26, 496, 15, 9, rgb(170, 184, 200))
  stroke(((cx - 30, 500), (cx - 16, 494), (cx - 2, 498)), rgb(96, 110, 128), 3.4pt)
  stroke(((cx + 12, 497), (cx + 26, 491), (cx + 40, 496)), rgb(96, 110, 128), 3.4pt)
  draw.circle(P(cx - 16, 500), radius: 4, fill: rgb(90, 104, 122), stroke: none)
  draw.circle(P(cx + 26, 496), radius: 4, fill: rgb(90, 104, 122), stroke: none)
  // 鼻梁与鼻翼
  stroke(((cx + 2, 492), (cx + 4, 526), (cx - 4, 540), (cx + 8, 544), (cx + 16, 538)), rgb(150, 166, 184), 3.4pt)
  oval(cx + 6, 536, 10, 7, rgb(202, 212, 224))
  // 嘴（微张的深色唇缝）
  stroke(((cx - 18, 562), (cx - 4, 558), (cx + 10, 562), (cx + 24, 558)), rgb(104, 118, 136), 4.4pt)
  stroke(((cx - 12, 570), (cx + 2, 574), (cx + 18, 568)), rgb(126, 142, 160), 3pt)
  // 下巴高光
  oval(cx + 2, 584, 16, 9, rgb(230, 236, 242))
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 674), fill: white, stroke: none)

  // 三个上排全景（列 x 范围：138..324、330..517、522..708）
  let cols = (231, 423, 615)
  for (i, cx) in cols.enumerate() {
    statue-scene(cx, i)
    face-scene(cx, i)
  }

  // 底部深绿色分隔线
  draw.line(P(14, 659), P(836, 659), stroke: 5pt + rgb(0, 71, 49))
})
