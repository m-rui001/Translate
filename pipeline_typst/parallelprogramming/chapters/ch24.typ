#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(24, "OpenMP 任务", "OpenMP tasks")

任务是 OpenMP 在幕后使用的机制：如果把某件事指定为任务，OpenMP 会创建一个“工作块”——一段代码加上它发生时的数据环境。该块被留到以后某个时刻执行。因此基于任务的代码通常像这样：

```c
#pragma omp parallel
{
  // generate a bunch of tasks
  #pragma omp taskwait
  // the result from the tasks is now available
}
```

例如，并行循环总是隐式地转换为类似：

顺序循环：

```c
for (int i=0; i<N; i++)
  f(i);
```

并行循环：

```c
for (int ib=0; ib<nblocks; ib++) {
  int first=... last=... ;
  #pragma omp task
  for (int i=first; i<last; i++)
    f(i)
}
#pragma omp taskwait
// the results from the loop are available
```

== 任务生成

如果坚持用任务实现并行循环的例子，下一个问题就是：究竟谁生成任务？下面代码有严重问题：

```c
// WRONG. DO NOT WRITE THIS
#pragma omp parallel
for (int ib=0; ib<nblocks; ib++) {
  int first=... last=... ;
  #pragma omp task
  for (int i=first; i<last; i++)
    f(i)
}
```

因为并行区域创建线程组，组中每个线程都执行生成任务的代码。相反，使用以下惯用法：

```c
#pragma omp parallel
#pragma omp single
for (int ib=0; ib<nblocks; ib++) {
  // setup stuff
  #pragma omp task
  // task stuff
}
```

+ 并行区域创建线程组；
+ 随后单个线程创建任务，把它们加入属于该组的队列；
+ 该组中的所有线程（可能包括生成任务的线程）执行任务。

顺便说，实际任务队列对程序员不可见。另一个不受程序员控制的方面是任务执行的精确时机：这由任务调度器决定，它对程序员不可见地运行。

任务机制允许做循环和 section 构造难以或不可能做到的事。例如，遍历链表的 while 循环可以用任务实现：

- `p = head_of_list();`：一个线程遍历链表；
- `while (!end_of_list(p)) {`；
- `#pragma omp task`：创建一个任务；
- `process(p);`：每个元素一个任务；
- `p = next_element(p);`：生成线程继续而不等待；
- `}`：在生成更多任务的同时执行任务。

以前难以并行化的另一个概念是 while 循环。它不满足 OpenMP 并行循环对循环边界需要在执行前已知的要求。

#exercise-box("24.1", [
用任务找一个大数的最小因子（用 $2999 dot 3001$ 作为测试用例）：为每个候选因子生成一个任务。
- 把因子查找块变成任务。
- 多次运行程序：
```c
for i in $( seq 1 1000 ) ; do
    ./taskfactor
done | grep -v 2999
```
它找到错误因子吗？为什么？尝试修复。
- 一旦找到因子，应停止生成任务。让本不该生成的任务（即测试比已找到因子更大的候选）打印消息。
])

== 任务数据

任务中的数据处理有些微妙。基本问题是任务在一个时刻创建，在稍后某时刻执行。因此如果访问共享数据，任务看到的是创建时的值还是执行时的值？实际上两种都有可能取决于应用，所以需要讨论何时适用哪种规则的规则。

第一条规则是共享数据在任务中共享，但私有数据变成 `firstprivate`。为看清区别，考虑两个代码片段。

```c
int count = 100;
#pragma omp parallel
#pragma omp single
{
  while (count>0) {
    #pragma omp task
    {
      int countcopy = count;
      if (count==50) {
        sleep(1);
        printf("%d,%d\n",
            count,countcopy);
      } // end if
    }   // end task
    count--;
  }     // end while
}       // end single
```
```c
#pragma omp parallel
#pragma omp single
{
  int count = 100;
  while (count>0) {
    #pragma omp task
    {
      int countcopy = count;
      if (count==50) {
        sleep(1);
        printf("%d,%d\n",
            count,countcopy);
      } // end if
    }   // end task
    count--;
  }     // end while
}       // end single
```

第一个例子中，变量 `count` 在并行区域外声明，因此是共享的。执行打印语句时所有任务已生成，所以 `count` 将为零。因此输出可能是 `0,50`。

第二个例子中，`count` 变量对创建任务的线程私有，因此在任务中为 `firstprivate`，保留任务创建时的当前值。

== 任务同步

尽管上面片段看起来像线性语句集，但无法说 `task` 指令后的代码何时执行。这意味着下面代码不正确：

```c
x = f();
#pragma omp task
{ y = g(x); }
z = h(y);
```

解释：执行计算 `z` 的语句时，计算 `y` 的任务只是被调度，不一定已经执行。

=== 延迟与非延迟任务

任务通常*延迟*：意味着在未来某个未确定时刻执行。任务也可以非延迟，即同步执行，创建线程不越过它直到它完全执行。

非延迟任务的主要例子：带 `if` 子句：

```c
#pragma omp task if (level>5)
  {
    ...
  }
```

注意即使任务体像被内联一样执行，仍创建任务，并有其全部数据空间含义。

=== 等待未延迟任务

要保证延迟任务完成，首先可以使用 `taskwait` 指令。下面创建两个可并行执行的任务，然后等待结果：

```c
#pragma omp task
  x = f()
#pragma omp task
  y = g(x)
```

`task` pragma 后跟结构化块。每次遇到结构化块就生成新任务。另一方面 `taskwait` 是独立指令；其后的代码只是代码，不是属于该指令的结构化块。

可以用几种方式指示任务依赖：

+ 用 `taskwait` 指令显式指示 fork 任务的 join。等待指令后的指令因此依赖生成的任务。
+ `taskgroup` 指令见第24.3.3节。
+ `taskloop` 指令见第24.3.4节。
+ 每个 OpenMP 任务可有 `depend` 子句，指示任务的数据依赖；见第24.4节。通过指示任务产生或吸收什么数据，调度器可以为你构建依赖图。

=== 任务组

`taskgroup` 指令后跟结构化块，确保块中创建的所有任务完成，即使递归创建。

任务组有点类似块后的 `taskwait` 指令。大区别是 `taskwait` 不等待递归生成的任务，而 `taskgroup` 会。

=== 任务循环

`taskloop` 指令置于 for/do 循环前，就像 `for` pragma。区别是现在每次迭代变成一个任务，而不是像 `for` 那样成组的迭代。循环末尾是同步点：循环后的语句只有在循环所有任务完成后才执行。

还有一个 `master taskloop` 指令，它是只含 `taskloop` 的 `master` 的简写。

== 任务依赖

可以通过 `depend` 子句给任务施加部分顺序。例如在

```c
#pragma omp task depend(out:x)
  x = f()
#pragma omp task depend(in:x)
  y = g(x)
```

中，第二个任务可能在第一个之前执行，导致错误结果。可通过指定修复：

```c
#pragma omp task depend(in:array[0:5]) depend(out:barray[6:])
```

- 这些依赖只在兄弟任务之间成立。
- 依赖可基于标量或数组段：
```c
for i in [1:N]:
    x[0,i] = some_function_of(i)
    x[i,0] = some_function_of(i)

for i in [1:N]:
    for j in [1:N]:
        x[i,j] = x[i-1,j]+x[i,j-1]
```
- 各任务的依赖数据项要么相同要么不相交。特别地，不允许对不同数组段有依赖，尽管编译器可能不总能发现。

#exercise-box("24.2", [
考虑下面代码：
```c
for ( int ifile=0; ifile<nfiles; ifile++ ) {
  inputs[ifile] = read_input(ifile);
  outputs[ifile] = transform( inputs,ifile );
  write_output( ifile,outputs[ifile] );
}
```
- 注意第二个循环嵌套不适合 OpenMP 循环并行。
- 能想到用 OpenMP 循环并行实现的方法吗？提示：需要重写代码，以不同顺序做相同操作。
- 用带依赖的任务不做任何重写地并行化：唯一变化是添加 OpenMP 指令。
])

#exercise-box("24.3", [
假设输入文件 `input0,input1,...`，每个包含一个整数。下面代码读这些整数，把它们转换成另一个整数，然后把结果写到 `output0,output1,...`：
```c
int transform( int *inputs,int ifile ) {
  int output = 0;
  for (int iifile=0; iifile<=ifile; iifile++ )
    output += inputs[iifile];
  return output;
}
```
其中 `transform` 函数定义为：
```c
... omp task depend(OUT:x)
  foo(x)
... omp task depend( IN:x)
  foo(x)
```
对循环体三行各用一个任务。用依赖确保正确同步。
])

任务依赖用于指示一个数据项的两次使用如何关联。由于每次使用可以是读或写，有四种依赖：

- *RaW（写后读）*：第二个任务读第一个任务写的项。第二个任务必须在第一个之后执行：
```c
... omp task depend( IN:x)
  foo(x)
... omp task depend(OUT:x)
  foo(x)
```
- *WaR（读后写）*：第一个任务读一个项，第二个任务覆盖它。第二个任务必须在第二个执行以防覆盖初始值：
```c
... omp task depend(OUT:x)
  foo(x)
... omp task depend(OUT:x)
  foo(x)
```
- *WaW（写后写）*：两个任务设置同一变量。由于变量可能被中间任务使用，两次写必须按此顺序执行：
```c
... omp task depend(IN:x)
  foo(x)
... omp task depend(IN:x)
  foo(x)
```
- *RaR（读后读）*：两个任务读变量。由于两个任务都没有 `out` 声明，它们可以任意顺序运行。
```c
#pragma omp task
{ f1(); }
#pragma omp task shared(x) depend(out:x)
{ x = f2(); }
#pragma omp taskwait depend(in:x)
```

除了任务，`taskwait` 也可以有 `depend` 子句。这可用于只等待某些任务。例如：

```c
#pragma omp taskgroup task_reduction(+:sum)
```

`taskwait` 只等待第二个任务。

== 任务归约

`reduction` 子句只适用于普通并行循环，不适用于任务组循环。要对任务中的计算归约，需要 `task_reduction` 子句（OpenMP 5.0 特性）：

```c
#pragma omp task in_reduction(+:sum)
```

任务组可包含对归约有贡献的任务和没有的任务。前者需要 `in_reduction` 子句：

```c
// taskreduct.c
#pragma omp parallel
#pragma omp single
  {
  #pragma omp taskgroup task_reduction(+:sum)
  for (int itask=1; itask<=bound; itask++) {
    #pragma omp task in_reduction(+:sum)
    sum += itask;
    }
  }
```

例如，这里用任务计算 $sum_(i=1)^(100) i$：

```c
while (!omp_test_lock(lock))
#pragma omp taskyield
  ;
```

== 更多

=== 调度点

通常任务保持绑定到首次执行它的线程。然而在任务调度点，线程可以切换到同一线程组创建的另一个任务。

- 显式任务创建后有调度点。这意味着在上述例子中，创建任务的线程也可以参与执行它们。
- 在 `taskwait` 和 `taskyield` 处有调度点。

另一方面，在任务 pragma 上用 `untied` 子句创建的任务从不绑定到一个线程。这意味着在调度点挂起后，任何线程都可以恢复执行该任务。如果这样做，注意线程 ID 的值不再固定。锁也会成为问题。

例子：如果线程在等待锁，有调度点时它可以挂起任务并处理另一个任务。

```c
#pragma omp task if (n>100)
  f(n)
```

=== 性能改进提示

如果任务只涉及少量工作，调度开销可能抵消性能收益。有两种直接执行任务代码的方式：

- `if` 子句仅在测试为真时创建任务：
```c
#pragma omp task final(level<3)
```
注意这仍会创建任务，并有其数据空间含义。
- `if` 子句仍可能导致递归生成的任务。另一方面，`final` 会执行代码，并跳过任何递归创建的任务：
```c
#pragma omp task priority(5)
```

如果希望指示某些任务比其他任务更重要，使用 `priority` 子句：

```c
// taskgroup0.c
for (int i=2; i<N; i++)
  {
    fibo_values[i] = fibo_values[i-1]+fibo_values[i-2];
  }
```

其中优先级是任何小于环境变量 `OMP_MAX_TASK_PRIORITY` 值的非负标量。默认值为零，意味着 priority 子句实际上被忽略。

=== 取消任务

（OpenMP 4.0 中）可以取消任务。当任务用于执行搜索时有用：首先找到结果的任务可以取消任何未完成的搜索任务。详见第18.3节。

#exercise-box("24.4", [
修改素数查找例子以使用 `cancel`。
])

== 示例

=== 递归矩阵乘法

大矩阵可以用分块公式递归相乘：

$mat(C_11, C_12; C_21, C_22) = mat(A_11, A_12; A_21, A_22) mat(B_11, B_12; B_21, B_22)$

其中 $C_11 = A_11 dot B_11 + A_12 dot B_21$ 等。可以通过创建四个任务实现，每个任务又可以创建另外四个。

#notebox("C++", [用 mdspan 表示子矩阵], [
数据结构使用 `mdspan`。
])

=== Fibonacci

作为任务使用的例子，考虑计算 Fibonacci 值数组：

```c
// taskgroup0.c
for (int i=2; i<N; i++)
  {
    fibo_values[i] = fibo_values[i-1]+fibo_values[i-2];
  }
```

如果只是把每次计算变成任务，结果不可预测（确认这一点！），因为任务可按任意顺序执行。为解决，给任务加依赖：

```c
// taskgroup2.c
  for (int i=2; i<N; i++)
#pragma omp task \
depend(out:fibo_values[i]) \
depend(in:fibo_values[i-1],fibo_values[i-2])
    {
      fibo_values[i] = fibo_values[i-1]+fibo_values[i-2];
    }
```

=== 二项式系数

#exercise-box("24.5", [
二项式系数数组可以如下计算：
```c
// binomial1.c
for (int row=1; row<=n; row++)
  for (int col=1; col<=row; col++)
    if (row==1 || col==1 || col==row)
	array[row][col] = 1;
    else
	array[row][col] = array[row-1][col-1] + array[row-1][col];
```
把单个任务组包围双重循环，并用 `depend` 子句使执行满足正确依赖。
])
