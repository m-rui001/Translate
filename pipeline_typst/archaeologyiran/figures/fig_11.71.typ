// =====================================================================
// 图 11.71 —— 苏萨，Ville Royale II，墓 693（公元前 7 世纪）
// 原图：figures/fig_11.71.jpg（512×757）
// 说明：四格图版：
//   左上：砖券墓室等距复原图 + 平面图（Plan；标 C.M./E.M./D.M./F.M.、
//         编号 40.1–40.15、Fossé central），带指北针。
//   右上：墓室平面（T 形墓室 + 中央圆坑）、人骨与随葬品分布、40.1–40.33
//         编号、40.4 / 40.5 / 40.14 等骨器/铜器侧视图、40.12/40.13/40.15
//         小件图、珠饰图例（Beads 38.1–24 等各材质编号）。
//   左下：墓室平面 + 周围器物（陶瓶、陶罐）线图与引线，标 40.12–40.15。
//   右下：墓室平面 + 陶罐与大型圆腹罐，侧视图与指北针。
// 线图为手绘近似，平面轮廓与文字位置按原图布置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 512
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.6pt, lang: "zh", region: "cn")

#let ink = rgb("#191919")
#let wallg = rgb("#7d7d7d")
#let faint = rgb("#999999")
#let grayf = rgb("#b5b5b5")

// ---------- T 形墓室平面：外框粗灰墙 + 内部白地 ----------
// 中心 (cx, cy) 为墓室上缘中点；w 为宽，h 为长；shaft 为下伸竖井比例
#let tomb(cx, cy, w, h, shaft: 0.22, sw: 0.42, wall: 3.2pt, label: none) = {
  let hw = w / 2
  let hs = hw * sw
  let yb = cy + h
  let ys = yb + h * shaft
  // 外轮廓（T 形）
  let out = (
    (cx - hw, cy), (cx + hw, cy), (cx + hw, yb),
    (cx + hs, yb), (cx + hs, ys), (cx - hs, ys), (cx - hs, yb), (cx - hw, yb),
  )
  // 灰墙带：先画粗灰轮廓，再画白色内部（内缩 = 墙厚约 4px）
  draw.line(..out.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: wallg, thickness: wall))
  // 内白底（略内缩，覆盖灰墙内侧边缘，保留灰墙厚度）
  let t = 4.0
  let inn = (
    (cx - hw + t, cy + t), (cx + hw - t, cy + t), (cx + hw - t, yb - t),
    (cx + hs - t, yb - t), (cx + hs - t, ys - t), (cx - hs + t, ys - t), (cx - hs + t, yb - t), (cx - hw + t, yb - t),
  )
  draw.line(..inn.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: wallg, thickness: 0.6pt))
  // 中央圆坑
  draw.circle(P(cx, yb + h * shaft * 0.45), radius: hs * 0.62 * u, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(cx, yb + h * shaft * 0.45), radius: hs * 0.30 * u, fill: white, stroke: (paint: ink, thickness: 0.4pt))
  // 人骨（简笔骨架：头骨、脊柱、肋骨、四肢）
  let bx = cx - w * 0.06
  let by = cy + h * 0.16
  draw.circle(P(bx, by), radius: w * 0.028 * u, fill: rgb("#f2f2f2"), stroke: (paint: ink, thickness: 0.5pt))
  // 脊柱
  draw.line(P(bx - w * 0.02, by + w * 0.03), P(bx + w * 0.05, by + h * 0.34), stroke: (paint: ink, thickness: 0.6pt))
  // 肋骨（多条短斜线）
  for k in range(8) {
    let t0 = 0.06 + k * 0.035
    let sx = bx - w * 0.02 + w * 0.07 * t0 + w * 0.02
    let sy = by + w * 0.03 + h * 0.34 * t0
    draw.line(P(sx, sy), P(sx - w * 0.11, sy + h * 0.045), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(sx, sy), P(sx + w * 0.07, sy + h * 0.04), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 手臂骨
  draw.line(P(bx + w * 0.01, by + h * 0.06), P(bx - w * 0.13, by + h * 0.22), P(bx - w * 0.16, by + h * 0.34), stroke: (paint: ink, thickness: 0.55pt))
  draw.line(P(bx + w * 0.02, by + h * 0.07), P(bx + w * 0.14, by + h * 0.20), P(bx + w * 0.22, by + h * 0.24), stroke: (paint: ink, thickness: 0.55pt))
  // 腿骨
  draw.line(P(bx + w * 0.04, by + h * 0.36), P(bx - w * 0.05, by + h * 0.62), P(bx - w * 0.06, by + h * 0.86), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(bx + w * 0.05, by + h * 0.37), P(bx + w * 0.08, by + h * 0.62), P(bx + w * 0.07, by + h * 0.86), stroke: (paint: ink, thickness: 0.6pt))
  // 骨盆
  draw.line(P(bx - w * 0.03, by + h * 0.36), P(bx + w * 0.06, by + h * 0.38), stroke: (paint: ink, thickness: 1.2pt))
  // 周围散落的小珠/饰件（小圆圈）
  for k in range(26) {
    let h1 = calc.sin(k * 12.9898 + 3.7) * 43758.5453
    let h2 = calc.sin(k * 4.1414 + 11.3) * 23421.631
    let px = cx - hw + 10 + (h1 - calc.floor(h1)) * (w - 20)
    let py = cy + 8 + (h2 - calc.floor(h2)) * (h - 16)
    draw.circle(P(px, py), radius: 1.5 * u, fill: white, stroke: (paint: ink, thickness: 0.35pt))
  }
}

// 指北针（圆 + 箭头 + N）
#let compass(cx, cy, r: 10, label: "N") = {
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(cx - r * 0.5, cy + r * 0.4), P(cx + r * 0.5, cy - r * 0.4), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(cx + r * 0.5, cy - r * 0.4), P(cx + r * 0.15, cy - r * 0.35), P(cx + r * 0.3, cy - r * 0.05), close: true, fill: ink, stroke: none)
  draw.content(P(cx + r * 0.2, cy - r * 1.5), text(size: 5.2pt)[#label], anchor: "center")
}

// 素描陶瓶（细长瓶，一侧黑壁）
#let bottle(cx, ytop, w, h, dark-side: true, neck: 0.42, round: false) = {
  let hw = w / 2
  let yn = ytop + h * neck
  let yb = ytop + h
  // 口
  draw.line(P(cx - hw * 0.35, ytop), P(cx + hw * 0.35, ytop), stroke: (paint: ink, thickness: 0.8pt))
  // 颈
  draw.line(P(cx - hw * 0.35, ytop), P(cx - hw * 0.3, yn), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(cx + hw * 0.35, ytop), P(cx + hw * 0.3, yn), stroke: (paint: ink, thickness: if dark-side { 2.2pt } else { 0.5pt }))
  // 腹
  if round {
    draw.circle(P(cx, yn + h * 0.42), radius: hw * u, fill: white, stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx + hw * 0.96, yn + h * 0.25), P(cx + hw, yn + h * 0.5), P(cx + hw * 0.7, yn + h * 0.8), stroke: (paint: ink, thickness: 2.4pt))
  } else {
    draw.line(P(cx - hw * 0.3, yn), P(cx - hw, yn + h * 0.12), P(cx - hw, yb - h * 0.14), P(cx - hw * 0.4, yb), stroke: (paint: ink, thickness: 0.5pt))
    draw.line(P(cx + hw * 0.3, yn), P(cx + hw, yn + h * 0.12), P(cx + hw, yb - h * 0.14), P(cx + hw * 0.4, yb), stroke: (paint: ink, thickness: if dark-side { 2.4pt } else { 0.5pt }))
    draw.line(P(cx - hw * 0.4, yb), P(cx + hw * 0.4, yb), stroke: (paint: ink, thickness: 0.7pt))
  }
}

// 小陶罐
#let jar(cx, ytop, w, h, fill: white) = {
  let hw = w / 2
  let yb = ytop + h
  draw.line(P(cx - hw * 0.4, ytop), P(cx - hw, ytop + h * 0.28), P(cx - hw * 0.9, ytop + h * 0.7), P(cx - hw * 0.45, yb), P(cx + hw * 0.45, yb), P(cx + hw * 0.9, ytop + h * 0.7), P(cx + hw, ytop + h * 0.28), P(cx + hw * 0.4, ytop), close: true, fill: fill, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(cx - hw * 0.45, ytop), P(cx + hw * 0.45, ytop), stroke: (paint: ink, thickness: 1.0pt))
}

// 细长骨针/铜针侧视图
#let longpin(cx, ytop, h, w: 5, label: none, label-x: 0, label-y: 0) = {
  let yb = ytop + h
  draw.line(P(cx - w / 2, ytop), P(cx - w / 2, yb), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(cx + w / 2, ytop), P(cx + w / 2, yb), stroke: (paint: ink, thickness: 0.6pt))
  for k in range(int(h / 16)) {
    draw.line(P(cx - w / 2, ytop + 10 + k * 16), P(cx + w / 2, ytop + 10 + k * 16), stroke: (paint: ink, thickness: 1.0pt))
  }
  // 两端装饰头
  draw.line(P(cx - w, ytop), P(cx + w, ytop), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(cx - w * 0.7, yb), P(cx + w * 0.7, yb), stroke: (paint: ink, thickness: 1.6pt))
  if label != none {
    draw.content(P(cx + label-x, ytop + label-y), text(size: 4.6pt)[#label], anchor: "center")
  }
}

// 分格边框
#let frame(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.rect(P(x0 + 3, y0 + 3), P(x1 - 3, y1 - 3), fill: none, stroke: (paint: ink, thickness: 0.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四格边框
  frame(4, 4, 252, 372)
  frame(256, 4, 508, 372)
  frame(4, 376, 252, 752)
  frame(256, 376, 508, 752)

  // =================================================================
  // 左上：等距复原图 + 平面图
  // =================================================================
  // 等距墓室示意：外围土块（左/后/右三面灰阶）+ 台阶状砖券墓室
  // 外部土方块（顶面）
  draw.line(P(56, 52), P(160, 12), P(244, 54), P(140, 100), close: true, fill: rgb("#f2f2f2"), stroke: (paint: ink, thickness: 0.5pt))
  // 左侧土层（灰）
  draw.line(P(14, 100), P(56, 62), P(56, 160), P(14, 200), close: true, fill: rgb("#cccccc"), stroke: (paint: ink, thickness: 0.5pt))
  // 后层（斜线填充）
  for k in range(15) {
    draw.line(P(60 + k * 5, 68 + k * 1.2), P(60 + k * 5, 150 + k * 1.2), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 右层（深灰）
  draw.line(P(196, 64), P(244, 86), P(248, 186), P(198, 232), close: true, fill: rgb("#8f8f8f"), stroke: (paint: ink, thickness: 0.5pt))
  // 墓室砖券（拱形洞室 + 台阶状座）
  draw.line(P(82, 140), P(120, 86), P(150, 82), P(196, 104), P(196, 190), P(150, 222), P(96, 196), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // 拱形内壁砖缝
  for k in range(6) {
    let a = 0.3 + k * 0.38
    draw.line(P(120 + 12 * calc.cos(a), 140 - 20 * calc.sin(a)), P(160 + 14 * calc.cos(a), 190 - 36 * calc.sin(a)), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 台阶（座砖）
  for k in range(5) {
    draw.line(P(96 + k * 12, 196 - k * 8), P(150 + k * 6, 228 - k * 8), P(150 + k * 6, 238 - k * 8), P(96 + k * 12, 206 - k * 8), close: true, fill: if calc.rem(k, 2) == 0 { rgb("#d8d8d8") } else { white }, stroke: (paint: ink, thickness: 0.4pt))
  }
  // 底部深色基座
  draw.line(P(108, 220), P(180, 250), P(214, 232), P(144, 204), close: true, fill: rgb("#555555"), stroke: (paint: ink, thickness: 0.5pt))
  // 前方散落砖块
  draw.line(P(52, 208), P(88, 190), P(110, 204), P(76, 224), close: true, fill: rgb("#e2e2e2"), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(86, 226), P(124, 208), P(146, 222), P(110, 240), close: true, fill: rgb("#e2e2e2"), stroke: (paint: ink, thickness: 0.4pt))

  // 平面图（左上格下部）
  draw.content(P(22, 248), text(size: 4.8pt)[N], anchor: "center")
  compass(20, 262, r: 7)
  // 平面：外围灰色土块
  draw.rect(P(38, 260), P(206, 356), fill: rgb("#dcdcdc"), stroke: (paint: ink, thickness: 0.4pt))
  // 墓室砖墙带（上下两列灰块）
  for k in range(10) {
    draw.rect(P(66 + k * 11, 262), P(76 + k * 11, 282), fill: wallg, stroke: (paint: ink, thickness: 0.35pt))
    draw.rect(P(66 + k * 11, 322), P(76 + k * 11, 342), fill: wallg, stroke: (paint: ink, thickness: 0.35pt))
  }
  // 左侧竖井砖墙
  for k in range(4) {
    draw.rect(P(74, 282 + k * 10), P(92, 291 + k * 10), fill: wallg, stroke: (paint: ink, thickness: 0.35pt))
  }
  // 内部隔墙（三横一竖）
  draw.line(P(96, 296), P(170, 296), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(96, 310), P(170, 310), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(130, 282), P(130, 322), stroke: (paint: ink, thickness: 0.8pt))
  // 左侧通道
  draw.line(P(38, 296), P(74, 296), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(38, 310), P(74, 310), stroke: (paint: ink, thickness: 0.6pt))
  // 标号
  let nums = (
    ("40.1", 58, 282), ("40.2", 100, 302), ("40.3", 138, 302), ("40.4", 100, 318),
    ("40.5", 72, 294), ("40.6", 120, 288), ("40.7", 138, 288), ("40.8", 110, 314),
    ("40.9", 146, 314), ("40.10", 88, 276), ("40.11", 158, 282), ("40.12", 120, 276),
    ("40.13", 168, 304), ("40.14", 130, 338), ("40.15", 160, 316),
  )
  for (s, nx, ny) in nums {
    draw.content(P(nx, ny), text(size: 3.0pt)[#s], anchor: "center")
  }
  // 剖切字母
  draw.content(P(112, 252), text(size: 4.2pt)[C.M.], anchor: "center")
  draw.content(P(164, 252), text(size: 4.2pt)[E.M.], anchor: "center")
  draw.content(P(62, 350), text(size: 4.2pt)[D.M.], anchor: "center")
  draw.content(P(146, 350), text(size: 4.2pt)[F.M.], anchor: "center")
  draw.line(P(112, 256), P(112, 262), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(164, 256), P(164, 262), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(62, 344), P(62, 352), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(146, 344), P(146, 352), stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(84, 356), text(size: 4.6pt)[平面图], anchor: "center")
  // 剖面线 A–A
  draw.line(P(38, 312), P(20, 312), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(16, 314), text(size: 4.2pt)[A], anchor: "center")

  // =================================================================
  // 右上：墓室平面 + 随葬品 + 小件图
  // =================================================================
  tomb(344, 42, 96, 176, shaft: 0.30, sw: 0.40, wall: 3.4pt)
  // 编号 40.1–40.33（散布在墓室内）
  let nums2 = (
    "40.1", "40.2", "40.3", "40.4", "40.5", "40.6", "40.7", "40.8", "40.9", "40.10",
    "40.11", "40.12", "40.13", "40.14", "40.15", "40.16", "40.17", "40.18", "40.19", "40.20",
    "40.21", "40.22", "40.23", "40.24", "40.25", "40.26", "40.27", "40.28", "40.29", "40.30", "40.31", "40.32", "40.33",
  )
  for (k, s) in nums2.enumerate() {
    let h1 = calc.sin(k * 12.9898 + 5.1) * 43758.5453
    let h2 = calc.sin(k * 4.1414 + 9.7) * 23421.631
    let px = 302 + (h1 - calc.floor(h1)) * 84
    let py = 52 + (h2 - calc.floor(h2)) * 145
    draw.content(P(px, py), text(size: 3.0pt)[#s], anchor: "center")
  }
  // 左侧：40.4、40.5 骨器/铜器侧视图
  for k in range(4) {
    longpin(272, 62 + k * 16, 40, w: 3.4)
  }
  draw.content(P(266, 68), text(size: 4.0pt)[40.4], anchor: "east")
  for k in range(2) {
    longpin(272, 168 + k * 22, 48, w: 3.4)
  }
  draw.content(P(266, 180), text(size: 4.0pt)[40.5], anchor: "east")
  // 右侧：40.14 骨针 + N 罗盘
  longpin(486, 126, 92, w: 5)
  draw.content(P(496, 196), text(size: 4.0pt)[40.14], anchor: "center")
  compass(462, 104, r: 8)
  // 右上角：40.1 小件与纹饰片
  draw.line(P(470, 20), P(478, 16), P(482, 34), P(472, 38), close: true, fill: rgb("#d0d0d0"), stroke: (paint: ink, thickness: 0.5pt))
  draw.rect(P(484, 16), P(506, 34), fill: rgb("#c9c9c9"), stroke: (paint: ink, thickness: 0.5pt))
  draw.content(P(496, 40), text(size: 4.0pt)[40.1], anchor: "center")
  // 中左小框：40.12、40.13、40.15
  draw.rect(P(262, 228), P(326, 314), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  jar(278, 240, 18, 20, fill: rgb("#555555"))
  draw.content(P(278, 272), text(size: 3.8pt)[40.12], anchor: "center")
  jar(302, 236, 20, 24, fill: rgb("#666666"))
  draw.content(P(302, 272), text(size: 3.8pt)[40.13], anchor: "center")
  longpin(292, 276, 34, w: 4)
  draw.content(P(300, 322), text(size: 3.8pt)[40.15], anchor: "center")
  // 右侧竖长小框：串珠与饰件分布（简化点列）
  draw.rect(P(420, 206), P(466, 328), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  for k in range(18) {
    draw.circle(P(438 + 8 * calc.sin(k * 1.7), 214 + k * 6), radius: 2.0 * u, fill: white, stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(462, 334), text(size: 3.6pt)[壕沟], anchor: "center")
  draw.content(P(462, 340), text(size: 3.6pt)[中], anchor: "center")
  // 珠饰图例框（下方）
  draw.rect(P(330, 322), P(422, 354), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  let bead-leg = (
    ("珠 38.1–24", 330),
    ("红玉髓 1, 3–9, 11–13, 19, 25–34", 337),
    ("青金石 2, 10", 344),
    ("Agate 18", 350),
    ("Obs. 20", 356),
  )
  for (s, yy) in bead-leg {
    draw.content(P(334, yy), text(size: 3.4pt)[#s], anchor: "west")
  }
  // 珠饰小框（右侧 40.6–11）
  draw.rect(P(432, 322), P(470, 360), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  for j in range(3) {
    for i in range(2) {
      draw.circle(P(441 + i * 16, 330 + j * 11), radius: 3.4 * u, fill: grayf, stroke: (paint: ink, thickness: 0.4pt))
    }
  }
  draw.content(P(451, 364), text(size: 3.6pt)[40.6–11], anchor: "center")
  // Fossé central 斜墙块
  draw.line(P(388, 314), P(420, 314), P(420, 336), P(404, 336), P(404, 326), P(388, 326), close: true, fill: rgb("#999999"), stroke: (paint: ink, thickness: 0.5pt))

  // =================================================================
  // 左下：墓室平面 + 周围陶器与引线
  // =================================================================
  tomb(112, 476, 88, 158, shaft: 0.30, sw: 0.40, wall: 3.2pt)
  compass(190, 520, r: 8)
  // 上方一排细长瓶（外置器物）
  bottle(78, 396, 14, 62)
  bottle(98, 400, 14, 58)
  bottle(120, 402, 14, 56)
  bottle(142, 404, 14, 52)
  bottle(164, 396, 16, 64)
  // 左上圆腹小罐
  jar(86, 428, 18, 22, fill: rgb("#777777"))
  // 下方一排瓶
  bottle(72, 700, 16, 46)
  bottle(92, 700, 16, 46)
  bottle(112, 702, 16, 44)
  bottle(132, 700, 16, 46)
  bottle(152, 700, 16, 46)
  // 左下三只小罐
  jar(22, 646, 16, 20, fill: rgb("#666666"))
  jar(46, 668, 20, 26, fill: rgb("#777777"))
  jar(78, 684, 20, 26, fill: rgb("#666666"))
  // 右下竖长小框（Fossé central 器物）
  draw.rect(P(168, 584), P(204, 714), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  for k in range(7) {
    jar(186, 592 + k * 16, 12, 12, fill: white)
  }
  draw.content(P(186, 722), text(size: 3.6pt)[壕沟], anchor: "center")
  draw.content(P(186, 728), text(size: 3.6pt)[中], anchor: "center")
  // 右侧一列罐（带引线）
  for (i, cy) in (604, 628, 652, 680).enumerate() {
    jar(222, cy, 20, 24, fill: rgb("#555555"))
    draw.line(P(196, cy + 10), P(212, cy + 10), stroke: (paint: ink, thickness: 0.35pt))
  }
  // 内部编号
  for (s, nx, ny) in (("40.12", 100, 500), ("40.13", 136, 508), ("40.14", 90, 536), ("40.15", 142, 528), ("40.16", 118, 554), ("40.17", 88, 584), ("40.18", 136, 592)) {
    draw.content(P(nx, ny), text(size: 3.4pt)[#s], anchor: "center")
  }

  // =================================================================
  // 右下：墓室平面 + 陶罐与大型圆腹罐
  // =================================================================
  tomb(368, 422, 96, 156, shaft: 0.30, sw: 0.40, wall: 3.2pt)
  compass(452, 530, r: 8)
  // 顶部侧视残片（带引线）
  draw.line(P(270, 404), P(290, 392), P(300, 404), P(284, 416), close: true, fill: rgb("#555555"), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(310, 400), P(344, 396), P(350, 410), P(318, 414), close: true, fill: rgb("#d8d8d8"), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(388, 398), P(410, 404), stroke: (paint: ink, thickness: 0.5pt))
  // 右侧侧视器物（陶片/口沿）
  draw.line(P(450, 470), P(492, 466), P(494, 478), P(452, 482), close: true, fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(454, 498), P(494, 494), P(494, 506), P(454, 510), close: true, fill: rgb("#e0e0e0"), stroke: (paint: ink, thickness: 0.4pt))
  // 右下竖长框
  draw.rect(P(430, 570), P(466, 690), fill: white, stroke: (paint: ink, thickness: 0.6pt))
  for k in range(6) {
    jar(448, 578 + k * 16, 12, 12, fill: white)
  }
  draw.content(P(448, 698), text(size: 3.6pt)[壕沟], anchor: "center")
  draw.content(P(448, 704), text(size: 3.6pt)[中], anchor: "center")
  // 右侧深色小罐
  jar(486, 590, 22, 24, fill: rgb("#555555"))
  // 底部两只罐 + 大圆腹罐
  jar(322, 664, 24, 30, fill: rgb("#666666"))
  jar(366, 660, 24, 32, fill: rgb("#555555"))
  // 大圆腹罐
  draw.line(P(322, 696), P(314, 706), P(312, 720), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(378, 696), P(388, 706), P(390, 720), stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(350, 718), radius: 36 * u, fill: rgb("#c9c9c9"), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(334, 696), P(366, 696), stroke: (paint: ink, thickness: 2.0pt))
})
