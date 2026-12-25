// =====================================================================
// 图 11.14 —— 变形温度对疲劳寿命与屈服强度的影响
// 原图:figures/fig_11_14.png(670×1035)
// (a) 疲劳失效循环数 N_f 随变形温度 T 的变化,并标出 ε+γ 与 γ 区;
// (b) 0.2% 屈服强度 σ_0.2 随温度变化,划分 Range I/II/III,
//     底部标出 M_s、M_s^σ、A_s、A_f、M_d 特征温度。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 1035
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// 空心圆数据点
#let opoint(x, y) = circ(x, y, 5.8, fill: white, stroke: black + 1.5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 161
  let x1 = 631
  let X(T) = x0 + (T - 200) / 350 * (x1 - x0)
  let T(xx) = 200 + (xx - x0) / (x1 - x0) * 350

  // ==================== (a) 疲劳寿命 ====================
  let ya0 = 62
  let ya1 = 456
  let Ya(v) = ya1 - v / 30000 * (ya1 - ya0)
  rect(x0, ya0, x1, ya1, fill: none, stroke: black + 1.4pt)
  // 刻度
  for k in range(0, 13) {
    let Tk = 200 + k * 25
    let xx = X(Tk)
    draw.line(P(xx, ya1), P(xx, ya1 - 7), stroke: black + 1.1pt)
    if calc.rem(k, 2) == 0 {
      txt(xx, ya1 + 20, str(Tk), size: 6.6pt)
    }
  }
  for k in range(0, 7) {
    let yy = Ya(k * 5000)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.1pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.1pt)
    txt(x0 - 8, yy, str(k * 5000), size: 6.6pt, anchor: "east")
  }
  txt((x0 + x1) / 2, ya1 + 48, [变形温度，$T$ / K], size: 7.7pt)
  txt(34, (ya0 + ya1) / 2, [失效循环数，$N_f$ / 周], size: 7.7pt, rot: -90deg)
  // 数据点与虚线连接
  let pa = ((220, 2300), (275, 3000), (293, 2050), (320, 4300), (376, 8300),
            (422, 22400), (472, 4900), (523, 900))
  for i in range(0, pa.len() - 1) {
    let a = pa.at(i)
    let b = pa.at(i + 1)
    draw.line(P(X(a.at(0)), Ya(a.at(1))), P(X(b.at(0)), Ya(b.at(1))), stroke: black + 1.2pt,
              dash: (1.8pt, 1.8pt))
  }
  for p in pa {
    opoint(X(p.at(0)), Ya(p.at(1)))
  }
  // 分界竖虚线（ε+γ / γ 约 472 K）
  let xd = X(472)
  draw.line(P(xd, ya0), P(xd, ya1), stroke: black + 1.3pt, dash: (4pt, 3pt))
  // 顶部区域双箭头与标注
  txt(398, 88, [$epsilon + gamma$], size: 8.2pt, weight: "bold")
  draw.line(P(x0 + 2, 108), P(xd - 4, 108), stroke: black + 1.5pt)
  ln(((x0 + 2, 108), (x0 + 14, 102), (x0 + 14, 114)), fill: black, stroke: none)
  ln(((xd - 4, 108), (xd - 16, 102), (xd - 16, 114)), fill: black, stroke: none)
  txt(576, 88, [$gamma$], size: 8.2pt, weight: "bold")
  draw.line(P(xd + 4, 108), P(x1 - 2, 108), stroke: black + 1.5pt)
  ln(((xd + 4, 108), (xd + 16, 102), (xd + 16, 114)), fill: black, stroke: none)
  ln(((x1 - 2, 108), (x1 - 14, 102), (x1 - 14, 114)), fill: black, stroke: none)
  txt(296, 48, [(a)], size: 9.4pt)

  // ==================== (b) 屈服强度 ====================
  let yb0 = 590
  let yb1 = 933
  let Yb(v) = yb1 - (v - 100) / 250 * (yb1 - yb0)
  rect(x0, yb0, x1, yb1, fill: none, stroke: black + 1.4pt)
  for k in range(0, 15) {
    let Tk = 200 + k * 25
    let xx = X(Tk)
    draw.line(P(xx, yb1), P(xx, yb1 - 7), stroke: black + 1.1pt)
    if calc.rem(k, 2) == 0 {
      txt(xx, yb1 + 20, str(Tk), size: 6.6pt)
    }
  }
  for k in range(0, 6) {
    let v = 100 + k * 50
    let yy = Yb(v)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.1pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.1pt)
    txt(x0 - 8, yy, str(v), size: 6.6pt, anchor: "east")
  }
  txt((x0 + x1) / 2, yb1 + 48, [变形温度，$T$ / K], size: 7.7pt)
  txt(34, (yb0 + yb1) / 2, [规定塑性延伸强度，$sigma_(0.2)$ / MPa], size: 7.7pt, rot: -90deg)
  txt(140, 560, [(b)], size: 9.4pt)
  // 特征区虚线
  for Tk in (314, 375, 476) {
    draw.line(P(X(Tk), yb0), P(X(Tk), yb1), stroke: black + 1.2pt, dash: (4pt, 3pt))
  }
  txt(272, 628, [区间 I], size: 7.2pt, weight: "bold")
  txt(452, 628, [II], size: 7.2pt, weight: "bold")
  txt(580, 628, [III], size: 7.2pt, weight: "bold")
  // 数据点与虚线连接
  let pb = ((221, 288), (264, 253), (293, 240), (322, 260), (376, 283),
            (421, 202), (471, 196), (523, 173))
  for i in range(0, pb.len() - 1) {
    let a = pb.at(i)
    let b = pb.at(i + 1)
    draw.line(P(X(a.at(0)), Yb(a.at(1))), P(X(b.at(0)), Yb(b.at(1))), stroke: black + 1.2pt,
              dash: (1.8pt, 1.8pt))
  }
  for p in pb {
    opoint(X(p.at(0)), Yb(p.at(1)))
  }
  // 底部特征温度箭头
  for (Tk, lab, dx) in ((324, [$M_s$], 0), (364, [$M_s^sigma$], 0), (395, [$A_s$], 0),
                        (420, [$A_f$], 0), (476, [$M_d$], 0)) {
    let xx = X(Tk)
    arrow((xx, 903), (xx, yb1 + 2), stroke: black + 1.8pt, fill: black, head: 12, wing: 5.0)
    txt(xx + dx, 886, lab, size: 6.6pt)
  }
})
