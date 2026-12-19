#import "../template.typ": *

= 约定与常用公式

#counter(math.equation).update(0)

- 指标与度规约定：
  #equnnum[$ eta_(mu nu) = upright("diag") \( + \, - \, - \, - \) thin \, #h(2em) p_mu p^mu = p_0^2 - arrow(p)^2 thin \, $]
  #equnnum[$ epsilon.alt_12 = epsilon.alt_(dot(1) dot(2)) = epsilon.alt^21 = epsilon.alt^(dot(2) dot(1)) = + 1 thin \, quad epsilon.alt_21 = epsilon.alt_(dot(2) dot(1)) = epsilon.alt^12 = epsilon.alt^(dot(1) dot(2)) = - 1 thin \, $]
  #equnnum[$ \( macron(sigma)^mu \)^(dot(alpha) alpha) = \( upright(bold(1)) \, - arrow(sigma) \) thin \, quad \( sigma^mu \)_(alpha dot(alpha)) = epsilon.alt_(alpha beta) thin epsilon.alt_(dot(alpha) dot(beta)) thin \( macron(sigma)^mu \)^(dot(beta) beta) = \( upright(bold(1)) \, arrow(sigma) \) thin \, $]
  #equnnum[$ \( macron(sigma)_mu \)^(dot(alpha) alpha) = \( upright(bold(1)) \, arrow(sigma) \) thin \, quad \( sigma_mu \)_(alpha dot(alpha)) = \( upright(bold(1)) \, - arrow(sigma) \) thin \, $]
  #equnnum[$ sigma_1 = mat(delim: "(", 0, 1; 1, 0; #none) thin \, quad sigma_2 = mat(delim: "(", 0, - upright(i); upright(i), 0; #none) thin \, quad sigma_3 = mat(delim: "(", 1, 0; 0, - 1; #none) thin \, $]
  #equnnum[$ chi^alpha = epsilon.alt^(alpha beta) thin chi_beta thin \, #h(2em) tilde(chi)^(dot(alpha)) = epsilon.alt^(dot(alpha) dot(beta)) thin tilde(chi)_beta thin \, $]
  #equnnum[$ \( chi_alpha \)^(*) = tilde(chi)_(dot(alpha)) thin \, #h(2em) \( chi^alpha thin psi^beta \)^dagger = \( psi^beta \)^dagger thin \( chi^alpha \)^dagger thin . $]

- （反对）称化：
  #equnnum[$ A_(\( mu) thin B_(nu \)) := 1 / 2 thin \( A_mu B_nu + A_nu B_mu \) thin \, #h(2em) A_(\[ mu) thin B_(nu \]) := 1 / 2 thin \( A_mu B_nu - A_nu B_mu \) thin . $]

- 旋量螺旋度关系：
  #equnnum[$ p^(alpha dot(alpha)) = lambda^alpha thin tilde(lambda)^(dot(alpha)) thin \, #h(2em) p_(dot(alpha) alpha) = epsilon.alt_(dot(alpha) dot(beta)) thin epsilon.alt_(alpha beta) thin lambda^beta thin tilde(lambda)^(dot(beta)) thin \, quad lambda_alpha = epsilon.alt_(alpha beta) thin lambda^beta thin \, quad tilde(lambda)_(dot(alpha)) = epsilon.alt_(dot(alpha) dot(beta)) thin tilde(lambda)^(dot(beta)) thin \, $]
  #equnnum[$ u_(+) \( p \) = v_(-) \( p \) = vec(lambda_alpha, 0, ) := \| p chevron.r thin \, quad u_(-) \( p \) = v_(+) \( p \) = vec(0, tilde(lambda)^(dot(alpha)), ) := \| p \] thin \, $]
  #equnnum[$ macron(u)_(+) \( p \) = macron(v)_(-) \( p \) = \( 0 thin thin thin tilde(lambda)_(dot(alpha)) \) := \[ p \| thin \, quad macron(u)_(-) \( p \) = macron(v)_(+) \( p \) = \( lambda^alpha thin thin thin 0 \) := chevron.l p \| thin \, $]
  #equnnum[$ chevron.l lambda_i thin lambda_j chevron.r := lambda_i^alpha thin lambda_(j thin alpha) thin \, #h(2em) \[ tilde(lambda)_i thin tilde(lambda)_j \] := tilde(lambda)_(i thin dot(alpha)) thin tilde(lambda)_j^(dot(alpha)) thin . $]
  利用狄拉克矩阵的手征表示，我们有
  #equnnum[$ cancel(p) = p_mu thin gamma^mu = mat(delim: "(", 0, p_(alpha dot(alpha)); p^(dot(alpha) alpha), 0; #none) thin \, quad quad p_(alpha dot(alpha)) := p_mu thin \( sigma^mu \)_(alpha dot(alpha)) thin \, $]
  #equnnum[$ p^(dot(alpha) alpha) = epsilon.alt^(alpha beta) thin epsilon.alt^(dot(alpha) dot(beta)) thin p_(beta dot(beta)) = p_mu thin \( macron(sigma)^mu \)^(dot(alpha) alpha) thin . $]
  我们 furthermore 注意到
  #equnnum[$ \[ i \| gamma^mu \| j chevron.r = chevron.l j \| gamma^mu \| i \] thin \, quad chevron.l p \| gamma^mu \| p \] = lambda^alpha thin sigma_(alpha dot(alpha))^mu thin tilde(lambda)^(dot(alpha)) = 2 thin p^mu thin \, $]
  #equnnum[$ = 2 thin \[ i k \] thin chevron.l l j chevron.r thin . $]

- 洛伦兹群在旋量表示中的生成元由下式给出
  #equnnum[$ \( sigma^(mu nu) \)_alpha zws^beta = 1 / 4 thin #scale(x: 180%, y: 180%)[\(] \( sigma^mu \)_(alpha dot(alpha)) thin \( macron(sigma)^nu \)^(dot(alpha) beta) - \( sigma^nu \)_(alpha dot(alpha)) thin \( macron(sigma)^mu \)^(dot(alpha) beta) #scale(x: 180%, y: 180%)[\)] thin \, $]
  #equnnum[$ \( macron(sigma)^(mu nu) \)^alpha zws_(dot(beta)) = 1 / 4 thin #scale(x: 180%, y: 180%)[\(] \( macron(sigma)^mu \)^(dot(alpha) alpha) thin \( sigma^nu \)_(alpha dot(beta)) - \( macron(sigma)^nu \)^(dot(alpha) alpha) thin \( sigma^mu \)^(alpha dot(beta)) #scale(x: 180%, y: 180%)[\)] thin . $]

- 复共轭性质：

  #equnnum[$ \( lambda^alpha \)^(*) = tilde(lambda)^(dot(alpha)) thin \, #h(2em) chevron.l i j chevron.r^(*) = \( lambda_i^alpha thin lambda_(j thin alpha) \)^(*) = \( tilde(lambda)_i^(dot(alpha)) thin tilde(lambda)_(j thin dot(alpha)) \)^(*) = - \[ i j \] thin . $]

- 有用的迹恒等式：

  #equnnum[$ upright(T r) \[ cancel(a) thin cancel(b) thin cancel(c) thin cancel(d) \] = 4 thin \[ thin \( a dot.op b \) \( c dot.op d \) - \( a dot.op c \) \( b dot.op d \) + \( a dot.op d \) \( b dot.op c \) thin \] thin \, $]
  #equnnum[$ upright(T r) \[ cancel(a) thin cancel(b) thin \] = 4 thin \( a dot.op b \) thin . $]

- $upright("SU") \( N_c \)$ 生成元在基本表示中的表达式：

  - $upright("SU") \( 2 \)$：$T^a = 1 / sqrt(2) thin sigma^a$，$sigma^a$：泡利矩阵
    $a = 1 \, 2 \, 3$。 \

  - $upright("SU") \( 3 \)$：$T^a = 1 / sqrt(2) thin lambda^a$，$lambda^a$：盖尔曼矩阵
    $a = 1 \, dots.h \, 8$， \
    #equnnum[$ & lambda^a = mat(delim: "(", sigma^a, ; #none, 0; #none) thin \, quad a = 1 \, 2 \, 3 thin \,\ & lambda^4 = mat(delim: "(", 0, , 1; #none, 0, ; 1, , 0; #none) thin \, #h(2em) lambda^5 = mat(delim: "(", 0, , - upright(i); #none, 0, ; upright(i), , 0; #none) thin \, #h(2em) lambda^6 = mat(delim: "(", 0, , ; #none, 0, 1; #none, 1, 0; #none) thin \,\ & lambda^7 = mat(delim: "(", 0, , ; #none, 0, - upright(i); #none, upright(i), 0; #none) thin \, #h(2em) lambda^8 = 1 / sqrt(3) mat(delim: "(", 1, , ; #none, 1, ; #none, , - 2; #none) thin . $]
    上式中未写出的元素均为 $0$。

  - $upright("SU") \( N_c \)$：$T^a$ 可以用 't~Hooft
    扭结矩阵显式构造，见~\[1\]。


#heading(level: 2, numbering: none)[参考文献]

#ref-item(1)[
G.~'t Hooft, "Some Twisted Selfdual Solutions for the Yang-Mills

Equations on a Hypertorus," Commun. Math. Phys. #strong[81] (1981),

267-275 doi:10.1007/BF01208900.
]
