// =====================================================================
// 图 6.63 —— AM 医疗模型开发的输入数据类型
// 原图：figures/fig6.63.jpg（778×431）
// 结构：三个人体图并排：a 体表（蓝色人体轮廓）→ Optical and laser
//       scanners；b 骨骼（骨骼图）→ CT/MR/DICOM；c 内脏（半透明
//       人体 + 器官）→ CT/MR/DICOM。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 431
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let skin = rgb("#5aa0d8")
#let skin2 = rgb("#2a6aa0")
#let bone = rgb("#c8a878")
#let bone2 = rgb("#8a6a40")
#let organ = rgb("#b83a4a")

// 简化人体轮廓（站姿，双臂微张）
#let torso(cx, top, fillc: skin, strokec: skin2, show-organs: false) = {
  // 头
  ell(cx, top + 22, 15, 20, fill: fillc, stroke: 0.7pt + strokec)
  // 颈
  draw.rect(P(cx - 7, top + 38), P(cx + 7, top + 50), fill: fillc, stroke: none)
  // 躯干
  pl(((cx - 24, top + 50), (cx + 24, top + 50), (cx + 30, top + 120), (cx + 22, top + 190), (cx - 22, top + 190), (cx - 30, top + 120)), close: true, fill: fillc, stroke: 0.7pt + strokec)
  // 双臂（斜向张开）
  pl(((cx - 24, top + 54), (cx - 50, top + 112), (cx - 74, top + 178), (cx - 68, top + 184), (cx - 42, top + 124), (cx - 20, top + 76)), close: true, fill: fillc, stroke: 0.7pt + strokec)
  pl(((cx + 24, top + 54), (cx + 50, top + 112), (cx + 74, top + 178), (cx + 68, top + 184), (cx + 42, top + 124), (cx + 20, top + 76)), close: true, fill: fillc, stroke: 0.7pt + strokec)
  // 双手
  ell(cx - 71, top + 188, 8, 10, fill: fillc, stroke: 0.7pt + strokec)
  ell(cx + 71, top + 188, 8, 10, fill: fillc, stroke: 0.7pt + strokec)
  // 双腿
  pl(((cx - 22, top + 186), (cx - 26, top + 290), (cx - 22, top + 368), (cx - 4, top + 368), (cx - 2, top + 300), (cx, top + 240), (cx + 2, top + 300), (cx + 4, top + 368), (cx + 22, top + 368), (cx + 26, top + 290), (cx + 22, top + 186)), close: true, fill: fillc, stroke: 0.7pt + strokec)
  // 脚
  ell(cx - 14, top + 374, 12, 6, fill: fillc, stroke: 0.7pt + strokec)
  ell(cx + 14, top + 374, 12, 6, fill: fillc, stroke: 0.7pt + strokec)
  if show-organs {
    // 肋骨（浅色）
    for k in range(5) {
      let y = top + 64 + k * 9
      draw.arc(P(cx, y + 6), start: 200deg, stop: 340deg, radius: 18 * u, stroke: st(rgb("#e8d0d0"), 1.0pt))
    }
    // 肺（暗红/粉）
    ell(cx - 12, top + 86, 10, 22, fill: rgb("#c86a78"), stroke: st(rgb("#8a3a48"), 0.5pt))
    ell(cx + 12, top + 86, 10, 22, fill: rgb("#c86a78"), stroke: st(rgb("#8a3a48"), 0.5pt))
    // 心脏
    ell(cx + 2, top + 128, 7, 9, fill: rgb("#a02a3a"), stroke: none)
    // 肝
    ell(cx - 12, top + 150, 14, 9, fill: rgb("#8a3a2a"), stroke: none)
    // 胃
    ell(cx + 10, top + 152, 9, 10, fill: rgb("#b85a5a"), stroke: none)
    // 肠
    ell(cx, top + 176, 15, 12, fill: rgb("#c07a5a"), stroke: st(rgb("#8a4a2a"), 0.5pt))
  }
}

// 骨骼（简化）
#let skeleton(cx, top) = {
  // 颅骨
  ell(cx, top + 20, 14, 18, fill: bone, stroke: 0.7pt + bone2)
  ell(cx - 5, top + 20, 3, 4, fill: rgb("#444444"), stroke: none)
  ell(cx + 5, top + 20, 3, 4, fill: rgb("#444444"), stroke: none)
  draw.rect(P(cx - 5, top + 30), P(cx + 5, top + 44), fill: bone, stroke: 0.6pt + bone2)
  // 脊柱
  draw.rect(P(cx - 3, top + 44), P(cx + 3, top + 188), fill: bone, stroke: 0.5pt + bone2)
  // 肋骨
  for k in range(7) {
    let y = top + 56 + k * 8
    draw.arc(P(cx, y + 7), start: 195deg, stop: 345deg, radius: 19 * u, stroke: st(bone, 1.8pt))
    draw.arc(P(cx, y + 7), start: 15deg, stop: 165deg, radius: 19 * u, stroke: st(bone, 1.8pt))
  }
  // 锁骨
  ln((cx - 24, top + 52), (cx + 24, top + 52), stroke: st(bone, 2pt))
  // 骨盆
  pl(((cx - 20, top + 174), (cx - 24, top + 194), (cx - 8, top + 200), (cx, top + 190), (cx + 8, top + 200), (cx + 24, top + 194), (cx + 20, top + 174)), close: true, fill: bone, stroke: 0.6pt + bone2)
  // 双臂骨
  for d in (-1, 1) {
    ln((cx + d * 24, top + 54), (cx + d * 52, top + 114), stroke: st(bone, 3pt))
    ln((cx + d * 52, top + 114), (cx + d * 74, top + 182), stroke: st(bone, 2.6pt))
    // 手骨
    for k in range(3) {
      ln((cx + d * 74, top + 182), (cx + d * (80 + k * 4), top + (194 + k * 3)), stroke: st(bone, 1.4pt))
    }
  }
  // 腿骨
  for d in (-1, 1) {
    ln((cx + d * 12, top + 196), (cx + d * 16, top + 292), stroke: st(bone, 4pt))
    ell(cx + d * 16, top + 294, 6, 6, fill: bone, stroke: 0.5pt + bone2)
    ln((cx + d * 16, top + 298), (cx + d * 18, top + 370), stroke: st(bone, 3pt))
    // 脚骨
    ln((cx + d * 18, top + 370), (cx + d * (10 + d * 2), top + 380), stroke: st(bone, 2.4pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左：体表
  torso(96, 8, fillc: skin, strokec: skin2)
  txt(4, 396, [体表外表面：], size: 12pt, fill: black, anchor: "west")
  txt(4, 416, [光学与激光扫描器], size: 12pt, fill: black, anchor: "west")

  // 中：骨骼
  skeleton(380, 8)
  txt(308, 396, [骨骼：], size: 12pt, fill: black, anchor: "west")
  txt(308, 416, [CT/MR/], size: 12pt, fill: black, anchor: "west")
  txt(308, 434, [DICOM 格式], size: 12pt, fill: black, anchor: "west")

  // 右：内脏
  torso(640, 8, fillc: rgb("#9ac0e0"), strokec: skin2, show-organs: true)
  txt(578, 396, [内脏：], size: 12pt, fill: black, anchor: "west")
  txt(578, 416, [CT/MR/], size: 12pt, fill: black, anchor: "west")
  txt(578, 434, [DICOM 格式], size: 12pt, fill: black, anchor: "west")
})
