// EM algorithm for right-censored data within the EDF
// 原图 1383×1174，按原图像素坐标排版(画布宽 16.7cm,左上原点)；LaTeX 算法框风格。
#import "@preview/cetz:0.5.3"
#set page(width: 16.7cm, height: 14.18cm, margin: 0pt, fill: white)

#cetz.canvas(length: 1cm, {
  let s = 16.7 / 1383
  let P(x, y) = (x * s, (1174 - y) * s)
  let hrule(x0, x1, y) = cetz.draw.line(P(x0, y), P(x1, y), stroke: 0.7pt)
  // 顶部通栏线、标题下分隔线、底部通栏线
  hrule(50, 1381, 1.5)
  hrule(0, 1340, 82.5)
  hrule(0, 1381, 1170.5)
  // 标题
  cetz.draw.content(P(51, 18), anchor: "north-west", text(size: 11.5pt, [指数离散族（EDF）框架下右删失数据的 EM 算法]))
  cetz.draw.content(P(2, 108), anchor: "north-west", text(size: 10.5pt)[(0) #h(0.5em) 选取初始参数 $hat(bold(theta))^((0)) = (hat(bold(theta))_i^((0)))_(1 <= i <= n)$。])
  cetz.draw.content(P(2, 176), anchor: "north-west", text(size: 10.5pt)[(1) #h(0.5em) 对 $t >= 1$ 重复：])
  cetz.draw.content(P(73, 241), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *E 步.* 给定参数 $hat(bold(theta))^((t-1)) = (hat(bold(theta))_i^((t-1)))_(1 <= i <= n)$，对右删失索赔 $Y_i >= M$ 按 (6.45) 估计其规模：])
  cetz.draw.content(P(700, 408), anchor: "north", text(size: 12.5pt)[$ tilde(bold(Y))_i^((t)) = integral z f (z | Y_i >= M; hat(bold(theta))_i^((t-1)), v_i \/ phi) dif nu(z) . $])
  cetz.draw.content(P(171, 548), anchor: "north-west", text(size: 10.5pt)[由此得到估计观测值])
  cetz.draw.content(P(700, 688), anchor: "north", text(size: 13pt)[$ hat(bold(Y))^((t)) = (Y_i bb(1)_({Y_i < M}) + tilde(bold(Y))_i^((t)) bb(1)_({Y_i >= M}))_(1 <= i <= n)^top . $])
  cetz.draw.content(P(73, 840), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *M 步.* 基于观测 $hat(bold(Y))^((t))$ 计算最大似然估计 $hat(bold(theta))^((t)) = (hat(bold(theta))_i^((t)))_(1 <= i <= n)$，即求解])
  cetz.draw.content(P(700, 1045), anchor: "north", text(size: 12.5pt)[$ hat(bold(theta))^((t)) = limits(op("arg max"))_theta ell_(hat(bold(Y))^((t)))(theta) . $])
})
