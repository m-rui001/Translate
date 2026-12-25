// =====================================================================
// 图 12.15 —— AZMX1000、AZMX1100 与 AZ31 的拉伸应力–应变曲线
// 原图:figures/fig_12_15.png(1015×741)
// (a) AZMX1000:T6 与 T4;(b) AZMX1100:BH 与 T4;
// (c) AZ31:BH 与 T4 (b)(c) 曲线起点沿应变轴平移,以空心圆标出原点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1015
#let H = 741
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.0pt, lang: "en")

#let red = rgb("#e02a1a")

// 折线
#let curve(pts, stroke: black + 1.4pt) = {
  for i in range(0, pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke)
  }
}

// 面板外框与刻度；(b)(c) 原点偏移 x-origin
#let panel-frame(x0, y0, x1, y1, xmax, x-origin: 0, ymax: 300) = {
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.2pt)
  for k in range(0, int(xmax / 0.1) + 1) {
    let e = k * 0.1
    let xx = x0 + e / xmax * (x1 - x0)
    if xx <= x1 + 2 {
      draw.line(P(xx, y1), P(xx, y1 - 10), stroke: black + 1.0pt)
      draw.line(P(xx, y0), P(xx, y0 + 10), stroke: black + 1.0pt)
      txt(xx, y1 + 20, if k == 0 { "0.0" } else { "0." + str(k) }, size: 11.2pt)
    }
  }
  for k in range(0, 7) {
    let yy = y1 - k * 50 / ymax * (y1 - y0)
    draw.line(P(x0, yy), P(x0 + 10, yy), stroke: black + 1.0pt)
    draw.line(P(x1, yy), P(x1 - 10, yy), stroke: black + 1.0pt)
    txt(x0 - 9, yy, str(k * 50), size: 11.2pt, anchor: "east")
  }
}

// 图例（右上角短线段 + 文字）
#let legend(x, y, lab, col, second: none, second-col: black) = {
  draw.line(P(x, y), P(x + 44, y), stroke: col + 1.7pt)
  txt(x + 52, y, lab, size: 10.5pt, anchor: "west")
  if second != none {
    draw.line(P(x, y + 26), P(x + 44, y + 26), stroke: second-col + 1.7pt)
    txt(x + 52, y + 26, second, size: 10.5pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== (a) AZMX1000 ====================
  txt(8, 20, [(a)], size: 15pt)
  let ax0 = 114
  let ax1 = 500
  let ay0 = 32
  let ay1 = 322
  panel-frame(ax0, ay0, ax1, ay1, 0.35)
  let XA(e) = ax0 + e / 0.35 * (ax1 - ax0)
  let YA(s) = ay1 - s / 300 * (ay1 - ay0)
  txt((ax0 + ax1) / 2, ay1 + 46, [应变], size: 11.5pt)
  txt(34, (ay0 + ay1) / 2, [应力（MPa）], size: 11.5pt, rot: -90deg)
  // T6 红
  curve(((0, 0), (0.003, 196), (0.006, 208), (0.01, 214), (0.02, 220), (0.04, 232),
         (0.07, 246), (0.10, 254), (0.14, 259), (0.18, 259), (0.22, 253), (0.27, 244)).map(p => (XA(p.at(0)), YA(p.at(1)))),
        stroke: red + 1.5pt)
  // T4 黑
  curve(((0, 0), (0.004, 148), (0.012, 172), (0.025, 188), (0.05, 208), (0.10, 228),
         (0.15, 238), (0.20, 240), (0.26, 238), (0.30, 233), (0.33, 218)).map(p => (XA(p.at(0)), YA(p.at(1)))),
        stroke: black + 1.5pt)
  legend(398, 48, [T6], red, second: [T4], second-col: black)
  txt(XA(0.232), YA(32), [AZMX1000], size: 18pt)

  // ==================== (b) AZMX1100 ====================
  txt(8, 388, [(b)], size: 15pt)
  let bx0 = 114
  let bx1 = 500
  let by0 = 398
  let by1 = 687
  // x 轴原点右移 0.02
  panel-frame(bx0, by0, bx1, by1, 0.4, x-origin: 0.02)
  let XB(e) = bx0 + e / 0.4 * (bx1 - bx0)
  let YB(s) = by1 - s / 300 * (by1 - by0)
  txt((bx0 + bx1) / 2, by1 + 46, [应变], size: 11.5pt)
  txt(34, (by0 + by1) / 2, [应力（MPa）], size: 11.5pt, rot: -90deg)
  // T4 黑
  curve(((0, 0), (0.004, 90), (0.012, 155), (0.025, 185), (0.05, 210), (0.10, 236),
         (0.15, 250), (0.20, 252), (0.25, 250), (0.29, 246), (0.30, 235)).map(p => (XB(p.at(0)), YB(p.at(1)))),
        stroke: black + 1.5pt)
  // BH 红（起点平移 0.02，空心圆标记）
  let bhc = ((0.02, 0), (0.021, 100), (0.023, 185), (0.03, 238), (0.036, 232), (0.042, 240),
             (0.05, 243), (0.07, 255), (0.10, 262), (0.15, 270), (0.20, 270), (0.24, 266),
             (0.28, 257), (0.295, 232))
  curve(bhc.map(p => (XB(p.at(0)), YB(p.at(1)))), stroke: red + 1.5pt)
  circ(XB(0.02), YB(0), 7.0, fill: white, stroke: black + 1.2pt)
  legend(398, 414, [BH], red, second: [T4], second-col: black)
  txt(XB(0.232), YB(32), [AZMX1100], size: 18pt)

  // ==================== (c) AZ31 ====================
  txt(538, 388, [(c)], size: 15pt)
  let cx0 = 608
  let cx1 = 993
  let cy0 = 398
  let cy1 = 687
  panel-frame(cx0, cy0, cx1, cy1, 0.4, x-origin: 0.02)
  let XC(e) = cx0 + e / 0.4 * (cx1 - cx0)
  let YC(s) = cy1 - s / 300 * (cy1 - cy0)
  txt((cx0 + cx1) / 2, cy1 + 46, [应变], size: 11.5pt)
  txt(528, (cy0 + cy1) / 2, [应力（MPa）], size: 11.5pt, rot: -90deg)
  // T4 黑
  curve(((0, 0), (0.004, 90), (0.012, 160), (0.025, 190), (0.05, 215), (0.10, 232),
         (0.15, 242), (0.20, 248), (0.25, 250), (0.28, 248), (0.295, 240)).map(p => (XC(p.at(0)), YC(p.at(1)))),
        stroke: black + 1.5pt)
  // BH 红
  curve(((0.02, 0), (0.021, 100), (0.023, 180), (0.028, 208), (0.04, 222), (0.06, 236),
         (0.10, 245), (0.15, 249), (0.20, 250), (0.25, 250), (0.29, 247), (0.31, 239),
         (0.32, 226)).map(p => (XC(p.at(0)), YC(p.at(1)))),
        stroke: red + 1.5pt)
  circ(XC(0.02), YC(0), 7.0, fill: white, stroke: black + 1.2pt)
  legend(896, 414, [BH], red, second: [T4], second-col: black)
  txt(XC(0.262), YC(32), [AZ31], size: 18pt)
})
