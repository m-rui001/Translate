// =====================================================================
// 图 9.5 —— 金权杖/钉形器（藏于伊朗国家博物馆）线描、复原、实物与持物人像
// 原图：figures/fig_9.5.jpg（925×757）
// 说明：从左到右：① 顶端横截面（圆内 X 十字与四叶纹）；② 白底线描：
//   尖锥形首部（菱形+十字）与长杆身（菱形格夹十字/点纹）、圆底钮，
//   旁附局部放大方格（菱形+十字纹）与 0–5–10 cm 比例尺；
//   ③ 金/橙色复原杆（嵌红白圆点）；④ 黑底上的绿色锈蚀实物照片及小比例尺；
//   ⑤ 右侧持杆男子立像：长发、裸上身、圆牌项链、条纹短裙、赤足，
//   右手握金色杆。无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 757
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let lng = (paint: rgb("#2a2a2a"), thickness: 0.7pt)
#let lnt = (paint: rgb("#3a3a3a"), thickness: 0.45pt)
#let gold = rgb("#e0a030")
#let goldd = rgb("#a86a10")
#let goldl = rgb("#f4c860")
#let patina = rgb("#6ea890")
#let patinad = rgb("#3a6a58")
#let patinal = rgb("#a8d8c0")

// 杆身纹样：菱形格 + 十字/点（白底线描或橙色嵌饰）
#let rodShaft(xc, y0, y1, w, col-line, kind: 0) = {
  // 左右轮廓
  let hw = w / 2
  draw.line(P(xc - hw, y0), P(xc - hw, y1), stroke: col-line)
  draw.line(P(xc + hw, y0), P(xc + hw, y1), stroke: col-line)
  // 重复单元
  let cell = 44
  let n = int((y1 - y0) / cell)
  for k in range(n) {
    let ya = y0 + k * cell
    let yb = ya + cell
    let ym = (ya + yb) / 2
    if kind == 0 {
      // 外菱形
      draw.line(P(xc, ya), P(xc + hw, ym), P(xc, yb), P(xc - hw, ym), close: true, stroke: col-line)
      // 内小菱形
      draw.line(P(xc, ym - 12), P(xc + hw * 0.55, ym), P(xc, ym + 12), P(xc - hw * 0.55, ym), close: true, stroke: lnt)
    }
    // 十字/点（交替）
    if calc.even(k) {
      // 小十字
      draw.line(P(xc - 6, ym), P(xc + 6, ym), stroke: lnt)
      draw.line(P(xc, ym - 6), P(xc, ym + 6), stroke: lnt)
      // 四角小点
      for (dx, dy) in ((-hw + 5, -10), (hw - 5, -10), (-hw + 5, 10), (hw - 5, 10)) {
        draw.circle(P(xc + dx, ym + dy), radius: 1.5 * u, fill: rgb("#2a2a2a"), stroke: none)
      }
    } else {
      draw.circle(P(xc, ym), radius: 2.4 * u, fill: rgb("#2a2a2a"), stroke: none)
      for (dx, dy) in ((-hw + 5, -10), (hw - 5, -10), (-hw + 5, 10), (hw - 5, 10)) {
        draw.line(P(xc + dx - 3, ym + dy), P(xc + dx + 3, ym + dy), stroke: lnt)
        draw.line(P(xc + dx, ym + dy - 3), P(xc + dx, ym + dy + 3), stroke: lnt)
      }
    }
  }
}
// 尖锥形首部（菱形/矛头）
#let rodFinial(xc, y0, y1, w, fill-col, stroke-col) = {
  let ym = (y0 + y1) / 2
  draw.line(P(xc, y0 - 10), P(xc + w * 0.5, y0 + 14), P(xc + w * 0.42, ym), P(xc + w * 0.2, y1),
    P(xc - w * 0.2, y1), P(xc - w * 0.42, ym), P(xc - w * 0.5, y0 + 14), close: true,
    fill: fill-col, stroke: stroke-col)
  // 中脊与横S纹（简化）
  draw.line(P(xc, y0 + 2), P(xc, y1 - 4), stroke: stroke-col)
  draw.hobby(P(xc - w * 0.25, ym - 6), P(xc, ym), P(xc + w * 0.25, ym - 6), stroke: stroke-col)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= ① 顶端横截面（左上圆） =================
  draw.circle(P(46, 42), radius: 37 * u, fill: rgb("#efefec"), stroke: (paint: rgb("#3a3a3a"), thickness: 1pt))
  draw.circle(P(46, 42), radius: 31 * u, fill: none, stroke: (paint: rgb("#5a5a5a"), thickness: 0.6pt))
  // X 形十字与四叶花形
  for a in (45deg, 135deg) {
    let dx = 27 * calc.cos(a)
    let dy = 27 * calc.sin(a)
    draw.line(P(46 - dx, 42 - dy), P(46 + dx, 42 + dy), stroke: (paint: rgb("#4a4a4a"), thickness: 1.4pt))
  }
  for (fx, fy) in ((46, 16), (46, 68), (20, 42), (72, 42)) {
    // 四瓣花形（小花）
    for k in range(4) {
      let a = k * 90deg
      draw.circle(P(fx + 4.5 * calc.cos(a), fy + 4.5 * calc.sin(a)), radius: 3.2 * u, fill: none, stroke: (paint: rgb("#5a5a5a"), thickness: 0.5pt))
    }
    draw.circle(P(fx, fy), radius: 1.6 * u, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 中心小圆
  draw.circle(P(46, 42), radius: 6 * u, fill: none, stroke: (paint: rgb("#4a4a4a"), thickness: 0.6pt))

  // ================= ② 白底线描杆 =================
  let x1 = 40
  // 首部
  rodFinial(x1, 98, 214, 44, rgb("#f4f4f2"), (paint: rgb("#2a2a2a"), thickness: 0.8pt))
  // 首部内十字（上端）
  draw.line(P(x1 - 12, 122), P(x1 + 12, 122), stroke: lnt)
  draw.line(P(x1, 110), P(x1, 134), stroke: lnt)
  // 过渡颈饰
  draw.line(P(x1 - 22, 214), P(x1 + 22, 214), stroke: lng)
  draw.line(P(x1 - 22, 230), P(x1 + 22, 230), stroke: lng)
  draw.line(P(x1 - 18, 214), P(x1 - 18, 230), stroke: lnt)
  draw.line(P(x1 + 18, 214), P(x1 + 18, 230), stroke: lnt)
  // 杆身
  rodShaft(x1, 230, 700, 40, lng, kind: 0)
  // 底部圆钮
  draw.circle(P(x1, 718), radius: 24 * u, fill: rgb("#e8e8e4"), stroke: (paint: rgb("#2a2a2a"), thickness: 1pt))
  draw.circle(P(x1, 718), radius: 16 * u, fill: rgb("#2a2a2a"), stroke: none)

  // 局部放大方格（4×4 菱形+十字）
  let dx0 = 66
  let dy0 = 510
  let ds = 13
  for r in range(4) { for c in range(4) {
    let cx = dx0 + c * ds + ds / 2
    let cy = dy0 + r * ds + ds / 2
    // 菱形
    draw.line(P(cx, cy - 6), P(cx + 6, cy), P(cx, cy + 6), P(cx - 6, cy), close: true, stroke: (paint: rgb("#2a2a2a"), thickness: 0.6pt))
    // 中心十字或点
    if calc.even(r + c) {
      draw.line(P(cx - 3, cy), P(cx + 3, cy), stroke: lnt)
      draw.line(P(cx, cy - 3), P(cx, cy + 3), stroke: lnt)
    } else {
      draw.circle(P(cx, cy), radius: 1.6 * u, fill: rgb("#2a2a2a"), stroke: none)
    }
  } }

  // 比例尺 0 5 10 cm（黑白小条 + 刻度）
  let bx = 76
  let by = 626
  let bseg = 13
  for k in range(4) {
    draw.rect(P(bx + k * bseg, by), P(bx + (k + 1) * bseg, by + 7),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  draw.content(P(bx, by + 22), text(size: 7pt)[0], anchor: "center")
  draw.content(P(bx + 2 * bseg, by + 22), text(size: 7pt)[5], anchor: "center")
  draw.content(P(bx + 4 * bseg + 8, by + 22), text(size: 7pt)[10 cm], anchor: "center")
  // 刻度线
  for k in range(5) { draw.line(P(bx + k * bseg, by - 4), P(bx + k * bseg, by + 4), stroke: (paint: ink, thickness: 0.5pt)) }

  // ================= ③ 金/橙色复原杆 =================
  let x2 = 224
  // 首部
  rodFinial(x2, 88, 206, 48, gold, (paint: goldd, thickness: 0.8pt))
  // 首部高光与纹饰
  draw.line(P(x2 - 8, 100), P(x2 - 6, 190), stroke: (paint: goldl, thickness: 2.6pt))
  draw.line(P(x2 - 10, 128), P(x2 + 10, 128), stroke: (paint: goldd, thickness: 0.8pt))
  draw.line(P(x2, 114), P(x2, 144), stroke: (paint: goldd, thickness: 0.8pt))
  draw.circle(P(x2 - 8, 150), radius: 2.6 * u, fill: rgb("#f8e8d0"), stroke: none)
  // 首部到杆身的过渡环
  draw.line(P(x2 - 22, 206), P(x2 + 22, 206), P(x2 + 20, 224), P(x2 - 20, 224), close: true, fill: goldd, stroke: (paint: goldd, thickness: 0.6pt))
  // 杆身（橙底 + 菱形刻纹 + 红白圆点）
  let w2 = 40
  draw.rect(P(x2 - w2 / 2, 224), P(x2 + w2 / 2, 700), fill: gold, stroke: (paint: goldd, thickness: 0.9pt))
  // 高光条
  draw.line(P(x2 - w2 / 2 + 6, 228), P(x2 - w2 / 2 + 6, 696), stroke: (paint: goldl, thickness: 3pt))
  // 菱形连环纹
  let cell2 = 40
  let n2 = int((700 - 224) / cell2)
  for k in range(n2) {
    let ya = 224 + k * cell2
    let yb = ya + cell2
    let ym = (ya + yb) / 2
    draw.line(P(x2, ya), P(x2 + w2 / 2, ym), P(x2, yb), P(x2 - w2 / 2, ym), close: true, stroke: (paint: goldd, thickness: 0.8pt))
    // 菱形内小菱形与红点
    draw.line(P(x2, ym - 9), P(x2 + 8, ym), P(x2, ym + 9), P(x2 - 8, ym), close: true, stroke: (paint: goldd, thickness: 0.6pt))
    if calc.even(k) {
      draw.circle(P(x2, ym), radius: 2.4 * u, fill: rgb("#c03020"), stroke: none)
    } else {
      draw.circle(P(x2, ym), radius: 2.2 * u, fill: rgb("#f8f0e0"), stroke: none)
    }
    // 侧边红白点（两侧交替）
    for sgn in (-1, 1) {
      draw.circle(P(x2 + sgn * (w2 / 2 - 5), ym), radius: 2 * u,
        fill: if calc.even(k + (if sgn < 0 { 0 } else { 1 })) { rgb("#c03020") } else { rgb("#f8f0e0") }, stroke: none)
    }
  }
  // 底部圆钮
  draw.circle(P(x2, 718), radius: 24 * u, fill: gold, stroke: (paint: goldd, thickness: 1pt))
  draw.line(P(x2 - 16, 708), P(x2 - 6, 702), stroke: (paint: goldl, thickness: 2.6pt))
  draw.circle(P(x2, 722), radius: 8 * u, fill: goldd, stroke: none)

  // ================= ④ 黑底绿色锈蚀实物 =================
  draw.rect(P(286, 94), P(406, 736), fill: rgb("#121210"), stroke: none)
  // 实物杆（绿色锈蚀）
  let x3 = 350
  // 首部不规则（腐蚀失去原形）
  draw.line(P(x3 - 8, 108), P(x3 + 12, 100), P(x3 + 26, 124), P(x3 + 24, 168), P(x3 + 18, 196),
    P(x3 - 18, 196), P(x3 - 24, 150), P(x3 - 20, 118), close: true, fill: patina, stroke: (paint: patinad, thickness: 0.8pt))
  // 首部纹理
  for i in range(12) {
    let fx = calc.fract(i * 0.6180339 + 0.2)
    let fy = calc.fract(i * 0.7548776 + 0.1)
    draw.circle(P(x3 - 18 + fx * 40, 112 + fy * 78), radius: (3 + 3 * fx) * u,
      fill: if calc.even(i) { patinad } else { patinal }, stroke: none)
  }
  // 杆身
  draw.line(P(x3 - 15, 196), P(x3 - 16, 320), P(x3 - 14, 480), P(x3 - 15, 640), P(x3 - 12, 700),
    P(x3 + 16, 700), P(x3 + 14, 620), P(x3 + 15, 460), P(x3 + 13, 300), P(x3 + 15, 196), close: true,
    fill: patina, stroke: (paint: patinad, thickness: 0.8pt))
  // 杆身高光与暗斑
  draw.line(P(x3 - 6, 200), P(x3 - 7, 690), stroke: (paint: patinal, thickness: 2.2pt))
  // 菱形纹（腐蚀残存的刻纹，暗绿）
  let cell3 = 42
  let n3 = int((700 - 200) / cell3)
  for k in range(n3) {
    let ya = 200 + k * cell3
    let ym = ya + cell3 / 2
    draw.line(P(x3, ya), P(x3 + 13, ym), P(x3, ya + cell3), P(x3 - 13, ym), close: true, stroke: (paint: patinad, thickness: 0.8pt))
    draw.circle(P(x3, ym), radius: 3 * u, fill: if calc.even(k) { rgb("#c8a040") } else { rgb("#e8e0c8") }, stroke: none)
  }
  // 不规则锈斑/孔洞
  for i in range(26) {
    let fx = calc.fract(i * 0.6180339 + 0.31)
    let fy = calc.fract(i * 0.7548776 + 0.57)
    draw.circle(P(x3 - 11 + fx * 22, 210 + fy * 470), radius: (1.5 + 2.5 * calc.fract(i * 0.43)) * u,
      fill: if calc.even(i) { patinad } else { patinal }, stroke: none)
  }
  // 底部圆钮残部
  draw.line(P(x3 - 20, 700), P(x3 + 20, 700), P(x3 + 22, 720), P(x3 + 4, 728), P(x3 - 18, 722), close: true,
    fill: patina, stroke: (paint: patinad, thickness: 0.8pt))
  // 实物小比例尺（白条，底部）
  let sx3 = 314
  let sy3 = 718
  for k in range(4) {
    draw.rect(P(sx3 + k * 13, sy3), P(sx3 + (k + 1) * 13, sy3 + 6),
      fill: if calc.even(k) { rgb("#f0f0ec") } else { rgb("#121210") }, stroke: (paint: rgb("#f0f0ec"), thickness: 0.4pt))
  }

  // ================= ⑤ 持杆男子立像（右侧） =================
  // 背景淡灰渐变团（用几个半透明椭圆）
  for i in range(5) {
    draw.circle(P(694, 360), radius: (150 + i * 18) * u, fill: rgb("#e8e8e6").transparentize(82%), stroke: none)
  }
  // 地面投影
  draw.line(P(590, 692), P(720, 696), P(850, 690), P(878, 696), P(840, 706), P(700, 708), P(600, 702), close: true,
    fill: rgb("#d8d8d6").transparentize(30%), stroke: none)

  // —— 金色杆（持于画面左侧，即男子右手）——
  let xr = 578
  // 首部（尖锥形）
  rodFinial(xr, 66, 152, 30, gold, (paint: goldd, thickness: 0.7pt))
  draw.line(P(xr - 5, 74), P(xr - 4, 140), stroke: (paint: goldl, thickness: 2pt))
  draw.line(P(xr - 7, 98), P(xr + 7, 98), stroke: (paint: goldd, thickness: 0.6pt))
  // 杆身（金橙 + 菱形纹）
  draw.line(P(xr - 9, 152), P(xr - 8, 300), P(xr - 9, 386), P(xr + 9, 386), P(xr + 8, 300), P(xr + 9, 152), close: true,
    fill: gold, stroke: (paint: goldd, thickness: 0.7pt))
  draw.line(P(xr - 4, 156), P(xr - 4, 380), stroke: (paint: goldl, thickness: 2pt))
  for k in range(11) {
    let ya = 154 + k * 21
    let ym = ya + 10
    draw.line(P(xr, ya), P(xr + 8, ym), P(xr, ya + 20), P(xr - 8, ym), close: true, stroke: (paint: goldd, thickness: 0.6pt))
    draw.circle(P(xr, ym), radius: 1.6 * u, fill: if calc.even(k) { rgb("#c03020") } else { rgb("#f8f0e0") }, stroke: none)
  }
  // 杆底封头
  draw.line(P(xr - 9, 386), P(xr + 9, 386), P(xr + 7, 396), P(xr - 7, 396), close: true, fill: goldd, stroke: none)

  // —— 人体 ——
  let skin = rgb("#d2c8bc")
  let skind = rgb("#9a8e80")
  let skinl = rgb("#ece4da")
  let hair = rgb("#3a3632")
  // 双腿（赤足）
  // 左腿（画面左）
  draw.line(P(650, 500), P(646, 590), P(642, 660), P(636, 684), P(650, 692), P(668, 686), P(668, 640),
    P(676, 580), P(684, 500), close: true, fill: skin, stroke: (paint: skind, thickness: 0.7pt))
  // 右腿（画面右）
  draw.line(P(712, 500), P(714, 580), P(720, 650), P(726, 676), P(742, 682), P(752, 672), P(744, 640),
    P(748, 580), P(750, 500), close: true, fill: skin, stroke: (paint: skind, thickness: 0.7pt))
  // 腿高光
  draw.line(P(660, 512), P(656, 650), stroke: (paint: skinl, thickness: 4pt))
  draw.line(P(730, 512), P(734, 660), stroke: (paint: skinl, thickness: 4pt))
  // 脚趾线
  for k in range(4) {
    draw.line(P(638 + k * 4, 686), P(638 + k * 4, 691), stroke: (paint: skind, thickness: 0.5pt))
    draw.line(P(729 + k * 4, 678), P(730 + k * 4, 683), stroke: (paint: skind, thickness: 0.5pt))
  }

  // 短裙（白色条纹褶裙，膝上）
  let skTop = 342
  let skBot = 512
  draw.line(P(644, skTop), P(744, skTop), P(760, skBot), P(688, skBot + 8), P(624, skBot), close: true,
    fill: rgb("#f2f0ec"), stroke: (paint: rgb("#4a4a44"), thickness: 0.9pt))
  // 腰头（双层带）
  draw.line(P(640, skTop - 12), P(748, skTop - 12), P(746, skTop + 10), P(642, skTop + 10), close: true,
    fill: rgb("#e4e0d8"), stroke: (paint: rgb("#4a4a44"), thickness: 0.8pt))
  draw.line(P(646, skTop - 4), P(742, skTop - 4), stroke: (paint: rgb("#8a867c"), thickness: 0.8pt))
  // 裙褶（竖向波折线）
  for k in range(11) {
    let xa = 646 + k * 9.2
    let xb = 630 + k * 12.2
    draw.hobby(P(xa, skTop + 12), P((xa + xb) / 2 + 2, (skTop + skBot) / 2), P(xb, skBot - 2),
      stroke: (paint: rgb("#8a867e"), thickness: 0.6pt))
  }
  // 裙侧阴影
  draw.line(P(742, skTop + 12), P(756, skBot - 6), stroke: (paint: rgb("#c8c4bc"), thickness: 3pt))

  // 躯干（裸上身）
  draw.line(P(646, 208), P(676, 196), P(722, 194), P(752, 206), P(760, 262), P(748, 336), P(744, 348),
    P(644, 348), P(640, 336), P(628, 262), P(638, 222), close: true, fill: skin, stroke: (paint: skind, thickness: 0.8pt))
  // 胸腹明暗（胸肌/腹线）
  draw.hobby(P(646, 236), P(668, 248), P(692, 240), stroke: (paint: skind, thickness: 1pt))
  draw.hobby(P(692, 240), P(718, 248), P(742, 236), stroke: (paint: skind, thickness: 1pt))
  draw.line(P(692, 214), P(690, 330), stroke: (paint: skind, thickness: 0.9pt))
  draw.hobby(P(674, 286), P(692, 292), P(712, 286), stroke: (paint: skind, thickness: 0.8pt))
  draw.hobby(P(672, 310), P(692, 316), P(714, 310), stroke: (paint: skind, thickness: 0.8pt))
  // 胸毛（细碎短线）
  for k in range(14) {
    let fx = calc.fract(k * 0.6180339 + 0.1)
    let fy = calc.fract(k * 0.7548776 + 0.2)
    draw.line(P(664 + fx * 60, 214 + fy * 24), P(666 + fx * 60, 220 + fy * 24), stroke: (paint: rgb("#6a6258"), thickness: 0.5pt))
  }
  // 项链（绳 + 圆牌）
  draw.hobby(P(654, 200), P(692, 244), P(736, 200), stroke: (paint: rgb("#5a5248"), thickness: 0.9pt))
  draw.circle(P(693, 247), radius: 11 * u, fill: rgb("#ffffff"), stroke: (paint: rgb("#6a6258"), thickness: 0.9pt))
  draw.circle(P(693, 247), radius: 4 * u, fill: rgb("#c8b890"), stroke: none)
  // 项链小珠点
  for k in range(9) {
    let t = k / 8
    let xx = 654 + t * 82
    let yy = 200 + 44 * calc.sin(calc.pi * t)
    draw.circle(P(xx, yy), radius: 1.4 * u, fill: rgb("#5a5248"), stroke: none)
  }

  // 右臂（画面左，抬起握杆）
  draw.line(P(644, 210), P(618, 250), P(596, 292), P(588, 258), P(600, 232), P(616, 202), P(632, 194), close: true,
    fill: skin, stroke: (paint: skind, thickness: 0.8pt))
  // 肘/臂高光
  draw.line(P(628, 206), P(604, 254), P(596, 282), stroke: (paint: skinl, thickness: 3.4pt))
  // 手掌（握杆）
  draw.line(P(580, 252), P(592, 240), P(606, 246), P(610, 266), P(596, 284), P(582, 274), close: true,
    fill: skin, stroke: (paint: skind, thickness: 0.8pt))
  // 握指（三条弧线）
  for k in range(3) {
    draw.hobby(P(582 + k * 1, 256 + k * 6), P(590, 254 + k * 6), P(598, 258 + k * 6), stroke: (paint: skind, thickness: 0.8pt))
  }
  // 左臂（画面右，自然下垂微外展）
  draw.line(P(748, 208), P(780, 256), P(802, 310), P(812, 356), P(798, 362), P(786, 318), P(768, 270), P(744, 232), close: true,
    fill: skin, stroke: (paint: skind, thickness: 0.8pt))
  draw.line(P(758, 220), P(790, 282), P(804, 344), stroke: (paint: skinl, thickness: 3.2pt))
  // 左手（微握）
  draw.line(P(794, 356), P(812, 352), P(822, 366), P(816, 384), P(800, 386), P(792, 372), close: true,
    fill: skin, stroke: (paint: skind, thickness: 0.8pt))
  for k in range(3) { draw.line(P(802 + k * 6, 364), P(800 + k * 6, 380), stroke: (paint: skind, thickness: 0.7pt)) }

  // 颈与头
  draw.line(P(676, 196), P(674, 174), P(714, 172), P(716, 196), close: true, fill: skin, stroke: (paint: skind, thickness: 0.7pt))
  // 头部（长脸，朝左微侧）
  draw.line(P(672, 128), P(712, 118), P(732, 136), P(734, 162), P(722, 184), P(696, 192), P(674, 180),
    P(668, 156), close: true, fill: skin, stroke: (paint: skind, thickness: 0.9pt))
  // 面部高光
  draw.line(P(682, 134), P(696, 132), P(704, 150), stroke: (paint: skinl, thickness: 3pt))
  // 眉眼、鼻、嘴、下颌阴影
  draw.line(P(682, 146), P(696, 144), stroke: (paint: rgb("#3a3632"), thickness: 1.1pt))
  draw.line(P(684, 152), P(696, 150), stroke: (paint: rgb("#3a3632"), thickness: 0.9pt))
  draw.circle(P(692, 152), radius: 1.8 * u, fill: rgb("#2a2622"), stroke: none)
  draw.line(P(694, 148), P(690, 166), P(698, 170), stroke: (paint: skind, thickness: 0.9pt))
  draw.line(P(692, 178), P(704, 178), stroke: (paint: skind, thickness: 0.9pt))
  draw.line(P(694, 182), P(704, 180), stroke: (paint: rgb("#5a4a40"), thickness: 0.8pt))
  // 耳
  draw.hobby(P(724, 150), P(734, 156), P(728, 170), stroke: (paint: skind, thickness: 0.8pt))
  // 长发（披肩并向后拢，深色波状）
  draw.line(P(668, 128), P(650, 148), P(646, 190), P(642, 224), P(654, 234), P(666, 222), P(668, 196),
    P(662, 166), P(668, 142), close: true, fill: hair, stroke: none)
  draw.line(P(680, 124), P(706, 114), P(736, 118), P(756, 136), P(766, 168), P(776, 204), P(768, 236),
    P(754, 242), P(746, 218), P(736, 190), P(732, 158), P(724, 136), P(702, 130), close: true, fill: hair, stroke: none)
  // 发丝高光线
  for k in range(4) {
    draw.hobby(P(664 + k * 3, 142 + k * 4), P(654 + k * 4, 176), P(650 + k * 5, 216),
      stroke: (paint: rgb("#5a554e"), thickness: 0.9pt))
  }
  for k in range(4) {
    draw.hobby(P(716 + k * 8, 126 + k * 2), P(748 + k * 4, 160), P(762 + k * 2, 218),
      stroke: (paint: rgb("#5a554e"), thickness: 0.9pt))
  }
})
