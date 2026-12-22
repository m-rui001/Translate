#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(21, "OpenMP 工作共享", "OpenMP work sharing")

并行区域的声明建立线程组。这提供了并行性可能，但要得到有意义的并行活动还需要更多。OpenMP 使用工作共享构造概念：把可并行的工作分配给线程组的方式。

你已在第19章看到循环并行作为一种分配并行工作的方式。现在讨论其他工作共享构造。

== 工作共享构造

工作共享构造有：

- `for`（C）或 `do`（Fortran）：线程自行划分循环迭代；见第19.1节。
- `sections`：线程在彼此间划分固定数量的节；见第21.2节。
- `single`：该节由单个线程执行；见第21.3节。
- `task`：见相应章节。
- `workshare`：可以并行化 Fortran 数组语法；见第21.4节。

== Sections

并行循环是带编号的独立工作单元的例子。如果有预定数量的独立工作单元，`sections` 更合适。在 `sections` 构造中可以有任何数量的 `section` 构造。它们必须独立，并且可以由当前线程组中任何可用线程执行，包括同一线程完成多个 section。

```c
#pragma omp sections
{
  #pragma omp section
  // one calculation
  #pragma omp section
  // another calculation
}
```

这个构造可用于划分大的独立工作块。假设在下面一行中 `f(x)` 和 `g(x)` 都是大计算：

```c
  y = f(x) + g(x) + h(x)
```

可以写成：

```c
// sections.c
#pragma omp parallel sections
{
  #pragma omp section
  fx = f(1.);
  #pragma omp section
  gx = g(1.);
  #pragma omp section
  hx = h(1.);
}
float s = fx+gx+hx;
```

除了使用两个临时变量，也可以使用临界区；见第23.2.2节。不过最佳方案是在 `parallel sections` 指令上使用 `reduction` 子句。可以写成：

```c
float s=0;
#pragma omp parallel sections reduction(+:s)
{
  #pragma omp section
  s += f(1.);
  #pragma omp section
  s += g(1.);
  #pragma omp section
  s += h(1.);
}
```

== 单线程执行

OpenMP 有两种机制让代码段只由单个线程执行。（注意：这不同于一次只由一个线程执行的临界区。）`single` 指令用于作为控制流一部分的节，因为它有隐式的结尾栅栏。`master` 和 `masked` 指令类似，但把执行分配给主线程，且没有结尾栅栏。

=== Single

`single` pragma 把块的执行限制为单个线程。这可用于打印追踪信息或执行 *I/O* 操作。

```c
#pragma omp parallel
{
  #pragma omp single
  printf("We are starting this section!\n");
  // parallel stuff
}
```

`single` 的另一个用途是在并行区域中执行初始化：

```c
int a;
#pragma omp parallel
{
  #pragma omp single
    a = f(); // some computation
  #pragma omp sections
    // various different computations using a
}
```

最后一个例子中 `single` 指令的意义在于计算只需做一次，因为共享内存。由于它是工作共享构造，后面有一个*隐式栅栏*，保证所有线程的本地内存中都有正确值（见第23.4节）。

#exercise-box("21.1", [
这种方法与在 MPI 中并行化同样计算有什么区别？
])

=== Masked/master

`masked` 和 `master` 指令也强制在单个线程上执行，具体是线程组的主线程。这不是工作共享构造，因此没有隐式栅栏的同步。

#remark-box([
`masked` 指令是 OpenMP 5.1 新增。`master` 指令从 OpenMP 5.2 起弃用。
])

#exercise-box("21.2", [
把上面代码改为：
```c
int a;
#pragma omp parallel
{
  #pragma omp master
    a = f(); // some computation
  #pragma omp sections
    // various different computations using a
}
```
这段代码不再正确。解释原因。
])

`masked` 指令有 `filter` 子句，可用于选择主线程之外的线程：

```c
#pragma omp masked filter(2) // thread #2
```

=== 更多

上面我们把 `single` 指令的动机说成初始化共享变量。也可以用 `single` 初始化私有变量。此时添加 `copyprivate` 子句。如果设置变量需要 I/O，这是好方案。

#exercise-box("21.3", [
给出另外两种初始化私有变量且所有线程得到相同值的方法。能给出三种策略各自更可取的场景吗？
])

== Fortran 数组语法并行化

`parallel do` 指令用于并行化循环，对 C 和 Fortran 都适用。然而 Fortran 在*数组语法*中也有隐式循环。要并行化数组语法，可以使用 `workshare` 指令。

`workshare` 指令只存在于 Fortran。它可用于并行化*数组语法*中的隐式循环，以及 `forall` 循环。

我们比较 $C <- C + A times B$ 的两个版本（所有操作逐元素），在 TACC Frontera 上最多 56 核运行。

基于 Workshare：

```fortran
!! workshare2d.F90
           !$omp parallel workshare
           C = A*B + C
           !$omp end parallel workshare
```

SIMD 化循环：

```fortran
!$omp parallel do simd
do i=1,dim
   do j=1,dim
      C(i,j) = C(i,j) + A(i,j) * B(i,j)
   end do
end do
!$omp end parallel do simd
```

结果为：

```text
SIMD times     :
0.07115 0.04053 0.02498 0.01609 0.01210 0.01247 0.01765 0.02689
Speedup:
 1 1.75549 2.84828 4.422 5.88017 5.70569 4.03116 2.64597

Workshare times:
0.06188 0.03186 0.01625 0.00867 0.00619 0.00379 0.00354 0.00373
Speedup:
 1 1.94225 3.808 7.13725 9.99677 16.3272 17.4802 16.5898
```
