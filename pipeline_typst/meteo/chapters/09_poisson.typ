#import "../template.typ": *

#let eqn(num, body) = block(width: 100%, above: 0.4em, below: 0.4em)[
  #grid(columns: (1fr, 2.9em), align(center + horizon, body), align(right + horizon, text(size: 9.5pt, fill: luma(60))[#("(" + num + ")")]))
]

#[
#set par(spacing: 0.1em)

= 第 9 章　泊松方程与拉普拉斯方程

考虑二维椭圆型泊松方程：

#eqn("9.1")[$ nabla^2 u = ((partial^2)/(partial x^2) + (partial^2)/(partial y^2)) u = f(x, y). $]

若 $f(x, y) = 0$，则称为拉普拉斯方程。如图 9.1 所示，式（9.1）可以在网格上离散为

#eqn("9.2")[$ (u_(i-1,j) - 2 u_(i,j) + u_(i+1,j))/((Delta x)^2) + (u_(i,j-1) - 2 u_(i,j) + u_(i,j+1))/((Delta y)^2) = f_(i,j), $]

它也可写为

#eqn("9.3")[$ u_(i,j) = ((Delta y)^2 (u_(i-1,j) + u_(i+1,j)) + (Delta x)^2 (u_(i,j-1) + u_(i,j+1)) - (Delta x Delta y)^2 f_(i,j))/(2[(Delta x)^2 + (Delta y)^2]). $]

若考虑 $Delta x = Delta y$ 的正方形网格，式（9.3）简化为

#eqn("9.4")[$ u_(i,j) = 1/4 [u_(i-1,j) + u_(i+1,j) + u_(i,j-1) + u_(i,j+1) - (Delta x)^2 f_(i,j)]. $]

当区域的边界值已知时，可以通过迭代求解这个有限差分方程。

在迭代方法中，我们需要迭代层 $u_(i,j)^m$（初始 $m = 0$）上的初值，目的是计算 $u_(i,j)^(m+1)$。重复该过程，直到相邻两次迭代结果之差在每个格点都减小到规定值以下。

#figimg("9.1", [泊松方程与拉普拉斯方程的网格。四个边界（蓝色点）需要给定边界值。绿色点说明计算红色点需要哪些点。解从橙色箭头处开始迭代计算得到。], "figures/fig9.1.svg", width: 54%)

== 9.1 雅可比迭代

使用上一迭代层的值，得到

#eqn("9.5")[$ u_(i,j)^(m+1) = 1/4 [u_(i-1,j)^m + u_(i+1,j)^m + u_(i,j-1)^m + u_(i,j+1)^m - (Delta x)^2 f_(i,j)]. $]

该方法可行，但效率较低，不用于求解实际问题。

这一迭代计算的一段 Fortran 代码大致如下：

```fortran
u=0.        ! 将场初始化为零
f=0.        ! 将函数 f 设为某个值
omega=1.5   ! 松弛因子
! 将边界条件设为某个值
u(1,:,:)=10. ; u(IX,:,:)=10.
u(:,1,:)=10. ; u(:,JY,:)=10.
do m=1,500  ! 迭代次数
  do j=2,JY-1
    do i=2,IX-1
      ! 雅可比迭代
      u(i,j,m+1)=0.25*(u(i-1,j,m)+u(i+1,j,m) &
                    +u(i,j-1,m)+u(i,j+1,m)-dx**2*f(i,j))
      ! 高斯-赛德尔迭代
      u(i,j,m+1)=0.25*(u(i-1,j,m+1)+u(i+1,j,m) &
                    +u(i,j-1,m+1)+u(i,j+1,m)-dx**2*f(i,j))
      ! 逐次超松弛（SOR）
      u(i,j,m+1)=(1.-omega)*u(i,j,m)+ &
                 omega*0.25*(u(i-1,j,m+1)+u(i+1,j,m) + &
                 u(i,j-1,m+1)+u(i,j+1,m)-dx**2*f(i,j))
      res(m)=res(m)+(u(i,j,m+1)-u(i,j,m))**2
    enddo
  enddo
  print *,m,res(m)
enddo
```

== 9.2 高斯–赛德尔迭代

如果在迭代公式中使用新算出的值，迭代方法的效率会明显提高：计算节点 $(i, j)$ 的 $u$ 时，节点 $(i - 1, j)$ 和 $(i, j - 1)$ 的第 $m + 1$ 层值已经可用。于是高斯–赛德尔公式为

#eqn("9.6")[$ u_(i,j)^(m+1) = 1/4 [u_(i-1,j)^(m+1) + u_(i+1,j)^m + u_(i,j-1)^(m+1) + u_(i,j+1)^m - (Delta x)^2 f_(i,j)]. $]

纳入两个新算出的值使高斯–赛德尔迭代比雅可比迭代更高效。注意上面雅可比方法的 Fortran 代码可以很容易地“升级”为高斯–赛德尔方法，只需删去迭代指标 $m$。

== 9.3 逐次超松弛（SOR）

利用逐次超松弛（SOR）方法提高收敛速度，可以进一步改进高斯–赛德尔迭代法。相邻两次高斯–赛德尔迭代之间的变化量记为残差 $c$，定义为

#eqn("9.7")[$ c = u_(i,j)^(m+1) - u_(i,j)^m. $]

在 SOR 方法中，高斯–赛德尔残差乘以松弛因子 $omega$，得到新的迭代值：

#eqn("9.8")[$ u_(i,j)^(m+1) = u_(i,j)^m + omega c = u_(i,j)^m + omega (hat(u)_(i,j)^(m+1) - u_(i,j)^m) = (1 - omega) u_(i,j)^m + omega hat(u)_(i,j)^(m+1), $]

其中 $hat(u)_(i,j)^(m+1)$ 表示使用式（9.6）由高斯–赛德尔方法得到的新迭代值。容易看出，若 $omega = 1$，SOR 就退化为高斯–赛德尔迭代法。

把式（9.6）的高斯–赛德尔迭代代入式（9.8），得到 SOR 方法所用的方程：

#eqn("9.9")[$ u_(i,j)^(m+1) = (1 - omega) u_(i,j)^m + omega/4 [u_(i-1,j)^(m+1) + u_(i+1,j)^m + u_(i,j-1)^(m+1) + u_(i,j+1)^m - (Delta x)^2 f_(i,j)]. $]

#figimg("9.2", [用所给 Fortran 代码求解拉普拉斯方程的数值解。迭代 500 次：左上为雅可比方法，右上为高斯–赛德尔方法，左下为 $omega = 1.5$ 的 SOR 方法，右下为 $omega = 2$ 的 SOR 方法。注意最后一种情形因松弛因子过大而不收敛。最终解应收敛到 10，因为所有边界条件均为 10 且 $f = 0$。], "figures/fig9.2.svg", width: 58%)

通常松弛因子 $omega$ 的数值可通过试错获得，最优值一般在 1.5 左右。当 $0 < omega < 1$ 时，称该方法“欠松弛”。根据参数 $omega$ 的取值，当 $omega > 1$ 时我们作外推，当 $0 < omega < 1$ 时在第 $m$ 层旧迭代值与第 $m + 1$ 层高斯–赛德尔值之间插值。如果外推过度，即 $omega$ 取得过大，迭代开始振荡并可能崩溃。上述迭代方法通常称为松弛法，因为允许初始猜测的解慢慢松弛、减小误差，趋向真解。

最后值得一提的是，还可以采用多重网格方法：使用一系列较粗的网格为较细网格提供初始猜测，从而加速迭代过程的收敛。多重网格方法及其应用的全面综述可参见 Hackbusch（1985）。

== 9.4 亥姆霍兹分解

利用上述迭代方法求解泊松方程的一个例子是计算流函数和速度势。亥姆霍兹定理指出，速度场可分解为旋转部分和辐散部分：

#eqn("9.10a")[$ u = u_chi + u_psi, $]
#eqn("9.10b")[$ v = v_chi + v_psi, $]

其中下标 $chi$ 表示有辐散的无旋部分，$psi$ 表示无辐散的旋转部分。流函数定义为

#eqn("9.11")[$ (partial psi)/(partial x) = v_psi, quad (partial psi)/(partial y) = -u_psi. $]

速度势定义为

#eqn("9.12")[$ (partial chi)/(partial x) = u_chi, quad (partial chi)/(partial y) = v_chi. $]

对式（9.10b）关于 $x$ 求导减去式（9.10a）关于 $y$ 求导，可导出流函数 $psi$ 的方程：

#eqn("9.13")[$ (partial v)/(partial x) - (partial u)/(partial y) = (partial v_chi)/(partial x) + (partial v_psi)/(partial x) - (partial u_chi)/(partial y) - (partial u_psi)/(partial y) = (partial^2 psi)/(partial x^2) + (partial^2 chi)/(partial x partial y) + (partial^2 psi)/(partial y^2) - (partial^2 chi)/(partial y partial x) = nabla^2 psi = xi(x, y), $]

其中 $xi$ 是相对涡度。

类似地，对式（9.10a）关于 $x$ 求导加上式（9.10b）关于 $y$ 求导，可得到速度势的方程：

#eqn("9.14")[$ nabla^2 chi = nabla dot arrow(V). $]

这两个泊松方程可以按本章前面所述进行迭代求解。

#exhead[习题]

用 $10 times 10$ 个格点的网格建立拉普拉斯方程的数值模式。内部取 $u = 0$，边界条件取 $u = 1$。检验本章三种不同迭代格式的收敛性。
]
