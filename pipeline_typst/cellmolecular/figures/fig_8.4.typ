// =====================================================================
// 图 8.4 —— 赫尔希–蔡斯实验（T2 噬菌体侵染大肠杆菌）
// 原图：figures/fig_8.4.png（1348×855）
// 两行平行实验：
//   上排：³²P 标记噬菌体 DNA → 感染 → 高速搅拌 → 离心 →
//         放射性 DNA 位于沉淀的细胞中（上清为无放射性的空衣壳）。
//   下排：³⁵S 标记噬菌体蛋白质 → 感染 → 高速搅拌 → 离心 →
//         放射性蛋白质留在上清液中（沉淀细胞无放射性）。
// 底部结论：沉淀细胞确实被感染，继续培养会裂解并释放新噬菌体 → DNA 含病毒基因。
// =====================================================================
#import "_kit.typ": *

#let W = 1348
#let H = 855
#let redc = rgb("#d92020")
#let oliv = rgb("#92921f")
#let olivl = rgb("#b0b040")
#let olivd = rgb("#5c5c12")

#fig(W, H, (u, P) => {
  let pix(pts) = pts.map(p => P(p.at(0), p.at(1)))

  // ---------------- 小图形助手 ----------------
  // 锥形瓶：cx 瓶身中心，yt 瓶口高度
  let flask(cx, yt) = {
    let body = pix(((cx - 16, yt + 4), (cx - 20, yt + 58), (cx - 72, yt + 168),
      (cx - 72, yt + 176), (cx - 56, yt + 192), (cx + 56, yt + 192),
      (cx + 72, yt + 176), (cx + 72, yt + 168), (cx + 20, yt + 58), (cx + 16, yt + 4)))
    poly(body, close: true, fill: white, color: black, lw: 1.5pt)
    // 橄榄色培养液
    let liq = pix(((cx - 52, yt + 104), (cx - 68, yt + 160), (cx - 66, yt + 170),
      (cx - 52, yt + 182), (cx + 52, yt + 182), (cx + 66, yt + 170),
      (cx + 68, yt + 160), (cx + 52, yt + 104)))
    poly(liq, close: true, fill: oliv, color: oliv, lw: 0.1pt)
    oval(P(cx, yt + 104), 52, 9, fill: olivl, color: olivd, lw: 1pt)
    // 瓶口
    oval(P(cx, yt), 16, 5, fill: white, color: black, lw: 1.5pt)
    for s in (-1, 1) {
      seg(P(cx + s * 16, yt), P(cx + s * 20, yt + 58), lw: 1.5pt)
      seg(P(cx + s * 20, yt + 58), P(cx + s * 72, yt + 168), lw: 1.5pt)
      seg(P(cx + s * 72, yt + 168), P(cx + s * 72, yt + 176), lw: 1.5pt)
      seg(P(cx + s * 72, yt + 176), P(cx + s * 56, yt + 192), lw: 1.5pt)
    }
    seg(P(cx - 56, yt + 192), P(cx + 56, yt + 192), lw: 1.5pt)
  }

  // 高速搅拌器：cx 中心，base 顶部基线（机身占 base..base+205）
  let blender(cx, base) = {
    // 底座（先画，被机身下缘压住）
    poly(pix(((cx - 48, base + 150), (cx + 48, base + 150),
      (cx + 80, base + 205), (cx - 80, base + 205))),
      close: true, fill: white, color: black, lw: 1.5pt)
    // 杯体白色底
    poly(pix(((cx - 42, base + 8), (cx - 42, base + 140),
      (cx + 42, base + 140), (cx + 42, base + 8))),
      close: true, fill: white, color: white, lw: 0.1pt)
    oval(P(cx, base + 140), 42, 10, fill: white, color: black, lw: 1.5pt)
    // 培养液
    oval(P(cx, base + 140), 42, 10, fill: oliv, color: olivd, lw: 1pt)
    poly(pix(((cx - 42, base + 72), (cx + 42, base + 72),
      (cx + 42, base + 140), (cx - 42, base + 140))),
      close: true, fill: oliv, color: oliv, lw: 0.1pt)
    oval(P(cx, base + 72), 42, 9, fill: olivl, color: olivd, lw: 1pt)
    // 杯壁与杯口
    seg(P(cx - 42, base + 8), P(cx - 42, base + 140), lw: 1.5pt)
    seg(P(cx + 42, base + 8), P(cx + 42, base + 140), lw: 1.5pt)
    oval(P(cx, base + 140), 42, 10, fill: none, color: black, lw: 1.5pt)
    oval(P(cx, base + 8), 42, 10, fill: white, color: black, lw: 1.5pt)
    // 搅拌轴
    seg(P(cx, base + 14), P(cx, base + 64), lw: 1.4pt)
    poly(pix(((cx - 14, base + 64), (cx, base + 60), (cx + 14, base + 64))),
      lw: 1.4pt)
  }

  // 离心管：cx 中心，base 顶部基线（管身占 base..base+205）
  let tube(cx, base) = {
    poly(pix(((cx - 17, base + 8), (cx - 17, base + 196),
      (cx + 17, base + 196), (cx + 17, base + 8))),
      close: true, fill: white, color: white, lw: 0.1pt)
    oval(P(cx, base + 196), 17, 7, fill: white, color: black, lw: 1.3pt)
    // 培养液
    oval(P(cx, base + 196), 15, 5.6, fill: oliv, color: olivd, lw: 0.8pt)
    poly(pix(((cx - 15, base + 96), (cx + 15, base + 96),
      (cx + 15, base + 196), (cx - 15, base + 196))),
      close: true, fill: oliv, color: oliv, lw: 0.1pt)
    oval(P(cx, base + 96), 15, 4.6, fill: olivl, color: olivd, lw: 0.9pt)
    // 管壁与管口
    seg(P(cx - 17, base + 8), P(cx - 17, base + 196), lw: 1.3pt)
    seg(P(cx + 17, base + 8), P(cx + 17, base + 196), lw: 1.3pt)
    oval(P(cx, base + 8), 17, 5, fill: white, color: black, lw: 1.3pt)
    oval(P(cx, base + 196), 17, 7, fill: none, color: black, lw: 1.3pt)
  }

  // 噬菌体：六边形头部 + 尾鞘 + 尾丝
  let phage(cx, cy, col, s: 1, lw: 1.25pt) = {
    let hp = ((cx - 9, cy - 18), (cx + 9, cy - 18), (cx + 12, cy - 7),
      (cx + 7, cy + 4), (cx - 7, cy + 4), (cx - 12, cy - 7))
    poly(hp.map(p => P(cx + (p.at(0) - cx) * s, cy + (p.at(1) - cy) * s)),
      close: true, fill: white, color: col, lw: lw)
    seg(P(cx - 4 * s, cy + 4 * s), P(cx + 4 * s, cy + 4 * s), lw: lw, color: col)
    seg(P(cx, cy + 4 * s), P(cx, cy + 12 * s), lw: lw, color: col)
    let tips = ((-9, 20), (-3, 22), (3, 22), (9, 20))
    for t in tips {
      seg(P(cx, cy + 12 * s), P(cx + t.at(0) * s, cy + t.at(1) * s), lw: lw * 0.85, color: col)
    }
  }

  // 细菌（胶囊形）+ 内部 DNA
  let cell(cx, cy, dna_col) = {
    rect(P(cx - 43, cy - 16), P(cx + 43, cy + 16), fill: white, color: black, lw: 1.4pt, r: 16)
    poly(pix(((cx - 26, cy + 1), (cx - 17, cy - 8), (cx - 8, cy + 7),
      (cx + 1, cy - 8), (cx + 10, cy + 7), (cx + 19, cy - 6), (cx + 27, cy + 1))),
      lw: 1.5pt, color: dna_col)
  }

  // 噬菌体衣壳（上清）
  let coats(cx, base, col) = {
    phage(cx - 58, base + 22, col, s: 0.82)
    phage(cx, base + 15, col, s: 0.82)
    phage(cx + 64, base + 22, col, s: 0.82)
    phage(cx - 36, base + 54, col, s: 0.82)
  }

  // 多行说明文字：逐行显式定位（避免中文字体默认行距过大造成压行）
  let cap(x, y, lines, size: 7.5pt) = {
    for (i, line) in lines.enumerate() {
      txt(P(x, y + i * 32), line, size: size, weight: "bold")
    }
  }

  // ---------------- 标题 ----------------
  txt(P(W / 2, 34), [赫尔希–蔡斯实验], size: 12.5pt, weight: "bold")

  // ---------------- 单行实验流程 ----------------
  // base：该行器械的顶部基线；with-dna：32P 行（沉淀含红色 DNA）
  let experiment_row(base, with-dna: true) = {
    // 左侧说明：标记噬菌体 + 大肠杆菌
    let iso-lbl = if with-dna {
      [#text(fill: redc)[³²P] 标记的]
    } else {
      [#text(fill: redc)[³⁵S] 标记的]
    }
    txt(P(122, base + 58), iso-lbl, size: 8.1pt, weight: "bold")
    txt(P(122, base + 90), [T2 噬菌体], size: 8.1pt, weight: "bold")
    txt(P(122, base + 122), [＋ 大肠杆菌细胞], size: 8.1pt, weight: "bold")

    // 1) 培养瓶
    flask(330, base + 2)
    cap(330, base + 232, ([培养瓶],))

    // 箭头：培养瓶 → 搅拌器
    arrow(P(424, base + 82), P(596, base + 82), lw: 2.6pt, head: 18)
    // 感染示意：细菌 + 吸附的噬菌体
    cell(506, base + 148, if with-dna { redc } else { black })
    phage(476, base + 114, redc, s: 0.6, lw: 1.2pt)
    phage(538, base + 176, redc, s: 0.6, lw: 1.2pt)
    cap(506, base + 232, ([最短培养时间], [（感染所需）]))

    // 2) 高速搅拌器
    blender(720, base + 2)
    cap(720, base + 232, ([高速搅拌器], [（使噬菌体], [从细胞上脱落）]))

    // 箭头：搅拌器 → 离心管
    arrow(P(812, base + 82), P(922, base + 82), lw: 2.6pt, head: 18)

    // 3) 离心管
    tube(950, base + 2)
    cap(950, base + 232, ([离心分离], [噬菌体衣壳], [与细胞]))

    // 分支箭头：上清（上） / 沉淀（下）
    arrow(P(978, base + 104), P(1040, base + 40), lw: 2.4pt, head: 16)
    arrow(P(978, base + 104), P(1040, base + 176), lw: 2.4pt, head: 16)

    // 上清：噬菌体衣壳（32P 行为无放射性的黑色空壳；35S 行为红色放射性衣壳）
    coats(1142, base + 4, if with-dna { black } else { redc })

    // 沉淀：两个细胞（32P 行含红色 DNA；35S 行无放射性）
    cell(1106, base + 170, if with-dna { redc } else { grey })
    cell(1198, base + 194, if with-dna { redc } else { grey })

    // 结果说明（放在分支之间，语义对应噬菌体衣壳与沉淀细胞）
    if with-dna {
      txt(P(1146, base + 100), [#text(fill: redc)[放射性 DNA] 位于],
        size: 8.1pt, weight: "bold")
      txt(P(1146, base + 132), [沉淀的细胞中], size: 8.1pt, weight: "bold")
    } else {
      txt(P(1146, base + 100), [#text(fill: redc)[放射性蛋白质] 留在],
        size: 8.1pt, weight: "bold")
      txt(P(1146, base + 132), [上清液中], size: 8.1pt, weight: "bold")
    }
  }

  experiment_row(70, with-dna: true)
  // 32P 行右下：电子显微镜观察（单独一行，避免与器械说明相连）
  txt(P(1146, 384), [用电子显微镜观察], size: 7.8pt, weight: "bold")

  experiment_row(435, with-dna: false)

  // ---------------- 底部结论 ----------------
  txt(P(W / 2, 790),
    [沉淀的细胞确实被感染；继续培养后细胞裂解，释放新的噬菌体。],
    size: 9.0pt, weight: "bold")
  txt(P(W / 2, 830), [结论：DNA 含有病毒基因。], size: 9.0pt, weight: "bold")
})
