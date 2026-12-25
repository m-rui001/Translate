// =====================================================================
// 图 11.6  中微子工厂 10 GeV FFAG 环单元光学：a) 周期轨道 Y(s)；
//           b) s=0 处相空间 (x, x')；c) 沿单元的 Bz(s)。
// 原图：fig_11_5.png（1358×981 px，三个上下排列面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(1358, 981, wcm: 16)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#context canvas({
  rect(0, 0, 1358, 981, fill: white, stroke: none)

  // ================= 面板 (a): 轨道 Y(s) =================
  let ax0 = 105
  let ax1 = 1290
  let ay0 = 24
  let ay1 = 424
  let SX(s) = ax0 + s / 9 * (ax1 - ax0)
  let SY1(y) = ay1 - (y + 0.7) / 0.9 * (ay1 - ay0)
  rect(ax0, ay0, ax1, ay1, fill: none, stroke: 0.8pt)
  // 磁铁（斜放的 QF/QD 块）
  let quad(xa, xb, y0, y1, label, lx) = {
    let yy0 = SY1(y0)
    let yy1 = SY1(y1)
    pl(((SX(xa), yy0), (SX(xb), yy0 + 8), (SX(xb), yy1 + 8), (SX(xa), yy1)),
       fill: rgb("#bcd0e8"), stroke: st(rgb("#2a4a9a"), 0.8pt), close: true)
    txt(SX(lx), SY1(0.22), label, size: 9pt)
  }
  quad(0.9, 2.3, -0.25, 0.35, [QF], 1.6)
  quad(2.55, 3.35, -0.25, 0.25, [QD], 2.95)
  quad(5.55, 7.1, -0.35, 0.2, [QF], 6.35)
  quad(7.4, 8.25, -0.42, 0.1, [QD], 7.85)
  // 5 条周期轨道（按原图近似）
  let cols = (rgb("#1f4fa8"), rgb("#2a9a9a"), rgb("#2a8a3a"), rgb("#c07a20"), rgb("#c02020"))
  let base = (
    (0.0, 0.05), (1.0, 0.07), (1.6, 0.09), (2.2, 0.07), (2.9, 0.03), (3.4, -0.05),
    (4.2, -0.15), (5.0, -0.28), (5.8, -0.40), (6.5, -0.46), (7.2, -0.46), (7.8, -0.44),
    (8.4, -0.38), (9.0, -0.34),
  )
  for j in range(0, 5) {
    let off = (j - 2) * 0.035
    let pts = base.map(p => (SX(p.at(0)), SY1(p.at(1) + off * (1 + p.at(0) * 0.08))))
    curve(pts, stroke: st(cols.at(j), 1.0pt))
  }
  // 刻度
  for i in range(0, 10) {
    ln((SX(i), ay1), (SX(i), ay1 - 7), stroke: 0.8pt)
    txt(SX(i), ay1 + 16, str(i), size: 8.5pt)
  }
  for (y, lab) in ((-0.6, [-0.6]), (-0.4, [-0.4]), (-0.2, [-0.2]), (0.0, [0]), (0.2, [0.2])) {
    ln((ax0, SY1(y)), (ax0 + 7, SY1(y)), stroke: 0.8pt)
    txt(ax0 - 7, SY1(y), lab, size: 8.5pt, anchor: "right")
  }
  txt(ax0 + 4, ay0 + 16, [(a)], size: 11pt, anchor: "left")
  txt(ax1 - 10, SY1(-0.05), [S (m)], size: 10pt, anchor: "right")
  txt(ax0 + 4, SY1(0.22), [Y (m)], size: 10pt, anchor: "left")
  txt(SX(1.3), SY1(-0.62), [10 GeV], size: 9pt, fill: rgb("#c02020"))
  txt(SX(4.9), SY1(-0.60), [5 GeV], size: 9pt, fill: rgb("#1f4fa8"))

  // ================= 面板 (b): x' vs x =================
  let bx0 = 105
  let bx1 = 620
  let by0 = 492
  let by1 = 922
  let XX(x) = bx0 + (x + 3.5) / 10.5 * (bx1 - bx0)
  let YX(xp) = by1 - (xp + 25) / 45 * (by1 - by0)
  rect(bx0, by0, bx1, by1, fill: none, stroke: 0.8pt)
  // 5 个能量点沿直线
  for i in range(0, 5) {
    let x = -3.2 + i * 2.45
    let xp = -23 + i * 10.2
    let cx = XX(x)
    let cy = YX(xp)
    ln((cx - 9, cy), (cx + 9, cy), stroke: st(rgb("#1f4fa8"), 1.4pt))
    ln((cx, cy - 9), (cx, cy + 9), stroke: st(rgb("#1f4fa8"), 1.4pt))
    txt(cx + 12, cy + 16, [5 GeV], size: 8.5pt, anchor: "left")
  }
  for (x, l) in ((-3, [-3]), (-2, [-2]), (-1, [-1]), (0, [0]), (1, [1]), (2, [2]), (3, [3]), (4, [4])) {
    ln((XX(x), by1), (XX(x), by1 - 7), stroke: 0.8pt)
    txt(XX(x), by1 + 16, l, size: 8.5pt)
  }
  for (xp, l) in ((-20, [-20]), (-15, [-15]), (-10, [-10]), (-5, [-5]), (0, [0]), (5, [5]), (10, [10]), (15, [15])) {
    ln((bx0, YX(xp)), (bx0 + 7, YX(xp)), stroke: 0.8pt)
    txt(bx0 - 7, YX(xp), l, size: 8.5pt, anchor: "right")
  }
  txt(bx0 + 4, by0 + 16, [(b)], size: 11pt, anchor: "left")
  txt((bx0 + bx1) / 2, by1 + 42, [x (cm)], size: 10pt)
  txt(bx0 + 4, by0 + 56, [x' (mrad)], size: 10pt, anchor: "left")

  // ================= 面板 (c): Bz vs S =================
  let cx0 = 690
  let cx1 = 1300
  let cy0 = 492
  let cy1 = 922
  let CS(s) = cx0 + (s - 0.5) / 3.5 * (cx1 - cx0)
  let CB(b) = cy1 - (b + 2) / 8 * (cy1 - cy0)
  rect(cx0, cy0, cx1, cy1, fill: none, stroke: 0.8pt)
  // Bz 曲线（按原图：先负向偏移，再在四极区上升）
  let bz5 = ((0.55, 0.2), (0.8, 0.1), (1.05, 0.0), (1.3, -0.55), (1.55, -0.9), (1.75, -0.85), (1.9, -0.2),
             (2.1, 0.6), (2.3, 1.1), (2.5, 1.3), (2.65, 2.2), (2.8, 4.2), (2.95, 5.4), (3.15, 5.5), (3.4, 4.6),
             (3.6, 3.6), (3.75, 2.8), (3.9, 1.9), (4.05, 1.5))
  let bz10 = ((0.55, 0.2), (0.85, 0.12), (1.1, 0.05), (1.35, -0.25), (1.55, -0.35), (1.75, -0.3), (1.95, 0.05),
              (2.15, 0.5), (2.4, 0.9), (2.6, 1.05), (2.8, 2.0), (2.95, 3.5), (3.15, 4.1), (3.4, 4.0),
              (3.65, 3.2), (3.85, 2.3), (4.05, 1.6))
  curve(bz5.map(p => (CS(p.at(0)), CB(p.at(1)))), stroke: st(rgb("#1f4fa8"), 1.2pt))
  curve(bz10.map(p => (CS(p.at(0)), CB(p.at(1)))), stroke: st(rgb("#2a9a9a"), 1.2pt))
  for i in range(0, 8) {
    let s = 0.5 + i * 0.5
    ln((CS(s), cy1), (CS(s), cy1 - 7), stroke: 0.8pt)
    txt(CS(s), cy1 + 16, str(s), size: 8.5pt)
  }
  for b in (-2, 0, 2, 4, 6) {
    ln((cx0, CB(b)), (cx0 + 7, CB(b)), stroke: 0.8pt)
    txt(cx0 - 7, CB(b), str(b), size: 8.5pt, anchor: "right")
  }
  txt(cx0 + 4, cy0 + 16, [(c)], size: 11pt, anchor: "left")
  txt((cx0 + cx1) / 2, cy1 + 42, [S (m)], size: 10pt)
  txt(cx0 + 4, cy0 + 56, [Bz (T)], size: 10pt, anchor: "left")
  txt(CS(1.6), CB(-1.7), [10 GeV], size: 9pt, fill: rgb("#2a9a9a"))
  txt(CS(2.55), CB(6.4), [5 GeV], size: 9pt, fill: rgb("#1f4fa8"))
})
