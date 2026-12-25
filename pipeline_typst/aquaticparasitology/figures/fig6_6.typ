// ── 图 6.6 鱼虱（Argulus，鳃尾类）雄性成体腹面解剖结构（附全部标注）─────────
// 原图 1250×1097：扁平盾状体中透明边缘（呼吸区）、一对吸盘、口前丝/口器、
// 基板、4 对胸肢、游泳叶与腹部（精巢）。所有引线与文字按原图逐条重绘。
#set page(width: 15.1cm, height: 13.324cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1097
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.724cm), fill: white, stroke: none)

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
  // 标注引线（端点实心圆点）
  let lead(x1, y1, x2, y2, th: 1.1pt) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#1a1a1a"), thickness: th))
    draw.circle(P(x2, y2), radius: 4 * u, fill: rgb("#1a1a1a"), stroke: none)
  }
  let ol = rgb("#bfae7c"); let olD = rgb("#5a4e2e"); let pink = rgb("#d8a898"); let pinkD = rgb("#9a6a5a"); let edge = rgb("#4a3c22")

  // ══════════════ 体轮廓（盾状头胸甲 + 腹部两叶）══════════════
  {
    // 外形（左右略不对称，腹部两叶在下方）
    let body = (
      (620, 4), (700, 10), (800, 50), (880, 120), (935, 220), (960, 330), (978, 440), (985, 520),
      (970, 600), (940, 670), (900, 730), (850, 780), (800, 830),
      (775, 890), (765, 970), (745, 1040), (715, 1085), (685, 1097), (660, 1080), (648, 1000), (642, 920), (636, 880),
      (630, 880), (624, 920), (618, 1000), (606, 1080), (580, 1097), (548, 1088), (518, 1040), (496, 970), (484, 890),
      (458, 830), (400, 780), (350, 720), (315, 650), (298, 580), (275, 500), (272, 420), (283, 330), (310, 230), (360, 140), (430, 70), (510, 25),
    )
    blob(body, ol, edge, 1.5pt, n: 10)
    // 外缘透明区（橄榄黄，放射状细纹）
    // 内盘（粉褐半透明）
    let inner = (
      (620, 40), (740, 80), (830, 160), (878, 270), (892, 380), (892, 480), (870, 580), (830, 670), (780, 740),
      (740, 790), (700, 815), (660, 822), (625, 822), (590, 822), (548, 815), (508, 790), (468, 740),
      (420, 670), (382, 580), (360, 480), (360, 380), (372, 270), (420, 160), (500, 80),
    )
    blob(inner, rgb("#cfa894"), rgb("#8a6e52"), 1.0pt)
    // 头胸甲外缘放射纹（沿外缘一周的短弧线，表现半透明边缘的褶纹）
    for j in range(0, 46) {
      let a = j / 46 * 6.2832
      let rx = 330; let ry = 400; let cx = 628; let cy = 430
      let x1 = cx + (rx - 22) * calc.cos(a); let y1 = cy + (ry - 22) * calc.sin(a)
      let x2 = cx + (rx + 8) * calc.cos(a + 0.02); let y2 = cy + (ry + 8) * calc.sin(a + 0.02)
      if y1 < 800 and y1 > 30 { line(x1, y1, x2, y2, th: 1.3pt, col: "#9a8a5a") }
    }
    // 内盘与外缘交界处的弧形暗线
    curve(((360, 420), (380, 250), (470, 105), (600, 55), (740, 90), (845, 185), (885, 340)), th: 1.1pt, col: "#8a7248")
    curve(((345, 560), (385, 690), (470, 770), (545, 805)), th: 1.0pt, col: "#8a7248")
    curve(((892, 470), (880, 600), (830, 705), (755, 790)), th: 1.0pt, col: "#8a7248")
    // 外缘两侧暗褐色斑（呼吸区阴影）
    draw.circle(P(330, 420), radius: (48 * u, 85 * u), fill: rgb("#b0906028"), stroke: none)
    draw.circle(P(930, 480), radius: (42 * u, 80 * u), fill: rgb("#b0906028"), stroke: none)
    draw.circle(P(700, 250), radius: (95 * u, 80 * u), fill: rgb("#e2c8a8aa"), stroke: none)
  }

  // ══════════════ 中央骨片/口器：口前丝（Preoral string）与吻（Proboscis）══════════
  {
    // 口前丝：纵行管状，带横纹与前端针状丝
    blob(((618, 202), (628, 196), (638, 202), (638, 330), (628, 342), (618, 330)), rgb("#d8b8a0"), rgb("#5a3a2a"), 1.2pt)
    for j in range(0, 10) { line(619, 218 + j * 11, 637, 218 + j * 11, th: 0.8pt, col: "#7a5a48") }
    // 前端针（口前刺）与基部小叉
    line(628, 198, 628, 160, th: 2.0pt, col: "#4a3020")
    blob(((608, 210), (628, 196), (648, 210), (640, 226), (628, 218), (616, 226)), rgb("#d8b8a0"), rgb("#5a3a2a"), 1.0pt)
    // 吻（proboscis）：位于口前丝下方，喇叭状肌肉质
    blob(((612, 340), (628, 332), (644, 340), (648, 372), (640, 388), (628, 392), (616, 388), (608, 372)), rgb("#e0c0a8"), rgb("#5a3a2a"), 1.2pt)
    oval(628, 362, 12, 8, fill: rgb("#b89078"), sc: "#5a3a2a", th: 0.9pt)
    curve(((618, 378), (628, 383), (638, 378)), th: 1.0pt, col: "#5a3a2a")
    // 吻基部两侧小突起（下唇须）
    line(600, 390, 590, 400, th: 1.6pt, col: "#5a3a2a"); line(656, 390, 666, 400, th: 1.6pt, col: "#5a3a2a")
  }

  // ══════════════ 眼（一对深色圆眼）══════════════
  {
    for (ex, ey) in ((528, 178), (692, 178)) {
      draw.circle(P(ex, ey), radius: 21 * u, fill: rgb("#8a7a58"), stroke: (paint: rgb("#3a3220"), thickness: 1.2pt))
      draw.circle(P(ex, ey), radius: 12 * u, fill: rgb("#4a4030"), stroke: none)
      draw.circle(P(ex - 3, ey - 4), radius: 4 * u, fill: rgb("#c8b890"), stroke: none)
    }
  }

  // ══════════════ 第一、二触角（头顶前缘的一对分叉附肢）══════════════
  {
    // 左右各一，位于 (500..600, 95..150) 与 (660..760, 95..150)
    for sgn in (0, 1) {
      let s = if sgn == 0 { -1 } else { 1 }
      let bx = 628 + s * 38
      // 触角基（有褶皱的叶状）
      blob(((bx, 104), (bx + s * 34, 96), (bx + s * 62, 108), (bx + s * 52, 132), (bx + s * 22, 136), (bx, 124)), rgb("#c8b078"), rgb("#4a3a22"), 1.1pt)
      // 多分枝的触角叶（4–5 个指状突）
      curve(((bx + s * 30, 100), (bx + s * 40, 82), (bx + s * 50, 76)), th: 2.4pt, col: "#4a3a22")
      curve(((bx + s * 40, 94), (bx + s * 54, 80), (bx + s * 66, 84)), th: 2.2pt, col: "#4a3a22")
      curve(((bx + s * 50, 102), (bx + s * 68, 94), (bx + s * 80, 104)), th: 2.2pt, col: "#4a3a22")
      curve(((bx + s * 48, 112), (bx + s * 66, 116), (bx + s * 78, 128)), th: 2.2pt, col: "#4a3a22")
      // 触角表面小刺
      for j in range(0, 5) { line(bx + s * (34 + j * 7), 100, bx + s * (36 + j * 7), 90, th: 1.0pt, col: "#5a4a2a") }
    }
  }

  // ══════════════ 吸盘（一对，大而显著）══════════════
  {
    for (cx, cy) in ((452, 282), (802, 282)) {
      // 外环（厚缘）
      draw.circle(P(cx, cy), radius: 80 * u, fill: rgb("#c8b480"), stroke: (paint: rgb("#3a3220"), thickness: 1.8pt))
      // 环缘放射纹
      for j in range(0, 30) {
        let a = j / 30 * 6.2832
        line(cx + 66 * calc.cos(a), cy + 66 * calc.sin(a), cx + 78 * calc.cos(a), cy + 78 * calc.sin(a), th: 0.9pt, col: "#6a5a3a")
      }
      // 第二圈与漏斗内壁
      draw.circle(P(cx, cy), radius: 60 * u, fill: rgb("#d8c8a0"), stroke: (paint: rgb("#4a4028"), thickness: 1.4pt))
      draw.circle(P(cx, cy), radius: 43 * u, fill: rgb("#b89868"), stroke: (paint: rgb("#4a4028"), thickness: 1.2pt))
      // 内壁同心纹
      for rr in (52, 38, 30) {
        draw.circle(P(cx, cy), radius: rr * u, fill: none, stroke: (paint: rgb("#8a7448"), thickness: 0.8pt))
      }
      // 中央孔（偏向外侧，深色月牙）
      draw.circle(P(cx, cy), radius: 20 * u, fill: rgb("#e2d4b0"), stroke: (paint: rgb("#3a3220"), thickness: 1.4pt))
      draw.circle(P(cx + 4, cy - 3), radius: 11 * u, fill: rgb("#6a5a3a"), stroke: none)
      draw.circle(P(cx + 2, cy - 5), radius: 5 * u, fill: rgb("#c8b890"), stroke: none)
      // 吸盘外侧的弧形隆起（与头部相连的肌束）
      draw.arc(P(cx + 4, cy + 2), start: 200deg, stop: 340deg, radius: (84 * u, 84 * u), stroke: (paint: rgb("#8a7448"), thickness: 2.2pt))
      draw.arc(P(cx + 4, cy + 2), start: 200deg, stop: 340deg, radius: (92 * u, 92 * u), stroke: (paint: rgb("#b8a070"), thickness: 1.2pt))
    }
    // 两吸盘之间的头中央纵脊
    blob(((590, 200), (610, 190), (646, 190), (666, 200), (666, 330), (646, 340), (610, 340), (590, 330)), rgb("#d0b298"), rgb("#8a6e52"), 1.0pt)
    curve(((602, 210), (628, 200), (654, 210)), th: 1.0pt, col: "#8a6e52")
  }

  // ══════════════ 基板与上颌附肢（Basal plate）══════════════
  {
    for sgn in (0, 1) {
      let s = if sgn == 0 { -1 } else { 1 }
      let bx = 628 + s * 150
      // 基板：蝶形骨片
      blob(((bx - 52, 398), (bx - 8, 386), (bx + 36, 396), (bx + 52, 416), (bx + 42, 446), (bx + 14, 456), (bx - 16, 452), (bx - 42, 438)), rgb("#c8b078"), rgb("#3a3220"), 1.2pt)
      // 基板表面小孔/窝
      for j in range(0, 5) { draw.circle(P(bx - 24 + j * 13, 426 + calc.rem(j, 2) * 8), radius: 3 * u, fill: rgb("#8a7448"), stroke: none) }
      // 上颌（maxilla）分节叶片与刺
      blob(((bx - 22, 456), (bx + 2, 464), (bx + 10, 500), (bx - 2, 522), (bx - 20, 512), (bx - 28, 480)), rgb("#c0a46c"), rgb("#3a3220"), 1.2pt)
      // 羽状刺（5–6 根）
      for j in range(0, 6) {
        line(bx - 16 + j * 5, 512, bx - 20 + j * 5, 540 + calc.rem(j, 2) * 8, th: 1.2pt, col: "#3a3220")
        line(bx - 18 + j * 5, 526, bx - 26 + j * 5, 534, th: 0.8pt, col: "#3a3220")
        line(bx - 16 + j * 5, 526, bx - 10 + j * 5, 536, th: 0.8pt, col: "#3a3220")
      }
      // 弯曲的爪状附肢（基板外侧）
      curve(((bx + s * 50, 430), (bx + s * 78, 450), (bx + s * 86, 490), (bx + s * 74, 530)), th: 7pt, col: "#3a3220")
      curve(((bx + s * 50, 430), (bx + s * 78, 450), (bx + s * 86, 490), (bx + s * 74, 530)), th: 4.5pt, col: "#c8ac70")
    }
  }

  // ══════════════ 胸肢（4 对，分节，末端带羽状刚毛与弯爪）══════════════
  {
    // 单条附肢：side = -1 左 / +1 右；base y 为起点；s 为尺度
    let limb(side, y0, s: 1.0, long: false) = {
      // 各节位置（左肢用负 side，右肢镜像）
      let pts = ((510, y0), (455, y0 + 16), (410, y0 + 48), (372, y0 + 88), (352, y0 + 130))
      let p = if side == 1 { pts.map(q => (1264 - q.at(0), q.at(1))) } else { pts }
      // 4 个粗壮节片（圆角矩形沿链）
      for i in range(0, 4) {
        let a = p.at(i); let b = p.at(i + 1)
        let mx = (a.at(0) + b.at(0)) / 2; let my = (a.at(1) + b.at(1)) / 2
        let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
        // 用短粗线画节片（深色描边 + 橄榄色填充 + 高光）
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 26pt * s, col: "#3a3220")
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 21pt * s, col: "#b8a26a")
        line(a.at(0), a.at(1), b.at(0), b.at(1), th: 12pt * s, col: "#cfba82")
        // 节间关节线
        line(mx - 6 * calc.sin(ang), my + 6 * calc.cos(ang), mx + 6 * calc.sin(ang), my - 6 * calc.cos(ang), th: 1.2pt, col: "#3a3220")
      }
      // 末端弯爪（镰刀形，内缘密生梳状细毛）
      let tipBase = p.at(4)
      let tip = if side == 1 { (1264 - 352, y0 + 196) } else { (352, y0 + 196) }
      let mid = ((tipBase.at(0) + tip.at(0)) / 2 + side * 22, (tipBase.at(1) + tip.at(1)) / 2 - 16)
      curve((tipBase, mid, tip), th: 9pt * s, col: "#3a3220")
      curve((tipBase, mid, tip), th: 5.5pt * s, col: "#8a7448")
      // 梳状细毛（位于爪内侧弧）
      for j in range(0, 16) {
        let t = j / 16
        let px = tipBase.at(0) + (tip.at(0) - tipBase.at(0)) * t + side * (18 - 30 * t * t)
        let py = tipBase.at(1) + (tip.at(1) - tipBase.at(1)) * t - 14 * calc.sin(t * 3.14)
        line(px, py, px + side * 14, py + 4, th: 0.9pt, col: "#3a3220")
      }
      // 羽状游泳刚毛（外肢/内肢的羽状毛束，位于腿下缘）
      for j in range(0, 9) {
        let bx = (if side == 1 { 1264 - 470 } else { 470 }) - side * 12 + side * j * 8
        let by = y0 + 80 + j * 3
        curve(((bx, by), (bx + side * 10, by + 26), (bx + side * 4, by + 56)), th: 2.4pt, col: "#3a3220")
        curve(((bx, by), (bx + side * 10, by + 26), (bx + side * 4, by + 56)), th: 1.2pt, col: "#d8ccb0")
        for k in range(0, 7) {
          let t = (k + 1) / 8
          line(bx + side * 10 * t, by + 36 * t, bx + side * 22, by + 36 * t + 2, th: 0.7pt, col: "#3a3220")
        }
      }
    }
    // 4 对：自上而下 y ≈ 480, 565, 645, 720
    limb(-1, 478, s: 1.0)
    limb(1, 478, s: 1.0)
    limb(-1, 560, s: 1.0)
    limb(1, 560, s: 1.0)
    limb(-1, 638, s: 0.98)
    limb(1, 638, s: 0.98)
    limb(-1, 712, s: 0.95)
    limb(1, 712, s: 0.95)
    // 胸肢之间的胸部体节（横向弧线与点刻）
    for j in range(0, 4) {
      let yy = 560 + j * 64
      curve(((520, yy), (628, yy + 16), (740, yy)), th: 1.0pt, col: "#a67a68")
    }
    // 胸部中央点刻（小 V 形/短划，成排）
    for r in range(0, 8) {
      for c in range(0, 12) {
        let x = 548 + c * 14 + calc.rem(r, 2) * 6
        let y = 565 + r * 24 + 4 * calc.sin(c * 0.4 + r)
        if y < 770 { line(x, y, x + 2, y + 5, th: 0.8pt, col: "#9a6a58") }
      }
    }
  }

  // ══════════════ 游泳叶（Natatory lobe）与腹部 ══════════════
  {
    // 游泳叶（腹部前侧的一对叶状突起，边缘具羽状毛）
    for sgn in (0, 1) {
      let s = if sgn == 0 { -1 } else { 1 }
      let bx = 628 + s * 42
      blob(((bx, 822), (bx + s * 34, 800), (bx + s * 66, 808), (bx + s * 76, 836), (bx + s * 58, 862), (bx + s * 20, 868)), rgb("#c8b488"), rgb("#3a3220"), 1.2pt)
      // 叶缘羽状毛
      for j in range(0, 12) {
        let px = bx + s * (26 + j * 4); let py = 850 + 8 * calc.sin(j / 12 * 3.14)
        line(px, py, px + s * 6, py + 18, th: 1.0pt, col: "#3a3220")
        line(px, py, px + s * 12, py + 12, th: 0.7pt, col: "#3a3220")
      }
    }
    // 腹部两叶（自 y 820 向下至 1097）
    let lobeL = ((510, 860), (548, 828), (600, 818), (628, 838), (628, 880), (620, 980), (606, 1070), (580, 1095), (545, 1086), (516, 1030), (498, 950), (500, 900))
    let lobeR = ((746, 860), (708, 828), (656, 818), (630, 838), (630, 880), (638, 980), (652, 1070), (678, 1095), (712, 1086), (742, 1030), (760, 950), (758, 900))
    blob(lobeL, rgb("#c8b090"), rgb("#3a3220"), 1.4pt)
    blob(lobeR, rgb("#c8b090"), rgb("#3a3220"), 1.4pt)
    // 中央纵沟（两叶之间）
    curve(((630, 840), (632, 950), (630, 1060), (628, 1094)), th: 1.4pt, col: "#4a3a24")
    // 腹部表面细点与暗斑（精巢）
    for j in range(0, 26) {
      let px = 515 + calc.rem(j * 37, 110); let py = 880 + calc.rem(j * 23, 180)
      if px < 625 { draw.circle(P(px, py), radius: 2.2 * u, fill: rgb("#8a7a5a"), stroke: none) }
      draw.circle(P(1260 - px, py), radius: 2.2 * u, fill: rgb("#8a7a5a"), stroke: none)
    }
    for (ex, ey) in ((578, 858), (700, 858)) {
      draw.circle(P(ex, ey), radius: 18 * u, fill: rgb("#7a6a4a"), stroke: (paint: rgb("#3a3220"), thickness: 1.0pt))
      draw.circle(P(ex, ey), radius: 9 * u, fill: rgb("#4a4030"), stroke: none)
    }
    // 腹部轮廓内部亮面
    draw.circle(P(565, 960), radius: (42 * u, 70 * u), fill: rgb("#e0d0b040"), stroke: none)
    draw.circle(P(694, 960), radius: (42 * u, 70 * u), fill: rgb("#e0d0b040"), stroke: none)
  }

  // ══════════════ 左侧标注 ══════════════
  {
    T(284, 80, [眼], size: 11pt)
    lead(338, 88, 505, 163)
    T(100, 180, [口前丝], size: 11pt)
    lead(306, 192, 628, 215)
    T(118, 376, [呼吸区], size: 11pt)
    lead(190, 400, 374, 364)
    lead(178, 424, 330, 440)
    T(64, 510, [基板], size: 11pt)
    lead(172, 514, 502, 464)
    T(212, 786, [游泳叶], size: 11pt)
    lead(320, 792, 560, 822)
    T(238, 982, [腹部], size: 11pt)
    lead(310, 986, 565, 1020)
  }
  // ══════════════ 右侧标注 ══════════════
  {
  T(1240, 20, [第一触角（A1）], size: 11pt, anchor: "east")
  lead(956, 26, 702, 98)
  T(1240, 120, [第二触角（A2）], size: 11pt, anchor: "east")
  lead(956, 128, 768, 132)
    T(1066, 300, [吸盘], size: 11pt, anchor: "start")
    lead(1062, 306, 818, 282)
    T(1082, 464, [吻], size: 11pt, anchor: "start")
    lead(1080, 468, 644, 382)
    // 胸肢花括号（右侧）
    curve(((972, 680), (990, 684), (992, 700), (980, 750), (992, 800), (982, 825), (962, 832)), th: 1.8pt, col: "#1a1a1a", n: 6)
  T(1022, 816, [胸肢], size: 11pt, anchor: "start")
    draw.line(P(1018, 806), P(986, 786), stroke: (paint: rgb("#1a1a1a"), thickness: 1.2pt))
    T(918, 980, [精巢], size: 11pt, anchor: "start")
    lead(912, 976, 686, 908)
  }
})
