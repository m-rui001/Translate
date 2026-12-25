// ── 图 6.26 蜱在企鹅种群中的生活史与栖息地循环 ───────────────────────────
// 上方：3 只帝企鹅（成鸟与幼鸟）站立，右侧企鹅体侧的小红圈引出大圆形放大图
// （红色圆圈）：企鹅腹面皮肤/羽毛缝隙中附着 3 只不同大小的蜱。
// 中部灰框：2（幼蜱，浅色小体型）、5（若蜱，中等体型）、6（雌蜱 ♀，红褐色大个体）。
// 右侧蓝圈 7：雄蜱（♂，深褐色，足粗壮）。
// 左下青色圈 1：成堆的蜱卵；下方中央 4：企鹅繁殖地的巢材/草叶丛（青绿圈标出
// 其上活动的蜱与若蜱，蓝箭头与 7 相连）；红色/青色箭头串联各发育阶段。
// 原图 1250×1101，坐标沿用原图像素（左上原点）。
#set page(width: 14.6cm, height: 12.931cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1101
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -12.331cm), fill: white, stroke: none)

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
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)
  let oval(cx, cy, rx, ry, fill, sc, th) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let head(tx, ty, dx, dy, col, hl: 22, hw: 12) = {
    let L = calc.sqrt(dx * dx + dy * dy); let ux = dx / L; let uy = dy / L
    let bx = tx - ux * hl; let by = ty - uy * hl
    let px = -uy; let py = ux
    draw.line(close: true, fill: col, stroke: none, P(tx, ty), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw))
  }
  let brush-arrow(pts, col, th: 5pt, hl: 26, hw: 14) = {
    curve(pts, th: th, col: col, n: 10)
    let p1 = pts.at(pts.len() - 1); let p0 = pts.at(pts.len() - 2)
    head(p1.at(0), p1.at(1), p1.at(0) - p0.at(0), p1.at(1) - p0.at(1), col, hl: hl, hw: hw)
  }

  let ink = rgb("#171717")
  let crl = rgb("#e0605a")
  let tl = rgb("#5fc4b8")
  let bl = rgb("#3a6a9a")
  let yel = rgb("#e8c24a")

  // 蜱（背面观；大小 s，颜色 col：浅→深褐；体椭圆+头胸+4 对足）
  let tick(cx, cy, s: 1, col: rgb("#8a4a2e"), dark: rgb("#5a2a1e"), legs: rgb("#7a3e22")) = {
    // 4 对足（每侧 4 条，向外弯曲）
    for side in (0, 1) {
      let mx(x) = if side == 0 { cx - x * s } else { cx + x * s }
      for k in range(0, 4) {
        let yy = cy + (-16 + k * 12) * s
        let len = (38 + (if k == 1 or k == 2 { 8 } else { 0 })) * s
        curve(((mx(18), yy), (mx(18 + len * 0.4), yy - (6 - k * 3) * s), (mx(18 + len * 0.75), yy + 2 * s), (mx(18 + len), yy - 4 * s)), th: 5.5 * s * u, col: ink, n: 8)
        curve(((mx(18), yy), (mx(18 + len * 0.4), yy - (6 - k * 3) * s), (mx(18 + len * 0.75), yy + 2 * s), (mx(18 + len), yy - 4 * s)), th: 3.0 * s * u, col: legs, n: 8)
      }
    }
    // 颚体（头）
    blob(((cx - 10 * s, cy - 30 * s), (cx + 10 * s, cy - 30 * s), (cx + 14 * s, cy - 16 * s), (cx + 8 * s, cy - 8 * s), (cx - 8 * s, cy - 8 * s), (cx - 14 * s, cy - 16 * s)), col, ink, 1.6 * s * u, n: 6)
    // 躯体（卵圆）
    oval(cx, cy + 6 * s, 27 * s, 36 * s, col, ink, 1.8 * s * u)
    // 盾板（深色小片）与明暗
    blob(((cx - 16 * s, cy - 14 * s), (cx + 16 * s, cy - 14 * s), (cx + 20 * s, cy + 2 * s), (cx + 10 * s, cy + 14 * s), (cx - 10 * s, cy + 14 * s), (cx - 20 * s, cy + 2 * s)), dark, none, 0pt, n: 6)
    curve(((cx - 10 * s, cy + 20 * s), (cx, cy + 30 * s), (cx + 12 * s, cy + 22 * s)), th: 3 * s * u, col: rgb("#c88252"), n: 6)
  }

  // ══════════════ 企鹅（帝企鹅：黑背、白腹、黄色颈斑、橙黄喙）══════════════
  let penguin(cx, top-y, h, w, tilt: 0deg) = {
    let s = h / 400
    // 尾/脚（黑色）
    blob(((cx - 34 * s, top-y + 372 * s), (cx - 8 * s, top-y + 362 * s), (cx + 26 * s, top-y + 368 * s), (cx + 34 * s, top-y + 388 * s), (cx + 8 * s, top-y + 396 * s), (cx - 24 * s, top-y + 392 * s)), rgb("#1f1f22"), ink, 1.6 * s * u, n: 6)
    // 躯干（黑色背部）
    blob(((cx - 6 * s, top-y + 8 * s), (cx + 26 * s, top-y + 18 * s), (cx + 46 * s, top-y + 70 * s), (cx + 58 * s, top-y + 140 * s), (cx + 62 * s, top-y + 220 * s), (cx + 54 * s, top-y + 300 * s), (cx + 30 * s, top-y + 356 * s), (cx - 4 * s, top-y + 368 * s), (cx - 34 * s, top-y + 344 * s), (cx - 48 * s, top-y + 270 * s), (cx - 50 * s, top-y + 190 * s), (cx - 44 * s, top-y + 110 * s), (cx - 30 * s, top-y + 40 * s)), rgb("#232327"), rgb("#111114"), 1.8 * s * u, n: 10)
    // 白腹（自颈下至腹部）
    blob(((cx - 22 * s, top-y + 44 * s), (cx - 2 * s, top-y + 34 * s), (cx + 22 * s, top-y + 48 * s), (cx + 36 * s, top-y + 110 * s), (cx + 44 * s, top-y + 190 * s), (cx + 46 * s, top-y + 270 * s), (cx + 36 * s, top-y + 330 * s), (cx + 14 * s, top-y + 352 * s), (cx - 10 * s, top-y + 348 * s), (cx - 30 * s, top-y + 310 * s), (cx - 40 * s, top-y + 240 * s), (cx - 38 * s, top-y + 160 * s), (cx - 32 * s, top-y + 90 * s)), rgb("#f2eee4"), rgb("#111114"), 1.6 * s * u, n: 10)
    // 颈侧黄色渐变斑（橙黄）
    blob(((cx - 40 * s, top-y + 56 * s), (cx - 26 * s, top-y + 44 * s), (cx - 4 * s, top-y + 40 * s), (cx + 10 * s, top-y + 56 * s), (cx - 6 * s, top-y + 74 * s), (cx - 26 * s, top-y + 72 * s)), rgb("#e8c24a"), none, 0pt, n: 6)
    // 头部（黑）
    blob(((cx - 36 * s, top-y + 16 * s), (cx - 20 * s, top-y), (cx + 4 * s, top-y + 4 * s), (cx + 14 * s, top-y + 26 * s), (cx + 6 * s, top-y + 46 * s), (cx - 16 * s, top-y + 48 * s), (cx - 34 * s, top-y + 36 * s)), rgb("#232327"), rgb("#111114"), 1.6 * s * u, n: 8)
    // 喙（长而尖，橙黄带黑尖）
    blob(((cx - 36 * s, top-y + 22 * s), (cx - 96 * s, top-y + 34 * s), (cx - 130 * s, top-y + 42 * s), (cx - 96 * s, top-y + 48 * s), (cx - 38 * s, top-y + 44 * s)), rgb("#e8b23a"), ink, 1.6 * s * u, n: 6)
    sline(cx - 92 * s, top-y + 36 * s, cx - 124 * s, top-y + 41 * s, th: 1.6 * s * u, col: ink)
    // 眼（白点黑瞳）
    dott(cx - 22 * s, top-y + 24 * s, 3.4 * s, white)
    dott(cx - 23 * s, top-y + 24 * s, 2.0 * s, ink)
    // 鳍状肢（体侧一对，黑色）
    blob(((cx + 34 * s, top-y + 96 * s), (cx + 48 * s, top-y + 130 * s), (cx + 70 * s, top-y + 210 * s), (cx + 82 * s, top-y + 280 * s), (cx + 74 * s, top-y + 292 * s), (cx + 56 * s, top-y + 230 * s), (cx + 40 * s, top-y + 156 * s)), rgb("#232327"), rgb("#111114"), 1.6 * s * u, n: 8)
    blob(((cx - 44 * s, top-y + 104 * s), (cx - 58 * s, top-y + 150 * s), (cx - 66 * s, top-y + 220 * s), (cx - 62 * s, top-y + 260 * s), (cx - 52 * s, top-y + 240 * s), (cx - 46 * s, top-y + 176 * s)), rgb("#232327"), rgb("#111114"), 1.6 * s * u, n: 8)
  }
  penguin(332, 32, 215, 100)
  penguin(566, 62, 410, 240)
  penguin(692, 30, 292, 150)
  T(294, 28, [3], size: 10pt, weight: "bold")

  // 小红圈 + 红色引线 → 放大圆
  draw.circle(P(700, 164), radius: 24 * u, fill: none, stroke: (paint: crl, thickness: 3pt))
  sline(716, 148, 826, 102, th: 3pt, col: crl)

  // ══════════════ 右上放大圆（企鹅体表寄生蜱的近距离视图）═══════════════
  {
    let ccx = 1028; let ccy = 228; let R = 215
    draw.circle(P(ccx, ccy), radius: R * u, fill: rgb("#e6e0d0"), stroke: none)
    // 皮肤/羽毛区（左侧米白）与深色羽缘（右侧斜向深灰带）
    blob(((840, 120), (960, 70), (1080, 130), (1120, 300), (1040, 400), (900, 420), (838, 330)), rgb("#f0eadc"), none, 0pt, n: 10)
    blob(((1040, 40), (1130, 20), (1240, 90), (1250, 250), (1180, 400), (1090, 430), (1040, 360), (1110, 250), (1090, 130)), rgb("#3f4448"), none, 0pt, n: 10)
    // 羽轴斜线（深色细线与米色细线）
    curve(((980, 70), (1020, 180), (1030, 300), (1000, 420)), th: 4pt, col: rgb("#8a8478"), n: 10)
    curve(((1080, 50), (1120, 180), (1110, 320), (1060, 430)), th: 6pt, col: rgb("#2a2e32"), n: 10)
    curve(((1150, 60), (1190, 180), (1180, 320), (1130, 420)), th: 5pt, col: rgb("#2a2e32"), n: 10)
    // 三只蜱（小、中、红褐大）
    tick(1002, 128, s: 0.34, col: rgb("#8a6a4a"), dark: rgb("#5a4028"), legs: rgb("#6a4a30"))
    tick(1042, 252, s: 0.5, col: rgb("#8a4a2e"), dark: rgb("#5a2a1e"), legs: rgb("#6a3020"))
    tick(1116, 298, s: 0.62, col: rgb("#b85a3a"), dark: rgb("#7a3020"), legs: rgb("#8a3a22"))
    // 圆边（珊瑚红粗框，最后描边）
    draw.circle(P(ccx, ccy), radius: R * u, fill: none, stroke: (paint: crl, thickness: 5.5pt))
  }

  // ══════════════ 粉红箭头（企鹅 → 向上循环）════════════════════════════
  brush-arrow(((140, 280), (150, 240), (168, 200), (196, 168)), crl, th: 8pt, hl: 28, hw: 15)
  brush-arrow(((352, 404), (366, 350), (378, 300), (388, 258)), crl, th: 8pt, hl: 28, hw: 15)
  brush-arrow(((742, 416), (744, 360), (748, 310), (754, 264)), crl, th: 8pt, hl: 28, hw: 15)

  // ══════════════ 中部灰框：阶段 2、5、6 ═════════════════════════════════
  {
    draw.rect(P(56, 498), P(769, 694), fill: white, stroke: (paint: rgb("#9a9a9a"), thickness: 4.5pt))
    T(84, 535, [2], size: 10pt, weight: "bold")
    T(306, 531, [5], size: 10pt, weight: "bold")
    T(550, 538, [6], size: 10pt, weight: "bold")
    // 2：幼蜱（浅色小个体）
    tick(138, 606, s: 0.62, col: rgb("#b89a78"), dark: rgb("#8a6a4a"), legs: rgb("#9a7a58"))
    // 5：若蜱（中等，褐色）
    tick(388, 600, s: 0.82, col: rgb("#8a4a2e"), dark: rgb("#5a2a1e"), legs: rgb("#7a3e22"))
    // 6：雌蜱（红褐色大个体，带 ♀）
    tick(628, 598, s: 1.02, col: rgb("#b85a3a"), dark: rgb("#7a3020"), legs: rgb("#8a3a22"))
    T(740, 600, [♀], size: 13pt)
  }

  // ══════════════ 右侧蓝圈 7：雄蜱（♂）═══════════════════════════════════
  {
    let ccx = 1070; let ccy = 756; let R = 146
    draw.circle(P(ccx, ccy), radius: R * u, fill: white, stroke: (paint: bl, thickness: 4.5pt))
    tick(1070, 760, s: 1.3, col: rgb("#8a6a3a"), dark: rgb("#4a3020"), legs: rgb("#8a6a3a"))
    T(900, 600, [7], size: 10pt, weight: "bold")
    T(1200, 738, [♂], size: 13pt)
  }

  // ══════════════ 青色箭头（阶段间循环）══════════════════════════════════
  // 右：放大圆 ↔ 蓝圈 7（上方箭头向上、下方箭头向下）
  brush-arrow(((840, 418), (836, 350), (842, 270), (852, 204)), tl, th: 7pt, hl: 28, hw: 15)
  brush-arrow(((908, 556), (922, 600), (938, 640), (952, 668)), tl, th: 7pt, hl: 28, hw: 15)
  // 中：灰框下方 → 巢材（向下）
  brush-arrow(((598, 656), (630, 720), (672, 790), (716, 850)), tl, th: 7pt, hl: 28, hw: 15)
  // 左：卵圈 1 → 灰框（向上）
  brush-arrow(((18, 756), (16, 710), (16, 660), (18, 612)), tl, th: 7pt, hl: 28, hw: 15)

  // ══════════════ 左下青圈 1：蜱卵堆 ════════════════════════════════════
  {
    let ccx = 128; let ccy = 925; let R = 125
    draw.circle(P(ccx, ccy), radius: R * u, fill: rgb("#f2ead8"), stroke: (paint: tl, thickness: 5pt))
    // 卵粒（密集小椭圆，橄榄褐色，随机错落分布）
    for i in range(0, 150) {
      let ang = i * 2.399
      let rr = 96 * calc.sqrt((i + 1) / 150)
      let ox = ccx + rr * calc.cos(ang) * 1.06
      let oy = ccy + rr * calc.sin(ang) * 0.92
      oval(ox, oy, 6.2, 4.2, rgb("#a8863c"), rgb("#6a5020"), 1.2pt)
    }
    draw.circle(P(ccx, ccy), radius: R * u, fill: none, stroke: (paint: tl, thickness: 5pt))
    // 与巢材相连的青色细线
    sline(251, 902, 376, 898, th: 4pt, col: tl)
    T(50, 788, [1], size: 10pt, weight: "bold")
  }

  // ══════════════ 下方中央：巢材/草叶丛（4）与栖息地中的蜱 ════════════════
  {
    // 巢材：横卧的枝茎与草叶（灰绿/橄榄/棕色）
    let stash = (
      ((350, 990), (430, 960), (500, 975), (470, 1010), (390, 1020)),
      ((450, 950), (560, 925), (640, 950), (600, 985), (500, 985)),
      ((580, 960), (700, 935), (790, 965), (740, 1005), (630, 1000)),
      ((700, 930), (800, 905), (880, 925), (840, 960), (740, 965)),
      ((370, 1020), (470, 1000), (560, 1030), (510, 1060), (410, 1060)),
      ((520, 1010), (640, 985), (740, 1010), (700, 1050), (580, 1050)),
      ((680, 990), (800, 970), (900, 995), (860, 1035), (760, 1035)),
      ((820, 950), (920, 930), (990, 955), (950, 990), (860, 990)),
      ((600, 1035), (700, 1020), (790, 1045), (750, 1080), (650, 1078)),
      ((800, 1010), (900, 995), (980, 1015), (940, 1050), (850, 1052))
    )
    for st in stash {
      blob(st, rgb("#8a9070"), rgb("#3a3a28"), 2.4pt, n: 8)
    }
    for st in (((390, 955), (480, 935), (560, 940), (520, 962), (430, 970)), ((640, 915), (720, 892), (790, 902), (750, 928), (670, 932)), ((480, 1040), (560, 1022), (640, 1040), (600, 1062), (520, 1065))) {
      blob(st, rgb("#c8864a"), rgb("#5a3a1e"), 2.2pt, n: 8)
    }
    // 细枝（深褐线条）
    for g in (((360, 980), (420, 940), (470, 900), (520, 860)), ((480, 1000), (540, 950), (600, 900), (660, 850)), ((640, 960), (700, 910), (760, 860), (820, 820)), ((800, 980), (850, 930), (900, 880), (940, 840)), ((900, 1010), (950, 980), (1000, 940), (1030, 900))) {
      curve(g, th: 3.2pt, col: rgb("#3a2a1a"), n: 8)
    }
    // 草叶细丝（从左向右铺展）
    for g in (((300, 900), (360, 930), (420, 955)), ((330, 860), (390, 900), (440, 930)), ((560, 890), (620, 910), (680, 925)), ((820, 900), (880, 920), (930, 940)), ((960, 960), (1010, 990), (1040, 1030))) {
      curve(g, th: 2.4pt, col: rgb("#6a6a3a"), n: 8)
    }
    // 栖息地中的蜱（草叶间活动）
    tick(402, 800, s: 0.52, col: rgb("#8a4a2e"), dark: rgb("#5a2a1e"), legs: rgb("#6a3020"))
    tick(818, 866, s: 0.78, col: rgb("#8a4a2e"), dark: rgb("#5a2a1e"), legs: rgb("#6a3020"))
    // 青色小圈与大圈（标出草叶上的蜱）
    draw.circle(P(402, 820), radius: 28 * u, fill: none, stroke: (paint: tl, thickness: 4pt))
    draw.circle(P(818, 870), radius: 66 * u, fill: none, stroke: (paint: tl, thickness: 4.5pt))
    // 蓝色细箭头：蓝圈 7 → 大青圈（指向栖息地蜱）
    sline(960, 822, 892, 848, th: 3.2pt, col: bl)
    sline(966, 862, 892, 892, th: 3.2pt, col: bl)
    // 红色粗箭头：巢材 → 灰框（阶段循环）
    brush-arrow(((638, 826), (600, 786), (558, 742), (520, 700)), crl, th: 8pt, hl: 28, hw: 15)
    T(662, 831, [4], size: 10pt, weight: "bold")
  }
})
