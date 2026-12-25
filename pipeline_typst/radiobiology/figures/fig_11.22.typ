// =====================================================================
// 图 11.22 —— LEVEL：潜在放射增敏剂（Potential Radiosensitizer）在
// 六个层面的作用：
// Reactive Oxygen Species、DNA damage response、Functional organization
// of genome (Chromatin organization)、Cellular response to signals、
// Tumor microenvironment、Tissue level effects。
// 每行：金边标签框 → 金色圆（示意插图）→ 右侧要点；最右紫色括弧
// 与竖排 "Potential Radiosensitizer" 胶囊。
// 原图：fig_11.22.png（1248×968 px）
// 纯 CeTZ：圆/标签/插图（细胞、DNA、染色体、微环境、组织）为简化示意图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 968
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.21pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.21pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#1a1a1a")
#let purple = rgb("#5a2a7a")
#let gold = rgb("#e0a020")
#let goldl = rgb("#f6d890")

#let fpg(..pts, fill: none, stroke: none, th: 1pt) = draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let L(x1, y1, x2, y2, fill: ink, th: 1pt, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: fill, thickness: th, dash: dash))
#let disc(cx, cy, r, fill: none, stroke: none, th: 1pt) = draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, th: 1pt) = {
  let pts = ()
  for i in range(30) {
    let a = i / 30 * 2 * calc.pi
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}
// 左侧金边标签框
#let lbox(x1, y1, x2, y2, s, size: 6.48pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: (paint: gold, thickness: 1.3pt))
  T((x1 + x2) / 2, (y1 + y2) / 2, s, size: size, weight: "bold")
}
// 行：左侧圆点 + 金色圆 + 右侧虚线半圆
#let rowbase(y, labelbox, bullets, draw_icon) = {
  // 标签框由调用处绘制；此处画圆点、连线、金色圆、虚线弧
  disc(372, y, 5.5, fill: rgb("#f0c060"), stroke: gold, th: 1.6pt)
  L(378, y, 448, y, fill: gold, th: 1.8pt)
  disc(510, y, 63, fill: white, stroke: gold, th: 2.2pt)
  // 右侧蓝色虚线半圆（向右开口）
  let prev = P(580 + 42 * calc.cos(-75deg), y - 42 * calc.sin(-75deg))
  for i in range(1, 31) {
    let a = (-75 + i * 5) * 1deg
    let pt = P(580 + 42 * calc.cos(a), y - 42 * calc.sin(a))
    draw.line(prev, pt, stroke: (paint: rgb("#3a5a9a"), thickness: 2pt, dash: (array: (3pt, 3pt), phase: 0pt)))
    prev = pt
  }
  draw_icon()
  // 右侧要点
  let y0 = y - (bullets.len() - 1) * 11
  for i in range(bullets.len()) {
    T(626, y0 + i * 22, [•], size: 5.85pt, anchor: "west")
    T(640, y0 + i * 22, bullets.at(i), size: 5.94pt, anchor: "west")
  }
}

// 小双螺旋
#let minihelix(x1, x2, y, amp: 6, fill: rgb("#5a6a9a")) = {
  let prev1 = P(x1, y)
  let prev2 = P(x1, y)
  for i in range(1, 41) {
    let t = i / 40
    let x = x1 + (x2 - x1) * t
    let yy = amp * calc.sin(t * 3.5 * 2 * calc.pi)
    draw.line(prev1, P(x, y + yy), stroke: (paint: fill, thickness: 2pt))
    draw.line(prev2, P(x, y - yy), stroke: (paint: rgb("#8a8a8a"), thickness: 1.6pt))
    prev1 = P(x, y + yy)
    prev2 = P(x, y - yy)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：LEVEL（旋转） =================
  draw.content(P(305, 22), text(size: 5.85pt, fill: purple, weight: "bold", rotate(-90deg, reflow: true)[层面]))
  L(292, 12, 320, 12, fill: purple, th: 1.2pt)

  // ================= 第 1 行：Reactive Oxygen Species =================
  lbox(105, 78, 350, 128, [活性氧])
  rowbase(113, none, ("自由基",), () => {
    // 紫色细胞 + ROS 爆发（紫色渐变 + 黄色小点）
    fpg(P(452, 95), P(470, 82), P(488, 95), P(484, 118), P(462, 124), fill: rgb("#b09ab8"))
    disc(462, 103, 8, fill: rgb("#8a6a9a"))
    disc(545, 110, 42, fill: rgb("#e0c8e8"))
    disc(540, 105, 30, fill: rgb("#c098d0"))
    for (dx, dy) in ((520, 100), (540, 82), (562, 100), (550, 122), (528, 124), (570, 118), (545, 108)) {
      disc(dx, dy, 5, fill: rgb("#f0c040"))
    }
    T(522, 80, [ROS], size: 5.4pt, fill: rgb("#8a2a2a"), weight: "bold")
    L(498, 95, 518, 86, fill: rgb("#8a2a2a"), th: 1pt)
  })

  // ================= 第 2 行：DNA damage response =================
  lbox(105, 220, 350, 270, [DNA 损伤应答])
  rowbase(255, none, ("识别最致命的损伤——双链断裂", "基因组不稳定与突变", "HR 与 NHEJ 修复介导的 DNA 损伤"), () => {
    // DNA 双螺旋 + 结合蛋白（灰色团块）
    minihelix(448, 575, 258, amp: 9, fill: rgb("#3a4a8a"))
    fpg(P(490, 250), P(520, 240), P(545, 252), P(548, 280), P(520, 292), P(492, 282), fill: rgb("#c8c8d0"), stroke: rgb("#9a9aa8"), th: 1pt)
    disc(520, 262, 10, fill: rgb("#a8a8b8"))
  })

  // ================= 第 3 行：Functional organization of genome =================
  draw.rect(P(3, 378), P(350, 440), fill: white, stroke: (paint: gold, thickness: 1.3pt))
  T(176, 398, [基因组的功能组织], size: 6.48pt, weight: "bold")
  T(176, 420, [（染色质组织）], size: 6.48pt, weight: "bold")
  rowbase(405, none, ("DNA 甲基化", "DNA-蛋白质交联", "组蛋白甲基化与乙酰化/去乙酰化"), () => {
    // 串珠（核小体）灰紫 + 紫色 X 染色体
    for i in range(0, 12) {
      let x = 452 + i * 8
      let y = 408 - i * 0 + 16 * calc.sin(i / 11 * 2 * calc.pi)
      disc(x, y, 4, fill: rgb("#d8d0e0"), stroke: rgb("#8a7a9a"), th: 0.8pt)
    }
    for i in range(0, 9) {
      disc(455 + i * 9, 400 - 14 * calc.sin(i / 8 * calc.pi), 4, fill: rgb("#e0d8e8"), stroke: rgb("#8a7a9a"), th: 0.8pt)
    }
    // X 染色体（紫色两条）
    L(520, 362, 536, 436, fill: rgb("#6a3a8a"), th: 5pt)
    L(538, 362, 522, 436, fill: rgb("#8a5aa8"), th: 5pt)
    L(540, 362, 552, 436, fill: rgb("#7a4a9a"), th: 4.5pt)
    disc(537, 400, 8, fill: rgb("#5a2a7a"))
  })

  // ================= 第 4 行：Cellular response to signals =================
  lbox(88, 527, 350, 577, [细胞对信号的应答])
  rowbase(555, none, ("细胞周期扰动（阻滞/再分布）", "MAPK 信号网络", "细胞存活的蛋白质调控因子"), () => {
    // 紫色星形细胞 + 蓝色不规则细胞
    for i in range(8) {
      let a = i * 45deg
      disc(478 + 24 * calc.cos(a), 560 + 24 * calc.sin(a), 10, fill: rgb("#b08ac0"))
    }
    disc(478, 560, 26, fill: rgb("#8a5a9a"))
    disc(478, 560, 14, fill: rgb("#5a3a6a"))
    for (dx, dy, r) in ((520, 545, 22), (548, 562, 20), (528, 583, 18), (558, 585, 14)) {
      disc(dx, dy, r, fill: rgb("#8ab0d0"))
    }
  })

  // ================= 第 5 行：Tumor microenvironment =================
  lbox(88, 690, 350, 740, [肿瘤微环境])
  rowbase(718, none, ("促肿瘤炎症", "血管与灌注受限/急性缺氧效应", "基质效应", "肿瘤/癌干细胞"), () => {
    // 多种颜色细胞簇 + 底部血管
    let cols = (rgb("#e0b070"), rgb("#d88a9a"), rgb("#8ab09a"), rgb("#a8a8c8"), rgb("#d8c060"), rgb("#b08ac0"))
    for (i, (dx, dy, r)) in ((452, 688, 10), (470, 680, 11), (488, 692, 10), (470, 705, 9), (500, 676, 9), (510, 690, 10), (490, 706, 9), (520, 700, 8), (535, 680, 9), (545, 695, 9), (452, 705, 8), (560, 682, 8)).enumerate() {
      disc(dx, dy, r, fill: cols.at(calc.rem(i, 6)))
    }
    // 细胞突起（星形）
    for (cx, cy) in ((480, 700), (528, 690), (552, 692)) {
      for i in range(6) {
        let a = i * 60deg
        L(cx, cy, cx + 16 * calc.cos(a), cy + 16 * calc.sin(a), fill: rgb("#c08a5a"), th: 1.6pt)
      }
    }
    // 底部血管（红蓝横线）
    L(448, 742, 575, 742, fill: rgb("#c05a5a"), th: 4pt)
    L(448, 748, 575, 748, fill: rgb("#5a7ab0"), th: 3pt)
    for x in range(460, 570, step: 22) {
      L(x, 736, x, 752, fill: rgb("#d88a8a"), th: 1.4pt)
    }
  })

  // ================= 第 6 行：Tissue level effects =================
  lbox(88, 855, 350, 905, [组织水平效应])
  rowbase(880, none, ("逃避免疫清除", "血管生成", "细胞再增殖"), () => {
    // 黄色细胞群 + 血管/神经分支
    for (i, (dx, dy, r)) in ((460, 880, 12), (478, 868, 11), (495, 882, 12), (478, 895, 10), (508, 868, 10), (515, 888, 11), (490, 905, 9), (530, 880, 10), (540, 896, 8), (464, 900, 9), (552, 872, 8)).enumerate() {
      disc(dx, dy, r, fill: rgb("#e8d8a8"), stroke: rgb("#c0a860"), th: 0.8pt)
      disc(dx, dy, r * 0.4, fill: rgb("#b08a8a"))
    }
    // 粉红分支（血管）
    for (pts) in (((470, 870), (468, 845), (455, 835)), ((470, 855), (485, 840), (480, 828)), ((540, 870), (545, 845), (560, 835)), ((545, 850), (532, 836), (538, 822))) {
      for i in range(pts.len() - 1) {
        L(pts.at(i).at(0), pts.at(i).at(1), pts.at(i + 1).at(0), pts.at(i + 1).at(1), fill: rgb("#d89ab0"), th: 3pt)
      }
    }
    for (cx, cy) in ((455, 835), (480, 828), (560, 835), (538, 822)) {
      for i in range(5) {
        let a = (i * 72) * 1deg
        L(cx, cy, cx + 9 * calc.cos(a), cy + 9 * calc.sin(a), fill: rgb("#d89ab0"), th: 1.6pt)
      }
    }
  })

  // ================= 右侧大括弧 + 竖排胶囊 =================
  let br = ((1112, 6), (1146, 16), (1146, 448), (1160, 462), (1146, 476), (1146, 940), (1112, 954))
  for i in range(br.len() - 1) {
    L(br.at(i).at(0), br.at(i).at(1), br.at(i + 1).at(0), br.at(i + 1).at(1), fill: purple, th: 2pt)
  }
  // 紫色竖排胶囊
  draw.rect(P(1192, 340), P(1238, 655), fill: purple, stroke: none, radius: 22 * u)
  draw.content(P(1215, 498), text(size: 6.11pt, fill: white, weight: "bold", rotate(-90deg, reflow: true)[潜在放射增敏剂]))
})
