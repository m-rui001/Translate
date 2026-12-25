// =====================================================================
// 图 12.13 —— AZ31 与 6N01 铝合金的拉伸名义应力–应变曲线
// 原图:figures/fig_12_13.png(1015×403)
// (a) AZ31 镁合金:T5(红虚线)与 AZ31 黑实线对比,空心粗箭头示强化;
// (b) 6N01Al 合金:T4、T6 与 6N01Al alloy-T6(蓝)三条曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1015
#let H = 403
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

#let red = rgb("#e02020")
#let blue = rgb("#2038b8")

// 光滑折线绘制（直接连线，采样点足够密集即可）
#let curve(pts, stroke: black + 1.8pt, dash: none) = {
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    if dash == none {
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
    } else {
      draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, dash: dash)
    }
  }
}

// 坐标轴（带刻度）
#let axes(x0, y0, x1, y1, ymax-step, xmax: 30, ymax: 300) = {
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.5pt)
  for k in range(0, 7) {
    let xx = x0 + k * 5 / 30 * (x1 - x0)
    draw.line(P(xx, y1), P(xx, y1 - 8), stroke: black + 1.2pt)
    draw.line(P(xx, y0), P(xx, y0 + 8), stroke: black + 1.2pt)
    txt(xx, y1 + 22, str(k * 5), size: 6.6pt)
  }
  for k in range(0, int(ymax / ymax-step) + 1) {
    let v = k * ymax-step
    let yy = y1 - v / ymax * (y1 - y0)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.2pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.2pt)
    txt(x0 - 9, yy, str(v), size: 6.6pt, anchor: "east")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== (a) AZ31 ====================
  txt(10, 22, [(a)], size: 7.7pt)
  let ax0 = 120
  let ax1 = 448
  let ay0 = 34
  let ay1 = 342
  axes(ax0, ay0, ax1, ay1, 50, xmax: 30, ymax: 300)
  let XA(e) = ax0 + e / 30 * (ax1 - ax0)
  let YA(s) = ay1 - s / 300 * (ay1 - ay0)
  txt((ax0 + ax1) / 2, ay1 + 48, [名义应变，$epsilon_n$（%）], size: 7.2pt)
  txt(34, (ay0 + ay1) / 2, [名义应力，$sigma_n$ / MPa], size: 7.2pt, rot: -90deg)

  // T5 红长虚线
  curve(((0, 0), (0.4, 70), (0.8, 150), (1.6, 180), (3, 200), (5, 216), (6.5, 222),
         (9, 220), (12, 215), (15, 205), (17.2, 186)).map(p => (XA(p.at(0)), YA(p.at(1)))),
        stroke: red + 1.9pt, dash: (8pt, 4pt))
  // AZ31 黑实线
  curve(((0, 0), (0.4, 95), (0.8, 170), (2, 210), (4, 238), (6, 248), (8, 248),
         (10, 245), (12, 242), (15, 244), (18, 245), (20, 242), (21, 237), (21.6, 225)).map(p => (XA(p.at(0)), YA(p.at(1)))),
        stroke: black + 1.9pt)
  // 粉红半透明高亮带（强化示意）
  ln(((XA(2.8), YA(220)), (XA(8.6), YA(246)), (XA(8.9), YA(237)), (XA(3.2), YA(208))),
     close: true, fill: rgb("#f2b6b6"), stroke: none)
  // 空心向上块箭头
  ln(((XA(4.9), YA(228)), (XA(6.3), YA(228)), (XA(6.3), YA(252)), (XA(7.2), YA(252)),
      (XA(5.6), YA(272)), (XA(4.0), YA(252)), (XA(4.9), YA(252))),
     close: true, fill: white, stroke: black + 1.6pt)
  txt(XA(6.4), YA(186), [T5], size: 7.2pt)
  txt(XA(21.4), YA(252), [AZ31], size: 7.2pt, anchor: "west")

  // ==================== (b) 6N01 ====================
  txt(520, 22, [(b)], size: 7.7pt)
  let bx0 = 584
  let bx1 = 948
  let by0 = 34
  let by1 = 342
  // 右图纵轴到 350（刻度 0..300）
  rect(bx0, by0, bx1, by1, fill: none, stroke: black + 1.5pt)
  let XB(e) = bx0 + e / 30 * (bx1 - bx0)
  let YB(s) = by1 - s / 350 * (by1 - by0)
  for k in range(0, 7) {
    let xx = bx0 + k * 5 / 30 * (bx1 - bx0)
    draw.line(P(xx, by1), P(xx, by1 - 8), stroke: black + 1.2pt)
    draw.line(P(xx, by0), P(xx, by0 + 8), stroke: black + 1.2pt)
    txt(xx, by1 + 22, str(k * 5), size: 6.6pt)
  }
  for k in range(0, 7) {
    let yy = YB(k * 50)
    draw.line(P(bx0, yy), P(bx0 + 8, yy), stroke: black + 1.2pt)
    draw.line(P(bx1, yy), P(bx1 - 8, yy), stroke: black + 1.2pt)
    txt(bx0 - 9, yy, str(k * 50), size: 6.6pt, anchor: "east")
  }
  txt((bx0 + bx1) / 2, by1 + 48, [名义应变（%）], size: 7.2pt)
  txt(500, (by0 + by1) / 2, [名义应力 / MPa], size: 7.2pt, rot: -90deg)

  // T6 红实线
  curve(((0, 0), (0.4, 120), (0.8, 275), (1.2, 290), (3, 292), (5, 298), (7, 303),
         (9, 308), (11, 310), (13, 308), (15, 302), (18, 295), (20, 282), (21.8, 252)).map(p => (XB(p.at(0)), YB(p.at(1)))),
        stroke: red + 1.9pt)
  // T4 黑实线
  curve(((0, 0), (0.4, 110), (0.8, 180), (1.5, 202), (3, 225), (5, 244), (8, 256),
         (10, 262), (12, 263), (14, 258), (16, 248), (18, 235), (20, 214), (21, 196)).map(p => (XB(p.at(0)), YB(p.at(1)))),
        stroke: black + 1.9pt)
  // 6N01Al-T6 蓝实线
  curve(((0, 0), (0.4, 110), (0.7, 275), (1.2, 282), (3, 270), (5, 275), (7, 281),
         (10, 286), (12, 286), (14, 282), (16, 270), (18, 250), (20, 218), (21, 180),
         (21.6, 120), (22, 40)).map(p => (XB(p.at(0)), YB(p.at(1)))),
        stroke: blue + 1.9pt)
  txt(XB(21.7), YB(316), [T6], size: 7.7pt, weight: "bold", fill: red)
  txt(XB(21.2), YB(240), [T4], size: 7.7pt, weight: "bold")
  txt(XB(9.2), YB(64), [6N01 铝合金-T6], size: 7.2pt, fill: blue)
})
