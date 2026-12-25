// =====================================================================
// 图 5.5 —— 酶的变构调节（Enzyme Regulation）
// 原图：figures/fig_5.5.png（871×505）
// 左：未调节的酶（有活性位点与调节位点）；右：变构效应物浓度升高后
// 结合到调节位点，引起构象改变，底物无法结合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 871
#let H = 505
#let k = kit(W, H, wcm: 14.0)
#let (P, ellipse, circle, ln, curve, poly, txt, u) = (k.P, k.ellipse, k.circle, k.ln, k.curve, k.poly, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.17pt, lang: "zh", region: "cn")

#let grayd = rgb("#6a6a6a")
#let graym = rgb("#b0b0b0")
#let grayl = rgb("#d8d8d8")

// 灰色“颗粒感”酶块：不规则闭合曲线 + 内部点状纹理
#let enzyme(cx, cy, s, kind) = {
  let pts = if kind == 0 {
    ((cx - 50, cy - 85), (cx - 10, cy - 80), (cx + 8, cy - 55), (cx + 30, cy - 30),
     (cx + 45, cy - 5), (cx + 42, cy + 35), (cx + 22, cy + 70), (cx - 8, cy + 62),
     (cx - 22, cy + 38), (cx - 48, cy + 40), (cx - 58, cy + 12), (cx - 35, cy - 5),
     (cx - 42, cy - 40), (cx - 62, cy - 62))
  } else {
    ((cx - 48, cy - 90), (cx - 12, cy - 82), (cx + 6, cy - 58), (cx + 26, cy - 36),
     (cx + 42, cy - 8), (cx + 44, cy + 30), (cx + 26, cy + 72), (cx - 4, cy + 64),
     (cx - 16, cy + 42), (cx - 44, cy + 46), (cx - 62, cy + 20), (cx - 38, cy - 2),
     (cx - 44, cy - 38), (cx - 64, cy - 60))
  }
  let sp = pts.map(p => (cx + (p.at(0) - cx) * s, cy + (p.at(1) - cy) * s))
  curve(sp, fill: grayl, stroke: st(grayd, 1.6pt), close: true)
  // 内部纹理点（确定性分布）
  for i in range(20) {
    let ang = i * 2.39996
    let rr = calc.sqrt(i / 20.0) * 0.55
    circle(cx + rr * 40 * s * calc.cos(ang), cy + rr * 65 * s * calc.sin(ang),
           1.5 * s, fill: grayd)
  }
  // 内部轮廓线
  curve(((cx - 25 * s, cy - 30 * s), (cx - 5 * s, cy - 15 * s), (cx + 15 * s, cy - 22 * s)),
        stroke: st(grayd, 1pt))
}

// 小效应物分子（胶囊状灰色小颗粒）
#let effector(cx, cy, ang: 0deg) = {
  let c = draw.circle((0, 0), radius: (7pt * 1.0))
  let tx(x, y) = (cx + (x * calc.cos(ang) - y * calc.sin(ang)) * 1.0,
                  cy + (x * calc.sin(ang) + y * calc.cos(ang)) * 1.0)
  let a = tx(-8, 0)
  let b = tx(8, 0)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
            stroke: (paint: grayd, thickness: 9 * u * 1cm, cap: "round"))
  circle(a.at(0), a.at(1), 5, fill: grayl, stroke: st(grayd, 1pt))
  circle(b.at(0), b.at(1), 5, fill: grayl, stroke: st(grayd, 1pt))
  circle(cx, cy, 2, fill: grayd)
}

// 底物（弯月形）
#let substrate(cx, cy, s, flip: false) = {
  let d = if flip { -1 } else { 1 }
  curve(((cx - 20 * s * d, cy - 12 * s), (cx - 4 * s * d, cy - 24 * s), (cx + 22 * s * d, cy - 14 * s),
         (cx + 26 * s * d, cy + 6 * s), (cx + 8 * s * d, cy + 18 * s), (cx - 12 * s * d, cy + 12 * s),
         (cx - 8 * s * d, cy - 2 * s)),
        fill: grayl, stroke: st(grayd, 1.6pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(425, 32, [酶的调节], size: 13.02pt, weight: "bold")

  // ---------------- 左侧：未调节酶 ----------------
  txt(50, 52, [底物], size: 7.29pt, weight: "bold")
  substrate(44, 120, 1.0)
  // 虚线箭头：底物 → 活性位点
  poly(((70, 130), (108, 150), (130, 190), (135, 225)),
        stroke: st(ink, 1.8pt, dash: (3pt, 3pt)),
        mark: (end: "stealth", scale: 0.6, fill: ink))
  enzyme(140, 305, 1.0, 0)
  txt(55, 213, [活性位点], size: 7.29pt, weight: "bold")
  ln((112, 222), (125, 250), stroke: st(ink, 1.2pt))
  txt(215, 312, [调节性\位点], size: 7.29pt, weight: "bold")
  ln((198, 325), (172, 336), stroke: st(ink, 1.2pt))
  txt(125, 398, [非调节性酶], size: 7.29pt, weight: "bold")
  // 游离的变构效应物
  effector(110, 425, ang: 70deg)
  txt(245, 405, [变构效应物\分子], size: 7.29pt, weight: "bold")

  // ---------------- 中间粗箭头 ----------------
  ln((220, 270), (485, 270), stroke: st(ink, 6pt), mark: (end: "stealth", scale: 1.0, fill: ink))
  txt(355, 248, [……的增加], size: 7.81pt, weight: "bold")
  txt(340, 300, [[变构效应物]], size: 7.81pt, weight: "bold")

  // ---------------- 右侧：结合效应物后 ----------------
  enzyme(555, 320, 1.0, 1)
  // 活性位点内已结合一个效应物
  effector(560, 350, ang: 80deg)
  // 底物被释放（上方弯曲虚线箭头）
  substrate(515, 150, 1.0, flip: true)
  poly(((525, 185), (538, 215), (550, 240)), stroke: st(ink, 1.6pt, dash: (3pt, 3pt)),
        mark: (end: "stealth", scale: 0.55, fill: ink))
  // 周围许多变构效应物
  let effs = ((615, 60), (700, 65), (800, 70), (660, 120), (745, 135), (835, 150),
              (720, 175), (795, 205), (655, 235), (870, 245), (630, 300),
              (760, 255), (835, 320), (700, 340), (815, 380), (650, 430),
              (720, 440), (785, 430), (645, 470), (830, 460))
  for (i, (x, y)) in effs.enumerate() {
    effector(x, y, ang: (i * 53deg))
  }
  // 指向结合位点的箭头
  ln((690, 355), (612, 338), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(718, 360, [变构\效应物], size: 7.81pt, weight: "bold", anchor: "west")

  // 底部说明
  txt(645, 470, [酶发生构象变化], size: 8.86pt, weight: "bold")
})
