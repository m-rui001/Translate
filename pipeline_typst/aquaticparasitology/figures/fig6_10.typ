// ── 图 6.10 端足类（Gammarus 型）外部形态与分节（侧面观）────────────────────
// 原图 1500×1014：头部（Head）、胸部（Pereon，I–VII 节）、腹部（Pleon：Pleosome
// + Urosome），以及触角、颚足、步足、游泳足、尾肢与尾节等全部标注。坐标沿用原图像素。
#set page(width: 15.1cm, height: 10.402cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1014
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -9.802cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 8) = {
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
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2214") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2214", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let lead(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.5pt))
    draw.circle(P(x2, y2), radius: 4.5 * u, fill: black, stroke: none)
  }
  // 关节肢节（深色轮廓 + 棕橙填充 + 高光）
  let seg(pts, w: 4.0pt, col: "#c87a4a") = {
    curve(pts, th: w + 1.6pt, col: "#3a2214", n: 6)
    curve(pts, th: w, col: col, n: 6)
    curve(pts, th: w * 0.32, col: "#f0c09880", n: 6)
    for p in pts {
      draw.circle(P(p.at(0), p.at(1)), radius: (w / 1pt) * 1.4 * u, fill: C(col), stroke: (paint: rgb("#3a2214"), thickness: 0.7pt))
    }
  }
  // 刚毛
  let seta(x, y, dx, dy, th: 1.0pt, col: "#3a2214") = line(x, y, x + dx, y + dy, th: th, col: col)

  let orange = rgb("#c87a4a"); let orangeD = rgb("#a85a30"); let pale = rgb("#d8b494"); let paleL = rgb("#ecd0b0"); let edge = rgb("#3a2214")

  // ══════════════ 附肢：第一触角 A1、第二触角 A2（左侧）══════════════
  {
    // A1：长、多节、向下方弯，末端密生刚毛
    let a1 = ((318, 424), (288, 468), (262, 512), (236, 560), (212, 612), (190, 665), (170, 720), (158, 756))
    for i in range(0, a1.len() - 1) {
      let p = a1.at(i); let q = a1.at(i + 1)
      seg((p, q), w: 4.2pt - i * 0.15pt)
    }
    // 各节小刺 + 末段羽状刚毛
    for i in range(2, a1.len() - 1) {
      let p = a1.at(i)
      seta(p.at(0) - 8, p.at(1) + 4, -16, 8, th: 1.2pt)
      seta(p.at(0) + 6, p.at(1) + 8, 8, 16, th: 1.0pt)
    }
    for j in range(0, 7) {
      seta(164 + j * 2, 742 + j * 2, -18 - j * 2, 12 + j * 3, th: 1.2pt)
      seta(164 + j * 2, 742 + j * 2, -10, -6 + j * 3, th: 0.9pt)
    }
    // A2：较短、向下，末端有刚毛
    let a2 = ((342, 438), (346, 488), (356, 538), (368, 590), (378, 638), (386, 686))
    for i in range(0, a2.len() - 1) {
      let p = a2.at(i); let q = a2.at(i + 1)
      seg((p, q), w: 3.4pt - i * 0.12pt)
    }
    for i in range(2, a2.len() - 1) {
      let p = a2.at(i)
      seta(p.at(0) + 8, p.at(1) + 4, 14, 10, th: 1.0pt)
    }
    for j in range(0, 5) { seta(384 + j, 680, 8 + j * 2, 18 + j * 2, th: 1.0pt) }
  }

  // ══════════════ 腹面（coxa 基节板与胸肢，先画在背甲下）══════════════
  {
    // 7 个胸节腹面的浅色基节板（coxal plates）
    let coxa = ((432, 400, 58, 72), (522, 405, 62, 78), (618, 400, 62, 80), (716, 395, 60, 80), (820, 392, 64, 86), (930, 402, 68, 92), (1040, 430, 70, 96))
    for c in coxa {
      oval(c.at(0), c.at(1), c.at(2) / 2, c.at(3) / 2, fill: pale, sc: "#5a3a24", th: 1.4pt)
      oval(c.at(0) - 6, c.at(1) - 8, c.at(2) / 3.2, c.at(3) / 3.2, fill: paleL, sc: "#5a3a2400", th: 0pt)
    }
    // 各步足/颚足（segmented, 末端爪）
    // 颚足 1（大螯）：基节 + 掌节（宽大，内缘具齿）+ 指节
    seg(((430, 470), (446, 540), (470, 590)), w: 9pt)
    blob(((452, 560), (500, 536), (566, 556), (600, 606), (590, 658), (552, 690), (506, 676), (474, 640)), rgb("#cc8050"), edge, 1.8pt)
    // 掌节内缘齿
    for j in range(0, 7) { line(548 + j * 5, 560 + j * 13, 540 + j * 5, 572 + j * 13, th: 2.4pt, col: edge) }
    // 指节（弯爪）
    seg(((596, 620), (636, 656), (662, 686), (680, 696)), w: 6pt, col: "#d09060")
    // 掌节刚毛
    for j in range(0, 5) { seta(516 + j * 10, 602 + j * 10, -10, 14, th: 1.6pt) }
    // 颚足 2（较小，位于后方）
    seg(((506, 486), (540, 520), (580, 548), (616, 584)), w: 7pt)
    seg(((616, 584), (646, 610), (664, 634)), w: 4.5pt, col: "#d09060")
    // 步足 3
    seg(((700, 480), (722, 556), (760, 608), (806, 642), (846, 686)), w: 6pt)
    seg(((846, 686), (860, 704)), w: 3.5pt, col: "#d09060")
    for j in range(0, 4) { seta(760 + j * 10, 610 + j * 8, 4, 16, th: 1.2pt) }
    // 步足 4
    seg(((770, 486), (804, 560), (850, 612), (896, 652), (920, 704)), w: 6pt)
    seg(((920, 704), (930, 720)), w: 3.5pt, col: "#d09060")
    // 步足 5
    seg(((880, 496), (920, 574), (964, 626), (1010, 684), (1038, 742)), w: 6.5pt)
    seg(((1038, 742), (1052, 764)), w: 3.8pt, col: "#d09060")
    for j in range(0, 4) { seta(962 + j * 10, 626 + j * 12, -2, 18, th: 1.3pt) }
    // 步足 6（长，标注所指）
    seg(((976, 506), (1010, 590), (1060, 650), (1110, 706), (1132, 768)), w: 7pt)
    seg(((1132, 768), (1140, 792)), w: 4pt, col: "#d09060")
    for j in range(0, 5) { seta(1058 + j * 10, 650 + j * 12, 8, 20, th: 1.3pt) }
    // 步足 7
    seg(((1052, 540), (1090, 616), (1138, 672), (1182, 726), (1198, 790)), w: 6.5pt)
    seg(((1198, 790), (1202, 812)), w: 3.8pt, col: "#d09060")
    for j in range(0, 4) { seta(1136 + j * 10, 672 + j * 12, -4, 18, th: 1.2pt) }
  }

  // ══════════════ 头部（Head）══════════════
  {
    blob(((296, 396), (306, 360), (334, 328), (372, 308), (410, 304), (440, 322), (452, 356), (446, 398), (424, 432), (390, 448), (348, 444), (314, 428)), rgb("#d0a070"), edge, 1.9pt)
    // 头部高光/阴影
    blob(((318, 392), (326, 358), (350, 334), (390, 320), (420, 330), (420, 380), (396, 420), (356, 428), (328, 414)), rgb("#e2b88c"), rgb("#e2b88c00"), 0.2pt)
    // 复眼（深褐色颗粒状）
    draw.circle(P(370, 398), radius: 22 * u, fill: rgb("#3a2418"), stroke: (paint: rgb("#1a0e08"), thickness: 1.4pt))
    for j in range(0, 22) {
      let a = j * 2.4; let rr = 4 + calc.rem(j * 7, 14)
      draw.circle(P(370 + rr * calc.cos(a), 398 + rr * calc.sin(a)), radius: 2.2 * u, fill: rgb("#8a6a48"), stroke: none)
    }
    // 额角（Rostrum，前下缘小尖突）
    blob(((300, 404), (284, 416), (296, 426), (318, 428)), rgb("#c08a5c"), edge, 1.4pt, n: 5)
  }

  // ══════════════ 胸部背甲：I–VII 节（自左向右叠瓦状）══════════════
  {
    // 每节：中心、宽、高、倾斜角
    let plates = ((434, 352, 122, 150, -22), (528, 330, 126, 152, -16), (624, 308, 128, 150, -12), (720, 290, 130, 150, -8), (820, 270, 134, 152, -4), (926, 274, 138, 162, 2), (1030, 314, 140, 176, 12))
    for k in range(0, 7) {
      let p = plates.at(k)
      let cx = p.at(0); let cy = p.at(1); let w = p.at(2); let h = p.at(3); let deg = p.at(4)
      // 圆角梯形（背缘宽、腹缘略窄），旋转
      let local = ((-0.42, -0.5), (-0.2, -0.56), (0.22, -0.56), (0.42, -0.46), (0.46, 0.1), (0.4, 0.46), (0.15, 0.52), (-0.18, 0.52), (-0.42, 0.44), (-0.48, 0.05))
      let a = deg * 1deg
      let pts = local.map(q => {
        let lx = q.at(0) * w; let ly = q.at(1) * h
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(pts, rgb("#c87a48"), edge, 1.8pt, n: 10)
      // 背部暗色带（橙色深）
      let top = local.slice(0, 5).map(q => {
        let lx = q.at(0) * w; let ly = (q.at(1) * h) + h * 0.12
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(top, rgb("#b06034"), edge, 0.8pt, n: 6)
      // 腹缘高光带
      let bot = local.slice(5, 9).map(q => {
        let lx = q.at(0) * w; let ly = (q.at(1) * h) - h * 0.08
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(bot, rgb("#e8bc90"), rgb("#e8bc9000"), 0.2pt, n: 6)
      // 节序罗马数字（I–VII）
      let label = ("I", "II", "III", "IV", "V", "VI", "VII").at(k)
      let ly = cy - h * 0.27
      T(cx + 4, ly, [#label], size: 12pt, weight: "bold")
    }
  }

  // ══════════════ 腹部：Pleon（Pleosome 3 节 + Urosome + Telson）══════════════
  {
    // 3 个侧板（pleosome 节），依次向右下弯
    let pp = ((1092, 494, 140, 190, 18), (1152, 578, 132, 178, 28), (1198, 648, 112, 150, 36))
    for p in pp {
      let cx = p.at(0); let cy = p.at(1); let w = p.at(2); let h = p.at(3); let deg = p.at(4)
      let local = ((-0.46, -0.5), (-0.18, -0.56), (0.24, -0.54), (0.46, -0.38), (0.5, 0.08), (0.38, 0.46), (0.12, 0.52), (-0.18, 0.52), (-0.44, 0.4), (-0.5, -0.05))
      let a = deg * 1deg
      let pts = local.map(q => {
        let lx = q.at(0) * w; let ly = q.at(1) * h
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(pts, rgb("#c87a48"), edge, 1.8pt, n: 10)
      let top = local.slice(0, 5).map(q => {
        let lx = q.at(0) * w; let ly = (q.at(1) * h) + h * 0.12
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(top, rgb("#b06034"), edge, 0.8pt, n: 6)
      let bot = local.slice(5, 9).map(q => {
        let lx = q.at(0) * w; let ly = (q.at(1) * h) - h * 0.08
        (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
      })
      blob(bot, rgb("#e8bc90"), rgb("#e8bc9000"), 0.2pt, n: 6)
    }
    // 尾节（Telson）：后缘小三角形
    blob(((1282, 646), (1322, 650), (1342, 664), (1318, 684), (1284, 688)), rgb("#cc8454"), edge, 1.6pt, n: 6)
    // 尾肢（Uropods）：3 对尖叶状，自 urosome 向后下伸
    for (sx, sy, ex, ey, w) in ((1178, 710, 1244, 862, 22), (1214, 724, 1290, 872, 20), (1250, 708, 1324, 842, 18)) {
      blob(((sx - 6, sy), (sx + w, sy + 14), (sx + w + 2, sy + 40), (ex, ey), (sx - 4, sy + 36)), rgb("#c88858"), edge, 1.7pt, n: 6)
      curve(((sx + w / 2, sy + 12), ((sx + ex) / 2 + 6, (sy + ey) / 2 + 4), (ex - 2, ey - 6)), th: 1.2pt, col: edge)
      curve(((sx + 4, sy + 20), ((sx + ex) / 2 - 6, (sy + ey) / 2), (ex - 8, ey - 12)), th: 1.0pt, col: "#e0b890")
      // 内缘刚毛
      for j in range(0, 6) {
        let t = 0.35 + j * 0.1
        let px = sx + (ex - sx) * t; let py = sy + (ey - sy) * t
        seta(px + 6, py, 14, 4, th: 1.2pt)
        seta(px - 2, py + 8, -12, 10, th: 1.1pt)
      }
    }
    // 游泳足（Pleopods）：3 对，自 pleosome 腹面下垂，具羽状长刚毛
    for (bx, by, dx, dy) in ((1062, 600, -28, 70), (1108, 662, -18, 78), (1150, 706, -2, 82)) {
      seg(((bx, by), (bx + dx * 0.4, by + dy * 0.55), (bx + dx, by + dy)), w: 4.2pt)
      // 羽状刚毛束（从末端向下呈扇形）
      for j in range(0, 9) {
        let ang = -42 + j * 11
        let a = ang * 1deg
        let ex = bx + dx + 76 * calc.sin(a); let ey = by + dy + 86 * calc.cos(a)
        curve(((bx + dx, by + dy), ((bx + dx + ex) / 2 - 4, (by + dy + ey) / 2), (ex, ey)), th: 2.6pt, col: edge, n: 5)
        curve(((bx + dx, by + dy), ((bx + dx + ex) / 2 - 4, (by + dy + ey) / 2), (ex, ey)), th: 1.3pt, col: "#e0b890", n: 5)
        for k in range(1, 6) {
          let t = k / 6
          let px = (bx + dx) + (ex - (bx + dx)) * t; let py = (by + dy) + (ey - (by + dy)) * t
          seta(px, py, -10, 4, th: 0.8pt)
        }
      }
    }
  }

  // ══════════════ 体区括号（顶部）与标注 ══════════════
  {
    // 顶部：Head / Pereon / Pleon
  T(314, 24, [头], size: 13pt, weight: "bold")
  T(752, 24, [胸部], size: 13pt, weight: "bold")
  T(1172, 24, [腹部], size: 13pt, weight: "bold")
    // 主括号线 y=62，端横线
    line(272, 62, 352, 62, th: 2.6pt); line(272, 46, 272, 78, th: 2.6pt); line(352, 46, 352, 78, th: 2.6pt)
    line(362, 62, 980, 62, th: 2.6pt); line(362, 46, 362, 78, th: 2.6pt); line(980, 46, 980, 78, th: 2.6pt)
    line(990, 62, 1326, 62, th: 2.6pt); line(990, 46, 990, 78, th: 2.6pt); line(1326, 46, 1326, 78, th: 2.6pt)
    // 次级虚线括号：Pleosome / Urosome
    draw.line(P(988, 114), P(1238, 114), stroke: (paint: black, thickness: 2.2pt, dash: (9pt, 5pt)))
    draw.line(P(988, 98), P(988, 130), stroke: 2.2pt); draw.line(P(1238, 98), P(1238, 130), stroke: 2.2pt)
    draw.line(P(1248, 114), P(1318, 114), stroke: (paint: black, thickness: 2.2pt, dash: (9pt, 5pt)))
    draw.line(P(1248, 98), P(1248, 130), stroke: 2.2pt); draw.line(P(1318, 98), P(1318, 130), stroke: 2.2pt)
  T(1104, 156, [腹节], size: 12.5pt, weight: "bold")
  T(1286, 156, [尾节], size: 12.5pt, weight: "bold")

    // 左侧标注
    T(136, 326, [眼], size: 12pt)
    lead(170, 334, 350, 390)
    T(126, 420, [额角], size: 12pt)
    lead(200, 418, 294, 418)
  T(8, 866, [第一触角（A1）], size: 12pt, anchor: "start")
  lead(268, 846, 164, 756)
  T(280, 800, [第二触角（A2）], size: 12pt)
  lead(360, 786, 382, 688)
  T(550, 800, [颚足], size: 12pt)
  T(550, 846, [（第1、2胸足）], size: 12pt)
  lead(430, 790, 404, 532)
  lead(442, 840, 466, 674)
    T(860, 846, [第 6 胸足], size: 12pt)
    lead(890, 832, 942, 660)
    T(1084, 960, [腹肢], size: 12pt)
    // Pleopods 括号
    line(1050, 830, 1232, 830, th: 2.4pt); line(1050, 814, 1050, 846, th: 2.4pt); line(1232, 814, 1232, 846, th: 2.4pt)
    line(1140, 830, 1140, 960, th: 2.0pt)
    // 右侧标注
    T(1415, 620, [尾节], size: 12pt, anchor: "start")
    lead(1404, 622, 1332, 660)
    T(1258, 960, [尾肢], size: 12pt, anchor: "start")
    line(1246, 888, 1334, 888, th: 2.4pt); line(1246, 872, 1246, 904, th: 2.4pt); line(1334, 872, 1334, 904, th: 2.4pt)
    line(1290, 888, 1290, 958, th: 2.0pt)
  }
})
