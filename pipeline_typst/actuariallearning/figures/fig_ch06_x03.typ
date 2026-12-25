// EM algorithm for mixture distributions
// 原图 1384×1310，按原图像素坐标排版(画布宽 16.7cm,左上原点)；LaTeX 算法框风格。
#import "@preview/cetz:0.5.3"
#set page(width: 16.7cm, height: 15.81cm, margin: 0pt, fill: white)

#cetz.canvas(length: 1cm, {
  let s = 16.7 / 1384
  let P(x, y) = (x * s, (1310 - y) * s)
  let hrule(x0, x1, y) = cetz.draw.line(P(x0, y), P(x1, y), stroke: 0.7pt)
  // 顶部通栏线、标题下分隔线、底部通栏线
  hrule(0, 1381, 1.5)
  hrule(0, 1340, 82.5)
  hrule(0, 1381, 1302.5)
  // 标题
  cetz.draw.content(P(51, 18), anchor: "north-west", text(size: 11.5pt, [混合分布的 EM 算法]))
  cetz.draw.content(P(2, 108), anchor: "north-west", text(size: 10.5pt)[(0) #h(0.5em) 选取初始参数 $(hat(bold(theta))^((0)), hat(bold(p))^((0))) in Theta times Delta_K$。])
  cetz.draw.content(P(2, 176), anchor: "north-west", text(size: 10.5pt)[(1) #h(0.5em) 对 $t >= 1$ 重复，直至满足停止准则：])
  cetz.draw.content(P(73, 241), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *E 步.* 给定参数 $(hat(bold(theta))^((t-1)), hat(bold(p))^((t-1))) in Theta times Delta_K$，按条件期望估计潜变量 $bold(Z)_i$，$1 <= i <= n$，见 (6.27)：])
  cetz.draw.content(P(650, 410), anchor: "north", text(size: 12.5pt)[$ hat(bold(Z))_i^((t)) = hat(bold(Z)) (hat(bold(theta))^((t-1)), hat(bold(p))^((t-1)) | Y_i) = bb(E)_(hat(bold(theta))^((t-1)), hat(bold(p))^((t-1)))[Z_i | Y_i] in Delta_K . $])
  cetz.draw.content(P(1378, 410), anchor: "north-east", text(size: 11pt)[(6.28)])
  cetz.draw.content(P(73, 533), anchor: "north-west", text(size: 10.5pt)[• #h(0.6em) *M 步.* 基于（完全）观测 $((Y_1, hat(bold(Z))_1^((t))), dots, (Y_n, hat(bold(Z))_n^((t))))$， \
    计算最大似然估计 $(hat(bold(theta))^((t)), hat(bold(p))^((t))) in Theta times Delta_K$，即求解得分方程，见 (6.26)：])
  cetz.draw.content(P(620, 852), anchor: "north", text(size: 12.5pt)[$ nabla_theta (sum_(i=1)^n sum_(k=1)^K hat(bold(Z))_(i,k)^((t)) (Y_i theta_k - kappa_k(theta_k)) / (phi_k \/ v_i)) = 0, $])
  cetz.draw.content(P(1378, 852), anchor: "north-east", text(size: 11pt)[(6.29)])
  cetz.draw.content(P(650, 1008), anchor: "north", text(size: 12.5pt)[$ nabla_(p_-) (sum_(i=1)^n sum_(k=1)^K hat(bold(Z))_(i,k)^((t)) log(p_k)) = 0, $])
  cetz.draw.content(P(1378, 1008), anchor: "north-east", text(size: 11pt)[(6.30)])
  cetz.draw.content(P(122, 1175), anchor: "north-west", text(size: 10.5pt)[其中 $bold(p)_- = (p_1, dots, p_(K-1))^top$，并令 $p_K = 1 - sum_(k=1)^(K-1) p_k in (0, 1)$。])
})
