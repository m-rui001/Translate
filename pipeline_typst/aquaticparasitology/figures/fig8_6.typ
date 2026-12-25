// ── 图 8.6  高多样性海藻林与低多样性「海胆荒漠」之间的循环转变 ──
// 原图 1250×1150：上半为高多样性群落（Laminaria hyperborea 海藻林 + 少量海胆），
// 下半为低多样性群落（Strongylocentrotus droebachiensis 海胆荒漠 + 线虫
// Echinomermella matsi 感染）；中间粗横线分隔两种状态，五个空心箭头构成循环。
// 坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.1cm, height: 12.1cm, margin: 0.3cm)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1150
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色
#let cTeal = rgb("#2bb7b3")      // 海带叶片与线虫体色
#let cPurple = rgb("#615489")    // 海胆（正常）
#let cRed = rgb("#eb6e6c")       // 海胆（被感染/病变）
#let cInner = rgb("#2d6f6b")     // 线虫体中线点纹

#let T(x, y, body, size: 10pt, weight: "regular", style: "normal") = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, body),
  anchor: "center",
)

// Catmull-Rom 样条采样：把少量控制点变成平滑折线
#let cr(pts, closed: false, n: 8) = {
  let out = ()
  let m = pts.len()
  let rng = if closed { range(m) } else { range(m - 1) }
  for i in rng {
    let p0 = if i == 0 { if closed { pts.at(m - 1) } else { pts.at(0) } } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = if i == m - 1 { if closed { pts.at(0) } else { pts.at(m - 1) } } else { pts.at(i + 1) }
    let p3 = if i + 2 >= m { if closed { pts.at(calc.rem(i + 2, m)) } else { pts.at(m - 1) } } else { pts.at(i + 2) }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}

// 平滑曲线描边（蠕虫身体等）
#let worm(path, th_black: 5.4pt, th_color: 3.6pt, dot: true) = {
  let sp = cr(path, closed: false, n: 10)
  let pts = sp.map(p => P(p.at(0), p.at(1)))
  draw.line(..pts, stroke: (paint: black, thickness: th_black, cap: "round", join: "round"))
  draw.line(..pts, stroke: (paint: cTeal, thickness: th_color, cap: "round", join: "round"))
  if dot {
    draw.line(..pts, stroke: (paint: cInner, thickness: 0.8pt, dash: (1.6pt, 1.8pt), cap: "round"))
  }
}

// ── 海带：波状叶片 + 白色高光条 + 白色固着器 ──────────────────
// xbase 基部 x；ybase 固着器上缘 y；ytop 叶尖 y；amp 波幅；phase 相位；
// wmax 叶片半宽；xtip 叶尖相对基部的横向偏移
#let kelp(xbase, ybase, ytop, amp: 12, phase: 0.6, wmax: 17, xtip: 4) = {
  let n = 18
  let left = ()
  let right = ()
  let mid = ()
  for k in range(n + 1) {
    let t = k / n
    let y = ybase + (ytop - ybase) * t
    let xc = xbase + xtip * t + amp * calc.sin(2 * calc.pi * 1.5 * t + phase) * calc.sin(calc.pi * t)
    let hw = wmax * (0.22 + 0.78 * calc.pow(calc.sin(calc.pi * (0.06 + 0.88 * t)), 0.65))
    left.push((xc - hw, y))
    right.push((xc + hw, y))
    mid.push((xc, y))
  }
  let outline = cr(left + right.rev(), closed: true, n: 4)
  draw.line(
    ..outline.map(p => P(p.at(0), p.at(1))),
    close: true, fill: cTeal, stroke: (paint: black, thickness: 1.4pt, join: "round"),
  )
  // 沿叶片内侧的白色高光条（略偏向中心右侧）
  let hi = mid.slice(1, n - 1).map(p => (p.at(0) + 3, p.at(1)))
  draw.line(..cr(hi, closed: false, n: 3).map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 1.8pt, cap: "round", join: "round"))
  // 固着器：白底黑边椭圆（基部覆盖叶片下端）
  let hold = ()
  for i in range(24) {
    let a = i * 15deg
    hold.push((xbase + 27 * calc.cos(a), ybase + 10 + 11 * calc.sin(a)))
  }
  draw.line(..hold.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: black, thickness: 1.6pt))
}

// ── 海胆：带尖刺的圆顶 + 体表小点 ─────────────────────────────
#let urchin(cx, cy, fill) = {
  let pts = ((cx - 15.5, cy + 11), (cx + 15.5, cy + 11))
  for i in range(11) {
    let a = i * 18deg
    let r = if calc.even(i) { 17.5 } else { 21 }
    pts.push((cx + r * calc.cos(a), cy + 8.5 - r * calc.sin(a) * 0.95))
  }
  pts.push((cx - 15.5, cy + 11))
  draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))), close: true,
    fill: fill, stroke: (paint: black, thickness: 1.4pt, join: "round"),
  )
  // 体表小点（5 个，沿圆顶排列）
  for i in range(5) {
    let a = 30deg + i * 30deg
    draw.circle(P(cx + 11 * calc.cos(a), cy + 4 - 10 * calc.sin(a)), radius: 1.4 * u, fill: black, stroke: none)
  }
}

// ── 空心箭头头部：从尖端 tip 沿 angle 方向反向张开两翼 ─────────
#let arrow-head(tip, angle, size: 32, spread: 24deg, th: 1.2pt) = {
  let (tx, ty) = tip
  let a1 = angle + 180deg + spread
  let a2 = angle + 180deg - spread
  let w1 = (tx + size * calc.cos(a1), ty + size * calc.sin(a1))
  let w2 = (tx + size * calc.cos(a2), ty + size * calc.sin(a2))
  draw.line(P(tx, ty), P(w1.at(0), w1.at(1)), P(w2.at(0), w2.at(1)), P(tx, ty), stroke: (paint: black, thickness: th, join: "miter"))
}

// ── 弯曲箭头：三次贝塞尔箭杆 + 空心箭头头部 ───────────────────
#let curve-arrow(p0, p1, p2, p3, tip, angle, size: 32, spread: 24deg, th: 1.2pt) = {
  draw.bezier(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: black, thickness: th))
  arrow-head(tip, angle, size: size, spread: spread, th: th)
}

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -11.5cm), fill: white, stroke: none)

  // ── 状态分界粗横线（y=545，x 3–1247）──────────────────────────
  draw.line(P(3, 545), P(1247, 545), stroke: (paint: black, thickness: 2.0pt))

  // ── 循环箭头（先画箭杆与头部，生物图案覆盖其上）──────────────
  // 左下 → 左上（海藻林恢复）
  curve-arrow((108, 540), (108, 380), (200, 220), (342, 152), (350, 148), -37deg)
  // 顶部 → 右侧（海胆增多、啃食海带）
  curve-arrow((632, 104), (750, 108), (860, 160), (924, 270), (938, 282), 60deg)
  // 右侧 → 底部（Echinomermella 感染导致海胆大量死亡）
  curve-arrow((1008, 548), (1010, 600), (1006, 655), (1000, 698), (1000, 706), 97deg, size: 33, spread: 21deg)
  // 底部 → 左下（海胆减少、海带重新定居）
  curve-arrow((900, 896), (850, 926), (800, 958), (774, 982), (768, 986), 139deg)
  // 左上（海带减少）→ 左下（低多样性）
  curve-arrow((344, 986), (262, 950), (192, 886), (164, 822), (161, 816), -114deg)

  // ══════════════════ 上半：高多样性（海藻林）══════════════════
  // 海带：顶部中央三株（Laminaria hyperborea）
  kelp(432, 210, 62, amp: 11, phase: 0.4, wmax: 16, xtip: -2)
  kelp(498, 210, 10, amp: 12, phase: 2.6, wmax: 18, xtip: 4)
  kelp(574, 210, 58, amp: 10, phase: 4.4, wmax: 16, xtip: 6)
  // 右侧两株较小海带
  kelp(818, 487, 300, amp: 10, phase: 0.8, wmax: 15, xtip: 2)
  kelp(891, 487, 350, amp: 9, phase: 3.2, wmax: 14, xtip: 5)
  // 海胆：顶部中央 2 只，右侧 2×4 只
  for x in (647, 708) { urchin(x, 217, cPurple) }
  for y in (303, 357) {
    for x in (957, 1018, 1078, 1139) { urchin(x, y, cPurple) }
  }
  // 顶部右侧线虫（两条）
  worm(((1078, 580), (1095, 588), (1112, 584), (1128, 574), (1142, 570), (1156, 577), (1165, 592), (1174, 606), (1188, 612), (1204, 610), (1218, 602), (1228, 598)), th_black: 4.6pt, th_color: 3.0pt)
  worm(((1178, 636), (1160, 628), (1138, 626), (1118, 632), (1104, 646), (1098, 665), (1104, 683), (1120, 692), (1140, 695), (1152, 707), (1150, 724), (1135, 735), (1112, 736), (1092, 728), (1078, 711), (1068, 692), (1058, 676), (1044, 670), (1038, 654), (1048, 645)), th_black: 4.6pt, th_color: 3.0pt)

  // 文字标注
  T(484, 266, [Laminaria], size: 10.5pt, style: "italic")
  T(492, 297, [hyperborea], size: 10.5pt, style: "italic")
  T(1085, 468, [Strongylocentrotus], size: 9.5pt, style: "italic")
  T(1087, 498, [droebachiensis], size: 9.5pt, style: "italic")
  T(556, 492, [高多样性], size: 13.5pt, weight: "bold")

  // ══════════════════ 下半：低多样性（海胆荒漠）══════════════════
  // 左侧两株残存海带
  kelp(110, 770, 582, amp: 10, phase: 0.5, wmax: 15, xtip: 2)
  kelp(182, 770, 632, amp: 9, phase: 3.4, wmax: 14, xtip: 4)
  // 左下单只正常海胆
  urchin(257, 769, cPurple)
  // 右侧 5×3 海胆（前 2 只被感染呈红色，上方有 †；第三行最右 1 只紫色混入）
  for y in (774, 828, 882) {
    for x in (946, 1007, 1068, 1128, 1189) {
      let infected = y == 774 and x < 1010
      urchin(x, y, if infected { cRed } else { cPurple })
    }
  }
  // 底部中央 5×3 海胆群（红色居多，最末一只紫色）
  for y in (963, 1017, 1072) {
    for x in (456, 516, 577, 637, 698) {
      let purple = y == 1072 and x == 698
      urchin(x, y, if purple { cPurple } else { cRed })
    }
  }
  // † 死亡标记：右侧两只感染海胆上方的小 †，底部左侧大 †
  let dagger(x, y, h: 22, w: 7) = {
    draw.line(P(x, y - h / 2), P(x, y + h / 2), stroke: (paint: black, thickness: 1.8pt, cap: "round"))
    draw.line(P(x - w, y - h / 6), P(x + w, y - h / 6), stroke: (paint: black, thickness: 1.8pt, cap: "round"))
  }
  dagger(940, 741, h: 20, w: 6.5)
  dagger(999, 741, h: 20, w: 6.5)
  dagger(390, 1037, h: 34, w: 10)

  // 右下角线虫团（多条打结的 Echinomermella matsi）
  worm(((918, 968), (930, 938), (952, 918), (982, 914), (1008, 930), (1010, 958), (986, 966), (966, 948), (972, 926), (1000, 920), (1028, 936), (1044, 962), (1032, 988), (1004, 996), (980, 978)), th_black: 5.0pt, th_color: 3.2pt)
  worm(((892, 962), (904, 990), (932, 1002), (962, 994), (980, 972), (1002, 966), (1028, 976), (1040, 1000), (1028, 1030), (998, 1042), (968, 1032), (960, 1008), (984, 1002)), th_black: 5.0pt, th_color: 3.2pt)
  worm(((882, 1010), (902, 1032), (932, 1040), (952, 1060), (948, 1082), (920, 1086), (900, 1064), (912, 1044), (944, 1040), (978, 1050), (1000, 1068), (1024, 1078), (1052, 1066), (1058, 1038), (1040, 1016), (1010, 1014), (992, 1034)), th_black: 5.0pt, th_color: 3.2pt)
  worm(((890, 1040), (878, 1066), (896, 1086), (926, 1082), (942, 1060), (970, 1058), (986, 1082), (1010, 1084)), th_black: 5.0pt, th_color: 3.2pt)
  worm(((920, 928), (942, 916), (968, 928), (970, 952), (944, 962), (926, 946), (940, 932), (964, 930)), th_black: 5.0pt, th_color: 3.2pt)
  worm(((1040, 950), (1062, 932), (1086, 944), (1080, 968), (1056, 972), (1044, 990), (1060, 1008)), th_black: 5.0pt, th_color: 3.2pt)

  T(962, 1104, [Echinomermella], size: 10.5pt, style: "italic")
  T(906, 1136, [matsi], size: 10.5pt, style: "italic")
  T(550, 593, [低多样性], size: 13.5pt, weight: "bold")
})
