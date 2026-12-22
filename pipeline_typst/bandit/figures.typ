// ============================================================
//  用 CeTZ 重绘的示意图（中文标签；对照原书绘制）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 图 2.3：因子分解问题（交换图）
#let fig-2-3() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(40), thickness: 0.6pt))
  let arr = (mark: (end: "stealth", scale: 0.65))
  content((0, 0), $ (Omega, cal(F)) $, anchor: "east")
  content((2.3, 0), $ (cal(X), cal(G)) $, anchor: "west")
  content((2.3, -1.25), $ (cal(Y), cal(H)) $, anchor: "west")
  // 上行：X 把 (Ω, F) 映入 (X, G)
  line((0.35, 0.08), (1.55, 0.08), ..arr)
  content((0.95, 0.28), text(size: 9pt, {$ X $}))
  // 下行：Y 直接映入 (Y, H)
  line((0.1, -0.12), (1.55, -1.05), ..arr)
  content((0.55, -0.52), text(size: 9pt, {$ Y $}))
  // 右列：f 从 (X, G) 到 (Y, H)
  line((2.5, -0.42), (2.5, -0.92), ..arr)
  content((2.75, -0.66), text(size: 9pt, {$ f $}))
})

// 图 2.4：条件期望的因子分解（交换图）
#let fig-2-4() = canvas({
  import draw: *
  set-style(stroke: (paint: luma(40), thickness: 0.6pt))
  let arr = (mark: (end: "stealth", scale: 0.65))
  content((1.7, 0.9), $ (Omega, cal(F)) $, anchor: "center")
  content((0.3, -0.55), $ (RR, cal(B)(RR)) $, anchor: "center")
  content((3.1, -0.55), $ (RR, cal(B)(RR)) $, anchor: "center")
  line((1.35, 0.72), (0.55, -0.38), ..arr)
  line((2.05, 0.72), (2.85, -0.38), ..arr)
  line((0.85, -0.55), (2.55, -0.55), ..arr)
  content((0.82, 0.16), text(size: 9pt, {$ Y $}))
  content((2.55, 0.16), text(size: 9pt, {$ EE[X | Y] $}))
  content((1.7, -0.78), text(size: 9pt, {$ f $}))
})

// 通用协议示意框：rows 为若干行文字，按原书“若干带横线的交互步骤”样式绘制
#let _protocol(rows) = canvas({
  import draw: *
  set-style(stroke: (paint: luma(35), thickness: 0.55pt))
  let n = rows.len()
  let W = 6.6
  let dy = 0.46
  for (i, r) in rows.enumerate() {
    let y = -(i * dy)
    line((0, y + 0.17), (W, y + 0.17))
    content((0.08, y - 0.03), text(size: 7.4pt, r), anchor: "west")
  }
  line((0, -(n - 1) * dy - 0.29), (W, -(n - 1) * dy - 0.29))
})

// 图 11.2：k 臂对抗赌博机的交互协议
#let fig-11-2() = _protocol((
  [对手秘密选取奖励 $x_t in [0, 1]^k$（$t = 1, 2, dots$）],
  [对每个 $t = 1, 2, dots$：],
  [　学习者选取分布 $P_t in cal(P)_(k-1)$，并从中采样 $A_t$],
  [　学习者观察奖励 $X_t = x_(t A_t)$],
))

// 图 18.1：k 臂上下文赌博机的交互协议
#let fig-18-1() = _protocol((
  [对手秘密选取奖励 $x_t in [0, 1]^k$ 与上下文 $c_t in cal(C)$],
  [对每个 $t = 1, 2, dots$：],
  [　学习者观察上下文 $c_t in cal(C)$，其中 $cal(C)$ 是任意固定上下文集合],
  [　学习者选取分布 $P_t in cal(P)_(k-1)$，并从中采样 $A_t$],
  [　学习者观察奖励 $X_t = x_(t A_t)$],
))

// 图 18.3：带专家建议的赌博机的交互协议
#let fig-18-3() = _protocol((
  [对手秘密选取 $x in [0, 1]^(n times k)$],
  [对手秘密选取专家预测 $E^((1)), dots, E^((M)) in [0, 1]^(n times k)$],
  [对每个 $t = 1, 2, dots$：],
  [　学习者观察所有专家的预测 $E_t^((1)), dots, E_t^((M))$],
  [　学习者选取分布 $P_t in cal(P)_(k-1)$],
  [　从 $P_t$ 采样动作 $A_t$，并观察奖励 $X_t = x_(t A_t)$],
))
