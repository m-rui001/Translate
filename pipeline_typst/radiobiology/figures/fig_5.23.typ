// =====================================================================
// 图 5.23 —— 放疗联合免疫应答清除转移灶的临床过程示意
// 原图：fig_5.23.png（1248×1086 px）
// 纯 CeTZ 手绘：左上肿瘤微环境放大圆（血管、肿瘤抗原、新抗原、
// 危险信号、细胞死亡）；右上抗肿瘤免疫应答圆（T 细胞、IFNγ/TNFα、
// 癌细胞死亡）；中间放射治疗标识与头皮肤转移灶；下方三位患者
// （左臂溃疡性黑色素瘤→头肺转移→治愈）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 1086
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 不规则肿瘤团块
#let tumor-blob(cx, cy, r, fill, stroke: none) = {
  let pts = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    let rr = r * (1 + 0.14 * calc.sin(5 * a + 23deg) + 0.08 * calc.cos(9 * a))
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// Y 形抗体/抗原小图标
#let y-icon(cx, cy, s, color) = {
  draw.line(P(cx, cy), P(cx, cy - 2 * s), stroke: (paint: color, thickness: 1.8pt))
  draw.line(P(cx, cy - 2 * s), P(cx - s, cy - 3 * s), stroke: (paint: color, thickness: 1.8pt))
  draw.line(P(cx, cy - 2 * s), P(cx + s, cy - 3 * s), stroke: (paint: color, thickness: 1.8pt))
}

// 简化人体（头、颈、肩、胸廓、肺、气管）
#let human(cx, top, lesion: false, lungmets: false, headmet: false, leftarm: false) = {
  // 肩与躯干
  let torso = (
    P(cx - 20, top + 48), P(cx - 82, top + 76), P(cx - 118, top + 130), P(cx - 126, top + 250),
    P(cx - 112, top + 400), P(cx - 96, top + 430), P(cx + 96, top + 430), P(cx + 112, top + 400),
    P(cx + 126, top + 250), P(cx + 118, top + 130), P(cx + 82, top + 76), P(cx + 20, top + 48),
  )
  draw.line(..torso, close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#b8b8b8"), thickness: 1.4pt))
  // 颈
  draw.rect(P(cx - 20, top + 28), P(cx + 20, top + 62), fill: rgb("#eeeeee"), stroke: rgb("#b8b8b8"))
  // 头
  draw.circle(P(cx, top - 12), radius: 46 * u, fill: rgb("#eeeeee"), stroke: rgb("#b8b8b8"))
  // 耳
  draw.circle(P(cx - 44, top - 8), radius: 9 * u, fill: rgb("#e2e2e2"), stroke: rgb("#b8b8b8"))
  // 鼻/面部轮廓
  draw.line(P(cx - 8, top - 34), P(cx - 12, top - 8), P(cx - 2, top - 2), stroke: (paint: rgb("#c07a80"), thickness: 2pt))
  // 耳鬓（蓝紫）
  draw.line(P(cx - 38, top - 28), P(cx - 36, top + 10), stroke: (paint: rgb("#8b7aa8"), thickness: 6pt))
  // 肺（左右两叶）
  let lung(cxl) = {
    let pts = ()
    for i in range(40) {
      let a = i / 40 * 360deg
      let rx = 40
      let ry = 66
      pts.push(P(cxl + rx * calc.cos(a), top + 228 + ry * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#d98a8a"), stroke: rgb("#b86a6a"))
  }
  lung(cx - 48)
  lung(cx + 48)
  // 气管与支气管
  draw.line(P(cx, top + 64), P(cx, top + 196), stroke: (paint: rgb("#4a6a9a"), thickness: 9pt))
  for k in range(8) {
    draw.line(P(cx - 5, top + 76 + k * 15), P(cx + 5, top + 76 + k * 15), stroke: (paint: rgb("#7a9ac0"), thickness: 2pt))
  }
  draw.line(P(cx, top + 196), P(cx - 44, top + 214), stroke: (paint: rgb("#4a6a9a"), thickness: 5pt))
  draw.line(P(cx, top + 196), P(cx + 44, top + 214), stroke: (paint: rgb("#4a6a9a"), thickness: 5pt))
  draw.line(P(cx - 44, top + 214), P(cx - 48, top + 270), stroke: (paint: rgb("#4a6a9a"), thickness: 3pt))
  draw.line(P(cx + 44, top + 214), P(cx + 48, top + 270), stroke: (paint: rgb("#4a6a9a"), thickness: 3pt))
  // 口腔/咽（粉）
  draw.rect(P(cx - 22, top + 14), P(cx + 10, top + 36), fill: rgb("#e8a0a8"), stroke: none, radius: 4pt)
  // 病灶
  if lesion {
    tumor-blob(cx - 128, top + 266, 24, rgb("#8a3a2a"), stroke: rgb("#5e2418"))
  }
  if leftarm {
    // 左臂（画面左侧）
    draw.line(P(cx - 116, top + 150), P(cx - 148, top + 260), P(cx - 140, top + 420), stroke: (paint: rgb("#e2e2e2"), thickness: 28pt))
    // 手术刀
    draw.line(P(cx - 170, top + 180), P(cx - 104, top + 196), stroke: (paint: rgb("#b8c0c8"), thickness: 8pt))
    draw.line(P(cx - 170, top + 180), P(cx - 150, top + 176), stroke: (paint: rgb("#8a9098"), thickness: 6pt))
  }
  if lungmets {
    for (dx, dy, r) in ((30, 188, 9), (60, 214, 10), (-34, 206, 8), (52, 258, 8), (-52, 250, 7), (28, 268, 8)) {
      draw.circle(P(cx + dx, top + dy), radius: r * u, fill: rgb("#7a8a9a"), stroke: rgb("#4a5a6a"))
    }
  }
  if headmet {
    // 头皮转移灶
    draw.circle(P(cx + 10, top - 32), radius: 16 * u, fill: rgb("#a86a3a"), stroke: rgb("#6a3a1a"))
    draw.circle(P(cx + 10, top - 32), radius: 7 * u, fill: rgb("#5e3010"), stroke: none)
    // 虚线定位圈
    let pts = ()
    for i in range(24) {
      let a = i / 24 * 360deg
      pts.push(P(cx + 10 + 28 * calc.cos(a), top - 30 + 28 * calc.sin(a)))
    }
    for i in range(0, 24, step: 2) {
      draw.line(pts.at(i), pts.at(calc.rem(i + 1, 24)), stroke: (paint: rgb("#7a7a7a"), thickness: 1pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：肿瘤微环境放大圆 =================
  draw.circle(P(315, 228), radius: 218 * u, fill: rgb("#fbf6ee"), stroke: (paint: rgb("#3a5a9a"), thickness: 3pt))
  // 内部：血管（左侧竖直红色）
  draw.rect(P(128, 52), P(162, 420), fill: rgb("#e88a8a"), stroke: rgb("#c95a5a"), radius: 8pt)
  for j in range(6) {
    draw.line(P(136, 80 + j * 55), P(154, 84 + j * 55), stroke: (paint: rgb("#c95a5a"), thickness: 2pt))
    draw.circle(P(145, 72 + j * 55), radius: 3 * u, fill: rgb("#f0c070"), stroke: none)
  }
  // 毛细血管分支
  draw.line(P(162, 120), P(220, 150), P(280, 140), P(330, 120), stroke: (paint: rgb("#e88a8a"), thickness: 5pt))
  draw.line(P(162, 230), P(230, 260), P(300, 290), P(350, 320), stroke: (paint: rgb("#e88a8a"), thickness: 5pt))
  draw.line(P(162, 330), P(220, 350), P(270, 340), stroke: (paint: rgb("#e88a8a"), thickness: 4pt))
  // 肿瘤团块（浅灰）
  tumor-blob(335, 230, 112, rgb("#e2ded6"), stroke: rgb("#b8b2a6"))
  // 内部细胞/血管团
  tumor-blob(300, 230, 50, rgb("#c98a8a"), stroke: rgb("#a86a6a"))
  for k in range(9) {
    let a = k * 40deg
    draw.circle(P(300 + 34 * calc.cos(a), 230 + 34 * calc.sin(a)), radius: 9 * u, fill: rgb("#e8b0b0"), stroke: none)
  }
  // 抗原（红色 Y 形）与危险信号小点
  for (x, y) in ((360, 120), (410, 160), (440, 230), (420, 285), (355, 300)) {
    y-icon(x, y, 12, rgb("#c94a4a"))
  }
  // 危险信号黄点
  for (x, y) in ((272, 282), (290, 300), (312, 292), (308, 316), (330, 300), (280, 320)) {
    draw.circle(P(x, y), radius: 6 * u, fill: rgb("#e8b84a"), stroke: rgb("#b88a2a"))
  }
  // 标注
  T(310, 150, [肿瘤抗原], size: 10.5pt, weight: "bold")
  T(250, 290, [细胞死亡], size: 10pt, weight: "bold")
  T(456, 246, [肿瘤], size: 10pt, weight: "bold")
  T(462, 278, [新抗原], size: 10pt, weight: "bold")
  T(352, 340, [危险], size: 10pt, weight: "bold")
  T(352, 372, [信号], size: 10pt, weight: "bold")
  // 放大投影带（指向下方头部）
  draw.line(P(420, 400), P(585, 492), P(665, 610), close: true, fill: rgb("#f6e7d2"), stroke: (paint: rgb("#d6c2a6"), thickness: 1pt))

  // 虚线弧：放大圆 → 免疫应答圆
  let arcpts = ()
  for i in range(37) {
    let t = i / 36
    let x = 500 + t * 460
    let y = 150 + 30 * calc.sin(t * 180deg) + t * 40
    arcpts.push((x, y))
  }
  for i in range(0, 36, step: 2) {
    let (x1, y1) = arcpts.at(i)
    let (x2, y2) = arcpts.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#555555"), thickness: 1.4pt))
  }
  T(1010, 164, [抗肿瘤免疫], size: 10pt, weight: "bold")
  T(1010, 194, [应答], size: 10pt, weight: "bold")
  // 曲线箭头指向免疫圆
  draw.line(P(950, 214), P(986, 236), stroke: (paint: rgb("#555555"), thickness: 1.4pt))
  draw.line(P(986, 236), P(974, 230), stroke: 1.4pt)
  draw.line(P(986, 236), P(980, 222), stroke: 1.4pt)

  // ================= 右上：免疫应答圆 =================
  draw.circle(P(1015, 328), radius: 128 * u, fill: rgb("#fbfbf6"), stroke: (paint: rgb("#555555"), thickness: 2pt))
  // 外围虚线圆（另一层）
  for k in range(48) {
    let a1 = k * 7.5deg
    let a2 = a1 + 4deg
    draw.line(P(1015 + 132 * calc.cos(a1), 328 + 132 * calc.sin(a1)), P(1015 + 132 * calc.cos(a2), 328 + 132 * calc.sin(a2)), stroke: (paint: rgb("#777777"), thickness: 1pt))
  }
  // T 细胞（绿色）
  draw.circle(P(962, 330), radius: 42 * u, fill: rgb("#8ec98e"), stroke: rgb("#3a8a3a"))
  draw.circle(P(962, 330), radius: 20 * u, fill: rgb("#4a8a4a"), stroke: none)
  // 癌细胞（灰色锯齿）
  tumor-blob(1082, 322, 44, rgb("#d8d8d8"), stroke: rgb("#a8a8a8"))
  for k in range(6) {
    let a = k * 60deg
    draw.circle(P(1082 + 22 * calc.cos(a), 322 + 22 * calc.sin(a)), radius: 8 * u, fill: rgb("#bdbdbd"), stroke: none)
  }
  draw.circle(P(1078, 320), radius: 10 * u, fill: rgb("#8a8a8a"), stroke: none)
  // 细胞因子小球
  for (x, y, c) in ((1012, 300, "#4a8ad0"), (1020, 316, "#4a8ad0"), (1028, 330, "#4a8ad0"), (1010, 336, "#8a5aa0"), (1018, 350, "#8a5aa0"), (1004, 318, "#e08a4a")) {
    draw.circle(P(x, y), radius: 4 * u, fill: rgb(c), stroke: none)
  }
  // 结合受体/抗体小棒
  draw.line(P(1002, 326), P(1044, 322), stroke: (paint: rgb("#4a6a9a"), thickness: 3pt))
  draw.rect(P(1034, 314), P(1050, 330), fill: rgb("#c94a4a"), stroke: none, radius: 2pt)
  // 弧形细胞因子箭头
  draw.arc(P(1012, 272), start: 200deg, stop: 340deg, radius: 36 * u, stroke: (paint: rgb("#555555"), thickness: 1.4pt))
  T(948, 424, [效应 T 细胞], size: 10pt, weight: "bold")
  T(1040, 352, [IFNγ], size: 10pt, weight: "bold")
  T(1040, 382, [TNFα], size: 10pt, weight: "bold")
  T(1160, 380, [癌细胞], size: 10pt, fill: rgb("#a03a3a"), weight: "bold")
  T(1160, 410, [死亡], size: 10pt, fill: rgb("#a03a3a"), weight: "bold")

  // ================= 中部：放疗标识与头皮肤转移 =================
  T(720, 310, [放疗 3 Gy], size: 10pt, weight: "bold")
  T(720, 342, [共 10 次], size: 10pt, weight: "bold")
  draw.circle(P(720, 392), radius: 30 * u, fill: rgb("#f2d64b"), stroke: (paint: black, thickness: 2pt))
  for k in range(3) {
    let a0 = (-90 + k * 120 - 28) * 1deg
    let a1 = (-90 + k * 120 + 28) * 1deg
    let pts = (P(720, 392), P(720 + 22 * calc.cos(a0), 392 + 22 * calc.sin(a0)))
    for j in range(1, 7) {
      let a = a0 + (a1 - a0) * j / 6
      pts.push(P(720 + 22 * calc.cos(a), 392 + 22 * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: black, stroke: none)
  }
  draw.circle(P(720, 392), radius: 6 * u, fill: black, stroke: none)
  // 橙色闪电（向下）
  draw.line(P(716, 440), P(686, 502), P(712, 502), P(676, 570), P(724, 492), P(698, 492), close: true, fill: rgb("#f08a2a"), stroke: rgb("#c9681a"))
  T(590, 504, [头部皮肤], size: 10pt, weight: "bold")
  T(590, 532, [转移灶], size: 10pt, weight: "bold")

  // ================= 下方：三位患者 =================
  human(178, 660, leftarm: true, lesion: true)
  T(178, 1008, [左臂溃疡性恶性], size: 10pt)
  T(178, 1040, [黑色素瘤患者], size: 10pt)
  // 左臂病灶标注与手术刀
  T(362, 836, [溃疡性], size: 10pt, weight: "bold")
  T(362, 868, [恶性], size: 10pt, weight: "bold")
  T(362, 900, [黑色素瘤], size: 10pt, weight: "bold")
  draw.line(P(290, 860), P(310, 866), stroke: 1pt)

  human(620, 660, headmet: true, lungmets: true)
  T(620, 1008, [12 个月后肿瘤转移至], size: 10pt)
  T(620, 1040, [头部和肺部], size: 10pt)
  T(620, 896, [肺], size: 10pt, weight: "bold")
  T(620, 928, [转移灶], size: 10pt, weight: "bold")

  human(1020, 660)
  T(1020, 1036, [已治愈患者], size: 10pt)

  // 三条黑色箭头（免疫 → 三位患者）
  for (x2, y2) in ((240, 650), (744, 592), (1015, 640)) {
    let x1 = 875
    let y1 = 470
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.8pt))
    draw.line(P(x2, y2), P(x2 - 14, y2 + 10), stroke: (paint: black, thickness: 1.8pt))
    draw.line(P(x2, y2), P(x2 - 4, y2 + 17), stroke: (paint: black, thickness: 1.8pt))
  }
})
