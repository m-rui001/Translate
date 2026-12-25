// ── 图 8.4  Labyrinthula 诱导的鳗草流行病前后 Woods Hole 底栖无脊椎动物物种数 ──
// 原图 1250×1148：按分类纲分组的成对柱状图，红色为 1923 年（流行病前）、
// 蓝色为 1936 年（流行病后）；每纲下方配一幅代表生物小图与纲名（逆时针旋转）。
// 坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.1cm, height: 12.08cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1148
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色
#let cRed = rgb("#eb6e6c")
#let cBlue = rgb("#45628c")
#let cCream = rgb("#fbd58c")
#let cTeal = rgb("#5cc9c3")
#let cMound = rgb("#4a517e")
#let cStar = rgb("#daeff4")
#let cGold = rgb("#e8c46f")
#let cOrange = rgb("#e2725b")

#let T(x, y, body, size: 10pt, weight: "regular", style: "normal", ang: 0deg, fill: black) = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, fill: fill, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// Catmull-Rom 样条采样：把少量控制点变成平滑折线（用于卡通生物外轮廓）
#let cr(pts, closed: false, n: 8) = {
  let out = ()
  let m = pts.len()
  let rng = if closed { range(m) } else { range(m - 1) }
  for i in rng {
    let p0 = if i == 0 { if closed { pts.at(m - 1) } else { pts.at(0) } } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = if i == m - 1 { if closed { pts.at(0) } else { pts.at(m - 1) } } else { pts.at(i + 1) }
    let p3 = if i + 2 >= m { if closed { pts.at(calc.rem(i + 2, m)) } else { pts.at(m - 1) } } else { pts.at(i + 2) }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  if not closed {
    out.push(pts.at(m - 1))
  }
  out
}

#let spline(pts, closed: false, fill: none, stroke: (paint: black, thickness: 1.4pt), n: 8) = {
  let sm = cr(pts, closed: closed, n: n)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), close: closed, fill: fill, stroke: stroke)
}

// ── 代表生物小图 ──────────────────────────────────────────────
// 0 腔肠动物：深蓝矮丘状岩礁上的 4 朵海葵状水螅体（浅青花瓣、青绿口盘，无黑描边）
#let anemone(cx, cy, R, petals, fillpet: rgb("#cfeaee")) = {
  let pts = ()
  for i in range(petals * 2) {
    let a = -90deg + i * 180deg / petals
    let rad = if calc.even(i) { R } else { R * 0.50 }
    pts.push((cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fillpet, stroke: none)
  let pts2 = ()
  for i in range(petals * 2 - 4) {
    let a = -84deg + i * 180deg / (petals - 2)
    let rad = if calc.even(i) { R * 0.55 } else { R * 0.40 }
    pts2.push((cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
  }
  draw.line(..pts2.map(p => P(p.at(0), p.at(1))), close: true, fill: cTeal, stroke: none)
}
#let ill-coelenterata() = {
  spline(
    ((212, 848), (214, 834), (228, 820), (252, 811), (278, 814), (298, 826), (303, 842), (298, 850), (252, 852), (222, 851)),
    closed: true, fill: cMound, stroke: none,
  )
  anemone(252, 816, 26, 18)
  anemone(228, 832, 15, 12)
  anemone(260, 844, 14, 12)
  anemone(290, 834, 18, 14)
}
// 1 苔藓动物：乳黄色分叶状群体（后叶先画、前叶后画，椭圆分叶相互叠压）
#let ill-bryozoa() = {
  let lobe(cx, cy, rx, ry, ang) = {
    let pts = ()
    for i in range(24) {
      let a = i * 15deg
      let x = rx * calc.cos(a)
      let y = ry * calc.sin(a)
      pts.push((cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang)))
    }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: cCream, stroke: (paint: black, thickness: 1.6pt))
  }
  lobe(398, 803, 11, 13, 10deg)
  lobe(413, 806, 10, 14, 20deg)
  lobe(425, 819, 10, 13, 35deg)
  lobe(387, 817, 11, 13, -25deg)
  lobe(403, 827, 14, 14, 10deg)
  lobe(418, 834, 11, 12, -15deg)
}
// 2 纽虫：细长乳黄色带状体，头端有一深色眼点
#let ill-nemertea() = {
  let path = ((534, 863), (535, 842), (537, 820), (541, 802), (550, 790), (560, 786))
  let sp = cr(path, closed: false, n: 10)
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 6.2pt, cap: "round", join: "round"))
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: cCream, thickness: 4.4pt, cap: "round", join: "round"))
  draw.circle(P(559, 787), radius: 2.6 * u, fill: black, stroke: none)
}
// 3 棘皮动物：淡蓝色五角海星，中央同心色环
#let ill-echinodermata() = {
  let cx = 699
  let cy = 818
  let pts = ()
  for i in range(10) {
    let a = -90deg + i * 36deg
    let rad = if calc.even(i) { 43 } else { 21 }
    pts.push((cx + rad * calc.cos(a), cy + rad * calc.sin(a)))
  }
  let sm = cr(pts, closed: true, n: 6)
  draw.line(..sm.map(p => P(p.at(0), p.at(1))), close: true, fill: cStar, stroke: (paint: black, thickness: 1.3pt, join: "round"))
  draw.circle(P(cx, cy), radius: 15.5 * u, fill: black, stroke: none)
  draw.circle(P(cx, cy), radius: 12.4 * u, fill: cGold, stroke: none)
  draw.circle(P(cx, cy), radius: 8.8 * u, fill: black, stroke: none)
  draw.circle(P(cx, cy), radius: 6.0 * u, fill: cOrange, stroke: none)
  draw.circle(P(cx, cy), radius: 2.2 * u, fill: cGold, stroke: none)
}
// 4 环节动物：青绿色波状蠕虫，体中线有深色点线
#let ill-annelida() = {
  let path = (
    (819, 776), (813, 790), (823, 805), (845, 802), (863, 783),
    (877, 800), (870, 818), (853, 825), (862, 842), (845, 845),
    (827, 853), (820, 867), (811, 870),
  )
  let sp = cr(path, closed: false, n: 10)
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 5.0pt, cap: "round", join: "round"))
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: cTeal, thickness: 3.4pt, cap: "round", join: "round"))
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#2d6f6b"), thickness: 0.9pt, dash: (1.4pt, 1.4pt), cap: "round"))
}
// 5 节肢动物：青绿蟹（一对螯、带柄眼、三对白色步足）
#let ill-arthropoda() = {
  let cx = 994
  let cy = 831
  // 步足：黑粗线 + 白细线形成白足黑边；每侧三条，向外下弯
  let legs = (
    ((962, 826), (946, 824), (933, 838)),
    ((964, 840), (946, 844), (937, 858)),
    ((970, 850), (956, 858), (950, 871)),
    ((1026, 826), (1042, 824), (1055, 838)),
    ((1024, 840), (1042, 844), (1051, 858)),
    ((1018, 850), (1032, 858), (1038, 871)),
  )
  for lg in legs {
    let sp = cr(lg, closed: false, n: 8)
    draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 3.4pt, cap: "round", join: "round"))
    draw.line(..sp.map(p => P(p.at(0), p.at(1))), stroke: (paint: white, thickness: 2.0pt, cap: "round", join: "round"))
  }
  // 眼柄与眼球（黑色圆环 + 白底黑瞳）
  draw.line(P(987, 816), P(987, 810), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(1001, 816), P(1001, 810), stroke: (paint: black, thickness: 2.4pt))
  draw.circle(P(982, 801), radius: 7.2 * u, fill: white, stroke: (paint: black, thickness: 1.6pt))
  draw.circle(P(1006, 801), radius: 7.2 * u, fill: white, stroke: (paint: black, thickness: 1.6pt))
  draw.circle(P(982, 801), radius: 3.0 * u, fill: black, stroke: none)
  draw.circle(P(1006, 801), radius: 3.0 * u, fill: black, stroke: none)
  // 螯（左右各一：向外上方举起的大弯钳 + 内侧小钳尖 + 白色关节）
  for s in (-1, 1) {
    let bx = cx + s * 36
    // 大钳指（向上弯的粗大钳）
    spline(
      ((bx + s * 12, cy - 6), (bx + s * 22, cy - 16), (bx + s * 27, cy - 32), (bx + s * 18, cy - 44), (bx + s * 4, cy - 44), (bx - s * 3, cy - 34), (bx - s * 1, cy - 20), (bx + s * 2, cy - 8)),
      closed: true, fill: cTeal, stroke: (paint: black, thickness: 1.6pt),
    )
    // 小钳尖（白色，张开的对侧钳指）
    spline(
      ((bx - s * 4, cy - 30), (bx + s * 3, cy - 31), (bx + s * 11, cy - 25), (bx + s * 8, cy - 18), (bx - s * 2, cy - 20)),
      closed: true, fill: white, stroke: (paint: black, thickness: 1.5pt),
    )
    // 白色关节
    spline(
      ((bx - s * 8, cy - 7), (bx, cy - 5), (bx + s * 4, cy + 4), (bx - s * 4, cy + 7), (bx - s * 12, cy + 1)),
      closed: true, fill: white, stroke: (paint: black, thickness: 1.5pt),
    )
  }
  // 头胸甲（上圆下平的梯形，黑色描边）
  spline(
    ((cx - 35, cy + 14), (cx - 35, cy - 4), (cx - 27, cy - 16), (cx, cy - 19), (cx + 27, cy - 16), (cx + 35, cy - 4), (cx + 35, cy + 14), (cx, cy + 16)),
    closed: true, fill: cTeal, stroke: (paint: black, thickness: 1.6pt),
  )
}
// 6 软体动物：张开的蓝色贻贝，上壳深蓝带高光、下壳白色内面、乳黄色斧足
#let ill-mollusca() = {
  // 下壳（张开，白底淡蓝内面，深蓝厚边）
  spline(
    ((1102, 832), (1130, 838), (1168, 836), (1188, 822), (1190, 812), (1182, 836), (1158, 851), (1126, 853), (1106, 846)),
    closed: true, fill: rgb("#d8edf2"), stroke: (paint: black, thickness: 1.6pt),
  )
  draw.line(P(1108, 848), P(1128, 852), P(1158, 849), P(1180, 836), stroke: (paint: cMound, thickness: 2.2pt, cap: "round", join: "round"))
  // 斧足（乳黄色，位于下壳内、上壳右下方）
  spline(
    ((1132, 833), (1148, 826), (1168, 825), (1184, 831), (1180, 843), (1158, 850), (1136, 846)),
    closed: true, fill: cCream, stroke: (paint: black, thickness: 1.6pt),
  )
  draw.line(P(1142, 835), P(1160, 833), P(1176, 838), stroke: (paint: black, thickness: 1.0pt, cap: "round"))
  // 上壳（蓝色，覆盖在左上方，黑色厚边 + 深蓝内带 + 白色高光）
  spline(
    ((1095, 836), (1097, 816), (1111, 799), (1136, 788), (1164, 785), (1181, 790), (1185, 802), (1172, 812), (1148, 826), (1118, 842), (1102, 846)),
    closed: true, fill: cBlue, stroke: (paint: black, thickness: 1.8pt),
  )
  spline(
    ((1105, 829), (1108, 816), (1122, 804), (1142, 797), (1162, 795), (1174, 798), (1172, 806), (1156, 816), (1134, 829), (1114, 836)),
    closed: true, fill: cMound, stroke: (paint: black, thickness: 1.2pt),
  )
  draw.line(P(1107, 833), P(1115, 819), P(1133, 808), stroke: (paint: white, thickness: 1.6pt, cap: "round", join: "round"))
}

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -11.48cm), fill: white, stroke: none)

  // ── 坐标轴 ───────────────────────────────────────────────────
  // 纵轴 x=145（y 23–755），横轴 y=755.5（x 86–1246）
  draw.line(P(145, 23), P(145, 757), stroke: (paint: black, thickness: 1.3pt))
  draw.line(P(86, 755.5), P(1246, 755.5), stroke: (paint: black, thickness: 1.3pt))

  // 纵轴刻度：0–20，每 2 一格（间距 73.2px）
  for k in range(11) {
    let y = 755.5 - k * 73.2
    draw.line(P(100, y), P(145, y), stroke: (paint: black, thickness: 1.2pt))
    let lab = str(k * 2)
    T(if lab.len() == 2 { 86 } else { 93 }, y, lab, size: 11pt, weight: "bold")
  }
  T(21, 400, [物种数], size: 12pt, weight: "bold", ang: -90deg)

  // ── 柱状图（7 个分类组）────────────────────────────────────────
  // 每组：(红柱顶 y, 蓝柱顶 y, 纲名, 文本中心 y)
  let groups = (
    (685, 720, [Coelenterata], 1000),
    (716, -1, [Bryozoa], 956),
    (685, 722, [Nemertea], 974),
    (685, 685, [Echinodermata], 1018),
    (277, 391, [Annelida], 965),
    (277, 427, [Arthropoda], 976),
    (30, 433, [Mollusca], 965),
  )
  for (i, g) in groups.enumerate() {
    let x = 221 + i * 147
    // 1923 年（红）
    draw.rect(P(x, g.at(0)), P(x + 38, 755.5), fill: cRed, stroke: (paint: black, thickness: 1.2pt))
    // 1936 年（蓝）；苔藓动物无柱，以短横线表示 0
    if g.at(1) > 0 {
      draw.rect(P(x + 38, g.at(1)), P(x + 76, 755.5), fill: cBlue, stroke: (paint: black, thickness: 1.2pt))
    } else {
      draw.line(P(x + 47, 741), P(x + 67, 741), stroke: (paint: black, thickness: 1.6pt))
    }
    // 纲名（逆时针旋转 90°，斜体），位于对应组下方
    T(x + 34, g.at(3), g.at(2), size: 9.6pt, style: "italic", ang: -90deg)
  }

  // ── 图例 ─────────────────────────────────────────────────────
  draw.rect(P(224, 38), P(266, 80), fill: cRed, stroke: (paint: black, thickness: 1.2pt))
  T(318, 59, [1923], size: 11.5pt, weight: "bold")
  draw.rect(P(224, 104), P(266, 146), fill: cBlue, stroke: (paint: black, thickness: 1.2pt))
  T(318, 125, [1936], size: 11.5pt, weight: "bold")

  // ── 各纲代表生物小图 ─────────────────────────────────────────
  ill-coelenterata()
  ill-bryozoa()
  ill-nemertea()
  ill-echinodermata()
  ill-annelida()
  ill-arthropoda()
  ill-mollusca()
})
