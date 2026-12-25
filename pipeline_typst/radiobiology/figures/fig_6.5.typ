// =====================================================================
// 图 6.5 —— 放射耐受表型（Radiation Resistant Phenotype）的环状机制与靶向策略
// 原图：fig_6.5.png（1248×785 px）
// 纯 CeTZ 手绘：中央肿瘤团 + 8 个淡紫扇形区（受体过表达、逃逸死亡、
// 应激反应、DNA 修复、能量代谢改变、细胞周期增殖、炎症免疫逃逸、
// 乏氧血管生成），以及左右 8 个紫色靶向治疗方框和引线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 785
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8.5pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 环扇形
#let sector(cx, cy, outer, inner, start, stop, color) = {
  let n = 40
  let pts = ()
  for i in range(n + 1) {
    let a = (start + (stop - start) * i / n) * 1deg
    pts.push(P(cx + outer * calc.cos(a), cy + outer * calc.sin(a)))
  }
  for i in range(n + 1) {
    let a = (stop - (stop - start) * i / n) * 1deg
    pts.push(P(cx + inner * calc.cos(a), cy + inner * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: color, stroke: none)
}

// 紫色圆角方框 + 白字（可多行）
#let box-purple(cx, cy, w, h, lines, lh: 21, size: 9.5pt) = {
  draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: rgb("#4a2466"), stroke: none, radius: 10pt)
  let yy = cy - (lines.len() - 1) * lh / 2
  for ln in lines {
    T(cx, yy, ln, size: size, fill: white, weight: "bold")
    yy += lh
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let cx = 660
  let cy = 420
  let ro = 282
  let ri = 158
  // 八个扇区（角度：0=右，顺时针；顶部为 -90）
  let pale = rgb("#ece5f0")
  let angles = (
    (-128, -82), (-78, -32), (-28, 18), (22, 68), (72, 118), (122, 168), (172, 218), (222, 268),
  )
  for (a1, a2) in angles {
    sector(cx, cy, ro, ri, a1 + 1.5, a2 - 1.5, pale)
    // 扇区外沿白边分割线（由底色留白实现）
  }
  // 中心白圆
  draw.circle(P(cx, cy), radius: ri * u, fill: white, stroke: none)
  // 中心肿瘤
  let pts = ()
  for i in range(40) {
    let a = i / 40 * 360deg
    let rr = 88 * (1 + 0.1 * calc.sin(5 * a + 10deg))
    pts.push(P(cx + rr * calc.cos(a), cy + 10 + rr * 0.8 * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: rgb("#e0a8a0"), stroke: rgb("#c07a72"))
  draw.circle(P(cx, cy + 6), radius: 36 * u, fill: rgb("#8a6a5a"), stroke: rgb("#6a4a3a"))
  // 红色血管网
  for k in range(10) {
    let a = k * 36deg
    let pts = ()
    for i in range(10) {
      let t = i / 9
      pts.push(P(cx + 40 * calc.cos(a) + t * 70 * calc.cos(a + 20deg) + 8 * calc.sin(t * 540deg), cy + 6 + 34 * calc.sin(a) + t * 54 * calc.sin(a + 20deg)))
    }
    draw.line(..pts, stroke: (paint: rgb("#c04a3a"), thickness: 1.6pt))
  }
  T(cx, cy - 66, [放射抗拒表型], size: 12pt, weight: "bold")

  // 扇区内文字与图标（简略矢量图标）
  // 1 顶部左：Receptor Overexpression
  T(585, 150, [受体], size: 9pt)
  T(585, 168, [过表达], size: 9pt)
  draw.circle(P(540, 132), radius: 22 * u, fill: rgb("#e8c0a0"), stroke: rgb("#c09a80"))
  for k in range(8) {
    let a = k * 45deg
    draw.line(P(540 + 22 * calc.cos(a), 132 + 22 * calc.sin(a)), P(540 + 34 * calc.cos(a), 132 + 34 * calc.sin(a)), stroke: (paint: rgb("#4a6a9a"), thickness: 2pt))
  }
  // 2 顶部右：Evading Cell Death
  let pts2 = ()
  for i in range(20) {
    let a = i / 20 * 360deg
    pts2.push(P(760 + 30 * calc.cos(a), 130 + 24 * calc.sin(a)))
  }
  draw.line(..pts2, close: true, fill: rgb("#f0b8a0"), stroke: rgb("#d08a70"))
  for (dx, dy, r) in ((-10, -6, 6), (12, 2, 7), (2, 12, 5)) {
    draw.circle(P(760 + dx, 130 + dy), radius: r * u, fill: rgb("#d87a5a"), stroke: none)
  }
  T(770, 192, [逃逸], size: 9pt)
  T(770, 210, [细胞死亡], size: 9pt)
  // 3 右上：Stress response / 温度计
  T(875, 250, [应激], size: 9pt)
  T(875, 268, [反应], size: 9pt)
  draw.rect(P(852, 150), P(868, 222), fill: white, stroke: (paint: rgb("#4a4a7a"), thickness: 2pt), radius: 8pt)
  draw.circle(P(860, 222), radius: 16 * u, fill: rgb("#e04a4a"), stroke: rgb("#4a4a7a"))
  draw.rect(P(857, 190), P(863, 222), fill: rgb("#e04a4a"), stroke: none)
  T(900, 216, [> 40°C], size: 8pt)
  // 4 右中：DNA Repair
  T(875, 470, [DNA 修复], size: 9pt)
  for k in range(2) {
    let ph = if k == 0 { 0deg } else { 180deg }
    let pts = ()
    for i in range(24) {
      let t = i / 23
      pts.push(P(860 + 34 * calc.sin(t * 540deg + ph), 350 + t * 76))
    }
    draw.line(..pts, stroke: (paint: if k == 0 { rgb("#2a6ab5") } else { rgb("#c03a3a") }, thickness: 2.4pt))
  }
  // 5 右下：Altered Energy Metabolism / 线粒体
  T(745, 590, [能量代谢], size: 9pt)
  T(745, 608, [改变], size: 9pt)
  let mito = ()
  for i in range(30) {
    let a = i / 30 * 360deg
    mito.push(P(710 + 44 * calc.cos(a), 528 + 24 * calc.sin(a)))
  }
  draw.line(..mito, close: true, fill: rgb("#e8d0b8"), stroke: rgb("#a0765a"))
  let inner = ()
  for i in range(28) {
    let a = i / 28 * 360deg
    inner.push(P(710 + 34 * calc.cos(a), 528 + 17 * calc.sin(a)))
  }
  draw.line(..inner, close: true, fill: none, stroke: (paint: rgb("#a0765a"), thickness: 2pt))
  for k in range(5) {
    draw.line(P(688 + k * 11, 512), P(688 + k * 11, 544), stroke: (paint: rgb("#a0765a"), thickness: 1.6pt))
  }
  // 6 左下：Cell Cycle Proliferation
  T(580, 598, [细胞周期], size: 9pt)
  T(580, 616, [增殖], size: 9pt)
  // 小细胞周期环
  for k in range(20) {
    let a1 = k * 18deg
    let a2 = a1 + 12deg
    draw.line(P(532 + 32 * calc.cos(a1), 530 + 32 * calc.sin(a1)), P(532 + 32 * calc.cos(a2), 530 + 32 * calc.sin(a2)), stroke: (paint: rgb("#3a8a9a"), thickness: 2.4pt))
  }
  T(532, 486, [G1], size: 6.5pt)
  T(572, 530, [S], size: 6.5pt)
  T(532, 570, [G2], size: 6.5pt)
  T(492, 530, [M], size: 6.5pt)
  // 有丝分裂细胞（两个粉红相连）
  for dx in (0, 34) {
    draw.circle(P(630 + dx, 528), radius: 18 * u, fill: rgb("#e8a89a"), stroke: rgb("#c07a6a"))
    draw.circle(P(630 + dx, 528), radius: 8 * u, fill: rgb("#b05a4a"), stroke: none)
  }
  // 7 左中：Inflammation Immune evasion
  T(500, 470, [炎症与], size: 9pt)
  T(500, 488, [免疫逃逸], size: 9pt)
  for (dx, dy, r, col) in ((470, 390, 22, "#b08ac8"), (508, 398, 20, "#9a76b8"), (486, 430, 18, "#c09ad0")) {
    draw.circle(P(dx, dy), radius: r * u, fill: rgb(col), stroke: rgb("#7a5a98"))
    draw.circle(P(dx + 2, dy + 2), radius: r * 0.45 * u, fill: rgb("#6a4a88"), stroke: none)
  }
  // 8 左上：Hypoxia Angiogenesis
  T(516, 292, [乏氧与], size: 9pt)
  T(516, 310, [血管生成], size: 9pt)
  for k in range(6) {
    let pts = ()
    for i in range(16) {
      let t = i / 15
      pts.push(P(480 + 20 * calc.sin(t * 540deg + k * 30deg), 220 + t * 48 + k * 4))
    }
    draw.line(..pts, stroke: (paint: if k < 3 { rgb("#4a6a9a") } else { rgb("#c04a3a") }, thickness: 1.8pt))
  }

  // ================= 左右紫色方框 =================
  // 左列（4 个方框）
  box-purple(96, 58, 216, 82, ("激素治疗",))
  draw.line(P(204, 58), P(300, 38), P(430, 96), stroke: (paint: rgb("#4a2466"), thickness: 1.4pt))
  draw.circle(P(430, 96), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)
  box-purple(96, 264, 236, 82, ("靶向 VEGF/VEGFR", "氧模拟剂"))
  draw.line(P(214, 264), P(300, 256), P(380, 252), stroke: (paint: rgb("#4a2466"), thickness: 1.4pt))
  draw.circle(P(380, 252), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)
  box-purple(96, 470, 236, 100, ("靶向免疫检查点：", "PD-1、PD-L1、CTLA-4"))
  draw.line(P(214, 452), P(360, 420), P(440, 410), stroke: (paint: rgb("#4a2466"), thickness: 1.4pt))
  draw.circle(P(440, 410), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)
  box-purple(126, 676, 232, 112, ("靶向 WEE1 与 CDK、", "靶向 EGFR", "（抗体、小分子）"))
  draw.line(P(242, 640), P(500, 540), P(560, 488), stroke: (paint: rgb("#4a2466"), thickness: 1.4pt))
  draw.circle(P(560, 488), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)

  // 右列（4 个方框）
  let rboxes = (
    (1120, 58, 232, 108, ("靶向 Bcl-2 家族", "靶向 IAP（Smac", "模拟物）", "死亡配体"), (840, 82)),
    (1124, 258, 208, 82, ("热疗",), (932, 266)),
    (1122, 482, 226, 96, ("靶向 ATM、ATR、", "DNA-PKcs 与 PARP1"), (910, 470)),
    (1082, 668, 310, 82, ("短期", "饥饿"), (770, 590)),
  )
  for (bx, by, bw, bh, lines, (px, py)) in rboxes {
    draw.rect(P(bx - bw / 2, by - bh / 2), P(bx + bw / 2, by + bh / 2), fill: rgb("#4a2466"), stroke: none, radius: 10pt)
    let yy = by - (lines.len() - 1) * 11
    for ln in lines {
      T(bx, yy, ln, size: 9.5pt, fill: white, weight: "bold")
      yy += 22
    }
    draw.line(P(bx - bw / 2, by), P(px, py), stroke: (paint: rgb("#4a2466"), thickness: 1.4pt))
    draw.circle(P(px, py), radius: 5 * u, fill: rgb("#4a4a4a"), stroke: none)
  }
})
