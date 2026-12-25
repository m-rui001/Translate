// ── 图 7.3 寄生生物对宿主/群落的作用途径（E、R、A、B、P 四联图）────────────
// 四个圆形面板围绕中央寄生虫 P：
//   左上：E 与 R 两个下行箭头相撞（黄色爆炸），表示两种效应/资源（E、R）的冲突；
//   右上：蟹（蓝绿体、淡青螯）摄食能量小体，箭头指向一群被红叉否定的细胞/包囊；
//   左下：端足类 A→B 的生活史循环（囊肿、带刺小球与两期端足类）；
//   右下：鱼（蓝绿体、白尾鳍与头部白斑、红叉标记）代表被寄生/被摄食的宿主。
// 四角配有青绿"✓"与珊瑚红"✗"圆徽，弧形细箭头连接徽章与各面板。
// 原图 1250×1073，坐标沿用原图像素（左上原点）。
#set page(width: 14.6cm, height: 12.618cm, margin: 0.3cm)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1073
#let u = 14.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 8pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.0cm, -12.018cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────────────────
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
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: if sc == none { none } else { (paint: C(sc), thickness: th) }, ..cr(pts, n: n))
  let curve(pts, th: 1pt, col: black, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th))
  let sline(x1, y1, x2, y2, th: 1pt, col: black) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let tri(pts, col, th: 1.8pt, fill: white) = draw.line(close: true, fill: fill, stroke: (paint: C(col), thickness: th), ..pts.map(p => P(p.at(0), p.at(1))))
  let dott(x, y, r, col) = draw.circle(P(x, y), radius: r * u, fill: C(col), stroke: none)
  // 曲线箭头：沿样条终点方向加实心三角头
  let carrow(pts, col: "#111111", th: 2pt, head: 20, hw: 11) = {
    let d = cr(pts, closed: false, n: 12)
    let n = d.len()
    let tip = d.at(n - 1); let prev = d.at(n - 5)
    let dx = (tip.at(0) - prev.at(0)) / u; let dy = (tip.at(1) - prev.at(1)) / u
    let L = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / L; let uy = dy / L
    let hl = head * u; let hwl = hw * u; let px = -uy; let py = ux
    let b = (tip.at(0) - ux * hl, tip.at(1) - uy * hl)
    draw.line(..d.slice(0, n - 4), stroke: (paint: C(col), thickness: th))
    draw.line(close: true, fill: C(col), stroke: none, tip, (b.at(0) + px * hwl, b.at(1) + py * hwl), (b.at(0) - px * hwl, b.at(1) - py * hwl))
  }
  let ring(cx, cy, r, col: "#5ec8c4", th: 3.2pt) = draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: C(col), thickness: th))

  // 圆徽：青绿✓ / 珊瑚红✗（黑描边 + 白符号）
  let badge(cx, cy, kind) = {
    let r = 37
    draw.circle(P(cx, cy), radius: r * u, fill: if kind == "ok" { rgb("#5ec8c4") } else { rgb("#e4665e") }, stroke: (paint: rgb("#141414"), thickness: 2.2pt))
    if kind == "ok" {
      curve(((cx - 17, cy + 2), (cx - 5, cy + 14), (cx + 19, cy - 15)), th: 4.4pt, col: white, n: 6)
    } else {
      sline(cx - 15, cy - 15, cx + 15, cy + 15, th: 4.6pt, col: white)
      sline(cx + 15, cy - 15, cx - 15, cy + 15, th: 4.6pt, col: white)
    }
  }

  // ══════════════ 中央：寄生虫 P 圆 ════════════════════════════════════
  // （先画四个面板圆，再画中央 P 圆，使白色 P 圆盖住四圆交叠处）
  let ring-col = rgb("#5ec8c4")
  // 左上面板圆
  draw.circle(P(395, 274), radius: 226 * u, fill: white, stroke: (paint: ring-col, thickness: 3.2pt))
  // 右上面板圆
  draw.circle(P(865, 262), radius: 226 * u, fill: white, stroke: (paint: ring-col, thickness: 3.2pt))
  // 左下面板圆
  draw.circle(P(394, 777), radius: 226 * u, fill: white, stroke: (paint: ring-col, thickness: 3.2pt))
  // 右下面板圆
  draw.circle(P(875, 776), radius: 224 * u, fill: white, stroke: (paint: ring-col, thickness: 3.2pt))
  // 中央 P 圆
  draw.circle(P(638, 532), radius: 155 * u, fill: white, stroke: (paint: ring-col, thickness: 3.2pt))
  T(638, 534, [P], size: 38pt, weight: "bold")

  // ══════════════ 左上面板：E 与 R 箭头相撞（爆炸）════════════════════
  {
    let ink = rgb("#111111")
    // 左箭头（E）：空心粗箭头，杆内嵌 E 圆
    let down-arrow(cx, ox, label) = {
      // 箭杆矩形 + 三角头（闭合折线，白底黑边）
      let pts = ((cx - 38 + ox, 197), (cx + 38 + ox, 197), (cx + 38 + ox, 288), (cx + 58 + ox, 288), (cx + ox, 370), (cx - 58 + ox, 288), (cx - 38 + ox, 288))
      draw.line(close: true, fill: white, stroke: (paint: ink, thickness: 1.9pt), ..pts.map(p => P(p.at(0), p.at(1))))
      draw.circle(P(cx + ox, 270), radius: 30 * u, fill: white, stroke: (paint: ink, thickness: 1.9pt))
      T(cx + ox, 271, label, size: 15pt, weight: "bold")
    }
    down-arrow(299, 0, [E])
    down-arrow(469, 0, [R])
    // 黄色爆炸星（外圈 12 个尖角）
    let star(cx, cy, n, r1, r2, rot) = {
      let pts = ()
      for k in range(0, n * 2) {
        let ang = rot + k * 180deg / n
        let rr = if calc.rem(k, 2) == 0 { r1 } else { r2 }
        pts.push((cx + rr * calc.cos(ang), cy + rr * calc.sin(ang)))
      }
      pts
    }
    draw.line(close: true, fill: rgb("#f2c94c"), stroke: (paint: ink, thickness: 2.2pt), ..star(378, 280, 11, 58, 30, 12deg).map(p => P(p.at(0), p.at(1))))
    draw.line(close: true, fill: rgb("#e8607a"), stroke: (paint: ink, thickness: 1.7pt), ..star(378, 280, 7, 17, 9, 25deg).map(p => P(p.at(0), p.at(1))))
    // 爆炸飞溅短线（6 条）
    let bursts = (((390, 154), (392, 194)), ((345, 176), (356, 190)), ((412, 170), (402, 188)), ((330, 330), (348, 318)), ((408, 348), (426, 336)), ((374, 350), (376, 378)))
    for b in bursts { sline(b.at(0).at(0), b.at(0).at(1), b.at(1).at(0), b.at(1).at(1), th: 1.7pt, col: ink) }
  }

  // ══════════════ 右上面板：蟹、能量小体、细胞团与红叉 ════════════════
  {
    let ink = rgb("#111111")
    let bodycol = rgb("#4aa8a4")
    let clawcol = rgb("#cfe2ec")
    // 步足（每侧 3 条：先黑描边粗线，再淡色填充细线）
    let leg(pts) = {
      curve(pts, th: 10 * u, col: ink, n: 8)
      curve(pts, th: 6 * u, col: rgb("#f4fafb"), n: 8)
    }
    for s in (0, 1) {
      let mx(x) = if s == 0 { x } else { 1770 - x }
      leg(((mx(812), 238), (mx(786), 250), (mx(766), 276), (mx(772), 298)))
      leg(((mx(820), 248), (mx(798), 268), (mx(788), 292), (mx(794), 306)))
      leg(((mx(828), 258), (mx(812), 280), (mx(810), 300), (mx(816), 310)))
    }
    // 螯足（左右大螯，淡青；先画臂再画螯）
    blob(((808, 206), (790, 196), (778, 182), (782, 172), (796, 176), (812, 190)), clawcol, ink, 1.7pt, n: 8)
    blob(((962, 206), (980, 196), (992, 182), (988, 172), (974, 176), (958, 190)), clawcol, ink, 1.7pt, n: 8)
    // 左螯：外叶 + 内叶（钳指）
    blob(((748, 170), (745, 140), (755, 112), (780, 98), (805, 100), (818, 114), (816, 132), (805, 142), (790, 136), (780, 128), (766, 140), (764, 160), (772, 180), (790, 190), (800, 186), (802, 200), (775, 205), (755, 192)), clawcol, ink, 1.7pt, n: 8)
    blob(((786, 164), (793, 148), (808, 145), (818, 158), (812, 172), (797, 176)), clawcol, ink, 1.7pt, n: 8)
    // 右螯（关于 x=885 镜像）
    blob(((1022, 170), (1025, 140), (1015, 112), (990, 98), (965, 100), (952, 114), (954, 132), (965, 142), (980, 136), (990, 128), (1004, 140), (1006, 160), (998, 180), (980, 190), (970, 186), (968, 200), (995, 205), (1015, 192)), clawcol, ink, 1.7pt, n: 8)
    blob(((984, 164), (977, 148), (962, 145), (952, 158), (958, 172), (973, 176)), clawcol, ink, 1.7pt, n: 8)
    // 蟹体（蓝绿色圆顶盾形）
    blob(((798, 260), (802, 224), (820, 198), (850, 180), (900, 176), (934, 188), (956, 216), (968, 260), (944, 272), (902, 276), (858, 270)), bodycol, ink, 1.9pt, n: 10)
    // 眼柄与眼（白色眼球、黑瞳孔）
    sline(858, 182, 858, 168, th: 3pt, col: ink)
    sline(902, 182, 902, 168, th: 3pt, col: ink)
    draw.circle(P(857, 153), radius: 14 * u, fill: white, stroke: (paint: ink, thickness: 1.9pt))
    draw.circle(P(901, 153), radius: 14 * u, fill: white, stroke: (paint: ink, thickness: 1.9pt))
    dott(862, 154, 6.5, ink)
    dott(906, 154, 6.5, ink)
    // 腹面能量小体（黄色带橙点）
    blob(((858, 256), (860, 232), (868, 214), (882, 204), (896, 206), (902, 220), (900, 240), (898, 256)), rgb("#f2c95a"), ink, 1.6pt, n: 8)
    for p in ((872, 226), (885, 216), (880, 238), (892, 230), (868, 242)) { dott(p.at(0), p.at(1), 3.2, rgb("#e8883a")) }
    // 口腔/腹沟（白色小开口 + 淡青内带）
    blob(((852, 258), (870, 252), (890, 254), (902, 262), (880, 266), (858, 264)), white, ink, 1.6pt, n: 6)
    curve(((882, 257), (890, 259), (893, 265)), th: 5 * u, col: rgb("#74c4c0"), n: 4)
    // 红色小箭头指向能量小体
    {
      let x1 = 924; let x2 = 906; let y = 217
      sline(x1, y, x2 + 8, y, th: 2pt, col: rgb("#e4665e"))
      draw.line(close: true, fill: rgb("#e4665e"), stroke: none, P(x2, y), P(x2 + 12, y - 8), P(x2 + 12, y + 8))
    }
    // 蟹下方黑色细箭头（白底空心三角头）指向细胞团
    sline(880, 272, 908, 318, th: 2pt, col: ink)
    tri(((899, 323), (917, 313), (920, 338)), ink, th: 1.9pt)
    // 细胞团（7 个：外圈淡黄、中环青绿、核心蓝）
    let cell(cx, cy) = {
      draw.circle(P(cx, cy), radius: 19 * u, fill: rgb("#f6f0c4"), stroke: (paint: ink, thickness: 1.4pt))
      draw.circle(P(cx, cy), radius: 10.5 * u, fill: rgb("#7ab8b0"), stroke: none)
      draw.circle(P(cx, cy), radius: 6 * u, fill: rgb("#4a6a9a"), stroke: none)
      draw.circle(P(cx - 2, cy - 2), radius: 1.8 * u, fill: rgb("#ffffff"), stroke: none)
    }
    let cells = ((973, 409), (1002, 378), (1026, 410), (1018, 440), (977, 452), (937, 414), (949, 384))
    for c in cells { cell(c.at(0), c.at(1)) }
    // 红叉
    sline(918, 360, 1020, 458, th: 4.4pt, col: rgb("#e4665e"))
    sline(1020, 360, 918, 458, th: 4.4pt, col: rgb("#e4665e"))
  }

  // ══════════════ 左下面板：端足类 A→B 生活史循环 + 囊肿 ══════════════
  {
    let ink = rgb("#111111")
    let teal = rgb("#4ab0a8")
    // 端足类（以头部为原点 (hx,hy)，向左延伸；body 白底黑边、内脏青绿斑块）
    let amphipod(hx, hy) = {
      let mx(dx) = hx + dx
      let my(dy) = hy + dy
      let rr(pts) = pts.map(p => (mx(p.at(0)), my(p.at(1))))
      // 尾扇（3 根尖突，向左后方伸出）
      for t in (((-218, 50), (-246, 44), (-256, 54)), ((-216, 56), (-250, 62), (-254, 76)), ((-212, 62), (-240, 76), (-236, 88))) {
        curve(rr((t.at(0), t.at(1), t.at(2))), th: 3.6 * u, col: ink, n: 6)
      }
      // 躯体（白色，黑色轮廓；背部拱起、腹缘下凸）
      blob(rr(((-226, 42), (-196, 6), (-158, -16), (-113, -30), (-63, -34), (-20, -24), (4, -10), (10, 16), (-14, 12), (-56, 8), (-102, 12), (-144, 24), (-178, 44), (-210, 62))), white, ink, 2.8 * u, n: 8)
      // 体节线（5 条横弧）
      for k in range(0, 5) {
        let bx = -186 + k * 35
        curve(rr(((bx, -16 + k * 5), (bx - 5, 4 + k * 3), (bx - 12, 30 - k * 4))), th: 2.4 * u, col: ink, n: 5)
      }
      // 内脏青绿斑块（沿腹侧内缘）
      for k in range(0, 4) {
        let gx = -160 + k * 33
        blob(rr(((gx, 8 - k * 2), (gx + 17, 4 - k * 2), (gx + 22, 15 - k * 2), (gx + 8, 21 - k * 3))), teal, none, 0pt, n: 6)
      }
      // 步足（5 条，自腹缘向下弯钩，带小爪）
      for k in range(0, 5) {
        let lx = -164 + k * 29
        let ly = 12 + k * 1.5
        curve(rr(((lx, ly), (lx - 6, ly + 22), (lx + 2, ly + 40), (lx + 16, ly + 42))), th: 3.4 * u, col: ink, n: 6)
        curve(rr(((lx + 5, ly + 4), (lx + 3, ly + 22), (lx + 12, ly + 36), (lx + 24, ly + 34))), th: 2.8 * u, col: ink, n: 6)
      }
      // 头部（白色小圆 + 眼 + 3 条触角）
      draw.circle(P(hx, hy), radius: 16 * u, fill: white, stroke: (paint: ink, thickness: 2.8 * u))
      dott(hx + 4, hy - 4, 4.5, ink)
      curve(rr(((6, -12), (24, -36), (46, -42))), th: 2.6 * u, col: ink, n: 8)
      curve(rr(((10, -5), (34, -22), (54, -20))), th: 2.4 * u, col: ink, n: 8)
      curve(rr(((10, 5), (30, 8), (46, 18))), th: 2.4 * u, col: ink, n: 8)
    }
    // 上方字母 A、loop 图标、B
    T(290, 598, [A], size: 12pt, weight: "bold")
    T(432, 598, [B], size: 12pt, weight: "bold")
    sline(322, 598, 350, 592, th: 1.7pt, col: ink)
    curve(((350, 592), (368, 584), (386, 598), (376, 612), (356, 610), (372, 598), (402, 590), (410, 594)), th: 1.9pt, col: ink, n: 8)
    // 端足类 A（上）
    amphipod(458, 660)
    // 端足类 B（下）
    amphipod(545, 875)
    // 中间箭头（白底空心三角头）
    sline(332, 744, 362, 792, th: 2.2pt, col: ink)
    tri(((366, 792), (378, 816), (359, 807)), ink, th: 2.2pt)
    // 囊肿（白色长菱形、青绿边，顶端带刺小球）
    blob(((270, 812), (284, 802), (300, 806), (316, 830), (326, 862), (322, 878), (304, 882), (288, 874), (276, 850), (266, 828)), white, rgb("#4ab0a8"), 2.2pt, n: 8)
    // 带刺小球
    draw.circle(P(317, 797), radius: 8 * u, fill: white, stroke: (paint: ink, thickness: 1.8pt))
    for k in range(0, 10) {
      let ang = k * 36deg
      sline(317 + 8 * calc.cos(ang), 797 + 8 * calc.sin(ang), 317 + 14 * calc.cos(ang), 797 + 14 * calc.sin(ang), th: 1.4pt, col: ink)
    }
    dott(317, 797, 2.2, ink)
    // 右侧第二个 A–loop–B 图标
    T(400, 784, [A], size: 12pt, weight: "bold")
    T(534, 784, [B], size: 12pt, weight: "bold")
    curve(((432, 782), (450, 772), (470, 764), (488, 768), (476, 780), (456, 786), (466, 798), (492, 798), (508, 792), (514, 784)), th: 2pt, col: ink, n: 10)
  }

  // ══════════════ 右下面板：蓝绿色鱼（白尾鳍、白头斑 + 红叉）════════════
  {
    let ink = rgb("#111111")
    let teal = rgb("#4ab8b4")
    // 尾鳍（白色，先画于体后）
    blob(((773, 794), (748, 778), (712, 762), (700, 766), (706, 790), (716, 812), (704, 844), (712, 852), (744, 842), (765, 818), (775, 804)), white, ink, 1.7pt, n: 8)
    // 背鳍 2 个、腹鳍、臀鳍（白色三角/梯形）
    blob(((818, 724), (850, 700), (864, 730)), white, ink, 1.6pt, n: 3)
    blob(((895, 688), (930, 698), (914, 720)), white, ink, 1.6pt, n: 3)
    blob(((806, 818), (834, 822), (818, 838)), white, ink, 1.6pt, n: 3)
    blob(((876, 818), (950, 800), (946, 828), (890, 828)), white, ink, 1.6pt, n: 3)
    // 鱼体（蓝绿，黑描边）
    let fishbody = ((765, 794), (790, 772), (830, 748), (880, 722), (930, 704), (975, 694), (1010, 690), (1040, 692), (1068, 704), (1082, 716), (1074, 724), (1086, 732), (1064, 748), (1035, 768), (1004, 784), (960, 800), (915, 814), (870, 822), (830, 825), (790, 819), (765, 808))
    draw.line(close: true, fill: teal, stroke: (paint: ink, thickness: 1.9pt), ..fishbody.map(p => P(p.at(0), p.at(1))))
    // 头部白色区域（含红叉）
    blob(((1008, 692), (1040, 692), (1068, 704), (1082, 716), (1074, 724), (1086, 732), (1064, 748), (1038, 765), (1016, 780), (1000, 760), (992, 735), (995, 712)), white, none, 0pt, n: 6)
    curve(((1008, 693), (995, 712), (992, 735), (1000, 760), (1016, 780)), th: 1.9pt, col: ink, n: 8)
    // 红叉（眼部位置）
    sline(1018, 732, 1042, 756, th: 3.4pt, col: rgb("#e4665e"))
    sline(1042, 732, 1018, 756, th: 3.4pt, col: rgb("#e4665e"))
    // 体侧淡青高光条
    curve(((784, 798), (840, 790), (900, 782), (962, 779)), th: 6 * u, col: white, n: 12)
  }

  // ══════════════ 四角圆徽与弧形箭头 ═══════════════════════════════════
  badge(45, 39, "ok")
  badge(135, 40, "no")
  badge(1188, 41, "no")
  badge(41, 1000, "ok")
  badge(132, 1000, "no")
  badge(1191, 1006, "no")
  // 面板指向角徽的弧形箭头（上左/上右向上，下左/下右向下）
  carrow(((126, 200), (104, 172), (88, 142), (76, 108)), col: rgb("#111111"), th: 2.4pt, head: 20, hw: 11)
  carrow(((1162, 200), (1184, 172), (1200, 142), (1212, 108)), col: rgb("#111111"), th: 2.4pt, head: 20, hw: 11)
  carrow(((122, 842), (100, 872), (84, 904), (74, 944)), col: rgb("#111111"), th: 2.4pt, head: 20, hw: 11)
  carrow(((1164, 846), (1186, 876), (1202, 908), (1212, 948)), col: rgb("#111111"), th: 2.4pt, head: 20, hw: 11)
})
