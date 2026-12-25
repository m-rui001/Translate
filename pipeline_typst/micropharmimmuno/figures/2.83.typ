// =====================================================================
// 图 2.83 —— 酶联免疫吸附试验（ELISA）原理：阳性样本与阴性样本对照
// 原图：2.83.jpg（824×1079）
// 布局：左列阳性样本（4 步），右列阴性样本；中间 4 个编号说明框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 824
#let H = 1079
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.0pt, lang: "zh")

#let mem = rgb("#e8c89a")
#let mem-d = rgb("#a87848")
#let gold = rgb("#e0a830")
#let gold-d = rgb("#8a6418")
#let green = rgb("#8cc04a")
#let green-d = rgb("#5a7a20")
#let purp = rgb("#a07ab8")
#let purp-d = rgb("#6a4a88")
#let purp-l = rgb("#d0b8e0")
#let antigen = rgb("#e87868")
#let antigen-d = rgb("#a84030")
#let blue = rgb("#78c8e8")
#let blue-d = rgb("#3a8ab0")
#let boxbg = rgb("#fbeeda")
#let arrowc = rgb("#8a8a8a")

// 反应孔膜底（横段）：米色膜 + 下方浅黄块
#let membrane(y, x0: 0, x1: 300) = {
  draw.rect(P(x0, y), P(x1, y + 12), fill: mem, stroke: st(mem-d, 1.4pt))
  draw.rect(P(x0, y + 12), P(x1, y + 26), fill: rgb("#faf0d8"), stroke: none)
}
// 膜上的捕获抗体（橙色 Y，开口向上）
#let capt-antibody(x, y, s: 1.0) = {
  // 两条臂向上张开
  for (p1, p2) in (((0, 0), (-16, -22)), ((0, 0), (16, -22))) {
    let q1 = (x + p1.at(0) * s, y + p1.at(1) * s)
    let q2 = (x + p2.at(0) * s, y + p2.at(1) * s)
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: gold-d, thickness: 5.6pt * s, cap: "round"))
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: gold, thickness: 3.2pt * s, cap: "round"))
  }
}
// 检测抗体（绿色 Y，开口向下）+ 紫色酶球
#let det-antibody(x, y, s: 1.0) = {
  for (p1, p2) in (((0, 0), (-16, 22)), ((0, 0), (16, 22))) {
    let q1 = (x + p1.at(0) * s, y + p1.at(1) * s)
    let q2 = (x + p2.at(0) * s, y + p2.at(1) * s)
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: green-d, thickness: 5.6pt * s, cap: "round"))
    draw.line(P(q1.at(0), q1.at(1)), P(q2.at(0), q2.at(1)), stroke: (paint: green, thickness: 3.2pt * s, cap: "round"))
  }
  // 酶（紫色球，接在茎顶部）
  let ex = x
  let ey = y - 26 * s
  circle(ex, ey, 14 * s, fill: purp-l, stroke: st(purp-d, 1.6pt))
  circle(ex - 4 * s, ey - 4 * s, 5 * s, fill: rgb("#ece0f4"), stroke: none)
}
// 抗原（橙红小菱形/球）
#let ant(x, y, s: 1.0) = {
  let pts = ((x, y - 13 * s), (x + 9 * s, y - 2 * s), (x + 4 * s, y + 12 * s), (x - 7 * s, y + 10 * s), (x - 9 * s, y - 4 * s))
  curve(pts, fill: antigen, stroke: st(antigen-d, 1.4pt), close: true)
  curve(((x - 3 * s, y - 7 * s), (x + 3 * s, y), (x - 1 * s, y + 7 * s)), stroke: st(rgb("#f8b0a0"), 2pt))
}
// 底物（蓝色小球）
#let substrate(x, y, r: 8) = {
  circle(x, y, r, fill: blue, stroke: st(blue-d, 1.4pt))
  circle(x - r * 0.3, y - r * 0.3, r * 0.35, fill: rgb("#c8ecf8"), stroke: none)
}
// 颜色反应产物（蓝色星芒 + 蓝球）
#let product(x, y, r: 15) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.55 }
    pts.push((x + rr * calc.cos(a), y + rr * calc.sin(a)))
  }
  curve(pts, fill: rgb("#5ab8e0"), stroke: st(rgb("#2a78a8"), 1.4pt), close: true)
  circle(x, y, r * 0.35, fill: rgb("#c8f0fc"), stroke: st(rgb("#2a78a8"), 0.8pt))
}
// 向下灰色箭头
#let darrow(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: st(arrowc, 9pt),
    mark: (end: "triangle", fill: arrowc, scale: 1.7))
// 编号说明框
#let numbox(x, y, w, h, n, ..lines) = {
  rect(x, y, x + w, y + h, fill: boxbg, stroke: st(rgb("#f0e0b8"), 0.6pt))
  circle(x + 20, y + 22, 12, fill: rgb("#fbe8c8"), stroke: st(rgb("#5a4a2a"), 1.2pt))
  txt(x + 20, y + 21, str(n), size: 8.8pt, weight: "bold")
  let ls = lines.pos()
  for i in range(ls.len()) {
    txt(x + 40, y + 12 + i * 16, ls.at(i), size: 7.8pt, anchor: "west")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 列标题 =================
  txt(114, 12, [阳性样本], size: 9pt)
  txt(650, 12, [阴性样本], size: 9pt)

  // ================= 第 1 步：样本加样 =================
  // 阳性：病毒样本结合到抗体上
  membrane(120, x0: 0, x1: 300)
  for x in (40, 110, 180) { capt-antibody(x, 122) }
  for (x, y, rot) in ((40, 76, 0deg), (110, 76, 0deg), (182, 76, 0deg)) { ant(x, y) }
  // 说明文字
  txt(16, 32, [病毒样本], size: 8pt, anchor: "west")
  txt(16, 48, [附着于抗体], size: 8pt, anchor: "west")
  draw.line(P(84, 28), P(48, 66), stroke: st(ink, 1.2pt))
  darrow(124, 148, 186)

  // 阴性：无病毒
  membrane(120, x0: 520, x1: 824)
  for x in (560, 630, 700) { capt-antibody(x, 122) }
  darrow(660, 148, 186)

  // 说明框 1
  numbox(336, 86, 150, 80, 1, [加入患者], [样本到], [滤膜。])

  // ================= 第 2 步：加酶标抗体 =================
  // 阳性
  membrane(336, x0: 0, x1: 300)
  for x in (40, 110, 180) { capt-antibody(x, 338) }
  for x in (40, 110, 180) {
    ant(x, 286)
    det-antibody(x, 262)
  }
  txt(54, 218, [抗体], size: 8.0pt)
  txt(150, 244, [酶], size: 8.0pt)
  draw.line(P(88, 226), P(110, 258), stroke: st(ink, 1.1pt))
  draw.line(P(150, 250), P(114, 270), stroke: st(ink, 1.1pt))
  darrow(124, 366, 404)

  // 阴性：酶标抗体不结合（游离在上方）
  membrane(336, x0: 520, x1: 824)
  for x in (560, 630, 700) {
    capt-antibody(x, 338)
    det-antibody(x, 262)
  }
  darrow(660, 366, 404)

  // 说明框 2
  numbox(336, 300, 164, 112, 2, [加入抗体（带], [酶结合物。], [抗体附着], [若存在则与抗原结合。])

  // ================= 第 3 步：洗去未结合物 =================
  // 阳性：保留结合物
  membrane(538, x0: 0, x1: 300)
  for x in (40, 110, 180) {
    capt-antibody(x, 540)
    ant(x, 488)
    det-antibody(x, 464)
  }
  darrow(124, 568, 606)

  // 阴性：洗后游离抗体被洗掉（画一个紫球+绿 Y 从右侧移出）
  membrane(538, x0: 520, x1: 824)
  for x in (560, 630, 700) { capt-antibody(x, 540) }
  det-antibody(730, 476)
  // 移出的小箭头（右上）
  draw.line(P(754, 468), P(786, 430), stroke: st(arrowc, 5pt), mark: (end: "triangle", fill: arrowc, scale: 1.6))
  darrow(660, 568, 606)

  // 说明框 3
  numbox(336, 512, 164, 80, 3, [洗涤去除], [未附着], [结合物。])

  // ================= 第 4 步：加底物显色 =================
  // 阳性：酶与底物作用产生颜色变化
  for x in (40, 110, 180) {
    membrane(760, x0: 0, x1: 300)
  }
  // 膜上复合物（重画于 y=760）
  for x in (40, 110, 180) {
    capt-antibody(x, 762)
    ant(x, 710)
    det-antibody(x, 686)
  }
  // 底物 → 产物（蓝色星芒 + 小球），带循环小箭头
  for (x, y) in ((40, 640), (110, 640), (180, 640)) {
    product(x, y, r: 14)
    substrate(x + 26, y, r: 8)
    // 小弯箭头（酶促转化）
    curve(((x + 22, y + 18), (x + 12, y + 26), (x, y + 22)), stroke: st(arrowc, 3pt))
    pl(((x - 8, y + 20), (x + 2, y + 17), (x - 2, y + 28)), fill: arrowc, stroke: none, close: true)
  }
  txt(0, 592, [底物与酶相互作用], size: 8.0pt, anchor: "west")
  txt(0, 608, [产生颜色变化以供检测], size: 8.0pt, anchor: "west")

  // 阴性：无酶 → 无颜色反应（仅有蓝色底物小球）
  membrane(760, x0: 520, x1: 824)
  for x in (560, 630, 700) { capt-antibody(x, 762) }
  for x in (560, 630, 700) { substrate(x, 640, r: 8) }
  txt(540, 592, [无颜色反应，由于], size: 8.0pt, anchor: "west")
  txt(540, 608, [缺乏酶], size: 8.0pt, anchor: "west")

  // 说明框 4
  numbox(336, 780, 150, 60, 4, [加入底物。])
})
