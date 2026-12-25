// =====================================================================
// 图 5.21 —— 上皮-间质转化（EMT）与转移潜能六阶段示意
// 原图：fig_5.21.png（1248×823 px）
// 纯 CeTZ 手绘：顶部 EMT/MET 说明框（上皮细胞、E-cadherin、间隙连接、
// 间质细胞及 Slug/Fibronectin/Vimentin/Snai1）；下方 1–6 阶段文字；
// 肠上皮细胞层、基底膜与血流中的红细胞/循环肿瘤细胞。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 823
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

#let c-blue = rgb("#2f6fb0")
#let c-purple = rgb("#8b5a9e")
#let c-purple-dark = rgb("#6f3f8a")
#let c-pink = rgb("#c58ab8")
#let c-mem = rgb("#d8a6cc")

// 上皮细胞（柱状，带微绒毛与核）
#let epithelial(cx, top, w, h, body, core: rgb("#7a4a92")) = {
  draw.rect(P(cx - w / 2, top), P(cx + w / 2, top + h), fill: body, stroke: rgb("#9a7ab0"), radius: 3pt)
  draw.circle(P(cx, top + h * 0.72), radius: w * 0.26 * u, fill: core, stroke: none)
  // 微绒毛
  for i in range(7) {
    let xx = cx - w * 0.4 + i * w * 0.133
    draw.line(P(xx, top), P(xx, top - 11), stroke: (paint: body.darken(10%), thickness: 1.6pt))
  }
}

// 变形/游走的浅蓝细胞
#let deformed(cx, cy, rx, ry, rot: 0deg) = {
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 360deg
    let rr = 1 + 0.18 * calc.sin(3 * a + 0.5rad)
    let x = rx * rr * calc.cos(a)
    let y = ry * rr * calc.sin(a)
    let xr = x * calc.cos(rot) - y * calc.sin(rot)
    let yr = x * calc.sin(rot) + y * calc.cos(rot)
    pts.push(P(cx + xr, cy + yr))
  }
  draw.line(..pts, close: true, fill: rgb("#cfe3f2"), stroke: rgb("#7aa8cc"))
  draw.circle(P(cx, cy), radius: rx * 0.35 * u, fill: rgb("#8fb4d0"), stroke: none)
}

// 双螺旋核小体小图标
#let dna-icon(cx, cy, w, h) = {
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(20) {
      let t = i / 19
      pts.push(P(cx + w * t, cy + h * 0.5 * calc.sin(t * 540deg + ph)))
    }
    draw.line(..pts, stroke: (paint: rgb("#c94a9a"), thickness: 1.5pt))
  }
  for i in range(1, 6) {
    let t = i / 6
    draw.line(P(cx + w * t, cy - h * 0.25), P(cx + w * t, cy + h * 0.25), stroke: (paint: rgb("#c94a9a"), thickness: 1pt))
  }
}

// 粗箭头（黑色）
#let harrow(x1, y, x2, thick: 4pt) = {
  draw.line(P(x1, y), P(x2, y), stroke: thick)
  draw.line(P(x2, y), P(x2 - 18, y - 9), stroke: thick)
  draw.line(P(x2, y), P(x2 - 18, y + 9), stroke: thick)
}

// 紫色粗箭头（下）
#let down-arrow(cx, y1, y2, color: rgb("#9a4d9c")) = {
  draw.rect(P(cx - 10, y1), P(cx + 10, y2 - 18), fill: color, stroke: none)
  draw.line(P(cx - 22, y2 - 18), P(cx + 22, y2 - 18), P(cx, y2), close: true, fill: color, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上标题 =================
  T(180, 30, [上皮–间质转化], size: 11pt, fill: c-blue, weight: "bold")
  T(180, 96, [肠上皮细胞向], size: 11pt)
  T(180, 118, [转移潜能演进], size: 11pt)

  // ================= 顶部说明框 =================
  draw.rect(P(380, 8), P(1162, 312), fill: white, stroke: rgb("#bcbcbc"), radius: 3pt)
  // 上皮侧：基底膜块 + 两个蓝色细胞
  draw.rect(P(392, 96), P(438, 214), fill: rgb("#c9a6c4"), stroke: rgb("#8b5a9e"))
  for i in range(8) {
    draw.line(P(400 + i * 5, 96), P(400 + i * 5, 76), stroke: (paint: rgb("#c9a6c4"), thickness: 2pt))
  }
  for cy in (126, 186) {
    draw.rect(P(442, cy - 24), P(505, cy + 24), fill: rgb("#8fc3e0"), stroke: rgb("#4a8ab0"), radius: 10pt)
    draw.circle(P(478, cy + 2), radius: 12 * u, fill: rgb("#3a6a90"), stroke: none)
  }
  T(418, 30, [上皮], size: 9pt, weight: "bold")
  // E-cadherin 小棒 + 标注
  for cy in (126, 186) {
    draw.line(P(438, cy), P(446, cy), stroke: (paint: rgb("#7a2a6a"), thickness: 2pt))
  }
  T(478, 58, [E-cadherin], size: 8pt)
  draw.line(P(452, 70), P(440, 104), stroke: 0.8pt)
  draw.line(P(440, 104), P(445, 95), stroke: 0.8pt)
  draw.line(P(440, 104), P(449, 99), stroke: 0.8pt)
  // 间隙连接标注与箭头
  T(474, 264, [间隙连接], size: 8.5pt)
  draw.line(P(424, 252), P(430, 200), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(430, 200), P(424, 211), stroke: 1.2pt)
  draw.line(P(430, 200), P(436, 210), stroke: 1.2pt)
  draw.rect(P(432, 190), P(442, 202), fill: rgb("#3a3a3a"), stroke: none, radius: 2pt)

  // EMT / MET 箭头
  T(650, 40, [*EMT*], size: 10pt)
  T(650, 62, [（外渗], size: 8.5pt)
  T(650, 79, [过程）], size: 8.5pt)
  harrow(544, 118, 728)
  // 虚线左箭头
  for i in range(11) {
    let x = 700 - i * 16
    draw.line(P(x, 150), P(x - 8, 150), stroke: (paint: black, thickness: 2pt))
  }
  draw.line(P(724, 150), P(706, 138), stroke: (paint: black, thickness: 2pt))
  draw.line(P(724, 150), P(706, 162), stroke: (paint: black, thickness: 2pt))
  T(650, 186, [*MET*], size: 10pt)
  T(650, 210, [（入血], size: 8.5pt)
  T(650, 228, [过程）], size: 8.5pt)

  // 循环肿瘤细胞 + 基底膜（右上）
  draw.rect(P(822, 164), P(935, 236), fill: rgb("#b98ab5"), stroke: rgb("#8b5a9e"), radius: 6pt)
  draw.circle(P(850, 200), radius: 20 * u, fill: rgb("#8fb4d0"), stroke: rgb("#4a8ab0"))
  draw.circle(P(900, 200), radius: 20 * u, fill: rgb("#8fb4d0"), stroke: rgb("#4a8ab0"))
  draw.rect(P(866, 190), P(880, 218), fill: rgb("#3a3a3a"), stroke: none, radius: 4pt)
  // 右上小蓝细胞
  draw.circle(P(848, 72), radius: 24 * u, fill: rgb("#8fc3e0"), stroke: rgb("#4a8ab0"))
  draw.circle(P(848, 72), radius: 12 * u, fill: rgb("#3a6a90"), stroke: none)
  draw.rect(P(876, 66), P(890, 98), fill: rgb("#3a3a3a"), stroke: none, radius: 4pt)
  T(740, 52, [E-cadherin], size: 8.5pt)
  T(740, 74, [E-cadherin], size: 8pt)
  draw.line(P(788, 94), P(838, 88), stroke: 1pt)
  // 向右箭头到间质细胞
  harrow(946, 170, 1032)
  T(1074, 44, [间质], size: 8.5pt, weight: "bold")
  for (x, y, r) in ((1090, 122, -18deg), (1132, 108, -12deg), (1116, 152, -16deg)) {
    let pts = ()
    for i in range(20) {
      let a = i / 20 * 360deg
      let rx = 40
      let ry = 13
      let px = rx * calc.cos(a)
      let py = ry * calc.sin(a)
      pts.push(P(x + px * calc.cos(r) - py * calc.sin(r), y + px * calc.sin(r) + py * calc.cos(r)))
    }
    draw.line(..pts, close: true, fill: rgb("#bcd9ec"), stroke: rgb("#5a8ab0"))
    draw.circle(P(x, y), radius: 8 * u, fill: rgb("#3a6a90"), stroke: none)
  }
  // 间质标志物
  for (yy, lab) in ((206, "Slug"), (234, "Fibronectin"), (262, "Vimentin"), (290, "Snai1")) {
    draw.circle(P(1052, yy), radius: 3 * u, fill: black, stroke: none)
    T(1090, yy, lab, size: 9pt, anchor: "west")
  }

  // ================= 六阶段编号与文字 =================
  let stages = (
    (74, "上皮型", ("稳定", "明确极性")),
    (296, "EM1", ("亚稳定", "顶–底极性丧失")),
    (474, "EM2", ("稳定", "顶–底极性丧失")),
    (665, "EM3", ("亚稳定", "获得“前–后”极性")),
    (874, "间质型", ("稳定", "“前–后”极性")),
    (1086, "转移", ("血流中的", "癌细胞")),
  )
  for (i, (cx, title, lines)) in stages.enumerate() {
    draw.circle(P(cx, 340), radius: 25 * u, fill: white, stroke: (paint: black, thickness: 1.4pt))
    T(cx, 340, str(i + 1), size: 13pt)
    T(cx, 384, title, size: 9.5pt, fill: c-blue, weight: "bold")
    let yy = 408
    for ln in lines {
      T(cx, yy, ln, size: 8.5pt)
      yy += 21
    }
  }

  // ================= 上皮细胞层 =================
  // 背景紫色细胞（横跨全图，除特殊变形区）
  for i in range(0, 25) {
    let cx = 38 + i * 51
    let special = (
      (i >= 2 and i <= 3) or (i >= 5 and i <= 6) or (i >= 8 and i <= 9) or (i >= 11 and i <= 12) or (i >= 14 and i <= 15) or (i >= 18 and i <= 19)
    )
    if not special {
      epithelial(cx, 512, 48, 102, c-purple)
    }
  }
  // 阶段2：两个浅蓝上皮细胞（极性丢失）
  epithelial(145, 512, 48, 102, rgb("#cfe3f2"), core: rgb("#5a7a9a"))
  epithelial(197, 512, 48, 102, rgb("#cfe3f2"), core: rgb("#5a7a9a"))
  // 阶段3：变形细胞
  deformed(450, 562, 34, 62, rot: 8deg)
  // 阶段4：倾斜伸长细胞
  deformed(640, 590, 62, 34, rot: -18deg)
  // 阶段5：扁平游走细胞
  deformed(880, 610, 55, 22, rot: -8deg)
  // 阶段6：正在入血的深蓝癌细胞
  deformed(1060, 640, 24, 36, rot: 4deg)
  // 顶部 Enterocyte 标注（阶段1浅蓝）
  T(145, 494, [肠上皮细胞], size: 9.5pt, fill: c-blue, weight: "bold")

  // 基底膜（两条波浪状粉紫带）
  for k in range(2) {
    let pts = ()
    for i in range(120) {
      let t = i / 119
      pts.push(P(10 + t * 1228, 648 + k * 10 + 4 * calc.sin(t * 1600deg)))
    }
    draw.line(..pts, stroke: (paint: c-mem, thickness: 9pt, cap: "round"))
  }
  // 血细胞（浅紫红细胞）
  for cx in (100, 290, 480, 660, 850, 1030) {
    draw.circle(P(cx, 704), radius: 28 * u, fill: rgb("#e7dcf0"), stroke: rgb("#d0bfe0"))
    draw.circle(P(cx + 4, 700), radius: 16 * u, fill: rgb("#dccbe8"), stroke: none)
  }
  T(46, 706, [血液], size: 9.5pt, fill: c-blue, weight: "bold")
  T(46, 726, [循环], size: 9.5pt, fill: c-blue, weight: "bold")

  // 底部第二条基底膜
  for k in range(2) {
    let pts = ()
    for i in range(120) {
      let t = i / 119
      pts.push(P(10 + t * 1228, 780 + k * 10 + 4 * calc.sin(t * 1600deg)))
    }
    draw.line(..pts, stroke: (paint: c-mem, thickness: 9pt, cap: "round"))
  }

  // 阶段6：血管内癌细胞团（深蓝）与标签
  draw.circle(P(1090, 700), radius: 26 * u, fill: rgb("#5a6ab0"), stroke: rgb("#3a4a90"))
  draw.circle(P(1086, 696), radius: 13 * u, fill: rgb("#2f3a7a"), stroke: none)
  for k in range(8) {
    let a = k * 45deg
    draw.circle(P(1090 + 20 * calc.cos(a), 700 + 20 * calc.sin(a)), radius: 4 * u, fill: rgb("#3a4a90"), stroke: none)
  }
  deformed(1055, 760, 20, 28, rot: 6deg)
  T(1024, 772, [癌细胞], size: 9.5pt, fill: c-blue, weight: "bold")
})
