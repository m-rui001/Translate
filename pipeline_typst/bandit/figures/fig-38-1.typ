// =====================================================================
// 图 38.1 —— 马尔可夫决策过程（MDP）的交互协议
// 原图：figures/fig-38-1.png（1069×486）
// 流程：初始化 → 观测状态 → 选择动作 → 获得奖励 → 转移并递增 t → 回到观测。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1069
#let H = 486
#let WCM = 14.0
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let sfill = rgb("#e6e6e6")

#let stepbox(x0, y0, x1, y1, fill, body) = {
  if fill != white {
    rect(x0 + 4, y0 + 4, x1 + 4, y1 + 4, fill: luma(120), stroke: none)
  }
  rect(x0, y0, x1, y1, fill: fill, stroke: st(ink, 1pt))
  txt((x0 + x1) / 2, (y0 + y1) / 2, body, size: 10.5pt)
}

#let sarrow(a, b, size: 10) = {
  let (x0, y0) = a
  let (x1, y1) = b
  draw.line(P(x0, y0), P(x1, y1), stroke: st(ink, 1pt))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  let bx = x1 - ux * size
  let by = y1 - uy * size
  draw.line(P(x1, y1), P(bx + px * size * 0.4, by + py * size * 0.4), P(bx - px * size * 0.4, by - py * size * 0.4), fill: ink, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左侧主干
  stepbox(16, 16, 507, 64, white, [$t = 1$，采样 $S_1 tilde mu$])
  sarrow((262, 64), (262, 148))
  stepbox(16, 152, 507, 201, sfill, [观测状态 $S_t$])
  sarrow((262, 201), (262, 284))
  stepbox(16, 288, 507, 337, sfill, [选择动作 $A_t in cal(A)$])
  sarrow((262, 337), (262, 420))
  stepbox(16, 424, 507, 473, sfill, [获得奖励 $r_(A_t) (S_t)$])

  // 右侧转移与递增
  sarrow((507, 448), (556, 448))
  stepbox(560, 387, 1052, 473, white, [更新 $S_(t + 1) tilde P_(A_t) (dot | S_t)$])
  sarrow((806, 387), (806, 341))
  stepbox(560, 297, 1052, 337, white, [递增 $t$])
  draw.line(P(806, 297), P(806, 175), P(512, 175), stroke: st(ink, 1pt))
  sarrow((540, 175), (510, 175))
})
