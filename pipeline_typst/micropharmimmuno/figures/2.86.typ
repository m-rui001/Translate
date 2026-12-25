// =====================================================================
// 图 2.86 —— 科赫法则（Koch's postulates）四步实验流程
// 原图：2.86.png（720×522）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 760
#let H = 550
#let k = kit(W, H, wcm: 15.3)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 15.3cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#let mouse = rgb("#a87a4a")
#let mouse-l = rgb("#c89868")
#let mouse-d = rgb("#6e4a24")
#let gray = rgb("#9a9a9a")
#let rbc = rgb("#e05048")
#let rbc-d = rgb("#a8302a")
#let rbc-l = rgb("#f09088")
#let dish = rgb("#d8e4e8")
#let dish-d = rgb("#8a9aa8")
#let agar = rgb("#f0d868")
#let agar-d = rgb("#c0a030")
#let green = rgb("#5aa83a")
#let green-d = rgb("#326a1e")
#let boxbg = rgb("#fbf0d8")

// 小鼠（朝左；sick 为真时侧卧）
#let mouse-icon(x, y, sick: false, s: 1.0) = {
  // 身体
  let pts = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (x + 34 * s * calc.cos(t), y + 16 * s * calc.sin(t))
  })
  curve(pts, fill: mouse, stroke: st(mouse-d, 1.6pt), close: true)
  // 腹部浅色
  curve(((x - 22 * s, y + 6 * s), (x, y + 13 * s), (x + 22 * s, y + 6 * s)), stroke: st(mouse-l, 5pt * s))
  if not sick {
    // 头（左侧）
    circle(x - 30 * s, y - 4 * s, 13 * s, fill: mouse, stroke: st(mouse-d, 1.4pt))
    // 耳
    circle(x - 26 * s, y - 16 * s, 6 * s, fill: mouse-l, stroke: st(mouse-d, 1.2pt))
    // 眼
    circle(x - 36 * s, y - 7 * s, 2.2 * s, fill: ink, stroke: none)
    // 鼻尖
    circle(x - 42 * s, y - 2 * s, 2.6 * s, fill: rgb("#d89090"), stroke: none)
    // 足
    draw.line(P(x - 18 * s, y + 14 * s), P(x - 18 * s, y + 22 * s), stroke: st(mouse-d, 2.4pt * s))
    draw.line(P(x + 16 * s, y + 14 * s), P(x + 16 * s, y + 22 * s), stroke: st(mouse-d, 2.4pt * s))
    // 尾巴
    curve(((x + 32 * s, y + 2 * s), (x + 48 * s, y + 8 * s), (x + 54 * s, y - 8 * s), (x + 68 * s, y - 4 * s)),
          stroke: st(mouse-d, 2pt * s))
  } else {
    // 侧卧（仰躺）：头朝左
    circle(x - 32 * s, y - 2 * s, 12 * s, fill: mouse, stroke: st(mouse-d, 1.4pt))
    circle(x - 28 * s, y - 14 * s, 5.5 * s, fill: mouse-l, stroke: st(mouse-d, 1.2pt))
    // X 眼
    draw.line(P(x - 38 * s, y - 6 * s), P(x - 32 * s, y), stroke: st(ink, 1.8pt))
    draw.line(P(x - 38 * s, y), P(x - 32 * s, y - 6 * s), stroke: st(ink, 1.8pt))
    // 四肢朝天
    draw.line(P(x - 16 * s, y - 12 * s), P(x - 12 * s, y - 24 * s), stroke: st(mouse-d, 2.4pt * s))
    draw.line(P(x + 14 * s, y - 12 * s), P(x + 18 * s, y - 24 * s), stroke: st(mouse-d, 2.4pt * s))
    // 尾巴
    curve(((x + 32 * s, y), (x + 46 * s, y + 6 * s), (x + 56 * s, y - 4 * s)), stroke: st(mouse-d, 2pt * s))
  }
}
// 显微镜（灰）
#let micro(x, y) = {
  // 底座
  curve(((x - 34, y + 34), (x - 28, y + 46), (x + 26, y + 46), (x + 30, y + 34), (x, y + 30)),
        fill: rgb("#c8c8c8"), stroke: st(gray, 1.6pt), close: true)
  // 镜臂
  curve(((x + 16, y + 32), (x + 26, y + 10), (x + 18, y - 18), (x + 4, y - 36), (x - 8, y - 30),
         (x + 4, y - 8), (x + 8, y + 18), (x + 2, y + 30)),
        fill: rgb("#dcdcdc"), stroke: st(gray, 1.6pt), close: true)
  // 目镜筒
  draw.line(P(x - 24, y - 42), P(x - 2, y - 24), stroke: st(gray, 7pt))
  draw.line(P(x - 24, y - 42), P(x - 2, y - 24), stroke: st(rgb("#f0f0f0"), 4pt))
  // 物镜
  draw.line(P(x - 12, y - 12), P(x - 6, y + 6), stroke: st(gray, 5pt))
  // 载物台
  draw.line(P(x - 26, y + 8), P(x + 10, y + 8), stroke: st(rgb("#8a8a8a"), 4pt))
  // 反光镜
  draw.line(P(x - 8, y + 22), P(x + 6, y + 22), stroke: st(rgb("#b0b0b0"), 3pt))
}
// 圆形血液涂片视野
#let bloodview(x, y, r: 40, bacteria: false) = {
  circle(x, y, r, fill: rgb("#fdf4f0"), stroke: st(rgb("#c0b0a8"), 2pt))
  // 红细胞散落（留空处对应视野内的空隙）
  let cells = ((0, 0), (-18, 0), (-18, -22), (-18, 22), (0, -22), (17, -22), (17, 20),
               (-34, 6), (-5, 38), (36, 4), (0, 20))
  for (dx, dy) in cells {
    let cx = x + dx * r / 42
    let cy = y + dy * r / 42
    circle(cx, cy, r * 0.22, fill: rbc, stroke: st(rbc-d, 1.2pt))
    circle(cx - r * 0.05, cy - r * 0.05, r * 0.11, fill: rbc-l, stroke: none)
  }
  if bacteria {
    for (dx, dy, a) in ((-2, -2, 20deg), (3, 6, 50deg), (-6, 12, -10deg), (8, 18, 60deg),
                        (-10, 18, 30deg), (2, 26, 80deg), (-26, -8, 45deg), (22, 22, 0deg)) {
      let p1 = (x + dx * r / 42, y + dy * r / 42)
      let p2 = (p1.at(0) + 10 * calc.cos(a), p1.at(1) + 10 * calc.sin(a))
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: green-d, thickness: 5pt, cap: "round"))
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: green, thickness: 3pt, cap: "round"))
    }
  }
}
// 培养皿
#let petridish(x, y, r: 46, streaks: false) = {
  circle(x, y, r, fill: dish, stroke: st(dish-d, 2pt))
  circle(x, y, r - 8, fill: if streaks { agar } else { rgb("#eef4f6") }, stroke: st(dish-d, 1.2pt))
  if streaks {
    for row in range(4) {
      let yy = y - 20 + row * 12
      for i in range(10) {
        draw.line(P(x - 26 + i * 5.4, yy + 2), P(x - 24 + i * 5.4, yy + 8 + calc.rem(i, 3) * 2),
                  stroke: st(rgb("#c83a2a"), 2pt))
      }
    }
  } else {
    curve(((x - r * 0.55, y - r * 0.4), (x - r * 0.3, y - r * 0.6), (x, y - r * 0.64)), stroke: st(white, 5pt))
  }
}
#let garr(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, 5pt),
    mark: (end: "triangle", fill: gray, scale: 1.9))
#let numbox(x, y, w, n, ..lines) = {
  let ls = lines.pos()
  let h = 78
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(rgb("#e6d2a6"), 0.8pt), radius: 4pt)
  circle(x + 17, y + 19, 10.5, fill: rgb("#fbe8c8"), stroke: st(rgb("#5a4a2a"), 1.1pt))
  txt(x + 17, y + 18, str(n), size: 8.2pt, weight: "bold")
  for i in range(ls.len()) {
    txt(x + 31, y + 12 + i * 13.5, ls.at(i), size: 7.0pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第一行：健康机体 =================
  mouse-icon(38, 100, s: 0.82)
  txt(44, 142, [健康], size: 8.4pt, weight: "bold")
  txt(36, 158, [生物], size: 8.4pt, weight: "bold")
  garr((92, 100), (126, 100))
  micro(180, 100)
  // 弯箭头：显微镜 → 血涂片视野
  curve(((188, 62), (190, 36), (198, 26)), stroke: st(rgb("#c8c8c8"), 9pt))
  pl(((204, 58), (214, 40), (194, 34)), fill: rgb("#c8c8c8"), stroke: none, close: true)
  bloodview(250, 60, r: 38, bacteria: false)
  txt(188, 16, [红细胞], size: 7.8pt, anchor: "west")
  draw.line(P(232, 22), P(250, 34), stroke: st(ink, 1.2pt))
  garr((292, 90), (330, 90))
  petridish(400, 90, r: 46, streaks: false)
  txt(318, 40, [致病因子], size: 8pt, anchor: "west")
  txt(318, 54, [缺失], size: 8pt, anchor: "west")

  // ================= 第二行：患病机体 =================
  mouse-icon(38, 290, s: 0.82)
  txt(48, 330, [患病], size: 8.4pt, weight: "bold")
  txt(44, 346, [生物], size: 8.4pt, weight: "bold")
  garr((92, 290), (126, 290))
  micro(180, 290)
  curve(((188, 252), (190, 226), (198, 216)), stroke: st(rgb("#c8c8c8"), 9pt))
  pl(((204, 248), (214, 230), (194, 224)), fill: rgb("#c8c8c8"), stroke: none, close: true)
  bloodview(250, 250, r: 38, bacteria: true)
  txt(206, 206, [可疑的], size: 8pt)
  txt(208, 220, [因子], size: 8pt)
  draw.line(P(232, 214), P(248, 232), stroke: st(ink, 1.4pt))
  garr((292, 280), (330, 280))
  petridish(400, 280, r: 46, streaks: true)
  txt(336, 352, [致病因子], size: 8pt)
  txt(354, 368, [存在], size: 8pt)

  // 箭头：培养皿 → 注射小鼠
  garr((452, 280), (490, 280))
  // 注射器与小鼠标
  // 小鼠（右上，被注射）
  mouse-icon(552, 250, s: 0.78)
  // 注射器（自右上斜向左下）
  draw.line(P(620, 178), P(576, 224), stroke: st(rgb("#c8d0d8"), 7pt))
  draw.line(P(620, 178), P(576, 224), stroke: st(rgb("#f0f4f8"), 4pt))
  draw.line(P(568, 230), P(576, 224), stroke: st(rgb("#8a8a8a"), 2pt))
  // 注射器活塞
  draw.line(P(620, 178), P(634, 164), stroke: st(rgb("#7a8a9a"), 5pt))
  draw.line(P(628, 166), P(640, 178), stroke: st(rgb("#7a8a9a"), 3pt))
  txt(512, 158, [注射], size: 8pt)
  txt(518, 172, [培养所得的因子], size: 8pt)
  // 向下箭头：注射 → 发病小鼠
  draw.line(P(552, 294), P(552, 316), stroke: st(ink, 2pt), mark: (end: "triangle", fill: ink, scale: 1.6))
  mouse-icon(552, 350, sick: true, s: 0.78)
  // 箭头：发病小鼠 → 重新分离的培养皿
  garr((608, 344), (636, 344))
  petridish(678, 344, r: 46, streaks: true)
  txt(628, 404, [致病因子], size: 8pt)
  txt(644, 418, [存在], size: 8pt)

  // ================= 底部四个说明框 =================
  numbox(20, 456, 174, 1, [可疑病原体必须不存在于], [所有健康生物，但存在], [于所有患病生物。])
  numbox(203, 456, 174, 2, [必须从患病生物中分离], [病原体，并在纯培养], [物中获得生长。])
  numbox(386, 456, 174, 3, [培养所得的病原体接种], [健康易感生物后，必须], [引起相同的疾病。])
  numbox(569, 456, 174, 4, [必须从接种后患病的], [生物中重新分离出], [相同的病原体。])
})
