// 图 2.122 —— 背景选择：有害突变(红)与中性突变(蓝)、功能区域(灰条)与高适应度单倍型
// 原图 844×524，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 844
#let H = 524
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#3a3ad0")
  let rd = rgb("#f05a4a")
  let gy = rgb("#a8a8a8")
  let w = 4pt
  // 顶部正文残行
  txt(5, 18, "region.", size: 8.2pt, anchor: "west")
  // 左侧 11 条单倍型
  let rows(n, x0, x1, y0, dy) = {
    for i in range(n) { ln((x0, y0 + i * dy), (x1, y0 + i * dy), stroke: st(o, w)) }
  }
  rows(11, 45, 480, 145, 33)
  // 灰色功能区域条（每行中央）
  let greys = ((80, 260), (140, 340), (150, 300), (160, 240), (200, 300), (160, 330), (160, 330), (160, 330), (160, 330), (160, 330), (160, 340))
  // 蓝/红点位置（每行）
  let dots = (
    ((60, blue), (110, blue), (160, rd), (245, blue), (300, blue), (420, blue)),
    ((130, blue), (200, rd), (260, blue), (330, blue)),
    ((170, blue), (215, rd), (310, blue)),
    ((160, blue), (250, rd), (365, blue)),
    ((100, blue), (390, blue)),
    ((110, blue), (320, blue)),
    ((60, blue), (150, blue), (380, blue)),
    ((70, blue), (220, blue), (390, blue)),
    ((80, blue), (250, blue)),
    ((60, blue), (170, blue), (270, blue), (370, blue)),
    ((120, blue), (230, blue), (400, blue)),
  )
  for (i, row) in dots.enumerate() {
    let y = 145 + i * 33
    rect(greys.at(i).at(0), y - 8, greys.at(i).at(0) + 90, y + 6, fill: gy, stroke: st(gy, 0.1pt))
    for (dx, col) in row {
      circle(70 + dx, y, 9, fill: col, stroke: none)
    }
  }
  // 标注箭头
  arr((150, 70), (175, 130), col: o, t: 2pt, scale: 0.5)
  txt(60, 70, "DELETERIOUS", size: 10pt, anchor: "west")
  arr((360, 90), (350, 130), col: o, t: 2pt, scale: 0.5)
  txt(345, 90, "中性", size: 10pt, anchor: "west")
  arr((320, 490), (300, 470), col: o, t: 2pt, scale: 0.5)
  txt(320, 490, "FUNCTIONAL", size: 10pt, anchor: "west"); txt(350, 520, "REGION", size: 10pt, anchor: "west")
  // TIME 箭头
  ln((500, 210), (640, 210), stroke: st(o, 2pt), dash: "dashed")
  arr((500, 210), (650, 210), col: o, t: 2.4pt, scale: 0.7)
  txt(520, 170, "时间", size: 10.9pt, anchor: "west")
  // 高适应度单倍型括号
  ln((438, 345), (470, 345), stroke: st(o, 3pt)); ln((438, 430), (470, 430), stroke: st(o, 3pt))
  ln((470, 345), (470, 430), stroke: st(o, 3pt))
  curve(((470, 380), (540, 380), (620, 330), (720, 280)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 0.7, fill: o))
  curve(((470, 380), (540, 400), (620, 450), (720, 480)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 0.7, fill: o))
  txt(540, 480, "HIGH-FITNESS", size: 10pt, anchor: "west"); txt(600, 510, "单倍型", size: 10pt, anchor: "west")
  // 右侧 11 条单倍型（部分新突变）
  rows(11, 730, 1080, 145, 33)
  for i in range(11) {
    let y = 145 + i * 33
    rect(800, y - 8, 860, y + 6, fill: gy, stroke: st(gy, 0.1pt))
    for (dx, col) in ((50, blue), (170, blue), (250, blue), (360, blue)) {
      if not (i in (2, 5, 7, 9) and dx == 170) {
        circle(720 + dx, y, 9, fill: col, stroke: none)
      }
    }
  }
  // 新突变红色点（中间数行）
  for i in (1, 2, 3, 4, 5, 6) {
    circle(900, 145 + i * 33, 9, fill: rd, stroke: none)
  }
  // NEW MUTATION 标注
  curve(((950, 110), (930, 130), (910, 145)), stroke: st(o, 2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  txt(950, 90, "新", size: 10pt); txt(970, 120, "突变", size: 10pt)
  // 右侧括号
  ln((1070, 110), (1090, 110), stroke: st(o, 3pt)); ln((1070, 480), (1090, 480), stroke: st(o, 3pt)); ln((1090, 110), (1090, 480), stroke: st(o, 3pt))
})
