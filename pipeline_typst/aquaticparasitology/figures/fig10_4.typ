// 图 10.4 Gnathia marleyi 在双通道选择水槽中的化学选择试验（2×2 布局，n=15）
// 每个试验：下方为寄生性等足类幼体（Gnathia marleyi），上方为两条候选宿主鱼，
// 黑色空心箭头指向该幼体分别趋向两尾鱼；上方标注鱼名、选择百分比 ± 误差。
//  左上：French Grunt (80% ± 14) vs Untreated (20% ± 14)
//  右上：French Grunt (50% ± 18) vs Lane Snapper (50% ± 18)
//  左下：French Grunt (47% ± 15) vs Longspine Squirrelfish (53% ± 15)
//  右下：French Grunt (50% ± 19) vs Longfin Damselfish (50% ± 19)
// 各鱼种按原图配色/条纹/斑点/鳍形手绘；位置与文字按原图像素量取。
#set page(width: 13.5cm, height: 14.13cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1671
#let H = 1749
#let u = 13.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, weight: "regular", anchor: "center") = draw.content(P(x, y), text(size: size, weight: weight, fill: black, body), anchor: anchor)

#let ink = rgb(28, 26, 28)
#let outline = rgb(90, 82, 62)

#context canvas({
  draw.rect((0pt, 0pt), (13.5cm, -14.13cm), fill: white, stroke: none)

  // 局部坐标变换（鱼/寄生虫以自身中心为原点）
  let lp(cx, cy, s) = (px, py) => P(cx + px * s, cy + py * s)

  // ---------- 通用：鱼体、鳍、眼、条纹小工具 ----------
  // 鱼尾（叉形）
  let tail(f, col, fincol) = {
    let pts = ((112, 0), (150, -42), (170, -48), (155, 0), (170, 48), (150, 42))
    draw.line(..pts.map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.9pt))
  }
  // 背鳍（硬棘部锯齿）
  let dorsal(f, x0, x1, ybase, h, col, spines: true) = {
    let pts = ((x0, ybase),)
    let n = 7
    for i in range(1, n + 1) {
      let t = i / n
      let x = x0 + (x1 - x0) * t
      let hh = h * calc.sin((t * 162 + 11.5) * 1deg)
      pts.push((x, ybase - hh))
      pts.push((x + (x1 - x0) / n * 0.42, ybase - hh * 0.5))
    }
    draw.line(..pts.map(q => f(q.at(0), q.at(1))), close: true, fill: col, stroke: (paint: outline, thickness: 0.8pt))
    if spines {
      for i in range(1, n) {
        let t = i / n
        let x = x0 + (x1 - x0) * t
        draw.line(f(x, ybase), f(x, ybase - h * calc.sin((t * 162 + 11.5) * 1deg)), stroke: (paint: outline, thickness: 0.6pt))
      }
    }
  }
  let eye(f, ex, ey, iris, pr: 7) = {
    draw.circle(f(ex, ey), radius: 13 * u, fill: white, stroke: (paint: ink, thickness: 1pt))
    draw.circle(f(ex, ey), radius: 8.5 * u, fill: iris, stroke: none)
    draw.circle(f(ex, ey), radius: pr * 0.72 * u, fill: ink, stroke: none)
    draw.circle(f(ex - 2, ey - 2), radius: 2 * u, fill: white, stroke: none)
  }
  // 体侧纵条纹（沿鱼体长轴的 4 条弧带）
  let stripes(f, col, n: 4, th: 3.2pt, y0: -40, y1: 42) = {
    for i in range(0, n) {
      let yy = y0 + (y1 - y0) * i / (n - 1)
      let pts = ((-118, yy * 0.55), (-80, yy * 0.95), (-25, yy * 1.05), (35, yy * 0.95), (85, yy * 0.65), (112, yy * 0.2))
      draw.catmull(..pts.map(q => f(q.at(0), q.at(1))), stroke: (paint: col, thickness: th))
    }
  }

  // ---------- 各鱼种 ----------
  // 1. French Grunt：金黄体、白黄相间纵带、蓝灰背、黄叉尾、蓝眼
  let fish_grunt(cx, cy, s: 1.0) = {
    let f = lp(cx, cy, s)
    let body = ((-126, 2), (-112, -24), (-88, -44), (-48, -56), (0, -60), (48, -55), (85, -40), (108, -18), (116, 2),
      (108, 20), (85, 40), (48, 52), (0, 56), (-48, 52), (-88, 42), (-110, 24))
    tail(f, rgb(230, 200, 70), rgb(226, 196, 66))
    dorsal(f, -60, 78, -50, 34, rgb(220, 190, 70), spines: true)
    // 臀鳍、腹鳍、胸鳍
    draw.line(..((-10, 52), (-18, 80), (18, 56)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(226, 196, 66), stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-58, 46), (-76, 80), (-34, 54)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(220, 190, 70), stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-40, 12), (-4, 26), (-34, 34)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(238, 214, 110), stroke: (paint: outline, thickness: 0.8pt))
    // 鱼体
    draw.catmull(..body.map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(238, 222, 132), stroke: (paint: outline, thickness: 1.1pt))
    // 背部蓝灰带
    draw.catmull(..((-110, -22), (-80, -46), (-30, -60), (20, -62), (70, -48), (85, -38), (60, -40), (10, -48), (-40, -44), (-85, -30)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(168, 172, 120), stroke: none)
    // 白色/亮黄纵带
    stripes(f, rgb(246, 244, 190), n: 5, th: 3pt, y0: -34, y1: 38)
    stripes(f, rgb(226, 200, 80), n: 4, th: 1.6pt, y0: -22, y1: 32)
    eye(f, -98, -12, rgb(90, 150, 190))
    draw.line(f(-122, 8), f(-108, 12), stroke: (paint: rgb(120, 110, 70), thickness: 1pt))
  }
  // 2. Lane Snapper：粉褐体、黄纵纹、近尾黑斑、橙色鳍
  let fish_lane(cx, cy, s: 1.0) = {
    let f = lp(cx, cy, s)
    let fincol = rgb(232, 152, 86)
    tail(f, rgb(210, 190, 160), fincol)
    dorsal(f, -55, 72, -48, 42, rgb(220, 190, 150), spines: true)
    draw.line(..((-5, 50), (-18, 86), (22, 56)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-58, 44), (-80, 78), (-30, 54)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-42, 10), (-2, 24), (-36, 34)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(236, 176, 110), stroke: (paint: outline, thickness: 0.8pt))
    let body = ((-126, 0), (-112, -26), (-86, -48), (-44, -60), (6, -62), (52, -54), (88, -38), (108, -16), (118, 0),
      (108, 20), (86, 40), (50, 54), (4, 60), (-44, 56), (-86, 44), (-110, 24))
    draw.catmull(..body.map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(212, 176, 140), stroke: (paint: outline, thickness: 1.1pt))
    // 黄色纵纹与粉色腹部
    stripes(f, rgb(238, 212, 120), n: 5, th: 2.4pt, y0: -38, y1: 34)
    draw.catmull(..((-118, 6), (-80, 20), (-20, 34), (40, 34), (90, 20), (112, 4), (88, 16), (40, 48), (-20, 50), (-80, 38)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(236, 176, 150), stroke: none)
    // 近尾黑斑（带浅色晕）
    draw.circle(f(84, -22), radius: 15 * u, fill: rgb(248, 236, 190), stroke: none)
    draw.circle(f(84, -22), radius: 11 * u, fill: ink, stroke: none)
    eye(f, -98, -12, rgb(200, 150, 70), pr: 8)
  }
  // 3. Longspine Squirrelfish：鲜红体、白纵纹、大眼、橙色棘鳍与长尾
  let fish_squirrel(cx, cy, s: 1.0) = {
    let f = lp(cx, cy, s)
    let fincol = rgb(236, 120, 60)
    // 大而叉的尾鳍
    draw.line(..((100, 0), (150, -48), (178, -62), (156, -8), (162, 0), (156, 8), (178, 62), (150, 48)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.9pt))
    // 背鳍（高棘）
    let dpts = ((-58, -46), (-48, -96), (-40, -58), (-28, -98), (-20, -60), (-8, -92), (2, -58), (14, -86), (24, -54), (36, -78), (46, -46))
    draw.line(..dpts.map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(236, 140, 90), stroke: (paint: outline, thickness: 0.8pt))
    for i in range(1, 10) {
      let t = i / 10.0
      draw.line(f(-58 + 104 * t, -46), f(-58 + 104 * t, -90 + 20 * t), stroke: (paint: outline, thickness: 0.6pt))
    }
    // 腹鳍/臀鳍
    draw.line(..((-8, 46), (-2, 86), (28, 50)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-52, 40), (-64, 76), (-26, 48)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    let body = ((-112, 2), (-100, -26), (-78, -46), (-42, -56), (2, -56), (46, -48), (82, -32), (100, -12), (106, 2),
      (100, 16), (80, 34), (46, 48), (2, 54), (-42, 50), (-78, 40), (-100, 22))
    draw.catmull(..body.map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(214, 82, 60), stroke: (paint: outline, thickness: 1.1pt))
    // 白色纵纹
    stripes(f, rgb(248, 232, 206), n: 5, th: 2.8pt, y0: -34, y1: 34)
    draw.catmull(..((-108, 6), (-70, 22), (-10, 32), (50, 26), (88, 8), (60, 40), (0, 50), (-60, 42)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(230, 120, 90), stroke: none)
    // 大眼（红圈）
    draw.circle(f(-86, -12), radius: 19 * u, fill: white, stroke: (paint: ink, thickness: 1.2pt))
    draw.circle(f(-86, -12), radius: 11.5 * u, fill: rgb(210, 70, 50), stroke: none)
    draw.circle(f(-86, -12), radius: 7.5 * u, fill: ink, stroke: none)
    draw.circle(f(-88, -14), radius: 2 * u, fill: white, stroke: none)
  }
  // 4. Longfin Damselfish：亮黄体、暗色斑点列、背鳍黑斑、黄鳍、蓝绿眼
  let fish_damsel(cx, cy, s: 1.0) = {
    let f = lp(cx, cy, s)
    let fincol = rgb(244, 208, 74)
    tail(f, fincol, fincol)
    // 背鳍长而圆
    let dpts = ((-66, -46), (-58, -86), (-34, -96), (0, -88), (32, -72), (56, -52), (72, -36))
    draw.line(..dpts.map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.9pt))
    draw.circle(f(6, -74), radius: 12 * u, fill: ink, stroke: none)
    // 腹鳍、臀鳍
    draw.line(..((-30, 46), (-42, 80), (-8, 52)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((2, 50), (14, 82), (30, 46)).map(q => f(q.at(0), q.at(1))), close: true, fill: fincol, stroke: (paint: outline, thickness: 0.8pt))
    draw.line(..((-40, 12), (-2, 24), (-38, 34)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(248, 222, 110), stroke: (paint: outline, thickness: 0.8pt))
    let body = ((-112, 2), (-98, -28), (-70, -48), (-30, -56), (14, -54), (54, -44), (86, -26), (102, -8), (106, 4),
      (100, 20), (82, 38), (50, 50), (10, 56), (-30, 52), (-70, 40), (-98, 22))
    draw.catmull(..body.map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(240, 188, 52), stroke: (paint: outline, thickness: 1.1pt))
    // 黄色腹部
    draw.catmull(..((-96, 14), (-60, 30), (-10, 40), (42, 36), (82, 18), (60, 42), (10, 52), (-50, 44)).map(q => f(q.at(0), q.at(1))), close: true, fill: rgb(250, 224, 110), stroke: none)
    // 体侧点列（深褐点）
    for i in range(0, 7) {
      let xx = -80 + i * 26
      for j in range(0, 3) {
        let yy = -26 + j * 18
        draw.circle(f(xx + j * 5, yy), radius: 2.6 * u, fill: rgb(96, 66, 30), stroke: none)
      }
    }
    // 背部黑斑
    draw.circle(f(46, -32), radius: 13 * u, fill: ink, stroke: none)
    // 蓝绿眼
    draw.circle(f(-84, -12), radius: 13 * u, fill: white, stroke: (paint: ink, thickness: 1pt))
    draw.circle(f(-84, -12), radius: 8.5 * u, fill: rgb(70, 150, 170), stroke: none)
    draw.circle(f(-84, -12), radius: 5 * u, fill: ink, stroke: none)
  }

  // ---------- Gnathia marleyi 幼体（寄生等足类 praniza） ----------
  let gnathia(cx, cy) = {
    // 腹部褐色卵圆形（吸血后膨大）
    draw.circle(P(cx, cy + 42), radius: (38 * u, 82 * u), fill: rgb(140, 72, 58), stroke: (paint: rgb(90, 70, 60), thickness: 1.2pt))
    // 体节横纹（浅色细线）
    for i in range(1, 7) {
      let yy = cy - 25 + i * 20
      draw.line(P(cx - 32, yy), P(cx + 32, yy - 2), stroke: (paint: rgb(170, 120, 100), thickness: 0.8pt))
    }
    // 头胸部（灰白，多节）
    for (dy, rx, ry) in ((-96, 26, 20), (-78, 30, 20), (-58, 34, 22), (-32, 36, 26)) {
      draw.circle(P(cx, cy + dy), radius: (rx * u, ry * u), fill: rgb(222, 216, 210), stroke: (paint: rgb(70, 62, 58), thickness: 1pt))
    }
    // 头前端额角与触角
    draw.line(P(cx - 12, cy - 112), P(cx - 34, cy - 142), stroke: (paint: rgb(70, 62, 58), thickness: 2pt))
    draw.line(P(cx + 12, cy - 112), P(cx + 34, cy - 142), stroke: (paint: rgb(70, 62, 58), thickness: 2pt))
    draw.line(P(cx - 34, cy - 142), P(cx - 44, cy - 150), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
    draw.line(P(cx - 34, cy - 142), P(cx - 30, cy - 154), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
    draw.line(P(cx + 34, cy - 142), P(cx + 44, cy - 150), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
    draw.line(P(cx + 34, cy - 142), P(cx + 30, cy - 154), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
    // 复眼（白色小球 + 黑点）
    for sx in (-16, 16) {
      draw.circle(P(cx + sx, cy - 98), radius: 9 * u, fill: rgb(245, 245, 245), stroke: (paint: rgb(70, 62, 58), thickness: 1pt))
      draw.circle(P(cx + sx, cy - 98), radius: 4 * u, fill: ink, stroke: none)
    }
    // 三对步足（分节细线，向外下方弯折）
    for (dy, len) in ((-56, 42), (-34, 46), (-10, 46)) {
      for dir in (-1, 1) {
        let x1 = cx + dir * 34
        let y1 = cy + dy
        let x2 = x1 + dir * 22
        let y2 = y1 + 16
        let x3 = x2 + dir * 8
        let y3 = y2 + 18
        draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb(80, 72, 68), thickness: 1.6pt))
        draw.line(P(x2, y2), P(x3, y3), stroke: (paint: rgb(80, 72, 68), thickness: 1.3pt))
        draw.line(P(x2, y2), P(x2 + dir * 12, y2 + 2), stroke: (paint: rgb(80, 72, 68), thickness: 1pt))
      }
    }
    // 尾部（腹节 + 尾叉）
    draw.circle(P(cx, cy + 130), radius: (16 * u, 18 * u), fill: rgb(210, 204, 198), stroke: (paint: rgb(70, 62, 58), thickness: 1pt))
    draw.line(P(cx - 8, cy + 146), P(cx - 14, cy + 172), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
    draw.line(P(cx + 8, cy + 146), P(cx + 14, cy + 172), stroke: (paint: rgb(70, 62, 58), thickness: 1.4pt))
  }

  // ---------- 黑色空心箭头 ----------
  let harrow(x0, y0, x1, y1) = {
    let a = calc.atan2(y1 - y0, x1 - x0)
    let bx = x1 - 40 * calc.cos(a)
    let by = y1 - 40 * calc.sin(a)
    let px = -calc.sin(a) * 18
    let py = calc.cos(a) * 18
    draw.line(P(x0, y0), P(bx, by), stroke: (paint: ink, thickness: 1.8pt))
    draw.line(P(x1, y1), P(bx + px, by + py), P(bx - px, by - py), close: true, fill: white, stroke: (paint: ink, thickness: 2pt))
  }

  // ================= 标题 =================
  T(835, 42, [化学选择试验（n=15）], size: 11.5pt, weight: "bold")

  // ================= 第一行 =================
  // 左上试验
  T(184, 88, [法国石鲈], size: 8.4pt)
  T(184, 125, [80% ± 14], size: 8.4pt)
  T(552, 88, [未处理], size: 8.4pt)
  T(552, 125, [20% ± 14], size: 8.4pt)
  fish_grunt(184, 280, s: 1.38)
  fish_grunt(552, 280, s: 1.38)
  harrow(352, 572, 276, 414)
  harrow(418, 572, 497, 414)
  gnathia(379, 736)

  // 右上试验
  T(1042, 88, [法国石鲈], size: 8.4pt)
  T(1042, 125, [50% ± 18], size: 8.4pt)
  T(1472, 88, [莱恩笛鲷], size: 8.4pt)
  T(1472, 125, [50% ± 18], size: 8.4pt)
  fish_grunt(1042, 280, s: 1.38)
  fish_lane(1483, 280, s: 1.38)
  harrow(1210, 572, 1134, 414)
  harrow(1276, 572, 1355, 414)
  gnathia(1249, 736)

  // ================= 第二行 =================
  // 左下试验
  T(184, 900, [法国石鲈], size: 8.4pt)
  T(184, 940, [47% ± 15], size: 8.4pt)
  T(613, 895, [长棘], size: 8.4pt)
  T(613, 932, [鳂], size: 8.4pt)
  T(584, 972, [53% ± 15], size: 8.4pt)
  fish_grunt(184, 1150, s: 1.38)
  fish_squirrel(584, 1148, s: 1.42)
  harrow(352, 1452, 276, 1284)
  harrow(418, 1452, 497, 1284)
  gnathia(379, 1616)

  // 右下试验
  T(1042, 900, [法国石鲈], size: 8.4pt)
  T(1042, 940, [50% ± 19], size: 8.4pt)
  T(1472, 905, [长鳍雀鲷], size: 8.4pt)
  T(1472, 945, [50% ± 19], size: 8.4pt)
  fish_grunt(1042, 1150, s: 1.38)
  fish_damsel(1472, 1156, s: 1.44)
  harrow(1210, 1452, 1134, 1284)
  harrow(1276, 1452, 1355, 1284)
  gnathia(1249, 1616)
})
