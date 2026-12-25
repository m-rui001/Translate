// ── 图 6.3 寄生桡足类（Lernaeocera 型）的生活史与宿主鱼感染示意 ─────────────
// 原图 1250×1083：1 自由游泳的桡足幼体；2 雄幼体；3 雌幼体；4 成虫雌体；
// 5 鱼体组织内固着（局部放大）；右下方为宿主鱼。坐标沿用原图像素。
#set page(width: 15.1cm, height: 13.163cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1083
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9.5pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.563cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 10) = {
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
  let blob(pts, fill, sc, th, n: 10) = draw.line(close: true, fill: fill, stroke: (paint: sc, thickness: th), ..cr(pts, n: n))
  // 平滑开放曲线（用于附肢、轮廓阴影）
  let curve(pts, th: 1.0pt, col: black, dash: none, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: if type(col) == str { rgb(col) } else { col }, thickness: th, dash: dash))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a3222") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: if type(col) == str { rgb(col) } else { col }, thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a3222", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: rgb(sc), thickness: th))
  // 羽毛状刚毛（每根主轴上生细枝）
  let feather(x1, y1, x2, y2, th: 0.9pt, col: "#2a2a20", barbs: 8, len: 6) = {
    line(x1, y1, x2, y2, th: th, col: col)
    let dx = x2 - x1; let dy = y2 - y1
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / L; let ny = dx / L
    for k in range(1, barbs + 1) {
      let t = k / (barbs + 1)
      let px = x1 + dx * t; let py = y1 + dy * t
      line(px, py, px + nx * len + dx / L * len * 0.4, py + ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
      line(px, py, px - nx * len + dx / L * len * 0.4, py - ny * len + dy / L * len * 0.4, th: th * 0.65, col: col)
    }
  }
  let arrow(pts, col, th: 5.0pt, scale: 1.0) = draw.line(
    ..cr(pts, closed: false, n: 12), stroke: (paint: col, thickness: th), mark: (end: "stealth", fill: col, scale: scale),
  )

  let teal = rgb("#5cc4b4")
  let redc = rgb("#d94a48")

  // ══════════════ 宿主鱼（右下方，约占半幅）══════════════
  {
    // 尾鳍（先画在鱼体后层）
    let fin = rgb("#8a8a58"); let finDark = rgb("#5a5c3a"); let finLite = rgb("#b0ac74")
    blob(((1085, 700), (1150, 650), (1190, 620), (1210, 650), (1190, 700), (1225, 745), (1200, 790), (1228, 825), (1195, 855), (1155, 875), (1105, 835)), fin, finDark, 1.2pt)
    // 尾鳍鳍条
    for j in range(0, 9) {
      let yy = 640 + j * 26
      curve(((1110, 720 + j * 4), (1170, yy + 10), (1205, yy)), th: 0.8pt, col: finDark)
    }
    // 背鳍（多棘，位于鱼体背缘上方；尖锐鳍棘与鳍膜）
    let finC = rgb("#8a8a58"); let finD = rgb("#5a5c3a")
    let dp = ()
    for j in range(0, 14) {
      let bx = 500 + j * 32
      let by = 800 - j * 7
      dp.push((bx, by))
    }
    for j in range(0, 14) {
      let bx = 500 + j * 32
      let by = 800 - j * 7
      dp.push((bx + 5, by - 55 - 10 * calc.sin(j / 13 * 3.14)))
      dp.push((bx + 11, by - 100 - 28 * calc.sin(j / 13 * 3.14)))
      dp.push((bx + 17, by - 55 - 10 * calc.sin(j / 13 * 3.14)))
    }
    dp.push((950, 720)); dp.push((900, 748)); dp.push((820, 738)); dp.push((740, 742)); dp.push((650, 762)); dp.push((560, 790))
    draw.line(..dp.map(p => P(p.at(0), p.at(1))), close: true, fill: finC, stroke: (paint: finD, thickness: 1.0pt))
    // 鳍棘与鳍条
    for j in range(0, 13) {
      let bx = 505 + j * 32
      let by = 800 - j * 7
      line(bx + 5, by, bx + 13, by - 96 - 26 * calc.sin(j / 13 * 3.14), th: 1.1pt, col: "#4a4c2e")
      line(bx + 14, by - 8, bx + 28, by - 55 - 8 * calc.sin(j / 13 * 3.14), th: 0.7pt, col: "#4a4c2e")
    }
    // 臀鳍（腹缘后部）
    let anal = ((760, 905), (800, 990), (840, 1005), (870, 975), (890, 990), (915, 960), (940, 975), (960, 940), (990, 950), (1010, 915), (960, 895), (880, 885))
    blob(anal, fin, finDark, 1.0pt, n: 4)
    for j in range(0, 8) {
      let x0 = 790 + j * 26
      line(x0, 900, x0 + 10, 1000 - j * 7, th: 0.9pt, col: finDark)
    }
    // 主躯干轮廓
    let bodyPts = (
      (284, 892), (296, 862), (330, 832), (380, 805), (445, 782), (510, 762), (575, 740),
      (620, 715), (670, 695), (730, 688), (800, 688), (880, 694), (960, 700), (1030, 700),
      (1080, 690), (1112, 690), (1125, 720), (1122, 770), (1110, 820), (1085, 850),
      (1060, 852), (1000, 845), (940, 862), (880, 890), (820, 915), (760, 938),
      (700, 955), (640, 962), (580, 958), (525, 945), (470, 930), (420, 922),
      (370, 922), (326, 920), (294, 912),
    )
    // 鱼体渐层：底色（背部深橄榄绿、腹部浅黄褐）
    blob(bodyPts, rgb("#7e7c4e"), rgb("#3a3a22"), 1.4pt)
    // 背部较深色带
    blob(((330, 832), (445, 782), (575, 745), (670, 698), (800, 690), (960, 702), (1080, 692), (1118, 728), (1080, 760), (980, 772), (860, 768), (740, 772), (620, 790), (500, 820), (400, 850)), rgb("#5e6238"), rgb("#5e623800"), 0.2pt)
    // 腹部亮带
    blob(((350, 900), (470, 925), (580, 952), (700, 950), (820, 916), (960, 862), (1080, 845), (1080, 800), (960, 820), (820, 858), (690, 880), (560, 892), (440, 880)), rgb("#b8b084"), rgb("#b8b08400"), 0.2pt)
    // 头部蓝灰色斑（鳃盖与吻部）
    blob(((300, 880), (330, 840), (390, 815), (450, 815), (460, 870), (430, 905), (370, 915), (310, 905)), rgb("#9aa8a0"), rgb("#9aa8a000"), 0.2pt)
    blob(((355, 890), (400, 870), (445, 880), (440, 915), (390, 920), (355, 908)), rgb("#c0c8bc"), rgb("#c0c8bc00"), 0.2pt)
    // 眼（大圆，白底黑瞳）
    draw.circle(P(405, 874), radius: 30 * u, fill: rgb("#f0eee0"), stroke: (paint: rgb("#2a2a1a"), thickness: 1.4pt))
    draw.circle(P(407, 874), radius: 17 * u, fill: rgb("#141410"), stroke: none)
    draw.circle(P(401, 868), radius: 5 * u, fill: rgb("#f8f4e8"), stroke: none)
    // 口（微张，下颌）
    curve(((288, 902), (310, 894), (340, 896), (360, 905)), th: 2.0pt, col: "#3a3a22")
    curve(((292, 898), (315, 908), (345, 912), (362, 908)), th: 1.3pt, col: "#5a4a3a")
    // 鳃盖弧线
    curve(((470, 812), (492, 870), (482, 925), (440, 942)), th: 1.6pt, col: "#3a3a22")
    curve(((458, 820), (478, 872), (468, 918), (432, 936)), th: 1.0pt, col: "#6a6a48")
    // 体侧横向细纹与斑点
    for j in range(0, 14) {
      let x0 = 520 + j * 38
      curve(((x0, 900 - j * 7), (x0 + 18, 880 - j * 7), (x0 + 40, 884 - j * 7)), th: 0.8pt, col: "#4a4a2c")
    }
    for (i, p) in ((0, (540, 780)), (1, (600, 760)), (2, (680, 730)), (3, (760, 720)), (4, (840, 725)), (5, (920, 735)), (6, (1000, 730)), (7, (590, 850)), (8, (700, 840)), (9, (820, 830)), (10, (940, 810))) {
      draw.circle(P(p.at(0), p.at(1)), radius: (10 * u, 7 * u), fill: rgb("#5a5a32"), stroke: none)
    }
    // 侧线（弧形浅色虚线）
    for j in range(0, 18) {
      let x0 = 470 + j * 31
      let y0 = 830 + 40 * calc.sin(j / 18 * 3.14) - j * 0.5
      line(x0, y0, x0 + 12, y0 - 2, th: 1.0pt, col: "#3a3a22")
    }
    // 胸鳍（透明扇状，位于眼后下方）
    let pect = ((488, 858), (560, 850), (640, 880), (668, 930), (630, 950), (570, 930), (510, 900))
    blob(pect, rgb("#b0ac80c0"), rgb("#4a4a30"), 1.0pt)
    for j in range(0, 7) {
      line(486, 862 + j * 2, 640 - j * 4, 878 + j * 10, th: 0.8pt, col: "#5a5a38")
    }
    // 腹鳍（小）
    blob(((500, 930), (540, 925), (590, 948), (605, 975), (565, 962), (520, 950)), rgb("#8a8a58"), rgb("#4a4a30"), 0.9pt)
    // 背鳍棘与鳍条（画在躯干之上以保证锯齿可见）
    // 鱼体表面小寄生虫（腹鳍附近附着的小鱼虱/桡足体）
    oval(516, 928, 9, 14, fill: rgb("#6a6a4a"), sc: "#2a2a1a", th: 0.8pt)
    line(506, 924, 496, 918, th: 1.0pt, col: "#2a2a1a"); line(526, 924, 536, 918, th: 1.0pt, col: "#2a2a1a")
    // 腹后部红色圆圈（标示固着部位）与通向放大图 5 的红色引线
    draw.circle(P(758, 994), radius: 34 * u, fill: none, stroke: (paint: redc, thickness: 2.2pt))
    draw.line(P(730, 968), P(400, 800), stroke: (paint: redc, thickness: 1.8pt))
    // 鱼体上的成虫轮廓（红圈内白色小虫体，向上伸出）
    curve(((752, 1004), (748, 984), (758, 966), (772, 958)), th: 3.2pt, col: "#e8e4d0")
    curve(((752, 1004), (748, 984), (758, 966), (772, 958)), th: 1.0pt, col: "#5a5a48")
  }

  // ══════════════ 5 局部放大：宿主组织内固着（红圈）══════════════
  {
    let cx = 214; let cy = 660; let r = 175
    // 圆形裁切：先画淡蓝灰水背景，组织层用 draw.clip 裁到圆内
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#d4dcd8"), stroke: none)
    draw.clip({ draw.circle(P(cx, cy), radius: r * u) }, {
    // 宿主皮肤/鳃组织剖面：顶部墨绿波浪层 + 中间浅绿层 + 底部粉红肉层
    let wob = ((40, 570), (80, 555), (125, 572), (170, 548), (220, 568), (265, 542), (315, 566), (355, 550), (395, 570))
    blob((((20, 470), (20, 568), (90, 578), (150, 582), (220, 578), (290, 580), (340, 574), (420, 580), (420, 470))), rgb("#2a4a22"), rgb("#1a2a14"), 1.4pt, n: 3)
    // 墨绿层内纹理（波浪线）
    for j in range(0, 3) {
      curve(((45, 540 + j * 8), (100, 552 + j * 8), (150, 540 + j * 8), (210, 550 + j * 8), (270, 538 + j * 8), (330, 548 + j * 8), (395, 540 + j * 8)), th: 1.4pt, col: "#4a6a34")
    }
    // 浅绿层（波浪带）
    let band = ((20, 578), (100, 586), (150, 600), (200, 590), (250, 602), (300, 588), (350, 596), (420, 584), (420, 630), (350, 640), (300, 628), (250, 644), (200, 632), (150, 640), (100, 630), (20, 622))
    blob(band, rgb("#a8b888"), rgb("#4a5a3a"), 1.2pt, n: 3)
    // 粉红肌肉层（下部大面积）
    let mus = ((20, 640), (100, 650), (160, 644), (220, 656), (280, 646), (340, 656), (420, 648), (420, 790), (370, 820), (320, 848), (260, 862), (200, 854), (140, 834), (90, 804), (40, 760))
    blob(mus, rgb("#d8a0a0"), rgb("#8a5a5a"), 1.4pt, n: 4)
    // 肌肉层内纤维纹
    for j in range(0, 5) {
      curve(((60, 680 + j * 22), (140, 672 + j * 24), (230, 684 + j * 22), (320, 672 + j * 24), (385, 684 + j * 22)), th: 0.9pt, col: "#b07878")
    }
    // 三条宿主支持骨/鳃条（浅灰白柱状，斜向）
    for (p, ang, L) in (((88, 600), -18, 90), ((218, 610), -10, 95), ((330, 620), -22, 92)) {
      let x0 = p.at(0); let y0 = p.at(1)
      let dx = L * calc.sin(ang * 1deg); let dy = -L * calc.cos(ang * 1deg)
      line(x0, y0, x0 + dx, y0 + dy, th: 7pt, col: "#3a4a3a")
      line(x0 - 1, y0, x0 + dx - 1, y0 + dy, th: 5pt, col: "#c8d4c8")
      line(x0 + 5, y0 - 10, x0 + dx * 0.6 + 5, y0 + dy * 0.6, th: 1.0pt, col: "#788878")
    }
    // 固着器（成虫前端角状固着钩，嵌入组织）与向上伸出的虫体颈
    let hold = rgb("#d8d4bc"); let holdS = rgb("#4a4a3a"); let holdD = rgb("#b8b498")
    // 颈部虫体（从固着处向右上伸出圆形边界外，连到外部的卵囊）
    curve(((250, 700), (290, 660), (320, 600), (350, 540), (370, 490), (400, 450), (430, 430)), th: 13pt, col: holdS)
    curve(((250, 700), (290, 660), (320, 600), (350, 540), (370, 490), (400, 450), (430, 430)), th: 10pt, col: hold)
    // 固着处血迹红晕（先画在组织上，再叠固着器）
    draw.circle(P(210, 745), radius: (58 * u, 42 * u), fill: rgb("#c84a4a28"), stroke: none)
    draw.circle(P(180, 766), radius: (26 * u, 20 * u), fill: rgb("#c84a4a28"), stroke: none)
    // 固着器：主干分叉为 3 个角状钩（嵌在肉里）
    let fork = ((190, 720), (170, 742), (150, 772), (120, 792), (155, 782), (180, 760), (205, 742), (215, 764), (230, 792), (250, 762), (262, 784), (272, 750), (280, 712), (262, 692), (240, 702), (222, 700), (206, 716))
    blob(fork, hold, holdS, 1.4pt, n: 4)
    }, mode: "inside")
    // 红圈描边
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: (paint: redc, thickness: 2.4pt))
    // 5 编号
    T(52, 495, [5], size: 17pt, weight: "bold")
    // 局部连接：从红圈到鱼体红圈的红色引线已由鱼体部分绘制，此处再加圈缘衔接
  }

  // ══════════════ 1 自由生活的桡足幼体（青绿圆圈放大）══════════════
  {
    let cx = 185; let cy = 232; let r = 145
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f4f4ec"), stroke: (paint: teal, thickness: 2.4pt))
    // 连接线：从 1 的圆圈到 5 右上方的幼体（卵囊旁的小幼体）
    draw.line(P(258, 330), P(392, 425), stroke: (paint: teal, thickness: 2.0pt))
    T(45, 128, [1], size: 17pt, weight: "bold")
    // 虫体（梨形头胸部 + 分节腹部）
    let ox = 178; let oy = 210
    blob(((ox, oy - 42), (ox + 26, oy - 36), (ox + 38, oy - 8), (ox + 36, oy + 30), (ox + 20, oy + 62), (ox, oy + 68), (ox - 20, oy + 62), (ox - 36, oy + 30), (ox - 38, oy - 8), (ox - 26, oy - 36)), rgb("#c8b070"), rgb("#5a4a2a"), 1.2pt)
    // 体表褐斑
    for (dx, dy, rr) in ((-10, -10, 5), (8, 4, 6), (-6, 22, 5), (10, 30, 4), (0, 42, 3)) {
      draw.circle(P(ox + dx, oy + dy), radius: rr * u, fill: rgb("#8a6a3a"), stroke: none)
    }
    // 眼点一对（前缘）
    draw.circle(P(ox - 7, oy - 26), radius: 4.5 * u, fill: rgb("#2a2a1a"), stroke: none)
    draw.circle(P(ox + 7, oy - 26), radius: 4.5 * u, fill: rgb("#2a2a1a"), stroke: none)
    // 第一触角（粗壮、向两侧伸展）与羽状刚毛
    for sgn in (-1, 1) {
      curve(((ox + sgn * 30, oy - 28), (ox + sgn * 62, oy - 56), (ox + sgn * 88, oy - 46), (ox + sgn * 106, oy - 20)), th: 2.6pt, col: "#5a4a2a")
      for j in range(0, 4) {
        let bx = ox + sgn * (42 + j * 15); let by = oy - 44 - j * 1 + j * j * 0.8
        feather(bx, by, bx + sgn * 18, by - 26 - j * 2, th: 0.9pt, col: "#5a4a2a", barbs: 5, len: 5)
      }
      // 3 对游泳足（羽状）
      for j in range(0, 3) {
        let yy = oy + 6 + j * 16
        curve(((ox + sgn * 24, yy), (ox + sgn * 50, yy + 8), (ox + sgn * 72, yy + 26)), th: 1.8pt, col: "#5a4a2a")
        feather(ox + sgn * 70, yy + 26, ox + sgn * 88, yy + 54, th: 0.8pt, col: "#5a4a2a", barbs: 6, len: 5)
        feather(ox + sgn * 58, yy + 16, ox + sgn * 66, yy + 50, th: 0.8pt, col: "#5a4a2a", barbs: 6, len: 4)
      }
    }
    // 腹部末端尾叉
    blob(((ox - 12, oy + 62), (ox + 12, oy + 62), (ox + 22, oy + 86), (ox, oy + 82), (ox - 22, oy + 86)), rgb("#b89a5c"), rgb("#5a4a2a"), 1.0pt)
    line(ox - 6, oy + 86, ox - 14, oy + 108, th: 1.2pt, col: "#3a3222")
    line(ox + 6, oy + 86, ox + 14, oy + 108, th: 1.2pt, col: "#3a3222")
  }

  // ══════════════ 2 雄幼体（Juv. ♂）══════════════
  {
    T(435, 42, [2], size: 17pt, weight: "bold")
    let cx = 500
    // 头胸部（前端圆、后端渐窄）：粉褐色分节椭圆
    blob(((cx, 35), (cx + 24, 42), (cx + 36, 72), (cx + 36, 120), (cx + 26, 152), (cx, 160), (cx - 26, 152), (cx - 36, 120), (cx - 36, 72), (cx - 24, 42)), rgb("#b08a7a"), rgb("#4a3028"), 1.2pt)
    // 内部器官阴影（中轴）
    blob(((cx - 14, 48), (cx + 14, 48), (cx + 16, 105), (cx + 8, 145), (cx - 8, 145), (cx - 16, 105)), rgb("#8a5a52"), rgb("#8a5a5200"), 0.2pt)
    // 背部左右两枚椭圆暗斑
    oval(cx - 15, 100, 12, 22, fill: rgb("#7a4a46"), sc: "#4a3028", th: 0.8pt)
    oval(cx + 15, 100, 12, 22, fill: rgb("#7a4a46"), sc: "#4a3028", th: 0.8pt)
    // 前端口器/额板
    oval(cx, 30, 13, 10, fill: rgb("#c8a898"), sc: "#4a3028", th: 0.9pt)
    // 第一触角（向前上方）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 10, 26), (cx + sgn * 18, 10), (cx + sgn * 20, 2), (cx + sgn * 14, -2 + 12)), th: 2.0pt, col: "#4a3028")
      // 侧缘羽状附肢（头胸部两侧 2 对）
      for j in range(0, 2) {
        let yy = 70 + j * 28
        curve(((cx + sgn * 34, yy), (cx + sgn * 50, yy - 6), (cx + sgn * 62, yy + 10)), th: 1.3pt, col: "#4a3028")
        feather(cx + sgn * 60, yy + 8, cx + sgn * 74, yy + 24, th: 0.8pt, col: "#4a3028", barbs: 5, len: 4)
      }
    }
    // 腹部（分节，向后延伸）与 3 对游泳足
    for j in range(0, 4) {
      let yy = 160 + j * 24
      let hw = 20 - j * 2
      blob(((cx - hw, yy), (cx, yy + 4), (cx + hw, yy), (cx + hw - 2, yy + 22), (cx, yy + 26), (cx - hw + 2, yy + 22)), rgb("#b08a7a"), rgb("#4a3028"), 1.0pt, n: 6)
      // 两侧游泳足
      for sgn in (-1, 1) {
        curve(((cx + sgn * hw, yy + 8), (cx + sgn * 36, yy + 4), (cx + sgn * 46, yy + 16)), th: 1.4pt, col: "#4a3028")
        feather(cx + sgn * 44, yy + 14, cx + sgn * 54, yy + 32, th: 0.7pt, col: "#4a3028", barbs: 4, len: 4)
      }
    }
    // 尾叉
    line(cx - 8, 256, cx - 14, 272, th: 1.4pt, col: "#3a2a20")
    line(cx + 8, 256, cx + 14, 272, th: 1.4pt, col: "#3a2a20")
    feather(cx - 14, 272, cx - 20, 286, th: 0.7pt, col: "#3a2a20", barbs: 3, len: 3)
    feather(cx + 14, 272, cx + 20, 286, th: 0.7pt, col: "#3a2a20", barbs: 3, len: 3)
    T(568, 118, [幼体♂], size: 13pt, anchor: "start")
  }

  // ══════════════ 3 雌幼体（Juv. ♀）══════════════
  {
    T(792, 40, [3], size: 17pt, weight: "bold")
    let cx = 845
    // 头胸部（长椭圆形，浅米色）
    blob(((cx, 22), (cx + 26, 30), (cx + 40, 70), (cx + 40, 130), (cx + 30, 170), (cx + 16, 190), (cx, 196), (cx - 16, 190), (cx - 30, 170), (cx - 40, 130), (cx - 40, 70), (cx - 26, 30)), rgb("#d8c8b0"), rgb("#4a3a2a"), 1.2pt)
    // 中轴消化道（深褐色）
    blob(((cx - 8, 60), (cx + 8, 60), (cx + 6, 190), (cx - 6, 190)), rgb("#4a2a1a"), rgb("#4a2a1a00"), 0.2pt)
    // 两侧暗色卵巢
    oval(cx - 18, 110, 12, 26, fill: rgb("#b89a8a"), sc: "#4a3a2a", th: 0.8pt)
    oval(cx + 18, 110, 12, 26, fill: rgb("#b89a8a"), sc: "#4a3a2a", th: 0.8pt)
    // 第一触角（细长，向两侧伸出）
    for sgn in (-1, 1) {
      curve(((cx + sgn * 12, 30), (cx + sgn * 34, 16), (cx + sgn * 54, 18), (cx + sgn * 66, 28)), th: 1.8pt, col: "#4a3a2a")
      for j in range(0, 5) { line(cx + sgn * (24 + j * 8), 22 - j * 0.5, cx + sgn * (26 + j * 8), 8, th: 0.7pt, col: "#4a3a2a") }
    }
    // 侧缘附肢（羽状）
    for sgn in (-1, 1) {
      for j in range(0, 3) {
        let yy = 80 + j * 28
        curve(((cx + sgn * 38, yy), (cx + sgn * 56, yy - 8), (cx + sgn * 70, yy + 6)), th: 1.4pt, col: "#4a3a2a")
        feather(cx + sgn * 68, yy + 4, cx + sgn * 82, yy + 20, th: 0.8pt, col: "#4a3a2a", barbs: 5, len: 4)
      }
    }
    // 卵块（胸部后端两侧的葡萄状卵团）
    for sgn in (-1, 1) {
      for (dx, dy) in ((0, 0), (10, 8), (-2, 12), (8, 20), (0, 26)) {
        let ex = cx + sgn * (34 + dx * 0.5); let ey = 180 + dy
        draw.circle(P(ex, ey), radius: 7 * u, fill: rgb("#c8b8a0"), stroke: (paint: rgb("#4a3a2a"), thickness: 0.8pt))
      }
    }
    // 腹部（分节圆柱，向后延伸至 (820,360)）
    for j in range(0, 5) {
      let yy = 205 + j * 28
      blob(((cx - 14 + j, yy), (cx, yy + 3), (cx + 14 - j, yy), (cx + 13 - j, yy + 26), (cx, yy + 29), (cx - 13 + j, yy + 26)), rgb("#c8b498"), rgb("#4a3a2a"), 1.0pt, n: 6)
    }
    // 腹内深色卵（4–6 粒沿轴排列）
    for j in range(0, 5) {
      draw.circle(P(cx + 1, 300 + j * 14), radius: 6 * u, fill: rgb("#3a3a2a"), stroke: none)
      draw.circle(P(cx + 1, 300 + j * 14), radius: 2.5 * u, fill: rgb("#8a8a6a"), stroke: none)
    }
    // 尾叉与刚毛
    line(cx - 8, 360, cx - 12, 374, th: 1.2pt, col: "#3a2a20")
    line(cx + 8, 360, cx + 12, 374, th: 1.2pt, col: "#3a2a20")
    T(888, 258, [幼体♀], size: 13pt, anchor: "start")
  }

  // ══════════════ 4 成虫雌体（锚状固着器 + 长颈 + 一对卵囊）══════════
  {
    T(1182, 176, [4], size: 17pt, weight: "bold")
    // 固着器（前端鹿角状分枝，抓附宿主）
    let hold = rgb("#d8d4bc"); let holdS = rgb("#4a4a3a")
    let horn = ((1150, 150), (1168, 162), (1160, 190), (1180, 212), (1210, 208), (1228, 232), (1226, 252), (1200, 242), (1182, 258), (1150, 250), (1128, 268), (1118, 258), (1136, 226), (1124, 196), (1140, 170))
    blob(horn, hold, holdS, 1.4pt, n: 6)
    // 分叉内部细线（显示角状突起）
    curve(((1152, 162), (1142, 190), (1148, 222), (1162, 244)), th: 1.2pt, col: holdS)
    curve(((1168, 178), (1182, 196), (1204, 212)), th: 1.2pt, col: holdS)
    curve(((1210, 214), (1220, 232), (1218, 246)), th: 1.2pt, col: holdS)
    // 长颈（S 形，米白/灰绿色，自固着器向左下弯曲再向下）
    let neck = ((1140, 252), (1120, 280), (1080, 300), (1030, 330), (980, 370), (950, 420), (920, 470), (890, 520), (870, 560), (862, 590), (850, 610))
    curve(neck, th: 15pt, col: holdS, n: 12)
    curve(neck, th: 12pt, col: hold, n: 12)
    // 颈部轻微明暗（沿一侧加亮线）
    curve(((1132, 262), (1090, 290), (1020, 330), (970, 380), (930, 440), (896, 500), (874, 560), (860, 592)), th: 2.5pt, col: "#e8e4d0", n: 12)
    // 卵囊（一对，长条腊肠状，黄褐色颗粒卵）
    for sgn in (-1, 1) {
      let bx = 872 + sgn * 16
      let eggstring = ((bx, 528), (bx + sgn * 12, 540), (bx + sgn * 16, 570), (bx + sgn * 12, 600), (bx + sgn * 4, 612), (bx - sgn * 6, 604), (bx - sgn * 8, 570), (bx - sgn * 4, 540))
      blob(eggstring, rgb("#c8a86a"), rgb("#5a4a2a"), 1.4pt, n: 6)
      for j in range(0, 9) {
        let yy = 546 + j * 7
        draw.circle(P(bx + sgn * 2, yy), radius: 3.2 * u, fill: rgb("#8a6a3a"), stroke: none)
      }
    }
    T(1140, 336, [♀], size: 18pt)
  }

  // ══════════════ 卵囊旁的小幼体（青绿小圆圈）与连接线 ══════════════
  {
    draw.circle(P(425, 448), radius: 24 * u, fill: rgb("#f4f4ec"), stroke: (paint: teal, thickness: 2.0pt))
    let ox = 425; let oy = 446
    oval(ox, oy, 9, 14, fill: rgb("#c8b070"), sc: "#5a4a2a", th: 0.9pt)
    curve(((ox - 8, oy - 8), (ox - 22, oy - 18), (ox - 30, oy - 10)), th: 1.2pt, col: "#5a4a2a")
    curve(((ox + 8, oy - 8), (ox + 22, oy - 18), (ox + 30, oy - 10)), th: 1.2pt, col: "#5a4a2a")
    for j in range(0, 3) {
      feather(ox - 9 - j * 2, oy + 2 + j * 3, ox - 24, oy + 10 + j * 5, th: 0.6pt, col: "#5a4a2a", barbs: 3, len: 3)
      feather(ox + 9 + j * 2, oy + 2 + j * 3, ox + 24, oy + 10 + j * 5, th: 0.6pt, col: "#5a4a2a", barbs: 3, len: 3)
    }
  }

  // ══════════════ 红色/青绿流程箭头（按原图方向与弯曲）══════════════
  // 1 → 2：红色右上箭头
  arrow(((200, 88), (245, 62), (310, 42), (382, 38)), redc, th: 3.8pt, scale: 1.2)
  // 2 → 3：青绿
  arrow(((590, 26), (640, 4), (700, 8), (752, 30)), teal, th: 3.8pt, scale: 1.2)
  // 3 → 4：青绿右下弯箭头
  arrow(((938, 44), (1000, 48), (1060, 70), (1100, 116)), teal, th: 3.8pt, scale: 1.2)
  // 4 → 5：青绿向左箭头
  arrow(((760, 552), (700, 574), (620, 578), (552, 570)), teal, th: 3.8pt, scale: 1.2)
})
