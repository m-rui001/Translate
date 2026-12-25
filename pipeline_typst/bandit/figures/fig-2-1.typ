// =====================================================================
// 图 2.1 —— 随机骰子投掷次数的赌博游戏的初始阶段
// 原图：figures/fig-2-1.png（807×507）
// 流程：先掷 X1；若 X1 = 4 则再掷两枚骰子 X21、X22，否则只掷一枚 X21；
// 每个结果再判定是否为 4，若不是则继续掷点，直至满足停止条件。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 807
#let H = 507
#let WCM = 13.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 黑色实心箭头（手绘风格的三角箭头）
#let arrow(a, b, size: 11) = {
  let (x0, y0) = a
  let (x1, y1) = b
  draw.line(P(x0, y0), P(x1, y1), stroke: st(ink, 1.6pt))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.42, by + py * size * 0.42), P(bx - px * size * 0.42, by - py * size * 0.42), fill: ink, stroke: none, close: true)
}

// 判断菱形：中心 (cx, cy)，半宽 hw，半高 hh
#let diamond(cx, cy, hw, hh) = {
  draw.line(P(cx, cy - hh), P(cx + hw, cy), P(cx, cy + hh), P(cx - hw, cy), stroke: st(ink, 1.8pt), close: true)
}

// 骰子操作框（含上下连接端口）
#let throwbox(x0, x1, y0, y1, label) = {
  rect(x0, y0, x1, y1, fill: white, stroke: st(ink, 1.8pt))
  txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: 12pt)
}

// 下方“继续掷点”的三列点阵
#let dots(x) = {
  for dy in (458, 472, 486) {
    draw.circle(P(x, dy), radius: 4.2 * u, fill: ink, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶部入口与首个骰子 ----
  arrow((275, 15), (275, 69))
  throwbox(189, 360, 72, 101, [$X_1 := "throw"()$])
  arrow((275, 103), (275, 148))

  // ---- 第一个判断菱形 ----
  diamond(275, 200, 50, 50)
  txt(275, 200, [$X_1 = 4?$], size: 12pt)

  // 左分支（No）：只掷一枚 X21
  draw.line(P(225, 200), P(104.5, 200), P(104.5, 262), stroke: st(ink, 1.8pt))
  arrow((104.5, 250), (104.5, 270))
  txt(176, 184, [No], size: 11pt)
  // 右分支（Yes）：掷两枚 X21、X22
  draw.line(P(325, 200), P(672.5, 200), stroke: st(ink, 1.8pt))
  draw.line(P(445.5, 200), P(445.5, 262), stroke: st(ink, 1.8pt))
  arrow((445.5, 250), (445.5, 270))
  draw.line(P(672.5, 200), P(672.5, 262), stroke: st(ink, 1.8pt))
  arrow((672.5, 250), (672.5, 270))
  txt(357, 184, [Yes], size: 11pt)

  // ---- 第二层三个骰子框 ----
  throwbox(18, 190, 271, 300, [$X_(21) := "throw"()$])
  throwbox(360, 531, 271, 300, [$X_(21) := "throw"()$])
  throwbox(587, 758, 271, 300, [$X_(22) := "throw"()$])

  // ---- 三个空判断菱形 ----
  let centers = (104.5, 445.5, 672.5)
  for cx in centers {
    arrow((cx, 302), (cx, 347))
    diamond(cx, 397, 40, 49)
    // 左支：向左延伸再向下，接一列点
    draw.line(P(cx - 40, 397), P(cx - 86, 397), P(cx - 86, 441), stroke: st(ink, 1.8pt))
    dots(cx - 86)
    // 右支：向右延伸再向下，接两列点
    draw.line(P(cx + 40, 397), P(cx + 113, 397), stroke: st(ink, 1.8pt))
    draw.line(P(cx + 85, 397), P(cx + 85, 441), stroke: st(ink, 1.8pt))
    draw.line(P(cx + 113, 397), P(cx + 113, 441), stroke: st(ink, 1.8pt))
    dots(cx + 85)
    dots(cx + 113)
  }
})
