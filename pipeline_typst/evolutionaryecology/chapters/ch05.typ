#import "../template.typ": *
#import "../figures.typ": *

#chead(5, [更多 Maple])

#block(breakable: true)[
#set par(leading: 0.78em, spacing: 0.55em)

本章开始先岔开话题，讨论如何用 Maple 计算导数与积分。本章其余部分则展示如何用 Maple 研究第 4 章引入的方程。

#sec("5.1", [微积分])

Maple 可以求导数：

#maple[
```text
> diff(x^2, x);
2 x
```
]

这里，`diff(f,x)` 是 Maple 表示 $f$ 对 $x$ 的导数的方式。上面的对话是 Maple 在说

$ frac(d x^2, d x) = 2x $

Maple 也可以做积分：

#maple[
```text
> int(x, x);
2
1/2 x
```
]

这表示 $x$ 的不定积分等于 $x^2 slash 2$。这个答案并不完整。在微积分中我们学到

$ integral x d x = x^2 slash 2 + C $

其中 $C$ 是任意积分常数。Maple 省略了积分常数。

#exerline("5–1", [使用 Maple 的 `diff` 和 `solve` 命令，求使 $f(x) = x - 2x^2$ 最大的 $x$ 值。别忘了检查二阶条件。])
#exerline("5–2", [对函数 $f(x) = x e^(-x)$ 重复上一题。])

#sec("5.2", [编写 Maple 过程])

第 4 章介绍了递推方程的概念，展示了如何从 $p(0)$ 算出 $p(1)$，再从 $p(1)$ 算出 $p(2)$，依此类推。原则上，可以用这种方法求 $p(1000)$，但那会非常繁琐。

为了把这一过程自动化，我们可以编写一个 Maple 过程。（这些内容已在第 2 章 2.8 节介绍过。）下面是一个实现方程 4.1 的 Maple 过程。

#maple[
```text
unassign('w11', 'w12', 'w22');
p := proc(t)
if t <= 0 then RETURN(p0) end if;
pp := p(t-1);
wbar := pp^2*w11+2*pp*(1-pp)*w12+(1-pp)^2*w22;
(pp^2*w11+pp*(1-pp)*w12) / wbar;
end proc;
p0 := 0.1;
# initial value of p
```
]

把这段代码与 4.1 节的方程 4.1 比较。你应该能认出平均适应度的代码以及递推方程本身的代码。不过你可能会对 `pp := p(t-1);` 这一行感到困惑：在这一行中，过程调用了自身。

原因很简单。当我输入 `p(2)` 调用该过程时，我要的是第 2 代的等位基因频率。然而代码只知道如何从 $p(1)$ 得到 $p(2)$，而 $p(1)$ 还得用某种方式求出来。它通过调用 `p(t-1)` 得到这个值。因此，调用 `p(2)` 会产生对 `p(1)` 的调用，后者又会产生对 `p(0)` 的调用。到这时，过程调用的连锁反应就停止了。（你能看出原因吗？）

这个过程足够长，我不想直接把它输入 Maple，于是用文本编辑器创建了一个名为 `seln1.mpl` 的文本文件。然后我启动 Maple，输入命令 `read 'seln1.mpl'`。作为响应，Maple 打印出的内容与手工输入这些命令时完全一样。接着，我交互式地输入基因型适应度：

#maple[
```text
> w11:=1; w12:=1.2; w22:=0.1;
w11 := 1
w12 := 1.2
w22 := 0.1
```
]

最后，我用这个过程计算了几个 $t$ 值处的 $p(t)$。

#maple[
```text
> p(1);
0.3843648208
> p(10);
0.8176882252
> p(100);
0.8461538431
> p(1000);
bytes used=4001180, alloc=1244956, time=0.06
0.8461538448
```
]

这个输出告诉我第 1、10、100 和 1000 代的 $p$ 值。

这类代码中有一个陷阱。考虑下面这个实现另一个递推方程的过程：

#maple[
```text
p := proc(t) (1.0-u)*p(t-1) + v*(1 - p(t-1)) end proc;
p(0) := 0.1; u := 0.00001; v := 0.000002;
```
]

如果你把它输入 Maple，你会发现 `p(1)` 和 `p(10)` 都能正常计算，但 `p(100)` 惨败。你得到的不再是答案，而是一连串消息，表明 Maple 正在吞噬越来越多的计算机内存。

问题在于该过程调用了两次 `p(t-1)`。当我输入 `p(2)` 时，这两个引用各自产生一次对 `p(1)` 的调用；接着每次对 `p(1)` 的调用又产生两次对 `p(0)` 的调用。最终，我们得到 1 次对 `p(2)` 的调用、2 次对 `p(1)` 的调用和 4 次对 `p(0)` 的调用，总共 7 次。然而当我调用 `p(100)` 时，会产生大约 $10^31$ 次过程调用。难怪这个过程永远算不完！

这个问题在上面选择模型的过程中更为严重，因为其中 `pp` 出现了 7 次。如果这些 `pp` 每一个都是对 `p(t-1)` 的调用，那后果将不堪设想。相反，代码只调用一次 `p(t-1)`，并把结果存入变量 `pp`，然后反复使用它。

不过仍有改进余地。假设我调用 `p(1000)`，这会调用过程 1000 次。（`p(1000)` 调用 `p(999)`，后者调用 `p(998)`，依此类推。）如果接着调用 `p(1001)`，Maple 又得把这项工作全部重做一遍。如果 Maple 能记住这些值并加以复用，而不是一遍又一遍地重新计算，岂不是更好？

下面的改写展示了如何做到这一点。

#maple[
```text
unassign('w11', 'w12', 'w22');
p := proc(t)
option remember;
if t <= 0 then RETURN(p0) end if;
pp := p(t-1);
wbar := pp^2*w11+2*pp*(1-pp)*w12+(1-pp)^2*w22;
(pp^2*w11+pp*(1-pp)*w12) / wbar;
end proc;
p0 := 0.1;
# initial value of p
```
]

命令 `option remember` 告诉 Maple 记住对过程 `p` 的所有调用结果，并在需要时复用。你会发现计算 `p(1000)` 要花一点时间；但完成之后，计算 `p(1001)` 几乎是瞬间的事。

`remember` 选项有一个缺点：一旦 Maple 记住了（比如说）`p(10)` 的值，当你改变 `w11`、`w12`、`w22` 等参数时，它不会忘记那个值。最简单的解决办法是每次想改变参数值时都重新定义函数。如果把函数定义保存在外部文件中（如第 2 章 2.9 节所述），这很容易做到。

#exerline("5–3", [创建一个包含上面所示 Maple 过程的文件，并在以下习题中使用它。（不要使用“remember”选项，这样就不必在每次改变参数值后重启 Maple。）设 $p(0) = 0.1$，$w_(11) = 1$，$w_(12) = 0.8$，$w_(22) = 0.6$。求 $t = 1、2、3、10、100$ 时的 $p(t)$。])
#exerline("5–4", [重复上一题，但这次取 $w_(12) = 1.2$。])

#sec("5.3", [“for 循环”])

假设你想计算从 2 到 10 的所有偶数之和。你可能会写：

#maple[
```text
1  s := 0;
2  s := s+2;
3  s := s+4;
4  s := s+6;
5  s := s+8;
6  s := s+10;
```
]

下面是一个使用 Maple 的 `for` 语句完成同样计算的程序：

#maple[
```text
1  s := 0;
2  for i from 2 by 2 to 10 do
3  s := s + i;
4  end do;
```
]

第 1 行初始化 `s`（给它一个初值）。第 2–4 行构成“for 循环”。运行时，第 3 行将执行五次：变量 `i` 第一次被设为 2，第二次被设为 4，依此类推。结束时，`s` 等于 30，`i` 等于 12。

上面的循环只包含一条语句（第 3 行），这只是为了让事情简单。Maple 可以在 `for` 与 `end do` 之间容纳多行代码。

`for` 语句有许多变体，你可以在 Maple 的在线文档中阅读相关内容。一个在线教程位于 `http://www.mth.uea.ac.uk/~h007/MTH-2G22/mapleprog.pdf`。学习的最简单方式是研究示例，下面是我从 Maple 在线文档中摘录的几个例子。

#maple[
```text
1  # Find the sum of all two-digit odd numbers from 11 to 99.
2
3  > tot := 0:
4  > for i from 11 by 2 while i < 100 do
5  >    tot := tot + i
6  > end do:
7  > tot;
8
9  2475
```
]

#maple[
```text
1  # Add together the contents of a list.
2
3  > tot := 0:
4  > for z in [1, x, y, q^2, 3] do
5  >    tot := tot + z
6  > end do:
7  > tot;
8
9  2
10 4 + x + y + q
```
]

#maple[
```text
1  # Multiply the entries of an expression sequence.
2
3  > tot := 1:
4  > for z in 1, x, y, q^2, 3 do
5  >    tot := tot * z
6  > end do:
7  > tot;
8
9  2
10 3 x y q
```
]

#sec("5.4", [求和与求积])

对于求和与求积，Maple 让事情变得更简单。你可以像这样计算和

$ 1 slash 1 + 1 slash 2 + 1 slash 3 + dots.c + 1 slash 100 $

即输入 `sum(1.0/i, i=1..100)`。从 1 到 10 的整数之积为：

#maple[
```text
1  > product(i, i=1..10);
2  3628800
```
]

即使上下限是变量，这些表达式也能工作。例如：

#maple[
```text
1  > sum(k,k=0..n-1);
2
3  2
4  1/2 n
- 1/2 n
```
]

#exerline("5–5", [分别用 (a) `for` 循环和 (b) `product` 语句计算 $1 slash i^2$ 从 $i = 1$ 到 $i = 10$ 的乘积。])
#exerline("5–6", [要计算方差和协方差，第一步是计算均值、平方均值以及交叉乘积的均值。换句话说，给定如下数据：])

#tab("", [（习题 5–6 的数据）], {
  set text(size: 9.6pt)
  grid(columns: (1fr, 1fr), column-gutter: 2em, row-gutter: 0.3em,
    align: center,
    stroke: (x, y) => if y == 0 { (bottom: 0.5pt) } else { none },
    [*X*], [*Y*],
    [3], [6],
    [2], [8],
    [12], [4],
    [12], [8],
  )
})

#exerline("", [我们需要计算 $sum X slash N$、$sum Y slash N$、$sum X^2 slash N$、$sum Y^2 slash N$ 以及 $sum X Y slash N$，其中 $N$ 是观测数。请在 Maple 中用单个 `for` 循环完成。])
]
