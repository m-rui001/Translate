// =====================================================================
// 图 6.11 —— 肩突硬蜱(Ixodes scapularis)的生活史：
//   卵 → 幼虫(取食 2 天，小鼠) → 若虫(取食 3–4 天，小鼠) → 成虫(取食 1 次，鹿)
//   各季节更替及传播时间（1 个月、3 周）
// 原图：6.11.jpg（720×738）；动物/蜱为矢量示意绘制的插图
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 720
#let H = 738
#let k = kit(W, H, wcm: 12.2)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.2cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let bc = rgb("#a85038")
#let bl = rgb("#5890c8")
#let eggc = rgb("#f0b088")
#let eggd = rgb("#c07850")
#let dark = rgb("#2a2420")
#let deerc = rgb("#b07a48")
#let deerd = rgb("#7a4e26")
#let deerl = rgb("#d8a878")
#let mousec = rgb("#7a6a58")
#let moused = rgb("#4a3e30")
#let mousel = rgb("#a89880")

// 蜱图标（背面观，8 条腿，身体深色；rot 为朝向）
#let tick(cx, cy, s: 1, rot: 0deg) = {
  let R(x, y) = (cx + (x * calc.cos(rot) - y * calc.sin(rot)) * s, cy + (x * calc.sin(rot) + y * calc.cos(rot)) * s)
  // 腿（每侧 4 条，向外弯折）
  for sgn in (-1, 1) {
    for (i, ang) in ((-55deg, -20deg, 18deg, 55deg)).enumerate() {
      let a = ang
      let bx = sgn * 5
      let by = -3 + i * 3
      let kx = bx + sgn * 12 + 3 * i
      let ky = by - 12 + i * 7
      let ex = kx + sgn * 7
      let ey = ky + 7
      let p1 = R(bx, by)
      let p2 = R(kx, ky)
      let p3 = R(ex, ey)
      draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: st(dark, 2.2pt * s))
      draw.line(P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), stroke: st(dark, 1.8pt * s))
    }
  }
  // 身体（前部小、后部大）
  let c = R(0, 2)
  circle(c.at(0), c.at(1), 11 * s, fill: dark, stroke: st(rgb("#0a0806"), 1.2pt * s))
  let c2 = R(0, -9)
  circle(c2.at(0), c2.at(1), 6.5 * s, fill: rgb("#4a3e36"), stroke: st(rgb("#0a0806"), 1.2pt * s))
  // 雌蜱背部白斑
  if s >= 0.9 {
    let c3 = R(0, 0)
    curve(((c3.at(0) - 5 * s, c3.at(1) - 3 * s), (c3.at(0), c3.at(1) - 7 * s), (c3.at(0) + 5 * s, c3.at(1) - 3 * s),
           (c3.at(0), c3.at(1) + 2 * s)), fill: rgb("#e8e2d8"), stroke: none, close: true)
  }
  // 口器
  let m0 = R(0, -17)
  let m1 = R(0, -23)
  draw.line(P(m0.at(0), m0.at(1)), P(m1.at(0), m1.at(1)), stroke: st(dark, 2.4pt * s))
}

// 小鼠（侧视，面朝右；cx, cy 为身体中心）
#let mouse(cx, cy, s: 1) = {
  // 尾巴（细长弯曲，向左）
  curve(((cx - 26 * s, cy + 2 * s), (cx - 56 * s, cy + 6 * s), (cx - 78 * s, cy - 4 * s), (cx - 92 * s, cy - 14 * s)),
        stroke: st(moused, 3.2pt * s))
  // 身体
  curve(((cx - 30 * s, cy - 8 * s), (cx - 10 * s, cy - 18 * s), (cx + 14 * s, cy - 16 * s), (cx + 26 * s, cy - 6 * s),
         (cx + 26 * s, cy + 8 * s), (cx + 8 * s, cy + 16 * s), (cx - 16 * s, cy + 16 * s), (cx - 32 * s, cy + 8 * s)),
        fill: mousec, stroke: st(moused, 1.4pt * s), close: true)
  // 腹部浅色
  curve(((cx - 20 * s, cy + 8 * s), (cx, cy + 14 * s), (cx + 18 * s, cy + 10 * s)),
        stroke: st(mousel, 6pt * s))
  // 头（右侧）
  curve(((cx + 16 * s, cy - 12 * s), (cx + 28 * s, cy - 16 * s), (cx + 38 * s, cy - 8 * s),
         (cx + 42 * s, cy + 2 * s), (cx + 34 * s, cy + 8 * s), (cx + 20 * s, cy + 6 * s)),
        fill: mousec, stroke: st(moused, 1.4pt * s), close: true)
  // 耳朵（圆）
  circle(cx + 22 * s, cy - 16 * s, 8 * s, fill: mousec, stroke: st(moused, 1.3pt * s))
  circle(cx + 22 * s, cy - 16 * s, 4.5 * s, fill: mousel, stroke: none)
  // 吻端鼻孔
  circle(cx + 41 * s, cy - 1 * s, 1.8 * s, fill: moused, stroke: none)
  // 眼睛
  circle(cx + 31 * s, cy - 6 * s, 2 * s, fill: dark, stroke: none)
  // 胡须
  draw.line(P(cx + 40 * s, cy + 1 * s), P(cx + 52 * s, cy - 2 * s), stroke: st(moused, 0.9pt * s))
  draw.line(P(cx + 40 * s, cy + 3 * s), P(cx + 52 * s, cy + 5 * s), stroke: st(moused, 0.9pt * s))
  // 足（4 只小爪）
  for fx in (-18, -4, 12, 22) {
    draw.line(P(cx + fx * s, cy + 14 * s), P(cx + (fx + 2) * s, cy + 22 * s), stroke: st(moused, 2.6pt * s))
  }
}

// 鹿（侧视，面朝右；cx, cy 为躯干中心）
#let deer(cx, cy, s: 1) = {
  // 后腿（两条）
  for (lx, off) in ((-40, 8), (-30, 0)) {
    curve(((cx + lx * s, cy + 18 * s), (cx + (lx - 4) * s, cy + 50 * s), (cx + (lx + 2) * s, cy + 80 * s)),
          stroke: st(deerd, 4pt * s))
  }
  // 前腿（两条）
  for (lx, off) in ((34, 0), (42, 8)) {
    curve(((cx + lx * s, cy + 16 * s), (cx + (lx + 2) * s, cy + 46 * s), (cx + (lx + 4) * s, cy + 78 * s)),
          stroke: st(deerd, 4pt * s))
  }
  // 躯干
  curve(((cx - 48 * s, cy + 2 * s), (cx - 44 * s, cy - 22 * s), (cx - 14 * s, cy - 34 * s), (cx + 22 * s, cy - 30 * s),
         (cx + 44 * s, cy - 16 * s), (cx + 56 * s, cy + 4 * s), (cx + 34 * s, cy + 22 * s), (cx - 6 * s, cy + 26 * s),
         (cx - 38 * s, cy + 22 * s)),
        fill: deerc, stroke: st(deerd, 1.5pt * s), close: true)
  // 白斑（沿背部）
  for (dx, dy) in ((-30, -12), (-14, -20), (4, -22), (22, -16), (-20, -2), (0, -6), (20, -2), (-34, 4), (6, 12), (26, 8)) {
    circle(cx + dx * s, cy + dy * s, 3.2 * s, fill: rgb("#f8ead8"), stroke: none)
  }
  // 颈部
  curve(((cx + 34 * s, cy - 28 * s), (cx + 46 * s, cy - 52 * s), (cx + 58 * s, cy - 74 * s), (cx + 74 * s, cy - 62 * s),
         (cx + 64 * s, cy - 40 * s), (cx + 56 * s, cy - 16 * s)),
        fill: deerc, stroke: st(deerd, 1.5pt * s), close: true)
  // 头（朝右）
  curve(((cx + 56 * s, cy - 84 * s), (cx + 66 * s, cy - 96 * s), (cx + 86 * s, cy - 92 * s), (cx + 96 * s, cy - 78 * s),
         (cx + 88 * s, cy - 66 * s), (cx + 70 * s, cy - 64 * s), (cx + 58 * s, cy - 72 * s)),
        fill: deerc, stroke: st(deerd, 1.5pt * s), close: true)
  // 耳（两只尖耳）
  pl(((cx + 58 * s, cy - 86 * s), (cx + 46 * s, cy - 108 * s), (cx + 66 * s, cy - 94 * s)),
     fill: deerc, stroke: st(deerd, 1.4pt * s), close: true)
  pl(((cx + 68 * s, cy - 92 * s), (cx + 78 * s, cy - 114 * s), (cx + 80 * s, cy - 92 * s)),
     fill: deerc, stroke: st(deerd, 1.4pt * s), close: true)
  // 眼
  circle(cx + 78 * s, cy - 82 * s, 2.6 * s, fill: dark, stroke: none)
  // 鼻
  circle(cx + 95 * s, cy - 74 * s, 2.8 * s, fill: dark, stroke: none)
  // 尾
  curve(((cx - 42 * s, cy - 12 * s), (cx - 52 * s, cy - 24 * s), (cx - 56 * s, cy - 10 * s)), stroke: st(rgb("#f0e0d0"), 5pt * s))
}

// 棕色弧形箭头（沿圆弧；pts 折线，末端带箭头）
#let arcarrow(pts, col: bc, t: 5pt, scale: 1.8, dash: none) = {
  let p = pts
  for i in range(p.len() - 2) {
    draw.line(P(p.at(i).at(0), p.at(i).at(1)), P(p.at(i + 1).at(0), p.at(i + 1).at(1)),
              stroke: st(col, t, dash: dash))
  }
  let a = p.at(p.len() - 2)
  let b = p.at(p.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t, dash: dash),
            mark: (end: "triangle", fill: col, scale: scale))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题与季节 =================
  txt(360, 16, text(size: 11.4pt, weight: "bold")[Life Cycle of the #emph[肩突硬蜱] Tick])
  txt(370, 46, text(size: 10.6pt, fill: bl, weight: "bold")[冬])
  txt(10, 304, text(size: 10.6pt, fill: bl, weight: "bold")[春], anchor: "west")
  txt(710, 330, text(size: 10.6pt, fill: bl, weight: "bold")[秋], anchor: "east")
  txt(350, 690, text(size: 10.6pt, fill: bl, weight: "bold")[夏])

  // ================= 虚线循环弧（内、外两圈）=================
  // 外圈：自左侧(卵)上方 → 顶部 → 右侧 → 底部
  let outer = ()
  for i in range(0, 41) {
    let a = 200deg - i * 10.5deg
    outer.push((360 + 312 * calc.cos(a), 368 + 304 * calc.sin(a)))
  }
  // 仅绘制上部与右侧部分
  for i in range(0, 34) {
    draw.line(P(outer.at(i).at(0), outer.at(i).at(1)), P(outer.at(i + 1).at(0), outer.at(i + 1).at(1)),
              stroke: st(bc, 5.4pt, dash: (10pt, 8pt)))
  }
  // 内圈：自顶部 → 左侧卵附近（末端箭头指向卵）
  let inner = ()
  for i in range(0, 50) {
    let a = 78deg + i * 5.4deg
    inner.push((360 + 236 * calc.cos(a), 368 + 232 * calc.sin(a)))
  }
  for i in range(0, 25) {
    draw.line(P(inner.at(i).at(0), inner.at(i).at(1)), P(inner.at(i + 1).at(0), inner.at(i + 1).at(1)),
              stroke: st(bc, 5pt, dash: (10pt, 8pt)))
  }
  // 内圈末端箭头（指向卵）
  let ie = inner.at(25)
  draw.line(P(inner.at(23).at(0), inner.at(23).at(1)), P(ie.at(0), ie.at(1)), stroke: st(bc, 5pt),
            mark: (end: "triangle", fill: bc, scale: 1.8))

  // ================= 卵（单卵 + 卵块）=================
  circle(26, 380, 9, fill: eggc, stroke: st(eggd, 1.4pt))
  circle(22, 376, 2.6, fill: rgb("#fbe0c8"), stroke: none)
  txt(14, 400, [卵], size: 9pt, anchor: "west")
  draw.line(P(24, 392), P(28, 372), stroke: st(bc, 2.4pt))
  // 卵块（橙色圆球堆）
  for (dx, dy, r) in ((168, 372, 11), (184, 368, 12), (198, 376, 11), (156, 386, 11),
                      (172, 388, 12), (188, 390, 11), (204, 392, 10), (164, 402, 10), (180, 404, 10), (194, 404, 9)) {
    circle(dx, dy, r, fill: eggc, stroke: st(eggd, 1.3pt))
    circle(dx - r * 0.3, dy - r * 0.35, r * 0.28, fill: rgb("#fce4d0"), stroke: none)
  }
  txt(184, 418, [卵沉积], size: 8.8pt, anchor: "west")
  txt(184, 434, [成虫死亡], size: 8.8pt, anchor: "west")
  // “3 weeks”箭头（指向卵块）
  txt(124, 312, [3 周], size: 9pt, weight: "bold")
  draw.line(P(134, 326), P(150, 354), stroke: st(bc, 4pt), mark: (end: "triangle", fill: bc, scale: 1.6))

  // ================= 若虫 =================
  tick(72, 388, s: 0.62)
  txt(72, 424, [若虫], size: 8.8pt)
  // 卵 → 幼虫（“1 month”粗箭头）
  txt(34, 512, [1 个月], size: 9pt, weight: "bold")
  arcarrow(((32, 420), (46, 470), (74, 526), (108, 564)), t: 6pt, scale: 2.0)

  // ================= 幼虫 =================
  tick(126, 590, s: 0.56)
  txt(120, 622, [幼虫], size: 8.8pt)
  // 幼虫 → 若虫（浅色虚线弧）
  let l2n = ()
  for i in range(0, 16) {
    let t = i / 15
    l2n.push((140 - 86 * t, 610 - 190 * t + 40 * calc.sin(t * calc.pi)))
  }
  arcarrow(l2n, col: rgb("#d0a890"), t: 4pt, scale: 1.6, dash: (6pt, 6pt))

  // ================= 鹿与成虫 =================
  deer(408, 238, s: 0.92)
  txt(378, 300, [吸血一次（鹿], size: 8.8pt)
  txt(378, 316, [为偏好宿主）], size: 8.8pt)
  // 成虫（雄性较小，雌性较大，背部白斑）
  txt(522, 252, [♂], size: 10pt)
  tick(528, 290, s: 0.62)
  txt(636, 206, [♀], size: 10pt)
  tick(640, 248, s: 0.78)
  // 成虫 → 鹿（细棕色弧箭头，自成虫指向鹿）
  arcarrow(((622, 232), (600, 180), (550, 148), (488, 150)), t: 4.6pt, scale: 1.8)

  // ================= 小鼠（中右）与文字 =================
  mouse(486, 466, s: 1.0)
  txt(430, 492, [吸血一次，3–4 天], size: 8.8pt)
  txt(430, 508, [（鼠为偏好宿主）], size: 8.8pt)
  // 小鼠 → 成虫（细棕色弧线，沿右侧内圈向上）
  arcarrow(((506, 440), (600, 410), (636, 350), (636, 276)), t: 4.4pt, scale: 1.8)
  // 小鼠 → 幼虫（粗棕色长弧箭头，沿底部向左）
  arcarrow(((500, 520), (430, 610), (300, 626), (238, 618)), t: 6pt, scale: 2.0)

  // ================= 底部的鼠 =================
  mouse(210, 700, s: 1.0)
  txt(20, 648, [吸血一次，2 天], size: 8.8pt, anchor: "west")
  txt(20, 664, [（鼠为偏好宿主）], size: 8.8pt, anchor: "west")
  // 底部鼠 → 右侧成虫/若虫（粗棕色长弧箭头，沿外圈右侧上升）
  arcarrow(((288, 678), (520, 648), (648, 540), (668, 430), (650, 336)), t: 6pt, scale: 2.0)
})
