// ============================================================
// 图 47-4：子集采样估计式 (47.7)(47.8) 及变量说明（1458×487 像素）
// 上半为 F* 与 F_S 公式；下半解释 C(L_l)、P(l|J)、P(s) 与上界 S=[K/R]。
// ============================================================
#set page(width: 1458pt, height: 487pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), lang: "en", size: 24pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1458, 487), fill: white, stroke: none)
  // (47.7)
  draw.content(P(220, 62), anchor: "west", text(size: 26pt)[$
    F^* = (f_r (bold(o), bold(x), bold(i)) thin bold(n)^T bold(i) thin V(bold(x), bold(y)) thin L_l (bold(x), bold(y))) / (p(bold(y) | cal(L)_l) P(l | J)),
  $])
  draw.content(P(1420, 62), anchor: "east", text(size: 24pt)[(47.7)])
  // (47.8)
  draw.content(P(220, 168), anchor: "west", text(size: 26pt)[$
    F_S = F^* (P(l | J)) / (P(l | J_S) P(s)) = F^* S (sum_(i in J_S) C(cal(L)_i)) / (sum_(i in J) C(cal(L)_i)) <= ⌈K \/ R⌉ F^*,
  $])
  draw.content(P(1420, 168), anchor: "east", text(size: 24pt)[(47.8)])
  // 下方说明（三行）
  draw.content(P(10, 252), anchor: "west", text(size: 26pt)[
    for estimated contributions $C(cal(L)_l)$ of lights $cal(L)_l$ to the shading point, such that
  ])
  draw.content(P(10, 318), anchor: "west", text(size: 26pt)[
    $P(l | J) = C(cal(L)_l) slash sum_(i in J) C(cal(L)_i)$. It follows from $P(s) = 1 slash S$ in our sampling procedure
  ])
  draw.content(P(10, 384), anchor: "west", text(size: 26pt)[
    that, in the worst case, our subset sampling causes at most $S = ⌈K \/ R⌉$ times
  ])
})
