// =====================================================================
// 图 5.3  单殖吸虫四种生活史路径（a–d）示意图
// 工作坐标 1568 x 1289（对应原图 1670 x 1373 的比例布局）；
// 左上原点，y 向下。青色圆 = 水中阶段；米色圆 = 鱼体表（鳃/皮肤）阶段；
// 紫色 = 鱼体内（膀胱/泄殖腔）阶段；灰环 = 膀胱/体腔环境。
// 实线箭头 = 主要路径；虚线箭头 = 替代路径；下方为图例。
// =====================================================================
#set page(width: 18cm, height: 14.796cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1568
#let H = 1289
#let u = 18cm / W
#let px = u
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, anchor: "center", bold: false) = draw.content(
  P(x, y), text(size: size, weight: if bold { "bold" } else { "regular" }, body), anchor: anchor)
#let circ(x, y, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 1pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1.6pt + rgb("#1e1e1e"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1.6pt + rgb("#1e1e1e")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 小鱼（褐色，朝右）
#let fishf(x, y, sc: 1.0) = {
  let tr(dx, dy) = (x + dx * sc, y + dy * sc)
  // 尾鳍（左）
  let tail = (tr(-118, -34), tr(-150, -54), tr(-172, -46), tr(-176, 0), tr(-170, 44), tr(-148, 48), tr(-118, 28))
  blob(tail, fill: rgb("#a8784e"), stroke: none)
  // 背鳍
  let dorsal = (tr(-40, -42), tr(-14, -66), tr(22, -62), tr(36, -44))
  blob(dorsal, fill: rgb("#a8784e"), stroke: none)
  // 臀鳍
  let anal = (tr(-32, 38), tr(-8, 54), tr(18, 50), tr(26, 38))
  blob(anal, fill: rgb("#a8784e"), stroke: none)
  // 躯干
  let body = (tr(-130, -20), tr(-80, -46), tr(0, -52), tr(70, -44), tr(120, -22), tr(138, 0), tr(122, 22), tr(70, 42), tr(0, 48), tr(-80, 42), tr(-130, 22))
  blob(body, fill: rgb("#a8784e"), stroke: none)
  // 胸鳍
  let pec = (tr(34, 6), tr(16, 26), tr(-8, 32), tr(-2, 12))
  blob(pec, fill: rgb("#94683e"), stroke: none)
  // 眼
  circ(tr(88, -8).at(0), tr(88, -8).at(1), 6 * sc, fill: rgb("#3e2e1e"))
  // 体侧浅带
  curve((tr(-90, 0), tr(-10, -8), tr(70, 0), tr(108, 6)), stroke: 10pt * sc + rgb("#b98a5e").transparentize(40%))
}
// 虫体（长梭形，粉红，内部点状，端部带后吸器）
#let worm(cx, cy, len, wid, ang, col: rgb("#eeb0a8"), dark: rgb("#7a3a34"), haptor: true, dots: 14) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + dx * calc.cos(r) - dy * calc.sin(r), cy + dx * calc.sin(r) + dy * calc.cos(r))
  let L = len / 2
  let Wd = wid / 2
  let wpts = (tr(-L, 0), tr(-L + 0.22 * L, -Wd * 0.7), tr(-0.1 * L, -Wd), tr(0.55 * L, -Wd * 0.95), tr(L, -Wd * 0.35), tr(L + Wd * 0.1, 0), tr(L, Wd * 0.35), tr(0.55 * L, Wd * 0.95), tr(-0.1 * L, Wd), tr(-L + 0.22 * L, Wd * 0.7))
  blob(wpts, fill: col, stroke: 1.8pt + dark)
  // 前端轻微分叶（头器）
  curve(((tr(-L + 4, -Wd * 0.3)), (tr(-L - 6, 0)), (tr(-L + 4, Wd * 0.3))), stroke: 1.8pt + dark)
  // 内部点（卵黄/睾丸等）
  for k in range(dots) {
    let t = (k + 0.5) / dots - 0.5
    let side = if calc.rem(k, 2) == 0 { -1 } else { 1 }
    let p = tr(t * len * 0.72, side * Wd * 0.42 * (0.6 + 0.4 * calc.rem(k * 7, 5) / 5))
    circ(p.at(0), p.at(1), 3.2, fill: dark)
  }
  // 中央管状结构（肠/子宫示意）
  curve(((tr(-L * 0.55, 0)), (tr(-L * 0.1, -Wd * 0.12)), (tr(L * 0.35, 0)), (tr(L * 0.6, 0))), stroke: 2pt + dark.transparentize(20%))
  if haptor {
    // 后吸器（端部小扇，带钩）
    let hp = tr(L + Wd * 0.25, 0)
    ell(hp.at(0), hp.at(1), Wd * 0.62, Wd * 0.86, fill: col, stroke: dark, sw: 1.6pt, angle: ang)
    for k in range(5) {
      let a2 = r + (k - 2) * 0.38
      let bx = hp.at(0) + calc.cos(a2) * Wd * 0.5
      let by = hp.at(1) + calc.sin(a2) * Wd * 0.5
      curve(((bx, by), (bx + calc.cos(a2) * 10, by + calc.sin(a2) * 10), (bx + calc.cos(a2 + 0.5) * 14, by + calc.sin(a2 + 0.5) * 14)), stroke: 2pt + dark)
    }
  }
}
// 虫卵（小椭圆 + 细丝）
#let eg(fx, fy, ang, rx: 15, ry: 21) = {
  ell(fx, fy, rx, ry, fill: rgb("#f2b8b0"), stroke: rgb("#7a3a34"), sw: 1.6pt, angle: ang)
  ell(fx, fy, rx * 0.5, ry * 0.55, fill: rgb("#fbe0dc"), stroke: rgb("#a85a54"), sw: 1pt, angle: ang)
  let r = ang / 1deg * calc.pi / 180
  let bx = fx + calc.cos(r) * ry
  let by = fy + calc.sin(r) * ry
  curve(((bx, by), (bx + 8, by + 8), (bx - 4, by + 16), (bx + 10, by + 24), (bx + 2, by + 34)), stroke: 1.6pt + rgb("#7a3a34"))
  curve(((fx + calc.cos(r - 1.57) * rx, fy + calc.sin(r - 1.57) * rx), (fx + calc.cos(r - 1.57) * rx + 8, fy + calc.sin(r - 1.57) * rx + 4)), stroke: 1.5pt + rgb("#7a3a34"))
}
// 纤毛幼虫（oncomiracidium）：密生纤毛的椭圆 + 后部钩
#let onco(cx, cy, ang) = {
  let r = ang / 1deg * calc.pi / 180
  let tr(dx, dy) = (cx + dx * calc.cos(r) - dy * calc.sin(r), cy + dx * calc.sin(r) + dy * calc.cos(r))
  ell(cx, cy, 22, 30, fill: rgb("#eeb0a8"), stroke: rgb("#7a3a34"), sw: 1.6pt, angle: ang)
  for k in range(14) {
    let t = (k / 14 - 0.5) * 2
    for side in (-1, 1) {
      let p = tr(side * 26, t * 26)
      let q = tr(side * 34, t * 30 + side * 2)
      draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: 1.6pt + rgb("#7a3a34"))
    }
    let p = tr(t * 20, -34)
    let q = tr(t * 22, -42)
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: 1.6pt + rgb("#7a3a34"))
  }
  let h0 = tr(0, 30)
  let h1 = tr(0, 42)
  draw.line(P(h0.at(0), h0.at(1)), P(h0.at(0) + calc.cos(r + 1.57) * 8, h0.at(1) + calc.sin(r + 1.57) * 8), stroke: 1.8pt + rgb("#7a3a34"))
  draw.line(P(h0.at(0), h0.at(1)), P(h0.at(0) - calc.cos(r + 1.57) * 8, h0.at(1) - calc.sin(r + 1.57) * 8), stroke: 1.8pt + rgb("#7a3a34"))
  for p in ((-8, 8), (8, 14), (-10, -8), (6, -14), (0, 0)) {
    let q = tr(p.at(0), p.at(1))
    circ(q.at(0), q.at(1), 3.4, fill: rgb("#7a3a34"))
  }
  circ(h1.at(0), h1.at(1), 4, fill: rgb("#7a3a34"))
}
// 小箭头（沿路径，黑色实心三角头；dashed 为灰色虚线）
#let arr(pts, dashed: false, sw: 2.6pt, col: rgb("#1e1e1e"), head: 12) = {
  let sm = smooth(pts, closed: false, n: 12)
  let a = sm.at(sm.len() - 1)
  let b = sm.at(sm.len() - 4)
  let ang = calc.atan2(a.at(1) - b.at(1), a.at(0) - b.at(0)) / 1rad
  if dashed {
    for k in range(int((sm.len() - 3) / 3)) {
      let p = sm.at(k * 3)
      let q = sm.at(k * 3 + 1)
      draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: 3.4pt + col)
    }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 3pt + col)
  } else {
    draw.line(..sm.slice(0, sm.len() - 1).map(p => P(p.at(0), p.at(1))), stroke: sw + col)
  }
  draw.line(
    P(a.at(0), a.at(1)),
    P(a.at(0) - calc.cos(ang * 1deg) * head - calc.sin(ang * 1deg) * head * 0.56, a.at(1) - calc.sin(ang * 1deg) * head + calc.cos(ang * 1deg) * head * 0.56),
    P(a.at(0) - calc.cos(ang * 1deg) * head + calc.sin(ang * 1deg) * head * 0.56, a.at(1) - calc.sin(ang * 1deg) * head - calc.cos(ang * 1deg) * head * 0.56),
    close: true, fill: col, stroke: none)
}
// 面板背景与圆
#let panel(x0, y0, x1, y1, ch) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 2.2pt + rgb("#1e1e1e"))
  T(x0 + 20, y0 + 36, [#ch], size: 13pt, bold: true, anchor: "west")
}
#let hostcircle(cx, cy, ro: 0, ri: 0, outer: rgb("#a8d8d0"), inner: rgb("#fbf5d8")) = {
  circ(cx, cy, ro, fill: outer, stroke: rgb("#7eb4ac"), sw: 1.6pt)
  circ(cx, cy, ri, fill: inner, stroke: rgb("#b8a878"), sw: 1.6pt)
}

#context canvas({
  draw.rect((0pt, 0pt), (18cm, -14.796cm), fill: white, stroke: none)

  // ===================== 面板 a =====================
  panel(8, 8, 768, 562, "a")
  fishf(160, 106, sc: 1.02)
  ell(272, 92, 17, 16, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  hostcircle(488, 322, ro: 220, ri: 164)
  curve(((276, 98), (320, 130), (360, 156)), stroke: 2.2pt + rgb("#1e1e1e"))
  curve(((262, 98), (268, 190), (292, 300), (324, 376)), stroke: 2.2pt + rgb("#1e1e1e"))
  // 各期
  worm(412, 200, 110, 34, -78deg, dots: 9)
  worm(530, 238, 152, 46, 86deg, dots: 12)
  worm(344, 378, 120, 40, -86deg, dots: 9)
  worm(438, 458, 108, 34, -96deg, dots: 9)
  eg(648, 216, 28deg, rx: 17, ry: 23)
  eg(668, 258, 36deg, rx: 16, ry: 22)
  onco(652, 404, -64deg)
  T(600, 332, [成虫], size: 11pt, bold: true)
  T(704, 200, [卵], size: 11pt, bold: true)
  // 旋转文字 Oncomiracidium
  draw.content(P(712, 420), rotate(-66deg, reflow: true, text(size: 11pt, weight: "bold", [钩球幼虫])), anchor: "center")
  // 箭头
  arr(((436, 176), (470, 158), (506, 162)))
  arr(((602, 172), (640, 182), (662, 200)))
  arr(((664, 292), (678, 320), (678, 348)))
  arr(((500, 486), (560, 498), (610, 484), (636, 462)))
  arr(((470, 490), (420, 498), (380, 480)))
  arr(((322, 440), (312, 380), (326, 330)))

  // ===================== 面板 b =====================
  panel(800, 8, 1560, 562, "b")
  fishf(952, 104, sc: 1.02)
  ell(1246, 88, 17, 16, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  hostcircle(1235, 302, ro: 220, ri: 168)
  curve(((1250, 94), (1218, 122), (1186, 150)), stroke: 2.2pt + rgb("#1e1e1e"))
  curve(((1236, 100), (1220, 220), (1206, 320), (1196, 430)), stroke: 2.2pt + rgb("#1e1e1e"))
  // Adult（粉红 + 深红折叠体）
  worm(1132, 240, 150, 56, -32deg, dots: 10)
  blob(((1150, 218), (1172, 196), (1204, 200), (1220, 226), (1244, 232), (1270, 212), (1292, 228), (1282, 260), (1250, 276), (1226, 258), (1200, 242), (1176, 256), (1156, 242)), fill: rgb("#c05058"), stroke: 1.8pt + rgb("#5e2028"))
  T(1120, 328, [成虫], size: 11pt, bold: true)
  // Juvenile（粉红 + 深红卷曲）
  worm(1352, 262, 160, 50, -62deg, dots: 10)
  blob(((1322, 286), (1310, 330), (1326, 366), (1352, 380), (1380, 366), (1402, 336), (1400, 306), (1378, 296), (1362, 330), (1342, 340), (1330, 314), (1338, 288)), fill: rgb("#c05058"), stroke: 1.8pt + rgb("#5e2028"))
  worm(1158, 406, 180, 52, -24deg, dots: 10)
  T(1310, 384, [幼体], size: 11pt, bold: true)
  // 箭头
  arr(((1178, 172), (1250, 160), (1322, 170)))
  arr(((1430, 322), (1458, 356), (1456, 396)))
  arr(((1398, 456), (1340, 484), (1272, 488)))
  arr(((1146, 476), (1196, 450), (1238, 430)))

  // ===================== 面板 c =====================
  panel(8, 578, 768, 1130, "c")
  fishf(160, 682, sc: 1.02)
  ell(272, 668, 17, 16, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  hostcircle(488, 982, ro: 198, ri: 160)
  curve(((276, 674), (320, 704), (362, 726)), stroke: 2.2pt + rgb("#1e1e1e"))
  curve(((262, 674), (266, 770), (292, 880), (330, 936)), stroke: 2.2pt + rgb("#1e1e1e"))
  // Adults：两虫 X 形交叉（布满红色斑点）
  worm(410, 760, 170, 58, -32deg, dots: 16)
  worm(476, 760, 170, 58, 32deg, dots: 16)
  for k in range(12) {
    circ(392 + calc.rem(k * 23, 80), 730 + calc.rem(k * 17, 60), 4, fill: rgb("#b84a50"))
  }
  T(492, 824, [成虫], size: 11pt, bold: true)
  // 左侧融合的双体（X 形暗红）
  worm(360, 936, 130, 44, -62deg, col: rgb("#e89a98"), dots: 8)
  worm(384, 940, 130, 44, 44deg, col: rgb("#e89a98"), dots: 8)
  // 底部融合双体（两条弯豆形）
  worm(450, 1046, 140, 44, -70deg, col: rgb("#eeb0a8"), dots: 8)
  worm(530, 1048, 150, 44, -58deg, col: rgb("#eeb0a8"), dots: 8)
  // 卵 + 长丝
  eg(596, 752, 10deg, rx: 20, ry: 28)
  curve(((608, 780), (650, 800), (634, 820), (610, 808), (630, 792), (668, 796), (690, 780)), stroke: 2.4pt + rgb("#e8a098"))
  eg(650, 776, 22deg, rx: 15, ry: 20)
  T(696, 706, [卵], size: 11pt, bold: true)
  // 纤毛幼虫
  onco(690, 962, 14deg)
  draw.content(P(736, 946), rotate(-72deg, reflow: true, text(size: 11pt, weight: "bold", [钩球幼虫])), anchor: "center")
  T(574, 898, [Diporpa], size: 11pt, bold: true)
  draw.content(P(430, 1078), text(size: 11pt, weight: "bold", [融合的 Diporpa]), anchor: "center")
  // 箭头
  arr(((340, 916), (350, 870), (396, 838)))
  arr(((520, 800), (590, 806), (638, 822)))
  arr(((652, 830), (672, 870), (680, 910)))
  arr(((690, 1024), (668, 1068), (628, 1084)))
  arr(((536, 1028), (500, 1004), (446, 992)))
  arr(((360, 998), (352, 978), (352, 958)))

  // ===================== 面板 d =====================
  panel(800, 578, 1560, 1130, "d")
  // 灰环 + 紫/米半圆内腔
  circ(1190, 870, 250, fill: rgb("#dedede"), stroke: rgb("#1e1e1e"), sw: 2pt)
  circ(1190, 870, 208, fill: rgb("#fbf5d8"), stroke: rgb("#1e1e1e"), sw: 1.8pt)
  // 上半紫色（膀胱/泄殖腔）
  let top-poly = ((1190, 870),)
  for k in range(37) {
    let a = (180 + k * 5) * calc.pi / 180
    top-poly.push((1190 + calc.cos(a) * 206, 870 + calc.sin(a) * 206))
  }
  draw.line(..top-poly.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dcd2ec"), stroke: 1.8pt + rgb("#1e1e1e"))
  draw.line(P(982, 870), P(1398, 870), stroke: 1.6pt + rgb("#1e1e1e"))
  // 宿主鱼：上（大）、左（小）、右下（小）
  fishf(1118, 690, sc: 0.82)
  ell(1130, 700, 15, 14, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  fishf(988, 866, sc: 0.55)
  ell(1000, 862, 11, 10, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  fishf(1340, 1042, sc: 0.55)
  ell(1352, 1042, 11, 10, fill: rgb("#f6ecdc"), stroke: rgb("#3e3e3e"), sw: 1.8pt)
  // 体内/体表阶段
  worm(1214, 802, 236, 62, -52deg, dots: 16)
  T(1310, 764, [成虫], size: 11pt, bold: true)
  worm(1168, 1006, 176, 46, -46deg, dots: 12)
  // 卵（右上 3 枚；左下 1 枚）
  eg(1384, 690, 18deg, rx: 18, ry: 24)
  eg(1412, 742, 28deg, rx: 17, ry: 23)
  eg(1420, 792, 34deg, rx: 16, ry: 22)
  eg(1024, 1066, 20deg, rx: 18, ry: 24)
  T(1446, 668, [卵], size: 11pt, bold: true)
  T(1002, 1110, [卵], size: 11pt, bold: true)
  // 纤毛幼虫（右、左）
  onco(1488, 900, 84deg)
  onco(966, 952, 96deg)
  draw.content(P(1528, 920), rotate(-76deg, reflow: true, text(size: 11pt, weight: "bold", [钩球幼虫])), anchor: "center")
  draw.content(P(894, 956), rotate(74deg, reflow: true, text(size: 11pt, weight: "bold", [钩球幼虫])), anchor: "center")
  // 箭头（实线）
  arr(((1128, 706), (1100, 760), (1120, 800), (1160, 812)))
  arr(((1290, 760), (1340, 728), (1360, 680), (1364, 650)))
  arr(((1404, 792), (1418, 822), (1430, 846)))
  arr(((1422, 912), (1400, 962), (1360, 1002)))
  arr(((1280, 1040), (1222, 1050), (1178, 1060)))
  arr(((1002, 1090), (960, 1076), (942, 1042), (944, 1018)))
  // 虚线（替代路径）
  arr(((1362, 1050), (1300, 1072), (1250, 1062)), dashed: true, col: rgb("#5e5e5e"))
  arr(((1016, 864), (990, 850), (974, 840)), dashed: true, col: rgb("#5e5e5e"))
  arr(((948, 942), (938, 906), (944, 880)), dashed: true, col: rgb("#5e5e5e"))
  arr(((938, 972), (940, 1000), (966, 1018)), dashed: true, col: rgb("#5e5e5e"))
  arr(((1484, 940), (1468, 986), (1440, 1010)), dashed: true, col: rgb("#5e5e5e"))
  arr(((1140, 780), (1100, 806), (1084, 830)), dashed: true, col: rgb("#5e5e5e"))

  // ===================== 图例 =====================
  draw.rect(P(14, 1142), P(86, 1212), fill: rgb("#fbf5d8"), stroke: 2pt + rgb("#3e3e3e"))
  draw.content(P(98, 1176), text(size: 9pt, weight: "bold", [宿主上的阶段（鳃/皮肤）]), anchor: "west")
  draw.rect(P(492, 1142), P(564, 1212), fill: rgb("#dcd2ec"), stroke: 2pt + rgb("#3e3e3e"))
  draw.content(P(568, 1176), text(size: 9pt, weight: "bold", [宿主体内阶段（膀胱/泄殖腔）]), anchor: "west")
  draw.rect(P(1146, 1142), P(1218, 1212), fill: rgb("#a8d8d0"), stroke: 2pt + rgb("#3e3e3e"))
  draw.content(P(1224, 1176), text(size: 9pt, weight: "bold", [水中阶段]), anchor: "west")
  // 主路径箭头
  arr(((120, 1258), (240, 1258), (300, 1258)), sw: 5pt, head: 22)
  T(330, 1258, [主要途径], size: 10pt, bold: true, anchor: "west")
  // 替代路径箭头
  arr(((820, 1258), (930, 1258), (990, 1258)), dashed: true, col: rgb("#1e1e1e"), head: 22)
  T(1018, 1258, [其他途径], size: 10pt, bold: true, anchor: "west")
})
