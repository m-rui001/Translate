// =====================================================================
// 图 11.5 —— FCC 与 BCC 晶体点阵中的 Thompson 四面体/八面体及几何尺寸
// 原图：figures/fig_11_5.png（1016×624）
// (a)(b)(c) FCC 点阵（γ 相）中的四面体（√2/2 aγ）；(d)(e)(f) BCC 点阵（α 相）中的四面体（√3/2 aα, aα）
// 说明：三维晶体几何为矢量示意近似，保留坐标轴、点阵框、分数尺寸与颜色
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 624
#let wcm = 15.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let cblue = rgb("#5b9bd5")
#let dimblue = rgb("#7fa8d8")

// 立方点阵框（前表面矩形 + (dx,dy) 深度向量），细蓝线
#let cube(x0, y0, w, h, dx: 84, dy: -38) = {
  let st = cblue + 1.0pt
  // 前表面
  draw.line(P(x0, y0), P(x0 + w, y0), P(x0 + w, y0 + h), P(x0, y0 + h), close: true, stroke: st)
  // 后表面
  draw.line(P(x0 + dx, y0 + dy), P(x0 + w + dx, y0 + dy), P(x0 + w + dx, y0 + dy + h), P(x0 + dx, y0 + dy + h), close: true, stroke: st)
  // 深度棱
  for (px, py) in ((x0, y0), (x0 + w, y0), (x0 + w, y0 + h), (x0, y0 + h)) {
    draw.line(P(px, py), P(px + dx, py + dy), stroke: st)
  }
}

// 坐标轴三箭头（原点 o）
#let axes(o, up, right, left, lab: "gamma", upx: 0pt) = {
  let st = black + 1.5pt
  let (ox, oy) = o
  let (ux, uy) = up
  let (rx, ry) = right
  let (lx, ly) = left
  draw.line(P(ox, oy), P(ux, uy), stroke: st)
  ln(((ux, uy - 2), (ux - 6, uy + 12), (ux + 6, uy + 12)), fill: black, stroke: none)
  draw.line(P(ox, oy), P(rx, ry), stroke: st)
  ln(((rx + 2, ry), (rx - 12, ry - 5), (rx - 12, ry + 5)), fill: black, stroke: none)
  draw.line(P(ox, oy), P(lx, ly), stroke: st)
  ln(((lx - 2, ly + 1), (lx + 11, ly - 6), (lx + 8, ly + 6)), fill: black, stroke: none)
  if lab == "gamma" {
    txt(ux + 2, uy - 16, [001_γ], size: 11pt)
    txt(rx + 18, ry + 2, [010_γ], size: 11pt)
    txt(lx - 4, ly + 16, [100_γ], size: 11pt)
  } else {
    txt(ux + 2, uy - 16, [001_α], size: 11pt)
    txt(rx + 18, ry + 2, [010_α], size: 11pt)
    txt(lx - 4, ly + 16, [100_α], size: 11pt)
  }
}

// 蓝色双向尺寸箭头
#let dim(a, b) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let dx = x1 - x0
  let dy = y1 - y0
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let nx = -uy
  let ny = ux
  draw.line(P(x0, y0), P(x1, y1), stroke: dimblue + 0.9pt)
  ln(((x0, y0), (x0 + ux * 8 + nx * 4, y0 + uy * 8 + ny * 4), (x0 + ux * 8 - nx * 4, y0 + uy * 8 - ny * 4)), fill: dimblue, stroke: none)
  ln(((x1, y1), (x1 - ux * 8 + nx * 4, y1 - uy * 8 + ny * 4), (x1 - ux * 8 - nx * 4, y1 - uy * 8 - ny * 4)), fill: dimblue, stroke: none)
}

#let clabel(x, y, body, s: "gamma") = txt(x, y, body, size: 11.5pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) FCC 四面体对（蓝） =================
  txt(8, 20, [(a)], size: 15pt, weight: "bold")
  cube(65, 95, 140, 160, dx: 84, dy: -37)
  txt(175, 68, [FCC 晶胞], size: 11.5pt, fill: cblue)
  axes((170, 240), (175, 26), (326, 240), (42, 300), lab: "gamma")
  // 蓝色沙漏形四面体对
  let bfill = rgb("#4f82c8").transparentize(15%)
  ln(((62, 98), (166, 95), (116, 170), (166, 245), (60, 245), (106, 170)), fill: bfill, stroke: none)
  let tk = black + 2.0pt
  for (p, q) in (((62, 98), (166, 95)), ((166, 95), (60, 245)), ((60, 245), (166, 245)), ((166, 245), (62, 98)), ((62, 98), (60, 245))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }
  // 尺寸标注 √2/2 aγ（竖直与水平）
  dim((190, 98), (190, 240))
  clabel(186, 142, [$frac(sqrt(2), 2) a_gamma$])
  dim((65, 272), (200, 272))
  clabel(128, 296, [$frac(sqrt(2), 2) a_gamma$])

  // ================= (b) FCC 八面体（绿） =================
  txt(365, 22, [(b)], size: 15pt, weight: "bold")
  cube(390, 100, 142, 160, dx: 82, dy: -40)
  axes((470, 238), (473, 26), (625, 238), (335, 300), lab: "gamma")
  // 绿色八面体
  let gfill = rgb("#5fc47c").transparentize(15%)
  ln(((485, 75), (585, 170), (545, 235), (485, 295), (450, 235), (430, 170)), fill: gfill, stroke: none)
  let oct = (
    ((485, 75), (585, 170)), ((585, 170), (485, 295)), ((485, 295), (430, 170)), ((430, 170), (485, 75)),
    ((485, 75), (545, 235)), ((545, 235), (430, 170)), ((545, 235), (485, 295)), ((485, 75), (485, 295)),
  )
  for (p, q) in oct { draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk) }
  // 尺寸 √2/2 aγ
  dim((436, 116), (378, 174))
  clabel(400, 108, [$frac(sqrt(2), 2) a_gamma$])

  // ================= (c) FCC 四面体（紫） =================
  txt(700, 22, [(c)], size: 15pt, weight: "bold")
  cube(720, 100, 142, 160, dx: 82, dy: -40)
  axes((805, 238), (808, 26), (938, 238), (670, 300), lab: "gamma")
  let pfill = rgb("#7f78c8").transparentize(15%)
  ln(((828, 86), (752, 175), (828, 255), (858, 172)), fill: pfill, stroke: none)
  for (p, q) in (((828, 86), (752, 175)), ((752, 175), (828, 255)), ((828, 255), (858, 172)), ((858, 172), (828, 86)), ((828, 86), (828, 255))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }
  // 虚线后棱
  let dsh = (paint: black, thickness: 1.3pt, dash: "dashed")
  for (p, q) in (((828, 86), (890, 170)), ((890, 170), (858, 172)), ((890, 170), (828, 255)), ((752, 175), (890, 170))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: dsh)
  }

  // ================= (d) BCC 四面体对（橙） =================
  txt(8, 345, [(d)], size: 15pt, weight: "bold")
  cube(92, 398, 126, 136, dx: 105, dy: -35)
  txt(70, 380, [BCC 晶胞], size: 11.5pt, fill: cblue)
  axes((200, 500), (202, 330), (352, 548), (22, 504), lab: "alpha")
  let ofill = rgb("#f08a3c").transparentize(15%)
  ln(((62, 445), (180, 445), (126, 505), (180, 567), (60, 567), (114, 505)), fill: ofill, stroke: none)
  for (p, q) in (((62, 445), (180, 445)), ((180, 445), (60, 567)), ((60, 567), (180, 567)), ((180, 567), (62, 445)), ((62, 445), (60, 567))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }
  dim((188, 448), (188, 555))
  clabel(182, 487, [$frac(sqrt(3), 2) a_alpha$])
  dim((64, 578), (182, 578))
  clabel(120, 600, [$a_alpha$])

  // ================= (e) BCC 八面体（黄） =================
  txt(360, 345, [(e)], size: 15pt, weight: "bold")
  cube(415, 372, 130, 140, dx: 105, dy: -36)
  axes((460, 520), (555, 333), (625, 565), (340, 520), lab: "alpha")
  let yfill = rgb("#f2c94c").transparentize(15%)
  ln(((485, 425), (555, 470), (555, 530), (485, 560), (432, 490)), fill: yfill, stroke: none)
  for (p, q) in (((485, 425), (555, 470)), ((555, 470), (555, 530)), ((555, 530), (485, 560)), ((485, 560), (432, 490)), ((432, 490), (485, 425)), ((485, 425), (555, 530)), ((432, 490), (555, 530)), ((485, 560), (555, 470))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }
  dim((432, 438), (452, 400))
  clabel(440, 392, [$frac(sqrt(3), 2) a_alpha$])
  dim((420, 508), (445, 540))
  clabel(472, 548, [$a_alpha$])
  dim((630, 452), (630, 560))
  clabel(655, 505, [$a_alpha$])

  // ================= (f) BCC 四面体（橙） =================
  txt(700, 345, [(f)], size: 15pt, weight: "bold")
  cube(750, 372, 130, 140, dx: 100, dy: -36)
  axes((870, 520), (868, 330), (960, 545), (700, 520), lab: "alpha")
  let ofill2 = rgb("#f08a3c").transparentize(20%)
  ln(((770, 465), (835, 435), (870, 520), (835, 522)), fill: ofill2, stroke: none)
  for (p, q) in (((770, 465), (835, 435)), ((835, 435), (870, 520)), ((870, 520), (835, 522)), ((835, 522), (770, 465)), ((770, 465), (870, 520))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: tk)
  }
  for (p, q) in (((835, 435), (905, 460)), ((905, 460), (870, 520)), ((905, 460), (835, 522))) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: dsh)
  }
  dim((780, 430), (745, 405))
  clabel(785, 398, [$frac(sqrt(3), 2) a_alpha$])
  dim((735, 474), (755, 522))
  clabel(760, 556, [$a_alpha$])
  dim((925, 470), (925, 558))
  clabel(952, 508, [$a_alpha$])
})
