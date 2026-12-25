// =====================================================================
// 图 28.2 —— 跟随正则化领先者（FRL）与镜像下降（MD）示意
// 原图：figures/fig-28-2.png（738×724）
// 灰色区域为约束集 A；横向曲线为对偶空间中的 ∇F / ∇F^{-1} 映射，
// 竖直曲线为原始空间中的迭代轨迹；第三个迭代点处投影 Π_{A,F}
// 使 FRL 与 MD 分道扬镳。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 738
#let H = 724
#let WCM = 12.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let gfill = rgb("#d9d9d9")

// 节点
#let dot(x, y, r: 5.5, fill: luma(90)) = {
  draw.circle(P(x, y), radius: r * u, fill: fill, stroke: st(ink, 1.6pt))
}

#let aar(a, b, size: 10) = {
  let (x0, y0) = a
  let (x1, y1) = b
  draw.line(P(x0, y0), P(x1, y1), stroke: st(ink, 2pt))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.4, by + py * size * 0.4), P(bx - px * size * 0.4, by - py * size * 0.4), fill: ink, stroke: none, close: true)
}

// 平滑曲线带箭头
#let carr(pts, size: 10, both: false) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 2pt))
  for (idx, dir) in ((pts.len() - 1, -1), (0, 1)) {
    if idx == 0 and not both { continue }
    let b = pts.at(idx)
    let a = pts.at(idx + dir)
    let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
    for da in (-26deg, 26deg) {
      draw.line(P(b.at(0), b.at(1)), P(b.at(0) - calc.cos(ang + da) * size, b.at(1) - calc.sin(ang + da) * size), stroke: st(ink, 2pt))
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 约束集 A 的灰色背景与弯曲边界 ----
  draw.line(P(16, 16), P(155, 16), P(175, 180), P(205, 380), P(215, 520), P(190, 708), P(110, 708), P(16, 708), fill: gfill, stroke: none, close: true)
  draw.catmull(P(155, 16), P(180, 180), P(205, 380), P(215, 520), P(190, 708), stroke: st(ink, 2.6pt))
  // 中间竖直轨迹（左）
  draw.catmull(P(320, 16), P(345, 150), P(360, 300), P(360, 450), P(350, 600), P(330, 708), stroke: st(ink, 2.6pt))
  // 中间竖直轨迹（右）
  draw.catmull(P(525, 16), P(500, 180), P(495, 350), P(510, 500), P(530, 620), P(560, 708), stroke: st(ink, 2.6pt))
  // 右侧约束边界
  draw.catmull(P(590, 16), P(530, 200), P(500, 360), P(510, 520), P(530, 620), P(560, 708), P(660, 708), P(722, 708), P(722, 16), stroke: st(ink, 2.6pt), fill: gfill, close: true)
  // 右下斜线
  draw.line(P(575, 590), P(630, 708), stroke: st(ink, 2.6pt))
  draw.line(P(610, 520), P(678, 708), stroke: st(ink, 2.6pt))

  // ---- 左上起点与横向映射 ----
  dot(20, 25)
  aar((20, 25), (560, 25))
  txt(310, 20, [$∇ F$], size: 15pt)
  dot(640, 25)
  aar((640, 25), (715, 170))
  txt(695, 105, [$-eta y$], size: 14pt)
  dot(715, 175)

  // ---- a2 行 ----
  aar((715, 175), (100, 160))
  carr(((100, 160), (300, 130), (500, 135), (712, 175)), both: true)
  txt(135, 156, [$a_2$], size: 16pt)
  txt(380, 126, [$∇ F^(-1)$], size: 14pt)
  txt(410, 195, [$∇ F$], size: 14pt)
  dot(715, 315)
  aar((715, 190), (715, 308))
  txt(736, 250, [$-eta y$], size: 14pt)

  // ---- a3 行（投影）----
  aar((715, 330), (100, 330))
  aar((715, 330), (300, 330))
  dot(270, 330)
  aar((270, 330), (215, 330))
  txt(215, 314, [$product_(cal(A), F)$], size: 14pt)
  txt(170, 336, [$a_3$], size: 16pt)
  dot(215, 330)
  txt(420, 310, [$∇ F^(-1)$], size: 14pt)
  carr(((215, 355), (330, 400), (470, 420), (630, 420)))
  txt(400, 392, [$∇ F$], size: 14pt)
  dot(635, 420)
  aar((660, 470), (700, 575))
  txt(645, 470, [$-eta y_3$], size: 14pt)
  txt(735, 420, [$-eta y$], size: 13pt)
  dot(650, 470)

  // ---- 左侧 FRL 轨迹 ----
  carr(((630, 420), (480, 490), (300, 505), (135, 490)))
  txt(5, 466, [ed-leader], size: 13pt)
  txt(370, 498, [$∇ F^(-1)$], size: 14pt)
  dot(105, 490)

  // ---- 左下 a4^MD 轨迹 ----
  carr(((650, 470), (520, 590), (360, 615), (150, 600)))
  txt(400, 585, [$∇ F^(-1)$], size: 14pt)
  dot(135, 600)
  txt(20, 604, [$a_4^("MD")$], size: 15pt)
  carr(((135, 600), (300, 660), (450, 680), (600, 620)))
  txt(330, 680, [$∇ F$], size: 14pt)
  dot(640, 505)
  aar((650, 480), (640, 498))
  dot(565, 560)
  aar((650, 470), (565, 558))
  aar((565, 560), (570, 600))
  dot(570, 612)
  aar((590, 420), (760, 600))
})
