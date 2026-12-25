// ── 图 7.2 直接效应与间接效应（Direct vs indirect effects）──────────────────
// 纵向排列三个营养级/功能群示意：上为鳗形鱼（蓝紫带淡青背鳍），中为紫色刺状
// 海胆/笠贝状生物，下为岩石上生长的青绿色海藻。三者之间由向下空心三角箭头连接，
// 左右两侧以"黑实心/白空心"竖直箭头表示直接效应（DE，DE+青绿下箭头）与间接
// 效应（IE，黄色长下箭头）的符号与方向。原图 810×1106，坐标沿用原图像素。
#set page(width: 11.1cm, height: 14.937cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 1106
#let u = 10.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (10.5cm, -14.337cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────────────────
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let cr(pts, closed: true, n: 8) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: C(fill), stroke: if sc == none { none } else { (paint: C(sc), thickness: th) }, ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let sline(x1, y1, x2, y2, th: 1pt, col: black) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let tri(pts, col, th: 2.2pt, fill: white) = draw.line(close: true, fill: fill, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  // 实心箭头
  let sarrow(x1, y1, x2, y2, col: "#111111", th: 5pt, head: 34, hw: 26) = {
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let bx = x2 - ux * head; let by = y2 - uy * head
    let px = -uy; let py = ux
    draw.line(P(x1, y1), P(bx, by), stroke: (paint: C(col), thickness: th))
    draw.line(close: true, fill: C(col), stroke: none, P(x2, y2), P(bx + px * hw, by + py * hw), P(bx - px * hw, by - py * hw))
  }
  // 空心（白底黑边）箭头
  let harrow(x1, y1, x2, y2, col: "#111111", th: 2.8pt, sw: 9, head: 36, hw: 26) = {
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let bx = x2 - ux * head; let by = y2 - uy * head
    let px = -uy; let py = ux
    draw.line(close: true, fill: white, stroke: (paint: C(col), thickness: th),
      P(x1 + px * sw, y1 + py * sw), P(bx + px * sw, by + py * sw), P(bx + px * hw, by + py * hw),
      P(x2, y2), P(bx - px * hw, by - py * hw), P(bx - px * sw, by - py * sw), P(x1 - px * sw, y1 - py * sw))
  }
  // 细杆 + 空心三角头（顶部图中向下的黑边箭头）
  let tri-head-arrow(x, y1, y2, col: "#111111", th: 3pt, head: 42, hw: 21, shaft-th: 2.4pt) = {
    sline(x, y1, x, y2 - head + 2, th: shaft-th, col: col)
    tri(((x - hw, y2 - head), (x + hw, y2 - head), (x, y2)), col, th: th, fill: white)
  }

  // ── 标题 ──────────────────────────────────────────────────────────────
  T(397, 19, [直接效应与间接效应], size: 13pt, weight: "bold")

  // ── 上部：S 形鳗状鱼（深蓝紫体、淡青背鳍/尾鳍、浅蓝内侧条纹）────────────
  // 轮廓按原图逐点量取：头部在左、体带向右弯回形成"S"形，尾端在右下。
  {
    let ink = rgb("#1f1d22")
    let body = rgb("#464d79")
    let lite = rgb("#40608a")
    let fin = rgb("#cfe8ea")
    // 鱼体整体外轮廓（含背鳍/尾鳍外形，单一闭合曲面）
    let outline = ((498, 326), (472, 326), (455, 316), (348, 316), (322, 304), (308, 284), (304, 255), (310, 233), (324, 218), (349, 208), (455, 208), (462, 201), (460, 186), (455, 182), (354, 182), (338, 194), (296, 194), (261, 180), (246, 163), (244, 154), (252, 153), (244, 145), (256, 124), (277, 108), (297, 100), (330, 102), (351, 116), (376, 116), (395, 96), (461, 90), (499, 94), (535, 112), (556, 149), (560, 194), (550, 224), (534, 246), (499, 260), (378, 254), (364, 266), (366, 274), (377, 280), (455, 280), (474, 270), (505, 270), (529, 278), (540, 291), (538, 308), (523, 320), (498, 326))
    draw.line(close: true, fill: body, stroke: (paint: ink, thickness: 1.5pt), ..outline.map(p => P(p.at(0), p.at(1))))
    // 淡青背鳍（沿体背上缘与右弯外侧的弧形带）
    blob(((383, 116), (420, 102), (470, 98), (500, 100), (522, 108), (538, 124), (552, 152), (554, 200), (540, 234), (522, 248), (512, 250), (532, 224), (544, 200), (542, 165), (530, 140), (512, 124), (490, 118), (450, 114), (400, 118)), fin, ink, 1.3pt, n: 8)
    // 淡青尾鳍（沿尾端外缘）
    blob(((470, 278), (512, 276), (534, 288), (536, 302), (522, 314), (494, 318), (474, 316), (506, 312), (516, 304), (518, 296), (504, 286)), fin, ink, 1.3pt, n: 8)
    // 双色体带：每条体带下半（或上半）为浅蓝，与深蓝之间以黑线分隔
    draw.rect(P(360, 152), P(480, 178), radius: 6 * u, fill: lite, stroke: none)
    draw.rect(P(352, 214), P(458, 229), radius: 5 * u, fill: lite, stroke: none)
    draw.rect(P(352, 300), P(480, 311), radius: 4 * u, fill: lite, stroke: none)
    // 右弯内侧浅蓝弧带
    curve(((500, 152), (524, 165), (536, 190), (530, 218), (508, 240)), th: 13 * u, col: lite, n: 10)
    // 分隔黑线（上带下缘 / 中带上缘 / 下带上缘）
    curve(((362, 150), (420, 150), (482, 151)), th: 1.4pt, col: ink, n: 6)
    curve(((350, 231), (420, 231), (466, 230)), th: 1.4pt, col: ink, n: 6)
    curve(((356, 299), (420, 299), (482, 299)), th: 1.4pt, col: ink, n: 6)
    // 头与躯干的分界线
    curve(((352, 114), (357, 138), (352, 164), (338, 184), (318, 193)), th: 1.7pt, col: ink, n: 8)
    // 口裂
    curve(((249, 151), (256, 156), (266, 159)), th: 2.6 * u, col: white, n: 4)
    // 眼
    draw.circle(P(289, 131), radius: 8.5 * u, fill: ink, stroke: none)
  }

  // ── 中部：紫色刺状半球（海胆/笠贝状）──────────────────────────────────
  {
    let ink = rgb("#1a1a1a")
    let purple = rgb("#604b83")
    // 生成带尖刺的半椭圆轮廓（自左底沿上半周到右底）
    let cx = 402; let cy = 634; let rx = 98; let ry = 134
    let pts = ()
    let spikes = 9
    for k in range(0, spikes * 2 + 1) {
      let ang = 180deg - k * (180deg / (spikes * 2))
      let rr = if calc.rem(k, 2) == 1 { 1.0 } else { 0.83 }
      let px = cx + rx * rr * calc.cos(ang)
      let py = cy - ry * rr * calc.sin(ang)
      pts.push((px, py))
    }
    pts.push((cx + rx, cy)); pts.push((cx - rx, cy))
    draw.line(close: true, fill: purple, stroke: (paint: ink, thickness: 1.9pt), ..pts.map(p => P(p.at(0), p.at(1))))
    // 右侧浅紫高光弧带
    curve(((440, 538), (462, 566), (478, 598), (484, 626)), th: 12 * u, col: rgb("#8a7cc4"), n: 8)
    // 表面深色"∧"纹（5 处）
    let marks = ((344, 588, 352, 570, 360, 589), (374, 596, 383, 576, 392, 598), (410, 562, 420, 540, 429, 566), (414, 606, 423, 586, 433, 608), (452, 610, 461, 590, 470, 612))
    for m in marks {
      curve(((m.at(0), m.at(1)), (m.at(2), m.at(3)), (m.at(4), m.at(5))), th: 1.7pt, col: ink, n: 6)
    }
    // 底部水平基边
    sline(304, 634, 500, 634, th: 1.9pt, col: ink)
  }

  // ── 下部：青绿色海藻（3 片波状叶 + 白色卵石基座）──────────────────────
  {
    let ink = rgb("#1a1a1a")
    let teal = rgb("#55c8c4")
    let blade(pts, white-pts) = {
      blob(pts, teal, none, 0pt, n: 10)
      curve(white-pts, th: 8 * u, col: white, n: 10)
      draw.line(close: true, stroke: (paint: ink, thickness: 1.9pt), ..cr(pts, n: 10))
    }
    // 左叶（较短，向左弯）
    blade(((300, 862), (284, 892), (282, 926), (296, 960), (306, 992), (322, 1020), (344, 1042), (366, 1048), (370, 1030), (358, 1004), (352, 978), (346, 948), (336, 920), (328, 892), (310, 870)),
          ((308, 880), (316, 910), (326, 940), (338, 972), (350, 1002), (360, 1032)))
    // 中叶（最高，居中）
    blade(((396, 798), (376, 840), (372, 882), (384, 922), (378, 962), (362, 1000), (368, 1034), (388, 1056), (408, 1064), (410, 1040), (412, 1004), (424, 970), (428, 934), (422, 896), (410, 860), (402, 828)),
          ((394, 824), (402, 860), (410, 900), (412, 940), (404, 978), (394, 1016), (398, 1050)))
    // 右叶（较短，向右弯）
    blade(((528, 904), (496, 930), (476, 960), (470, 992), (456, 1018), (438, 1040), (440, 1054), (462, 1052), (484, 1034), (500, 1008), (504, 978), (518, 952), (524, 924)),
          ((512, 924), (496, 954), (488, 984), (476, 1012), (460, 1038)))
    // 白色卵石基座（三块圆石，暗色描边）
    blob(((302, 1072), (316, 1058), (344, 1058), (358, 1072), (346, 1086), (316, 1088), (300, 1082)), white, ink, 1.7pt, n: 8)
    blob(((468, 1072), (484, 1058), (512, 1058), (526, 1070), (512, 1084), (482, 1086), (468, 1082)), white, ink, 1.7pt, n: 8)
    blob(((336, 1082), (356, 1072), (392, 1070), (428, 1075), (444, 1088), (430, 1100), (390, 1103), (352, 1099), (334, 1092)), white, ink, 1.7pt, n: 10)
  }

  // ── 效应箭头 ──────────────────────────────────────────────────────────
  // 左侧间接效应：长黄色下行箭头（自鱼侧指向藻侧）
  sarrow(82, 277, 82, 880, col: rgb("#f7d47e"), th: 4.2pt, head: 34, hw: 21)
  // 中央：鱼 → 海胆、海胆 → 海藻（细杆 + 空心三角头）
  tri-head-arrow(402, 347, 460, col: rgb("#111111"), th: 2.6pt, head: 44, hw: 22, shaft-th: 2.2pt)
  tri-head-arrow(402, 665, 778, col: rgb("#111111"), th: 2.6pt, head: 44, hw: 22, shaft-th: 2.2pt)
  // 左上 / 右上：黑下箭头 + 白上箭头（直接效应的正负作用）
  sarrow(46, 107, 46, 182, col: rgb("#111111"), th: 5.5pt, head: 36, hw: 32)
  harrow(118, 182, 118, 107, col: rgb("#111111"), th: 3pt, sw: 9, head: 36, hw: 32)
  sarrow(686, 107, 686, 183, col: rgb("#111111"), th: 5.5pt, head: 36, hw: 32)
  harrow(759, 183, 759, 107, col: rgb("#111111"), th: 3pt, sw: 9, head: 36, hw: 32)
  // 右中：黑上箭头 + 白下箭头
  sarrow(690, 613, 690, 537, col: rgb("#111111"), th: 5.5pt, head: 36, hw: 32)
  harrow(763, 537, 763, 613, col: rgb("#111111"), th: 3pt, sw: 9, head: 36, hw: 32)
  // 左下 / 右下：黑下箭头 + 白上箭头
  sarrow(46, 991, 46, 1067, col: rgb("#111111"), th: 5.5pt, head: 36, hw: 32)
  harrow(118, 1067, 118, 991, col: rgb("#111111"), th: 3pt, sw: 9, head: 36, hw: 32)
  sarrow(686, 991, 686, 1067, col: rgb("#111111"), th: 5.5pt, head: 36, hw: 32)
  harrow(759, 1067, 759, 991, col: rgb("#111111"), th: 3pt, sw: 9, head: 36, hw: 32)
  // 右侧两条青绿下行箭头（DE 在每条箭头旁）
  {
    let teal = rgb("#4dc5bf")
    sline(722, 279, 722, 404, th: 4pt, col: teal)
    tri(((699, 406), (746, 406), (722, 445)), teal, th: 4pt, fill: white)
    sline(722, 732, 722, 857, th: 4pt, col: teal)
    tri(((699, 859), (746, 859), (722, 898)), teal, th: 4pt, fill: white)
  }
  T(807, 340, [直接], size: 13.5pt, weight: "bold", anchor: "east")
  T(807, 793, [直接], size: 13.5pt, weight: "bold", anchor: "east")
  // 左侧间接效应标签
  T(3, 585, [间接], size: 13.5pt, weight: "bold", anchor: "west")
})
