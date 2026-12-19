#import "template.typ": *
== 语法
<语法>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$c : :=$], [常量值或原语函数。],
    [$v : :=$], [变量。],
    [$f : :=$], [用户定义的过程。],
    [], [],
    [$e : :=$], [#raw("c | v | (let [v e₁] e₂) | (if e₁ e₂ e₃) | (f e₁ ⋯ eₙ)")],
    [], [#raw("| (c e₁ ⋯ eₙ) | (sample e) | (observe e₁ e₂)")],
    [], [一阶概率编程语言（FOPPL）中的],
    [], [表达式。],
    [], [],
    [$E : :=$], [#raw("c | v | (if E₁ E₂ E₃) | (c E₁ ⋯ Eₙ)")],
    [], [（纯确定性的）目标语言中的表达式。],
    [], [],
    [$e : :=$], [#raw("c | v | f | (if e e e) | (e e₁ ⋯ eₙ)")],
    [], [#raw("| (sample e) | (observe e e) | (fn [v₁ ⋯ vₙ] e)")],
    [], [高阶概率编程语言（HOPPL）中的],
    [], [表达式。],
    [], [],
    [$q : :=$], [#raw("e | (defn f [v₁ ⋯ vₙ] e) q")],
    [], [FOPPL 或 HOPPL 中的程序。],
  )]
  , kind: table
  )

== 集合、列表、映射与表达式
<集合列表映射与表达式>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$C = { c_1 \, dots.h \, c_n }$], [常量集合],
    [], [（$c_i in C$ 表示其中的元素）。],
    [$C = \( c_1 \, dots.h \, c_n \)$], [常量列表],
    [], [（$C_i$ 索引元素 $c_i$）。],
    [$cal(C) = \[ v_1 mapsto c_1 \, dots.h \, v_n mapsto c_n \]$], [从变量到常量的映射],
    [], [（$cal(C) \( v_i \)$ 索引条目 $c_i$）。],
    [$cal(C)' = cal(C) \[ v_i mapsto c'_i \]$], [映射更新，其中
    $cal(C)' \( v_i \) = c'_i$],
    [], [替换 $cal(C) \( v_i \) = c_i$。],
    [$cal(C) \( v_i \) = c'_i$], [原地更新，其中
    $cal(C) \( v_i \) = c'_i$ 替换 $cal(C) \( v_i \) = c_i$。],
    [$C = upright("dom") \( cal(C) \) = { v_1 \, dots.h \, v_n }$], [映射中的键集合。],
    [], [],
    [$E = #raw("(* v v)")$], [表达式字面量。],
    [$E' = E \[ v := c \] = #raw("(* c c)")$], [将变量 $v$ 替换为常量],
    [], [$c$ 后得到的表达式。],
    [$upright(f r e e - v a r s) \( e \)$], [表达式中的自由变量。],
  )]
  , kind: table
  )

== 有向图模型
<有向图模型>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$G = \( V \, A \, cal(P) \, cal(Y) \)$], [有向图模型。],
    [], [],
    [$V = { v_1 \, dots.h \, v_(\| V \|) }$], [图中的变量节点。],
    [$Y = upright("dom") \( cal(Y) \) subset.eq V$], [观测变量节点。],
    [$X = V without Y subset.eq V$], [未观测变量节点。],
    [$y in Y$], [一个观测变量节点。],
    [$x in X$], [一个未观测变量节点。],
    [], [],
    [$A = { \( u_1 \, v_1 \) \, dots.h \, \( u_(\| A \|) \, v_(\| A \|) \) }$], [父节点
    $u_i in V$ 与子节点 $v_i in V$ 之间的有向边 $\( u_i \, v_i \)$。],
    [$cal(P) = \[ v_1 mapsto E_1 \, dots.h \, v_(\| V \|) mapsto E_(\| V \|) \]$], [每个变量
    $v_i$ 的概率质量或密度，表示为目标语言表达式
    $cal(P) \( v_i \) = E_i$],
    [$cal(Y) = \[ y_1 mapsto c_1 \, dots.h \, y_(\| Y \|) mapsto c_(\| Y \|) \]$], [观测值
    $cal(Y) \( y_i \) = c_i$。],
    [], [],
    [$upright(p a) \( v \) = { u : \( u \, v \) in A }$], [变量 $v$
    的父节点集合。],
  )]
  , kind: table
  )

== 因子图
<因子图>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$G = \( V \, F \, A \, Psi \)$], [因子图。],
    [], [],
    [$V = { v_1 \, dots.h \, v_(\| V \|) }$], [图中的变量节点。],
    [$F = { f_1 \, dots.h \, f_(\| F \|) }$], [图中的因子节点。],
    [$A = { \( v_1 \, f_1 \) \, dots.h \, \( v_(\| A \|) \, f_(\| A \|) \) }$], [变量
    $v_i$ 与因子 $f_i$ 之间的无向边。],
    [$Psi = \[ f_1 mapsto E_1 \, dots.h \, f_(\| F \|) mapsto E_(\| F \|) \]$], [因子
    $f_i$ 的势，表示为目标语言表达式 $E_i$。],
  )]
  , kind: table
  )

== 概率密度
<概率密度>
#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$p \( Y \, X \) = p \( V \)$], [所有变量上的联合密度。],
    [$p \( X \)$], [未观测变量上的先验密度。],
    [$p \( Y divides X \)$], [给定未观测变量 $X$ 时观测变量 $Y$
    的似然。],
    [$p \( X divides Y \)$], [给定观测变量 $Y$ 时未观测变量 $X$
    的后验密度。],
  )]
  , kind: table
  )

#figure(
  align(center)[#table(
    columns: 2,
    align: (left,left,),
    [$cal(X) = \[ x_1 mapsto c_1 \, dots.h \, x_n mapsto c_n \]$], [与实例化变量集合
    $X = upright("dom") \( cal(X) \)$ 相关联的取值迹，其中
    $cal(X) \( x_i \) = c_i$。],
    [$p \( X #h(-1em) = #h(-1em) cal(X) \) = p \( x_1 #h(-1em) = #h(-1em) c_1 \, dots.h \, x_n #h(-1em) = #h(-1em) c_n \)$], [在迹
    $cal(X)$ 处计算的概率密度 $p \( X \)$。],
    [], [],
    [$p_0 \( v_0 thin \; thin c_1 \, dots.h \, c_n \)$], [变量 $v_0$
    的概率质量函数或密度函数，其参数为 $c_1 \, dots.h \, c_n$。],
    [$P \( v_0 \) = #raw("(p₀ v₀ c₁ … cₙ)")$], [求值后得到概率质量或密度
    $p_0 \( v_0 \; c_1 \, dots.h \, c_n \)$ 的语言表达式。],
  )]
  , kind: table
  )
