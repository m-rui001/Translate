// =====================================================================
// 图 2.68 —— 子囊菌（Ascomycete）生活史：无性生殖与有性生殖
// 原图：2.68.jpg（822×892）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 822
#let H = 910
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt, lang: "zh")

#let green = rgb("#2a8a5a")
#let red = rgb("#b8584a")
#let brown = rgb("#8a5a3a")
#let arrowc = rgb("#8a7a6a")
#let hypha = rgb("#f4ecd2")
#let hypha-d = rgb("#8a7a5a")
#let boxbg = rgb("#fdf6e2")
#let boxbd = rgb("#efe0b8")
#let pinkdot = rgb("#e88a90")
#let reddot = rgb("#c84848")
#let greendot = rgb("#7ab86a")
#let purp = rgb("#7a6ab8")

// 带隔膜的菌丝段（圆头管 + 隔膜 + 核点）
#let hypha-seg(pts, width: 14, dots: ()) = {
  curve(pts, stroke: st(hypha-d, width * 1pt + 2.6pt))
  curve(pts, stroke: st(hypha, width * 1pt))
  // 隔膜横线
  for i in range(1, pts.len() - 1) {
    let p = pts.at(i)
    let q = pts.at(i - 1)
    let r = pts.at(i + 1)
    let tx = r.at(0) - q.at(0)
    let ty = r.at(1) - q.at(1)
    let l = calc.sqrt(tx * tx + ty * ty)
    let nx = -ty / l
    let ny = tx / l
    let hw = width * 0.9
    draw.line(P(p.at(0) + nx * hw, p.at(1) + ny * hw), P(p.at(0) - nx * hw, p.at(1) - ny * hw),
              stroke: st(hypha-d, 1.6pt))
  }
  for i in range(dots.len()) {
    let dd = dots.at(i)
    circle(dd.at(0), dd.at(1), 4.2, fill: dd.at(2), stroke: st(hypha-d, 0.7pt))
  }
}
// 孢子（小椭圆）
#let spore(cx, cy, rx: 9, ry: 12, rot: 0deg, fill: rgb("#f6f0dc")) = {
  let a = rot / 1rad
  let pts = range(18).map(i => {
    let t = i / 18 * 2 * calc.pi
    (cx + rx * calc.cos(t) * calc.cos(a) - ry * calc.sin(t) * calc.sin(a),
     cy + rx * calc.cos(t) * calc.sin(a) + ry * calc.sin(t) * calc.cos(a))
  })
  curve(pts, fill: fill, stroke: st(rgb("#4a4438"), 1.6pt), close: true)
}
// 棕色弧形箭头
#let arrow(pts, tip, dir) = {
  curve(pts, stroke: st(arrowc, 7pt))
  let l = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let (dx, dy) = (dir.at(0) / l, dir.at(1) / l)
  let (px, py) = (-dy, dx)
  let s = 12
  let bx = tip.at(0) - dx * s
  let by = tip.at(1) - dy * s
  pl((tip, (bx + px * s * 0.8, by + py * s * 0.8), (bx - px * s * 0.8, by - py * s * 0.8)),
     fill: arrowc, stroke: none, close: true)
}
#let numbox(x, y, n, head, lines, w: 180) = {
  let h = 16 + (head.len() + lines.len()) * 20
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(boxbd, 0.6pt), radius: 2pt)
  circle(x + 16, y + 19, 10.5, fill: rgb("#fbe6c8"), stroke: st(brown, 1.1pt))
  txt(x + 16, y + 18, str(n), size: 8.2pt, weight: "bold")
  for i in range(head.len()) {
    txt(x + 33, y + 19 + i * 20, head.at(i), size: 7.4pt, weight: "bold", anchor: "west")
  }
  for i in range(lines.len()) {
    txt(x + 12, y + 20 + head.len() * 20 + i * 20, lines.at(i), size: 7.0pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(430, 34, [子囊菌生活史], size: 9.6pt, weight: "bold")

  // ================= 顶部：孢子 =================
  for (x, y, r) in ((392, 62, -20), (420, 56, 10), (450, 58, 30), (478, 64, -10), (504, 76, 20),
                    (410, 84, 10), (442, 82, -30), (472, 88, 15), (494, 96, 0), (396, 90, 15)) {
    spore(x, y, rot: r * 1deg)
  }
  txt(446, 118, [孢子], size: 8.8pt, weight: "bold", fill: red)

  // 弧形箭头：孢子 → 菌丝（左）
  arrow(((368, 106), (312, 140), (272, 186), (262, 214)), (260, 228), (-0.2, 1))
  txt(318, 222, [减数分裂], size: 8.8pt, weight: "bold")
  txt(452, 168, [无性], size: 8.8pt, weight: "bold", fill: green)
  txt(452, 188, [繁殖], size: 8.8pt, weight: "bold", fill: green)
  // 弧形箭头：分生孢子梗 → 孢子（右）
  arrow(((600, 236), (662, 190), (694, 140), (700, 116)), (704, 102), (0.1, -1))
  txt(654, 170, [萌发], size: 8.8pt, weight: "bold")

  // ================= 中央：菌丝体 =================
  hypha-seg(((352, 296), (402, 284), (452, 288), (502, 300), (552, 286)),
             dots: ((382, 290, pinkdot), (432, 288, reddot), (482, 294, pinkdot), (532, 292, reddot)))
  hypha-seg(((380, 330), (412, 344), (442, 352), (472, 344), (502, 326)),
             dots: ((400, 338, reddot), (444, 350, pinkdot), (480, 336, reddot)))
  hypha-seg(((520, 292), (544, 272), (566, 250)),
             dots: ((540, 278, reddot), (556, 262, reddot)))
  hypha-seg(((552, 286), (580, 276), (602, 262)),
             dots: ((580, 276, reddot),))
  // 分生孢子梗顶端串珠状孢子
  for i in range(5) {
    spore(556 + i * 2, 240 - i * 14, rx: 6, ry: 8, rot: 10deg, fill: rgb("#faf4e4"))
  }
  // 产囊体（ascogonium，绿色大圆细胞）与雄器（antheridium）
  circle(440, 380, 18, fill: rgb("#e4f0d0"), stroke: st(hypha-d, 1.6pt))
  circle(440, 380, 6, fill: pinkdot, stroke: st(hypha-d, 0.8pt))
  circle(478, 368, 16, fill: rgb("#e4f0d0"), stroke: st(hypha-d, 1.6pt))
  circle(478, 368, 6, fill: pinkdot, stroke: st(hypha-d, 0.8pt))
  // 下方分支
  hypha-seg(((408, 400), (386, 418), (438, 424), (492, 416), (520, 398)),
             dots: ((400, 412, pinkdot), (440, 424, reddot), (482, 418, pinkdot)))
  hypha-seg(((438, 400), (438, 420)), dots: ((438, 412, reddot),))
  hypha-seg(((480, 386), (480, 408)), dots: ((480, 400, pinkdot),))

  txt(444, 252, [菌丝体], size: 8.8pt, weight: "bold", fill: red)
  txt(700, 250, [分生孢子梗], size: 8.6pt, weight: "bold", fill: brown)
  draw.line(P(680, 264), P(612, 268), stroke: st(brown, 1.4pt))
  txt(300, 478, [产囊体], size: 8.6pt, weight: "bold", fill: brown)
  draw.line(P(330, 482), P(430, 393), stroke: st(brown, 1.4pt))
  txt(552, 478, [雄器], size: 8.6pt, weight: "bold", fill: brown)
  draw.line(P(540, 482), P(488, 381), stroke: st(brown, 1.4pt))

  // ================= 左侧说明框 =================
  numbox(6, 178, 1, ("质配与有丝分裂：",),
         ("产囊体与雄器融合。", "有丝分裂和细胞分裂", "产生大量双核菌丝，", "形成子囊果；子囊在", "这些菌丝顶端形成。"), w: 194)

  // 箭头：菌丝 → 子囊果
  arrow(((322, 358), (278, 420), (244, 470)), (238, 484), (-0.3, 1))

  // ================= 左下：子囊果（ascocarp）=================
  let ascoc = range(30).map(i => {
    let t = i / 30 * 2 * calc.pi
    let r = 1 + 0.08 * calc.sin(2 * t)
    (286 + 192 * r * calc.cos(t), 668 + 172 * r * calc.sin(t))
  })
  curve(ascoc, fill: rgb("#b8b0b8"), stroke: none, close: true)
  // 子囊果内 U 形菌丝链（双列，带核点）
  let hypts = ((160, 560), (150, 620), (170, 680), (220, 710), (280, 730), (340, 710), (390, 670), (404, 614))
  curve(hypts, stroke: st(hypha-d, 31pt))
  curve(hypts, stroke: st(hypha, 27pt))
  // 隔膜
  for i in range(1, hypts.len() - 1 + 5) {
    let t = i / 12
    let x = 160 + t * 244
    let y = 560 + 150 * calc.sin(t * calc.pi * 0.9)
    draw.line(P(x, y - 15), P(x, y + 15), stroke: st(hypha-d, 1.6pt))
  }
  // 核点沿链
  for i in range(12) {
    let t = (i + 0.5) / 12
    let x = 160 + t * 244
    let y = 560 + 150 * calc.sin(t * calc.pi * 0.9)
    if calc.rem(i, 2) == 0 {
      circle(x, y - 2, 4.4, fill: reddot, stroke: st(hypha-d, 0.7pt))
      circle(x - 2, y + 12, 4.4, fill: greendot, stroke: st(hypha-d, 0.7pt))
    } else {
      circle(x, y - 2, 4.4, fill: greendot, stroke: st(hypha-d, 0.7pt))
      circle(x + 2, y + 12, 4.4, fill: reddot, stroke: st(hypha-d, 0.7pt))
    }
  }
  // 两个子囊（顶部圆形）
  for (cx, cy) in ((200, 542), (348, 532)) {
    circle(cx, cy, 24, fill: hypha, stroke: st(hypha-d, 2pt))
    circle(cx - 6, cy - 4, 4.6, fill: greendot, stroke: st(hypha-d, 0.7pt))
    circle(cx + 6, cy + 2, 4.6, fill: reddot, stroke: st(hypha-d, 0.7pt))
    circle(cx, cy - 10, 4.6, fill: reddot, stroke: st(hypha-d, 0.7pt))
  }
  txt(432, 522, [子囊], size: 8.6pt, weight: "bold", fill: brown, anchor: "west")
  draw.line(P(426, 522), P(370, 532), stroke: st(brown, 1.4pt))
  txt(478, 578, [有性], size: 9pt, weight: "bold", fill: green)
  txt(478, 600, [繁殖], size: 9pt, weight: "bold", fill: green)
  txt(286, 780, [子囊果], size: 8.8pt, weight: "bold", fill: red)

  // ================= 箭头：子囊果 → 受精卵（zygote）=================
  arrow(((356, 800), (420, 830), (466, 836)), (480, 836), (1, 0.1))
  // 受精卵（含 2n 核）
  circle(508, 816, 24, fill: hypha, stroke: st(hypha-d, 2pt))
  circle(508, 816, 8, fill: purp, stroke: st(hypha-d, 0.8pt))
  txt(516, 854, [合子], size: 8.8pt, weight: "bold", fill: red)
  txt(526, 876, [(2n)], size: 8.8pt, weight: "bold", fill: red)
  // 箭头：受精卵 → 减数分裂子囊
  arrow(((540, 800), (566, 780), (572, 758)), (574, 744), (0.1, -1))
  // 含 4 个单倍体核的子囊
  let asc4 = ((548, 700), (570, 682), (588, 670), (600, 692), (580, 706), (560, 708))
  curve(asc4, fill: hypha, stroke: st(hypha-d, 2pt), close: true)
  for (x, y) in ((560, 696), (570, 686), (580, 680), (586, 692)) {
    circle(x, y, 4.6, fill: purp, stroke: st(hypha-d, 0.7pt))
  }
  // 箭头向上 → 含 8 个孢子的子囊
  arrow(((590, 660), (620, 630), (668, 590)), (678, 580), (0.5, -0.8))
  let asc8 = ((638, 560), (664, 528), (700, 500), (722, 508), (716, 534), (682, 560), (654, 574))
  curve(asc8, fill: hypha, stroke: st(hypha-d, 2pt), close: true)
  for i in range(8) {
    let t = i / 7
    let x = 656 + t * 56
    let y = 548 - t * 52 + 6 * calc.sin(i * 1.2)
    circle(x, y, 4.8, fill: purp, stroke: st(hypha-d, 0.7pt))
  }
  txt(766, 432, [子囊孢子], size: 8.8pt, weight: "bold", fill: red)
  txt(800, 456, [(1n)], size: 8.8pt, weight: "bold", fill: red)
  draw.line(P(760, 446), P(722, 500), stroke: st(brown, 1.4pt))
  // 箭头从子囊向上回到分生孢子/菌丝
  arrow(((720, 480), (700, 400), (640, 320)), (630, 306), (-0.5, -0.85))

  // ================= 右下说明框 =================
  numbox(586, 728, 3, ("减数分裂：",),
         ("含四个单倍体核的", "子囊形成。"), w: 170)
  numbox(686, 600, 4, ("有丝分裂和", "细胞分裂："),
         ("八个单倍体", "子囊孢子形成。"), w: 128)
  numbox(606, 290, 5, ("扩散和", "萌发"), (), w: 140)
  numbox(28, 804, 2, ("核配：",),
         ("子囊内的核融合", "形成二倍体合子。"), w: 180)
})
