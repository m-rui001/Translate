// Proximal gradient descent algorithm for group LASSO
// 原图 1383×694，按原图像素坐标排版(画布宽 16.7cm,左上原点)；LaTeX 算法框风格。
#import "@preview/cetz:0.5.3"
#set page(width: 16.7cm, height: 8.38cm, margin: 0pt, fill: white)

#cetz.canvas(length: 1cm, {
  let s = 16.7 / 1383
  let P(x, y) = (x * s, (694 - y) * s)
  let hrule(x0, x1, y) = cetz.draw.line(P(x0, y), P(x1, y), stroke: 0.7pt)
  // 顶部通栏线、标题下分隔线、底部通栏线
  hrule(0, 1381, 1.5)
  hrule(0, 1340, 82.5)
  hrule(0, 1381, 692.5)
  // 标题
  cetz.draw.content(P(51, 18), anchor: "north-west", text(size: 11.5pt, [组 LASSO 的近端梯度下降算法]))
  cetz.draw.content(P(5, 126), anchor: "north-west", text(size: 10.5pt)[1. #h(0.4em) 以合适的学习率 $ϱ_(t+1) > 0$ 执行梯度下降步])
  cetz.draw.content(P(690, 215), anchor: "north", text(size: 13pt)[$ bold(beta)^((t)) |-> tilde(bold(beta))^((t+1)) = bold(beta)^((t)) - ϱ_(t+1) nabla_beta g (bold(beta)^((t))) . $])
  cetz.draw.content(P(2, 335), anchor: "north-west", text(size: 10.5pt)[2. #h(0.4em) 对梯度下降解执行软阈值化])
  cetz.draw.content(P(690, 425), anchor: "north", text(size: 13pt)[$ tilde(bold(beta))^((t+1)) |-> bold(beta)^((t+1)) = cal(S)_(ϱ_(t+1) λ)^"group" (tilde(bold(beta))^((t+1))) , $])
  cetz.draw.content(P(51, 555), anchor: "north-west", text(size: 10.5pt)[其中后者软阈值函数定义见引理 6.9。])
  cetz.draw.content(P(2, 622), anchor: "north-west", text(size: 10.5pt)[3. #h(0.4em) 重复这两步，直至满足停止准则。])
})
