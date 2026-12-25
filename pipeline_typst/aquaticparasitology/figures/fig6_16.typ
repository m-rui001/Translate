// ── 图 6.16 鳃虱（Bopyridae，等足类）生活史：1 自由生活幼体（epicaridium）、
// 2 具长刺的幼虫（microniciscus）、3 感染期幼体（cryptoniscus）、4 亚成体、
// 5 宿主虾（鳃腔寄生）、6 雄体、7 雌幼体、8 雌成体（育儿囊）。原图 1250×1136；
// 坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.778cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1136
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -13.178cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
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
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2e1e") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2e1e", th: 1.0pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let arrow(pts, col, th: 10pt, scale: 1.8, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#e86a64")
  let edge = rgb("#3a2e22")

  // ══════════════ 1 自由生活幼体（epicaridium，左上）══════════════
  {
    T(26, 48, [1], size: 19pt, weight: "bold")
    let cx = 92; let cy = 150
    // 体（卵形，8 节横带，橙褐）
    for k in range(0, 8) {
      let yy = cy - 62 + k * 17
      let hw = 40 + 10 * calc.sin((k + 0.5) / 8 * 3.14)
      blob(((cx - hw, yy), (cx, yy - 5), (cx + hw, yy), (cx + hw - 2, yy + 15), (cx, yy + 19), (cx - hw + 2, yy + 15)), if calc.rem(k, 2) == 0 { rgb("#d8a878") } else { rgb("#c89060") }, rgb("#5a3a22"), 1.4pt, n: 6)
    }
    // 头部（上端，圆）+ 眼
    blob(((cx - 32, cy - 78), (cx, cy - 90), (cx + 32, cy - 78), (cx + 28, cy - 56), (cx, cy - 48), (cx - 28, cy - 56)), rgb("#d8b498"), rgb("#5a3a22"), 1.5pt)
    draw.circle(P(cx - 14, cy - 66), radius: 6 * u, fill: rgb("#2a1c14"), stroke: none)
    draw.circle(P(cx + 14, cy - 66), radius: 6 * u, fill: rgb("#2a1c14"), stroke: none)
    // 长触角（向两侧上弯）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 26, cy - 66), (cx + sgn * 54, cy - 92), (cx + sgn * 58, cy - 116)), th: 4.6pt, col: "#5a3a22", n: 6)
      curve(((cx + sgn * 26, cy - 66), (cx + sgn * 54, cy - 92), (cx + sgn * 58, cy - 116)), th: 2.4pt, col: "#d8b498", n: 6)
    }
    // 侧缘长刚毛（每节）
    for k in range(1, 8) {
      let yy = cy - 62 + k * 17
      for sgn in (-1, 1) {
        curve(((cx + sgn * 42, yy + 8), (cx + sgn * 58, yy + 12), (cx + sgn * 62, yy + 34)), th: 2.2pt, col: "#5a3a22", n: 5)
        curve(((cx + sgn * 42, yy + 8), (cx + sgn * 58, yy + 12), (cx + sgn * 62, yy + 34)), th: 1.0pt, col: "#d8b498", n: 5)
      }
    }
    // 尾端刚毛束
    for j in range(0, 5) {
      line(cx - 16 + j * 8, cy + 78, cx - 22 + j * 9, cy + 112 + calc.rem(j, 2) * 12, th: 2.2pt, col: "#5a3a22")
      line(cx - 16 + j * 8, cy + 78, cx - 22 + j * 9, cy + 112 + calc.rem(j, 2) * 12, th: 1.0pt, col: "#d8b498")
    }
  }

  // ══════════════ 2 具长刺幼虫（microniciscus，顶部中央）══════════════
  {
    T(500, 42, [2], size: 19pt, weight: "bold")
    let cx = 648; let cy = 140
    // 两根极长的第一触角（向左右水平伸展，带小刺）
    for sgn in (-1, 1) {
      let pts = ((cx + sgn * 16, cy - 96), (cx + sgn * 120, cy - 140), (cx + sgn * 210, cy - 152), (cx + sgn * 300, cy - 142))
      curve(pts, th: 5pt, col: "#2a3a44", n: 10)
      curve(pts, th: 3pt, col: "#a8c8d8", n: 10)
      for j in range(0, 9) {
        let t = 0.15 + j * 0.1
        let px = cx + sgn * (16 + 284 * t); let py = cy - 102 - 48 * calc.sin(t * 3.14)
        line(px, py, px + sgn * 4, py - 12, th: 1.2pt, col: "#2a3a44")
        line(px, py, px + sgn * 4, py + 10, th: 1.0pt, col: "#2a3a44")
      }
    }
    // 身体（半透明蓝灰，弯曲向下：头胸 + 腹）
    let body = ((cx - 22, cy - 94), (cx + 22, cy - 94), (cx + 34, cy - 58), (cx + 30, cy - 10), (cx + 14, cy + 40), (cx + 8, cy + 80), (cx, cy + 96), (cx - 8, cy + 80), (cx - 14, cy + 40), (cx - 30, cy - 10), (cx - 34, cy - 58))
    blob(body, rgb("#b8d0dc"), rgb("#2e4a58"), 1.6pt)
    // 头（前端小，红色眼）
    blob(((cx - 18, cy - 100), (cx, cy - 112), (cx + 18, cy - 100), (cx + 14, cy - 84), (cx, cy - 80), (cx - 14, cy - 84)), rgb("#c8dce8"), rgb("#2e4a58"), 1.4pt)
    draw.circle(P(cx, cy - 96), radius: 6 * u, fill: rgb("#c84030"), stroke: (paint: rgb("#5a1c14"), thickness: 0.8pt))
    // 橙褐色消化道/生殖腺团（位于后半体，即青色小圈处）
    blob(((cx - 20, cy + 8), (cx + 20, cy + 8), (cx + 24, cy + 42), (cx + 10, cy + 70), (cx - 4, cy + 66), (cx - 22, cy + 44)), rgb("#d88a4a"), rgb("#7a3e1a"), 1.4pt)
    for j in range(0, 5) { curve(((cx - 14, cy + 16 + j * 10), (cx, cy + 20 + j * 10), (cx + 14, cy + 16 + j * 10)), th: 1.2pt, col: "#8a4a22", n: 4) }
    // 卵黄团（淡黄）
    blob(((cx - 18, cy - 48), (cx + 6, cy - 52), (cx + 16, cy - 30), (cx + 2, cy - 8), (cx - 16, cy - 14)), rgb("#f0d890"), rgb("#8a6a2a"), 1.0pt)
    // 小触角与胸足
    for sgn in (-1, 1) {
      line(cx + sgn * 18, cy - 84, cx + sgn * 34, cy - 70, th: 2.4pt, col: "#2e4a58"); line(cx + sgn * 34, cy - 70, cx + sgn * 44, cy - 84, th: 1.8pt, col: "#2e4a58")
      for j in range(0, 3) { curve(((cx + sgn * 28, cy - 40 + j * 16), (cx + sgn * 44, cy - 34 + j * 16), (cx + sgn * 46, cy - 16 + j * 16)), th: 2.4pt, col: "#2e4a58", n: 5) }
    }
    // 尾部（分叉长刺，向下）
    for (dx, dy) in ((-14, 96), (0, 104), (14, 96)) {
      curve(((cx, cy + 92), (cx + dx * 0.5, cy + dy + 20), (cx + dx, cy + dy + 62)), th: 3.2pt, col: "#2e4a58", n: 6)
      curve(((cx, cy + 92), (cx + dx * 0.5, cy + dy + 20), (cx + dx, cy + dy + 62)), th: 1.6pt, col: "#a8c8d8", n: 6)
    }
    // 青色小圈（标示向 3 号放大的部位）与引向 3 号圆圈的青绿线
    draw.circle(P(624, 100), radius: 56 * u, fill: none, stroke: (paint: teal, thickness: 3.2pt))
    draw.line(P(674, 118), P(916, 202), stroke: (paint: teal, thickness: 3.0pt))
  }

  // ══════════════ 3 感染期幼体（cryptoniscus，右上青绿圈）══════════════
  {
    T(968, 88, [3], size: 19pt, weight: "bold")
    draw.circle(P(1086, 276), radius: 170 * u, fill: rgb("#f4faf8"), stroke: (paint: teal, thickness: 3.6pt))
    let cx = 1086; let cy = 282
    // 身体（长卵形，向下渐细，8 节）
    for k in range(0, 8) {
      let yy = cy - 128 + k * 32
      let hw = 46 + 14 * calc.sin((k + 0.6) / 8.6 * 3.14)
      blob(((cx - hw, yy), (cx, yy - 8), (cx + hw, yy), (cx + hw - 3, yy + 28), (cx, yy + 34), (cx - hw + 3, yy + 28)), if calc.rem(k, 2) == 0 { rgb("#c88a5c") } else { rgb("#b87a4c") }, rgb("#4a2e1a"), 1.6pt, n: 6)
      // 背中线浅色带
      curve(((cx - hw * 0.4, yy + 8), (cx, yy + 12), (cx + hw * 0.4, yy + 8)), th: 2.2pt, col: "#e0b088", n: 4)
    }
    // 头（上端，深褐）+ 大眼 + 触角
    blob(((cx - 42, cy - 136), (cx, cy - 160), (cx + 42, cy - 136), (cx + 36, cy - 100), (cx, cy - 88), (cx - 36, cy - 100)), rgb("#a8643c"), rgb("#3a2214"), 1.8pt)
    for sgn in (-1, 1) {
      draw.circle(P(cx + sgn * 22, cy - 124), radius: 9 * u, fill: rgb("#1e140e"), stroke: (paint: rgb("#0e0a06"), thickness: 1.0pt))
      draw.circle(P(cx + sgn * 22 - 2, cy - 126), radius: 3 * u, fill: rgb("#6a5040"), stroke: none)
      // 触角（细长，向两侧下弯）
      curve(((cx + sgn * 36, cy - 112), (cx + sgn * 82, cy - 72), (cx + sgn * 104, cy - 16), (cx + sgn * 114, cy + 46)), th: 3.4pt, col: "#3a2214", n: 8)
      curve(((cx + sgn * 36, cy - 112), (cx + sgn * 82, cy - 72), (cx + sgn * 104, cy - 16), (cx + sgn * 114, cy + 46)), th: 1.8pt, col: "#c88a5c", n: 8)
      for j in range(0, 4) { let yy = cy - 40 + j * 30; line(cx + sgn * 94, yy, cx + sgn * 114, yy + 6, th: 1.2pt, col: "#3a2214") }
    }
    // 侧缘细刚毛（体节两侧）
    for k in range(1, 8) {
      let yy = cy - 122 + k * 32
      let hw = 50 + 12 * calc.sin((k + 0.6) / 8.6 * 3.14)
      for sgn in (-1, 1) { curve(((cx + sgn * hw, yy + 12), (cx + sgn * (hw + 14), yy + 18), (cx + sgn * (hw + 16), yy + 30)), th: 1.8pt, col: "#3a2214", n: 4) }
    }
    // 尾端（小尾节 + 刚毛）
    blob(((cx - 18, cy + 126), (cx + 18, cy + 126), (cx + 12, cy + 156), (cx, cy + 168), (cx - 12, cy + 156)), rgb("#b87a4c"), rgb("#4a2e1a"), 1.6pt, n: 6)
    for j in range(0, 5) { line(cx - 12 + j * 6, cy + 158, cx - 16 + j * 7, cy + 188 + calc.rem(j, 2) * 8, th: 2.0pt, col: "#4a2e1a") }
    // 3 → 4 红色箭头（右侧向下）
    arrow(((1186, 438), (1188, 500), (1176, 556), (1150, 604)), redc, th: 10pt, scale: 1.8)
  }

  // ══════════════ 4 亚成体（右中，棕色）══════════════
  {
    T(1012, 608, [4], size: 19pt, weight: "bold")
    let cx = 1112; let cy = 776
    for k in range(0, 8) {
      let yy = cy - 126 + k * 31
      let hw = 44 + 16 * calc.sin((k + 0.5) / 8.2 * 3.14)
      blob(((cx - hw, yy), (cx, yy - 8), (cx + hw, yy), (cx + hw - 3, yy + 28), (cx, yy + 34), (cx - hw + 3, yy + 28)), if calc.rem(k, 2) == 0 { rgb("#b88878") } else { rgb("#a87a6c") }, rgb("#4a2e22"), 1.6pt, n: 6)
      curve(((cx - hw * 0.45, yy + 8), (cx, yy + 13), (cx + hw * 0.45, yy + 8)), th: 2.2pt, col: "#d8b0a0", n: 4)
    }
    // 头（上端圆，稍带灰褐）+ 双眼 + 细触角
    blob(((cx - 46, cy - 134), (cx, cy - 156), (cx + 46, cy - 134), (cx + 42, cy - 96), (cx, cy - 84), (cx - 42, cy - 96)), rgb("#b8a090"), rgb("#3a2a20"), 1.8pt)
    for sgn in (-1, 1) {
      draw.circle(P(cx + sgn * 26, cy - 122), radius: 10 * u, fill: rgb("#2a1c16"), stroke: (paint: rgb("#0e0a06"), thickness: 1.0pt))
      draw.circle(P(cx + sgn * 26 - 2, cy - 124), radius: 3.2 * u, fill: rgb("#8a6a58"), stroke: none)
      curve(((cx + sgn * 40, cy - 114), (cx + sgn * 62, cy - 84), (cx + sgn * 70, cy - 40), (cx + sgn * 62, cy + 10)), th: 3.0pt, col: "#3a2a20", n: 8)
    }
    // 尾端刚毛
    blob(((cx - 18, cy + 132), (cx + 18, cy + 132), (cx + 12, cy + 160), (cx, cy + 172), (cx - 12, cy + 160)), rgb("#a87a6c"), rgb("#4a2e22"), 1.6pt, n: 6)
    for j in range(0, 5) { line(cx - 12 + j * 6, cy + 162, cx - 18 + j * 8, cy + 196 + calc.rem(j, 2) * 8, th: 2.0pt, col: "#4a2e22") }
    // 4 → 5 青绿箭头（向左下）
    arrow(((1012, 1010), (960, 1034), (920, 1032), (876, 1010)), teal, th: 10pt, scale: 1.8)
  }

  // ══════════════ 5 宿主虾（底部大型）══════════════
  {
    T(46, 850, [5], size: 19pt, weight: "bold")
    let sh = rgb("#d8c090"); let shL = rgb("#ecdcb4"); let shD = rgb("#5a4426"); let shS = rgb("#8a6a3a")
    // 长触角（自头前端向左上、左下伸展）
    for (ex, ey) in ((60, 690), (90, 760), (70, 820)) {
      curve(((270, 796), (180, 782), (110, 748), (ex, ey)), th: 3.6pt, col: shD, n: 10)
      curve(((270, 796), (180, 782), (110, 748), (ex, ey)), th: 1.8pt, col: "#e8d8b0", n: 10)
    }
    for j in range(0, 5) { line(120 + j * 10, 760 + j * 4, 100 + j * 10, 740 + j * 4, th: 1.2pt, col: shD) }
    // 步足（4 对，自胸部腹面伸出，分节）
    for (bx, by, dx, dy) in ((430, 918, -40, 150), (500, 930, -16, 160), (580, 932, 30, 152), (640, 912, 60, 140)) {
      curve(((bx, by), (bx + dx * 0.4, by + dy * 0.45), (bx + dx * 0.55, by + dy * 0.55)), th: 11pt, col: shD, n: 6)
      curve(((bx, by), (bx + dx * 0.4, by + dy * 0.45), (bx + dx * 0.55, by + dy * 0.55)), th: 7pt, col: sh, n: 6)
      curve(((bx + dx * 0.55, by + dy * 0.55), (bx + dx * 0.8, by + dy * 0.8), (bx + dx, by + dy)), th: 8pt, col: shD, n: 6)
      curve(((bx + dx * 0.55, by + dy * 0.55), (bx + dx * 0.8, by + dy * 0.8), (bx + dx, by + dy)), th: 4.6pt, col: sh, n: 6)
      // 刚毛
      for j in range(0, 5) { line(bx + dx * 0.7 + j * 2, by + dy * 0.7 + j * 10, bx + dx * 0.7 - 12, by + dy * 0.7 + 14 + j * 12, th: 1.4pt, col: shD) }
    }
    // 大螯足（左下，巨大钳，先画）
    blob(((56, 936), (100, 906), (170, 900), (250, 914), (300, 940), (320, 976), (300, 1010), (240, 1022), (170, 1020), (100, 1008), (60, 980)), rgb("#c8b07c"), shD, 1.8pt)
    // 钳指（可动指 + 不动指）
    blob(((60, 940), (28, 958), (14, 986), (34, 1008), (62, 994), (56, 966)), rgb("#d8c090"), shD, 1.6pt)
    curve(((20, 976), (40, 982), (56, 972)), th: 1.4pt, col: "#5a4426", n: 5)
    // 大螯表面斑点
    for j in range(0, 26) { draw.circle(P(70 + calc.rem(j * 17, 220), 920 + calc.rem(j * 13, 84)), radius: 2.2 * u, fill: shS, stroke: none) }
    // 另一侧小螯（头前上方）
    blob(((106, 780), (156, 752), (216, 760), (238, 788), (206, 806), (156, 806), (112, 800)), rgb("#c8b07c"), shD, 1.6pt)
    // 头胸甲（主躯干，光滑卵形，斑点）
    let cara = ((206, 816), (240, 766), (310, 730), (390, 706), (470, 696), (550, 700), (614, 724), (650, 764), (660, 820), (650, 880), (614, 918), (550, 940), (470, 944), (390, 936), (310, 918), (250, 892), (214, 858))
    blob(cara, sh, shD, 2.0pt)
    // 头胸甲亮区与暗部
    blob(((300, 750), (390, 716), (500, 704), (590, 720), (628, 764), (590, 790), (480, 778), (370, 778), (300, 792)), rgb("#ecdcb4"), rgb("#ecdcb400"), 0.2pt)
    blob(((240, 872), (330, 900), (460, 914), (580, 902), (634, 868), (580, 884), (460, 892), (330, 882)), rgb("#b89a64"), rgb("#b89a6400"), 0.2pt)
    // 头胸甲表面细斑点（成片）
    for j in range(0, 70) {
      let px = 280 + calc.rem(j * 37, 320); let py = 736 + calc.rem(j * 23, 150)
      draw.circle(P(px, py), radius: (1.8 + calc.rem(j, 3) * 0.5) * u, fill: rgb("#8a6a3a80"), stroke: none)
    }
    // 眼（一对，位于头前上方，带眼柄）
    for (ex, ey) in ((292, 776), (334, 790)) {
      draw.circle(P(ex, ey), radius: 13 * u, fill: rgb("#f0ece0"), stroke: (paint: rgb("#3a2e1e"), thickness: 1.4pt))
      draw.circle(P(ex + 1, ey), radius: 7.5 * u, fill: rgb("#18140e"), stroke: none)
    }
    // 额角/头前端刺
    blob(((206, 816), (170, 806), (148, 818), (176, 830), (214, 850)), rgb("#c8b07c"), shD, 1.5pt, n: 6)
    // 腹部（5 节，向右后延伸，略向下弯）
    for k in range(0, 5) {
      let bx = 636 + k * 44
      let by = 792 + k * 12 + 18 * calc.sin(k / 5 * 3.14)
      blob(((bx, by - 46), (bx + 30, by - 56), (bx + 56, by - 36), (bx + 58, by + 8), (bx + 44, by + 46), (bx + 12, by + 54), (bx - 10, by + 34), (bx - 12, by - 10)), if calc.rem(k, 2) == 0 { rgb("#cfb480") } else { rgb("#c2a672") }, shD, 1.8pt, n: 8)
      // 节上斑点与阴影
      for j in range(0, 10) { draw.circle(P(bx + 10 + calc.rem(j * 13, 34), by - 24 + calc.rem(j * 11, 56)), radius: 2.2 * u, fill: shS, stroke: none) }
      curve(((bx + 6, by + 34), (bx + 30, by + 44), (bx + 52, by + 34)), th: 2.0pt, col: shS, n: 5)
    }
    // 尾扇（尾节 + 尾肢，圆叶状，边缘密生羽状刚毛）
    for (cx2, cy2, rx2, ry2, ang) in ((830, 790, 34, 58, -25), (872, 828, 38, 56, 0), (850, 890, 34, 46, 25)) {
      let a = ang * 1deg
      let pts = ()
      for i in range(0, 22) { let t = i / 22 * 6.2832; let lx = rx2 * calc.cos(t); let ly = ry2 * calc.sin(t); pts.push((cx2 + lx * calc.cos(a) - ly * calc.sin(a), cy2 + lx * calc.sin(a) + ly * calc.cos(a))) }
      blob(pts, rgb("#d0b480"), shD, 1.8pt, n: 8)
      for j in range(0, 26) {
        let t = j / 26 * 6.2832
        if calc.cos(t) > -0.2 {
          let lx = (rx2 + 4) * calc.cos(t); let ly = (ry2 + 4) * calc.sin(t)
          let px = cx2 + lx * calc.cos(a) - ly * calc.sin(a); let py = cy2 + lx * calc.sin(t * 0) * 0 + lx * calc.sin(a) + ly * calc.cos(a)
          line(px, py, px + 20 * calc.cos(t + ang * 0.017), py + 15 * calc.sin(t) + 4, th: 1.3pt, col: "#4a3a22")
        }
      }
    }
    // 鳃腔寄生部位红圈（大体胸甲中后部）与连向 6/7 号红圈的红线
    draw.circle(P(486, 844), radius: 52 * u, fill: none, stroke: (paint: redc, thickness: 3.2pt))
    draw.line(P(520, 808), P(596, 760), stroke: (paint: redc, thickness: 2.8pt))
    // 5 → 8 青绿箭头（向左上）
    arrow(((450, 706), (390, 688), (330, 676), (282, 676)), teal, th: 10pt, scale: 1.8)
  }

  // ══════════════ 8 雌成体（左侧，育儿囊）══════════════
  {
    T(60, 372, [8], size: 19pt, weight: "bold")
    T(276, 372, [♀], size: 22pt)
    let cx = 176; let cy = 524
    // 体（宽卵形，分节，乳白至淡粉）
    for k in range(0, 6) {
      let yy = cy - 120 + k * 40
      let hw = 92 - k * 6 + 10 * calc.sin(k / 5 * 3.14)
      let topw = hw - 10
      blob(((cx - topw, yy), (cx, yy - 14), (cx + topw, yy), (cx + hw, yy + 32), (cx + hw - 8, yy + 56), (cx, yy + 66), (cx - hw + 8, yy + 56), (cx - hw, yy + 32)), if calc.rem(k, 2) == 0 { rgb("#e4d4c4") } else { rgb("#d8c4b4") }, rgb("#6a5a4a"), 1.8pt, n: 8)
      // 中轴淡粉区
      blob(((cx - hw * 0.45, yy + 16), (cx, yy + 10), (cx + hw * 0.45, yy + 16), (cx + hw * 0.4, yy + 46), (cx, yy + 52), (cx - hw * 0.4, yy + 46)), rgb("#f0d0c8"), rgb("#f0d0c800"), 0.2pt, n: 6)
    }
    // 头端帽状板
    blob(((cx - 62, cy - 126), (cx, cy - 148), (cx + 62, cy - 126), (cx + 70, cy - 92), (cx, cy - 76), (cx - 70, cy - 92)), rgb("#d8c8b8"), rgb("#6a5a4a"), 1.9pt)
    // 后端育儿囊（密集成簇的小叶/幼体）
    for j in range(0, 16) {
      let px = cx + 6 + calc.rem(j * 19, 92) - 18 ; let py = cy + 150 + calc.rem(j * 13, 44) + 10 * calc.sin(j)
      draw.circle(P(px, py), radius: (13 - calc.rem(j, 3) * 2) * u, fill: rgb("#e8dccc"), stroke: (paint: rgb("#6a5a4a"), thickness: 1.4pt))
    }
    // 侧缘小叶片
    for k in range(0, 5) {
      for sgn in (-1, 1) {
        let yy = cy - 80 + k * 42
        blob(((cx + sgn * 84, yy), (cx + sgn * 110, yy - 8), (cx + sgn * 118, yy + 16), (cx + sgn * 98, yy + 30)), rgb("#e0d0c0"), rgb("#6a5a4a"), 1.4pt, n: 6)
      }
    }
  }

  // ══════════════ 6 雄体、7 雌幼体（中央红圆圈）══════════════
  {
    T(590, 360, [6], size: 19pt, weight: "bold")
    T(390, 520, [7], size: 19pt, weight: "bold")
    draw.circle(P(646, 652), radius: 202 * u, fill: rgb("#fbf6f4"), stroke: (paint: redc, thickness: 3.8pt))
    // —— 6 雄体（上，小，淡粉）——
    let mx = 660; let my = 486
    for k in range(0, 6) {
      let yy = my - 48 + k * 16
      blob(((mx - 34 + k * 3, yy), (mx, yy - 7), (mx + 34 - k * 3, yy), (mx + 30 - k * 3, yy + 13), (mx, yy + 16), (mx - 30 + k * 3, yy + 13)), if calc.rem(k, 2) == 0 { rgb("#e8c8c0") } else { rgb("#dcb8b0") }, rgb("#7a5a52"), 1.4pt, n: 6)
      curve(((mx - 16, yy + 4), (mx, yy + 7), (mx + 16, yy + 4)), th: 1.6pt, col: "#f4e4e0", n: 4)
    }
    T(764, 520, [♂], size: 20pt)

    // —— 7 雌幼体（下，较大，淡粉，具育卵板雏形）——
    let fx = 618; let fy = 646
    for k in range(0, 7) {
      let yy = fy - 100 + k * 27
      let hw = 44 + 10 * calc.sin((k + 0.5) / 7 * 3.14)
      blob(((fx - hw, yy), (fx, yy - 12), (fx + hw, yy), (fx + hw - 4, yy + 22), (fx, yy + 28), (fx - hw + 4, yy + 22)), if calc.rem(k, 2) == 0 { rgb("#e8cec4") } else { rgb("#dcbdb2") }, rgb("#7a5a52"), 1.6pt, n: 6)
      blob(((fx - hw * 0.45, yy + 6), (fx, yy + 2), (fx + hw * 0.45, yy + 6), (fx + hw * 0.4, yy + 18), (fx, yy + 22), (fx - hw * 0.4, yy + 18)), rgb("#f4dcd4"), rgb("#f4dcd400"), 0.2pt, n: 6)
    }
    // 头端帽
    blob(((fx - 38, fy - 108), (fx, fy - 122), (fx + 38, fy - 108), (fx + 44, fy - 82), (fx, fy - 70), (fx - 44, fy - 82)), rgb("#e4ccc2"), rgb("#7a5a52"), 1.7pt)
    // 后端幼体/附肢簇
    for j in range(0, 9) {
      let px = fx - 20 + calc.rem(j * 13, 46); let py = fy + 114 + calc.rem(j * 9, 34)
      draw.circle(P(px, py), radius: (9 - calc.rem(j, 3)) * u, fill: rgb("#ecd8cc"), stroke: (paint: rgb("#7a5a52"), thickness: 1.2pt))
    }
    // 侧缘叶
    for k in range(0, 4) {
      for sgn in (-1, 1) { let yy = fy - 70 + k * 44; blob(((fx + sgn * 50, yy), (fx + sgn * 70, yy - 6), (fx + sgn * 74, yy + 14), (fx + sgn * 58, yy + 24)), rgb("#e8d0c6"), rgb("#7a5a52"), 1.3pt, n: 6) }
    }
    T(795, 610, [幼体♀], size: 11pt)

    // 7 → 8 青绿箭头（向左）
    arrow(((486, 690), (420, 692), (356, 688), (300, 678)), teal, th: 10pt, scale: 1.8)
  }

  // ══════════════ 顶部 1 → 2 红色粗箭头 ══════════════
  arrow(((212, 86), (300, 70), (390, 62), (478, 74)), redc, th: 11pt, scale: 1.9)
})
