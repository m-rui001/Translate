// =====================================================================
// 图 11.8 —— Zardkhaneh，墓葬 2 随葬品
// 原图：figures/fig_11.8.jpg（886×765）
// 说明：实物照片与线图拼版（以平涂色块 + 线条重现）：
//   左列：陶片 1–5（照片 + 剖面线图，右侧粗黑器壁），4 cm 比例尺；
//   中列：陶碗 6 的俯视与剖面（黑壁），下方圆腹罐 6，底部注
//         “Zardkhaneh, Burial 2”；
//   右上：带吊钮铜环（0–2 cm）、三根铜针/弯棒；
//   右中：6 件铜手镯（2 排各 3 件），0 1 20 cm 比例尺；
//   下左：回纹（meander）点线展开带 + 4 件长方形铜饰盒（回纹/螺旋纹）；
//   下右：铜盒俯视图（素面）、回纹盒盖、铜盒剖面线图与 4 cm 比例尺、
//         方形回纹盒盖线图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 886
#let H = 765
#let u = 14.5 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let clay = rgb("#6f6258")
#let clay-d = rgb("#4f453d")
#let clay-l = rgb("#8a7c70")
#let bronze-g = rgb("#6f8a6a")
#let bronze-b = rgb("#5a6f78")
#let bronze-d = rgb("#38464a")

// 陶片碎片（不规则多边形，灰褐色，带刮痕）
#let shred(pts, fill: clay) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: ink, thickness: 0.6pt))
  // 几条纹理
  for k in range(5) {
    let a = pts.at(0)
    let b = pts.at(2)
    let t = 0.2 + k * 0.12
    draw.line(P(a.at(0) + (b.at(0) - a.at(0)) * t + 4, a.at(1) + (b.at(1) - a.at(1)) * t), P(a.at(0) + (b.at(0) - a.at(0)) * t + 18, a.at(1) + (b.at(1) - a.at(1)) * t + 3), stroke: (paint: clay-d, thickness: 0.4pt))
  }
}

// 陶片剖面线图：细线轮廓 + 底部水平基线 + 右侧粗黑壁条
#let profile-draw(x0, y0, w, h, kind: 0) = {
  // 基线（口沿）
  draw.line(P(x0, y0), P(x0 + w + 40, y0), stroke: (paint: ink, thickness: 0.5pt))
  // 器身轮廓（左）
  if kind == 0 {
    draw.line(P(x0 + 18, y0), P(x0 + 16, y0 + 12), P(x0 + 22, y0 + 40), P(x0 + 40, y0 + 62), P(x0 + w - 24, y0 + 62), P(x0 + w - 10, y0 + 30), P(x0 + w, y0), stroke: (paint: ink, thickness: 0.6pt))
    // 内部斜线纹
    for k in range(6) {
      draw.line(P(x0 + 30 + k * 9, y0 + 14 + k * 3), P(x0 + 40 + k * 9, y0 + 46 + k * 2), stroke: (paint: ink, thickness: 0.4pt))
    }
  } else if kind == 1 {
    draw.line(P(x0 + 14, y0), P(x0 + 8, y0 + 14), P(x0 + 12, y0 + 34), P(x0 + 26, y0 + 44), P(x0 + w - 22, y0 + 40), P(x0 + w - 8, y0 + 20), P(x0 + w, y0), stroke: (paint: ink, thickness: 0.6pt))
    for k in range(5) {
      draw.line(P(x0 + 24 + k * 6, y0 + 10 + k * 2), P(x0 + 34 + k * 6, y0 + 32 + k), stroke: (paint: ink, thickness: 0.4pt))
    }
  } else {
    draw.line(P(x0 + 16, y0), P(x0 + 12, y0 + 12), P(x0 + 20, y0 + 32), P(x0 + 66, y0 + 34), P(x0 + w - 8, y0 + 16), P(x0 + w, y0), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(x0 + 22, y0 + 10), P(x0 + 72, y0 + 10), stroke: (paint: ink, thickness: 0.4pt))
    draw.line(P(x0 + 20, y0 + 20), P(x0 + 70, y0 + 20), stroke: (paint: ink, thickness: 0.4pt))
  }
  // 粗黑器壁条（右侧弯弧）
  draw.line(P(x0 + w + 12, y0 + 2), P(x0 + w + 20, y0 + 26), P(x0 + w + 12, y0 + 56), stroke: (paint: ink, thickness: 3.2pt, cap: "round"))
  // 比例尺短线
  draw.line(P(x0 + 48, y0 + 72), P(x0 + 80, y0 + 72), stroke: (paint: ink, thickness: 0.6pt))
}

// 回纹/螺旋纹长方形（铜盒表面）
#let meander-box(cx, cy, w, h, base: bronze-b, line: rgb("#e6e6e6"), knob: "none") = {
  let x0 = cx - w / 2
  let y0 = cy - h / 2
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: base, stroke: (paint: ink, thickness: 0.7pt))
  // 内部双线框
  draw.rect(P(x0 + 4, y0 + 4), P(x0 + w - 4, y0 + h - 4), fill: none, stroke: (paint: line, thickness: 0.6pt))
  // 回纹（螺旋折线）：2–3 个方形螺旋
  let n = 3
  for i in range(n) {
    let sx = x0 + 8 + i * (w - 16) / n
    let sy = y0 + 8
    let sw = (w - 16) / n - 4
    let sh = h - 16
    let pts = ()
    // 方形螺旋：从外向内
    let k = 0
    let xa = sx
    let xb = sx + sw
    let ya = sy
    let yb = sy + sh
    pts.push(P(xa, yb))
    pts.push(P(xa, ya))
    pts.push(P(xb, ya))
    pts.push(P(xb, yb))
    pts.push(P(xa + sw * 0.22, yb))
    pts.push(P(xa + sw * 0.22, ya + sh * 0.25))
    pts.push(P(xb - sw * 0.22, ya + sh * 0.25))
    pts.push(P(xb - sw * 0.22, yb - sh * 0.22))
    pts.push(P(xa + sw * 0.45, yb - sh * 0.22))
    pts.push(P(xa + sw * 0.45, ya + sh * 0.48))
    draw.line(..pts, stroke: (paint: line, thickness: 0.9pt))
  }
  if knob == "右" {
    draw.circle(P(x0 + w + 6, cy), radius: 7 * u, fill: base, stroke: (paint: ink, thickness: 0.7pt))
  } else if knob == "左" {
    draw.circle(P(x0 - 6, cy), radius: 7 * u, fill: base, stroke: (paint: ink, thickness: 0.7pt))
  }
}

// 点线回纹展开带
#let dotted-meander(x0, y0, x1, y1) = {
  // 外框点线
  let n = 3
  for i in range(n) {
    let sx = x0 + i * (x1 - x0) / n
    let sw = (x1 - x0) / n - 6
    let mx = sx + sw / 2
    // 方形螺旋点线
    let rects = ((sx, y0), (sx, y1), (sx + sw, y1), (sx + sw, y0))
    let levels = 4
    for l in range(levels) {
      let ins = l * 7
      let pts = ()
      if l == 0 {
        // 外圈开口
        pts = ((sx + ins, y1 - ins), (sx + ins, y0 + ins), (sx + sw - ins, y0 + ins), (sx + sw - ins, y1 - ins))
      } else if l == 1 {
        pts = ((sx + sw - ins, y1 - ins), (sx + sw - ins - 4, y0 + ins + 4), (sx + ins + 6, y0 + ins + 4), (sx + ins + 6, y1 - ins - 4))
      } else if l == 2 {
        pts = ((sx + ins + 6, y1 - ins - 4), (sx + ins + 6, y0 + ins + 10), (sx + sw - ins - 10, y0 + ins + 10), (sx + sw - ins - 10, y1 - ins - 10))
      } else {
        pts = ((sx + sw - ins - 10, y0 + ins + 10), (sx + sw - ins - 10, y0 + ins + 16), (sx + ins + 12, y0 + ins + 16))
      }
      // 用短点线模拟点刻
      for j in range(pts.len() - 1) {
        let a = pts.at(j)
        let b = pts.at(j + 1)
        let segs = int(calc.sqrt((b.at(0) - a.at(0)) * (b.at(0) - a.at(0)) + (b.at(1) - a.at(1)) * (b.at(1) - a.at(1))) / 2.4)
        for k in range(segs) {
          let t = k / calc.max(1, segs)
          draw.circle(P(a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t), radius: 1.0 * u, fill: ink, stroke: none)
        }
      }
    }
  }
}

// 手镯（不规则厚环，铜绿）
#let bangle(cx, cy, r, seed: 1, thick: 7.5) = {
  let pts = ()
  let n = 22
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    let k = 0.92 + 0.08 * calc.sin(i * 1.3 + seed) + 0.05 * calc.cos(i * 2.7 + seed * 2)
    pts.push(P(cx + r * k * calc.cos(a), cy + r * k * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: none, stroke: (paint: bronze-d, thickness: thick * 1pt))
  draw.line(..pts, close: true, fill: none, stroke: (paint: bronze-g, thickness: (thick - 2.2) * 1pt))
}

// 比例尺（带标签）
#let sbar(x, y, w, nseg, label: "", below: false) = {
  let seg = w / nseg
  for i in range(nseg) {
    draw.rect(P(x + i * seg, y), P(x + (i + 1) * seg, y + 4), fill: if calc.rem(i, 2) == 0 { ink } else { white }, stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左列：陶片 1–5 =================
  // 1
  shred(((14, 18), (128, 14), (130, 58), (112, 96), (22, 92), (10, 62)))
  profile-draw(168, 16, 120, 70, kind: 0)
  draw.content(P(206, 104), text(size: 8.0pt)[1], anchor: "center")
  // 2
  shred(((26, 128), (104, 122), (108, 170), (86, 198), (32, 196), (22, 166)))
  profile-draw(180, 124, 118, 66, kind: 1)
  draw.content(P(208, 200), text(size: 8.0pt)[2], anchor: "center")
  // 3
  shred(((58, 232), (132, 228), (136, 270), (122, 300), (64, 298), (54, 270)))
  profile-draw(188, 228, 110, 64, kind: 2)
  draw.content(P(216, 300), text(size: 8.0pt)[3], anchor: "center")
  // 4（肩部带口沿的陶片）
  shred(((110, 356), (148, 340), (188, 350), (196, 386), (188, 420), (150, 432), (112, 418), (104, 388)))
  draw.line(P(112, 356), P(186, 350), stroke: (paint: ink, thickness: 1.2pt))
  // 4 剖面图（细线 + 黑壁）
  draw.line(P(214, 334), P(332, 334), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(232, 334), P(228, 360), P(246, 392), P(292, 404), P(330, 400), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(232, 334), P(246, 348), P(288, 360), stroke: (paint: ink, thickness: 0.4pt))
  draw.line(P(332, 336), P(340, 368), P(326, 410), P(310, 430), stroke: (paint: ink, thickness: 3.4pt, cap: "round"))
  draw.content(P(300, 440), text(size: 6.4pt)[4cm], anchor: "center")
  draw.content(P(320, 454), text(size: 8.0pt)[4], anchor: "center")
  // 5
  shred(((86, 466), (128, 446), (178, 462), (236, 494), (244, 512), (190, 536), (120, 532), (90, 506)), fill: rgb("#7a6a5a"))
  // 5 剖面（小片，带孔）
  draw.line(P(300, 464), P(324, 456), P(338, 476), P(330, 502), P(306, 520), P(290, 510), P(296, 482), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(318, 474), P(326, 488), P(318, 504), stroke: (paint: ink, thickness: 3.2pt, cap: "round"))
  draw.circle(P(322, 490), radius: 2.4 * u, fill: white, stroke: none)
  draw.line(P(346, 502), P(376, 502), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(362, 514), text(size: 6.0pt)[4cm], anchor: "center")
  draw.content(P(272, 514), text(size: 8.0pt)[5], anchor: "center")

  // ================= 中列：陶碗 6（俯视 + 剖面）与圆腹罐 6 =================
  // 俯视碗（大圆，内壁灰色）
  draw.circle(P(490, 104), radius: 82 * u, fill: rgb("#7d7d7d"), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(490, 104), radius: 72 * u, fill: rgb("#5c5c5c"), stroke: (paint: rgb("#3d3d3d"), thickness: 4pt))
  // 内壁刮痕/裂纹
  for k in range(8) {
    let a = k * 0.8
    draw.line(P(490 + 20 * calc.cos(a), 104 + 20 * calc.sin(a)), P(490 + 62 * calc.cos(a + 0.5), 104 + 62 * calc.sin(a + 0.5)), stroke: (paint: rgb("#3f3f3f"), thickness: 0.5pt))
  }
  // 碗剖面（下半黑壁）
  draw.line(P(456, 284), P(452, 310), P(466, 340), P(490, 360), P(512, 350), P(534, 326), P(534, 352), P(540, 360), stroke: (paint: ink, thickness: 0.7pt))
  // 黑色厚壁（右半）
  let wallpts = ()
  for k in range(9) {
    let a = calc.pi * (1 - k / 8)
    wallpts.push(P(490 + 48 * calc.cos(a), 318 - 42 * calc.sin(a)))
  }
  draw.line(..wallpts, stroke: (paint: ink, thickness: 5.0pt, cap: "round"))
  draw.line(P(536, 292), P(540, 340), stroke: (paint: ink, thickness: 4.0pt))
  draw.line(P(456, 288), P(534, 288), stroke: (paint: ink, thickness: 0.5pt))
  sbar(466, 378, 60, 6)
  draw.content(P(526, 392), text(size: 6.2pt)[4cm], anchor: "center")
  // 圆腹罐 6
  draw.circle(P(486, 428), radius: 70 * u, fill: rgb("#6a6a6a"), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(486, 428), radius: 59 * u, fill: rgb("#7a7a7a"), stroke: (paint: rgb("#4a4a4a"), thickness: 2.4pt))
  // 裂纹
  draw.line(P(460, 384), P(474, 402), P(466, 424), P(482, 444), stroke: (paint: rgb("#3f3f3f"), thickness: 0.7pt))
  draw.line(P(514, 390), P(506, 418), P(520, 446), stroke: (paint: rgb("#4a4a4a"), thickness: 0.6pt))
  draw.content(P(486, 436), text(size: 8.0pt)[6], anchor: "center")
  draw.content(P(486, 518), text(size: 8.6pt)[Zardkhaneh, 墓葬 2], anchor: "center")

  // ================= 右上：带吊钮铜环 + 铜针 =================
  // 吊环（厚圆环）
  draw.circle(P(688, 190), radius: 50 * u, fill: none, stroke: (paint: bronze-d, thickness: 15pt))
  draw.circle(P(688, 190), radius: 50 * u, fill: none, stroke: (paint: rgb("#c9a36a"), thickness: 10pt))
  draw.circle(P(688, 190), radius: 36 * u, fill: none, stroke: (paint: bronze-d, thickness: 1.2pt))
  // 吊钮（竖直铜柱）
  draw.rect(P(676, 86), P(700, 156), fill: rgb("#8a6f45"), stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(682, 108), P(694, 150), fill: rgb("#b08a55"), stroke: none)
  // 比例尺 0–2 cm
  sbar(640, 248, 96, 4)
  draw.content(P(636, 252), text(size: 6.2pt)[0], anchor: "east")
  draw.content(P(740, 252), text(size: 6.2pt)[2cm], anchor: "west")
  // 三根铜针/弯棒（右上角）
  draw.line(P(800, 70), P(802, 160), stroke: (paint: bronze-d, thickness: 4.0pt, cap: "round"))
  draw.line(P(800, 70), P(802, 160), stroke: (paint: bronze-g, thickness: 1.6pt, cap: "round"))
  draw.line(P(826, 56), P(818, 150), P(812, 196), stroke: (paint: rgb("#8a6f45"), thickness: 4.0pt, cap: "round"))
  draw.line(P(852, 26), P(848, 80), P(868, 128), P(872, 176), stroke: (paint: rgb("#6f5a38"), thickness: 3.6pt, cap: "round"))
  // 小比例尺（竖）
  draw.line(P(784, 96), P(784, 126), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(786, 96), P(790, 96), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(786, 126), P(790, 126), stroke: (paint: ink, thickness: 0.5pt))

  // ================= 右中：6 件铜手镯 =================
  bangle(596, 330, 54, seed: 1)
  bangle(706, 330, 52, seed: 2)
  bangle(806, 332, 54, seed: 3)
  bangle(600, 448, 40, seed: 4)
  bangle(692, 448, 42, seed: 5)
  bangle(776, 448, 30, seed: 6)
  // 比例尺 0 1 20cm
  sbar(634, 492, 112, 4)
  draw.content(P(630, 496), text(size: 6.2pt)[0], anchor: "east")
  draw.content(P(680, 496), text(size: 6.2pt)[1], anchor: "center")
  draw.content(P(750, 496), text(size: 6.2pt)[20cm], anchor: "west")

  // ================= 下左：点线回纹展开带 + 4 件铜饰盒 =================
  dotted-meander(42, 546, 352, 596)
  // 4 件长方形铜盒
  meander-box(92, 680, 92, 62, base: bronze-d, line: rgb("#d8d8d8"))
  meander-box(192, 680, 96, 62, base: rgb("#4a5558"), line: rgb("#d8d8d8"), knob: "右")
  meander-box(292, 680, 96, 62, base: rgb("#4a5558"), line: rgb("#d8d8d8"))
  meander-box(382, 680, 84, 62, base: rgb("#4a5558"), line: rgb("#d8d8d8"), knob: "左")

  // ================= 下右：铜盒俯视图、回纹盖、剖面、方形盖 =================
  // 素面铜盒（上左）
  draw.line(P(474, 548), P(600, 546), P(606, 596), P(598, 640), P(486, 642), P(470, 600), close: true, fill: rgb("#7a7a78"), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(490, 566), P(596, 564), P(600, 600), P(592, 630), P(492, 632), P(480, 600), close: true, fill: rgb("#63635f"), stroke: (paint: rgb("#4a4a48"), thickness: 0.5pt))
  // 右侧钮
  draw.line(P(602, 590), P(622, 590), P(622, 600), P(600, 600), close: true, fill: rgb("#6a6a68"), stroke: (paint: ink, thickness: 0.6pt))
  // 回纹铜盒盖（上右）
  draw.line(P(680, 544), P(804, 544), P(810, 594), P(804, 640), P(690, 642), P(676, 600), close: true, fill: rgb("#5a6366"), stroke: (paint: ink, thickness: 0.8pt))
  // 盖面回纹（交错短折线）
  for j in range(9) {
    for i in range(11) {
      let xx = 686 + i * 10.4
      let yy = 552 + j * 9.6
      if calc.rem(i + j, 2) == 0 {
        draw.line(P(xx, yy), P(xx + 8, yy), P(xx + 8, yy + 4), P(xx + 3, yy + 4), stroke: (paint: rgb("#d0d0d0"), thickness: 0.6pt))
      } else {
        draw.line(P(xx, yy + 4), P(xx + 8, yy + 4), P(xx + 8, yy), P(xx + 3, yy), stroke: (paint: rgb("#d0d0d0"), thickness: 0.6pt))
      }
    }
  }
  // 右侧钮
  draw.line(P(810, 590), P(828, 592), P(826, 602), P(810, 600), close: true, fill: rgb("#5a6366"), stroke: (paint: ink, thickness: 0.6pt))
  // 铜盒剖面线图（下左）
  draw.line(P(474, 620), P(596, 620), P(596, 678), P(474, 678), close: true, fill: none, stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(544, 620), P(544, 678), stroke: (paint: ink, thickness: 0.5pt))
  // 黑色剖面壁（右侧弯钩状）
  draw.line(P(546, 650), P(560, 668), P(590, 676), P(608, 664), P(616, 640), P(600, 640), P(596, 660), P(570, 664), P(550, 652), close: true, fill: ink, stroke: none)
  // 小圆钮
  draw.circle(P(612, 632), radius: 6 * u, fill: ink, stroke: none)
  draw.circle(P(622, 620), radius: 4 * u, fill: none, stroke: (paint: ink, thickness: 0.7pt))
  sbar(470, 694, 74, 6)
  draw.content(P(580, 704), text(size: 6.2pt)[4cm], anchor: "center")
  // 方形回纹盒盖线图（右下）
  draw.line(P(682, 644), P(808, 644), P(814, 686), P(808, 720), P(690, 722), P(676, 686), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  for j in range(8) {
    for i in range(11) {
      let xx = 686 + i * 10.2
      let yy = 650 + j * 8.6
      if calc.rem(i + j, 2) == 0 {
        draw.line(P(xx, yy), P(xx + 8, yy), P(xx + 8, yy + 4), P(xx + 2, yy + 4), stroke: (paint: ink, thickness: 0.55pt))
      } else {
        draw.line(P(xx, yy + 4), P(xx + 8, yy + 4), P(xx + 8, yy), P(xx + 2, yy), stroke: (paint: ink, thickness: 0.55pt))
      }
    }
  }
})
