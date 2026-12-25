// ============================================================
// 图 40-8：形状集到 RTX 可见性掩码的映射代码与集合示意（849×899 像素）
// 上半为 21 行 C++ 代码（注释绿、关键字蓝），下半为 S0/S1 与 M0–M3 及投影框。
// ============================================================
#set page(width: 849pt, height: 899pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let cw = 9.7
#let cgreen = rgb(90, 160, 60)
#let cblue = rgb(40, 110, 190)
#let g217 = rgb(217, 217, 217)
#let g177 = rgb(177, 177, 177)
#let purple = rgb(200, 185, 219)
#let dgreen = rgb(33, 95, 76)
#let red = rgb(226, 148, 136)
#let lgreen = rgb(148, 193, 30)
#let mono = ("Consolas", "DejaVu Sans Mono")

// 代码行：spans 为 (文本, 颜色) 数组
#let cl(y, spans) = {
  let cx = 68
  for sp in spans {
    let (txt, col) = sp
    draw.content(P(cx, y), anchor: "west", text(font: mono, size: 18pt, fill: col)[#raw(txt)])
    cx += cw * txt.len()
  }
}
#let kw(t) = ((t, cblue),)
#let bl(t) = ((t, black),)
#let cm(t) = ((t, cgreen),)

#let rot-rect(cx, cy, w, h, ang, fill, label, fs: 13pt) = {
  let pts = ()
  for (dx, dy) in ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)) {
    pts.push(P(cx + dx * calc.cos(ang) - dy * calc.sin(ang), cy + dx * calc.sin(ang) + dy * calc.cos(ang)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: 1.2pt + black)
  draw.content(P(cx, cy), anchor: "center", text(size: fs, style: "italic")[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 899), fill: white, stroke: none)
  // 顶部裁切残行（上边框）
  draw.line(P(12, 12), P(836, 12), stroke: 5pt + rgb(0, 71, 49))

  // ---------- 21 行代码 ----------
  let ys = (52, 83, 114, 144, 175, 206, 236, 267, 298, 329, 359, 390, 421, 451, 482, 513, 543, 574, 605, 635, 666)
  for i in range(21) {
    draw.content(P(40, ys.at(i)), anchor: "east", text(font: mono, size: 14pt, fill: rgb(130, 130, 130))[#(i + 1)])
  }
  cl(ys.at(0), cm("// Map shape set encoding to RTX visibility mask"))
  cl(ys.at(1), cm("// using accelerated expressions."))
  cl(ys.at(2), (("unsigned int ", cblue), ("B_E", black), ("( ", black), ("unsigned int ", cblue), ("shapeSet )", black)))
  cl(ys.at(3), bl("{"))
  cl(ys.at(4), (("  unsigned int ", cblue), ("visibilityMask = 0;", black)))
  cl(ys.at(6), cm("  // Expand shape set to standard unit bit vector (i.e., exactly 1 bit set)."))
  cl(ys.at(7), (("  unsigned int ", cblue), ("shapeSetMask = 1 << (31 - shapeSet);", black)))
  cl(ys.at(9), cm("  // Enable all conjunctions with matching visibility."))
  cl(ys.at(10), (("  for", cblue), ("( ", black), ("unsigned int ", cblue), ("i = 0; i < 8; ++i )", black)))
  cl(ys.at(11), bl("  {"))
  cl(ys.at(12), cm("    // If shape set implies expression, enable conjunction."))
  cl(ys.at(13), (("    if", cblue), ("( ( shapeSetMask & masks[i] ) != 0 )", black)))
  cl(ys.at(14), bl("    {"))
  cl(ys.at(15), bl("      visibilityMask |= ( 1 << i );"))
  cl(ys.at(16), bl("    }"))
  cl(ys.at(17), bl("  }"))
  cl(ys.at(19), (("  return", cblue), (" visibilityMask;", black)))
  cl(ys.at(20), bl("}"))

  // ---------- 下方集合示意图 ----------
  draw.rect(P(222, 570), P(628, 850), fill: white, stroke: 1.2pt + black)
  draw.circle(P(410, 706), radius: 104, fill: g217, stroke: 1.4pt + black)
  draw.circle(P(512, 700), radius: 108, fill: g217, stroke: 1.4pt + black)
  // 重叠区
  let lens = ((410 + 104 * 0.55, 620), (500, 660), (560, 720), (520, 800), (420, 808), (380, 760), (360, 680))
  draw.line(..(P(430, 610), P(520, 650), P(590, 720), P(545, 790), P(470, 812), P(395, 800), P(380, 700)), close: true, fill: g177, stroke: none)
  // 紫色 M3 区域与深绿 M2
  draw.rect(P(478, 658), P(550, 760), fill: purple, stroke: 1.2pt + black)
  draw.rect(P(490, 696), P(526, 738), fill: dgreen, stroke: 1.2pt + black)
  // 绿色 M0 与红色 M1
  rot-rect(400, 690, 26, 26, -0.45, lgreen, $M_0$)
  rot-rect(260, 732, 26, 26, -0.45, red, $M_1$)
  draw.content(P(508, 718), anchor: "center", text(size: 13pt, style: "italic")[$M_2$])
  draw.content(P(510, 778), anchor: "center", text(size: 13pt, style: "italic")[$M_3$])
  // 标签 S0/S1
  draw.content(P(328, 620), anchor: "center", text(size: 15pt, style: "italic")[$S_0$])
  draw.content(P(572, 620), anchor: "center", text(size: 15pt, style: "italic")[$S_1$])
  // 虚线矩形与平行四边形
  let dash = (paint: black, thickness: 1.4pt, dash: (6pt, 4pt))
  draw.rect(P(318, 662), P(455, 780), fill: none, stroke: dash)
  draw.line(..(P(322, 752), P(372, 768), P(355, 802), P(305, 785)), close: true, fill: none, stroke: dash)
  // 光线与扇形箭头
  draw.line(P(245, 758), P(500, 714), stroke: 1.8pt + black)
  draw.line(P(245, 758), P(275, 770), stroke: 1.8pt + black, mark: (end: "stealth", scale: 0.7, fill: black))
  let ox = 350
  let oy = 735
  draw.rect(P(ox - 3, oy - 3), P(ox + 3, oy + 3), fill: black, stroke: none)
  for (tx, ty) in ((420, 690), (455, 705), (500, 714), (455, 735), (430, 752)) {
    draw.line(P(ox, oy), P(tx, ty), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.55, fill: black))
  }
  // 底部绿色分隔线
  draw.line(P(16, 880), P(832, 880), stroke: 5pt + rgb(0, 71, 49))
})
