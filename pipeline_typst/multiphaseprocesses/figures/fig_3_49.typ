// =====================================================================
// 图 3.49 —— 多相氢甲酰化反应机理：两套简化速率循环与催化循环
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_49.png（1053×1221 px）
//
// 画面分上下两部分：
//   (a) 上半部：以五元循环表示的速率网络，左右各一套循环并给出对应的
//       3×3 系数矩阵；中间用带灰色菱形的箭头标出"决速步 / 不可逆步"。
//   (b) 下半部：Rh 配合物催化循环（1 → 2 → 3n → 4n → 5n → 6n → 1），
//       包含 Rh 羰基二聚体 ⇄ TC ⇄ RS 的预平衡，以及各步速率常数 λ。
//
// 绘制约定：坐标直接沿用原图像素值（左上角为原点，y 向下），
// 由 P(x, y) 统一换算到画布（单位 cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 18
#let u = W / 1053
#set page(width: W * 1cm, height: 1221 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink   = rgb("#000000") // 主线条与文字黑色
#let c-gray  = rgb("#C8C8C8") // 决速步符号中的灰色菱形
#let c-green = rgb("#89C763") // 中间体缩写 nHYFO 的绿色

#let ln-stroke  = stroke(paint: c-ink, thickness: 0.9pt)
#let thick-stroke = stroke(paint: c-ink, thickness: 1.0pt)

// 有机配体骨架统一用 typed-smiles 绘制（SMILES → 骨架式）。
// 这里所有配合物的 Rh、羰基 O、端基 R 均以自定义标签写进 SMILES，
// 再借 CeTZ 锚点（name.atom-0 等）在对应原子旁补画 P∩P 螯合弧与 CO/H 配体。
#let mol-scale = 0.34
#let mol-font = 8.5pt
// 以 Rh 为锚点的双齿膦配体 P∩P 螯合示意（坐标单位为当前缩放后的“键长”）
#let pnp-anchor(rh) = {
  let pt(x, y) = (rel: (x, y), to: rh)
  draw.bezier(pt(-1.05, 0.85), pt(-1.05, -0.85), pt(-2.55, 0), stroke: ln-stroke)
  draw.line(pt(-1.6, 1.0), pt(-0.45, 0.3), stroke: ln-stroke)
  draw.line(pt(-1.6, -1.0), pt(-0.45, -0.3), stroke: ln-stroke)
  draw.content(pt(-1.95, 1.0), text(size: 8.5pt)[P], anchor: "center")
  draw.content(pt(-1.95, -1.0), text(size: 8.5pt)[P], anchor: "center")
}
// 相对锚点画配体键与标签
#let lig(rh, x0, y0, x1, y1, body, tx, ty, sz: 8.5pt) = {
  draw.line((rel: (x0, y0), to: rh), (rel: (x1, y1), to: rh), stroke: ln-stroke)
  draw.content((rel: (tx, ty), to: rh), text(size: sz)[#body], anchor: "center")
}
// 把未带金属的有机分子（炔/醛/烯烃等）按中心定位绘制
#let mol(origin, smi, s: mol-scale, font: mol-font, rot: 0deg, mirror: none, ab: none) = {
  draw.scale(s, origin: origin)
  smiles-cetz(smi, origin: origin, color: false, font-size: font, rotation: rot, mirror: mirror, abbreviate: ab)
  draw.scale(1 / s, origin: origin)
}

// ---------------------------------------------------------------------
// 基础绘图辅助函数
// ---------------------------------------------------------------------
#let ln(x1, y1, x2, y2, st: ln-stroke) = draw.line(P(x1, y1), P(x2, y2), stroke: st)

// 原子/基团文字（居中放置）
#let atom(x, y, body, size: 9.5pt, weight: "regular", fill: c-ink) = draw.content(
  P(x, y),
  text(size: size, weight: weight, fill: fill, body),
  anchor: "center",
)

// 箭头头部：tip 为箭尖，ctrl 为来向参考点（箭尖附近的曲线上一点）
#let head(tip, ctrl, size: 8.5, st: ln-stroke) = {
  let dx = tip.at(0) - ctrl.at(0)
  let dy = tip.at(1) - ctrl.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  // 箭翼后沿中心与法向
  let bx = tip.at(0) - ux * size
  let by = tip.at(1) - uy * size
  let px = -uy * size * 0.42
  let py = ux * size * 0.42
  draw.line(
    P(bx + px, by + py),
    P(tip.at(0), tip.at(1)),
    P(bx - px, by - py),
    stroke: st,
  )
}

// 直线箭头：p0 → p3
#let sarr(p0, p3, st: ln-stroke, size: 8.5) = {
  draw.line(P(p0.at(0), p0.at(1)), P(p3.at(0), p3.at(1)), stroke: st)
  head(p3, p0, size: size, st: st)
}

// 二次贝塞尔曲线箭头：p0 起点、c 控制点、p3 终点
#let barr(p0, c, p3, st: ln-stroke, size: 8.5) = {
  draw.bezier(
    P(p0.at(0), p0.at(1)),
    P(p3.at(0), p3.at(1)),
    P(c.at(0), c.at(1)),
    stroke: st,
  )
  head(p3, c, size: size, st: st)
}

// 圆角小方框（用于 H₂、CO、P∩P、2 CO 等试剂/配体标记）
#let rbox(x, y, w, h, body, size: 8.5pt) = {
  draw.rect(
    P(x, y),
    P(x + w, y + h),
    radius: 5 * u,
    stroke: ln-stroke,
    fill: white,
  )
  atom(x + w / 2, y + h / 2, body, size: size, weight: "bold")
}

// 双齿膦配体 P∩P：位于 Rh 左侧的弧形螯合环 + 两个 P 原子
#let pnp(cx, cy) = {
  // 左侧弧线（连接上下两个 P）
  draw.bezier(
    P(cx - 13, cy - 11),
    P(cx - 13, cy + 11),
    P(cx - 31, cy),
    stroke: ln-stroke,
  )
  // 两个 P 原子与中心 Rh 的配位键
  ln(cx - 19, cy - 13, cx - 6, cy - 4)
  ln(cx - 19, cy + 13, cx - 6, cy + 4)
  atom(cx - 22, cy - 13, [P], size: 8.5pt)
  atom(cx - 22, cy + 13, [P], size: 8.5pt)
}

// 配合物骨架：P∩P 螯合配体 + 中央 Rh
#let rh-core(cx, cy) = {
  pnp(cx, cy)
  atom(cx, cy, [Rh], size: 9.5pt)
}

// 竖排羰基配体：在 Rh 正上方/正下方通过竖键连接 CO 或 H
#let up-ligand(cx, cy, label, dy: 20) = {
  ln(cx, cy - 8, cx, cy - dy + 6)
  atom(cx, cy - dy, label, size: 8.5pt)
}
#let down-ligand(cx, cy, label, dy: 20) = {
  ln(cx, cy + 8, cx, cy + dy - 6)
  atom(cx, cy + dy, label, size: 8.5pt)
}
// 右侧配体（水平键）
#let right-ligand(cx, cy, label, dx: 30) = {
  ln(cx + 10, cy, cx + dx - 8, cy)
  atom(cx + dx, cy, label, size: 8.5pt)
}

// ---------------------------------------------------------------------
// 3×3 系数矩阵（带方括号）
//   单元格内直接放数学公式；列中心间距由 colw 决定
// ---------------------------------------------------------------------
#let matrix3(x, y, rows, colw: (50, 62, 62), rowh: 17) = {
  let total-w = colw.at(0) + colw.at(1) + colw.at(2)
  // 左、右方括号：竖线 + 上下短横
  for (bx, dir) in ((x, 1), (x + total-w + 10, -1)) {
    ln(bx, y - 5, bx, y + 3 * rowh + 1)
    ln(bx, y - 5, bx + dir * 6, y - 5)
    ln(bx, y + 3 * rowh + 1, bx + dir * 6, y + 3 * rowh + 1)
  }
  // 逐行放置元素
  for r in range(3) {
    let cx = x + 8 + colw.at(0) / 2
    for c in range(3) {
      let w = colw.at(c)
      draw.content(
        P(cx, y + r * rowh + 8),
        text(size: 8pt, rows.at(r).at(c)),
        anchor: "center",
      )
      cx += w / 2 + (if c < 2 { colw.at(c + 1) } else { 0 }) / 2
    }
  }
}

// ---------------------------------------------------------------------
// 循环示意图中的五元环节点位置与弧线（复用给 (a) 的上下两套循环）
// ---------------------------------------------------------------------
// 节点标签：P、X₀、C、A₁、B₂
#let node-p(x, y) = atom(x, y - 16, text(size: 11pt, weight: "bold", [P]))
#let node-x(x, y) = {
  atom(x, y - 16, text(size: 11pt, weight: "bold", [X]))
  atom(x + 11, y - 9, [0], size: 8pt)
}
#let node-c(x, y) = atom(x, y - 16, text(size: 11pt, weight: "bold", [C]))
#let node-a(x, y) = {
  atom(x, y + 14, text(size: 11pt, weight: "bold", [A]))
  atom(x + 11, y + 22, [1], size: 8pt)
}
#let node-b(x, y) = {
  atom(x, y + 14, text(size: 11pt, weight: "bold", [B]))
  atom(x + 11, y + 22, [2], size: 8pt)
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1053, 1221), fill: white, stroke: none)

  // ===================================================================
  // (a) 上半部：简化速率循环
  // ===================================================================
  // 左上角子图编号 (a)（原图圆形标记被左边缘略微裁切）
  draw.circle(P(17, 45), radius: 15 * u, stroke: thick-stroke)
  atom(17, 46, text(size: 12pt, style: "italic", weight: "bold", [a]))

  // ---------------- 第一套循环（左，含 X₀/C/A₁/B₂/P，完整循环） ----------------
  node-p(63, 198)
  node-x(157, 196)
  node-c(248, 194)
  node-a(248, 284)
  node-b(80, 316)

  // P → X₀
  barr((72, 191), (108, 166), (145, 187))
  // X₀ → C
  barr((169, 188), (205, 164), (236, 186))
  // C ⇄ A₁：内弧 λ10（C→A₁）、外弧 λ01（A₁→C）
  barr((237, 200), (226, 246), (246, 281))
  barr((258, 279), (288, 240), (260, 201))
  atom(217, 235, $lambda_(10)$)
  atom(279, 245, $lambda_(01)$)
  // A₁ ⇄ B₂：内弧 λ21（A₁→B₂）、外弧 λ12（B₂→A₁）
  barr((235, 299), (160, 405), (93, 325))
  barr((88, 335), (168, 425), (230, 306))
  atom(160, 338, $lambda_(21)$)
  atom(150, 383, $lambda_(12)$)
  // B₂ ⇄ P：左外侧弧 λ20（B₂→P）、内侧弧 λ02（P→B₂）
  barr((74, 320), (34, 255), (56, 191))
  barr((70, 206), (56, 265), (86, 318))
  atom(40, 277, $lambda_(20)$)
  atom(93, 262, $lambda_(02)$)

  // ---------------- 第一套循环对应的系数矩阵（左下） ----------------
  draw.content(P(58, 466), text(size: 10pt, $C =$), anchor: "center")
  matrix3(
    78,
    441,
    (
      ($lambda_(12) lambda_(20)$, $lambda_(10) lambda_(20)$, $lambda_(10) lambda_(21)$),
      ($lambda_(20) lambda_(01)$, $lambda_(21) lambda_(01)$, $lambda_(21) lambda_(02)$),
      ($lambda_(01) lambda_(12)$, $lambda_(02) lambda_(12)$, $lambda_(02) lambda_(10)$),
    ),
  )

  // ---------------- 第二套循环（右上，完整循环 + 决速步菱形） ----------------
  node-p(575, 46)
  node-x(673, 44)
  node-c(778, 46)
  node-a(782, 138)
  node-b(595, 178)

  // P → X₀
  barr((584, 39), (622, 14), (661, 35))
  // X₀ → C
  barr((685, 36), (725, 14), (766, 38))
  // C ⇄ A₁
  barr((767, 52), (756, 98), (780, 135))
  barr((792, 133), (818, 92), (790, 53))
  atom(735, 110, $lambda_(10)$)
  atom(808, 115, $lambda_(01)$)
  // A₁ ⇄ B₂
  barr((769, 153), (688, 290), (608, 187))
  barr((603, 197), (680, 301), (764, 160))
  atom(690, 215, $lambda_(21)$)
  atom(690, 252, $lambda_(12)$)
  // B₂ ⇄ P
  barr((589, 168), (546, 103), (568, 39))
  barr((582, 54), (568, 113), (601, 166))
  atom(592, 98, $lambda_(02)$)
  // 决速步菱形（位于 B₂→P 弧左侧，旁注 λ20）
  let dm = 537
  let dmy = 143
  draw.line(
    P(dm, dmy - 15),
    P(dm + 15, dmy),
    P(dm, dmy + 15),
    P(dm - 15, dmy),
    close: true,
    fill: c-gray,
    stroke: stroke(paint: rgb("#999999"), thickness: 0.8pt),
  )
  ln(dm - 8, dmy - 8, dm + 8, dmy + 8, st: stroke(paint: rgb("#777777"), thickness: 1.4pt))
  ln(dm - 8, dmy + 8, dm + 8, dmy - 8, st: stroke(paint: rgb("#777777"), thickness: 1.4pt))
  atom(521, 168, $lambda_(20)$)

  // ---------------- 右上循环对应的系数矩阵 ----------------
  draw.content(P(840, 128), text(size: 10pt, $C =$), anchor: "center")
  matrix3(
    861,
    104,
    (
      ([0], [0], $lambda_(10) lambda_(21)$),
      ([0], $lambda_(21) lambda_(01)$, $lambda_(21) lambda_(02)$),
      ($lambda_(01) lambda_(12)$, $lambda_(02) lambda_(12)$, $lambda_(02) lambda_(10)$),
    ),
  )

  // ---------------- 第三套循环（右下，不可逆步：无 λ12、λ02） ----------------
  node-p(590, 321)
  node-x(680, 308)
  node-c(785, 316)
  node-a(795, 406)
  node-b(590, 411)

  // P → X₀
  barr((598, 317), (628, 260), (670, 304))
  // X₀ → C
  barr((690, 303), (725, 268), (773, 311))
  // C ⇄ A₁
  barr((790, 322), (767, 360), (792, 396))
  barr((803, 398), (822, 360), (797, 325))
  atom(735, 352, $lambda_(10)$)
  atom(812, 330, $lambda_(01)$)
  // A₁ → B₂（仅单向 λ21）
  barr((799, 412), (706, 476), (606, 403))
  atom(688, 452, $lambda_(21)$)
  // B₂ → P（左外侧弧 λ20）
  barr((586, 401), (548, 370), (592, 333))
  atom(538, 368, $lambda_(20)$)

  // ---------------- 中间说明：决速步与不可逆步 ----------------
  // 决速步说明（整体逆时针倾斜约 13°，与箭头方向一致）
  draw.content(
    P(392, 148),
    text(size: 10pt, rotate(-13deg, reflow: true, [Rate determining step])),
    anchor: "center",
  )
  sarr((332, 180), (515, 157))
  draw.content(P(392, 194), text(size: 9pt, rotate(-13deg, reflow: true, $lambda_(20) << lambda_(i j)$)), anchor: "center")
  draw.content(P(415, 214), text(size: 9pt, rotate(-13deg, reflow: true, $lambda_(20) approx 0$)), anchor: "center")

  // 不可逆步说明
  draw.content(
    P(432, 302),
    text(size: 10pt, rotate(-13deg, reflow: true, [Irreversible step])),
    anchor: "center",
  )
  sarr((330, 282), (522, 350))
  draw.content(P(430, 338), text(size: 9pt, rotate(-13deg, reflow: true, $lambda_(02) = 0$)), anchor: "center")

  // ---------------- 右下循环对应的系数矩阵 ----------------
  draw.content(P(840, 365), text(size: 10pt, $C =$), anchor: "center")
  matrix3(
    861,
    341,
    (
      ($lambda_(12) lambda_(20)$, $lambda_(10) lambda_(20)$, $lambda_(10) lambda_(21)$),
      ($lambda_(20) lambda_(01)$, $lambda_(21) lambda_(01)$, [0]),
      ($lambda_(01) lambda_(12)$, [0], [0]),
    ),
  )

  // ===================================================================
  // (b) 下半部：Rh 催化循环
  // ===================================================================
  // 子图编号 (b)
  draw.circle(P(17, 583), radius: 15 * u, stroke: thick-stroke)
  atom(17, 584, text(size: 12pt, style: "italic", weight: "bold", [b]))

  // ---------------- 预平衡 1：Rh 羰基二聚体 ⇄ TC ⇄ RS ----------------
  // Rh₂(CO)₈ 二聚体（左）：两个 Rh 以金属键相连，上下各有一个桥羰基
  atom(128, 628, [Rh], size: 9.5pt)
  atom(163, 628, [Rh], size: 9.5pt)
  ln(138, 628, 153, 628)
  // 左右端羰基
  atom(82, 628, [OC], size: 8.5pt)
  ln(96, 628, 117, 628)
  atom(208, 628, [CO], size: 8.5pt)
  ln(174, 628, 195, 628)
  // 上/下端子羰基
  atom(102, 602, [OC], size: 8.5pt)
  ln(111, 607, 118, 617)
  atom(186, 602, [CO], size: 8.5pt)
  ln(177, 607, 170, 617)
  atom(102, 654, [OC], size: 8.5pt)
  ln(111, 649, 118, 639)
  atom(186, 654, [CO], size: 8.5pt)
  ln(177, 649, 170, 639)
  // 上下桥羰基
  atom(145, 583, [O], size: 8.5pt)
  ln(145, 592, 145, 600)
  atom(145, 607, [C], size: 8.5pt)
  ln(138, 611, 129, 620)
  ln(152, 611, 162, 620)
  atom(145, 659, [C], size: 8.5pt)
  ln(138, 651, 129, 636)
  ln(152, 651, 162, 636)
  atom(145, 671, [O], size: 8.5pt)
  ln(145, 667, 145, 651)

  // 二聚体 ⇄ TC：双箭头 + H₂ 加入
  sarr((232, 620), (274, 620))
  sarr((274, 638), (232, 638))
  rbox(207, 580, 34, 21, [H#sub[2]])
  barr((222, 601), (232, 620), (243, 618), size: 7.5)

  // TC 配合物：Rh(H)(CO)₂(CO)（带一个酰基/羰基）
  atom(330, 561, text(size: 10pt, weight: "bold", [TC]))
  atom(282, 604, [OC], size: 8.5pt)
  ln(293, 604, 299, 604)
  atom(306, 604, [C], size: 8.5pt)
  ln(313, 604, 320, 604)
  atom(331, 604, [Rh], size: 9.5pt)
  ln(341, 604, 358, 604)
  atom(370, 604, [CO], size: 8.5pt)
  ln(330, 596, 330, 590)
  atom(330, 584, [H], size: 8.5pt)
  ln(330, 613, 330, 633)
  atom(330, 642, [CO], size: 8.5pt)

  // P∩P 配体加入（圆角框 + 两条弯箭头），同时放出 2 CO
  rbox(386, 567, 44, 24, [P∩P])
  barr((395, 591), (372, 600), (352, 598), size: 7.5)
  barr((412, 591), (440, 625), (455, 655), size: 7.5)
  rbox(424, 652, 44, 25, [2 CO])

  // TC ⇄ RS：双箭头
  sarr((422, 615), (470, 615))
  sarr((470, 632), (422, 632))

  // RS 配合物：(P∩P)Rh(H)(CO)₂
  atom(548, 565, text(size: 10pt, weight: "bold", [RS]))
  rh-core(520, 620)
  ln(520, 612, 520, 606)
  atom(520, 599, [H], size: 8.5pt)
  right-ligand(520, 620, [CO], dx: 44)
  down-ligand(520, 620, [CO])

  // RS ⇄ 1：两条竖直相反方向的弯箭头（可逆 CO 配位/解离）
  barr((508, 676), (498, 728), (508, 782), size: 7.5)
  barr((522, 782), (532, 728), (522, 676), size: 7.5)
  // 支路：放出 CO（圆角框）
  rbox(548, 698, 38, 24, [CO])
  barr((528, 740), (538, 722), (548, 714), size: 7)

  // ---------------- 主催化循环的各个中间体 ----------------

  // 中间体 1：(P∩P)Rh(H)(CO)（配位不饱和）
  rh-core(500, 812)
  ln(500, 804, 500, 796)
  atom(500, 789, [H], size: 8.5pt)
  down-ligand(500, 812, [CO])
  atom(483, 848, text(size: 9pt, weight: "bold", [1]))

  // 中间体 6n：酰基-Rh 配合物，Rh 右侧带两个 H
  // SMILES {Rh}C(=O)CC{R} = Rh–C(=O)–CH₂–CH₂–R（n-酰基）
  {
    let o = P(338, 900)
    draw.scale(mol-scale, origin: o)
    smiles-cetz("{Rh}C(=O)CC{R}", name: "m6n", origin: o, color: false, font-size: mol-font, rotation: 40deg)
    let rh = "m6n.atom-0"
    pnp-anchor(rh)
    lig(rh, 0.5, 0.25, 1.3, 0.35, [H], 1.75, 0.45)
    lig(rh, 0.5, -0.3, 1.3, -0.45, [H], 1.75, -0.55)
    lig(rh, 0, -0.4, 0, -0.75, [CO], 0, -1.15)
    draw.scale(1 / mol-scale, origin: o)
  }
  atom(262, 955, text(size: 9pt, weight: "bold", [6n]))

  // 中间体 2：烷基-烯烃 π 配合物（Rh 与双键之间以虚线配位）
  rh-core(655, 890)
  ln(655, 882, 655, 874)
  atom(655, 867, [H], size: 8.5pt)
  down-ligand(655, 890, [CO])
  // 配位烯烃：CH₂=CH–R（SMILES C=C{R}）
  mol(P(700, 888), "C=C{R}", s: 0.32, rot: 70deg)
  ln(655, 890, 681, 888, st: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))
  atom(608, 918, text(size: 9pt, weight: "bold", [2]))

  // 中间体 3n：直链烷基-Rh 配合物
  // SMILES {Rh}CC{R} = Rh–CH₂–CH₂–R
  {
    let o = P(742, 1020)
    draw.scale(mol-scale, origin: o)
    smiles-cetz("{Rh}CC{R}", name: "m3n", origin: o, color: false, font-size: mol-font)
    let rh = "m3n.atom-0"
    pnp-anchor(rh)
    lig(rh, 0, -0.4, 0, -0.75, [CO], 0, -1.15)
    draw.scale(1 / mol-scale, origin: o)
  }
  atom(752, 1064, text(size: 9pt, weight: "bold", [3n]))

  // 中间体 4n：(P∩P)Rh(CO)₂(R)（烷基 + 两个 CO）
  // SMILES {Rh}CC{R} = Rh–CH₂–CH₂–R
  {
    let o = P(562, 1142)
    draw.scale(mol-scale, origin: o)
    smiles-cetz("{Rh}CC{R}", name: "m4n", origin: o, color: false, font-size: mol-font)
    let rh = "m4n.atom-0"
    pnp-anchor(rh)
    lig(rh, 0, -0.4, 0, -0.75, [CO], 0, -1.15)
    lig(rh, 0.5, 0, 1.4, 0, [CO], 1.85, 0)
    draw.scale(1 / mol-scale, origin: o)
  }
  atom(510, 1190, text(size: 9pt, weight: "bold", [4n]))

  // 中间体 5n：酰基-Rh 配合物（链较长的醛/酰基）
  // SMILES {Rh}C(=O)CC{R} = Rh–C(=O)–CH₂–CH₂–R
  {
    let o = P(430, 1092)
    draw.scale(mol-scale, origin: o)
    smiles-cetz("{Rh}C(=O)CC{R}", name: "m5n", origin: o, color: false, font-size: mol-font, rotation: 40deg)
    let rh = "m5n.atom-0"
    pnp-anchor(rh)
    lig(rh, 0, -0.4, 0, -0.75, [CO], 0, -1.15)
    draw.scale(1 / mol-scale, origin: o)
  }
  atom(378, 1158, text(size: 9pt, weight: "bold", [5n]))

  // 中间体 5nCO：与 5n 相同的酰基配合物（额外带一个 CO 配体，写作 Rh–CO）
  // SMILES {Rh}C(=O)CC{R} = Rh–C(=O)–CH₂–CH₂–R
  {
    let o = P(234, 1092)
    draw.scale(mol-scale, origin: o)
    smiles-cetz("{Rh}C(=O)CC{R}", name: "m5nco", origin: o, color: false, font-size: mol-font, rotation: 40deg)
    let rh = "m5nco.atom-0"
    pnp-anchor(rh)
    lig(rh, 0, -0.4, 0, -0.75, [CO], 0, -1.15)
    lig(rh, 0.5, 0, 1.4, 0, [CO], 1.85, 0)
    draw.scale(1 / mol-scale, origin: o)
  }
  atom(172, 1162, text(size: 9pt, weight: "bold", [5nCO]))

  // ---------------- 循环中的反应箭头与速率常数 ----------------
  // 1 ⇄ 6n：左侧两条大弧
  barr((470, 800), (372, 800), (356, 900), size: 8)
  barr((362, 910), (410, 878), (490, 838), size: 8)
  atom(420, 816, $lambda_("6n1")$)
  atom(442, 864, $lambda_("16n")$)

  // 1 ⇄ 2：上方一条、下方一条（加成/β-消除）
  barr((525, 804), (592, 790), (640, 872), size: 8)
  barr((636, 892), (556, 872), (512, 826), size: 8)
  atom(632, 812, $lambda_(12)$)
  atom(606, 858, $lambda_(21)$)

  // 2 ⇄ 3n：两条竖直弧（CO 插入/脱羰）
  barr((684, 914), (688, 965), (704, 998), size: 8)
  barr((718, 1000), (718, 960), (692, 918), size: 8)
  atom(683, 972, $lambda_("3n2")$)
  atom(752, 972, $lambda_("23n")$)

  // 3n ⇄ 4n：向左鼓出的两条大弧；CO 配体加入/脱除
  barr((733, 1046), (652, 1078), (702, 1112), size: 8)
  barr((726, 1122), (672, 1112), (745, 1046), size: 8)
  atom(603, 1068, $lambda_("4n3n")$)
  atom(682, 1098, $lambda_("3n4n")$)
  rbox(652, 1108, 36, 24, [CO])

  // 5n ⇄ 4n：底部两条弯弧
  barr((452, 1128), (482, 1130), (512, 1134), size: 8)
  barr((512, 1160), (478, 1150), (452, 1146), size: 8)
  atom(452, 1118, $lambda_("5n4n")$)
  atom(448, 1168, $lambda_("4n5n")$)

  // 5nCO ⇄ 5n：水平双向箭 + CO 释放/配位
  sarr((276, 1119), (350, 1119), size: 8)
  sarr((350, 1137), (276, 1137), size: 8)
  rbox(314, 1148, 36, 24, [CO])
  barr((332, 1148), (326, 1140), (322, 1138), size: 7)

  // 6n ⇄ 5n：右侧大弧（H₂ 氧化加成/还原消除）
  barr((330, 952), (392, 1000), (392, 1078), size: 8)
  barr((408, 1080), (350, 1040), (330, 960), size: 8)
  atom(395, 1035, $lambda_("6n5n")$)
  atom(318, 1058, $lambda_("5n6n")$)
  rbox(306, 1004, 32, 22, [H#sub[2]])
  barr((336, 1015), (360, 1030), (382, 1040), size: 7)

  // ---------------- 循环中心：活性物种名称 nHYFO（绿色粗体） ----------------
  draw.content(
    P(548, 982),
    text(size: 12pt, weight: "bold", fill: c-green, [nHYFO]),
    anchor: "center",
  )

  // ---------------- 两条底物/配体框：正醛与 1-烯烃 ----------------
  // 正醛圆角框（原文拼写 n-aldeyhde，按原图保留）
  draw.rect(P(275, 752), P(388, 846), radius: 7 * u, stroke: ln-stroke, fill: white)
  // O=CH–CH₂–CH₂–R（SMILES {R}CCC=O，镜像使 CHO 在左、R 在右）
  mol(P(337, 790), "{R}CCC=O", s: 0.28, mirror: "horizontal", rot: 30deg)
  draw.content(P(331, 828), text(size: 9pt, [n-aldeyhde]), anchor: "center")

  // 1-烯烃圆角框
  draw.rect(P(650, 752), P(742, 820), radius: 7 * u, stroke: ln-stroke, fill: white)
  // CH₂=CH–R（SMILES C=C{R}）
  mol(P(694, 787), "C=C{R}", s: 0.31)
  draw.content(P(696, 804), text(size: 9pt, [1-alkene]), anchor: "center")

})
