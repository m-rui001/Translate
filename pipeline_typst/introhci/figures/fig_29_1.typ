// ============================================================
// 图 29.1 —— 四格手绘插图：朴素物理、身体觉察与技能、
// 环境觉察与技能、社会觉察与技能（简笔线条重绘）
// 原图：figures/fig_29_1.png（1513×482 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1513
#let H = 482
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2a2a2a")
#let st = (paint: ink, thickness: 1.8pt, join: "round")
#let st2 = (paint: ink, thickness: 3.2pt, join: "round")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 14pt)

// 折线（闭合/开放）
#let path(pts, closed: false, stroke: st, fill: none) = {
  let ps = pts.map(((x, y)) => P(x, y))
  if closed {
    draw.line(..ps, fill: fill, stroke: stroke, close: true)
  } else {
    draw.line(..ps, stroke: stroke, join: "round")
  }
}
// 平滑曲线（Catmull-Rom 采样为折线）
#let smooth(pts, n: 10, closed: false) = {
  let out = ()
  let m = pts.len()
  let cnt = if closed { m } else { m - 1 }
  for i in range(cnt) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    if not closed and (i == 0 or i == m - 2) {
      if i == 0 { p0 = p1 } else { p3 = p2 }
    }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  if not closed { out.push(P(pts.last().at(0), pts.last().at(1))) }
  out
}
#let spline(pts, closed: false, stroke: st, fill: none) = {
  draw.line(..smooth(pts, closed: closed), fill: fill, stroke: stroke, close: closed)
}
// 苹果（s 为缩放）
#let apple(cx, cy, s: 1) = {
  let pts = ((0, -24), (18, -32), (34, -20), (38, 4), (26, 28), (0, 36), (-26, 28),
    (-38, 4), (-34, -20), (-18, -32))
  spline(pts.map(((x, y)) => (cx + x * s, cy + y * s)), closed: true, stroke: st, fill: white)
  path(((cx + 2 * s, cy - 28 * s), (cx + 8 * s, cy - 42 * s)))
  path(((cx + 8 * s, cy - 42 * s), (cx + 22 * s, cy - 44 * s)))
}
// 太阳
#let sun(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: st)
  for i in range(8) {
    let a = i * 45deg
    let ca = calc.cos(a)
    let sa = calc.sin(a)
    path(((cx + (r + 8) * ca, cy + (r + 8) * sa), (cx + (r + 26) * ca, cy + (r + 26) * sa)))
  }
}
// 树：树干 + 云状树冠 + 苹果
#let tree(cx, base, top, r) = {
  // 树干（上窄下宽）+ 根部
  path(((cx - 9, top + r * 0.7), (cx - 12, base - 8), (cx - 30, base), (cx - 10, base + 4),
    (cx + 12, base + 2), (cx + 28, base - 6), (cx + 12, base - 10), (cx + 10, top + r * 0.7)),
    closed: true, fill: white)
  // 树冠（波浪轮廓）
  let pts = ()
  for i in range(28) {
    let a = i / 28 * 360deg
    let rr = r * (1 + 0.10 * calc.sin(5 * a) + 0.05 * calc.sin(11 * a))
    pts.push((cx + rr * calc.cos(a), top + rr * calc.sin(a)))
  }
  spline(pts, closed: true, stroke: st, fill: white)
  // 树冠上的小苹果
  for (dx, dy) in ((-0.45, -0.2), (0.3, -0.5), (0.5, 0.25), (-0.2, 0.45), (0.05, 0.05)) {
    spline(range(10).map(i => {
      let a = i / 10 * 360deg
      (cx + dx * r + 7 * calc.cos(a), top + dy * r + 7 * calc.sin(a))
    }), closed: true, stroke: (paint: ink, thickness: 1.4pt), fill: white)
  }
}
// 简笔人（正面/侧面）：头 + 躯干 + 双腿
#let person(cx, top, h, facing: 1, eyes: true) = {
  let hr = h * 0.16
  // 头（带鼻子的轮廓）
  let hp = ((cx - hr * 0.8, top + hr * 1.6), (cx - hr, top + hr * 0.8), (cx - hr * 0.7, top + hr * 0.1),
    (cx, top - hr * 0.1), (cx + facing * hr * 0.7, top + hr * 0.15),
    (cx + facing * hr * 1.05, top + hr * 0.8), (cx + facing * hr * 0.8, top + hr * 1.0),
    (cx + facing * hr * 0.82, top + hr * 1.3), (cx + facing * hr * 0.5, top + hr * 1.55),
    (cx + facing * hr * 0.1, top + hr * 1.65), (cx - hr * 0.4, top + hr * 1.9))
  spline(hp, closed: true, stroke: st, fill: white)
  if eyes {
    draw.circle(P(cx - facing * hr * 0.25, top + hr * 0.85), radius: hr * 0.22 * u, fill: white, stroke: (paint: ink, thickness: 1.5pt))
    draw.circle(P(cx + facing * hr * 0.4, top + hr * 0.85), radius: hr * 0.22 * u, fill: white, stroke: (paint: ink, thickness: 1.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 第 1 格：Naïve Physics =================
  draw.rect(P(6, 10), P(370, 375), fill: white, stroke: st)
  apple(215, 100, s: 1.1)
  // 苹果上方的下落线（4 条竖线）
  for (xx) in (188, 203, 218, 233) {
    path(((xx, 18), (xx + 3, 40), (xx - 2, 62), (xx + 2, 78)))
  }
  // 侧面人头与肩（朝右）
  person(205, 170, 235, facing: 1, eyes: true)
  // 肩部轮廓
  spline(((78, 375), (90, 348), (150, 334), (218, 340), (262, 352), (300, 375)),
    stroke: st, fill: white)
  draw.line(P(300, 375), P(300, 376), stroke: st)

  // ================= 第 2 格：Body Awareness & Skills =================
  draw.rect(P(388, 10), P(750, 375), fill: white, stroke: st)
  // 躯干（半身）
  spline(((408, 375), (425, 320), (455, 260), (500, 225), (565, 218), (610, 235),
    (630, 285), (640, 335), (655, 375)), stroke: st, fill: white)
  // 头部（朝右，双椭圆眼）
  let hp2 = ((480, 130), (492, 100), (530, 84), (575, 86), (605, 104), (618, 130),
    (638, 150), (618, 164), (615, 180), (600, 194), (560, 202), (520, 196), (492, 170))
  spline(hp2, closed: true, stroke: st, fill: white)
  draw.circle(P(553, 146), radius: 13 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  draw.circle(P(593, 146), radius: 13 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
  // 左臂：肩 → 肘 → 头顶
  path(((500, 228), (440, 160), (520, 92)))
  spline(((520, 92), (540, 78), (562, 84), (570, 98)), stroke: st, fill: white)
  // 右臂：肩 → 肘 → 手持苹果
  path(((600, 228), (640, 250), (665, 215)))
  spline(((655, 208), (668, 196), (680, 206), (675, 222)), stroke: st, fill: white)
  apple(640, 155, s: 0.95)

  // ================= 第 3 格：Environment Awareness & Skills =================
  draw.rect(P(768, 10), P(1128, 375), fill: white, stroke: st)
  // 地平线与草地
  spline(((770, 258), (810, 250), (850, 256), (900, 248), (950, 254), (1000, 250),
    (1060, 256), (1126, 252)), stroke: st)
  tree(830, 300, 102, 72)
  sun(1042, 62, 20)
  // 站立的人（朝右，一手举苹果）
  person(908, 145, 140, facing: 1, eyes: true)
  spline(((884, 232), (878, 262), (884, 300), (870, 322)), stroke: st, fill: none)
  spline(((924, 232), (934, 266), (930, 300), (944, 322)), stroke: st, fill: none)
  // 双腿
  path(((884, 300), (874, 342), (866, 344)))
  path(((920, 300), (928, 344), (944, 342)))
  // 举起苹果的手臂
  path(((928, 240), (950, 228), (952, 200)))
  apple(948, 180, s: 0.7)

  // ================= 第 4 格：Social Awareness & Skills =================
  draw.rect(P(1146, 10), P(1506, 375), fill: white, stroke: st)
  // 远处树与地平线
  tree(1190, 260, 100, 62)
  spline(((1148, 238), (1220, 232), (1280, 240), (1350, 234), (1420, 242), (1504, 236)), stroke: st)
  sun(1418, 54, 18)
  // 左侧挥手的人
  person(1216, 132, 112, facing: 1, eyes: true)
  // 躯干与腿
  spline(((1192, 200), (1188, 240), (1196, 270)), stroke: st)
  spline(((1232, 200), (1238, 236), (1234, 270)), stroke: st)
  path(((1196, 270), (1190, 288), (1204, 292)))
  path(((1234, 270), (1240, 288), (1252, 286)))
  // 举起挥手的手臂 + 挥手弧线
  path(((1208, 205), (1178, 180), (1185, 128)))
  for (k) in range(3) {
    path(((1170 - k * 6, 120 + k * 4), (1178 - k * 8, 112 + k * 4)))
  }
  // 另一手拿小苹果
  path(((1232, 210), (1250, 232), (1258, 246)))
  apple(1258, 252, s: 0.45)
  // 右侧两个人（其中一人举手）
  person(1392, 250, 100, facing: -1, eyes: true)
  spline(((1368, 308), (1366, 340), (1372, 360)), stroke: st)
  spline(((1408, 308), (1412, 340), (1410, 360)), stroke: st)
  path(((1398, 300), (1408, 268), (1402, 246)))
  person(1458, 268, 92, facing: -1, eyes: false)
  spline(((1438, 322), (1438, 348), (1442, 362)), stroke: st)
  spline(((1470, 322), (1472, 348), (1468, 362)), stroke: st)

  // ================= 底部说明文字 =================
  let cap(x, y1, y2) = {
    draw.content(P(x, y1), anchor: "center", text(size: 14pt)[#y1])
  }
  draw.content(P(188, 418), anchor: "center", text(size: 14pt)[朴素物理])
  draw.content(P(570, 418), anchor: "center", text(size: 14pt)[身体觉察])
  draw.content(P(570, 458), anchor: "center", text(size: 14pt)[与技能])
  draw.content(P(948, 418), anchor: "center", text(size: 14pt)[环境])
  draw.content(P(948, 458), anchor: "center", text(size: 14pt)[觉察与技能])
  draw.content(P(1326, 418), anchor: "center", text(size: 14pt)[社会觉察])
  draw.content(P(1326, 458), anchor: "center", text(size: 14pt)[与技能])
}, length: 1cm)
