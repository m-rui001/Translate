// =====================================================================
// 图 2.69 —— 担子菌（Basidiomycete）生活史：质配、双核菌丝、担子果与担孢子
// 原图：2.69.jpg（760×828）
// 说明：担子果照片以矢量示意图近似（两朵蘑菇）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 760
#let H = 828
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

#let hypha-seg(pts, width: 14, dots: ()) = {
  curve(pts, stroke: st(hypha-d, width * 1pt + 2.6pt))
  curve(pts, stroke: st(hypha, width * 1pt))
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
#let spore(cx, cy, r: 12, nuc: purp) = {
  circle(cx, cy, r, fill: rgb("#faf4e2"), stroke: st(rgb("#3a3a3a"), 2pt))
  circle(cx, cy, r * 0.42, fill: nuc, stroke: none)
}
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
  let h = 14 + (head.len() + lines.len()) * 17 + 10
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(boxbd, 0.6pt))
  circle(x + 16, y + 17, 10, fill: rgb("#fbe6c8"), stroke: st(brown, 1.1pt))
  txt(x + 16, y + 16, str(n), size: 8.2pt, weight: "bold")
  for i in range(head.len()) {
    txt(x + 32, y + 8 + i * 17, head.at(i), size: 7.6pt, weight: "bold", anchor: "west")
  }
  for i in range(lines.len()) {
    txt(x + 14, y + 10 + (head.len() + i) * 17, lines.at(i), size: 7.2pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(456, 16, [担子菌生活史], size: 9.6pt, weight: "bold")

  // ================= 顶部：担孢子 =================
  for (x, y) in ((428, 68), (452, 62), (480, 64), (504, 76), (436, 90), (468, 88)) {
    spore(x, y, r: 12)
  }
  txt(524, 58, [担孢子], size: 8.8pt, weight: "bold", fill: red)
  txt(576, 78, [(n)], size: 8.8pt, weight: "bold", fill: red)

  // ================= 箭头：孢子 → 菌丝体 =================
  arrow(((396, 96), (308, 132), (242, 168)), (228, 176), (-0.9, 0.35))

  // ================= 菌丝体（1n，两种交配型）=================
  hypha-seg(((120, 180), (176, 204), (236, 196), (292, 214), (346, 232)),
             dots: ((146, 188, reddot), (204, 198, reddot), (262, 204, reddot), (322, 224, reddot)))
  hypha-seg(((134, 272), (190, 264), (252, 274), (312, 266), (368, 274)),
             dots: ((160, 268, greendot), (220, 268, greendot), (284, 272, greendot), (340, 270, greendot)))
  hypha-seg(((292, 214), (334, 250)), dots: ())
  txt(180, 168, [$+$ 交配型], size: 8.2pt, weight: "bold", fill: brown)
  txt(298, 302, [$-$ 交配型], size: 8.2pt, weight: "bold", fill: brown)
  txt(402, 232, [菌丝体], size: 8.8pt, weight: "bold", fill: red)
  txt(452, 252, [(1n)], size: 8.8pt, weight: "bold", fill: red)

  // 箭头：菌丝体 → 双核菌丝
  arrow(((232, 300), (228, 360), (238, 440)), (240, 456), (0.1, 1))

  // ================= 双核菌丝（+ 与 − 核成对）=================
  hypha-seg(((120, 520), (178, 510), (234, 532), (286, 540), (336, 526)),
             dots: ((150, 514, reddot), (150, 526, greendot), (206, 516, reddot), (206, 530, greendot),
                    (262, 538, reddot), (262, 538, greendot), (312, 532, reddot)))
  hypha-seg(((84, 558), (140, 566), (196, 556), (250, 570)),
             dots: ((112, 562, reddot), (112, 574, greendot), (170, 560, reddot), (170, 572, greendot),
                    (224, 564, reddot)))
  hypha-seg(((196, 556), (190, 604), (240, 634), (300, 640)),
             dots: ((190, 580, reddot), (190, 592, greendot), (216, 622, reddot), (270, 640, greendot)))
  txt(390, 380, [有性], size: 9.2pt, weight: "bold", fill: green)
  txt(390, 402, [繁殖], size: 9.2pt, weight: "bold", fill: green)

  // ================= 箭头：双核菌丝 → 担子果 =================
  arrow(((228, 650), (272, 690), (300, 716)), (310, 726), (0.5, 0.8))

  // ================= 担子果（蘑菇照片示意）=================
  draw.rect(P(288, 690), P(444, 812), fill: rgb("#3a3a2a"), stroke: st(rgb("#24241a"), 1.4pt))
  // 两朵蘑菇
  for (cx, cy, w, h2) in ((332, 738, 62, 74), (392, 756, 48, 60)) {
    // 菌盖（黄绿褐）
    let cap = ((cx - w / 2, cy), (cx - w / 3, cy - h2 * 0.34), (cx, cy - h2 * 0.42), (cx + w / 3, cy - h2 * 0.32),
               (cx + w / 2, cy), (cx, cy + 9))
    curve(cap, fill: rgb("#c8b060"), stroke: st(rgb("#8a7428"), 1.4pt), close: true)
    curve(((cx - w / 3, cy - h2 * 0.28), (cx, cy - h2 * 0.34), (cx + w / 3, cy - h2 * 0.26)),
          stroke: st(rgb("#e4d490"), 4pt))
    // 菌柄
    draw.rect(P(cx - w * 0.11, cy + 4), P(cx + w * 0.11, cy + h2 * 0.62), fill: rgb("#e8dcb8"),
              stroke: st(rgb("#a89868"), 1.2pt), radius: 2pt)
    // 菌褶（盖下细线）
    for i in range(7) {
      let t = i / 6
      let x = cx - w * 0.38 + t * w * 0.76
      draw.line(P(x, cy + 5), P(cx + (t - 0.5) * w * 0.2, cy + 14), stroke: st(rgb("#9a8440"), 1.1pt))
    }
  }
  txt(238, 782, [担子果], size: 8.6pt, weight: "bold", fill: red)
  txt(174, 752, [担子], size: 8.6pt, weight: "bold", fill: red)
  draw.line(P(210, 756), P(322, 688), stroke: st(brown, 1.4pt))

  // ================= 箭头：担子果 → 接合子（zygote）=================
  arrow(((372, 676), (430, 652), (490, 646)), (504, 646), (1, 0.1))
  let zyg = ((508, 644), (530, 628), (550, 640), (540, 660), (516, 664))
  curve(zyg, fill: hypha, stroke: st(hypha-d, 2pt), close: true)
  circle(530, 646, 6, fill: purp, stroke: st(hypha-d, 0.8pt))
  txt(604, 610, [合子], size: 8.8pt, weight: "bold", fill: red)
  txt(604, 632, [(2n)], size: 8.8pt, weight: "bold", fill: red)

  // ================= 箭头：接合子 → 担子（减数分裂）=================
  arrow(((546, 620), (560, 590), (562, 560)), (562, 546), (0, -1))
  // 担子（含 4 核）
  let bas = ((528, 532), (548, 500), (578, 476), (604, 478), (606, 498), (582, 524), (552, 544))
  curve(bas, fill: hypha, stroke: st(hypha-d, 2pt), close: true)
  for (x, y) in ((548, 522), (560, 508), (574, 496), (586, 488)) {
    circle(x, y, 4.6, fill: purp, stroke: st(hypha-d, 0.7pt))
  }
  txt(682, 430, [担子带], size: 8.8pt, weight: "bold", fill: red)
  txt(690, 452, [四个细胞核], size: 8.8pt, weight: "bold", fill: red)
  txt(690, 474, [(1n)], size: 8.8pt, weight: "bold", fill: red)
  draw.line(P(652, 452), P(598, 470), stroke: st(brown, 1.4pt))

  // 箭头：担子 → 四个担孢子
  arrow(((560, 462), (552, 440), (552, 420)), (552, 406), (0, -1))
  for (x, y) in ((488, 366), (518, 350), (556, 350), (586, 366)) {
    spore(x, y, r: 12)
  }
  // 箭头：四个孢子 → 顶部孢子（完成循环）
  arrow(((596, 336), (604, 290), (572, 240), (520, 200)), (508, 192), (-0.8, -0.5))
  // 上升箭头（自担子区域沿右侧）
  arrow(((548, 440), (550, 402), (556, 380)), (560, 368), (0.2, -1))

  // 箭头：顶部孢子经 dispersal 到四个孢子
  arrow(((606, 96), (608, 160), (600, 250), (580, 318)), (574, 332), (-0.2, 1))

  // ================= 说明框 =================
  numbox(38, 56, 1, ("萌发：",),
         ("菌丝体形成。", "有两种交配型", "（+ 和 −）。"), w: 170)
  numbox(2, 292, 2, ("质配：",),
         ("两种交配型", "（+、−）融合形成", "双核菌丝体。"), w: 152)
  numbox(8, 618, 3, ("有丝分裂：",),
         ("在适宜环境条件下，", "形成担子果。", "担子果的菌褶含有", "称为担子的细胞。"), w: 184)
  numbox(468, 698, 4, ("核配：",),
         ("担子形成", "二倍体核。"), w: 156)
  numbox(598, 514, 5, ("减数分裂：",),
         ("担子中形成四个", "单倍体核。"), w: 156)
  numbox(606, 314, 6, ("细胞分裂：",),
         ("形成四个", "担孢子。"), w: 128)
  numbox(620, 114, 7, ("扩散和", "萌发"), (), w: 136)
})
