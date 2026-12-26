// 图 19.20 应激激活的 ATM 激酶磷酸化 p53、Mdm2 与 Chk2
// 布局：标题 → 应激激活 ATM（步骤 1）→ 活性 ATM 催化两步磷酸化（步骤 2）
#import "_kit.typ": *

// 闭合 Catmull-Rom 平滑曲线：把顶点列表变成圆润的闭合轮廓
#let smooth_closed(pts, n: 6) = {
  let L = pts.len()
  let out = ()
  for i in range(L) {
    let p0 = pts.at(calc.rem(i + L - 1, L))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, L))
    let p3 = pts.at(calc.rem(i + 2, L))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out
}

// ATM 激酶：带缺口的“豆形/腰果形”轮廓 + 内部折线
#let atm_shape(P, cx, cy, s: 1, col: black) = {
  let base = ((-42, 0), (-34, -18), (-16, -32), (6, -38), (26, -32), (38, -18), (28, -6), (8, -2), (20, 10), (34, 22), (26, 36), (6, 40), (-18, 36), (-34, 22), (-42, 10))
  let pts = base.map(q => (cx + q.at(0) * s, cy + q.at(1) * s))
  poly(smooth_closed(pts).map(q => P(q.at(0), q.at(1))), close: true, fill: white, color: col, lw: 2.2pt)
  // 内部细节
  seg(P(cx - 18 * s, cy - 16 * s), P(cx + 4 * s, cy - 8 * s), lw: 1.8pt, color: col)
  seg(P(cx + 4 * s, cy - 8 * s), P(cx - 6 * s, cy + 8 * s), lw: 1.8pt, color: col)
  seg(P(cx + 2 * s, cy + 16 * s), P(cx + 12 * s, cy + 28 * s), lw: 1.8pt, color: col)
}

// p53：圆润不规则团块 + 内部小轮廓
#let p53_shape(P, cx, cy, s: 1, col: black) = {
  let base = ((-40, -4), (-32, -22), (-12, -34), (10, -34), (30, -24), (40, -6), (32, 14), (14, 32), (-8, 36), (-28, 26), (-38, 10))
  let pts = base.map(q => (cx + q.at(0) * s, cy + q.at(1) * s))
  poly(smooth_closed(pts).map(q => P(q.at(0), q.at(1))), close: true, fill: white, color: col, lw: 2.2pt)
  let inner = base.map(q => (cx + q.at(0) * s * 0.42 + 2 * s, cy + q.at(1) * s * 0.42))
  poly(smooth_closed(inner).map(q => P(q.at(0), q.at(1))), close: true, fill: none, color: col, lw: 1.4pt)
}

// Mdm2：蝶形/X 形轮廓
#let mdm2_shape(P, cx, cy, s: 1, col: blue) = {
  let base = ((-32, -8), (-14, -27), (0, -12), (14, -27), (32, -8), (14, 2), (32, 15), (12, 28), (0, 12), (-14, 28), (-32, 15), (-14, 2))
  let pts = base.map(q => (cx + q.at(0) * s, cy + q.at(1) * s))
  poly(smooth_closed(pts, n: 4).map(q => P(q.at(0), q.at(1))), close: true, fill: white, color: col, lw: 2.2pt)
}

// Chk2：波浪带状的简化激酶轮廓
#let chk2_shape(P, cx, cy, s: 1, col: black) = {
  let top = ()
  let bot = ()
  let n = 24
  for k in range(n + 1) {
    let xx = (-46 + 92 * k / n) * s
    let yy = 13 * s * calc.sin(k / n * 2 * 360deg)
    let taper = calc.sin(k / n * 180deg)
    let hh = 9 * s * (0.25 + 0.75 * taper)
    top.push((cx + xx, cy + yy - hh))
    bot.push((cx + xx, cy + yy + hh))
  }
  let out = top
  for i in range(bot.len()) { out.push(bot.at(bot.len() - 1 - i)) }
  poly(out.map(q => P(q.at(0), q.at(1))), close: true, fill: white, color: col, lw: 2.2pt)
}

#fig(1327, 712, (u, P) => {
  let brown = rgb(130, 105, 20)
  let blu = rgb(20, 40, 220)
  let green = rgb(30, 140, 40)
  let red = rgb(220, 25, 25)

  // 标题（两行）
  txt(P(663, 40), [应激激活的 #text(fill: brown)[ATM 激酶] 使], size: 11.5pt, weight: "bold")
  txt(P(663, 96), "p53、Mdm2 和 Chk2 磷酸化", size: 11.5pt, weight: "bold")

  // ---------- 上排：不活跃 ATM 激酶 → 应激 → 活性 ATM 激酶 ----------
  txtl(P(406, 174), ("不活跃的", "ATM", "激酶"), size: 8.2pt, lh: 1.25, weight: "bold", anchor: "right")
  atm_shape(P, 458, 232, col: black)
  arrow(P(510, 233), P(896, 233), lw: 2.6pt, color: black, head: 14)
  txt(P(708, 176), "压力（如缺氧、", size: 8.2pt, weight: "bold")
  txt(P(708, 208), "DNA 损伤）", size: 8.2pt, weight: "bold")
  txt(P(708, 260), "1", size: 9.6pt, weight: "bold", fill: blu)
  atm_shape(P, 955, 232, col: brown)
  txt(P(1012, 244), "活性 ATM 激酶", size: 8.2pt, weight: "bold", fill: brown, anchor: "left")

  // 虚线弧形箭头：活性 ATM 指向下方的活性 ATM 激酶
  for k in range(0, 20) {
    let t = k / 21
    let x = (1 - t) * (1 - t) * (1 - t) * 935 + 3 * (1 - t) * (1 - t) * t * 810 + 3 * (1 - t) * t * t * 620 + t * t * t * 588
    let y = (1 - t) * (1 - t) * (1 - t) * 275 + 3 * (1 - t) * (1 - t) * t * 320 + 3 * (1 - t) * t * t * 335 + t * t * t * 430
    circ(P(x, y), 2.0, fill: black)
  }
  arrow(P(586, 420), P(585, 462), lw: 1.8pt, color: black, head: 11)

  // ---------- 中排左：不活跃的 p53-Mdm2 复合物 ----------
  txtl(P(105, 378), ("不活跃的", [p53-#text(fill: blu)[Mdm2]], "复合物"), size: 8.2pt, lh: 1.3, weight: "bold")
  p53_shape(P, 248, 452, col: black)
  mdm2_shape(P, 315, 440, col: blu)

  // ---------- 中排右：磷酸化的 p53（活性）与 Mdm2（失活） ----------
  txt(P(890, 388), [#text(fill: red)[磷酸-]#text(fill: green)[p53]], size: 8.6pt, weight: "bold")
  p53_shape(P, 900, 458, col: green)
  txt(P(846, 442), "P-", size: 8.6pt, weight: "bold", fill: red, anchor: "right")
  txt(P(900, 514), "活性", size: 8.2pt, weight: "bold", fill: green)

  txt(P(1035, 444), "+", size: 12pt, weight: "bold")

  txt(P(1162, 382), [#text(fill: red)[磷酸-]Mdm2], size: 8.6pt, weight: "bold")
  mdm2_shape(P, 1168, 460, col: black)
  txt(P(1118, 436), "P-", size: 8.6pt, weight: "bold", fill: red, anchor: "right")
  txtl(P(1162, 512), ("失活——", "无法结合 p53"), size: 8pt, lh: 1.3, weight: "bold")

  // ---------- 下排左：不活跃 Chk2 ----------
  txtl(P(165, 588), ("不活跃", "Chk2"), size: 8.2pt, lh: 1.3, weight: "bold")
  chk2_shape(P, 305, 628, col: black)

  // ---------- 下排右：磷酸化的 Chk2（活性） ----------
  txt(P(884, 632), "P-", size: 8.6pt, weight: "bold", fill: red, anchor: "left")
  chk2_shape(P, 985, 632, col: red)
  txt(P(1048, 622), "磷酸-Chk2", size: 8.2pt, weight: "bold", fill: red, anchor: "left")
  txt(P(1122, 662), "活性", size: 8.2pt, weight: "bold", fill: red)

  // ---------- 中央：活性 ATM 激酶（催化步骤 2） ----------
  txt(P(585, 504), "活性 ATM 激酶", size: 8.6pt, weight: "bold", fill: brown)
  atm_shape(P, 585, 570, col: brown)
  txt(P(512, 594), "2", size: 9.6pt, weight: "bold", fill: blu)

  // 步骤 2 的两条催化箭头
  arrow(P(352, 470), P(806, 478), lw: 2.4pt, color: black, head: 13)
  arrow(P(352, 628), P(866, 632), lw: 2.4pt, color: black, head: 13)
})
