#import "../template.typ": *

#let stbl(cols, rows) = ttable(cols, rows, cell-size: 7.8pt, col-gutter: 4pt)

// ==================== 部分习题解答 ====================
#heading(level: 1, outlined: true, bookmarked: true)[部分习题解答]

#aside(kind: "注意", color: accent2, [
  看解答之前请先自己尝试习题！
])

#heading(level: 2, outlined: true, bookmarked: true)[2.1 节解答]

#strong[1.] 三张真值表：
#grid(columns: (1fr, 1fr, 1fr), column-gutter: 0.8em,
  stbl(([$p$],[$q$],[$p or q$]), (([0],[0],[0]),([0],[1],[1]),([1],[0],[1]),([1],[1],[1]))),
  stbl(([$p$],[$q$],[$p and q$]), (([0],[0],[0]),([0],[1],[0]),([1],[0],[0]),([1],[1],[1]))),
  stbl(([$p$],[$not p$]), (([0],[1]),([1],[0]))),
)

#strong[2.]
a) $(p -> q)$ 的真值表（以 $p,q$ 为序）为 $1,1,0,1$；$p and (p->q)$ 为 $0,0,0,1$；$(p and (p->q))->q$ 恒为 1，是重言式。

b) 令 $A=p->q$，$B=q->r$，$C=A and B$，$D=p->r$。对 $p,q,r$ 的 8 种取值，$C->D$ 恒为 1，是重言式（三段论）。

c) $p and not p$ 的真值表为 $0,0$，恒假，是矛盾式。

d) $(p or q)->(p and q)$ 对 $(0,1),(1,0)$ 为假，对 $(0,0),(1,1)$ 为真，是偶然式。

e) $p or not p$ 恒真，是重言式。

f) $(p and q)->(p or q)$ 恒真，是重言式。

#strong[3.] 与 $p <-> q$（真值表 $1,0,0,1$）比较：
a) $(p->q) and (q->p)$：$1,0,0,1$，等价。
b) $not p <-> not q$：$1,0,0,1$，等价。
c) $(p->q) and (not p -> not q)$：$1,0,0,1$，等价。
d) $not (p xor q)$：$1,0,0,1$，等价。

#strong[4.] 不等价。$(p->q)->r$ 与 $p->(q->r)$ 在 $p=q=r=0$ 时真值不同：前者与后者分别为 0 和 1；故 $->$ 不结合。

#strong[5.] “你离开”为 $p$，“我离开”为 $q$。二者为 $p or q$ 与 $not p -> q$，逻辑等价。

#strong[6.] a) 并非伽利略被错误指控，且地球是宇宙中心。b) 若地球在运动，则地球不是宇宙中心。c) 地球在运动当且仅当地球不是宇宙中心。d) 若地球在运动则伽利略被错误指控，但若地球是宇宙中心则伽利略未被错误指控。

#strong[7.] a) 逆命题：若圣尼古拉斯给你带玩具，则你听话。逆否命题：若圣尼古拉斯没给你带玩具，则你不听话。
b) 逆命题：若你需要额外邮资，则包裹重量超过一千克。逆否命题：若你不需要额外邮资，则包裹重量不超过一千克。
c) 逆命题：若我不吃西葫芦，则我有选择。逆否命题：若我吃西葫芦，则我没有选择。

#strong[8.] a) 只有红桃 10 满足。b) 4 张 10 与 13 张红桃，红桃 10 重复计一次，共 16 张。c) 不是 10 的牌都满足，此外还有红桃 10，共 16 张；不满足的只有方块 10、黑桃 10、梅花 10 三张。d) 满足的牌数为 37；不满足的是非红桃的 10（3 张）与不是 10 的红桃（12 张），共 15 张，故 $52-15=37$。

#strong[9.] 记 $p arrow.b q = not (p or q)$。用 $arrow.b$ 表示各运算（“$*$”表示可停止改写处）：
$not p equiv (not p and not p) equiv not (p or p) equiv p arrow.b p$；
$p and q equiv not (not p or not q) equiv not p arrow.b not q equiv (p arrow.b p) arrow.b (q arrow.b q)$；
$p or q equiv not not (p or q) equiv not (p arrow.b q) equiv (p arrow.b q) arrow.b (p arrow.b q)$；
$p -> q equiv not p or q equiv (not p arrow.b q) arrow.b (not p arrow.b q) equiv ((p arrow.b p) arrow.b q) arrow.b ((p arrow.b p) arrow.b q)$；
$p <-> q$ 用 $(p->q) and (q->p)$ 及上述替换可得仅含 $arrow.b$ 的表达式。
$p xor q equiv (p and not q) or (not p and q)$，同理可用 $arrow.b$ 表达。

#strong[10.] a) 两个原子的真值表有 4 行，每行结果可为 0 或 1，故有 $2^4=16$ 种不同真值表。
b) 例如以 $p,q$ 为例，$p and not p$ 对应恒 0，$p and q$ 对应 $0001$，$p and not q$ 对应 $0010$，$p$ 对应 $0011$，$not p and q$ 对应 $0100$，$q$ 对应 $0101$，$p xor q$ 对应 $0110$，$p or q$ 对应 $0111$，$not (p or q)$ 对应 $1000$，$p <-> q$ 对应 $1001$，$not q$ 对应 $1010$，$q->p$ 对应 $1011$，$not p$ 对应 $1100$，$p->q$ 对应 $1101$，$not (p and q)$ 对应 $1110$，$p or not p$ 对应恒 1。
c) 任何公式的真值表都等于这 $2^(2^n)$ 种之一，而每种已能用五种运算符（$not,and,or,->,<->$）表达，故所有命题逻辑公式都可用这五种运算符表达。

#heading(level: 2, outlined: true, bookmarked: true)[2.2 节解答]

#strong[4.] 不等价。取 $p=q=0$，$not (p <-> q)$ 为假，而 $(not p) <-> (not q)$ 为真。$(not p) <-> (not q)$ 可化简为 $p <-> q$。

#strong[10.] a) $q -> p$；b) $F$；c) $not p$；d) $not p and q$；e) $T$；f) $q$。

#strong[11.] a) 天气不晴朗，或者不寒冷。b) 我不吃荷兰华夫饼，也不吃苹果派。c) 今天是星期二，但这里不是比利时。d) 你通过了期末考试，但没有通过这门课。

#heading(level: 2, outlined: true, bookmarked: true)[2.4 节解答]

#strong[1.] a) $exists x (P(x))$；b) $forall x (not P(x) or not Q(x))$；c) $exists z (P(z) and not Q(z))$；d) $(exists x (not P(x))) or (exists y (not Q(y)))$；e) $exists x forall y not P(x,y)$；f) $forall x (not R(x) or exists y not S(x,y))$；g) $forall y ((not P(y) and Q(y)) or (P(y) and not Q(y)))$；h) $exists x (P(x) and (forall y not Q(x,y)))$。

#strong[8.] 用谓词 $"Ball"(x)$（$x$ 是球）与 $"Have"(x,y)$（$x$ 必须拥有 $y$），并用常量 you 表示你：
$exists x ("Ball"(x) and forall y (x != y -> not "Ball"(y)) and "Have"("you",x))$。

#strong[13.] 用 $"Person"(x)$、$"Question"(x)$、$"Answer"(x)$、$"Has"(x,y)$。两种解释：
$exists x ("Person"(x) and forall y ("Question"(y) -> (exists z ("Answer"(z) and "Has"(x,z)))))$：同一个人知道所有问题的答案。
$forall x ("Question"(x) -> exists y exists z ("Person"(y) and "Answer"(z) and "Has"(y,z)))$：每个问题都有答案，且有人知道它（不同问题可由不同人知道）。

#heading(level: 2, outlined: true, bookmarked: true)[2.5 节解答]

#strong[1.] 否定后件：$((p->q) and not q) -> not p$ 是重言式（真值表各行为 $1,1,1,1$）。三段论：$((p->q) and (q->r))->(p->r)$ 也是重言式。

#strong[2.] 示例：a) 既然不是白天，就一定是夜晚。b) 我有面包，上面有奶酪，所以我有奶酪三明治。c) 我有奶酪三明治，所以我有奶酪。d) 既然我一直在唱歌，我就总在唱歌或说话。

#strong[3.] 两论证在 $p$ 假、$q$ 真时前提真结论假。示例：下雨则地湿；地湿；所以下雨。又如：在船上则不在陆地上；不在船上；所以我在陆地上。

#strong[4.] a) 无效；反例 $p,q$ 假、$s$ 真。b) 有效。c) 有效。d) 有效。e) 无效；反例 $p,r,s$ 真、$q$ 假。f) 有效。
（b）证明：$p and q$；$q$；$q->(r or s)$；$r or s$；$not r$；$s$。
（c）证明：$p or q$；$not p$；$q$；$q->(r and s)$；$r and s$；$s$。
（d）证明：$not (q or t)$；$not q and not t$；$not t$；$(not p)->t$；$not(not p)$；$p$。
（f）证明：$p$；$p->(t->s)$；$t->s$；$q->t$；$q->s$（三段论）。

#strong[5.] a) 令 $s$ 为“今天是星期天”，$r$ 为“今天下雨”，$n$ 为“今天下雪”：$s->(r or n)$，$s$，$not r$，$therefore n$，有效。b) 令 $h$ 为“披萨上有鲱鱼”，$n$ 为“杰克不吃披萨”，$a$ 为“杰克生气”：$h->n$，$n->a$，$a$，$therefore h$，无效（杰克生气可能有其他原因）。c) 令 $e$ 为“现在 8:00”，$l$ 为“简在图书馆学习”，$h$ 为“简在家工作”：$e->(l or h)$，$e$，$not l$，$therefore h$，有效。

#heading(level: 2, outlined: true, bookmarked: true)[3.2 节解答]

#strong[5.] 断言：$(r | s) and (s | t) -> r | t$。证明：设 $r,s,t$ 为任意整数，$r|s$ 即存在整数 $a$ 使 $s=a r$，$s|t$ 即存在整数 $b$ 使 $t=b s$。于是 $t=b s=b a r=c r$（$c=b a$ 为整数），故 $r|t$。由于 $r,s,t$ 任意，命题对所有整数成立。

#heading(level: 2, outlined: true, bookmarked: true)[3.3 节解答]

#strong[1.] 设所有 $a_i<=10$，则 $a_1+dots+a_10<=100$，与已知和大于 100 矛盾。因此至少一个 $a_i>10$。

#strong[2.] a) 假设存在奇数 $m$ 其平方为偶数。取任意奇数 $m=2k+1$（$k in ZZ$），则 $m^2=4k^2+4k+1=2(2k^2+2k)+1$，是奇数，矛盾。故若 $n^2$ 为偶数，则 $n$ 为偶数。
b) 假设 $sqrt(2)=a/b$，其中 $a,b in ZZ$ 互素。则 $2b^2=a^2$，故 $a^2$ 为偶数，由 a) 知 $a$ 为偶数，设 $a=2k$。则 $2b^2=4k^2$，$b^2=2k^2$，故 $b$ 也为偶数，与 $a,b$ 互素矛盾。因此 $sqrt(2)$ 是无理数。
c) 设 $r=a/b$、$r+x=c/d$ 都是有理数，则 $x=c/d-a/b=(b c-a d)/(b d)$ 是有理数，与 $x$ 无理矛盾。
d) 设 $r=a/b != 0$、$r x=c/d$ 为有理数，则 $x=c/(d r)=b c/(a d)$ 是有理数，矛盾。
e) 若 $x$ 无理，则 $r+x$ 必然无理（反证：若 $r+x$ 有理，则 $x=(r+x)-r$ 为两有理数之差，仍为有理数，矛盾）。

#strong[3.] 若每个鸽巢至多一只鸽子，则鸽子总数至多 $k$，与 $n>k$ 矛盾。故至少一个鸽巢含两只或以上鸽子。

#heading(level: 2, outlined: true, bookmarked: true)[3.7 节解答]

#strong[1.] 对 $n$ 归纳证 $f_n<2^n$（$n>=1$）。基础：$f_1=1<2$，$f_2=1<4$。归纳：设 $f_(k-1)<2^(k-1)$、$f_(k-2)<2^(k-2)$，则 $f_k=f_(k-1)+f_(k-2)<2^(k-1)+2^(k-2)=3/4 dot 2^k<2^k$。归纳完成。

#strong[2.] 对 $n$ 归纳证 $a_n=n 2^(n-1)$。基础 $n=1$：$a_1=1=1 dot 2^0$。归纳：设 $a_(k-1)=(k-1)2^(k-2)$，则 $a_k=2a_(k-1)+2^(k-1)=2(k-1)2^(k-2)+2^(k-1)=(k-1)2^(k-1)+2^(k-1)=k 2^(k-1)$。

#heading(level: 2, outlined: true, bookmarked: true)[4.1 节解答]

#strong[1.] 可能含 2、3、4 或 5 个不同元素：
$a=b=c$ 时 ${a,a,{a},{a,a},{a,a,a}}={a,{a}}$，2 个；
$a=b!=c$ 时 ${a,a,{a},{a,c},{a,c}}={a,{a},{a,c}}$，3 个；
$a!=b,a=c$ 时 ${a,b,{a},{a,a},{a,b,a}}={a,b,{a},{a,b}}$，4 个；
$a,b,c$ 互异时 ${a,b,{a},{a,c},{a,b,c}}$，5 个。

#strong[2.] a) $A union B={a,b,c}$，$A inter B=emptyset$，$A without B={a,b,c}$。
b) $A union B={1,2,3,4,5,6,8,10}$，$A inter B={2,4}$，$A without B={1,3,5}$。
c) $A union B={a,b,c,d}$，$A inter B={a,b}$，$A without B=emptyset$。
d) $A union B={a,b,{a},{a,b}}$，$A inter B={{a,b}}$，$A without B={a,b}$。

#strong[4.] a) ${5,6,7,8,9,10}$；b) $NN$；c) ${11,12,13,dots}$；d) ${1,3,5,dots}$；e) ${6,8,10,dots}$；f) ${0,2,4,6,8,10}$；g) ${0,1,2,3,4,5,6,7,8,9,10,12,14,16,dots}$；h) $emptyset$。

#strong[5.] $P({1,2,3})={emptyset,{1},{2},{3},{1,2},{1,3},{2,3},{1,2,3}}$。

#strong[6.] a) 假：$b$ 不是 $A$ 的元素，只是 ${b}$ 的元素。b) 假：$b in.not A$。c) 真：$a,b in B$。d) 假：${a,b}$ 不是 $B$ 的元素（$a,b$ 是分别的元素）。e) 假：${a,{b}} in.not A$。f) 真：${a,{b}} in B$。

#strong[7.] $P(P(emptyset))=P({emptyset})={emptyset,{emptyset}}$。$P(P({a,b}))=P({emptyset,{a},{b},{a,b}})$ 有 16 个元素，即其所有子集。

#strong[8.] “又小又可爱又乖巧的狗”是三个集合的交；“小狗、可爱的狗、乖巧的狗”是三个集合的并。

#strong[9.] $A union A=A$；$A inter A=A$；$A without A=emptyset$。

#strong[10.] 若 $A subset.eq B$，则 $A union B=B$，$A inter B=A$，$A without B=emptyset$。

#strong[11.] 若 $C subset.eq A inter B$，取任意 $x in C$，则 $x in A$ 且 $x in B$，故 $C subset.eq A$ 且 $C subset.eq B$。反之若 $C subset.eq A$ 且 $C subset.eq B$，则任意 $x in C$ 同时属于 $A,B$，故 $x in A inter B$，即 $C subset.eq A inter B$。

#strong[12.] 取任意 $x in A$，由 $A subset.eq B$ 得 $x in B$，再由 $B subset.eq C$ 得 $x in C$，故 $A subset.eq C$。

#strong[13.] 是。取任意 $a in P(A)$，则 $a subset.eq A$；由 $A subset.eq B$ 及上题得 $a subset.eq B$，故 $a in P(B)$。

#strong[14.] 反证：假设存在 $s>=M$ 使 $P(s)$ 假，取最小这样的 $s$。因 $P(M)$ 真，$s>M$，故 $P(s-1)$ 真；由 $P(s-1)->P(s)$ 得 $P(s)$ 真，矛盾。

#strong[15.] 结构归纳：原子 $V=1,C=0$，$V<=C+1$。否定：$V(not x)=V(x)<=C(x)+1<=C(x)+2=C(not x)+1$。二元：$V(x*y)=V(x)+V(y)<=C(x)+1+C(y)+1=C(x*y)+1$。故对任意公式成立。

#heading(level: 2, outlined: true, bookmarked: true)[4.2 节解答]

#strong[1.] 用集合描述法：$x in A union (B union C) <-> x in A or (x in B or x in C) <-> (x in A or x in B) or x in C <-> x in (A union B) union C$。交类似。

#strong[2.] $x in A -> x in A or x in B <-> x in A union B$，故 $A subset.eq A union B$。$x in A inter B <-> x in A and x in B -> x in A$，故 $A inter B subset.eq A$。

#strong[3.] $A triangle B={x | (x in A) xor (x in B)}={x | (x in A and x in.not B) or (x in.not A and x in B)}=(A without B) union (B without A)$。

#strong[4.] $A triangle B triangle C$ 的文氏图由属于 $A,B,C$ 中奇数个集合的区域组成；画三个相交圆，将只属于 1 个或 3 个集合的区域涂色即可。

#strong[5.] $overline(overline(A))={x in U | x in.not overline(A)}={x in U | not (x in.not A)}={x in U | x in A}=A$。$A union overline(A)={x | x in A or x in.not A}=U$。

#strong[6.] $overline(A inter B)={x | x in.not (A inter B)}={x | not (x in A and x in B)}={x | not (x in A) or not (x in B)}={x | x in.not A or x in.not B}=overline(A) union overline(B)$。

#strong[7.] a) $(p and q) <-> p equiv ((p and q)->p) and (p->(p and q)) equiv (not (p and q) or p) and (not p or (p and q)) equiv (not p or not q or p) and ((not p or p) and (not p or q)) equiv T and (not p or q) equiv p->q$。同理 $(p or q)<->q equiv p->q$。
b) $A subset.eq B -> A inter B=A$：若 $A inter B != A$，则存在 $x in A$ 而不在 $B$，与 $A subset.eq B$ 矛盾。$A inter B=A -> A union B=B$：若 $A union B!=B$，则存在 $x in A$ 不在 $B$，则 $x in.not A inter B$，与 $A inter B=A$ 矛盾。$A union B=B -> A subset.eq B$：若存在 $x in A$ 而不在 $B$，则 $x in A union B$ 但 $x in.not B$，故 $A union B!=B$，矛盾。

#strong[8.] $overline(A)={x in U | x in.not A}={x | x in U and x in.not A}=U without A$。其余按分配律与德摩根律展开即得。

#strong[9.] $A union (A inter B)=(A union A) inter (A union B)=A inter (A union B)=A$（后者因 $A subset.eq A union B$）。

#strong[10.] a) $X union (Y union X)=(X union X) union Y=X union Y$；b) $(X inter Y) inter X=X inter Y$；c) $(X union Y) inter Y=Y$；d) $(X union Y) union (X inter Y)=(X union Y)$。

#strong[11.] a) $overline(A union B union C)=overline(A) inter overline(B) inter overline(C)$；b) $overline(A union (B inter C))=overline(A) inter (overline(B) union overline(C))$；c) $overline(overline(A) union B)=A inter overline(B)$；d) $overline(B inter C)=overline(B) union overline(C)$；e) $overline(A inter B inter C)=overline(A) union overline(B) union overline(C)$；f) $overline(A) inter overline(A union B)=overline(A) inter (overline(A) inter overline(B))=overline(A) inter overline(B)$。

#strong[12.] 归纳：$n=2$ 即德摩根律。设对 $k$ 成立，则
$overline(X_1 inter dots inter X_(k+1))=overline((X_1 inter dots inter X_k) inter X_(k+1))=overline(X_1 inter dots inter X_k) union overline(X_(k+1))=(overline(X_1) union dots union overline(X_k)) union overline(X_(k+1))$。

#strong[13.] 对 $n>=2$，$Q inter (P_1 union dots union P_n)=(Q inter P_1) union dots union (Q inter P_n)$，以及 $Q union (P_1 inter dots inter P_n)=(Q union P_1) inter dots inter (Q union P_n)$。对 $n$ 归纳：基础 $n=2$ 为分配律；归纳步用结合律与分配律展开。

#heading(level: 2, outlined: true, bookmarked: true)[4.4 节解答]

#strong[1.] $A times B={(1,a),(1,b),(1,c),(2,a),(2,b),(2,c),(3,a),(3,b),(3,c),(4,a),(4,b),(4,c)}$；$B times A$ 为其转置，含 $(a,1),dots,(c,4)$。

#strong[2.] $g compose f={(a,c),(b,c),(c,b),(d,d)}$。

#strong[3.] 从 ${a,b,c}$ 到 ${0,1}$ 的 8 个函数，对应 $A$ 的 8 个子集，每个用有序对集合表示。

#strong[4.] a) $f(n)=2n$ 不满射（3 不在像中），但单射。b) $g(n)=n+1$ 满射且单射。c) $h(n)=n^2+n+1$ 不满射（4 不在像中），也不单射（$h(-2)=h(1)=3$）。d) $s(n)=cases(n\/2 & n "偶", (n+1)\/2 & n "奇")$ 满射，但不单射（$s(2)=1=s(1)$）。

#strong[5.] 对任意 $x in A$，$((h compose g) compose f)(x)=h(g(f(x)))=h((g compose f)(x))=(h compose (g compose f))(x)$，故相等。

#strong[6.] a) 反证：设 $g compose f$ 单射而 $f$ 不是，则存在 $a!=b$ 使 $f(a)=f(b)=y$。于是 $(g compose f)(a)=g(y)=(g compose f)(b)$，与 $g compose f$ 单射矛盾。b) 取 $A={1}$、$B={a,b}$、$C={c}$，$f(1)=a$、$g(a)=g(b)=c$：$g compose f$ 单射但 $g$ 不是。

#strong[7.] a) 反证：若 $g$ 不满射，则存在 $c in C$ 使所有 $b in B$ 都有 $g(b)!=c$，于是 $c$ 不在 $g compose f$ 的像中，与 $g compose f$ 满射矛盾。b) 取 $A={a}$、$B={b,c}$、$C={d}$，$f(a)=b$、$g(b)=d$：$g compose f$ 满射但 $f$ 不满射。
