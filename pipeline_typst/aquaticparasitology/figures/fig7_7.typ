// ── 图 7.7 寄生生物介导的营养级相互作用（Parasite-mediated trophic interactions）──
// 时间轴 t 自左向右（底部红色长箭头）。上方两只虾：左为健康、右为被寄生（红色虚线斜杠）；
// 中央黑色 P 圆（白字）以空心三角箭头向下作用于群落。两条红色竖向虚线把时间划分为
// 不同阶段。紫色带（上层）内为海胆序列，土黄色带（下层）内为海藻序列：
//   左段：海胆 1 → 海胆 2 →（跨越红线）海胆 3 集群 → 单个海胆（DE，直接效应）；
//   下段：海藻 1 → 海藻 2 →（跨越红线）仅剩卵石基座 → 完整海藻（DMIE）。
// 原图 1250×1065，坐标沿用原图像素（左上原点）。
#set page(width: 14.6cm, height: 12.528cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1065
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -11.928cm), fill: white, stroke: none)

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
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: if sc == none { none } else { (paint: C(sc), thickness: th) }, ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let sline(x1, y1, x2, y2, th: 1pt, col: black) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let tri(pts, col, th: 1.8pt, fill: white) = draw.line(close: true, fill: fill, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)

  let ink = rgb("#141414")

  // ── 标题 ──────────────────────────────────────────────────────────────
  T(624, 24, [寄生虫介导的营养级相互作用], size: 13pt, weight: "bold")

  // ── 上下两条色带（上层淡紫、下层土黄）─────────────────────────────────
  draw.rect(P(0, 412), P(1250, 692), fill: rgb("#c5c9e4"), stroke: none)
  draw.rect(P(0, 692), P(1250, 968), fill: rgb("#fce8c3"), stroke: none)

  // ── 中央 P 圆与下方空心箭头 ───────────────────────────────────────────
  draw.circle(P(901, 157), radius: 90 * u, fill: rgb("#151515"), stroke: none)
  T(901, 159, [P], size: 32pt, fill: white, weight: "bold")
  sline(901, 247, 901, 288, th: 2.6pt, col: ink)
  tri(((886, 286), (916, 286), (901, 316)), ink, th: 2.6pt)

  // 两条红色竖向虚线（阶段分界）
  for dx in (538, 904) {
    let y0 = 330
    let yy = y0
    while yy < 950 {
      draw.line(P(dx, yy), P(dx, yy + 20), stroke: (paint: rgb("#e4665e"), thickness: 5.6pt))
      yy = yy + 34
    }
  }

  // ── 虾（棕色，奶油色弧纹；右侧一只加红色虚线斜杠表示被寄生）──────────
  let shrimp(ox: 0, slashed: false) = {
    // 尾扇（淡粉三角）
    blob(((28 + ox, 238), (112 + ox, 262), (40 + ox, 286)), rgb("#f8b3ab"), ink, 2.2pt, n: 3)
    curve(((42 + ox, 252), (66 + ox, 264), (86 + ox, 272)), th: 5 * u, col: rgb("#f6dca4"), n: 4)
    // 第 1–3 对步足（白色，黑描边；先粗黑线再白色细线）
    for leg in (((74, 190), (58, 214), (66, 236), (82, 242)), ((96, 198), (88, 222), (98, 240), (110, 240)), ((118, 204), (112, 226), (122, 238), (134, 240))) {
      curve(((leg.at(0).at(0) + ox, leg.at(0).at(1)), (leg.at(1).at(0) + ox, leg.at(1).at(1)), (leg.at(2).at(0) + ox, leg.at(2).at(1)), (leg.at(3).at(0) + ox, leg.at(3).at(1))), th: 11 * u, col: ink, n: 8)
      curve(((leg.at(0).at(0) + ox, leg.at(0).at(1)), (leg.at(1).at(0) + ox, leg.at(1).at(1)), (leg.at(2).at(0) + ox, leg.at(2).at(1)), (leg.at(3).at(0) + ox, leg.at(3).at(1))), th: 7 * u, col: rgb("#f6ecd8"), n: 8)
    }
    // 躯体（棕红，黑描边）
    let body = ((35, 175), (45, 156), (70, 146), (102, 143), (136, 149), (162, 164), (182, 182), (200, 204), (207, 224), (200, 234), (176, 240), (146, 242), (116, 234), (92, 218), (68, 202), (46, 198), (32, 190))
    blob(body.map(p => (p.at(0) + ox, p.at(1))), rgb("#96483a"), ink, 2.6pt, n: 10)
    // 奶油色弧纹（体节/色素纹）
    for st in (((42, 170), (52, 164), (66, 162)), ((78, 152), (86, 164), (88, 178)), ((112, 148), (116, 162), (114, 176)), ((146, 156), (152, 170), (150, 184))) {
      curve(((st.at(0).at(0) + ox, st.at(0).at(1)), (st.at(1).at(0) + ox, st.at(1).at(1)), (st.at(2).at(0) + ox, st.at(2).at(1))), th: 4.6 * u, col: rgb("#f2d48a"), n: 6)
    }
    // 口裂
    curve(((176 + ox, 222), (188 + ox, 226), (200 + ox, 234)), th: 2.4pt, col: ink, n: 5)
    // 眼（白眼球 + 黑瞳孔）
    draw.circle(P(148 + ox, 188), radius: 13 * u, fill: white, stroke: (paint: ink, thickness: 2.4pt))
    dott(150 + ox, 188, 6.5, ink)
    // 长触角（自头前伸向右，末端下卷）
    curve(((160 + ox, 150), (196 + ox, 150), (236 + ox, 160), (258 + ox, 184), (256 + ox, 210), (236 + ox, 224)), th: 2.6pt, col: ink, n: 12)
    // 被寄生：红色粗虚线斜杠
    if slashed {
      let x0 = 478; let y0 = 108; let x1 = 620; let y1 = 282
      for k in range(0, 6) {
        let t0 = k / 6; let t1 = t0 + 0.11
        draw.line(P(x0 + (x1 - x0) * t0, y0 + (y1 - y0) * t0), P(x0 + (x1 - x0) * t1, y0 + (y1 - y0) * t1), stroke: (paint: rgb("#e4665e"), thickness: 6pt))
      }
    }
  }
  shrimp(ox: 0, slashed: false)
  shrimp(ox: 385, slashed: true)

  // ── 海胆（紫色带刺半球，平底，右侧浅紫高光，表面 4 个"∨"纹）──────────
  let urchin(cx, by, s: 1) = {
    let rx = 52 * s; let ry = 66 * s
    let pts = ()
    let spikes = 8
    for k in range(0, spikes * 2 + 1) {
      let ang = 180deg - k * (180deg / (spikes * 2))
      let rr = if calc.rem(k, 2) == 1 { 1.0 } else { 0.80 }
      pts.push((cx + rx * rr * calc.cos(ang), by - ry * rr * calc.sin(ang)))
    }
    pts.push((cx + rx, by)); pts.push((cx - rx, by))
    draw.line(close: true, fill: rgb("#604b83"), stroke: (paint: ink, thickness: 2.8 * s * u), ..pts.map(p => P(p.at(0), p.at(1))))
    // 右侧浅紫高光弧带
    curve(((cx + 16 * s, by - 38 * s), (cx + 26 * s, by - 24 * s), (cx + 31 * s, by - 6 * s)), th: 7 * s * u, col: rgb("#8a7cc4"), n: 6)
    // 表面"∨"纹（4 处）
    for m in (((-20, -14), (-13, -26), (-7, -13)), ((-2, -10), (5, -22), (11, -9)), ((-26, -8), (-20, -18), (-15, -8)), ((10, -26), (16, -36), (21, -25))) {
      curve(((cx + m.at(0).at(0) * s, by + m.at(0).at(1) * s), (cx + m.at(1).at(0) * s, by + m.at(1).at(1) * s), (cx + m.at(2).at(0) * s, by + m.at(2).at(1) * s)), th: 2.2 * s * u, col: ink, n: 5)
    }
    // 平直基边
    sline(cx - rx, by, cx + rx, by, th: 2.8 * s * u, col: ink)
  }
  // 紫色带：海胆 1、海胆 2、集群（3 只）、右侧单只
  urchin(110, 648, s: 0.92)
  urchin(380, 648, s: 0.92)
  urchin(667, 512, s: 0.78)
  urchin(728, 528, s: 0.78)
  urchin(800, 506, s: 0.78)
  urchin(1150, 632, s: 0.95)

  // ── 海藻（青绿三叶 + 白条纹 + 白色卵石基座）──────────────────────────
  let weed(bx, by, s: 1, blades: true) = {
    let teal = rgb("#46c4bc")
    if blades {
      // 左叶
      blob(((bx - 44 * s, by - 118 * s), (bx - 58 * s, by - 96 * s), (bx - 64 * s, by - 72 * s), (bx - 54 * s, by - 48 * s), (bx - 58 * s, by - 28 * s), (bx - 50 * s, by - 12 * s), (bx - 28 * s, by - 12 * s), (bx - 26 * s, by - 32 * s), (bx - 36 * s, by - 52 * s), (bx - 34 * s, by - 76 * s), (bx - 32 * s, by - 98 * s)), teal, none, 0pt, n: 10)
      curve(((bx - 48 * s, by - 100 * s), (bx - 50 * s, by - 74 * s), (bx - 42 * s, by - 46 * s), (bx - 44 * s, by - 20 * s)), th: 7 * s * u, col: white, n: 10)
      draw.line(close: true, stroke: (paint: ink, thickness: 2.4 * s * u), ..cr(((bx - 44 * s, by - 118 * s), (bx - 58 * s, by - 96 * s), (bx - 64 * s, by - 72 * s), (bx - 54 * s, by - 48 * s), (bx - 58 * s, by - 28 * s), (bx - 50 * s, by - 12 * s), (bx - 28 * s, by - 12 * s), (bx - 26 * s, by - 32 * s), (bx - 36 * s, by - 52 * s), (bx - 34 * s, by - 76 * s), (bx - 32 * s, by - 98 * s)), n: 10))
      // 中叶（最高）
      blob(((bx + 6 * s, by - 150 * s), (bx - 10 * s, by - 128 * s), (bx - 16 * s, by - 102 * s), (bx - 6 * s, by - 78 * s), (bx - 12 * s, by - 54 * s), (bx - 22 * s, by - 34 * s), (bx - 16 * s, by - 12 * s), (bx + 20 * s, by - 12 * s), (bx + 26 * s, by - 34 * s), (bx + 34 * s, by - 58 * s), (bx + 26 * s, by - 82 * s), (bx + 30 * s, by - 106 * s), (bx + 20 * s, by - 128 * s)), teal, none, 0pt, n: 10)
      curve(((bx + 8 * s, by - 132 * s), (bx + 16 * s, by - 104 * s), (bx + 14 * s, by - 76 * s), (bx + 22 * s, by - 46 * s), (bx + 10 * s, by - 20 * s)), th: 7 * s * u, col: white, n: 10)
      draw.line(close: true, stroke: (paint: ink, thickness: 2.4 * s * u), ..cr(((bx + 6 * s, by - 150 * s), (bx - 10 * s, by - 128 * s), (bx - 16 * s, by - 102 * s), (bx - 6 * s, by - 78 * s), (bx - 12 * s, by - 54 * s), (bx - 22 * s, by - 34 * s), (bx - 16 * s, by - 12 * s), (bx + 20 * s, by - 12 * s), (bx + 26 * s, by - 34 * s), (bx + 34 * s, by - 58 * s), (bx + 26 * s, by - 82 * s), (bx + 30 * s, by - 106 * s), (bx + 20 * s, by - 128 * s)), n: 10))
      // 右叶
      blob(((bx + 52 * s, by - 108 * s), (bx + 38 * s, by - 90 * s), (bx + 30 * s, by - 68 * s), (bx + 34 * s, by - 46 * s), (bx + 30 * s, by - 28 * s), (bx + 36 * s, by - 12 * s), (bx + 58 * s, by - 12 * s), (bx + 62 * s, by - 30 * s), (bx + 56 * s, by - 52 * s), (bx + 60 * s, by - 74 * s), (bx + 54 * s, by - 92 * s)), teal, none, 0pt, n: 10)
      curve(((bx + 50 * s, by - 92 * s), (bx + 52 * s, by - 68 * s), (bx + 48 * s, by - 44 * s), (bx + 52 * s, by - 22 * s)), th: 6 * s * u, col: white, n: 10)
      draw.line(close: true, stroke: (paint: ink, thickness: 2.4 * s * u), ..cr(((bx + 52 * s, by - 108 * s), (bx + 38 * s, by - 90 * s), (bx + 30 * s, by - 68 * s), (bx + 34 * s, by - 46 * s), (bx + 30 * s, by - 28 * s), (bx + 36 * s, by - 12 * s), (bx + 58 * s, by - 12 * s), (bx + 62 * s, by - 30 * s), (bx + 56 * s, by - 52 * s), (bx + 60 * s, by - 74 * s), (bx + 54 * s, by - 92 * s)), n: 10))
    }
    // 白色卵石基座
    blob(((bx - 40 * s, by + 2 * s), (bx - 28 * s, by - 8 * s), (bx - 8 * s, by - 8 * s), (bx + 2 * s, by + 2 * s), (bx - 10 * s, by + 12 * s), (bx - 32 * s, by + 12 * s)), white, ink, 2.2pt, n: 8)
    blob(((bx + 2 * s, by - 2 * s), (bx + 18 * s, by - 12 * s), (bx + 42 * s, by - 8 * s), (bx + 50 * s, by + 4 * s), (bx + 36 * s, by + 12 * s), (bx + 12 * s, by + 10 * s)), white, ink, 2.2pt, n: 8)
    blob(((bx - 20 * s, by + 4 * s), (bx - 6 * s, by - 2 * s), (bx + 14 * s, by + 0 * s), (bx + 22 * s, by + 8 * s), (bx + 10 * s, by + 16 * s), (bx - 10 * s, by + 16 * s)), white, ink, 2.2pt, n: 8)
  }
  weed(95, 868, s: 0.92)
  weed(380, 868, s: 0.92)
  weed(1105, 868, s: 1.02)
  // 跨越红线后只剩卵石（无叶片）
  weed(790, 932, s: 0.9, blades: false)

  // ── 黑色作用箭头（细杆 + 白底空心三角头）─────────────────────────────
  // 海胆行：海胆 1 → 海胆 2
  sline(172, 620, 250, 620, th: 2.4pt, col: ink)
  tri(((250, 608), (250, 632), (270, 620)), ink, th: 2.4pt)
  // 海胆 2 → 集群（跨过左红线后向上折）
  sline(452, 620, 535, 620, th: 2.4pt, col: ink)
  sline(535, 620, 558, 574, th: 2.4pt, col: ink)
  tri(((566, 590), (548, 580), (576, 554)), ink, th: 2.4pt)
  // 集群 → 右侧单只（水平后向下折，DE）
  sline(664, 550, 900, 550, th: 2.4pt, col: ink)
  sline(900, 550, 930, 588, th: 2.4pt, col: ink)
  tri(((907, 581), (925, 567), (943, 602)), ink, th: 2.4pt)
  // 海藻行：海藻 1 → 海藻 2
  sline(172, 870, 250, 870, th: 2.4pt, col: ink)
  tri(((250, 858), (250, 882), (270, 870)), ink, th: 2.4pt)
  // 海藻 2 → 卵石（跨过左红线后向下折）
  sline(452, 870, 535, 870, th: 2.4pt, col: ink)
  sline(535, 870, 558, 852, th: 2.4pt, col: ink)
  tri(((566, 866), (548, 856), (576, 830)), ink, th: 2.4pt)
  // 卵石 → 右侧海藻（跨过右红线后向上折，DMIE）
  sline(661, 870, 900, 870, th: 2.4pt, col: ink)
  sline(900, 870, 932, 826, th: 2.4pt, col: ink)
  tri(((907, 851), (925, 837), (944, 811)), ink, th: 2.4pt)

  // ── 效应标签 DE / DMIE ────────────────────────────────────────────────
  T(1010, 482, [直接效应], size: 13pt, weight: "bold")
  T(1015, 965, [密度介导间接效应], size: 12.5pt, weight: "bold")

  // ── 时间轴 t（底部红色长箭头）─────────────────────────────────────────
  sline(8, 1036, 986, 1036, th: 5pt, col: rgb("#e4665e"))
  tri(((986, 1022), (986, 1050), (1016, 1036)), rgb("#e4665e"), th: 2pt, fill: rgb("#e4665e"))
  T(1100, 1036, [t], size: 20pt, weight: "bold", ang: 0deg)
})
