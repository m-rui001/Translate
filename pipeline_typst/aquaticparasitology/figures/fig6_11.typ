// ── 图 6.11 鲸虱（Cyamidae，端足类）生活阶段与灰鲸体表寄生 ──────────────────
// 原图 1250×1051：上方青色大圆内 1 幼体（Juv.）、2 雄虫（♂）、3 雌虫（♀）；
// 下方为灰鲸（Eschrichtius）侧视及其体表鲸虱集群（小圆圈放大引出线）。坐标沿用原图像素。
#set page(width: 15.1cm, height: 12.792cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1051
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 10pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.192cm), fill: white, stroke: none)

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
  let curve(pts, th: 1.0pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2a20") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2a20", th: 0.9pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let rot(p, cx, cy, deg) = {
    let a = deg * 1deg
    let dx = p.at(0) - cx; let dy = p.at(1) - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let teal = rgb("#6cc8b8")

  // ── 鲸虱绘制：局部坐标（体长轴沿 y，头端在 -y），绕中心旋转 deg ─────────────
  // s = 缩放；col = 体色；colD = 暗部；legs = 是否画 5 对步足（幼体腿简化）
  let louse(cx, cy, deg, s, col, colD, legCol, nseg: 7, legLen: 1.0) = {
    let pt(x, y) = rot((cx + x * s, cy + y * s), cx, cy, deg)
    // 5 对步足（先画，位于体下方）
    for j in range(0, 5) {
      let ly = -38 + j * 19
      for sgn in (-1, 1) {
        let a = pt(sgn * 20, ly)
        let b = pt(sgn * (56 + j * 2), ly - 10 - j * 2)
        let c = pt(sgn * (92 + j * 4), ly + 6 + j * 2)
        let d = pt(sgn * (108 + j * 6), ly + 38 * legLen)
        let e = pt(sgn * (92 + j * 6), ly + 62 * legLen)
        // 三节
        for (p, q, w) in ((a, b, 6.2pt * s), (b, c, 5.4pt * s), (c, d, 4.6pt * s)) {
          draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(colD), thickness: w + 2.2pt * s))
          draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C(col), thickness: w))
          draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: (paint: C("#f0d8c890"), thickness: w * 0.3))
        }
        // 关节
        for p in (b, c, d) { draw.circle(P(p.at(0), p.at(1)), radius: 4.0 * s * u, fill: C(col), stroke: (paint: C(colD), thickness: 0.9pt * s)) }
        // 弯曲的爪
        let claw = (d, e)
        curve(claw, th: 4.6pt * s, col: colD, n: 6)
        curve(claw, th: 2.6pt * s, col: col, n: 6)
      }
    }
    // 体节（7 节，自前向后逐节略宽再略窄）
    let widths = (76, 86, 88, 86, 80, 70, 56)
    for k in range(0, nseg) {
      let ly = -46 + k * 13
      let w = widths.at(k) * 0.5
      // 每节为短粗横带（旋转后的圆角矩形）
      let corners = ((-w, -9), (-w * 0.55, -13), (w * 0.55, -13), (w, -9), (w, 9), (w * 0.55, 13), (-w * 0.55, 13), (-w, 9))
      let pts = corners.map(q => pt(q.at(0), ly + q.at(1)))
      blob(pts, col, colD, 1.1pt * s, n: 8)
      // 腹部高光
      let hl = ((-w * 0.6, 2), (w * 0.6, 2), (w * 0.5, 8), (-w * 0.5, 8)).map(q => pt(q.at(0), ly + q.at(1)))
      blob(hl, rgb("#f0c8a8a0"), rgb("#f0c8a800"), 0.1pt, n: 6)
      // 节间沟
      let gl = ((-w * 0.85, 9), (w * 0.85, 9)).map(q => pt(q.at(0), ly + q.at(1)))
      curve(gl, th: 1.0pt * s, col: colD)
    }
    // 头（前端椭圆）+ 眼 + 触角
    let head = ()
    for k in range(0, 16) {
      let a = k / 16 * 6.2832
      head.push(pt(0.5 * (34 + 8 * calc.cos(a)) * calc.cos(a) * 1.0, -70 + 15 * calc.sin(a)))
    }
    // 用椭圆近似头
    let hc = pt(0, -68)
    draw.circle(P(hc.at(0), hc.at(1)), radius: (22 * s * u, 15 * s * u), fill: C(col), stroke: (paint: C(colD), thickness: 1.8pt * s))
    for sgn in (-1, 1) {
      let e = pt(sgn * 11, -72)
      draw.circle(P(e.at(0), e.at(1)), radius: 4.2 * s * u, fill: C(colD), stroke: none)
      // 触角（弯向前外）
      let a1 = pt(sgn * 12, -80)
      let a2 = pt(sgn * 34, -108)
      let a3 = pt(sgn * 54, -128)
      curve((a1, a2, a3), th: 4.6pt * s, col: colD, n: 6)
      curve((a1, a2, a3), th: 2.4pt * s, col: col, n: 6)
    }
    // 腹末小尾节
    let tailp = pt(0, 62)
    blob((pt(-14, 52), pt(14, 52), pt(10, 66), pt(0, 72), pt(-10, 66)), col, colD, 1.6pt * s, n: 6)
  }

  // ══════════════ 灰鲸（底部，侧视）══════════════
  {
    let g1 = rgb("#5a5e60"); let g2 = rgb("#6e7478"); let g3 = rgb("#42464a"); let gL = rgb("#888e90"); let ge = rgb("#2a2e30")
    // 尾鳍（右侧）
    blob(((1062, 912), (1100, 880), (1150, 862), (1186, 836), (1206, 838), (1200, 880), (1224, 922), (1246, 970), (1238, 1012), (1208, 1022), (1184, 980), (1150, 948), (1108, 930)), g1, ge, 1.5pt)
    curve(((1092, 902), (1150, 884), (1212, 902)), th: 1.2pt, col: "#3a3e40")
    curve(((1096, 916), (1158, 950), (1218, 994)), th: 1.2pt, col: "#3a3e40")
    // 躯干轮廓（头左、尾右，拱形背）
    let body = ((4, 912), (14, 888), (48, 870), (100, 852), (170, 838), (250, 824), (330, 814), (400, 800), (470, 786), (540, 772), (610, 758), (690, 756), (760, 760), (830, 764), (900, 776), (960, 800), (1020, 836), (1060, 880), (1080, 920), (1066, 962), (1020, 984), (960, 996), (900, 1004), (840, 1010), (780, 1010), (720, 1006), (650, 1002), (580, 1002), (520, 1008), (470, 1012), (430, 1004), (400, 990), (360, 978), (300, 968), (240, 966), (180, 968), (120, 964), (64, 950), (24, 934))
    blob(body, g1, ge, 1.8pt)
    // 背部深色带
    blob(((100, 858), (250, 826), (400, 800), (540, 772), (690, 756), (830, 764), (900, 776), (960, 800), (1020, 836), (980, 850), (900, 836), (800, 824), (690, 814), (560, 822), (420, 842), (280, 866), (160, 888)), rgb("#42464a"), rgb("#42464a00"), 0.2pt)
    // 体侧浅斑/藤壶斑（灰白与浅黄小斑点，沿背脊与体侧）
    for j in range(0, 46) {
      let px = 100 + calc.rem(j * 53, 900); let py = 850 + calc.rem(j * 29, 110)
      draw.circle(P(px, py), radius: (4 + calc.rem(j, 5)) * u, fill: if calc.rem(j, 3) == 0 { rgb("#b0b098") } else { rgb("#7e8488") }, stroke: none)
    }
    // 背部浅色斑带
    blob(((360, 800), (440, 786), (520, 778), (560, 782), (500, 790), (430, 802), (370, 812)), rgb("#9a9a78"), rgb("#9a9a7800"), 0.2pt)
    // 腹侧喉褶（纵沟，自口向后延伸至胸鳍）
    for j in range(0, 9) {
      let yy = 934 + j * 5
      curve(((90 + j * 3, yy + 4), (180, yy - 1), (280, yy - 3), (380, yy - 8 - j * 2)), th: 1.1pt, col: "#3a3e40", n: 6)
    }
    // 口裂（长弧线）
    curve(((6, 916), (70, 910), (140, 914), (200, 924), (244, 940)), th: 3.2pt, col: "#1e2224", n: 10)
    curve(((10, 926), (80, 924), (150, 928), (200, 938)), th: 1.4pt, col: "#7a8082", n: 8)
    // 眼（小，位于口角上方）
    draw.circle(P(286, 906), radius: 9 * u, fill: rgb("#1e2224"), stroke: (paint: rgb("#141618"), thickness: 1.0pt))
    draw.circle(P(283, 903), radius: 3 * u, fill: rgb("#888e90"), stroke: none)
    // 胸鳍（大，位于体侧中前部，向下伸出）
    let pect = ((400, 900), (450, 886), (508, 900), (536, 940), (548, 1000), (540, 1044), (512, 1034), (478, 990), (440, 946), (410, 920))
    blob(pect, rgb("#54585a"), ge, 1.8pt)
    blob(((430, 905), (480, 900), (512, 930), (526, 980), (516, 1000), (490, 962), (452, 920)), rgb("#6e7478"), rgb("#6e747800"), 0.2pt)
    for j in range(0, 5) { curve(((460 + j * 10, 900), (486 + j * 8, 940), (500 + j * 6, 1000)), th: 1.0pt, col: "#3a3e40", n: 5) }
    // 背鳍（小驼峰，位于体后部）
    blob(((840, 768), (880, 744), (916, 748), (948, 782), (920, 794), (870, 786)), rgb("#54585a"), ge, 1.6pt)
    // 尾柄与尾鳍前缘连接
    curve(((960, 880), (1000, 900), (1060, 910)), th: 1.4pt, col: "#3a3e40")
    // 体表藤壶/鲸虱集群（背部两处 + 体侧浅色斑）
    for (bx0, by0, n) in ((218, 808, 7), (200, 846, 5), (348, 790, 4)) {
      for j in range(0, n) {
        let px = bx0 + calc.rem(j * 17, 60); let py = by0 + calc.rem(j * 9, 20)
        draw.circle(P(px, py), radius: 6 * u, fill: rgb("#d8c8b0"), stroke: (paint: rgb("#5a4a3a"), thickness: 0.9pt))
        draw.circle(P(px, py), radius: 2 * u, fill: rgb("#4a3a2a"), stroke: none)
      }
    }
    // 体侧小圈（青绿，圈内一簇鲸虱）与引线
    draw.circle(P(572, 936), radius: 50 * u, fill: rgb("#6cc8b820"), stroke: (paint: teal, thickness: 2.6pt))
    for (lx, ly, la, ls, lc) in ((552, 922, -25, 0.33, rgb("#e0c8a8")), (580, 918, 15, 0.32, rgb("#d8b088")), (566, 950, 5, 0.34, rgb("#e8d0b0")), (592, 946, -40, 0.30, rgb("#d0a880")), (545, 948, 30, 0.28, rgb("#e0c8a8"))) {
      louse(lx, ly, la, ls, lc, rgb("#7a5a40"), rgb("#b09070"), nseg: 7, legLen: 0.9)
    }
    draw.line(P(608, 884), P(650, 758), stroke: (paint: teal, thickness: 2.4pt))
  }

  // ══════════════ 大青色圆圈与内部各阶段 ══════════════
  {
    draw.circle(P(626, 382), radius: 360 * u, fill: rgb("#f6fbfa"), stroke: (paint: teal, thickness: 3.6pt))

    // —— 1 幼体（两只，浅粉白色，体型小）——
    T(566, 64, [1], size: 18pt, weight: "bold")
    louse(532, 182, -28, 0.72, rgb("#efd6cc"), rgb("#a87868"), rgb("#d4b0a4"), nseg: 7, legLen: 0.95)
    louse(668, 112, 6, 0.72, rgb("#efd6cc"), rgb("#a87868"), rgb("#d4b0a4"), nseg: 7, legLen: 0.95)
    T(300, 200, [幼体], size: 13pt)

    // —— 2 雄虫（大，淡黄褐色，体修长）——
    T(654, 280, [2], size: 18pt, weight: "bold")
    louse(778, 372, 34, 1.52, rgb("#e2c8a0"), rgb("#967048"), rgb("#c8a878"), nseg: 7, legLen: 1.12)
    T(856, 242, [♂], size: 20pt)

    // —— 3 雌虫（中等，红褐色，体较宽）——
    T(346, 420, [3], size: 18pt, weight: "bold")
    louse(486, 500, -24, 1.30, rgb("#cf8a78"), rgb("#7e4030"), rgb("#b07060"), nseg: 7, legLen: 1.0)
    T(522, 388, [♀], size: 20pt)
  }
})
