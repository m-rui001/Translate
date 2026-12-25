// ── 图 6.5 鲽形目鱼类体表寄生桡足类（锚头类/杯状体）生活史 ──────────────────
// 原图 1250×1101：1 无节幼体；2 桡足幼体；3 雌性 chalimus；4 雄成体、5 雌成体
// （红圈放大，附两条分节卵囊）；右下方为比目鱼（鲽）宿主及体表寄生部位。坐标沿用原图像素。
#set page(width: 15.1cm, height: 13.372cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1101
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.772cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 10) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let blob(pts, fill, sc, th, n: 10) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, dash: none, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th, dash: dash))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a3222") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a3222", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let feather(x1, y1, x2, y2, th: 0.9pt, col: "#2a2a20", barbs: 6, len: 5) = {
    line(x1, y1, x2, y2, th: th, col: col)
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    if L > 0.1 {
      let nx = -dy / L; let ny = dx / L
      for k in range(1, barbs + 1) {
        let t = k / (barbs + 1)
        let px = x1 + dx * t; let py = y1 + dy * t
        line(px, py, px + nx * len + dx / L * len * 0.4, py + ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
        line(px, py, px - nx * len + dx / L * len * 0.4, py - ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
      }
    }
  }
  let arrow(pts, col, th: 5pt, scale: 1.2) = draw.line(
    ..cr(pts, closed: false, n: 12), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale),
  )
  let teal = rgb("#5cc4b4"); let redc = rgb("#e0605a")
  let bodyC = rgb("#d8c4c0"); let bodyD = rgb("#5a423a"); let bodySh = rgb("#b89a94")

  // ══════════════ 宿主：比目鱼（鲽，右眼侧观，右下方）══════════════
  {
    let finC = rgb("#b08a48"); let finD = rgb("#5a4220"); let bd = rgb("#c49a52"); let bdL = rgb("#dcb468")
    // 尾鳍（左侧扇状）
    let tail = ((555, 925), (535, 990), (520, 1040), (540, 1075), (570, 1070), (600, 1045), (625, 1060), (650, 1050), (640, 1000), (620, 945))
    blob(tail, finC, finD, 1.2pt, n: 4)
    for j in range(0, 12) {
      line(612, 985 + (j - 6) * 4, 535 + j * 1.5, 1045 + (j - 6) * 5, th: 0.8pt, col: "#6a5024")
    }
    // 鱼体背/腹缘鳍带（外轮廓 = 躯干 + 鳍条带）
    let top = ((585, 880), (650, 815), (740, 755), (840, 705), (940, 665), (1030, 640), (1110, 620), (1175, 615), (1222, 638), (1244, 675))
    let bot = ((1240, 712), (1200, 748), (1140, 785), (1070, 825), (1000, 870), (930, 915), (860, 952), (780, 980), (700, 998), (620, 1002), (570, 985))
    let topOut = ((575, 900), (630, 800), (720, 725), (830, 670), (940, 628), (1040, 600), (1120, 582), (1185, 580), (1235, 605), (1252, 660))
    let botOut = ((1252, 735), (1215, 786), (1150, 824), (1075, 864), (1000, 908), (925, 950), (850, 984), (765, 1012), (685, 1032), (605, 1032), (558, 1008))
    // 外轮廓填充（鳍膜）
    draw.line(close: true, fill: finC, stroke: (paint: finD, thickness: 1.4pt), ..cr(topOut + botOut, n: 5))
    // 鳍条（沿背、腹缘排列的短细鳍条）
    for j in range(0, top.len() - 1) {
      let a = top.at(j); let b = top.at(j + 1)
      let oa = topOut.at(j); let ob = topOut.at(j + 1)
      for k in range(0, 4) {
        let t = k / 4
        let x1 = a.at(0) + (b.at(0) - a.at(0)) * t; let y1 = a.at(1) + (b.at(1) - a.at(1)) * t
        let x2 = oa.at(0) + (ob.at(0) - oa.at(0)) * t; let y2 = oa.at(1) + (ob.at(1) - oa.at(1)) * t
        line(x1, y1, x2, y2, th: 0.8pt, col: "#7a5e2a")
      }
    }
    for j in range(0, bot.len() - 1) {
      let a = bot.at(j); let b = bot.at(j + 1)
      let oa = botOut.at(j); let ob = botOut.at(j + 1)
      for k in range(0, 4) {
        let t = k / 4
        let x1 = a.at(0) + (b.at(0) - a.at(0)) * t; let y1 = a.at(1) + (b.at(1) - a.at(1)) * t
        let x2 = oa.at(0) + (ob.at(0) - oa.at(0)) * t; let y2 = oa.at(1) + (ob.at(1) - oa.at(1)) * t
        line(x1, y1, x2, y2, th: 0.8pt, col: "#7a5e2a")
      }
    }
    // 躯干（金黄色褐）
    blob(top + bot, bd, finD, 1.6pt)
    // 中央浅色区与体侧明暗
    blob(((700, 900), (760, 830), (860, 775), (980, 720), (1090, 690), (1160, 700), (1110, 760), (1000, 815), (880, 880), (770, 945)), rgb("#d8b268"), rgb("#d8b26800"), 0.2pt)
    blob(((620, 900), (680, 840), (760, 785), (760, 850), (690, 930), (640, 970)), rgb("#b88e48"), rgb("#b88e4800"), 0.2pt)
    // 体表暗斑/浅色环斑
    for (p, rx, ry) in (((915, 690), 22, 14), ((1015, 735), 26, 17), ((1085, 838), 30, 20), ((780, 930), 24, 16), ((865, 900), 18, 12), ((700, 880), 20, 13), ((1145, 700), 16, 11)) {
      draw.circle(P(p.at(0), p.at(1)), radius: (rx * u, ry * u), fill: rgb("#b88a42"), stroke: (paint: rgb("#8a6a32"), thickness: 0.8pt))
    }
    for (p, rx, ry) in (((930, 700), 7, 5), ((1040, 750), 8, 5), ((1100, 850), 8, 5)) {
      draw.circle(P(p.at(0), p.at(1)), radius: (rx * u, ry * u), fill: rgb("#e8cc80"), stroke: none)
    }
    // 侧线（弧形双线）
    curve(((610, 920), (700, 870), (800, 825), (900, 785), (1000, 750), (1090, 725), (1160, 700)), th: 1.3pt, col: "#6a5024")
    curve(((650, 930), (740, 885), (840, 840), (940, 800), (1040, 770), (1110, 745)), th: 1.0pt, col: "#8a6a32")
    // 鳃盖弧
    curve(((1120, 660), (1145, 720), (1130, 775), (1095, 800)), th: 1.6pt, col: "#6a5024")
    // 胸鳍
    blob(((1080, 700), (1120, 690), (1135, 720), (1125, 760), (1100, 780), (1085, 750)), rgb("#c8a458"), finD, 1.0pt)
    for j in range(0, 5) { line(1090, 710 + j * 10, 1122 + j * 2, 705 + j * 12, th: 0.7pt, col: "#6a5024") }
    // 眼睛：右眼侧上下两眼（近吻端右上）
    for (ex, ey, rr) in ((1192, 638, 16), (1222, 660, 13)) {
      draw.circle(P(ex, ey), radius: rr * u, fill: rgb("#e8d4a0"), stroke: (paint: rgb("#4a3a1a"), thickness: 1.4pt))
      draw.circle(P(ex + 2, ey), radius: rr * 0.55 * u, fill: rgb("#2a2214"), stroke: none)
      draw.circle(P(ex - 3, ey - 4), radius: 3 * u, fill: rgb("#f4ecd8"), stroke: none)
    }
    // 口（吻端下方）
    curve(((1215, 700), (1195, 712), (1170, 716)), th: 1.4pt, col: "#4a3a1a")
    // 小鱼体表寄生部位（红圈）与圈内两只小寄生桡足类
    draw.circle(P(1040, 790), radius: 50 * u, fill: rgb("#c84a4a18"), stroke: (paint: redc, thickness: 3.0pt))
    // 小虫 1（较大，侧身）
    blob(((1010, 772), (1030, 766), (1050, 776), (1058, 792), (1042, 806), (1018, 804), (1006, 792)), rgb("#eeeae0"), rgb("#5a4a3a"), 1.0pt)
    line(1056, 780, 1070, 770, th: 1.3pt, col: "#5a4a3a"); line(1057, 790, 1072, 792, th: 1.3pt, col: "#5a4a3a")
    draw.circle(P(1050, 778), radius: 3 * u, fill: rgb("#6a4a3a"), stroke: none)
    for j in range(0, 3) { line(1015 + j * 8, 804, 1012 + j * 8, 818, th: 1.2pt, col: "#5a4a3a") }
    // 小虫 2
    blob(((1035, 800), (1050, 794), (1065, 802), (1070, 816), (1058, 828), (1040, 826), (1032, 814)), rgb("#eeeae0"), rgb("#5a4a3a"), 1.0pt)
    line(1066, 806, 1080, 798, th: 1.2pt, col: "#5a4a3a"); line(1067, 816, 1082, 818, th: 1.2pt, col: "#5a4a3a")
    draw.circle(P(1060, 806), radius: 3 * u, fill: rgb("#6a4a3a"), stroke: none)
    for j in range(0, 2) { line(1044 + j * 8, 826, 1042 + j * 8, 840, th: 1.2pt, col: "#5a4a3a") }
    // 红色引线（连到大红圈）
    draw.line(P(1000, 750), P(552, 705), stroke: (paint: redc, thickness: 2.2pt))
  }

  // ══════════════ 1 无节幼体（左上青绿圆圈）══════════════
  {
    T(18, 120, [1], size: 18pt, weight: "bold")
    let cx = 130; let cy = 222; let r = 128
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f6f4f0"), stroke: (paint: teal, thickness: 2.6pt))
    // 青绿色连接线：圆圈下缘 → 大红圈内卵囊端的小圆圈
    draw.line(P(150, 350), P(78, 708), stroke: (paint: teal, thickness: 2.0pt))
    // 身体（盾形，前宽后窄）
    blob(((130, 158), (164, 168), (186, 196), (178, 230), (160, 258), (142, 282), (130, 300), (118, 282), (100, 258), (82, 230), (74, 196), (96, 168)), rgb("#d8c4c0"), bodyD, 1.1pt)
    // 两侧前角（侧角突起）
    blob(((86, 176), (54, 156), (46, 168), (70, 188), (84, 192)), rgb("#d8c4c0"), bodyD, 1.0pt, n: 6)
    blob(((174, 176), (206, 156), (214, 168), (190, 188), (176, 192)), rgb("#d8c4c0"), bodyD, 1.0pt, n: 6)
    // 前端第一触角（一对，向上分叉）
    for sgn in (-1, 1) {
      curve(((130 + sgn * 12, 160), (130 + sgn * 20, 134), (130 + sgn * 24, 112)), th: 1.8pt, col: bodyD)
      line(130 + sgn * 20, 140, 130 + sgn * 40, 120, th: 1.3pt, col: bodyD)
      line(130 + sgn * 20, 132, 130 + sgn * 30, 148, th: 1.0pt, col: bodyD)
    }
    // 眼（一对小黑点）
    draw.circle(P(120, 190), radius: 4 * u, fill: rgb("#2a201a"), stroke: none)
    draw.circle(P(140, 190), radius: 4 * u, fill: rgb("#2a201a"), stroke: none)
    // 3 对羽状附肢（自两侧伸出）
    for j in range(0, 3) {
      let yy = 214 + j * 24
      for sgn in (-1, 1) {
        curve(((130 + sgn * 48, yy), (130 + sgn * 70, yy + 2), (130 + sgn * 88, yy + 22)), th: 1.6pt, col: bodyD)
        feather(130 + sgn * 86, yy + 20, 130 + sgn * 98, yy + 46, th: 0.7pt, col: bodyD, barbs: 6, len: 5)
        line(130 + sgn * 62, yy, 130 + sgn * 68, yy + 30, th: 1.0pt, col: bodyD)
      }
    }
    // 尾刺
    line(130, 296, 128, 330, th: 1.5pt, col: bodyD)
    feather(128, 326, 124, 344, th: 0.6pt, col: bodyD, barbs: 3, len: 3)
    // 体内明暗/中轴
    line(130, 200, 130, 290, th: 1.0pt, col: "#8a6a62")
  }

  // ══════════════ 2 桡足幼体（顶部中央）══════════════
  {
    T(590, 20, [2], size: 18pt, weight: "bold")
    let cx = 648
    // 头胸部（长卵形）
    blob(((cx - 4, 12), (cx + 22, 20), (cx + 34, 52), (cx + 32, 92), (cx + 20, 110), (cx, 116), (cx - 20, 110), (cx - 32, 92), (cx - 34, 52), (cx - 22, 20)), rgb("#d4c4c4"), bodyD, 1.2pt)
    // 中轴明暗与内部器官淡影
    blob(((cx - 12, 26), (cx + 12, 26), (cx + 14, 80), (cx + 6, 106), (cx - 6, 106), (cx - 14, 80)), rgb("#c0a8a8"), rgb("#c0a8a800"), 0.2pt)
    // 眼睛一对（暗色圆点）
    draw.circle(P(cx - 6, 64), radius: 5.5 * u, fill: rgb("#4a3a36"), stroke: (paint: rgb("#2a201a"), thickness: 0.7pt))
    draw.circle(P(cx + 8, 64), radius: 5.5 * u, fill: rgb("#4a3a36"), stroke: (paint: rgb("#2a201a"), thickness: 0.7pt))
    // 第一触角（前侧短而分叉）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 24, 26), (cx + sgn * 44, 14), (cx + sgn * 52, 4)), th: 1.6pt, col: bodyD)
      line(cx + sgn * 40, 16, cx + sgn * 56, 16, th: 1.2pt, col: bodyD)
      line(cx + sgn * 46, 10, cx + sgn * 58, 28, th: 1.1pt, col: bodyD)
    }
    // 4 对胸足（羽状，向两侧）
    for j in range(0, 4) {
      let yy = 40 + j * 17
      for sgn in (-1, 1) {
        curve(((cx + sgn * 31, yy), (cx + sgn * 52, yy - 4), (cx + sgn * 66, yy + 12)), th: 1.5pt, col: bodyD)
        feather(cx + sgn * 64, yy + 10, cx + sgn * 76, yy + 32, th: 0.7pt, col: bodyD, barbs: 5, len: 4)
      }
    }
    // 腹部（4 节，渐细）
    for j in range(0, 4) {
      let yy = 116 + j * 22
      let hw = 16 - j * 2
      blob(((cx - hw, yy), (cx, yy + 4), (cx + hw, yy), (cx + hw - 1, yy + 20), (cx, yy + 24), (cx - hw + 1, yy + 20)), rgb("#cdb8b4"), bodyD, 1.0pt, n: 6)
      // 两侧小刚毛
      line(cx - hw, yy + 12, cx - hw - 12, yy + 18, th: 1.0pt, col: bodyD)
      line(cx + hw, yy + 12, cx + hw + 12, yy + 18, th: 1.0pt, col: bodyD)
    }
    // 尾叉与刚毛
    for sgn in (-1, 1) {
      line(cx + sgn * 8, 206, cx + sgn * 12, 224, th: 1.4pt, col: bodyD)
      feather(cx + sgn * 12, 224, cx + sgn * 20, 250, th: 0.8pt, col: bodyD, barbs: 4, len: 4)
      line(cx + sgn * 6, 220, cx + sgn * 6, 252, th: 0.9pt, col: bodyD)
    }
  }

  // ══════════════ 3 雌性 chalimus（右上）══════════════
  {
    T(1026, 296, [3], size: 18pt, weight: "bold")
    let cx = 1076
    // 头胸甲（宽盾形/桶形，前窄后宽）
    blob(((cx, 306), (cx + 12, 320), (cx + 38, 336), (cx + 58, 372), (cx + 56, 414), (cx + 36, 444), (cx + 20, 452), (cx, 458), (cx - 20, 452), (cx - 36, 444), (cx - 56, 414), (cx - 58, 372), (cx - 38, 336), (cx - 12, 320)), rgb("#d8c4be"), bodyD, 1.2pt)
    // 头胸甲中央高光与边缘暗影
    blob(((cx - 24, 360), (cx, 346), (cx + 24, 360), (cx + 22, 420), (cx, 438), (cx - 22, 420)), rgb("#e8d8d2"), rgb("#e8d8d200"), 0.2pt)
    // 前缘小钩（额丝/固着器）
    line(cx, 306, cx + 2, 282, th: 2.0pt, col: bodyD)
    line(cx + 2, 282, cx + 12, 276, th: 1.6pt, col: bodyD)
    // 两侧小附肢（前侧短突起）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 40, 340), (cx + sgn * 64, 332), (cx + sgn * 72, 344)), th: 1.6pt, col: bodyD)
      line(cx + sgn * 60, 336, cx + sgn * 68, 320, th: 1.1pt, col: bodyD)
      curve(((cx + sgn * 52, 420), (cx + sgn * 72, 424), (cx + sgn * 78, 440)), th: 1.5pt, col: bodyD)
    }
    // 眼点（中央小点）
    draw.circle(P(cx, 366), radius: 4 * u, fill: rgb("#5a4038"), stroke: none)
    // 后部小腹节（4 节）
    blob(((cx - 22, 452), (cx + 22, 452), (cx + 18, 476), (cx, 482), (cx - 18, 476)), rgb("#cdb8b4"), bodyD, 1.0pt, n: 6)
    for j in range(0, 3) {
      let yy = 480 + j * 14
      let hw = 15 - j * 2
      blob(((cx - hw, yy), (cx, yy + 3), (cx + hw, yy), (cx + hw - 1, yy + 12), (cx, yy + 15), (cx - hw + 1, yy + 12)), rgb("#c8b2ae"), bodyD, 0.9pt, n: 6)
      line(cx - hw, yy + 7, cx - hw - 10, yy + 12, th: 0.9pt, col: bodyD)
      line(cx + hw, yy + 7, cx + hw + 10, yy + 12, th: 0.9pt, col: bodyD)
    }
    line(cx - 6, 520, cx - 10, 534, th: 1.3pt, col: bodyD)
    line(cx + 6, 520, cx + 10, 534, th: 1.3pt, col: bodyD)
  }

  // ══════════════ 大红圈：4 雄成体 + 5 雌成体 ══════════════
  {
    draw.circle(P(355, 770), radius: (288 * u, 228 * u), fill: rgb("#faf8f4"), stroke: (paint: redc, thickness: 3.0pt))
    // 大红圈与 1 号圆圈/小卵圈之间的青绿线已在外层画出

    // —— 5 雌成体（上，具两条长卵囊）——
    T(248, 548, [5], size: 18pt, weight: "bold")
    let cx = 340; let cy = 635
    // 背甲（三叶状/牡蛎壳形，前窄后宽）
    blob(((cx + 40, 560), (cx + 62, 576), (cx + 72, 612), (cx + 68, 650), (cx + 44, 676), (cx + 10, 684), (cx - 28, 678), (cx - 56, 662), (cx - 72, 630), (cx - 74, 596), (cx - 56, 572), (cx - 22, 562), (cx + 10, 556)), rgb("#d8c4be"), bodyD, 1.3pt)
    // 背甲分区线（中央圆形区 + 两侧鳃区）
    oval(cx - 14, cy + 4, 48, 46, fill: none, sc: "#8a6a62", th: 1.0pt)
    curve(((cx - 62, 590), (cx - 40, 620), (cx - 44, 660)), th: 1.0pt, col: "#8a6a62")
    curve(((cx + 34, 572), (cx + 12, 610), (cx + 14, 660)), th: 1.0pt, col: "#8a6a62")
    curve(((cx - 40, 576), (cx - 20, 610), (cx - 20, 650), (cx - 36, 668)), th: 0.9pt, col: "#a88a82")
    // 背甲表面细纹（横向生长纹）
    for j in range(0, 6) {
      curve(((cx - 64 + j * 2, 600 + j * 10), (cx - 30, 606 + j * 10), (cx + 20, 600 + j * 10), (cx + 58 - j * 2, 592 + j * 10)), th: 0.7pt, col: "#a8847c")
    }
    // 头部（前端右侧小突起，眼一对）
    blob(((cx + 52, 596), (cx + 80, 592), (cx + 90, 612), (cx + 82, 632), (cx + 54, 630)), rgb("#d8c4be"), bodyD, 1.1pt)
    draw.circle(P(cx + 78, 602), radius: 5.5 * u, fill: rgb("#5a3a30"), stroke: (paint: rgb("#2a1814"), thickness: 0.8pt))
    draw.circle(P(cx + 74, 620), radius: 5.0 * u, fill: rgb("#5a3a30"), stroke: (paint: rgb("#2a1814"), thickness: 0.8pt))
    // 小触角
    line(cx + 86, 594, cx + 96, 582, th: 1.4pt, col: bodyD); line(cx + 90, 610, cx + 102, 606, th: 1.2pt, col: bodyD)
    // 腹侧小附肢（中段下方）
    for j in range(0, 3) {
      line(cx - 26 + j * 16, 682, cx - 30 + j * 16, 698, th: 1.4pt, col: bodyD)
      line(cx - 30 + j * 16, 698, cx - 36 + j * 16, 708, th: 1.0pt, col: bodyD)
    }
    // 后部生殖节（小、位于左下）与一对卵囊的柄
    blob(((cx - 78, 622), (cx - 104, 630), (cx - 114, 654), (cx - 102, 678), (cx - 78, 688), (cx - 58, 676), (cx - 56, 650), (cx - 62, 630)), rgb("#cfb8b2"), bodyD, 1.2pt)
    for j in range(0, 4) { line(cx - 108 + j * 2, 640 + j * 9, cx - 58, 640 + j * 9, th: 0.8pt, col: "#8a6a62") }
    // 两条分节卵囊（向左下延伸至红圈边缘），每节含卵
    for (y0, yEnd) in ((690, 742), (666, 760)) {
      for j in range(0, 22) {
        let t = j / 21
        let x = 226 - t * 170
        let y = y0 + (yEnd - y0) * t + 8 * calc.sin(t * 3.14)
        let seg = 9.0
        draw.rect(P(x - seg / 2, y - seg / 2), P(x + seg / 2, y + seg / 2), fill: rgb("#c8a878"), stroke: (paint: rgb("#4a3824"), thickness: 0.8pt), radius: 0.05cm)
        draw.circle(P(x, y), radius: 2.4 * u, fill: rgb("#8a6a44"), stroke: none)
      }
    }
    // 卵囊末端的小圆圈（青绿，内含两只初孵幼体）
    draw.circle(P(52, 754), radius: 44 * u, fill: rgb("#f4f4ee"), stroke: (paint: teal, thickness: 2.2pt))
    for (ox, oy) in ((40, 742), (64, 766)) {
      oval(ox, oy, 9, 12, fill: rgb("#d8c4be"), sc: bodyD, th: 0.9pt)
      line(ox - 8, oy - 4, ox - 20, oy - 12, th: 1.0pt, col: bodyD)
      line(ox + 8, oy - 4, ox + 20, oy - 12, th: 1.0pt, col: bodyD)
      draw.circle(P(ox, oy - 2), radius: 2.5 * u, fill: rgb("#5a3a30"), stroke: none)
      for j in range(0, 3) { line(ox - 8, oy + 6 + j * 2, ox - 18, oy + 16 + j * 2, th: 0.8pt, col: bodyD) }
    }
    T(436, 712, [♀], size: 20pt)

    // —— 4 雄成体（下，较小、无卵囊）——
    T(266, 828, [4], size: 18pt, weight: "bold")
    let mx = 350; let my = 905
    // 背甲
    blob(((mx + 36, 856), (mx + 58, 872), (mx + 66, 904), (mx + 58, 940), (mx + 34, 958), (mx + 4, 964), (mx - 26, 956), (mx - 48, 938), (mx - 58, 908), (mx - 54, 878), (mx - 34, 860), (mx - 6, 854)), rgb("#d8c4be"), bodyD, 1.3pt)
    oval(mx - 14, my + 4, 38, 38, fill: none, sc: "#8a6a62", th: 1.0pt)
    curve(((mx - 50, 880), (mx - 30, 906), (mx - 32, 940)), th: 0.9pt, col: "#8a6a62")
    curve(((mx + 30, 868), (mx + 10, 902), (mx + 12, 946)), th: 0.9pt, col: "#8a6a62")
    for j in range(0, 4) { curve(((mx - 50 + j * 2, 886 + j * 10), (mx - 10, 892 + j * 10), (mx + 40 - j * 2, 884 + j * 10)), th: 0.7pt, col: "#a8847c") }
    // 头部（右侧）
    blob(((mx + 48, 872), (mx + 74, 870), (mx + 82, 888), (mx + 74, 906), (mx + 50, 904)), rgb("#d8c4be"), bodyD, 1.1pt)
    draw.circle(P(mx + 70, 878), radius: 4.5 * u, fill: rgb("#5a3a30"), stroke: none)
    draw.circle(P(mx + 66, 894), radius: 4.2 * u, fill: rgb("#5a3a30"), stroke: none)
    line(mx + 80, 872, mx + 90, 862, th: 1.3pt, col: bodyD); line(mx + 84, 888, mx + 96, 884, th: 1.1pt, col: bodyD)
    // 后部生殖节与尾部小附肢（向左下）
    blob(((mx - 56, 930), (mx - 84, 942), (mx - 92, 964), (mx - 76, 984), (mx - 48, 986), (mx - 34, 968), (mx - 38, 944)), rgb("#cfb8b2"), bodyD, 1.2pt)
    for j in range(0, 3) { line(mx - 86 + j * 2, 952 + j * 8, mx - 38, 952 + j * 8, th: 0.8pt, col: "#8a6a62") }
    for j in range(0, 4) { feather(mx - 78 + j * 6, 984, mx - 92 + j * 4, 1006 + j * 2, th: 1.0pt, col: bodyD, barbs: 4, len: 4) }
    T(406, 952, [♂], size: 20pt)
  }

  // ══════════════ 流程箭头 ══════════════
  // 1 → 2 红（右上）
  arrow(((290, 88), (350, 54), (420, 36), (474, 30)), redc, th: 7pt, scale: 1.6)
  // 2 → 3 青绿（右下弯）
  arrow(((856, 96), (902, 130), (950, 170), (992, 212)), teal, th: 6pt, scale: 1.5)
  // 3 → 4/5 青绿（向左弯）
  arrow(((760, 436), (712, 478), (650, 502), (560, 496)), teal, th: 6pt, scale: 1.5)
  // → 4/5 青绿（左下弯）
  arrow(((832, 574), (780, 620), (730, 660), (668, 696)), teal, th: 6pt, scale: 1.5)
})
