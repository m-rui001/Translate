// ── 图 7.6 物候与种群同步性（Phenological- and population synchrony）──────
// 左图（低海拔）：时间/气候变量 N 的两条钟形分布曲线 T（珊瑚红）与 C（靛蓝）
// 大幅重叠，下方"危险区（Danger Zone）"色带很宽；左下方为低海拔池塘：蝌蚪与
// 成蛙同处一池，背景山坡自左向右升高（青绿坡面 + 土黄/灰/深蓝地层）。
// 右图（高海拔）：T 与 C 两条曲线仅略错开，箭头自 T 指向 C，表示物候错配；
// 危险区较窄；右下方高海拔池塘中蝌蚪与成蛙并存，标注"High altitude / Low altitude"。
// 原图 1250×1225，坐标沿用原图像素（左上原点）。
#set page(width: 14.6cm, height: 14.32cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1225
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -13.72cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────────────────
  let C(c) = if type(c) == str { rgb(c) } else { c }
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
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: if sc == none { none } else { (paint: C(sc), thickness: th) }, ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let sline(x1, y1, x2, y2, th: 1pt, col: black) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let tri(pts, col, th: 1.8pt, fill: white) = draw.line(close: true, fill: fill, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)
  // 高斯钟形曲线 y = base - A*exp(-0.5*((x-mu)/sig)^2)
  let bell-y(x, mu, sig, A, base) = base - A * calc.exp(-0.5 * calc.pow((x - mu) / sig, 2))
  let gauss-pts(mu, sig, A, base, n: 48) = {
    let pts = ((mu - 3 * sig, base),)
    for k in range(0, n + 1) {
      let x = mu - 3 * sig + k * (6 * sig / n)
      pts.push((x, bell-y(x, mu, sig, A, base)))
    }
    pts.push((mu + 3 * sig, base))
    pts
  }

  // ── 标题（两行）───────────────────────────────────────────────────────
  T(594, 28, [物候同步与种群], size: 12.2pt, weight: "bold")
  T(588, 78, [同步], size: 12.2pt, weight: "bold")

  // ── 通用：一个 N-T-C 同步性曲线图 + 危险区色带 ─────────────────────────
  let ink = rgb("#171717")
  let coral = rgb("#e4665e")
  let indigo = rgb("#5a5a8a")
  let maroon = rgb("#6a3a4a")
  let sync-graph(ax, base, ax-right, mu1, mu2, sig, A, top, dashes, bar-x0, bar-x1, b1, b2, bar-y0, bar-y1, label-x) = {
    // 坐标轴
    sline(ax, top, ax, base, th: 3pt, col: ink)
    sline(ax - 2, base, ax-right, base, th: 3pt, col: ink)
    // T 曲线（珊瑚红）
    draw.line(close: true, fill: coral, stroke: (paint: ink, thickness: 3pt), ..gauss-pts(mu1, sig, A, base).map(p => P(p.at(0), p.at(1))))
    // C 曲线（靛蓝）
    draw.line(close: true, fill: indigo, stroke: (paint: ink, thickness: 3pt), ..gauss-pts(mu2, sig, A, base).map(p => P(p.at(0), p.at(1))))
    // 两曲线重叠区（深绛红，取两条曲线较小值以下、基线以上区域）
    let ov = ()
    for k in range(0, 61) {
      let x = (mu1 + mu2) / 2 - 2.2 * sig + k * (4.4 * sig / 60)
      let y1 = bell-y(x, mu1, sig, A, base); let y2 = bell-y(x, mu2, sig, A, base)
      let y = if y1 > 0.5 and y2 > 0.5 { calc.max(y1, y2) } else { none }
      if y != none { ov.push((x, y)) }
    }
    if ov.len() > 2 {
      let poly = ov + ((ov.last().at(0), base), (ov.first().at(0), base))
      draw.line(close: true, fill: maroon, stroke: none, ..poly.map(p => P(p.at(0), p.at(1))))
    }
    // 红色虚线（自曲线基线向下连到危险区色带）
    for dx in dashes {
      // 用短线段模拟虚线（粗圆头）
      for k in range(0, 4) {
        let yy = base + 14 + k * ((bar-y0 - 8 - base - 14) / 3.4)
        draw.line(P(dx, yy), P(dx, yy + 14), stroke: (paint: coral, thickness: 4.2pt))
      }
    }
    // 危险区色带（三段：珊瑚红 / 深绛红 / 靛蓝）
    draw.rect(P(bar-x0, bar-y0), P(b1, bar-y1), fill: coral, stroke: (paint: ink, thickness: 2.6pt))
    draw.rect(P(b1, bar-y0), P(b2, bar-y1), fill: maroon, stroke: (paint: ink, thickness: 2.6pt))
    draw.rect(P(b2, bar-y0), P(bar-x1, bar-y1), fill: indigo, stroke: (paint: ink, thickness: 2.6pt))
    T(label-x, (bar-y0 + bar-y1) / 2 + 1, [危险区], size: 10pt, fill: white, weight: "bold")
  }

  // ══════════════ 左侧：低海拔同步性曲线图 ═════════════════════════════
  sync-graph(22, 886, 505, 202, 273, 33, 330, 541, (138, 356), 45, 459, 138, 356, 962, 1000, 247)
  T(16, 505, [N], size: 14pt, weight: "bold")
  T(204, 502, [T], size: 14pt, weight: "bold")
  T(275, 502, [C], size: 14pt, weight: "bold")

  // ══════════════ 右侧：高海拔同步性曲线图 + T→C 箭头 ══════════════════
  sync-graph(771, 542, 1248, 913, 1045, 44, 330, 192, (913, 1061), 796, 1217, 909, 1067, 620, 652, 988)
  T(765, 163, [N], size: 14pt, weight: "bold")
  T(915, 162, [T], size: 14pt, weight: "bold")
  T(1045, 163, [C], size: 14pt, weight: "bold")
  // T → C 黑色箭头（白底空心三角头）
  sline(938, 229, 988, 229, th: 2.6pt, col: ink)
  tri(((988, 216), (988, 242), (1012, 229)), ink, th: 2.6pt)

  // ══════════════ 地形：山坡与地层（青绿坡面、土黄、灰、深蓝地层）════════
  {
    let teal-hill = rgb("#2a9d8f")
    let teal-dark = rgb("#1f7a70")
    let sand = rgb("#d9b768")
    let grey = rgb("#6a6f6e")
    let navy = rgb("#1b2434")
    // 坡面上缘（自左低向右高，中部右侧为高海拔平台）
    let hill = ((0, 1022), (120, 1034), (280, 1058), (380, 1050), (470, 995), (530, 900), (570, 780), (610, 705), (660, 675), (740, 668), (820, 680), (900, 676), (1000, 676), (1100, 690), (1200, 700), (1250, 712))
    // 土黄地层上缘（沿坡脚延伸，左低右高）
    let tan = ((0, 1095), (150, 1112), (300, 1128), (450, 1132), (560, 1110), (640, 1050), (700, 960), (760, 860), (820, 800), (900, 788), (1000, 796), (1120, 808), (1250, 828))
    let gray = tan.map(p => (p.at(0), p.at(1) + 34))
    let navy-top = tan.map(p => (p.at(0), p.at(1) + 64))
    // 青绿坡面：沿坡顶向右，再沿土黄上缘折返
    draw.line(close: true, fill: teal-hill, stroke: none, ..cr(hill, closed: false, n: 10), ..cr(tan.rev(), closed: false, n: 10))
    // 土黄地层（tan 与 tan+34 之间）
    draw.line(close: true, fill: sand, stroke: none, ..cr(tan, closed: false, n: 10), ..cr(gray.rev(), closed: false, n: 10))
    // 灰层（+34 到 +64）
    draw.line(close: true, fill: grey, stroke: none, ..cr(gray, closed: false, n: 10), ..cr(navy-top.rev(), closed: false, n: 10))
    // 深蓝地层（灰层之下到底边）
    draw.line(close: true, fill: navy, stroke: none, ..cr(navy-top, closed: false, n: 10), P(1250, 1225), P(0, 1225))
    // 青绿坡面内侧的深青色带（沿坡脚）
    curve(((0, 1078), (120, 1094), (300, 1108), (450, 1112), (560, 1090), (640, 1030), (700, 940), (760, 840), (820, 784)), th: 5pt, col: teal-dark, n: 10)

    // ── 池塘水面（左右两处浅蓝洼地，压在坡面上）────────────────────────
    blob(((0, 1012), (120, 1012), (260, 1018), (380, 1028), (432, 1046), (400, 1068), (310, 1078), (200, 1066), (80, 1048), (0, 1040)), rgb("#d8eef2"), none, 0pt, n: 10)
    blob(((0, 1030), (100, 1040), (240, 1058), (350, 1068), (360, 1076), (250, 1080), (120, 1066), (0, 1050)), rgb("#b9dde4"), none, 0pt, n: 8)
    blob(((790, 684), (880, 680), (980, 684), (1080, 692), (1170, 702), (1184, 714), (1120, 728), (1040, 742), (950, 748), (870, 740), (820, 718)), rgb("#cfe8ec"), none, 0pt, n: 10)
    blob(((850, 712), (920, 700), (1010, 704), (1100, 712), (1130, 726), (1040, 742), (950, 746), (890, 736)), rgb("#b4dbe2"), none, 0pt, n: 8)
  }

  // ══════════════ 动物：蝌蚪与成蛙（4 只）+ 坡面植物 ══════════════════
  {
    let ink = rgb("#171717")
    let teal = rgb("#4ab8b4")
    let teal-d = rgb("#2f9c98")
    // 蝌蚪：椭圆形头体 + 波浪尾（青绿、黑描边、白眼珠）
    let tadpole(x, y, s) = {
      // 尾巴（波浪）
      let tail = ((x - 10 * s, y), (x - 40 * s, y - 2 * s), (x - 66 * s, y + 6 * s), (x - 92 * s, y - 2 * s))
      curve(tail, th: 5 * s * u, col: ink, n: 10)
      curve(tail, th: 2.6 * s * u, col: rgb("#cfeef0"), n: 10)
      // 头体
      blob(((x - 6 * s, y - 12 * s), (x + 18 * s, y - 16 * s), (x + 36 * s, y - 8 * s), (x + 38 * s, y + 4 * s), (x + 26 * s, y + 14 * s), (x + 4 * s, y + 12 * s), (x - 10 * s, y + 4 * s)), teal, ink, 2.2pt, n: 8)
      // 眼
      draw.circle(P(x + 22 * s, y - 4 * s), radius: 5.5 * s * u, fill: white, stroke: (paint: ink, thickness: 1.6pt))
      dott(x + 23 * s, y - 4 * s, 2.4 * s, ink)
      // 腹面浅色
      curve(((x - 2 * s, y + 6 * s), (x + 14 * s, y + 9 * s), (x + 28 * s, y + 6 * s)), th: 3 * s * u, col: rgb("#9adcd8"), n: 6)
    }
    // 蛙：侧坐姿态（青绿体、黑描边、白眼、折叠后肢）
    let frog(x, y, s) = {
      // 后肢（折叠的粗大腿 + 脚）
      blob(((x - 40 * s, y + 4 * s), (x - 58 * s, y - 2 * s), (x - 74 * s, y + 8 * s), (x - 82 * s, y + 24 * s), (x - 70 * s, y + 34 * s), (x - 50 * s, y + 32 * s), (x - 36 * s, y + 24 * s)), teal, ink, 2.2pt, n: 8)
      // 脚趾
      for k in range(0, 3) { sline(x - 80 * s + k * 10 * s, y + 30 * s, x - 86 * s + k * 12 * s, y + 40 * s, th: 2.2pt, col: ink) }
      // 躯干
      blob(((x - 34 * s, y - 12 * s), (x - 10 * s, y - 26 * s), (x + 22 * s, y - 26 * s), (x + 44 * s, y - 14 * s), (x + 48 * s, y + 4 * s), (x + 34 * s, y + 20 * s), (x + 6 * s, y + 24 * s), (x - 18 * s, y + 20 * s), (x - 34 * s, y + 8 * s)), teal, ink, 2.2pt, n: 10)
      // 背斑
      curve(((x - 12 * s, y - 8 * s), (x + 2 * s, y - 4 * s), (x + 16 * s, y - 8 * s)), th: 3.4 * s * u, col: teal-d, n: 6)
      // 头部隆起 + 眼
      blob(((x + 18 * s, y - 28 * s), (x + 40 * s, y - 34 * s), (x + 58 * s, y - 26 * s), (x + 62 * s, y - 10 * s), (x + 52 * s, y + 2 * s), (x + 34 * s, y + 2 * s)), teal, ink, 2.2pt, n: 8)
      draw.circle(P(x + 44 * s, y - 20 * s), radius: 7 * s * u, fill: white, stroke: (paint: ink, thickness: 1.7pt))
      dott(x + 46 * s, y - 20 * s, 3 * s, ink)
      // 前肢
      curve(((x + 22 * s, y + 14 * s), (x + 30 * s, y + 26 * s), (x + 42 * s, y + 32 * s)), th: 2.6 * s * u, col: ink, n: 6)
      curve(((x + 42 * s, y + 32 * s), (x + 54 * s, y + 30 * s)), th: 2.2 * s * u, col: ink, n: 4)
    }
    // 低海拔池塘（左）：蝌蚪 1 只 + 成蛙 1 只
    tadpole(62, 1048, 0.78)
    frog(366, 1062, 0.95)
    // 高海拔池塘（右）：蝌蚪 1 只 + 成蛙 1 只（池中）+ 1 只（坡顶）
    tadpole(862, 698, 0.52)
    frog(1140, 712, 0.62)
    frog(1222, 668, 0.5)

    // 坡面植物（深绿三叶小灌木）
    let plant(x, y, s) = {
      for (dx, dy, tx, ty) in ((-8, 0, -18, -30), (0, 0, -2, -38), (8, 0, 18, -28)) {
        blob(((x + (dx - 6) * s, y + dy * s), (x + (dx + 6) * s, y + dy * s), (x + (tx + 8) * s, y + (ty + 14) * s), (x + tx * s, y + ty * s), (x + (tx - 8) * s, y + (ty + 14) * s)), rgb("#1f6b5c"), rgb("#123c34"), 2.0pt, n: 6)
      }
      blob(((x - 16 * s, y + 2 * s), (x - 4 * s, y - 6 * s), (x + 10 * s, y - 4 * s), (x + 20 * s, y + 4 * s), (x + 4 * s, y + 10 * s), (x - 10 * s, y + 10 * s)), rgb("#1a5a4e"), rgb("#123c34"), 2.0pt, n: 6)
    }
    plant(494, 1012, 0.72)
    plant(592, 992, 0.62)
    plant(1236, 700, 0.55)
  }

  // ══════════════ 海拔标注："High altitude / Low altitude" 与白色括号 ═════
  T(1206, 778, [高海拔], size: 11.5pt, fill: white, weight: "bold", anchor: "east")
  T(1206, 1008, [低海拔], size: 11.5pt, fill: white, weight: "bold", anchor: "east")
  // 白色竖向括号（上下两端各向左折一小段）
  sline(1234, 770, 1234, 1018, th: 3pt, col: white)
  sline(1214, 770, 1234, 770, th: 3pt, col: white)
  sline(1214, 1018, 1234, 1018, th: 3pt, col: white)
})
