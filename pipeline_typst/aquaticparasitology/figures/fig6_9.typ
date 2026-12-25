// ── 图 6.9 舌形虫生活史：卵（1）→ 鱼类中间宿主（2）→ 幼虫（3）→ 海龟终宿主
// （4）→ 雌雄成虫（5）。原图 1250×1086；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.197cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1086
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.597cm), fill: white, stroke: none)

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
  let blob(pts, fill, sc, th, n: 10) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, dash: none, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th, dash: dash))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a3222") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a3222", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let feather(x1, y1, x2, y2, th: 0.9pt, col: "#2a2a20", barbs: 6, len: 5) = {
    line(x1, y1, x2, y2, th: th, col: col)
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    if L > 0.1 {
      let nx = -dy / L; let ny = dx / L
      for k in range(1, barbs + 1) {
        let t = k / (barbs + 1)
        let px = x1 + dx * t; let py = y1 + dy * t
        line(px, py, px + nx * len + dx / L * len * 0.4, py + ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
        line(px, py, px - nx * len + dx / L * len * 0.4, py - ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
      }
    }
  }
  let arrow(pts, col, th: 9pt, scale: 1.7, n: 12) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th), mark: (end: "stealth", fill: C(col), scale: scale))
  let teal = rgb("#6cc8b8"); let redc = rgb("#e86864")

  // ══════════════ 1 虫卵（青色圆圈内 5 枚）══════════════
  {
    T(344, 42, [1], size: 19pt, weight: "bold")
    draw.circle(P(492, 166), radius: 165 * u, fill: rgb("#f2f8f6"), stroke: (paint: teal, thickness: 3.4pt))
    // 五枚卵：外透明膜 + 内蓝灰色卵细胞 + 胚胎（C 形幼虫）
    let egg(cx, cy, r, embryo) = {
      draw.circle(P(cx, cy), radius: r * u, fill: rgb("#d8dce8"), stroke: (paint: rgb("#8a94a8"), thickness: 1.6pt))
      draw.circle(P(cx, cy), radius: (r * 0.72) * u, fill: rgb("#b8cce0"), stroke: (paint: rgb("#7a8ea8"), thickness: 1.2pt))
      // 卵内颗粒
      for j in range(0, 14) {
        let a = j * 0.9; let rr = r * (0.2 + 0.4 * calc.sin(j * 1.7) * calc.sin(j * 1.7))
        draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: 2.6 * u, fill: rgb("#9ab0cc"), stroke: none)
      }
      if embryo {
        // C 形胚胎（浅蓝灰，带分节）
        curve(((cx + 8, cy - 20), (cx - 12, cy - 18), (cx - 20, cy + 2), (cx - 8, cy + 20), (cx + 12, cy + 16)), th: 11pt, col: "#5a6a7a", n: 10)
        curve(((cx + 8, cy - 20), (cx - 12, cy - 18), (cx - 20, cy + 2), (cx - 8, cy + 20), (cx + 12, cy + 16)), th: 7pt, col: "#c8d6e4", n: 10)
        for j in range(0, 5) { line(cx - 16 + j * 7, cy - 10 + j * 4, cx - 10 + j * 7, cy - 4 + j * 4, th: 0.9pt, col: "#4a5a6a") }
      }
    }
    egg(410, 88, 46, true)
    egg(548, 74, 48, true)
    egg(392, 190, 46, false)
    egg(588, 196, 47, true)
    egg(504, 256, 44, true)
    // 连接线：1 号圈 → 海龟颈部小圈
    draw.line(P(505, 330), P(565, 720), stroke: (paint: teal, thickness: 3.2pt))
  }

  // ══════════════ 2 鱼类中间宿主（右上）══════════════
  {
    T(920, 154, [2], size: 19pt, weight: "bold")
    // 尾鳍（右侧叉形）
    blob(((1115, 235), (1158, 200), (1198, 168), (1212, 190), (1190, 228), (1176, 250), (1205, 278), (1222, 300), (1192, 298), (1150, 272), (1118, 265)), rgb("#cfd8e0"), rgb("#3a4a56"), 1.3pt)
    for j in range(0, 7) { line(1120, 240 + j * 4, 1198, 185 + j * 16, th: 0.8pt, col: "#5a6a78") }
    // 背鳍（前部硬棘 + 后部软条）
    let dp = ((936, 192), (952, 166), (966, 182), (982, 158), (996, 176), (1012, 154), (1028, 174), (1044, 156), (1060, 178), (1078, 168), (1096, 190), (1080, 206), (1020, 205))
    blob(dp, rgb("#c8d2da"), rgb("#3a4a56"), 1.2pt, n: 3)
    for j in range(0, 8) { line(946 + j * 17, 195 - j * 2, 952 + j * 17, 162 - j * 1, th: 0.9pt, col: "#4a5a68") }
    // 臀鳍 + 腹鳍
    blob(((1078, 292), (1108, 272), (1128, 278), (1110, 296), (1090, 300)), rgb("#c8d2da"), rgb("#3a4a56"), 1.1pt, n: 4)
    blob(((1002, 300), (1024, 322), (1036, 346), (1018, 340), (1000, 320)), rgb("#c8d2da"), rgb("#3a4a56"), 1.1pt, n: 4)
    // 躯干（银灰蓝，背深腹浅）
    let body = ((896, 236), (912, 206), (944, 186), (984, 176), (1030, 176), (1078, 188), (1112, 214), (1128, 246), (1122, 280), (1100, 296), (1064, 304), (1020, 308), (980, 308), (944, 302), (916, 288), (898, 264))
    blob(body, rgb("#b8c4cc"), rgb("#3a4a56"), 1.5pt)
    // 背部深色
    blob(((912, 206), (944, 186), (1010, 176), (1078, 188), (1112, 214), (1090, 226), (1040, 214), (980, 212), (940, 224)), rgb("#7e909c"), rgb("#7e909c00"), 0.2pt)
    // 腹部亮色
    blob(((912, 280), (960, 296), (1040, 300), (1096, 288), (1100, 272), (1040, 282), (970, 278), (930, 266)), rgb("#e0e6e8"), rgb("#e0e6e800"), 0.2pt)
    // 鳃盖弧线
    curve(((944, 200), (960, 240), (956, 284), (934, 298)), th: 1.6pt, col: "#3a4a56")
    curve(((932, 210), (944, 244), (940, 280)), th: 1.0pt, col: "#6a7a86")
    // 眼
    draw.circle(P(924, 232), radius: 14 * u, fill: rgb("#f0f0e8"), stroke: (paint: rgb("#2a343a"), thickness: 1.4pt))
    draw.circle(P(924, 232), radius: 7 * u, fill: rgb("#141a1e"), stroke: none)
    draw.circle(P(920, 228), radius: 2.6 * u, fill: rgb("#f4f4ec"), stroke: none)
    // 口
    curve(((900, 258), (912, 252), (926, 256)), th: 1.6pt, col: "#2a343a")
    // 鳞片弧线与侧线
    curve(((960, 246), (1010, 232), (1070, 228), (1110, 236)), th: 1.2pt, col: "#4a5a66")
    for j in range(0, 5) {
      for k in range(0, 7) {
        let px = 968 + k * 20 + calc.rem(j, 2) * 8; let py = 220 + j * 16
        curve(((px, py), (px + 6, py - 7), (px + 13, py - 8)), th: 0.8pt, col: "#5a6a76")
      }
    }
    // 胸鳍
    blob(((946, 262), (982, 258), (1002, 280), (984, 292), (952, 284)), rgb("#c8d2da"), rgb("#3a4a56"), 1.1pt)
    // 腹部分泌物/附着部位红圈
    draw.circle(P(1034, 276), radius: 18 * u, fill: rgb("#e8686420"), stroke: (paint: redc, thickness: 3.0pt))
    // 红圈 → 3 号圈（红色连线）
    draw.line(P(1034, 294), P(990, 768), stroke: (paint: redc, thickness: 2.6pt))
  }

  // ══════════════ 3 感染期幼虫（红圈内 3 条 C 形幼虫）══════════════
  {
    T(880, 692, [3], size: 19pt, weight: "bold")
    draw.circle(P(990, 930), radius: 162 * u, fill: rgb("#fbfcfa"), stroke: (paint: redc, thickness: 3.4pt))
    // C 形幼虫：粗管 + 分节环纹 + 外缘细毛
    let larva(cx, cy, rx, ry, a0, a1, th: 20pt) = {
      let pts = ()
      for i in range(0, 15) {
        let a = (a0 + (a1 - a0) * i / 14) * 1deg
        pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
      }
      curve(pts, th: th + 5pt, col: "#3a4a52", n: 10)
      curve(pts, th: th, col: "#c8d4d8", n: 10)
      // 分节横纹
      for i in range(1, 14) {
        let a = (a0 + (a1 - a0) * i / 14) * 1deg
        let px = cx + rx * calc.cos(a); let py = cy + ry * calc.sin(a)
        let nx = -calc.sin(a); let ny = calc.cos(a)
        line(px - nx * 24 - 18 * calc.cos(a) * 0.0, py - ny * 24, px + nx * 24, py + ny * 24, th: 1.2pt, col: "#5a6a72")
      }
      // 外缘细毛（外侧）
      for i in range(0, 20) {
        let a = (a0 + (a1 - a0) * i / 19) * 1deg
        let rr = 1.0
        let px = cx + (rx + 22) * calc.cos(a); let py = cy + (ry + 22) * calc.sin(a)
        line(px, py, px + 14 * calc.cos(a), py + 14 * calc.sin(a), th: 0.8pt, col: "#5a6a72")
      }
    }
    // 三条 C 形幼虫（朝向与原图一致：左侧一条、上方一条、下方一条）
    larva(930, 882, 54, 84, 95, 315, th: 24pt)
    larva(1012, 816, 48, 66, 205, 445, th: 22pt)
    larva(1008, 990, 72, 50, 165, 405, th: 24pt)
  }

  // ══════════════ 4 海龟（中央下方，详细）══════════════
  {
    T(500, 500, [4], size: 19pt, weight: "bold")
    let skin = rgb("#7e7a50"); let skinD = rgb("#3a3820"); let scute = rgb("#9a9656"); let scuteD = rgb("#545028"); let orange = rgb("#c8843a")
    // 远侧前肢（在身体后层，深色带橙鳞）
    blob(((470, 800), (540, 800), (600, 840), (640, 900), (650, 960), (620, 990), (580, 950), (530, 890), (480, 850)), rgb("#6e6a46"), skinD, 1.4pt)
    // 后肢（小，左下）
    blob(((190, 900), (240, 890), (300, 910), (330, 950), (310, 985), (270, 975), (220, 945), (175, 925)), rgb("#77744a"), skinD, 1.4pt)
    // 尾及后躯皮肤（连接背甲后缘与尾/后肢）
    blob(((268, 850), (200, 870), (150, 900), (115, 935), (112, 955), (140, 962), (190, 942), (250, 918), (286, 880)), rgb("#77744a"), skinD, 1.4pt)
    blob(((150, 900), (112, 920), (86, 944), (108, 955), (148, 930)), rgb("#77744a"), skinD, 1.2pt)
    // 背甲（隆起椭圆，橄榄绿；甲片分块）
    let shell = ((280, 760), (330, 710), (410, 682), (500, 672), (580, 690), (640, 730), (660, 780), (640, 820), (590, 850), (510, 870), (420, 878), (340, 868), (285, 842), (262, 805))
    blob(shell, scute, scuteD, 1.8pt)
    // 甲片分割线（椎盾 5 块 + 肋盾）
    curve(((300, 790), (360, 752), (450, 730), (540, 730), (620, 756)), th: 1.6pt, col: scuteD)
    curve(((285, 830), (350, 800), (450, 780), (550, 780), (630, 800)), th: 1.6pt, col: scuteD)
    for j in range(0, 6) {
      let x0 = 340 + j * 48
      line(x0, 740 - j * 10, x0 - 6, 800 - j * 4, th: 1.4pt, col: scuteD)
      line(x0 + 4, 800 - j * 4, x0 - 4, 862 - j * 12, th: 1.4pt, col: scuteD)
    }
    // 甲片高光/纹理点
    for j in range(0, 22) { draw.circle(P(330 + calc.rem(j * 47, 280), 740 + calc.rem(j * 23, 110)), radius: 3.0 * u, fill: rgb("#b0ac6a"), stroke: none) }
    // 背甲前缘盾片（颈上方小甲片，橙褐）
    blob(((590, 700), (640, 676), (690, 684), (700, 712), (650, 726), (604, 720)), rgb("#8a7a4a"), skinD, 1.4pt)
    // 颈（伸向右上，皱褶皮肤）
    blob(((590, 750), (630, 730), (670, 716), (712, 718), (716, 752), (690, 778), (640, 792), (598, 796), (574, 778)), rgb("#8a8656"), skinD, 1.5pt)
    // 头（楔形，鳞片，眼，喙）
    blob(((690, 712), (720, 690), (762, 682), (796, 698), (806, 726), (790, 752), (754, 770), (716, 768), (694, 748)), rgb("#8e8a5a"), skinD, 1.6pt)
    // 头部鳞片（橙褐与深色相间）
    for (p, rx, ry, col) in (((712, 712), 10, 7, orange), ((734, 700), 11, 8, rgb("#6e6a42")), ((756, 696), 10, 7, orange), ((778, 706), 9, 7, rgb("#6e6a42")), ((794, 724), 8, 6, orange), ((768, 742), 11, 8, rgb("#6e6a42")), ((742, 752), 11, 7, orange), ((716, 742), 10, 8, rgb("#6e6a42")), ((732, 722), 9, 7, orange)) {
      draw.circle(P(p.at(0), p.at(1)), radius: (rx * u, ry * u), fill: col, stroke: (paint: skinD, thickness: 1.0pt))
    }
    // 眼
    draw.circle(P(746, 716), radius: 13 * u, fill: rgb("#d8d0b8"), stroke: (paint: rgb("#2a2814"), thickness: 1.4pt))
    draw.circle(P(748, 716), radius: 7 * u, fill: rgb("#14140c"), stroke: none)
    draw.circle(P(745, 713), radius: 2.4 * u, fill: rgb("#f0ecd8"), stroke: none)
    // 喙（嘴）
    curve(((796, 730), (784, 742), (762, 748), (744, 746)), th: 1.8pt, col: "#2a2814")
    // 颈部小圈（青绿；1 号与 4 号的连接点）
    draw.circle(P(566, 724), radius: 16 * u, fill: rgb("#6cc8b820"), stroke: (paint: teal, thickness: 3.0pt))
    // 近侧前肢（巨大，向左下展开，鳞片状大斑）
    let flipper = ((420, 800), (470, 780), (520, 800), (560, 850), (560, 920), (520, 990), (450, 1050), (380, 1090), (320, 1105), (278, 1090), (300, 1040), (340, 970), (370, 900), (388, 840))
    blob(flipper, rgb("#8a8656"), skinD, 1.8pt)
    // 前肢鳞片（橙褐/深橄榄大块，沿前肢长轴排列）
    for j in range(0, 9) {
      let t = j / 8
      let cxf = 430 - 130 * t - 20 * t * t; let cyf = 835 + 235 * t
      for m in (-1, 0, 1) {
        let rx = 24 - 8 * t; let ry = 17 - 5 * t
        let col = if calc.rem(j + m + 4, 3) == 0 { orange } else if calc.rem(j + m + 4, 3) == 1 { rgb("#5e5a36") } else { rgb("#a8a064") }
        draw.circle(P(cxf + m * (rx * 1.5), cyf + m * 4), radius: (rx * u, ry * u), fill: col, stroke: (paint: skinD, thickness: 1.0pt))
      }
    }
    // 前肢指端爪
    for j in range(0, 3) { line(290 + j * 16, 1095, 280 + j * 14, 1112, th: 2.0pt, col: skinD) }
    // 腹部/体侧橙色斑（颈与壳之间）
    for (p, rx, ry) in (((586, 800), 22, 13), ((620, 790), 18, 11), ((560, 846), 14, 10), ((604, 836), 14, 10)) {
      draw.circle(P(p.at(0), p.at(1)), radius: (rx * u, ry * u), fill: orange, stroke: (paint: skinD, thickness: 1.0pt))
    }
    // 后肢鳞片
    for j in range(0, 5) { draw.circle(P(210 + j * 22, 925 + j * 6), radius: (10 * u, 8 * u), fill: if calc.rem(j, 2) == 0 { orange } else { rgb("#5e5a36") }, stroke: (paint: skinD, thickness: 0.9pt)) }
    // 背甲边缘高光与前缘皮肤
    curve(((300, 742), (380, 700), (480, 680), (570, 696), (630, 730)), th: 2.4pt, col: "#b4ac6a20")
  }

  // ══════════════ 5 成虫（左上：雌虫大、雄虫小）══════════════
  {
    T(15, 222, [5], size: 19pt, weight: "bold")
    // 通用：简化舌形虫（环纹体 + 蓝色消化/阴道管 + 粉红受精囊）
    let worm(cx, cy, hw, hh, female) = {
      let ys = (-1.0, -0.92, -0.75, -0.45, -0.1, 0.25, 0.55, 0.8, 0.95, 1.0)
      let ws = (0.18, 0.62, 0.9, 1.0, 0.92, 0.78, 0.58, 0.38, 0.22, 0.1)
      let hwf = y => {
        let t = (y - (cy - hh)) / (2 * hh)
        let tt = calc.max(0, calc.min(0.999, t)) * 9
        let i = calc.floor(tt)
        return hw * (ws.at(i) + (ws.at(i + 1) - ws.at(i)) * (tt - i))
      }
      // 逐节色带
      let n = 26
      for k in range(0, n) {
        let ya = cy - hh + (2 * hh) * k / n; let yb = cy - hh + (2 * hh) * (k + 1) / n
        let wa = hwf(ya); let wb = hwf(yb)
        let poly = ((cx - wa, ya), (cx, ya + 4), (cx + wa, ya), (cx + wb, yb), (cx, yb + 4), (cx - wb, yb))
        draw.line(close: true, fill: if calc.rem(k, 2) == 0 { rgb("#d8b574") } else { rgb("#d0ad6a") }, stroke: none, ..poly.map(p => P(p.at(0), p.at(1))))
      }
      // 环纹线
      for k in range(0, n + 1) {
        let yy = cy - hh + (2 * hh) * k / n; let w = hwf(yy)
        curve(((cx - w, yy), (cx, yy + 5), (cx + w, yy)), th: 0.9pt, col: "#8a6838", n: 4)
      }
      // 外轮廓
      let outl = ()
      for y in range(0, 21, step: 1) { let yy = cy - hh + 2 * hh * y / 20; outl.push((cx - hwf(yy), yy)) }
      for y in range(0, 21, step: 1) { let yy = cy + hh - 2 * hh * y / 20; outl.push((cx + hwf(yy), yy)) }
      draw.line(close: true, fill: none, stroke: (paint: rgb("#5a3e1e"), thickness: 1.2pt), ..outl.map(p => P(p.at(0), p.at(1))))
      // 肠 + 阴道（蓝色纵行/盘绕管）
      let px = if female { -0.15 * hw } else { 0.12 * hw }
      curve(((cx + px, cy - hh * 0.88), (cx + px - 0.15 * hw, cy - hh * 0.3), (cx + px + 0.1 * hw, cy), (cx + px - 0.2 * hw, cy + hh * 0.4), (cx + px, cy + hh * 0.88)), th: 6pt, col: "#2a4450", n: 10)
      curve(((cx + px, cy - hh * 0.88), (cx + px - 0.15 * hw, cy - hh * 0.3), (cx + px + 0.1 * hw, cy), (cx + px - 0.2 * hw, cy + hh * 0.4), (cx + px, cy + hh * 0.88)), th: 3.6pt, col: "#6e9aac", n: 10)
      // 受精囊（粉红）
      if female {
        blob(((cx - 0.45 * hw, cy - hh * 0.5), (cx - 0.1 * hw, cy - hh * 0.52), (cx - 0.06 * hw, cy - hh * 0.1), (cx - 0.14 * hw, cy + hh * 0.28), (cx - 0.4 * hw, cy + hh * 0.3), (cx - 0.46 * hw, cy - hh * 0.1)), rgb("#e8c4b0"), rgb("#5a3a2a"), 0.9pt)
        for j in range(0, 24) { draw.circle(P(cx - 0.4 * hw + calc.rem(j * 7, 22), cy - hh * 0.42 + (calc.rem(j * 13, 40) / 40.0) * (hh * 0.66)), radius: 1.4 * u, fill: rgb("#b08070"), stroke: none) }
      }
      // 卵巢小环（右侧）
      if female {
        for j in range(0, 6) {
          let yy = cy - hh * 0.45 + j * hh * 0.16
          oval(cx + 0.28 * hw, yy, 0.12 * hw, 0.055 * hh, fill: rgb("#f0d8cc"), sc: "#3e5a66", th: 2.0pt)
        }
      }
      // 顶端钩与口
      line(cx - 0.1 * hw, cy - hh, cx - 0.25 * hw, cy - hh + 14, th: 1.8pt, col: "#1a3a3a")
      line(cx + 0.1 * hw, cy - hh, cx + 0.22 * hw, cy - hh + 14, th: 1.8pt, col: "#1a3a3a")
      draw.circle(P(cx, cy - hh + 8), radius: 3.5 * u, fill: rgb("#2a1a12"), stroke: none)
      // 顶端小乳突
      draw.circle(P(cx - 0.18 * hw, cy - hh - 2), radius: 4 * u, fill: rgb("#d0ae72"), stroke: (paint: rgb("#5a3e1e"), thickness: 0.9pt))
      draw.circle(P(cx + 0.18 * hw, cy - hh - 4), radius: 4 * u, fill: rgb("#d0ae72"), stroke: (paint: rgb("#5a3e1e"), thickness: 0.9pt))
    }
    // 雌虫（左，大）
    worm(70, 415, 40, 185, true)
    T(105, 500, [♀], size: 20pt)
    // 雄虫（右，小）
    worm(170, 428, 34, 152, false)
    T(250, 432, [♂], size: 20pt)
  }

  // ══════════════ 流程箭头（粗青绿色）══════════════
  arrow(((150, 172), (200, 130), (250, 104), (296, 88)), teal, th: 10pt, scale: 1.9)
  arrow(((692, 44), (760, 40), (820, 62), (884, 98)), teal, th: 10pt, scale: 1.9)
  arrow(((1158, 398), (1172, 470), (1164, 540), (1138, 592)), teal, th: 10pt, scale: 1.9)
  arrow(((738, 1050), (690, 1068), (630, 1070), (578, 1062)), teal, th: 10pt, scale: 1.9)
  arrow(((96, 758), (66, 700), (46, 640), (36, 580)), teal, th: 10pt, scale: 1.9)
})
