// =====================================================================
//  图 ch07_fig05 —— Type 1 / Type 2 / Type 3 三类栅堆叠工艺流程对比：
//  Photo Resist 图形化 → 刻蚀 → 氮化硅封装/侧墙形成
//  原图：figures/ch07_fig05.png（685×407），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 407, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 407 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-pr = rgb("#f2a8c0")
#let c-tin = rgb("#c0551f")
#let c-ti = rgb("#e07b39")
#let c-hfo = rgb("#7ec8c8")
#let c-enc = rgb("#1f9a3f")
#let c-sp = rgb("#0f7a2f")
#let c-si = rgb("#2f5f9f")

#let blue-arr(x0, y) = {
  draw.line(P(x0, y), P(x0 + 16, y), stroke: st(rgb("#1f4ea8"), 3.0pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#1f4ea8")))
}

// 绿色实心封装圆顶（位于栅柱背后，露出两侧与顶部圆肩）
#let dome(xc, gw, by, base, top) = {
  draw.rect(P(xc - 12, top), P(xc + gw + 12, base), radius: 14 * u, fill: c-enc, stroke: none)
}

// 一侧深绿侧墙（贴在栅柱两侧）
#let spacer(xc, gw, by, top, side: 1) = {
  let x0 = if side < 0 { xc } else { xc + gw }
  let xo = x0 + side * 9
  draw.catmull(
    P(x0, by - 58), P(x0, top + 6), P(xo, top + 14), P(xo, by - 58),
    close: true, fill: c-sp, stroke: none,
  )
}

// 某一列的一个工艺步骤：ox 列左界 x，by 衬底底边 y，type 1/2/3，stp 1/2/3
#let step(ox, by, type, stp) = {
  let w = 164
  let xc = ox + 68
  let gw = 30
  // 衬底（厚）
  draw.rect(P(ox, by - 42), P(ox + w, by - 8), fill: c-si, stroke: none)
  if type == 1 {
    if stp == 1 {
      // 全幅 HfO2 / Ti / TiN + 窄光刻胶
      draw.rect(P(ox, by - 56), P(ox + w, by - 42), fill: c-hfo, stroke: none)
      draw.rect(P(ox, by - 68), P(ox + w, by - 56), fill: c-ti, stroke: none)
      draw.rect(P(ox, by - 76), P(ox + w, by - 68), fill: c-tin, stroke: none)
      draw.rect(P(xc, by - 112), P(xc + gw, by - 76), fill: c-pr, stroke: none)
    } else {
      // 全幅薄 Ti / HfO2 + 窄栅柱（HfO2/Ti/TiN）
      if stp == 3 { dome(xc, gw, by, by - 60, by - 92) }
      draw.rect(P(ox, by - 48), P(ox + w, by - 42), fill: c-ti, stroke: none)
      draw.rect(P(ox, by - 60), P(ox + w, by - 48), fill: c-hfo, stroke: none)
      draw.rect(P(xc, by - 76), P(xc + gw, by - 60), fill: c-hfo, stroke: none)
      draw.rect(P(xc, by - 86), P(xc + gw, by - 76), fill: c-ti, stroke: none)
      draw.rect(P(xc, by - 94), P(xc + gw, by - 86), fill: c-tin, stroke: none)
    }
  } else if type == 2 {
    draw.rect(P(ox, by - 58), P(ox + w, by - 42), fill: c-hfo, stroke: none)
    draw.rect(P(ox, by - 66), P(ox + w, by - 58), fill: c-ti, stroke: none)
    if stp == 1 {
      draw.rect(P(xc, by - 74), P(xc + gw, by - 66), fill: c-tin, stroke: none)
      draw.rect(P(xc, by - 112), P(xc + gw, by - 74), fill: c-pr, stroke: none)
    } else {
      if stp == 3 {
        dome(xc, gw, by, by - 58, by - 92)
        spacer(xc, gw, by, by - 88, side: -1)
        spacer(xc, gw, by, by - 88, side: 1)
      }
      draw.rect(P(ox, by - 64), P(ox + w, by - 58), fill: c-ti, stroke: none)
      draw.rect(P(xc, by - 80), P(xc + gw, by - 64), fill: c-ti, stroke: none)
      draw.rect(P(xc, by - 88), P(xc + gw, by - 80), fill: c-tin, stroke: none)
    }
  } else {
    // Type 3：衬底上薄 Ti + 厚 HfO2
    draw.rect(P(ox, by - 50), P(ox + w, by - 42), fill: c-ti, stroke: none)
    draw.rect(P(ox, by - 64), P(ox + w, by - 50), fill: c-hfo, stroke: none)
    if stp == 1 {
      draw.rect(P(xc, by - 72), P(xc + gw, by - 64), fill: c-tin, stroke: none)
      draw.rect(P(xc, by - 112), P(xc + gw, by - 72), fill: c-pr, stroke: none)
    } else {
      if stp == 3 {
        dome(xc, gw, by, by - 64, by - 90)
        spacer(xc, gw, by, by - 86, side: -1)
        spacer(xc, gw, by, by - 86, side: 1)
      } else if stp == 2 {
        dome(xc, gw, by, by - 64, by - 90)
      }
      draw.rect(P(xc, by - 78), P(xc + gw, by - 64), fill: c-ti, stroke: none)
      draw.rect(P(xc, by - 86), P(xc + gw, by - 78), fill: c-tin, stroke: none)
      if stp == 3 {
        draw.line(P(xc - 10, by - 90), P(xc + gw + 10, by - 90), P(xc + gw + 10, by - 64), P(xc - 10, by - 64), close: true,
          stroke: st(ink, 1.0pt, dash: "dashed"))
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 407), fill: white, stroke: none)

  // ================= 图例 =================
  let legend(y, col, body) = {
    draw.rect(P(544, y - 5), P(559, y + 3), fill: col, stroke: none)
    txt(561, y - 1, body, size: 6.0pt, anchor: "west")
  }
  legend(18, c-pr, [光刻胶])
  legend(38, c-tin, [TiN])
  legend(58, c-ti, [Ti])
  legend(78, c-hfo, [HfO₂])
  legend(98, c-enc, [Si₃N₄O₂ 封装])
  legend(118, c-sp, [Si₃N₄O₂ 间隔层])
  legend(138, c-si, [Si])

  // ================= 三行 × 三列 =================
  let oxs = (10, 198, 386)
  let rows = ((1, 124), (2, 262), (3, 400))
  for (t, by) in rows {
    txt(2, by - 112, [类型 #t], size: 11.5pt, weight: "bold")
    for s in range(3) {
      step(oxs.at(s), by, t, s + 1)
      if s < 2 { blue-arr(oxs.at(s) + 166, by - 68) }
    }
  }
})
