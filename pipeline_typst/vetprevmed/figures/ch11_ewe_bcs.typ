// =====================================================================
// 图 ch11_ewe_bcs —— 如何评定体况评分（母羊腰椎横断面 1–5 分）
// 原图：ch11_ewe_bcs.png（1056 × 1208 px）
// 每行：评分文字 + 腰椎横断面示意（脂肪层由薄到厚）+ 右侧判读说明
// =====================================================================
#set page(width: 12cm, height: 1208 / 1056 * 12cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 12 / 1056
#let P(x, y) = (x * u, -y * u)

// 配色
#let green = rgb("#1fa07a")
#let green-bar = rgb("#1e9e6a")
#let maroon = rgb("#8a1226")
#let cream = rgb("#f3d9bd")
#let cream-light = rgb("#f8e7d2")
#let muscle = rgb("#b8001a")
#let bone = rgb("#f7c9a8")
#let bone-pink = rgb("#f2a8a0")
#let bone-line = rgb("#b03030")
#let ink = rgb("#333333")

// 腰椎横断面：cx 为中心 x，top 顶部 y，score 1..5，fat 脂肪厚度系数
#let section(cx, top, score) = {
  let Q(x, y) = P(cx - 150 + x, top + y)
  // 脂肪厚度（分值越高越厚）
  let t = 4 + score * 3.4
  // 最外层皮肤/脂肪轮廓（奶油色）
  draw.catmull(
    Q(0, 178), Q(6, 132), Q(16, 84), Q(36, 46 + (5 - score) * 2.2), Q(78, 28 + (5 - score) * 2.0),
    Q(120, 36), Q(140, 30), Q(150, 4 + (5 - score) * 2.4), Q(160, 30), Q(180, 36),
    Q(222, 28 + (5 - score) * 2.0), Q(264, 46 + (5 - score) * 2.2), Q(284, 84), Q(294, 132), Q(300, 178),
    Q(282, 178), Q(270, 134), Q(256, 102), Q(232, 90), Q(200, 98), Q(170, 106), Q(150, 110),
    Q(130, 106), Q(100, 98), Q(68, 90), Q(44, 102), Q(30, 134), Q(18, 178),
    close: true, fill: cream, stroke: (paint: bone-line, thickness: 1.4pt),
  )
  // 深红肌肉：左右两叶 + 底部
  // 左叶（内缩 t）
  draw.catmull(
    Q(34 + t, 106), Q(44 + t, 72 + t * 0.5), Q(74, 56 + t), Q(104, 58 + t), Q(124, 76 + t),
    Q(126, 100), Q(102, 106), Q(74, 102), Q(48, 106),
    close: true, fill: muscle, stroke: none,
  )
  // 右叶
  draw.catmull(
    Q(174, 76 + t), Q(196, 58 + t), Q(226, 56 + t), Q(256 - t, 72 + t * 0.5), Q(266 - t, 106),
    Q(252, 106), Q(226, 102), Q(198, 106), Q(174, 100),
    close: true, fill: muscle, stroke: none,
  )
  // 底部肌群
  draw.catmull(
    Q(96, 114), Q(150, 110), Q(204, 114), Q(226, 132), Q(206, 148), Q(150, 152), Q(94, 148), Q(74, 132),
    close: true, fill: muscle, stroke: none,
  )

  // 椎体（中央粉色椭圆）
  draw.circle(Q(150, 132), radius: 15 * u, fill: bone-pink, stroke: (paint: bone-line, thickness: 1.2pt))

  // 横突（左右骨突，分值越高越短/被脂肪覆盖）
  let reach = 105 - score * 11
  draw.catmull(
    Q(150, 90), Q(150 - reach * 0.55, 84), Q(150 - reach, 80 + score * 1.5), Q(150 - reach - 4, 88 + score * 1.5),
    Q(150 - reach * 0.55, 96), Q(150, 102),
    close: true, fill: bone, stroke: (paint: bone-line, thickness: 1.2pt),
  )
  draw.catmull(
    Q(150, 90), Q(150 + reach * 0.55, 84), Q(150 + reach, 80 + score * 1.5), Q(150 + reach + 4, 88 + score * 1.5),
    Q(150 + reach * 0.55, 96), Q(150, 102),
    close: true, fill: bone, stroke: (paint: bone-line, thickness: 1.2pt),
  )
  // 棘突（中央向上，分值 1 时尖而高，分值 5 时被厚脂肪埋没）
  let spine-top = 2 + score * 6.5
  draw.catmull(
    Q(142, 102), Q(140, 64), Q(138, spine-top + 14), Q(144, spine-top), Q(156, spine-top),
    Q(162, spine-top + 14), Q(160, 64), Q(158, 102),
    close: true, fill: bone, stroke: (paint: bone-line, thickness: 1.2pt),
  )
  // 高分工：棘突上方再覆盖一层脂肪（表现“凹陷”与厚脂肪）
  if score >= 4 {
    draw.catmull(
      Q(112, 42), Q(140, 24 + score), Q(160, 24 + score), Q(188, 42), Q(178, 52), Q(150, 46), Q(122, 52),
      close: true, fill: cream-light, stroke: none,
    )
  }
}

// 右侧说明文字（逐行）
#let note(x, y0, lines, lh: 22) = {
  for (i, s) in lines.enumerate() {
    draw.content(P(x, y0 + i * lh), anchor: "west", text(size: 6.4pt, fill: ink)[#s])
  }
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1056, 1208), fill: white, stroke: none)

  // 顶部绿色横条
  draw.rect(P(0, 14), P(1056, 42), fill: green-bar, stroke: none)
  // 标题
  draw.content(P(372, 84), anchor: "center", text(size: 15.5pt, weight: "bold", fill: rgb("#111111"))[如何评定体况评分])

  // ============ 评分 1 ============
  draw.content(P(128, 154), anchor: "center", text(size: 8.2pt, weight: "bold", fill: maroon)[评分 1])
  section(226, 148, 1)
  note(414, 163, (
    "背腰椎突和横突明显而尖",
    "锐;手指可轻易伸入横突下方,",
    "每个骨突均可触及。腰部瘦削,",
    "几乎无脂肪覆盖。",
  ))
  draw.line(P(28, 332), P(1008, 332), stroke: (paint: green, thickness: 1.6pt))

  // ============ 评分 2 ============
  draw.content(P(128, 378), anchor: "center", text(size: 8.2pt, weight: "bold", fill: maroon)[评分 2])
  section(226, 356, 2)
  note(414, 388, (
    "背腰椎突明显但光滑;单个骨",
    "突只能摸到波纹状起伏。横突",
    "光滑圆钝,但仍可将手指按入",
    "其下。腰肌深度中等,脂肪覆",
    "盖很少。",
  ))
  draw.line(P(28, 558), P(1008, 558), stroke: (paint: green, thickness: 1.6pt))

  // ============ 评分 3 ============
  draw.content(P(128, 600), anchor: "center", text(size: 8.2pt, weight: "bold", fill: maroon)[评分 3])
  section(226, 574, 3)
  note(414, 608, (
    "背腰椎突光滑圆钝;需加压",
    "才能摸到骨骼。横突也光滑且",
    "覆盖良好;需用手指用力按压",
    "才能找到末端。腰肌饱满,有",
    "中等脂肪覆盖。",
  ))
  draw.line(P(28, 770), P(1008, 770), stroke: (paint: green, thickness: 1.6pt))

  // ============ 评分 4 ============
  draw.content(P(128, 808), anchor: "center", text(size: 8.2pt, weight: "bold", fill: maroon)[评分 4])
  section(226, 784, 4)
  note(414, 815, (
    "背腰椎突仅能摸到一条线。横",
    "突末端无法触及。腰肌饱满圆",
    "润,并有厚层脂肪覆盖。",
  ))
  draw.line(P(28, 978), P(1008, 978), stroke: (paint: green, thickness: 1.6pt))

  // ============ 评分 5 ============
  draw.content(P(128, 1012), anchor: "center", text(size: 8.2pt, weight: "bold", fill: maroon)[评分 5])
  section(226, 992, 5)
  note(414, 1020, (
    "即使加压也无法摸到背腰椎突",
    "和横突;骨突应在的位置出现",
    "脂肪层凹陷。腰肌非常饱满,",
    "覆盖着很厚的脂肪。",
  ))
  draw.line(P(28, 1172), P(1008, 1172), stroke: (paint: green, thickness: 1.6pt))
})
