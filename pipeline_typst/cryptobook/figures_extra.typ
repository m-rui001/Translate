// 补充插图：重绘第 14 章关键图（CeTZ），其余缺失插图使用原始 PDF 裁切图或参考译本图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "figures_ref.typ": fig-map-ref

#let _fig-img(name, width) = align(center, image("figures/" + name, width: width * 1%))

#let fig-map-extra = (
  // ---- 参考译本转换图（第 3/6/8 章） ----
  "fig:6-3": grid(columns: (1fr, 1fr), column-gutter: 10pt,
    fig-map-ref.at("fig:6-3-a"), fig-map-ref.at("fig:6-3-b")),
  "fig:6-5": grid(columns: (1fr, 1fr), column-gutter: 10pt,
    fig-map-ref.at("fig:6-5-a"), fig-map-ref.at("fig:6-5-b")),
  "fig:4-5": grid(columns: (1fr, 1fr), column-gutter: 12pt, align(center, [
    #image("figures/ref-4-5-a.png", width: 42%)
    #v(-2pt)
    （a）明文
  ]), align(center, [
    #image("figures/ref-4-5-b.png", width: 42%)
    #v(-2pt)
    （b）使用 AES 在 ECB 模式下加密明文
  ])),
  "fig:4-12": grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 4pt,
    image("figures/ref-4-12-a.png", width: 100%),
    image("figures/ref-4-12-b.png", width: 100%),
    image("figures/ref-4-12-c.png", width: 100%),
    image("figures/ref-4-12-d.png", width: 100%)),
  "fig:4-9a": align(center, block(stroke: 0.6pt + luma(150), inset: 8pt, radius: 2pt, [
    #text(size: 9pt)[DES 挑战中使用的 24 字节明文消息：]
    #v(3pt)
    #text(font: "DejaVu Sans Mono", size: 9pt)[The unk | nown mes | sage is:]
    #v(2pt)
    #grid(columns: (1fr, 1fr, 1fr),
      align(center)[$x_1$], align(center)[$x_2$], align(center)[$x_3$])
  ])),

  // ---- 第 10 章 ----
  "fig:10-1": _fig-img("fig-10.1.png", 60),
  "fig:10-2": _fig-img("fig-10.2.png", 52),
  "fig:10-4": _fig-img("fig-10.4.png", 80),
  "fig:10-5": _fig-img("fig-10.5.png", 71),

  // ---- 第 11 章 ----
  "fig:11-2": _fig-img("fig-11.2.png", 65),
  "fig:11-3": _fig-img("fig-11.3.png", 65),

  // ---- 第 12 章 ----
  "fig:12-1": _fig-img("fig-12.1.png", 88),
  "fig:12-2": _fig-img("fig-12.2.png", 78),
  "fig:12-3": _fig-img("fig-12.3.png", 88),
  "fig:12-4": _fig-img("fig-12.4.png", 79),
  "fig:12-5": _fig-img("fig-12.5.png", 48),
  "fig:12-7": _fig-img("fig-12.7.png", 88),

  // ---- 第 13 章 ----
  "fig:13-1": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.6pt)
    line((-3.1, 1.9), (0, 1.9), (0, -1.9), (-3.1, -1.9), close: true, stroke: st)
    line((2, 1.9), (5.1, 1.9), (5.1, -1.9), (2, -1.9), close: true, stroke: st)
    content((-1.55, 1.35), anchor: "center", text(size: 9pt)[挑战者])
    content((3.55, 1.35), anchor: "center", text(size: 9pt)[对手 $cal(A)$])
    line((0, 0.8), (2, 0.8), stroke: st, mark: (end: "stealth"))
    content((1, 1.05), anchor: "south", text(size: 8pt)[$upright("pk")$])
    line((2, -0.1), (0, -0.1), stroke: st, mark: (end: "stealth"))
    content((1, 0.15), anchor: "north", text(size: 8pt)[$m_i$])
    line((0, -1.0), (2, -1.0), stroke: st, mark: (end: "stealth"))
    content((1, -0.75), anchor: "north", text(size: 8pt)[$sigma_i arrow.l^R S(upright("sk"), m_i)$])
    content((3.55, -1.25), anchor: "center", text(size: 8pt)[输出 $(m, sigma)$])
  })),
  "fig:13-2": _fig-img("fig-13.2.png", 80),
  "fig:13-3": _fig-img("fig-13.3.png", 65),
  "fig:13-4": _fig-img("fig-13.4.png", 88),
  "fig:13-5": _fig-img("fig-13.5.png", 88),
  "fig:13-6": _fig-img("fig-13.6.png", 88),

  // ---- 第 14 章（CeTZ 重绘） ----
  "fig:14-1": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.6pt)
    let bits = (0, 1, 0, 0, 1, 1, 1, 0, 0)
    content((-0.95, -0.4), anchor: "center", text(size: 8pt)[$upright("sk"):$])
    for i in range(9) {
      let x = i * 0.88
      for j in range(2) {
        let y = -j * 0.9
        let shaded = (j == bits.at(i))
        line((x, y), (x + 0.78, y), (x + 0.78, y - 0.72), (x, y - 0.72),
          close: true, stroke: st, fill: if shaded { rgb(190, 190, 190) } else { white })
        content((x + 0.39, y - 0.36), anchor: "center", text(size: 6.5pt)[$x_(#(i + 1),#j)$])
      }
    }
    content((4.2, 0.55), anchor: "center", text(size: 8pt)[Lamport 签名（阴影为 $m = 010011100$ 的签名）])
  })),

  "fig:14-2": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.6pt)
    let shaded = (2, 5, 6, 10, 12)
    content((-0.9, -0.32), anchor: "center", text(size: 8pt)[$upright("sk"):$])
    for i in range(12) {
      let x = i * 0.8
      let fill = if (i + 1) in shaded { rgb(190, 190, 190) } else { white }
      line((x, 0), (x + 0.68, 0), (x + 0.68, -0.64), (x, -0.64),
        close: true, stroke: st, fill: fill)
      content((x + 0.34, -0.32), anchor: "center", text(size: 7pt)[$x_#(i + 1)$])
    }
    content((4.4, 0.5), anchor: "center", text(size: 8pt)[优化 Lamport 签名：$m = 01001100$，校验和 $0101$（阴影为签名）])
  })),

  "fig:14-3": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.55pt)
    let sv = (2, 1, 2, 3, 2, 1, 0, 2, 1)
    let x0 = 0.55
    let dx = 0.82
    let y0 = 0.25
    let dy = 1.05
    // 矩形边界与哈希链
    line((-0.15, -0.35), (x0 + 8 * dx + 0.15, -0.35),
         (x0 + 8 * dx + 0.15, y0 + 3 * dy + 0.35), (-0.15, y0 + 3 * dy + 0.35),
         close: true, stroke: (paint: luma(150), thickness: 0.4pt))
    for i in range(9) {
      let x = x0 + i * dx
      for j in range(4) {
        let y = y0 + j * dy
        let fill = if j == sv.at(i) { rgb(185, 185, 185) } else { white }
        if j < 3 {
          line((x, y + 0.17), (x, y + dy - 0.17), stroke: st, mark: (end: "stealth"))
          content((x + 0.12, y + dy / 2), anchor: "west", text(size: 6pt)[$f$])
        }
        circle((x, y), radius: 0.14, stroke: st, fill: fill)
      }
      content((x, y0 - 0.28), anchor: "north", text(size: 6.5pt)[$x_#(i + 1)$])
      content((x, y0 + 3 * dy + 0.24), anchor: "south", text(size: 6.5pt)[$y_#(i + 1)$])
    }
    // 穿过阴影圆圈的切口
    line((x0, y0 + 2 * dy), (x0 + dx, y0 + dy), (x0 + 2 * dx, y0 + 2 * dy),
         (x0 + 3 * dx, y0 + 3 * dy), (x0 + 4 * dx, y0 + 2 * dy),
         (x0 + 5 * dx, y0 + dy), (x0 + 6 * dx, y0),
         (x0 + 7 * dx, y0 + 2 * dy), (x0 + 8 * dx, y0 + dy),
         stroke: (paint: rgb(160, 60, 60), thickness: 0.55pt))
    content((-0.65, y0), anchor: "east", text(size: 8pt)[$upright("sk") arrow.r$])
    content((x0 + 8 * dx + 0.35, y0 + 3 * dy), anchor: "west", text(size: 8pt)[$arrow.r H arrow.r upright("pk")$])
    content((x0 + 4 * dx, y0 + 3 * dy + 0.72), anchor: "center", text(size: 8pt)[Winternitz 哈希链（阴影为签名，折线为切口 $P(m)$）])
  })),

  "fig:14-4": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.5pt)
    let x0 = 0.35
    let dx = 0.48
    let sel = (2, 6, 7, 10)
    // 叶子 y_i 与 x_i
    for i in range(16) {
      let x = x0 + i * dx
      let shaded = i in sel
      let fill = if shaded { rgb(185, 185, 185) } else { white }
      line((x, -0.55), (x + 0.28, -0.55), (x + 0.28, -0.27), (x, -0.27),
        close: true, stroke: st, fill: fill)
      content((x + 0.14, -0.41), anchor: "center", text(size: 4.8pt)[$x_#(i + 1)$])
      line((x + 0.14, -0.25), (x + 0.14, 0.05), stroke: st, mark: (end: "stealth"))
      circle((x + 0.14, 0.22), radius: 0.11, stroke: st, fill: fill)
      content((x + 0.14, 0.22), anchor: "center", text(size: 4.5pt)[$y_#(i + 1)$])
    }
    // Merkle 树内部结点
    for lvl in range(4) {
      let cnt = int(8 / calc.pow(2, lvl))
      let span = calc.pow(2, lvl) * dx
      let y = 1.05 + lvl * 0.8
      for k in range(cnt) {
        let cx = x0 + 0.14 + (2 * k + 1) * span - 0.5 * dx + 0.14
        let lx = x0 + 0.14 + k * 2 * span
        let rx = lx + span
        if lvl == 0 {
          line((lx, 0.22), (cx, y), stroke: st)
          line((rx, 0.22), (cx, y), stroke: st)
        } else {
          let yp = 1.05 + (lvl - 1) * 0.8
          line((cx - span / 2, yp), (cx, y), stroke: st)
          line((cx + span / 2, yp), (cx, y), stroke: st)
        }
        circle((cx, y), radius: 0.12, stroke: st, fill: white)
      }
    }
    content((x0 + 8 * dx, 4.0), anchor: "center", text(size: 7pt)[$H arrow.r upright("pk")$])
    content((x0 + 8 * dx, 4.5), anchor: "center", text(size: 8pt)[HORST：$n = 16$，$ell = 4$（阴影为 $P_"hors"(M) = {3, 7, 8, 11}$）])
  })),

  "fig:14-5": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.6pt)
    let node(x, y, label) = {
      circle((x, y), radius: 0.34, stroke: st, fill: white)
      content((x, y), anchor: "center", text(size: 8pt)[#label])
    }
    node(4, 3.7, $upright("pk")_0$)
    node(2, 2.4, $upright("pk")'$)
    node(6, 2.4, $upright("pk")''$)
    node(1, 1.1, $m_1$); node(3, 1.1, $m_2$); node(5, 1.1, $m_3$); node(7, 1.1, $m_4$)
    line((3.72, 3.47), (2.28, 2.67), stroke: st, mark: (end: "stealth"))
    line((4.28, 3.47), (5.72, 2.67), stroke: st, mark: (end: "stealth"))
    line((1.78, 2.17), (1.22, 1.42), stroke: st, mark: (end: "stealth"))
    line((2.22, 2.17), (2.78, 1.42), stroke: st, mark: (end: "stealth"))
    line((5.78, 2.17), (5.22, 1.42), stroke: st, mark: (end: "stealth"))
    line((6.22, 2.17), (6.78, 1.42), stroke: st, mark: (end: "stealth"))
    content((4, 4.3), anchor: "center", text(size: 8pt)[用 2-索引签名对四条消息签名])
  })),

  "fig:14-6": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.55pt)
    let xs = (0.8, 1.8, 2.8, 3.8, 4.8, 5.8, 6.8, 7.8)
    let xi = (range(0, 8), range(1, 7), range(2, 6), range(3, 5))
    let ys = (4.4, 3.35, 2.3, 1.25)
    // 层级节点坐标
    let l0 = (4.0,)
    let l1 = (2.0, 6.0)
    let l2 = (1.0, 3.0, 5.0, 7.0)
    let l3 = xs
    let levels = (l0, l1, l2, l3)
    for lvl in range(3) {
      let upper = levels.at(lvl)
      let lower = levels.at(lvl + 1)
      for k in range(upper.len()) {
        let ux = upper.at(k)
        let c1 = lower.at(2 * k)
        let c2 = lower.at(2 * k + 1)
        let path = if (lvl == 0 and k == 0) or (lvl == 1 and k == 1) or (lvl == 2 and k == 2) { rgb(170, 170, 170) } else { white }
        line((ux - 0.25, ys.at(lvl) - 0.12), (c1 + 0.18, ys.at(lvl + 1) + 0.2), stroke: st)
        line((ux + 0.25, ys.at(lvl) - 0.12), (c2 - 0.18, ys.at(lvl + 1) + 0.2), stroke: st)
      }
    }
    for lvl in range(4) {
      let lev = levels.at(lvl)
      for k in range(lev.len()) {
        let x = lev.at(k)
        let y = ys.at(lvl)
        let highlighted = (lvl == 0) or (lvl == 1 and k == 1) or (lvl == 2 and k == 2) or (lvl == 3 and k == 5)
        circle((x, y), radius: 0.20, stroke: st, fill: if highlighted { rgb(175, 175, 175) } else { white })
        if lvl == 0 { content((x, y), anchor: "center", text(size: 6pt)[$upright("pk")_0$]) }
        if lvl == 3 and k == 5 { content((x, y), anchor: "center", text(size: 6pt)[$m$]) }
      }
    }
    content((4.0, 4.95), anchor: "center", text(size: 8pt)[深度为 $d = 3$ 的 Merkle 签名树（阴影为签名路径 $(2, 1, 1)$）])
  })),

  "fig:14-7": grid(columns: (1fr, 1fr), column-gutter: 8pt,
    block(width: 100%, stroke: 0.5pt + luma(140), inset: 6pt, radius: 2pt, [
      #text(size: 7.5pt)[
        *签名算法 $S(upright("sk"), m)$：* \
        1. 从 ${1, dots.h, q^d}$ 中随机选择叶节点 $v = (a_1, dots.h, a_d)$ \
        2. 自根向下，为路径上的每个内部节点生成一对新的 $q$-索引密钥，并用父私钥对其子公钥（连同索引）签名 \
        3. 用叶节点私钥对消息 $m$ 签名 \
        4. 输出叶节点位置、路径上的公钥及签名序列
      ]
    ]),
    block(width: 100%, stroke: 0.5pt + luma(140), inset: 6pt, radius: 2pt, [
      #text(size: 7.5pt)[
        *验证算法 $V(upright("pk"), m, sigma)$：* \
        1. 解析 $sigma = ((a_1, dots.h, a_d), (upright("pk")_1, sigma_1), dots.h, (upright("pk")_d, sigma_d), sigma_"m")$ \
        2. 验证根公钥对子公钥 $(a_1, upright("pk")_1)$ 的签名 $sigma_1$ \
        3. 对 $i = 1, dots.h, d - 1$，验证 $upright("pk")_i$ 对 $(a_(i+1), upright("pk")_(i+1))$ 的签名 $sigma_(i+1)$ \
        4. 验证叶节点公钥 $upright("pk")_d$ 对消息 $m$ 的签名 $sigma_"m"$；全部通过则接受
      ]
    ])),

  "fig:14-8": align(center, canvas({
    import draw: *
    let st = (paint: black, thickness: 0.55pt)
    // 三角形树轮廓与从叶到根的多条路径
    line((0.5, 0.2), (4.0, 4.3), stroke: st)
    line((7.5, 0.2), (4.0, 4.3), stroke: st)
    let leaves = (1.2, 2.9, 5.1, 6.6)
    for x in leaves {
      line((x, 0.2), (4.0, 4.3), stroke: (paint: luma(130), thickness: 0.4pt))
      circle((x, 0.2), radius: 0.09, fill: black)
    }
    content((1.2, -0.05), anchor: "north", text(size: 7pt)[$m_1$])
    content((2.9, -0.05), anchor: "north", text(size: 7pt)[$m$])
    content((5.1, -0.05), anchor: "north", text(size: 7pt)[$m_2$])
    content((6.6, -0.05), anchor: "north", text(size: 7pt)[$m_3$])
    // 路径相交的最低节点 u
    line((2.9, 0.2), (2.3, 1.9), stroke: (paint: rgb(160, 60, 60), thickness: 0.6pt, dash: "dashed"))
    circle((2.3, 1.9), radius: 0.12, fill: rgb(160, 60, 60))
    content((2.3, 1.9), anchor: "south-east", text(size: 8pt)[$u$])
    content((4.0, 4.55), anchor: "center", text(size: 8pt)[根 $upright("pk")_0$])
    content((4.0, 3.05), anchor: "west", text(size: 7pt)[路径相交处])
  })),

  // ---- 第 18 章 ----
  "fig:18-6": _fig-img("fig-18.6.png", 88),
  "fig:18-8": _fig-img("fig-18.8.png", 88),
  "fig:18-12": _fig-img("fig-18.12.png", 88),

  // ---- 第 19 章 ----
  "fig:19-3": _fig-img("fig-19.3.png", 71),
  "fig:19-4": _fig-img("fig-19.4.png", 88),

  // ---- 第 20 章 ----
  "fig:20-2": _fig-img("fig-20.2.png", 64),

  // ---- 第 21 章 ----
  "fig:21-3": _fig-img("fig-21.3.png", 85),
  "fig:21-4": _fig-img("fig-21.4.png", 88),
  "fig:21-5": _fig-img("fig-21.5.png", 85),
  "fig:21-6": _fig-img("fig-21.6.png", 88),
  "fig:21-7": _fig-img("fig-21.7.png", 85),
  "fig:21-8": _fig-img("fig-21.8.png", 85),

  // ---- 第 22 章 ----
  "fig:22-1": _fig-img("fig-22.1.png", 88),
  "fig:22-5": _fig-img("fig-22.5.png", 57),

  // ---- 第 23 章 ----
  "fig:23-1": _fig-img("fig-23.1.png", 61),
  "fig:23-2": _fig-img("fig-23.2.png", 45),
  "fig:23-5": _fig-img("fig-23.5.png", 74),
  "fig:23-6": _fig-img("fig-23.6.png", 74),
  "fig:23-10": _fig-img("fig-23.10.png", 61),
  "fig:23-11": _fig-img("fig-23.11.png", 72),
  "fig:23-12": _fig-img("fig-23.12.png", 66),
  "fig:23-13": _fig-img("fig-23.13.png", 66),
  "fig:23-14": _fig-img("fig-23.14.png", 88),
  "fig:23-15": _fig-img("fig-23.15.png", 88),
  "fig:23-16": _fig-img("fig-23.16.png", 77),
  "fig:23-17": _fig-img("fig-23.17.png", 86),
  "fig:23-18": _fig-img("fig-23.18.png", 88),
)
