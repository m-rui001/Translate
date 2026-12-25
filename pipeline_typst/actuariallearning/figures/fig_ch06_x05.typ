// EM algorithm for lower-truncated data within the EDF
// 原图 1392×1535，按原图像素坐标排版(画布宽 16.7cm,左上原点)；LaTeX 算法框风格。
#import "@preview/cetz:0.5.3"
#set page(width: 16.7cm, height: 18.42cm, margin: 0pt, fill: white)

#cetz.canvas(length: 1cm, {
  let s = 16.7 / 1392
  let P(x, y) = (x * s, (1535 - y) * s)
  let hrule(x0, x1, y) = cetz.draw.line(P(x0, y), P(x1, y), stroke: 0.7pt)
  // 顶部通栏线、标题下分隔线、底部通栏线
  hrule(0, 1381, 1.5)
  hrule(0, 1340, 82.5)
  hrule(0, 1381, 1529.5)
  // 标题
  cetz.draw.content(P(51, 18), anchor: "north-west", text(size: 11.5pt, [指数离散族（EDF）框架下下截断数据的 EM 算法]))
  cetz.draw.content(P(2, 108), anchor: "north-west", text(size: 10.5pt)[(0) #h(0.5em) 选取初始参数 $hat(bold(theta))^((0)) = (hat(bold(theta))_i^((0)))_(1 <= i <= n)$。])
  cetz.draw.content(P(2, 176), anchor: "north-west", text(size: 10.5pt)[(1) #h(0.5em) 对 $t >= 1$ 重复：])
  cetz.draw.content(P(73, 241), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *E 步.* 给定参数 $hat(bold(theta))^((t-1)) = (hat(bold(theta))_i^((t-1)))_(1 <= i <= n)$，估计索赔次数 $bold(K)$ 及相应索赔额 $Z_(i,j)$：])
  cetz.draw.content(P(650, 408), anchor: "north", text(size: 12.5pt)[$ hat(bold(K))_i^((t)) = (F(tau; hat(bold(theta))_i^((t-1)), v_i \/ phi)) / (1 - F(tau; hat(bold(theta))_i^((t-1)), v_i \/ phi)), $])
  cetz.draw.content(P(1378, 408), anchor: "north-east", text(size: 11pt)[(6.52)])
  cetz.draw.content(P(650, 570), anchor: "north", text(size: 12.5pt)[$ hat(bold(Z))_(i,1)^((t)) = integral z f_((-oo, tau])(z; hat(bold(theta))_i^((t-1)), v_i \/ phi) dif nu(z). $])
  cetz.draw.content(P(1378, 570), anchor: "north-east", text(size: 11pt)[(6.53)])
  cetz.draw.content(P(121, 706), anchor: "north-west", text(size: 10.5pt)[由此得到 $1 <= i <= n$ 的估计权重与观测值])
  cetz.draw.content(P(690, 900), anchor: "north", text(size: 12.5pt)[$ v_i^((t)) = v_i (1 + hat(bold(K))_i^((t))) quad "且" quad hat(bold(Y))_i^((t)) = (Y_i + hat(bold(K))_i^((t)) hat(bold(Z))_(i,1)^((t))) / (1 + hat(bold(K))_i^((t))) . $])
  cetz.draw.content(P(73, 1154), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *M 步.* 基于观测 $hat(bold(Y))^((t)) = (hat(bold(Y))_i^((t)))_(1 <= i <= n)^top$ 与权重 $hat(bold(v))^((t)) = (hat(bold(v))_i^((t)))_(1 <= i <= n)^top$， \
    计算最大似然估计 $hat(bold(theta))^((t)) = (hat(bold(theta))_i^((t)))_(1 <= i <= n)$，即求解])
  cetz.draw.content(P(750, 1404), anchor: "north", text(size: 12.5pt)[$ hat(bold(theta))^((t)) = limits(op("arg max"))_theta ell_(hat(bold(Y))^((t)))(theta; hat(bold(v))^((t)) \/ phi) = limits(op("arg max"))_theta sum_(i=1)^n log f (hat(bold(Y))_i^((t)); theta_i, hat(bold(v))_i^((t)) \/ phi) . $])
})
