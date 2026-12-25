// ── 图 6.8 舌形虫（Pentastomida，五口虫）整体解剖示意 ─────────────────────
// 原图 1100×1276：纺锤形分节虫体，标出钩（Hooks）、口（Mouth）、肠（Enteron）、
// 受精囊（Seminal receptacle）、卵巢（Ovary）、阴道（Vagina）、肛门（Anus）。
// 体表环纹以手绘分段色带 + 弧线表现，内部器官逐一按原图位置绘制。
#set page(width: 14.6cm, height: 16.84cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1100
#let H = 1276
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 15pt, fill: black, anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -16.24cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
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
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2e1e") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let lead(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(x2, y2), radius: 5 * u, fill: black, stroke: none)
  }

  // ── 体宽函数：按 y 插值半宽（手绘控制点）──────────────────────
  let ys = (18, 40, 80, 140, 220, 320, 420, 520, 620, 720, 820, 920, 1020, 1120, 1200, 1250, 1268)
  let hs = (10, 58, 92, 128, 165, 188, 190, 176, 160, 142, 122, 102, 82, 62, 42, 24, 8)
  let hw = y => {
    for i in range(0, ys.len() - 1) {
      if y >= ys.at(i) and y <= ys.at(i + 1) {
        let t = (y - ys.at(i)) / (ys.at(i + 1) - ys.at(i))
        return hs.at(i) + (hs.at(i + 1) - hs.at(i)) * t
      }
    }
    return 8
  }
  let cx = 535

  // ── 体表：30 条环带（交替明暗 + 弧线边界）──────────────────────
  {
    let n = 30
    let y0 = 46; let y1 = 1258
    let dy = (y1 - y0) / n
    let arc(yy, w, drop) = {
      let pts = ()
      for i in range(0, 17) {
        let t = i / 16
        let xx = cx + w * (2 * t - 1)
        let yy2 = yy + drop * (1 - (2 * t - 1) * (2 * t - 1)) + 5 * (2 * t - 1)
        pts.push((xx, yy2))
      }
      pts
    }
    // 环带填充
    for k in range(0, n) {
      let ya = y0 + k * dy; let yb = y0 + (k + 1) * dy
      let wa = hw(ya); let wb = hw(yb)
      let top = arc(ya, wa, 8)
      let bot = arc(yb, wb, 8)
      // 闭合：上弧正向 + 下弧反向
      let poly = top + bot.rev()
      draw.line(close: true, fill: if calc.rem(k, 2) == 0 { rgb("#d8b574") } else { rgb("#d0ad6a") }, stroke: none, ..poly.map(p => P(p.at(0), p.at(1))))
    }
    // 环带边界弧线
    for k in range(0, n + 1) {
      let yy = y0 + k * dy
      let w = hw(yy)
      let a = arc(yy, w, 8)
      draw.line(..a.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#8a6838"), thickness: 1.3pt))
      // 上缘高光
      let a2 = arc(yy + 5, w - 4, 8)
      draw.line(..a2.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#f0d8a0a0"), thickness: 0.9pt))
    }
    // 体侧阴影（左右边缘半透明暗带）
    let leftEdge = ()
    let rightEdge = ()
    for y in range(40, 1260, step: 20) {
      let w = hw(y)
      leftEdge.push((cx - w + 8, y))
      rightEdge.push((cx + w - 8, y))
    }
    for y in range(40, 1260, step: 20) {
      let w = hw(y)
      draw.circle(P(cx - w + 26, y), radius: (22 * u, 12 * u), fill: rgb("#6a4a2020"), stroke: none)
      draw.circle(P(cx + w - 26, y), radius: (22 * u, 12 * u), fill: rgb("#6a4a2020"), stroke: none)
    }
    // 体中央高光
    for y in range(120, 1150, step: 60) {
      let w = hw(y)
      draw.circle(P(cx, y), radius: (w * 0.45 * u, 34 * u), fill: rgb("#f4e2b028"), stroke: none)
    }
    // 外轮廓描边
    let outline = ()
    for y in range(18, 1268, step: 10) { outline.push((cx - hw(y), y)) }
    for y in range(1268, 18, step: -10) { outline.push((cx + hw(y), y)) }
    draw.line(close: true, fill: none, stroke: (paint: rgb("#5a3e1e"), thickness: 1.8pt), ..outline.map(p => P(p.at(0), p.at(1))))
    // 顶端两个小乳突（口部所在）
    draw.circle(P(cx - 26, 20), radius: 9 * u, fill: rgb("#d0ae72"), stroke: (paint: rgb("#5a3e1e"), thickness: 1.4pt))
    draw.circle(P(cx + 24, 16), radius: 10 * u, fill: rgb("#d0ae72"), stroke: (paint: rgb("#5a3e1e"), thickness: 1.4pt))
  }

  // ── 钩（Hooks）：口两侧 2 对深色弯钩 ──────────────────────────
  {
    let hook(x, y, dx, dy, flip: 1) = {
      curve(((x, y), (x + dx * 0.6, y + dy * 0.2), (x + dx, y + dy * 0.75), (x + dx * 0.55, y + dy)), th: 7pt, col: "#1a3a3a", n: 10)
      curve(((x, y), (x + dx * 0.6, y + dy * 0.2), (x + dx, y + dy * 0.75), (x + dx * 0.55, y + dy)), th: 3.6pt, col: "#5a9a94", n: 10)
    }
    hook(486, 42, -34, 40)
    hook(466, 58, -26, 36)
    hook(560, 40, 30, 40)
    hook(578, 56, 22, 34)
  }

  // ── 口（Mouth）：顶端中央开口 ──────────────────────────────────
  draw.circle(P(545, 30), radius: (12 * u, 8 * u), fill: rgb("#3a2a18"), stroke: (paint: rgb("#1a120a"), thickness: 1.6pt))

  // ── 肠（Enteron）：自口至肛门的蓝灰色外管 + 橄榄色食物管 ────────
  {
    let pw = ((545, 44), (538, 120), (540, 220), (546, 320), (552, 400), (548, 470), (542, 540), (538, 620), (535, 700), (535, 790), (538, 880), (542, 970), (548, 1060), (556, 1140), (562, 1210), (565, 1250))
    // 外管（蓝灰色）
    curve(pw, th: 22pt, col: "#243e4a", n: 12)
    curve(pw, th: 17pt, col: "#6e96a6", n: 12)
    // 内腔（橄榄褐色食物管）
    let pw2 = ((545, 50), (537, 130), (538, 230), (544, 330), (550, 410), (545, 480), (539, 550), (535, 630), (532, 700), (532, 790), (535, 880), (539, 970), (545, 1060), (553, 1140), (559, 1210), (562, 1248))
    curve(pw2, th: 12pt, col: "#4a4222", n: 12)
    curve(pw2, th: 8.5pt, col: "#6a6238", n: 12)
    curve(pw2, th: 2.0pt, col: "#9a9050", n: 12)
    // 肠内横向皱褶（短弧线）
    for j in range(0, 22) {
      let yy = 90 + j * 52
      let k = if yy < 700 { 0 } else { 0 }
      line(cx - 4, yy, cx + 9, yy + 2, th: 1.0pt, col: "#3a3418")
    }
  }

  // ── 受精囊（Seminal receptacle）：肠左侧的粉红细点囊 ──────────────
  {
    let sr = ((452, 250), (478, 238), (496, 258), (500, 310), (503, 380), (503, 460), (497, 530), (483, 562), (462, 566), (447, 548), (438, 490), (432, 410), (432, 330), (438, 276))
    // 外膜（蓝灰色）
    draw.line(close: true, fill: rgb("#8a6a5a"), stroke: (paint: rgb("#243e4a"), thickness: 6.5pt), ..cr(sr, n: 10))
    draw.line(close: true, fill: rgb("#e8c4b0"), stroke: (paint: rgb("#3e5a66"), thickness: 1.8pt), ..cr(sr, n: 10))
    // 内部细密颗粒（手绘点阵）
    for j in range(0, 190) {
      let yy = 256 + calc.rem(j * 23, 296)
      let xx = 442 + calc.rem(j * 37, 58)
      let w = 24 * calc.sin((yy - 240) / 330 * 3.14) + 4
      if calc.abs(xx - 468) < w {
        draw.circle(P(xx, yy), radius: 1.8 * u, fill: rgb("#b08070"), stroke: none)
      }
    }
    // 边缘暗影
    curve(((452, 258), (440, 330), (436, 430), (444, 520), (460, 556)), th: 2.2pt, col: "#9a6a5a")
  }

  // ── 卵巢（Ovary）：肠右侧的盘曲粉白细管 ────────────────────────
  {
    // 先画蓝灰外膜带，再画粉白管
    let loops = ((604, 250, 14, 22), (592, 300, 14, 22), (604, 350, 14, 22), (592, 400, 14, 22), (604, 450, 14, 22), (592, 500, 14, 22), (604, 550, 14, 22), (590, 600, 14, 22), (600, 650, 14, 20), (592, 690, 12, 16))
    // 连续管：相邻环之间用短弧连接
    for (ex, ey, rx, ry) in loops {
      draw.circle(P(ex, ey), radius: (rx * u, ry * u), fill: none, stroke: (paint: rgb("#3e5a66"), thickness: 12pt))
      draw.circle(P(ex, ey), radius: (rx * u, ry * u), fill: none, stroke: (paint: rgb("#f0d8cc"), thickness: 8pt))
      draw.circle(P(ex, ey), radius: (rx * u, ry * u), fill: none, stroke: (paint: rgb("#c8a898"), thickness: 1.4pt))
    }
    curve(((604, 228), (600, 252), (592, 300), (604, 350), (592, 400), (604, 450), (592, 500), (604, 550), (590, 600), (600, 650)), th: 10pt, col: "#3e5a66", n: 8)
    curve(((604, 228), (600, 252), (592, 300), (604, 350), (592, 400), (604, 450), (592, 500), (604, 550), (590, 600), (600, 650)), th: 6pt, col: "#f0d8cc", n: 8)
    // 管端（向上与向下）
    curve(((604, 228), (612, 206), (600, 190)), th: 9pt, col: "#3e5a66")
    curve(((604, 228), (612, 206), (600, 190)), th: 5.5pt, col: "#f0d8cc")
    curve(((592, 690), (590, 712), (600, 730)), th: 9pt, col: "#3e5a66")
    curve(((592, 690), (590, 712), (600, 730)), th: 5.5pt, col: "#f0d8cc")
  }

  // ── 阴道（Vagina）：下半部盘绕肠管的蓝色螺旋管 ──────────────────
  {
    let vag = ((566, 430), (530, 452), (494, 480), (480, 520), (500, 558), (552, 570), (576, 600), (570, 640), (530, 668), (490, 692), (484, 730), (506, 762), (556, 776), (578, 806), (574, 846), (536, 872), (496, 894), (490, 930), (512, 962), (556, 976), (574, 1006), (570, 1046), (538, 1070), (506, 1090), (500, 1124), (518, 1154), (556, 1168), (574, 1196), (566, 1226), (552, 1248))
    curve(vag, th: 11pt, col: "#1e3a4a", n: 12)
    curve(vag, th: 7.5pt, col: "#6a9ab0", n: 12)
    curve(vag, th: 2.2pt, col: "#b8d8e4", n: 12)
    // 起点与肠管相接（上端开口）
    draw.circle(P(566, 430), radius: 7 * u, fill: rgb("#4a6a78"), stroke: (paint: rgb("#1e3a4a"), thickness: 1.4pt))
  }

  // ── 肛门（Anus）：底端开口 ─────────────────────────────────────
  draw.circle(P(562, 1250), radius: 8 * u, fill: rgb("#2a3a3a"), stroke: (paint: rgb("#122020"), thickness: 1.6pt))

  // ── 标注（文字 + 引线，位置与原文一致）──────────────────────────
  // 左侧
  T(164, 127, [钩], size: 15pt)
  draw.line(P(222, 127), P(360, 120), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(360, 120), P(495, 52), stroke: (paint: black, thickness: 1.8pt))
  draw.circle(P(495, 52), radius: 5 * u, fill: black, stroke: none)
  draw.line(P(360, 120), P(492, 98), stroke: (paint: black, thickness: 1.8pt))
  draw.circle(P(492, 98), radius: 5 * u, fill: black, stroke: none)

  T(122, 258, [肠], size: 15pt)
  lead(230, 268, 520, 345)

  T(18, 599, [受精囊], size: 15pt, anchor: "start")
  lead(176, 606, 448, 520)

  // 右侧
  T(792, 48, [口], size: 15pt, anchor: "start")
  lead(786, 44, 558, 22)

  T(1088, 424, [卵巢], size: 15pt, anchor: "east")
  lead(1000, 428, 624, 512)

  T(890, 880, [阴道], size: 15pt, anchor: "start")
  lead(884, 886, 548, 1008)

  T(912, 1108, [肛门], size: 15pt, anchor: "start")
  lead(904, 1116, 566, 1252)
})
