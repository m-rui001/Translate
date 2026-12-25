// ============================================================
//  图 43-2（原 fig_43_card2.png） 定位时间与 log2(D/S + 0.5) 的
//  线性关系：摇杆 5 种距离 D（16/8/4/2/1 cm）的虚线拟合与实测点，
//  以及鼠标的实线拟合。
//  原图 751×757；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 751
#let H = 757
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let figpage(wcm, hpx, wpx, body) = {
  set page(width: wcm * 1cm, height: wcm * hpx / wpx * 1cm, margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn", size: 8pt)
  body
}

#figpage(wcm, H, W, context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ln(a, b, t: 1.2pt, dash: none) = {
    if dash == none { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: t)) }
    else { draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: t, dash: dash)) }
  }
  let txt(x, y, body, size: 10pt, anchor: "center", weight: "regular", angle: 0deg) = {
    let c = text(size: size, weight: weight, body)
    if angle != 0deg { c = rotate(angle, reflow: true, c) }
    draw.content(P(x, y), anchor: anchor, c)
  }
  let mark(x, y, kind, r: 7, fill: white) = {
    if kind == "diamond" {
      let pts = ((x, y - r), (x + r, y), (x, y + r), (x - r, y))
      draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.6pt), fill: fill, close: true)
    } else if kind == "square" {
      draw.rect(P(x - r, y - r), P(x + r, y + r), fill: fill, stroke: (paint: ink, thickness: 1.6pt))
    } else if kind == "tri-down" {
      draw.line(P(x - r, y - r * 0.8), P(x + r, y - r * 0.8), P(x, y + r), stroke: (paint: ink, thickness: 1.6pt), fill: fill, close: true)
    } else if kind == "tri-up" {
      draw.line(P(x - r, y + r * 0.8), P(x + r, y + r * 0.8), P(x, y - r), stroke: (paint: ink, thickness: 1.6pt), fill: fill, close: true)
    } else {
      draw.circle(P(x, y), radius: r * u, fill: fill, stroke: (paint: ink, thickness: 1.6pt))
    }
  }

  // ---------- 坐标框 ----------
  draw.rect(P(50, 36), P(715, 610), fill: none, stroke: (paint: ink, thickness: 1.2pt))
  // 纵轴刻度
  for (yy, lab) in ((40, [3]), (290, [2]), (540, [1])) {
    ln((44, yy), (50, yy))
    ln((715, yy), (721, yy))
    txt(32, yy, lab, size: 11.0pt)
  }
  txt(20, 320, [定位时间（秒）], size: 11.0pt, angle: -90deg)
  // 横轴刻度
  let xs = (120, 215, 310, 405, 500, 595, 690)
  for (i, xx) in xs.enumerate() {
    ln((xx, 610), (xx, 618))
    txt(xx, 640, str(i), size: 11.0pt)
  }
  txt(400, 686, [log₂ (D/S + 0.5)], size: 11.0pt)
  txt(385, 80, [摇杆　T_pos = K_D + 0.1 log₂(D/S + 0.5)], size: 10.4pt)

  // ---------- 图例（左上）----------
  txt(245, 122, [D], size: 11.0pt)
  txt(370, 122, [K_D], size: 11.0pt)
  ln((125, 138), (280, 138), t: 0.9pt)
  let legend = (
    (160, "diamond", [16cm], [1.68]),
    (195, "square", [8cm], [1.44]),
    (228, "tri-down", [4cm], [1.26]),
    (262, "tri-up", [2cm], [1.17]),
    (295, "circle", [1cm], [1.05]),
  )
  for (yy, kind, d, kd) in legend {
    ln((125, yy), (185, yy), t: 1.3pt, dash: "dashed")
    mark(155, yy, kind, r: 6)
    txt(245, yy, d, size: 10.6pt)
    txt(370, yy, kd, size: 10.6pt)
  }

  // ---------- 五条摇杆虚线 ----------
  ln((180, 345), (700, 150), t: 1.4pt, dash: "dashed")
  ln((180, 362), (700, 198), t: 1.4pt, dash: "dashed")
  ln((180, 378), (700, 245), t: 1.4pt, dash: "dashed")
  ln((180, 394), (700, 286), t: 1.4pt, dash: "dashed")
  ln((165, 408), (700, 326), t: 1.4pt, dash: "dashed")

  // 各距离实测点
  for (xx, yy) in ((120, 365), (405, 272), (500, 215), (595, 160), (690, 105)) {
    mark(xx, yy, "diamond", r: 7)
  }
  for (xx, yy) in ((120, 385), (310, 312), (405, 295), (500, 265), (595, 228)) {
    mark(xx, yy, "square", r: 6.5)
  }
  for (xx, yy) in ((215, 355), (310, 332), (405, 318), (500, 288), (595, 255)) {
    mark(xx, yy, "tri-down", r: 7)
  }
  for (xx, yy) in ((120, 410), (215, 390), (310, 372), (405, 350), (500, 322), (595, 300)) {
    mark(xx, yy, "tri-up", r: 7)
  }
  for (xx, yy) in ((120, 438), (215, 420), (310, 400), (405, 385), (500, 368), (595, 350), (690, 335)) {
    mark(xx, yy, "circle", r: 7)
  }

  // ---------- 鼠标实线 ----------
  ln((120, 430), (700, 340), t: 1.6pt)
  for (xx, yy) in ((120, 430), (215, 418), (310, 405), (405, 392), (500, 378), (595, 362), (690, 345)) {
    mark(xx, yy, "circle", r: 4.5, fill: ink)
  }
  txt(340, 470, [鼠标], size: 11.0pt)
  ln((390, 470), (450, 470), t: 1.6pt)
  mark(420, 470, "circle", r: 4.5, fill: ink)
  txt(445, 510, [T_pos = 1.03 + 0.096 log₂(D/S + 0.5)], size: 10.2pt)
}, length: 1cm))
