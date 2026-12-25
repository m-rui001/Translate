// =====================================================================
// 图 5.35 —— 彩陶碗/罐器物组合图（A–M，哈吉·菲鲁兹遗址）
// 原图：figures/fig_5.35.jpg（296×382）
// 说明：每件器物左半为外壁纹样展开，右半为剖面轮廓；粗黑为器壁剖面，
//       几何纹样（交叉带、斜线带、网格）以简化线填充近似表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 296
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let gray = rgb("#9a9a9a")
#let ln = (paint: ink, thickness: 0.55pt)
#let bold = (paint: ink, thickness: 1.8pt)

// 矩形区域内斜线/交叉线填充（简化纹样）
#let fillhatch(x1, y1, x2, y2, step: 5, dir: 1, col: ink) = {
  let w = x2 - x1
  let h = y2 - y1
  // 斜线：从底边到顶边
  let k = -h
  while k < w {
    let xa = x1 + calc.max(k, 0)
    let ya = y1 + calc.max(-k, 0)
    let xb = x1 + calc.min(k + h, w)
    let yb = y1 + calc.min(w - k, h)
    if dir > 0 {
      draw.line(P(xa, ya), P(xb, yb), stroke: (paint: col, thickness: 0.35pt))
    } else {
      draw.line(P(xa, y2 - (ya - y1)), P(xb, y2 - (yb - y1)), stroke: (paint: col, thickness: 0.35pt))
    }
    k += step
  }
}
// 交叉网格
#let crosshatch(x1, y1, x2, y2, step: 5) = {
  fillhatch(x1, y1, x2, y2, step: step, dir: 1, col: rgb("#555555"))
  fillhatch(x1, y1, x2, y2, step: step, dir: -1, col: rgb("#555555"))
}

// 粗黑三角形（纹样中的实心三角）
#let tri(a, b, c) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), close: true, fill: ink, stroke: none)
}

// 器物标签
#let lab(x, y, t) = draw.content(P(x, y), text(size: 7.6pt)[#t], anchor: "center")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A =================
  // 外轮廓与底部
  draw.line(P(10, 12), P(150, 12), stroke: ln)
  draw.line(P(10, 12), P(13, 27), P(36, 36), P(75, 43), P(115, 38), P(134, 26), P(140, 12), stroke: ln)
  draw.line(P(147, 12), P(149, 25), P(143, 35), stroke: bold)
  draw.line(P(75, 43), P(75, 30), stroke: ln)
  // 纹样带：左侧交叉网格，右部黑色三角
  crosshatch(12, 13, 88, 28, step: 5)
  draw.line(P(12, 28), P(88, 28), stroke: ln)
  fillhatch(88, 13, 135, 28, step: 4, dir: -1, col: rgb("#555555"))
  draw.line(P(88, 13), P(112, 28), stroke: ln)
  draw.line(P(112, 13), P(88, 28), stroke: ln)
  tri((108, 14), (122, 14), (115, 27))
  tri((122, 14), (135, 14), (128, 27))
  // 下部浅色带
  draw.line(P(14, 28), P(88, 28), P(88, 40), P(30, 35), close: true, stroke: ln)
  lab(8, 55, "A")

  // ================= B（残片） =================
  draw.line(P(170, 18), P(232, 18), P(274, 14), stroke: ln)
  draw.line(P(170, 18), P(172, 34), P(205, 36), P(232, 18), stroke: ln)
  crosshatch(171, 18, 205, 36, step: 5)
  tri((205, 18), (222, 18), (214, 32))
  fillhatch(232, 18, 260, 32, step: 4, dir: -1, col: rgb("#555555"))
  tri((258, 14), (274, 14), (266, 34))
  draw.line(P(228, 30), P(272, 28), stroke: ln)
  lab(176, 44, "B")

  // ================= C =================
  draw.line(P(12, 74), P(75, 74), stroke: ln)
  draw.line(P(12, 74), P(14, 110), P(32, 122), P(55, 116), P(64, 95), P(64, 74), stroke: ln)
  // 左侧黑色宽带与交叉带
  draw.line(P(14, 80), P(40, 80), P(36, 112), P(18, 104), close: true, fill: ink, stroke: none)
  let sC = ((18, 86), (58, 76), (60, 94), (24, 108))
  draw.line(..sC.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  crosshatch(30, 80, 60, 110, step: 5)
  tri((42, 76), (52, 76), (48, 96))
  lab(2, 121, "C")

  // ================= D =================
  draw.line(P(170, 40), P(280, 40), stroke: ln)
  draw.line(P(170, 40), P(172, 56), P(176, 72), P(205, 78), P(250, 82), P(270, 75), P(280, 60), P(280, 40), stroke: ln)
  draw.line(P(170, 40), P(175, 58), P(180, 62), stroke: bold)
  // 交叉带
  let sD = ((172, 42), (280, 48), (272, 62), (176, 56))
  draw.line(..sD.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  for k in range(0, 6) {
    let x = 176 + k * 17
    draw.line(P(x, 43), P(x + 14, 60), stroke: ln)
    draw.line(P(x + 14, 43), P(x, 60), stroke: ln)
  }
  fillhatch(246, 46, 280, 64, step: 4, dir: -1, col: rgb("#555555"))
  tri((262, 48), (280, 48), (272, 68))
  lab(196, 86, "D")

  // ================= E =================
  draw.line(P(126, 98), P(280, 98), stroke: ln)
  draw.line(P(126, 98), P(132, 120), P(160, 130), P(210, 136), P(255, 128), P(274, 112), P(280, 98), stroke: ln)
  draw.line(P(126, 98), P(130, 115), P(150, 128), stroke: bold)
  draw.line(P(279, 100), P(276, 114), P(266, 130), stroke: bold)
  // 左段斜线带
  fillhatch(128, 99, 150, 122, step: 4, dir: 1, col: rgb("#666666"))
  // 中段黑白斜条纹
  let sE = ((150, 99), (205, 99), (195, 128), (140, 122))
  draw.line(..sE.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  fillhatch(150, 99, 205, 128, step: 4, dir: 1, col: ink)
  tri((162, 99), (180, 99), (170, 120))
  // 右段水平纹
  draw.rect(P(205, 99), P(262, 128), fill: rgb("#d8d8d8"), stroke: ln)
  for k in range(0, 6) {
    draw.line(P(206, 103 + k * 4), P(260, 103 + k * 4), stroke: (paint: rgb("#444444"), thickness: 0.4pt))
  }
  tri((205, 99), (228, 99), (214, 122))
  lab(220, 141, "E")

  // ================= F（残片） =================
  draw.line(P(5, 152), P(18, 158), P(22, 180), P(14, 198), stroke: bold)
  draw.line(P(28, 158), P(112, 166), stroke: ln)
  draw.line(P(28, 158), P(36, 190), P(72, 194), P(108, 188), P(112, 166), stroke: ln)
  crosshatch(30, 160, 50, 192, step: 4)
  tri((50, 158), (70, 160), (60, 182))
  fillhatch(70, 160, 100, 192, step: 4, dir: 1, col: rgb("#555555"))
  draw.line(P(70, 160), P(98, 190), stroke: ln)
  tri((96, 166), (112, 166), (104, 192))
  lab(4, 197, "F")

  // ================= G =================
  draw.line(P(15, 202), P(70, 204), stroke: ln)
  draw.line(P(15, 202), P(16, 222), P(68, 226), stroke: ln)
  for k in range(0, 7) {
    draw.line(P(16, 204 + k * 3), P(69, 206 + k * 3), stroke: (paint: rgb("#444444"), thickness: 0.4pt))
  }
  draw.line(P(70, 204), P(72, 222), stroke: bold)
  lab(4, 224, "G")

  // ================= I =================
  draw.line(P(15, 238), P(70, 240), stroke: ln)
  draw.line(P(15, 238), P(18, 262), P(32, 274), P(56, 272), P(68, 254), P(70, 240), stroke: ln)
  let sI = ((18, 242), (52, 244), (56, 274), (24, 268))
  draw.line(..sI.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  crosshatch(20, 244, 50, 270, step: 5)
  tri((22, 244), (34, 244), (28, 262))
  lab(8, 280, "I")

  // ================= J =================
  draw.line(P(12, 282), P(85, 284), stroke: ln)
  draw.line(P(12, 282), P(13, 308), P(50, 314), P(72, 302), P(78, 284), stroke: ln)
  let sJ = ((14, 286), (78, 287), (72, 302), (16, 300))
  draw.line(..sJ.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  for k in range(0, 7) {
    draw.line(P(15 + k * 9, 287), P(15 + k * 9, 300), stroke: (paint: rgb("#444444"), thickness: 0.35pt))
  }
  draw.line(P(14, 294), P(76, 294), stroke: ln)
  draw.line(P(78, 286), P(80, 302), stroke: bold)
  lab(6, 318, "J")

  // ================= L（残片） =================
  draw.line(P(10, 325), P(82, 327), stroke: ln)
  draw.line(P(10, 325), P(13, 346), P(44, 353), P(70, 344), P(76, 327), stroke: ln)
  let sL = ((14, 328), (44, 329), (38, 350), (16, 344))
  draw.line(..sL.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  tri((16, 330), (32, 330), (24, 346))
  fillhatch(32, 330, 42, 348, step: 3, dir: -1, col: rgb("#555555"))
  lab(4, 367, "L")

  // ================= H =================
  draw.line(P(122, 150), P(280, 150), stroke: ln)
  draw.line(P(122, 150), P(130, 185), P(155, 198), P(210, 202), P(255, 192), P(274, 172), P(280, 150), stroke: ln)
  draw.line(P(122, 150), P(126, 178), P(150, 198), stroke: bold)
  draw.line(P(270, 160), P(280, 150), P(274, 175), stroke: bold)
  // 左段竖斜线带
  fillhatch(124, 152, 150, 185, step: 4, dir: 1, col: rgb("#666666"))
  // 中段黑白三角与斜带
  let sH = ((150, 152), (205, 152), (198, 188), (142, 184))
  draw.line(..sH.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  fillhatch(150, 152, 205, 188, step: 4, dir: 1, col: ink)
  tri((165, 152), (188, 152), (176, 180))
  // 右段浅纹
  draw.rect(P(205, 152), P(260, 190), fill: rgb("#d8d8d8"), stroke: ln)
  for k in range(0, 6) {
    draw.line(P(206, 158 + k * 5), P(258, 158 + k * 5), stroke: (paint: rgb("#444444"), thickness: 0.35pt))
  }
  tri((205, 152), (228, 152), (216, 178))
  lab(108, 208, "H")

  // ================= K =================
  draw.line(P(125, 225), P(282, 225), stroke: ln)
  draw.line(P(125, 225), P(130, 268), P(160, 292), P(215, 298), P(260, 284), P(276, 260), P(282, 225), stroke: ln)
  draw.line(P(125, 225), P(128, 265), P(155, 294), stroke: bold)
  draw.line(P(273, 240), P(282, 225), P(278, 252), stroke: bold)
  // 左格纹区
  draw.rect(P(128, 228), P(158, 276), fill: rgb("#e2e2e2"), stroke: ln)
  for k in range(0, 7) {
    draw.line(P(130, 232 + k * 6), P(156, 232 + k * 6), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
    draw.line(P(132 + k * 4, 230), P(132 + k * 4, 274), stroke: (paint: rgb("#555555"), thickness: 0.35pt))
  }
  // 中部黑底白点大三角
  tri((160, 228), (195, 228), (178, 285))
  for r in range(0, 10) {
    for c in range(0, 4) {
      let px = 166 + c * 6 + calc.rem(r, 2) * 3
      let py = 234 + r * 5
      if px < 191 - (r * 0.8) {
        draw.circle(P(px, py), radius: 1.1 * u, fill: white, stroke: none)
      }
    }
  }
  // 右侧空白带
  lab(160, 302, "K")

  // ================= M =================
  draw.line(P(122, 314), P(280, 314), stroke: ln)
  draw.line(P(122, 314), P(128, 352), P(160, 370), P(215, 376), P(260, 366), P(276, 342), P(280, 314), stroke: ln)
  draw.line(P(122, 314), P(126, 350), P(150, 368), stroke: bold)
  draw.line(P(272, 330), P(280, 314), P(278, 340), stroke: bold)
  // 上部几何纹带
  let sM = ((124, 317), (278, 317), (274, 336), (126, 336))
  draw.line(..sM.map(p => P(p.at(0), p.at(1))), close: true, stroke: ln)
  for k in range(0, 9) {
    let x = 128 + k * 17
    draw.line(P(x, 318), P(x + 11, 335), stroke: ln)
    draw.line(P(x + 11, 318), P(x, 335), stroke: ln)
  }
  tri((168, 318), (196, 318), (182, 336))
  tri((230, 318), (252, 318), (241, 342))
  fillhatch(250, 318, 274, 336, step: 4, dir: -1, col: gray)
  // 下方器底方框
  draw.rect(P(155, 338), P(200, 360), stroke: ln)
  lab(140, 376, "M")

  // ================= 比例尺 =================
  let sx = 95
  let sy = 212
  draw.line(P(sx, sy), P(sx + 38, sy), stroke: ln)
  for k in range(0, 3) {
    let x = sx + k * 19
    draw.line(P(x, sy - 3), P(x, sy + 3), stroke: ln)
  }
  draw.content(P(sx, sy + 10), text(size: 6.6pt)[0], anchor: "center")
  draw.content(P(sx + 38, sy + 10), text(size: 6.6pt)[5 cm], anchor: "center")
})