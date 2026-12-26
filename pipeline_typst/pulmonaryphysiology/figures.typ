// CeTZ 重绘示意图与中文标注
#import "@preview/cetz:0.5.0": canvas, draw
#import draw: *
#import "template.typ": *

#let ink = rgb("#222222")
#let blue = rgb("#2f5597")
#let red = rgb("#a83a2c")
#let green = rgb("#2e7d32")
#let orange = rgb("#b36a00")
#let gray = luma(120)
#let light = luma(240)
#let alveo = rgb("#e9e4df")
#let wallc = rgb("#8f4b3f")
#let deoxy = rgb("#7b4a6b")
#let oxy = rgb("#b23a2e")

#let t(x, y, body, size: 9pt, fill: ink, anchor: "center", weight: "regular") = content(
  (x, y),
  anchor: anchor,
  text(size: size, fill: fill, weight: weight, body),
)

#let arr(a, b, col: ink, thick: 0.9pt, sym: ">") = line(
  a, b,
  stroke: (paint: col, thickness: thick),
  mark: (end: (symbol: sym, fill: col)),
)

#let boxr(x0, y0, x1, y1, body, fill: light, stroke: ink, size: 8.8pt, radius: 2pt, anchor: "center", tx: none, ty: none) = {
  rect((x0, y0), (x1, y1), fill: fill, stroke: 0.8pt + stroke, radius: radius)
  let px = if tx == none { (x0 + x1) / 2 } else { tx }
  let py = if ty == none { (y0 + y1) / 2 } else { ty }
  content((px, py), anchor: anchor, box(width: (x1 - x0) * 1cm - 0.2cm, text(size: size, fill: ink, align(center, body))))
}

#let polyline(pts, col: ink, thick: 1.1pt) = line(..pts, stroke: (paint: col, thickness: thick))

#let circle-pts(cx, cy, r, a0, a1, n: 36) = range(n + 1).map(i => {
  let a = (a0 + (a1 - a0) * i / n) * calc.pi / 180
  (cx + r * calc.cos(a), cy + r * calc.sin(a))
})

// 通用肺泡 + 毛细血管示意图
#let alveolus-cap(cx: 5.0, cy: 2.8, r: 1.55, duct: true, duct-label: none,
                  cap: "normal", inside: none, left: none, right: none,
                  cap-col: wallc, top-label: none, arrows-in: false, arrows-out: false,
                  block: false, scale: 1.0) = {
  // 导管
  if duct {
    rect((cx - 0.42, cy + r - 0.05), (cx + 0.42, cy + r + 1.55), fill: luma(228), stroke: 0.8pt + luma(150))
    if duct-label != none {
      content((cx + 0.05, cy + r + 1.25), anchor: "west", text(size: 8.4pt, fill: ink, duct-label))
    }
    if block {
      line((cx - 0.44, cy + r + 0.85), (cx + 0.44, cy + r + 0.85), stroke: 3pt + red)
    }
  }
  // 毛细血管半环
  if cap == "normal" or cap == "blocked" {
    let pts = circle-pts(cx, cy, r + 0.48, 155, -155, n: 40)
    line(..pts, stroke: (paint: cap-col, thickness: 12pt, cap: "round"))
    if cap == "blocked" {
      // 血流阻断标记
      line((cx + r + 0.45, cy + 0.55), (cx + r + 0.52, cy - 0.55), stroke: 4pt + red)
      t(cx + r + 0.95, cy + 0.9, [血流阻断], size: 8pt, fill: red, anchor: "west")
    }
  }
  // 肺泡
  circle((cx, cy), radius: r, fill: alveo, stroke: 1.2pt + wallc)
  if inside != none {
    content((cx, cy), anchor: "center", text(size: 9.2pt, fill: ink, align(center, inside)))
  }
  if left != none {
    content((cx - r - 1.7, cy - 0.85), anchor: "center", text(size: 8.6pt, fill: ink, align(center, left)))
    arr((cx - r - 1.4, cy + 0.35), (cx - r - 0.35, cy + 0.35), col: blue, thick: 1pt)
  }
  if right != none {
    content((cx + r + 1.8, cy - 0.85), anchor: "center", text(size: 8.6pt, fill: ink, align(center, right)))
    arr((cx + r + 0.45, cy + 0.3), (cx + r + 1.4, cy + 0.3), col: oxy, thick: 1pt)
  }
  if top-label != none {
    content((cx, cy + r + 1.95), anchor: "center", text(size: 8.6pt, fill: ink, top-label))
  }
  if arrows-in {
    for a in (30, 90, 150, 210, 270, 330) {
      let ang = a * calc.pi / 180
      let p1 = (cx + (r + 0.38) * calc.cos(ang), cy + (r + 0.38) * calc.sin(ang))
      let p2 = (cx + (r + 0.06) * calc.cos(ang), cy + (r + 0.06) * calc.sin(ang))
      arr(p1, p2, col: red, thick: 0.9pt)
    }
  }
  if arrows-out {
    for a in (0, 45, 90, 135, 180, 225, 270, 315) {
      let ang = a * calc.pi / 180
      let p1 = (cx + (r + 0.05) * calc.cos(ang), cy + (r + 0.05) * calc.sin(ang))
      let p2 = (cx + (r + 0.38) * calc.cos(ang), cy + (r + 0.38) * calc.sin(ang))
      arr(p1, p2, col: blue, thick: 0.9pt)
    }
  }
}

// ============================================================
// 图 1.1 气体交换的组成
// ============================================================
#let fig-1-1() = canvas({
  import draw: *
  boxr(0.2, 0.7, 4.6, 6.3, [], fill: rgb("#eef4f6"), stroke: accent)
  t(2.4, 5.8, [肺], size: 11pt, fill: accent, weight: "bold")
  t(2.4, 4.55, [神经化学调控\ 呼吸中枢 · 中枢与外周化学感受器], size: 8.2pt)
  t(2.4, 3.05, [呼吸力学\ 呼吸肌 · 肺弹性 · 气道阻力\ 肺泡表面张力], size: 8.2pt)
  line((0.65, 2.25), (4.15, 2.25), stroke: 0.5pt + luma(180))
  t(2.4, 1.75, [通气], size: 9pt, fill: blue, weight: "bold")
  boxr(5.45, 2.15, 8.95, 5.35, [], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"))
  t(7.2, 4.8, [扩散], size: 11pt, fill: rgb("#7a4a1b"), weight: "bold")
  t(7.2, 3.75, [巨大表面积 · 薄层细胞膜\ 液体衬里], size: 8.4pt)
  t(7.2, 2.65, [通气 · 扩散 · 灌注], size: 8.4pt, fill: gray)
  boxr(9.8, 0.7, 14.2, 6.3, [], fill: rgb("#fbefed"), stroke: wallc)
  t(12.0, 5.8, [心血管系统], size: 11pt, fill: wallc, weight: "bold")
  t(12.0, 4.5, [心输出量 → 肺灌注], size: 8.6pt)
  t(12.0, 3.35, [血液对气体的运输], size: 8.6pt)
  t(12.0, 2.15, [O#sub[2] 摄取 · CO#sub[2] 排出], size: 8.6pt)
  line((4.6, 3.75), (5.45, 3.75), stroke: 1pt + blue, mark: (end: (symbol: ">", fill: blue)))
  line((5.45, 3.1), (4.6, 3.1), stroke: 1pt + blue)
  arr((8.95, 3.75), (9.8, 3.75), col: wallc, thick: 1pt)
  arr((9.8, 3.1), (8.95, 3.1), col: wallc, thick: 1pt)
})

// ============================================================
// 图 1.4 支气管树的分区
// ============================================================
#let fig-1-4() = canvas({
  import draw: *
  boxr(0.2, 3.9, 3.6, 6.2, [], fill: rgb("#eef4f6"), stroke: accent)
  t(1.9, 5.65, [导气区], size: 9.6pt, fill: accent, weight: "bold")
  t(1.9, 4.9, [解剖无效腔#linebreak() 约 150 mL], size: 8.2pt)
  let y1 = 5.0
  let b1 = ((4.1, 5.2, [气管]), (5.4, 6.8, [主支气管]), (7.0, 8.4, [叶支气管]), (8.6, 10.2, [段支气管]), (10.4, 12.5, [终末细支气管]))
  for (i, (x0, x1, it)) in b1.enumerate() {
    boxr(x0, y1 - 0.5, x1, y1 + 0.5, it, fill: luma(248), stroke: luma(140), size: 7.8pt)
    if i > 0 {
      arr((b1.at(i - 1).at(1) + 0.04, y1), (x0 - 0.04, y1), col: gray, thick: 0.8pt)
    }
  }
  boxr(0.2, 0.9, 3.6, 3.2, [], fill: rgb("#fbefed"), stroke: wallc)
  t(1.9, 2.65, [呼吸区], size: 9.6pt, fill: wallc, weight: "bold")
  t(1.9, 1.9, [气体交换开始#linebreak() 占肺容积的大部分], size: 8.2pt)
  let y2 = 2.05
  let b2 = ((4.1, 6.3, [呼吸性细支气管]), (6.5, 7.8, [肺泡管]), (8.0, 9.3, [肺泡囊]), (9.5, 10.8, [肺泡]))
  for (i, (x0, x1, it)) in b2.enumerate() {
    boxr(x0, y2 - 0.5, x1, y2 + 0.5, it, fill: luma(248), stroke: luma(140), size: 7.8pt)
    if i > 0 {
      arr((b2.at(i - 1).at(1) + 0.04, y2), (x0 - 0.04, y2), col: gray, thick: 0.8pt)
    }
  }
})

// ============================================================
// 图 2.2 膈肌位置变化
// ============================================================
#let fig-2-2() = canvas({
  import draw: *
  let panel(x0, title, active) = {
    boxr(x0, 0.6, x0 + 5.6, 6.4, [], fill: luma(250), stroke: luma(160))
    t(x0 + 2.8, 5.9, title, size: 10pt, fill: accent, weight: "bold")
    // 胸廓示意
    rect((x0 + 1.35, 2.6), (x0 + 4.25, 5.2), fill: rgb("#f3ece2"), stroke: luma(120), radius: 3pt)
    // 气道
    rect((x0 + 2.6, 5.1), (x0 + 3.0, 5.55), fill: luma(230), stroke: luma(150))
    // 膈肌穹隆
    let base = if active { 2.35 } else { 3.15 }
    let pts = ((x0 + 1.35, 2.6), (x0 + 1.8, base), (x0 + 2.8, base - 0.32), (x0 + 3.8, base), (x0 + 4.25, 2.6))
    polyline(pts, col: rgb("#b06a5a"), thick: 3.2pt)
    if active {
      arr((x0 + 2.8, 3.15), (x0 + 2.8, 2.25), col: blue, thick: 1.2pt)
      t(x0 + 2.8, 1.65, [膈肌收缩并下降#linebreak() 胸腔容积增大], size: 8.4pt)
    } else {
      arr((x0 + 2.8, 2.3), (x0 + 2.8, 3.15), col: red, thick: 1.2pt)
      t(x0 + 2.8, 1.65, [膈肌舒张并回升#linebreak() 胸腔容积减小], size: 8.4pt)
    }
  }
  panel(0.2, [吸气：膈神经兴奋], true)
  panel(6.2, [呼气：膈神经活动停止], false)
})

// ============================================================
// 图 2.5 胸膜与胸膜腔
// ============================================================
#let fig-2-5() = canvas({
  import draw: *
  // 肺轮廓
  circle((4.2, 3.4), radius: 1.9, fill: rgb("#f1e6e2"), stroke: wallc, stroke-width: 1.2pt)
  t(4.2, 3.4, [肺], size: 11pt, fill: wallc, weight: "bold")
  circle((4.2, 3.4), radius: 2.08, fill: none, stroke: wallc, stroke-width: 1.6pt)
  circle((4.2, 3.4), radius: 2.32, fill: none, stroke: blue, stroke-width: 1.6pt)
  circle((4.2, 3.4), radius: 2.56, fill: none, stroke: rgb("#6b6b6b"), stroke-width: 1.6pt)
  // 放大框
  line((5.95, 4.65), (8.2, 5.6), stroke: 0.8pt + gray)
  line((5.95, 4.05), (8.2, 1.4), stroke: 0.8pt + gray)
  circle((10.4, 3.4), radius: 2.0, fill: luma(250), stroke: gray)
  // 分层放大：从外到内
  circle((10.4, 3.4), radius: 1.55, fill: none, stroke: rgb("#6b6b6b"), stroke-width: 2pt)
  circle((10.4, 3.4), radius: 1.30, fill: none, stroke: blue, stroke-width: 2pt)
  circle((10.4, 3.4), radius: 1.05, fill: none, stroke: wallc, stroke-width: 2pt)
  t(10.4, 3.4, [肺], size: 9.5pt)
  t(11.9, 4.85, [壁胸膜], size: 8.6pt, anchor: "west")
  t(11.9, 4.15, [胸膜腔（胸膜液 5–10 mL）], size: 8.6pt, anchor: "west")
  t(11.9, 3.45, [脏胸膜], size: 8.6pt, anchor: "west")
  t(11.9, 2.55, [壁胸膜与脏胸膜之间的#linebreak() 液体薄层产生表面张力，#linebreak() 将肺贴附于胸壁内侧], size: 8.2pt, anchor: "west")
})

// ============================================================
// 图 3.4 肺泡压与表面张力的对抗
// ============================================================
#let fig-3-4() = canvas({
  import draw: *
  alveolus-cap(cx: 5.2, cy: 3.1, r: 1.75, duct: false, cap: "none", arrows-in: true, arrows-out: true,
               inside: [肺泡])
  t(5.2, 0.55, [红色箭头：表面张力将肺泡壁向内拉], size: 8.8pt, fill: red)
  t(5.2, 0.05, [蓝色箭头：肺泡压向外对抗表面张力], size: 8.8pt, fill: blue)
})

// ============================================================
// 图 4.2 径向牵引
// ============================================================
#let fig-4-2() = canvas({
  import draw: *
  let fibers(cx, cy, r0, r1, wavy) = {
    for i in range(8) {
      let a = i * 45 * calc.pi / 180
      let p0 = (cx + r0 * calc.cos(a), cy + r0 * calc.sin(a))
      let p1 = (cx + r1 * calc.cos(a), cy + r1 * calc.sin(a))
      if wavy {
        let m = ((p0.at(0) + p1.at(0)) / 2 + 0.18 * calc.sin(a * 3 + i), (p0.at(1) + p1.at(1)) / 2 + 0.18 * calc.cos(a * 2 + i))
        line(p0, m, p1, stroke: 1pt + gray)
      } else {
        line(p0, p1, stroke: 1.1pt + gray)
      }
    }
  }
  // 未充气
  fibers(3.4, 3.0, 1.15, 2.35, true)
  circle((3.4, 3.0), radius: 1.15, fill: luma(245), stroke: luma(100), stroke-width: 2pt)
  circle((3.4, 3.0), radius: 0.92, fill: white, stroke: luma(150), stroke-width: 0.8pt)
  t(3.4, 3.0, [未充气], size: 8.8pt)
  // 充气
  fibers(10.6, 3.0, 1.55, 2.45, false)
  circle((10.6, 3.0), radius: 1.55, fill: luma(245), stroke: luma(100), stroke-width: 2pt)
  circle((10.6, 3.0), radius: 1.32, fill: white, stroke: luma(150), stroke-width: 0.8pt)
  t(10.6, 3.0, [充气扩张], size: 8.8pt)
  arr((5.1, 3.0), (8.7, 3.0), col: blue, thick: 1.3pt)
  t(6.9, 3.45, [吸气 / 肺容积增大], size: 8.8pt, fill: blue)
  t(6.9, 2.15, [纤维被拉直、牵拉气道壁#linebreak() 气道与血管口径增大、阻力下降], size: 8.4pt)
})

// ============================================================
// 图 5.1–5.3 气流类型
// ============================================================
#let fig-5-1() = canvas({
  import draw: *
  rect((0.2, 2.4), (13.6, 5.0), fill: rgb("#edf2f5"), stroke: luma(140))
  t(6.9, 5.55, [层流], size: 11pt, fill: accent, weight: "bold")
  for i in range(5) {
    let y = 2.75 + i * 0.48
    let len = 2.2 + 1.15 * calc.sin(i * calc.pi / 4)
    let x0 = 0.8
    line((x0, y), (x0 + len, y), stroke: 0.7pt + gray)
    arr((x0 + len, y), (x0 + len + 1.1, y), col: blue, thick: 0.8pt)
  }
  t(6.9, 1.6, [流速在管中央最快、靠近管壁较慢；产生相同流量所需压力差最小。], size: 8.8pt)
})

#let fig-5-2() = canvas({
  import draw: *
  rect((0.2, 2.1), (13.6, 5.2), fill: rgb("#f5eeee"), stroke: luma(140))
  t(6.9, 5.75, [湍流], size: 11pt, fill: red, weight: "bold")
  let pts = ((1.2, 3.2), (2.2, 4.2), (3.0, 2.8), (4.2, 4.1), (5.1, 3.1), (6.3, 4.3), (7.2, 2.7), (8.4, 4.0), (9.3, 3.0), (10.4, 4.2), (11.2, 3.1), (12.4, 3.9))
  for i in range(0, pts.len() - 1) {
    if calc.rem(i, 2) == 0 {
      arr(pts.at(i), pts.at(i + 1), col: wallc, thick: 0.9pt)
    } else {
      arr(pts.at(i), pts.at(i + 1), col: gray, thick: 0.9pt)
    }
  }
  t(6.9, 1.35, [流速增大或管径减小时，分子碰撞频繁、运动紊乱；需更大压力差维持同样流量。], size: 8.8pt)
})

#let fig-5-3() = canvas({
  import draw: *
  t(6.9, 5.8, [过渡流], size: 11pt, fill: accent, weight: "bold")
  rect((0.4, 2.8), (6.2, 4.8), fill: rgb("#edf2f5"), stroke: luma(140))
  polyline(((6.2, 4.8), (9.4, 4.25), (13.4, 4.25)), col: luma(140), thick: 0.9pt)
  polyline(((6.2, 2.8), (9.4, 3.35), (13.4, 3.35)), col: luma(140), thick: 0.9pt)
  polyline(((6.2, 4.8), (9.4, 4.25)), col: luma(140), thick: 0.9pt)
  for i in range(4) {
    let y = 3.1 + i * 0.44
    arr((0.8, y), (5.8, y), col: blue, thick: 0.8pt)
  }
  arr((6.4, 3.8), (11.9, 3.8), col: blue, thick: 0.9pt)
  arr((6.4, 3.5), (12.3, 3.6), col: blue, thick: 0.9pt)
  arr((6.8, 4.95), (9.8, 4.62), col: wallc, thick: 0.9pt)
  t(6.9, 1.55, [主流为层流，在分支处产生局部湍流（过渡流）。], size: 8.8pt)
})

// ============================================================
// 图 6.1 / 6.2 动态气道压缩
// ============================================================
#let airway-fig(pleural: none, net: none, aw-pressures: none, choke: false, title: "") = canvas({
  import draw: *
  t(6.9, 6.35, title, size: 10pt, fill: accent, weight: "bold")
  // 胸腔轮廓
  rect((0.8, 0.5), (12.8, 5.7), fill: rgb("#f4f4f4"), stroke: luma(110), radius: 0.15)
  // 肺泡 + 气道
  circle((5.6, 2.9), radius: 1.55, fill: alveo, stroke: wallc, stroke-width: 1.2pt)
  t(5.6, 2.55, [$+ 10$], size: 9pt, fill: wallc)
  t(5.6, 2.15, [肺泡], size: 8.2pt)
  rect((5.25, 4.4), (5.95, 5.65), fill: luma(232), stroke: luma(140))
  line((5.6, 4.45), (5.6, 5.65), stroke: 0.8pt + luma(150))
  if choke {
    // 狭窄处
    line((5.15, 5.05), (6.05, 5.05), stroke: 2.4pt + red)
    arr((4.7, 4.85), (5.2, 5.0), col: red, thick: 1pt)
    arr((6.5, 4.85), (6.0, 5.0), col: red, thick: 1pt)
    t(3.9, 4.9, [压迫 / 塌陷点], size: 8.2pt, fill: red, anchor: "east")
  }
  t(2.4, 2.9, [胸膜腔], size: 8.8pt)
  t(2.4, 2.4, [胸膜腔内压], size: 8.6pt)
  t(2.4, 1.75, pleural, size: 10pt, fill: blue)
  t(10.2, 2.9, [肺泡压 = $+10 + ("胸膜腔内压")$], size: 8.6pt)
  t(10.2, 2.3, [$= net$], size: 10pt, fill: wallc)
  // 气道压力递减
  t(8.2, 5.35, [气道内压（向口腔方向递减）], size: 8.4pt)
  t(8.2, 4.9, aw-pressures, size: 9pt, fill: wallc)
})

#let fig-6-1() = airway-fig(
  pleural: [−8 cm H#sub[2]O],
  net: [+2 cm H#sub[2]O],
  aw-pressures: [+2 → +1 → +0.5 → 0 cm H#sub[2]O],
  choke: false,
  title: [平静 / 被动呼气]
)

#let fig-6-2() = airway-fig(
  pleural: [+25 cm H#sub[2]O],
  net: [+35 cm H#sub[2]O],
  aw-pressures: [+35 → +25 → +15 → +10 → 0 cm H#sub[2]O],
  choke: true,
  title: [用力呼气]
)

// ============================================================
// 图 7.1 / 7.2 肺泡周围的气体张力
// ============================================================
#let fig-7-1() = canvas({
  import draw: *
  alveolus-cap(cx: 6.5, cy: 3.0, r: 1.55, duct: true,
    inside: [$P_A O_2$\ 100 mmHg],
    left: [$P_v O_2$\ 40 mmHg\ （静脉血）],
    right: [$P_a O_2$\ 100 mmHg\ （动脉血）],
    top-label: [吸入气 $P_I O_2 approx 150$ mmHg])
  t(6.5, 0.35, [O#sub[2] 顺压力梯度（60 mmHg）由肺泡进入血液，至肺泡毛细血管末端达到平衡。], size: 8.8pt)
})

#let fig-7-2() = canvas({
  import draw: *
  alveolus-cap(cx: 6.5, cy: 3.0, r: 1.55, duct: true,
    inside: [$P_A "CO"_2$\ 40 mmHg],
    left: [$P_v "CO"_2$\ 45 mmHg\ （静脉血）],
    right: [$P_a "CO"_2$\ 40 mmHg\ （动脉血）],
    top-label: [吸入气 $P_I "CO"_2 approx 0$ mmHg], cap-col: deoxy)
  t(6.5, 0.35, [CO#sub[2] 仅需 5 mmHg 压力梯度即可达到平衡——因其溶解度远高于 O#sub[2]。], size: 8.8pt)
})

// ============================================================
// 图 8.1 扩散限制与灌注限制
// ============================================================
#let fig-8-1() = canvas({
  import draw: *
  // 左：扩散限制
  t(3.4, 6.05, [扩散限制], size: 9.8pt, fill: accent, weight: "bold")
  circle((3.4, 3.55), radius: 1.35, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(3.4, 3.95, [肺泡], size: 8.8pt)
  t(3.4, 3.25, [$P_1$], size: 9.5pt)
  line(..circle-pts(3.4, 3.55, 1.72, 155, -155, n: 36), stroke: (paint: wallc, thickness: 10pt, cap: "round"))
  t(5.55, 3.25, [$P_2$], size: 9.5pt)
  t(3.4, 0.95, [膜性质（厚度 T、面积 A）限制气体转移#linebreak() 压力梯度得以维持#linebreak() （如 CO、正常情况下 O#sub[2]）], size: 8pt)
  // 右：灌注限制
  t(10.4, 6.05, [灌注限制], size: 9.8pt, fill: accent, weight: "bold")
  circle((10.4, 3.55), radius: 1.35, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(10.4, 3.95, [肺泡], size: 8.8pt)
  t(10.4, 3.25, [$P_1$], size: 9.5pt)
  line(..circle-pts(10.4, 3.55, 1.72, 155, -155, n: 36), stroke: (paint: wallc, thickness: 10pt, cap: "round"))
  t(12.55, 3.25, [$P_2$], size: 9.5pt)
  t(10.4, 0.95, [血流不足以及时冲走已转移气体#linebreak() $P_2$ 升高，$P_1 - P_2$ 减小#linebreak() （如 N#sub[2]O、正常时的 CO#sub[2]）], size: 8pt)
})

// ============================================================
// 图 9.3 肺循环与体循环的比较
// ============================================================
#let fig-9-3() = canvas({
  import draw: *
  t(3.4, 7.1, [体循环], size: 10.5pt, fill: wallc, weight: "bold")
  t(10.6, 7.1, [肺循环], size: 10.5pt, fill: accent, weight: "bold")
  // 体循环
  boxr(0.6, 5.2, 2.0, 6.2, [左心室\ 120/80], fill: rgb("#fbefed"), stroke: wallc, size: 8.2pt)
  boxr(0.6, 2.2, 2.0, 3.2, [右心房\ 2 mmHg], fill: rgb("#fbefed"), stroke: wallc, size: 8.2pt)
  boxr(3.1, 4.2, 5.5, 5.7, [体循环毛细血管#linebreak() 平均压约 30→20→10#linebreak() （递减）], fill: luma(248), stroke: luma(140), size: 8pt)
  arr((2.0, 5.7), (3.25, 5.45), col: wallc, thick: 1pt)
  t(2.55, 6.1, [120/80], size: 8pt, fill: wallc)
  arr((4.3, 4.2), (2.1, 2.85), col: wallc, thick: 1pt)
  t(2.9, 3.4, [静脉], size: 8pt, fill: wallc)
  // 肺循环
  boxr(7.8, 5.2, 9.2, 6.2, [右心室\ 25/8\ 平均 15], fill: rgb("#eef4f6"), stroke: accent, size: 8.2pt)
  boxr(7.8, 2.2, 9.2, 3.2, [左心房\ 5 mmHg], fill: rgb("#eef4f6"), stroke: accent, size: 8.2pt)
  boxr(10.3, 4.2, 12.8, 5.7, [肺毛细血管#linebreak() 平均压约 12→8#linebreak() （低压、高顺应性）], fill: luma(248), stroke: luma(140), size: 8pt)
  arr((9.2, 5.7), (10.45, 5.45), col: accent, thick: 1pt)
  t(9.75, 6.1, [平均 15], size: 8pt, fill: accent)
  arr((11.5, 4.2), (9.3, 2.85), col: accent, thick: 1pt)
  t(10.2, 3.4, [肺静脉], size: 8pt, fill: accent)
  t(6.9, 1.1, [两循环每分钟血流量相同（约 5 L/min，等于整个心输出量）；\ 肺循环血管壁薄、平滑肌少、顺应性高，故压力远低于体循环。], size: 8.6pt, fill: gray)
})

// ============================================================
// 图 9.5 肺泡血管与肺泡外血管
// ============================================================
#let fig-9-5() = canvas({
  import draw: *
  // 肺泡
  circle((6.9, 3.3), radius: 1.55, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(6.9, 3.3, [肺泡], size: 10pt)
  // 肺泡表面血管
  line(..circle-pts(6.9, 3.3, 1.82, 160, -160, n: 40), stroke: (paint: blue, thickness: 9pt, cap: "round"))
  // 肺泡外血管
  rect((0.9, 3.0), (4.4, 3.6), fill: rgb("#fbe9e7"), stroke: wallc)
  t(2.65, 2.35, [肺泡外血管], size: 8.8pt, fill: wallc)
  rect((9.4, 3.0), (12.9, 3.6), fill: rgb("#fbe9e7"), stroke: wallc)
  t(11.15, 2.35, [肺泡外血管], size: 8.8pt, fill: wallc)
  arr((4.4, 3.3), (5.3, 3.3), col: gray, thick: 0.8pt)
  arr((9.4, 3.3), (8.5, 3.3), col: gray, thick: 0.8pt)
  // 标注
  t(6.9, 5.4, [肺泡血管：毛细血管及紧贴肺泡的小血管], size: 8.8pt, fill: blue)
  t(6.9, 0.9, [肺泡表面张力向外牵拉表面血管 → 阻力下降；\ 肺泡压升高时表面血管受压 → 阻力升高。], size: 8.4pt)
  t(6.9, 0.15, [肺泡外血管位于肺泡之外，随胸膜腔负压增大而被径向牵引张开。], size: 8.4pt)
})

// ============================================================
// 图 9.8 肺内灌注分区
// ============================================================
#let fig-9-8() = canvas({
  import draw: *
  let rows = (
    (4.55, [1 区（肺尖）, $P_A > P_a > P_V$], rgb("#eef4f6")),
    (3.05, [2 区（中部）, $P_a > P_A > P_V$], rgb("#f6f1ea")),
    (1.55, [3 区（肺底）, $P_a > P_V > P_A$], rgb("#fbefed")),
  )
  for (y, body, fill) in rows {
    boxr(0.3, y - 0.55, 6.8, y + 0.55, body, fill: fill, stroke: luma(140), size: 8.8pt)
  }
  // 肺轮廓
  circle((10.0, 3.1), radius: 2.3, fill: luma(245), stroke: luma(120), stroke-width: 1.1pt)
  t(10.0, 3.1, [肺], size: 10pt)
  line((7.9, 4.55), (12.1, 4.55), stroke: (paint: luma(160), thickness: 0.6pt, dash: "dashed"))
  line((7.7, 3.05), (12.3, 3.05), stroke: (paint: luma(160), thickness: 0.6pt, dash: "dashed"))
  t(10.0, 5.9, [肺尖：血流较少], size: 8.2pt, fill: gray)
  t(10.0, 0.5, [肺底：血流较多], size: 8.2pt, fill: gray)
})

// ============================================================
// 图 10.1 花生四烯酸的肺内代谢
// ============================================================
#let fig-10-1() = canvas({
  import draw: *
  boxr(4.2, 5.3, 9.6, 6.3, [膜结合磷脂], fill: luma(248), stroke: luma(130), size: 9pt)
  arr((6.9, 5.3), (6.9, 4.35), col: ink, thick: 1pt)
  t(8.0, 4.82, [磷脂酶 A#sub[2]], size: 8.4pt, fill: gray, anchor: "west")
  boxr(4.2, 3.25, 9.6, 4.25, [花生四烯酸], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 9pt)
  arr((6.2, 3.25), (3.6, 1.95), col: ink, thick: 1pt)
  arr((7.6, 3.25), (10.3, 1.95), col: ink, thick: 1pt)
  t(4.55, 2.65, [脂氧合酶], size: 8.4pt, fill: gray, anchor: "east")
  t(9.3, 2.65, [环氧化酶], size: 8.4pt, fill: gray, anchor: "west")
  boxr(1.2, 0.85, 6.0, 1.85, [白三烯#linebreak() （致支气管收缩）], fill: rgb("#eef4f6"), stroke: accent, size: 8.6pt)
  boxr(7.9, 0.85, 12.8, 1.85, [前列腺素、血栓素 A#sub[2]], fill: rgb("#fbefed"), stroke: wallc, size: 8.6pt)
  t(6.9, 0.15, [阿司匹林抑制环氧化酶 → 更多底物转向白三烯途径 → 哮喘患者支气管收缩], size: 8.6pt, fill: red)
})

// ============================================================
// 图 13.1 理想的 V/Q 关系
// ============================================================
#let fig-13-1() = canvas({
  import draw: *
  // 血管
  line((0.4, 4.7), (13.4, 4.7), stroke: (paint: deoxy, thickness: 9pt, cap: "round"))
  t(1.2, 5.25, [混合静脉血], size: 8.6pt, anchor: "west")
  line((0.4, 1.2), (13.4, 1.2), stroke: (paint: oxy, thickness: 9pt, cap: "round"))
  t(12.6, 0.65, [动脉血], size: 8.6pt, anchor: "east")
  // 气道
  rect((6.65, 6.15), (7.25, 6.9), fill: luma(228), stroke: luma(140))
  line((6.95, 6.2), (4.4, 4.4), stroke: 3pt + luma(190))
  line((6.95, 6.2), (9.5, 4.4), stroke: 3pt + luma(190))
  t(6.95, 7.2, [通气（V）分布均匀], size: 8.8pt, fill: blue)
  // 两个肺泡
  circle((4.3, 3.0), radius: 1.45, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(4.3, 3.0, [$V/Q = 1.0$], size: 9.2pt)
  circle((9.6, 3.0), radius: 1.45, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(9.6, 3.0, [$V/Q = 1.0$], size: 9.2pt)
  // 毛细血管环
  line(..circle-pts(4.3, 3.0, 1.85, 160, -160, n: 36), stroke: (paint: wallc, thickness: 10pt, cap: "round"))
  line(..circle-pts(9.6, 3.0, 1.85, 160, -160, n: 36), stroke: (paint: wallc, thickness: 10pt, cap: "round"))
  t(6.95, 0.45, [血流（Q）分布均匀], size: 8.8pt, fill: oxy)
})

// 图 13.2–13.4：V/Q 三种情形
#let fig-13-2() = canvas({
  import draw: *
  alveolus-cap(cx: 6.9, cy: 2.9, r: 1.45, duct: true,
    inside: [$P_A O_2 = 100$#linebreak() $P_A "CO"_2 = 40$],
    left: [$P_v O_2 = 40$#linebreak() $P_v "CO"_2 = 45$],
    right: [$P_a O_2 = 100$#linebreak() $P_a "CO"_2 = 40$],
    top-label: [$V/Q = 1.0$\ 吸入气 $P_I O_2 approx 150$ mmHg], cap-col: wallc)
})

#let fig-13-3() = canvas({
  import draw: *
  alveolus-cap(cx: 6.9, cy: 2.9, r: 1.45, duct: true, block: true,
    inside: [$P_A O_2 = 40$#linebreak() $P_A "CO"_2 = 45$],
    left: [$P_v O_2 = 40$#linebreak() $P_v "CO"_2 = 45$],
    right: [$P_a O_2 = 40$#linebreak() $P_a "CO"_2 = 45$],
    top-label: [$V = 0$，$V/Q = 0$\ 气道阻塞 / 塌陷], cap-col: deoxy)
})

#let fig-13-4() = canvas({
  import draw: *
  alveolus-cap(cx: 6.9, cy: 2.9, r: 1.45, duct: true, cap: "none",
    inside: [$P_A O_2 = 150$#linebreak() $P_A "CO"_2 = 0$],
    top-label: [$Q = 0$，$V/Q = infinity$\ 吸入气 $P_I O_2 approx 150$ mmHg])
  t(6.9, 1.05, [毛细血管血流被栓塞阻断，无气体交换], size: 8.4pt, fill: gray)
  t(6.9, 0.55, [肺泡气与大气平衡], size: 8.4pt, fill: gray)
})

// ============================================================
// 图 13.9 纠正 V/Q 失配
// ============================================================
#let fig-13-9() = canvas({
  import draw: *
  t(3.4, 6.3, [无通气区（黏液栓）], size: 8.8pt, fill: accent)
  t(10.4, 6.3, [有通气区], size: 8.8pt, fill: accent)
  // 左侧绒毛
  circle((3.4, 3.1), radius: 1.35, fill: luma(230), stroke: wallc, stroke-width: 1.1pt)
  t(3.4, 3.5, [低 V/Q], size: 8.8pt)
  t(3.4, 2.75, [$P_A O_2 = 40$], size: 8pt)
  t(3.4, 2.2, [$P_A "CO"_2 = 45$], size: 8pt)
  rect((3.0, 4.85), (3.8, 5.55), fill: luma(228), stroke: luma(140))
  rect((2.95, 4.75), (3.85, 5.0), fill: red)
  line((3.4, 4.5), (3.4, 4.85), stroke: 8pt + red)
  line(..circle-pts(3.4, 3.1, 1.75, 160, -160, n: 36), stroke: (paint: deoxy, thickness: 10pt, cap: "round"))
  // 右侧
  circle((10.4, 3.1), radius: 1.35, fill: luma(230), stroke: wallc, stroke-width: 1.1pt)
  t(10.4, 3.1, [正常 V/Q], size: 8.8pt)
  rect((10.0, 4.85), (10.8, 5.55), fill: luma(228), stroke: luma(140))
  line(..circle-pts(10.4, 3.1, 1.75, 160, -160, n: 36), stroke: (paint: oxy, thickness: 10pt, cap: "round"))
  // 连接与缺氧性肺血管收缩
  line((0.3, 4.1), (5.0, 4.1), stroke: 8pt + deoxy)
  line((8.8, 4.1), (13.5, 4.1), stroke: 8pt + oxy)
  line((5.0, 4.1), (8.8, 4.1), stroke: 8pt + luma(210))
  arr((5.1, 4.1), (8.7, 4.1), col: gray, thick: 1pt)
  t(6.9, 1.25, [缺氧性肺血管收缩 → 血流转向通气良好的区域], size: 8.8pt, fill: accent)
  t(6.9, 0.55, [使局部 V/Q 重新匹配], size: 8.8pt, fill: accent)
})

// ============================================================
// 图 14.1 肺泡气体方程
// ============================================================
#let fig-14-1() = canvas({
  import draw: *
  boxr(2.3, 2.6, 11.5, 4.2, [], fill: rgb("#eef4f6"), stroke: accent)
  content((6.9, 3.6), anchor: "center", text(size: 12pt)[$P_A O_2 = P_I O_2 - (P_(a "CO"_2)) / R$])
  content((6.9, 2.9), anchor: "center", text(size: 8.6pt, fill: gray)[肺泡气体方程（简化形式）])
  boxr(0.3, 5.2, 4.6, 6.55, [通常为大气压（海平面室内空气约 150 mmHg），\ 临床给氧时可改变], fill: luma(248), stroke: luma(140), size: 8.2pt)
  boxr(5.1, 5.2, 8.7, 6.55, [假定等于肺泡 $P_A "CO"_2$], fill: luma(248), stroke: luma(140), size: 8.2pt)
  boxr(9.2, 5.2, 13.5, 6.55, [$R = dot(V)_("CO"_2) / dot(V)_("O"_2) = 0.8$], fill: luma(248), stroke: luma(140), size: 8.4pt)
  arr((3.0, 5.2), (3.8, 4.2), col: gray, thick: 0.8pt)
  arr((6.9, 5.2), (6.9, 4.2), col: gray, thick: 0.8pt)
  arr((11.0, 5.2), (10.2, 4.2), col: gray, thick: 0.8pt)
  t(6.9, 1.55, [以正常值代入：$150 - 40 / 0.8 = 100$ mmHg], size: 9.2pt, fill: accent)
})

// ============================================================
// 图 14.2–14.5 肺泡–动脉氧分压差
// ============================================================
#let aa-panel(x, title, inside, art, note, cap-col: wallc, para: false) = {
  t(x, 6.25, title, size: 9pt, fill: accent)
  circle((x, 3.55), radius: 1.35, fill: alveo, stroke: wallc, stroke-width: 1.1pt)
  t(x, 3.55, inside, size: 8.6pt)
  line(..circle-pts(x, 3.55, 1.72, 160, -160, n: 36), stroke: (paint: cap-col, thickness: 9pt, cap: "round"))
  if para {
    line((x - 2.0, 4.55), (x - 1.35, 4.55), stroke: 6pt + deoxy)
    line((x + 2.0, 4.55), (x + 1.55, 4.55), stroke: (paint: luma(200), thickness: 6pt, dash: "dashed"))
  }
  t(x, 1.55, art, size: 8.4pt)
  t(x, 0.75, note, size: 8.2pt, fill: gray)
}

#let fig-14-2() = canvas({
  import draw: *
  aa-panel(3.4, [正常], [正常 $P_A O_2$], [正常 $P_a O_2$], [A–a 差 5–10 mmHg（正常）])
})

#let fig-14-3() = canvas({
  import draw: *
  aa-panel(3.4, [通气不足], [低 $P_A O_2$], [低 $P_a O_2$], [A–a 差正常（无变化）])
})

#let fig-14-4() = canvas({
  import draw: *
  aa-panel(3.4, [扩散障碍], [正常 $P_A O_2$], [低 $P_a O_2$], [A–a 差增大], cap-col: deoxy)
})

#let fig-14-5() = canvas({
  import draw: *
  aa-panel(3.4, [灌注不足], [正常 $P_A O_2$], [低 $P_a O_2$], [A–a 差增大], para: true)
})

// ============================================================
// 图 15.1–15.3 肺分流
// ============================================================
#let fig-15-1() = canvas({
  import draw: *
  // 肺轮廓
  circle((6.9, 4.5), radius: (3.1, 1.8), fill: luma(240), stroke: luma(150))
  // 上方通道 QC
  rect((0.5, 4.75), (13.3, 5.45), fill: rgb("#fbe9e7"), stroke: wallc)
  arr((1.4, 5.1), (3.2, 5.1), col: oxy, thick: 1pt)
  t(3.4, 5.1, [$Q_C$（肺毛细血管血流）], size: 8.8pt, anchor: "west")
  // 下方通道 QS
  rect((0.5, 3.35), (13.3, 4.05), fill: rgb("#efe8f1"), stroke: deoxy)
  arr((1.4, 3.7), (3.2, 3.7), col: deoxy, thick: 1pt)
  t(3.4, 3.7, [$Q_S$（分流血流）], size: 8.8pt, anchor: "west")
  // 右侧汇合 QT
  rect((11.9, 2.55), (13.3, 5.45), fill: rgb("#fbefed"), stroke: wallc)
  t(12.6, 5.0, [$Q_T$], size: 9pt)
  arr((10.8, 5.1), (11.9, 5.1), col: oxy, thick: 1pt)
  arr((10.8, 3.7), (11.9, 3.7), col: deoxy, thick: 1pt)
  t(6.9, 2.1, [肺分流（解剖性或生理性）：部分血液未流经通气肺泡], size: 8.8pt, fill: accent)
})

#let fig-15-2() = canvas({
  import draw: *
  circle((6.9, 4.5), radius: (3.1, 1.8), fill: luma(240), stroke: luma(150))
  rect((0.5, 4.75), (13.3, 5.45), fill: rgb("#fbe9e7"), stroke: wallc)
  arr((1.4, 5.1), (3.2, 5.1), col: oxy, thick: 1pt)
  t(3.4, 5.1, [$C_(c"O"_2)$（肺毛细血管氧含量）], size: 8.8pt, anchor: "west")
  rect((0.5, 3.35), (13.3, 4.05), fill: rgb("#efe8f1"), stroke: deoxy)
  arr((1.4, 3.7), (3.2, 3.7), col: deoxy, thick: 1pt)
  t(3.4, 3.7, [$C_(v"O"_2)$（混合静脉氧含量）], size: 8.8pt, anchor: "west")
  rect((0.5, 2.25), (2.0, 5.45), fill: rgb("#fbefed"), stroke: wallc)
  t(1.25, 2.85, [$C_(v"O"_2)$], size: 8.6pt)
  rect((11.8, 2.25), (13.3, 5.45), fill: rgb("#fbefed"), stroke: wallc)
  t(12.55, 2.85, [$C_(a"O"_2)$], size: 8.6pt)
  t(6.9, 1.55, [三个可测/可算的氧含量决定分流大小], size: 8.8pt, fill: accent)
})

#let fig-15-3() = canvas({
  import draw: *
  circle((6.9, 4.5), radius: (3.1, 1.8), fill: luma(240), stroke: luma(150))
  rect((0.5, 4.95), (13.3, 5.65), fill: rgb("#fbe9e7"), stroke: wallc)
  t(6.9, 5.3, [$(Q_T - Q_S) times C_(c"O"_2)$　（流经肺泡毛细血管的氧）], size: 8.8pt)
  rect((0.5, 3.45), (13.3, 4.15), fill: rgb("#efe8f1"), stroke: deoxy)
  t(6.9, 3.8, [$Q_S times C_(v"O"_2)$　（分流部分的氧）], size: 8.8pt)
  rect((10.8, 2.3), (13.3, 5.65), fill: rgb("#fbefed"), stroke: wallc)
  t(12.05, 2.85, [$Q_T times C_(a"O"_2)$], size: 8.4pt)
  t(6.9, 1.5, [$Q_T times C_a O_2 = [(Q_T - Q_S) times C_c O_2] + [Q_S times C_v O_2]$], size: 9.6pt, fill: accent)
})

// ============================================================
// 图 16.8 血氧含量的组成
// ============================================================
#let fig-16-8() = canvas({
  import draw: *
  rect((0.5, 2.6), (13.3, 4.5), fill: luma(245), stroke: luma(120))
  rect((0.5, 2.6), (10.8, 4.5), fill: rgb("#fbefed"), stroke: wallc)
  t(5.65, 3.55, [与血红蛋白结合的 O#sub[2]：约 98%], size: 9.4pt, fill: wallc)
  t(12.05, 3.55, [溶解 O#sub[2]\ 约 2%], size: 8.6pt)
  t(6.9, 5.2, [动脉血氧含量 $C_a O_2$（mL O#sub[2] / dL）], size: 9.4pt, fill: accent)
  t(6.9, 1.65, [计算总血氧含量须同时考虑血红蛋白结合与血浆溶解两个部分], size: 8.8pt, fill: gray)
})

// ============================================================
// 图 17.1 脑干呼吸网络
// ============================================================
#let fig-17-1() = canvas({
  import draw: *
  // 脑干轮廓分层
  boxr(1.0, 5.5, 6.2, 6.55, [脑桥：呼吸调整中枢（肺调整中枢 / 长吸中枢）], fill: rgb("#eef4f6"), stroke: accent, size: 8.6pt)
  boxr(1.0, 3.9, 6.2, 5.15, [延髓背侧呼吸组（DRG）\ 孤束核（NTS）], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 8.6pt)
  boxr(1.0, 2.35, 6.2, 3.6, [延髓腹侧呼吸组（VRG）\ 前-Bötzinger 复合体（起搏点）], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 8.6pt)
  boxr(1.0, 0.8, 6.2, 1.85, [颈髓 / 脊髓运动神经元], fill: luma(248), stroke: luma(130), size: 8.6pt)
  arr((3.6, 5.5), (3.6, 5.15), col: gray, thick: 0.9pt)
  arr((3.6, 3.9), (3.6, 3.6), col: gray, thick: 0.9pt)
  arr((3.6, 2.35), (3.6, 1.85), col: gray, thick: 0.9pt)
  t(7.6, 6.0, [脑桥], size: 9pt, fill: accent, anchor: "west")
  t(7.6, 4.5, [吸气神经元呈斜坡样放电（DRG）\ 经膈神经与肋间神经支配吸气肌], size: 8.4pt, anchor: "west")
  t(7.6, 2.95, [VRG：吸气相关神经元与呼气神经元\ 平静呼吸时呼气神经元处于静息状态], size: 8.4pt, anchor: "west")
  t(7.6, 1.3, [舌咽神经、迷走神经传入 → 孤束核（NTS）], size: 8.4pt, anchor: "west")
})

// ============================================================
// 图 17.3 化学感受性反射环路
// ============================================================
#let fig-17-3() = canvas({
  import draw: *
  boxr(4.8, 5.7, 9.6, 6.6, [脑干呼吸中枢], fill: rgb("#eef4f6"), stroke: accent, size: 9pt)
  boxr(5.4, 3.8, 9.0, 4.7, [呼吸肌], fill: luma(248), stroke: luma(130), size: 9pt)
  boxr(4.6, 1.9, 9.8, 2.8, [肺泡通气], fill: luma(248), stroke: luma(130), size: 9pt)
  boxr(4.9, 0.1, 9.5, 1.0, [血气], fill: rgb("#fbefed"), stroke: wallc, size: 9pt)
  arr((7.2, 5.7), (7.2, 4.7), col: gray, thick: 1pt)
  arr((7.2, 3.8), (7.2, 2.8), col: gray, thick: 1pt)
  arr((7.2, 1.9), (7.2, 1.0), col: gray, thick: 1pt)
  // 左侧外周
  boxr(0.25, 3.5, 3.55, 4.9, [外周化学感受器#linebreak() $P_a "CO"_2$↑ · $P_a O_2$↓ · pH↓], fill: rgb("#eef6ef"), stroke: green, size: 8.2pt)
  arr((3.55, 4.2), (4.8, 6.05), col: green, thick: 0.9pt)
  polyline(((3.0, 0.55), (1.4, 0.55), (1.4, 3.5)), col: wallc, thick: 0.9pt)
  arr((1.4, 3.5), (1.4, 3.55), col: wallc, thick: 0.9pt)
  // 右侧中枢
  boxr(10.3, 3.5, 13.55, 4.9, [中枢化学感受器#linebreak() $P_a "CO"_2$↑（经脑脊液 pH）], fill: rgb("#eef6ef"), stroke: green, size: 8.2pt)
  arr((10.3, 4.2), (9.6, 6.05), col: green, thick: 0.9pt)
  polyline(((9.5, 0.55), (11.9, 0.55), (11.9, 3.5)), col: wallc, thick: 0.9pt)
  arr((11.9, 3.5), (11.9, 3.55), col: wallc, thick: 0.9pt)
  t(6.9, 7.05, [负反馈：通气增加使血气恢复正常，从而抑制感受器], size: 8.4pt, fill: gray)
})

// ============================================================
// 图 18.1 引起呼吸困难的疾病
// ============================================================
#let fig-18-1() = canvas({
  import draw: *
  circle((6.9, 3.6), radius: 1.65, fill: rgb("#fbefed"), stroke: wallc, stroke-width: 1.2pt)
  t(6.9, 4.25, [呼吸困难], size: 10.5pt, weight: "bold", fill: wallc)
  t(6.9, 3.25, [COPD 与哮喘患者 3000 万\ 终末期患者 49%\ 癌症患者 78%\ 门诊患者 25%], size: 7.8pt)
  boxr(0.25, 4.55, 4.4, 6.5, [肺源性\ 哮喘 · 肺栓塞 · 肺气肿 · 支气管炎 · 支气管扩张\ 囊性纤维化 · 胸膜疾病 · 脊柱后凸 / 结节病\ 肺纤维化 · 肺炎 · 气胸 · 肺水肿 · 肺癌 · ARDS], fill: rgb("#eef4f6"), stroke: accent, size: 7.6pt)
  boxr(9.4, 4.55, 13.55, 6.5, [心血管源性\ 肺动脉高压 · 心肌病 · 心包炎 · 心室肥厚\ 瓣膜病 · 心肌梗死 · 充血性心力衰竭], fill: rgb("#eef4f6"), stroke: accent, size: 7.6pt)
  boxr(0.25, 0.55, 4.4, 2.55, [其他\ 贫血 · 代谢性酸中毒 · 肥胖 · 去适应状态\ 神经肌肉疾病 · 焦虑障碍], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 7.6pt)
  boxr(9.4, 0.55, 13.55, 2.55, [终末期疾病\ 呼吸困难与疼痛同样常见\ 是终末期照护的重大问题], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 7.6pt)
  arr((4.4, 5.5), (5.45, 4.5), col: gray, thick: 0.9pt)
  arr((9.4, 5.5), (8.35, 4.5), col: gray, thick: 0.9pt)
  arr((4.4, 1.55), (5.45, 2.7), col: gray, thick: 0.9pt)
  arr((9.4, 1.55), (8.35, 2.7), col: gray, thick: 0.9pt)
})

// ============================================================
// 图 18.2 呼吸困难的三种类型
// ============================================================
#let fig-18-2() = canvas({
  import draw: *
  circle((6.9, 3.5), radius: (4.2, 3.2), fill: rgb("#f4f4f4"), stroke: luma(120))
  t(6.9, 3.5, [呼吸困难], size: 12pt, weight: "bold", fill: accent)
  circle((4.6, 5.15), radius: 1.45, fill: white, stroke: luma(110))
  t(4.6, 5.15, [呼吸用力], size: 9.4pt)
  circle((9.2, 5.15), radius: 1.45, fill: white, stroke: luma(110))
  t(9.2, 5.15, [胸闷], size: 9.4pt)
  circle((6.9, 1.75), radius: 1.5, fill: white, stroke: luma(110))
  t(6.9, 1.75, [空气饥渴], size: 9.4pt)
})

// ============================================================
// 图 18.3 空气饥渴的神经机制
// ============================================================
#let fig-18-3() = canvas({
  import draw: *
  boxr(0.4, 4.5, 4.5, 6.3, [肺牵张感受器#linebreak() （机械感受器）#linebreak() 肺扩张 → 抑制呼吸驱动], fill: rgb("#eef4f6"), stroke: accent, size: 8.2pt)
  boxr(5.6, 4.5, 8.9, 6.3, [脑干呼吸网络#linebreak() （呼吸驱动）], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 8.4pt)
  boxr(9.6, 4.5, 13.5, 6.3, [化学感受器#linebreak() $P_a "CO"_2$↑ · $P_a O_2$↓ · pH↓], fill: rgb("#eef6ef"), stroke: green, size: 8.2pt)
  boxr(5.4, 1.4, 9.1, 2.7, [空气饥渴], fill: rgb("#fbefed"), stroke: wallc, size: 10pt)
  arr((5.6, 5.4), (4.5, 5.4), col: accent, thick: 1pt)
  t(5.05, 5.8, [抑制], size: 7.8pt, fill: accent)
  arr((8.9, 5.4), (9.6, 5.4), col: green, thick: 1pt)
  t(9.25, 5.8, [兴奋], size: 7.8pt, fill: green)
  arr((7.2, 4.5), (7.2, 2.7), col: wallc, thick: 1.2pt)
  t(7.5, 3.65, [呼吸驱动超过阈值], size: 8.2pt, anchor: "west")
  t(6.9, 0.55, [呼气或肺充气可迅速缓解空气饥渴，而不必等待血气恢复正常], size: 8.6pt, fill: gray)
})

// ============================================================
// 图 18.4 肺牵张感受器与化学感受器放电的平衡
// ============================================================
#let fig-18-4() = canvas({
  import draw: *
  // 天平：右端（化学感受器驱动）略低，表示空气饥渴占上风
  let beam-l = (1.7, 4.55)
  let beam-r = (12.3, 4.15)
  let fulcrum = (7.0, 4.35)
  line(beam-l, beam-r, stroke: 2.2pt + luma(90))
  circle(fulcrum, radius: 0.13, fill: luma(90))
  line(fulcrum, (7.0, 3.85), stroke: 1.2pt + luma(90))
  polyline(((6.55, 3.85), (7.45, 3.85), (7.0, 3.3)), col: luma(90), thick: 1.2pt)
  // 左盘：肺牵张感受器
  line(beam-l, (2.0, 3.85), stroke: 1.0pt + luma(110))
  boxr(0.2, 2.55, 4.2, 3.85, [肺牵张感受器放电#linebreak()（舒适）], fill: rgb("#eef6ef"), stroke: green, size: 8.8pt)
  // 右盘：化学感受器驱动
  line(beam-r, (11.8, 2.25), stroke: 1.0pt + luma(110))
  boxr(9.4, 0.95, 13.9, 2.25, [高碳酸血症 · 低氧#linebreak()（空气饥渴）], fill: rgb("#fbefed"), stroke: wallc, size: 8.8pt)
  // 上方方向提示
  t(3.2, 6.55, [肺牵张感受器活动 ↑　→　舒适], size: 8.4pt, fill: green)
  t(10.9, 6.55, [化学感受器驱动 ↑　→　空气饥渴], size: 8.4pt, fill: wallc)
  t(7.0, 6.55, [平衡], size: 8.4pt, fill: gray)
  t(7.0, 0.3, [两者相互抗衡：牵张感受器放电增强 → 舒适；化学感受器驱动增强 → 空气饥渴], size: 8.4pt, fill: gray)
})

// ============================================================
// 图 18.6 焦虑加重空气饥渴的恶性循环
// ============================================================
#let cycle-fig(labels, arrow-notes: (), title-note: "") = canvas({
  import draw: *
  let pos = ((6.9, 5.3), (11.0, 1.75), (2.8, 1.75))
  let fills = (rgb("#fbefed"), rgb("#eef6ef"), rgb("#eef4f6"))
  let strokes = (wallc, green, accent)
  for i in range(3) {
    boxr(pos.at(i).at(0) - 1.65, pos.at(i).at(1) - 0.55, pos.at(i).at(0) + 1.65, pos.at(i).at(1) + 0.55, labels.at(i), fill: fills.at(i), stroke: strokes.at(i), size: 8.6pt)
  }
  // 顺时针箭头（三条弧形近似折线）
  arr((8.55, 4.95), (10.4, 3.1), col: gray, thick: 1.2pt)
  arr((10.3, 1.0), (8.6, 1.65), col: gray, thick: 1.2pt)
  arr((2.9, 2.45), (5.3, 4.85), col: gray, thick: 1.2pt)
  if arrow-notes.len() > 0 {
    t(10.75, 3.55, arrow-notes.at(0), size: 7.8pt, fill: gray, anchor: "west")
    t(4.0, 0.85, arrow-notes.at(1), size: 7.8pt, fill: gray)
    t(3.1, 4.85, arrow-notes.at(2), size: 7.8pt, fill: gray, anchor: "east")
  }
  if title-note != "" {
    t(6.9, 0.1, title-note, size: 8.4pt, fill: gray)
  }
})

#let fig-18-5() = canvas({
  import draw: *
  // 脑轮廓与标题分开，避免标题压在轮廓或说明框上
  circle((6.9, 3.25), radius: (2.3, 1.65), fill: rgb("#f3f3f3"), stroke: luma(110), stroke-width: 1.1pt)
  t(6.9, 5.55, [脑内与空气饥渴相关的区域], size: 9.2pt, fill: accent, weight: "bold")
  // 三个核心区域
  circle((5.5, 3.85), radius: 0.38, fill: rgb("#fbefed"), stroke: wallc)
  t(5.5, 3.85, [杏], size: 8pt)
  circle((6.9, 4.1), radius: 0.38, fill: rgb("#eef4f6"), stroke: accent)
  t(6.9, 4.1, [岛], size: 8pt)
  circle((8.1, 3.15), radius: 0.38, fill: rgb("#eef6ef"), stroke: green)
  t(8.1, 3.15, [扣], size: 8pt)
  // 说明框全部移到脑轮廓外侧
  boxr(0.1, 4.35, 4.1, 6.15, [杏仁核#linebreak() 情绪记忆的生成#linebreak() “恐惧”网络的一部分], fill: rgb("#fbefed"), stroke: wallc, size: 8.2pt)
  boxr(0.1, 1.75, 4.1, 3.55, [前岛叶#linebreak() 内感受意识#linebreak() 负性情绪体验], fill: rgb("#eef4f6"), stroke: accent, size: 8.2pt)
  boxr(9.7, 2.55, 13.7, 4.55, [前扣带回#linebreak() 注意、动机与情绪反应#linebreak() 与前岛叶、杏仁核相连], fill: rgb("#eef6ef"), stroke: green, size: 8.2pt)
  // 框与对应标注的连线
  line((4.1, 5.1), (5.2, 4.0), stroke: 0.8pt + gray)
  line((4.1, 2.7), (6.55, 3.95), stroke: 0.8pt + gray)
  line((9.7, 3.55), (8.42, 3.2), stroke: 0.8pt + gray)
  t(6.9, 0.75, [空气饥渴期间这三个区域持续激活，参与情绪、注意与内感受加工。], size: 8.4pt, fill: gray)
})

#let fig-18-6() = canvas({
  import draw: *
  boxr(5.25, 4.8, 8.55, 5.9, [空气饥渴], fill: rgb("#fbefed"), stroke: wallc, size: 9pt)
  boxr(9.3, 1.2, 12.7, 2.3, [焦虑], fill: rgb("#eef6ef"), stroke: green, size: 9pt)
  boxr(1.1, 1.2, 4.5, 2.3, [呼吸驱动增加], fill: rgb("#eef4f6"), stroke: accent, size: 8.8pt)
  arr((8.1, 4.85), (10.6, 2.4), col: gray, thick: 1.2pt)
  arr((9.2, 1.75), (4.7, 1.75), col: gray, thick: 1.2pt)
  arr((3.0, 2.4), (5.7, 4.8), col: gray, thick: 1.2pt)
  t(6.9, 3.35, [循环], size: 9pt, fill: gray)
  t(6.9, 0.35, [心肺疾病从“空气饥渴”进入循环；焦虑障碍可从“焦虑”进入循环。], size: 8.4pt, fill: gray)
})

#let fig-18-7() = canvas({
  import draw: *
  boxr(5.0, 5.35, 8.8, 6.45, [空气饥渴], fill: rgb("#fbefed"), stroke: wallc, size: 9pt)
  boxr(9.2, 2.8, 13.1, 3.95, [活动时不适与焦虑], fill: rgb("#eef6ef"), stroke: green, size: 8.2pt)
  boxr(5.0, 0.35, 8.8, 1.45, [避免用力 / 活动], fill: rgb("#eef4f6"), stroke: accent, size: 8.8pt)
  boxr(0.7, 2.8, 4.6, 3.95, [身体去适应], fill: rgb("#f6f1ea"), stroke: rgb("#8a5a2b"), size: 8.8pt)
  arr((8.5, 5.4), (11.0, 3.95), col: gray, thick: 1.2pt)
  arr((11.15, 2.75), (8.4, 1.5), col: gray, thick: 1.2pt)
  arr((5.2, 1.45), (3.0, 2.75), col: gray, thick: 1.2pt)
  arr((3.1, 3.95), (5.4, 5.35), col: gray, thick: 1.2pt)
  t(6.9, 3.45, [恶性循环], size: 8.8pt, fill: gray)
  t(6.9, 6.8, [心肺疾病 → 空气饥渴 → 活动时不适 → 回避活动 → 身体去适应 → 空气饥渴加重], size: 8.4pt, fill: gray)
})
