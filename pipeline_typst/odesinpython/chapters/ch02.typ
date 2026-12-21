#import "../style.typ": *
#counter(footnote).update(0)
// ============================================================
//  第 2 章  提高精度
// ============================================================

= 提高精度

如前所述，第 1 章推导的 FE 方法并不是最复杂的 ODE 求解器。虽然对于本书涵盖的大多数应用来说，它已经提供了足够的精度，但仍存在其他方法，可以提供更高的精度和稳定性，从而更适合求解具有挑战性的 ODE 方程组。本章将着重提高精度，因此主要探讨显式方法。具有更优稳定性、更适合求解刚性 ODE 的隐式方法将在第 3 章讨论。

在第 1 章中，我们已经证明 FE 方法是一阶精度方法，即数值解的误差与时间步长 $Delta t$ 的大小成正比。本章将推导更高阶的求解器，其数值误差与 $Delta t$ 的更高次幂成正比。为了说明这些高阶 ODE 求解器的推导过程，让我们重新审视 ODE 方程组的一般形式：

#ceq($
  bold(u)' = bold(f)(t, bold(u)), quad bold(u)(t_0) = bold(u)_0.
$)

我们不再像推导 FE 方法那样，简单地用有限差分近似代替导数，而是采用略有不同的方法。假设已知时刻 $t_n$ 处的解 $bold(u)_n$，对等式两边同时积分即可求出时刻 $t_(n+1)$ 处的解。我们有

#ceq($
  integral_(t_n)^(t_(n+1)) frac(d bold(u), d t) d t = integral_(t_n)^(t_(n+1)) bold(f)(t, bold(u)(t)) d t,
$)

由此得到时刻 $t_(n+1)$ 处的精确解：

#eqn("(2.1)", $ bold(u)(t_(n+1)) = bold(u)(t_n) + integral_(t_n)^(t_(n+1)) bold(f)(t, bold(u)(t)) d t. $)

一般而言，解析计算右端的积分并不可行，因为函数 $bold(f)$ 往往是非线性的，而且函数 $bold(u)(t)$ 是未知的。不过，我们可以用各种数值积分技术来近似这个积分。最简单的近似是令

#ceq($ bold(f)(t, bold(u)(t)) approx bold(f)(t_n, bold(u)_n), quad "for" t_n < t < t_(n+1), $)

也就是说，把被积函数在 $t_n$ 到 $t_n + Delta t$ 的区间上近似为常数。把这个选择代入 (2.1) 式，就得到更新公式：

#ceq($ bold(u)_(n+1) = bold(u)_n + Delta t bold(f)(t_n, bold(u)_n), $)

这正是第 1 章引入的 FE 方法。把函数 $bold(f)(t_n, bold(u)_n)$ 在区间 $t_n < t < t_(n+1)$ 上近似为常数，显然不是最精确的选择；我们将探索更精确的近似，从而得到更高阶的 ODE 求解器。

近似一般非线性函数积分的经典方法是：先用多项式近似该函数，再解析地对这个多项式积分。这一技术构成了数值积分中标准求积规则的基础，也被用于推导精确的 ODE 求解器。构造 $bold(f)(t, bold(u))$ 的多项式近似主要有两种思路，它们分别产生了重要的 ODE 求解器类。第一种思路是用一个多项式来近似 $bold(f)(t, bold(u))$，该多项式在以前的时间点上插值 $bold(f)$，例如在 $bold(f)(t_(n-1), bold(u)_(n-1))$、$bold(f)(t_(n-2), bold(u)_(n-2))$ 等点处插值。这种方法产生了多步法（multistep methods），广泛用于求解 ODE。本书不会讨论多步法，感兴趣的读者可参阅文献 [1, 8]。第二种思路是在区间 $t_n < t < t_(n+1)$ 上计算 $bold(f)(t, bold(u))$ 的若干中间近似值，并利用这些值来定义 $bold(f)$ 的多项式近似。这种方法类似于数值积分中经典求积规则的推导，产生了一类称为 Runge–Kutta 方法的 ODE 求解器。这些方法形式多样，具有不同的精度和稳定性，将是第 2 至第 4 章的主要讨论对象。

== 显式 Runge-Kutta 方法

如前所述，提高 (2.1) 式中近似积分精度的一种直观方法是：在 $t_n <= t^* <= t_(n+1)$ 上计算 $bold(f)(t^*, bold(u)^*)$ 的若干中间近似值，并把这些值的加权和作为积分的近似。这种方法建立在标准数值积分技术之上，产生了一类广泛使用的 ODE 求解器，称为 Runge–Kutta（RK）方法。RK 方法最简单的例子实际上就是前面讨论的 FE 方法；它是一个单阶段、一阶的显式 RK 方法。FE 方法的另一种写法是

#ceq($
  k_1 &= bold(f)(t_n, bold(u)_n), \
  bold(u)_(n+1) &= bold(u)_n + Delta t k_1.
$)

可以看出，这与前面引入的公式完全相同，把公式写成两行而不是一行并没有实质优势。不过，这种替代表述符合 RK 方法的典型表示形式，有助于理解 FE 方法与更高级求解器之间的关系。中间值 $k_1$ 在 ODE 文献中通常称为阶段导数（stage derivative）。

为了把 FE 方法的精度提高到二阶，即让误差与 $Delta t^2$ 成正比，我们可以对 (2.1) 式中的积分采用更精确的近似。一种方案是仍然假设 $bold(f)(t, bold(u)(t))$ 在 $t_n <= t^* <= t_(n+1)$ 上为常数，但在区间中点而不是左端点处近似它。这种方法需要一个额外的阶段：

#eqn("(2.2)", $ k_1 = bold(f)(t_n, bold(u)_n), $)
#eqn("(2.3)", $ k_2 = bold(f)(t_n + frac(Delta t, 2), bold(u)_n + frac(Delta t, 2) k_1), $)
#eqn("(2.4)", $ bold(u)_(n+1) = bold(u)_n + Delta t k_2. $)

这个方法称为显式中点法（explicit midpoint method）或改进欧拉法（modified Euler method）。第一步与 FE 方法相同，但我们不是直接用阶段导数 $k_1$ 把解推进到下一步，而是用它计算一个中间的中点解

#ceq($ bold(u)_(n+1/2) = bold(u)_n + frac(Delta t, 2) k_1. $)

随后用这个解计算相应的阶段导数 $k_2$，它作为 $bold(u)$ 在时刻 $t_n + Delta t \/ 2$ 处导数的近似。最后，我们利用这个中点导数把解推进到 $t_(n+1)$。

另一种二阶方法是 Heun 方法（Heun's method），也称为显式梯形法（explicit trapezoidal method），它可以通过用梯形规则近似方程 (2.1) 中的积分得到：

#eqn("(2.5)", $ k_1 = bold(f)(t_n, bold(u)_n), $)
#eqn("(2.6)", $ k_2 = bold(f)(t_n + Delta t, bold(u)_n + Delta t k_1), $)
#eqn("(2.7)", $ bold(u)_(n+1) = bold(u)_n + frac(Delta t, 2)(k_1 + k_2). $)

这个方法同样计算两个阶段导数 $k_1$ 和 $k_2$。不过要注意，$k_2$ 的公式近似的是 $t_(n+1)$ 处的导数，而不是中点 $t_n + Delta t \/ 2$ 处的导数。然后用 $k_1$ 和 $k_2$ 的平均值把解从 $t_n$ 推进到 $t_(n+1)$。

所有 RK 方法都遵循与上述两个二阶方法相同的模式：先计算一个或多个中间值（即阶段导数），再利用这些阶段导数的组合推进解。增加阶段数可以提高方法的精度。具有 $s$ 个阶段的一般 RK 方法可以写成

#eqn("(2.8)", $ k_i = bold(f)(t_n + c_i Delta t, bold(u)_n + Delta t sum_(j=1)^s a_(i j) k_j), quad "for" i = 1, dots, s, $)
#eqn("(2.9)", $ bold(u)_(n+1) = bold(u)_n + Delta t sum_(i=1)^s b_i k_i. $)

这里 $c_i, b_i, a_(i j)$（$i, j = 1, dots, s$）是该方法特有的系数。每个 RK 方法都可以写成这种形式；一个方法由阶段数 $s$ 和这些系数的取值唯一确定。

如前所述，RK 方法种类繁多，其中的系数通常经过选取，以便在给定阶段数下优化精度。这里不深入讨论方法如何构造，但提及其中的一些基本原理可能是有益的。例如，可以证明，为了保证收敛，系数 $b_i$ 必须满足 $sum_(i=1)^s b_i = 1$。这一条件自然来自把 RK 方法视为作用于 (2.1) 式的数值积分器：当把积分近似为加权和时，权重之和必须等于 1。另一个常见的系数约束是令 $c_i = sum_(j=1)^s a_(i j)$。这一约束并非严格必要，但它可以简化方法的推导，并且与我们关于阶段导数 $k_i$ 是右端 $bold(f)(t, bold(u))$ 在时刻 $t_n + c_i Delta t$ 处近似的理解相一致。在实现新求解器时，很容易在系数取值上引入错误；因此，加入测试来验证系数满足最基本的条件可能会很有用。还可以推导出方法达到给定阶数时系数必须满足的一般阶条件，详见例如 [1, 8]。本章只考虑显式 Runge–Kutta（ERK）方法，这意味着当 $j >= i$ 时 $a_(i j) = 0$。可以证明，具有 $s$ 个阶段的 ERK 方法的阶数 $p$ 满足 $p <= s$；而当 $p >= 5$ 时，有更紧的界 $p <= s - 1$。不过，后一个界是否紧致仍然未知，对于非常高阶的方法，界可能还会更严格。例如，目前所有已知的 $p = 8$ 方法都至少有 11 个阶段，而是否存在具有 9 个或 10 个阶段的八阶方法仍未可知。

在 ODE 文献中，方法系数通常以 Butcher 表（Butcher tableau）的形式给出，它为任意 RK 方法提供了一种简洁的表示。Butcher 表其实就是对所有方法系数的一种汇总说明；对于一般 RK 方法，它写成：

#ceq(btab((
  ([$c_i$], [$a_(1 1) quad dots.h quad a_(1 s)$]),
  ([$dots.v$], [$dots.v quad dots.h quad dots.v$]),
  ([$c_s$], [$a_(s 1) quad dots.h quad a_(s s)$]),
  ([], [$b_1 quad dots.h quad b_s$]),
)))

上面讨论的三种方法——FE、显式中点法和 Heun 方法——的 Butcher 表分别为

#ceq(btab((
  ([$0$], [$0$]),
  ([], [$1$]),
)))

#ceq(btab((
  ([$0$], [$0 quad 0$]),
  ([$"1/2"$], [$"1/2" quad 0$]),
  ([], [$0 quad 1$]),
)))

#ceq(btab((
  ([$0$], [$0 quad 0$]),
  ([$1$], [$1 quad 0$]),
  ([], [$"1/2" quad "1/2"$]),
)))

为了理解 Butcher 表的概念，最好练习把这三种表中的系数代入 (2.8)–(2.9) 式，验证能否分别得到相应方法的正确公式。作为高阶方法的例子，我们可以考虑“原始的”Runge–Kutta 方法，它是一个四阶、四阶段方法，定义为

#ceq(btab((
  ([$0$], [$0 quad 0 quad 0 quad 0$]),
  ([$"1/2"$], [$"1/2" quad 0 quad 0 quad 0$]),
  ([$"1/2"$], [$0 quad "1/2" quad 0 quad 0$]),
  ([$1$], [$0 quad 0 quad 1 quad 0$]),
  ([], [$"1/6" quad "1/3" quad "1/3" quad "1/6"$]),
)))

它给出如下公式：

#eqn("(2.10)", $ k_1 = bold(f)(t_n, bold(u)_n), $)
#eqn("(2.11)", $ k_2 = bold(f)(t_n + frac(Delta t, 2), bold(u)_n + frac(Delta t, 2) k_1), $)
#eqn("(2.12)", $ k_3 = bold(f)(t_n + frac(Delta t, 2), bold(u)_n + frac(Delta t, 2) k_2), $)
#eqn("(2.13)", $ k_4 = bold(f)(t_n + Delta t, bold(u)_n + Delta t k_3), $)
#eqn("(2.14)", $ bold(u)_(n+1) = bold(u)_n + frac(Delta t, 6)(k_1 + 2 k_2 + 2 k_3 + k_4). $)

如前所述，本章讨论的所有方法都是显式方法，即当 $j >= i$ 时 $a_(i j) = 0$。更仔细地考察方程 (2.10)–(2.14) 或一般公式 (2.8)，可以看出这一条件意味着每个阶段导数 $k_i$ 只依赖于先前计算出的阶段导数。因此，所有 $k_i$ 都可以用显式公式依次计算。与之相对，对于隐式 RK 方法，某些满足 $j >= i$ 的 $a_(i j) != 0$。由方程 (2.8) 可见，此时计算 $k_i$ 的公式右端会包含 $k_i$，作为函数 $bold(f)$ 的自变量的一部分。因此，需要求解方程才能得到阶段导数；而由于 $bold(f)$ 通常是非线性的，我们需要用 Newton 法之类的迭代求解器来求解这些方程。这些步骤使得隐式 RK 方法实现起来更复杂，每个时间步的计算开销也更大；但它们比显式方法更稳定，对某些类型的 ODE 表现也更好。我们将在第 3 章介绍隐式 RK 方法。

== Runge-Kutta 方法的类层次结构

现在我们要像前面引入 FE 类那样，把 RK 方法实现为类。考察 `ForwardEuler` 类可以发现，大部分代码是所有 ODE 求解器共有的，并非 FE 方法特有。例如，我们总是需要创建一个数组来存储解，而使用 for 循环的一般求解方法对所有方法都相同。各方法之间唯一的区别在于如何把解从一个时间步推进到下一个时间步。回忆面向对象编程的思想，可以看出类层次结构是实现这样一组 ODE 求解器的合适结构。这种方法可以把公共代码集中到一个超类（基类）中，并利用继承来避免代码重复。超类可以处理 ODE 求解器的大部分管理工作，例如

#bullets(
  [存储解 $u_n$ 和时间点 $t_n$，$k = 0, 1, 2, dots, n$；],
  [存储右端函数 $bold(f)(t, bold(u))$；],
  [存储并应用初始条件；],
  [运行遍历所有时间步的循环。],
)

为了处理这些方面，我们可以引入一个名为 `ODESolver` 的超类，并在子类中实现各方法特有的细节。这正是我们之前把执行单个时间步的代码单独放到 `advance` 方法中的原因：它成为子类中唯一需要实现的方法。超类的实现可以与前面引入的 `ForwardEuler` 类非常相似：

#py[```
import numpy as np

class ODESolver:
    def __init__(self, f):
        # 把用户提供的 f 包装成一个始终将 list/tuple 转为数组的函数
        # （若已是数组则原样返回）
        self.model = f
        self.f = lambda t, u: np.asarray(f(t, u), float)

    def set_initial_condition(self, u0):
        if np.isscalar(u0):
            # 标量 ODE
            self.neq = 1
            u0 = float(u0)
        else:
            # ODE 方程组
            u0 = np.asarray(u0)
            self.neq = u0.size
        self.u0 = u0

    def solve(self, t_span, N):
        """计算 t_span[0] <= t <= t_span[1] 上的解，使用 N 步。"""
        t0, T = t_span
        self.dt = (T - t0) / N
        self.t = np.zeros(N + 1)
        # N 步 ~ N+1 个时间点
        if self.neq == 1:
            self.u = np.zeros(N + 1)
        else:
            self.u = np.zeros((N + 1, self.neq))
        msg = "Please set initial condition before calling solve"
        assert hasattr(self, "u0"), msg
        self.t[0] = t0
        self.u[0] = self.u0
        for n in range(N):
            self.n = n
            self.t[n + 1] = self.t[n] + self.dt
            self.u[n + 1] = self.advance()
        return self.t, self.u

    def advance(self):
        raise NotImplementedError(
            "Advance method is not implemented in the base class")
```]

需要注意的是，`ODESolver` 被设计成一个纯超类，`advance` 方法的实现留给子类完成。为了清楚地传达这个类的抽象性质，我们加入了一个 `advance` 方法，它在被调用时抛出 `NotImplementedError`。如果试图创建 `ODESolver` 的实例并把它当作独立求解器使用，就会在 `self.u[n + 1] = self.advance()` 这一行出错。如果完全省略 `advance` 的定义，也会在同一行出错，但那时抛出的是信息较少的 `AttributeError`。通过抛出 `NotImplementedError`，可以向阅读或使用代码的人明确表明：这种行为是有意为之，具体功能应当由子类实现。值得一提的是，Python 中还有其他方式可以显式表达 `ODESolver` 类的抽象性质，例如使用名为 `abc`（“抽象基类”）的模块。不过，虽然这种方案可能被视为更现代，但为了让代码保持简单紧凑，我们在这里决定不使用它。

有了超类之后，`ForwardEuler` 子类的实现就非常简单了：

#py[```
class ForwardEuler(ODESolver):
    def advance(self):
        u, f, n, t = self.u, self.f, self.n, self.t
        dt = self.dt
        return u[n] + dt * f(t[n], u[n])
```]

类似地，显式中点法和四阶 RK 方法也都可以作为子类，各自实现一个方法：

#py[```
class ExplicitMidpoint(ODESolver):
    def advance(self):
        u, f, n, t = self.u, self.f, self.n, self.t
        dt = self.dt
        dt2 = dt / 2.0
        k1 = f(t[n], u[n])
        k2 = f(t[n] + dt2, u[n] + dt2 * k1)
        return u[n] + dt * k2

class RungeKutta4(ODESolver):
    def advance(self):
        u, f, n, t = self.u, self.f, self.n, self.t
        dt = self.dt
        dt2 = dt / 2.0
        k1 = f(t[n], u[n])
        k2 = f(t[n] + dt2, u[n] + dt2 * k1)
        k3 = f(t[n] + dt2, u[n] + dt2 * k2)
        k4 = f(t[n] + dt, u[n] + dt * k3)
        return u[n] + (dt / 6.0) * (k1 + 2 * k2 + 2 * k3 + k4)
```]

这些类的用法与第 1.3 节引入的 FE 类几乎相同。考虑前面使用过的同一个简单 ODE：$u' = u$，$u(0) = 1$，$t in [0, 3]$，$Delta t = 0.5$，代码如下：

#py[```
import numpy as np
import matplotlib.pyplot as plt
from ODESolver import ForwardEuler, ExplicitMidpoint, RungeKutta4

def f(t, u):
    return u

t_span = (0, 3)
N = 6
fe = ForwardEuler(f)
fe.set_initial_condition(u0=1)
t1, u1 = fe.solve(t_span, N)
plt.plot(t1, u1, label='前向欧拉')
em = ExplicitMidpoint(f)
em.set_initial_condition(u0=1)
t2, u2 = em.solve(t_span, N)
plt.plot(t2, u2, label='显式中点')
rk4 = RungeKutta4(f)
rk4.set_initial_condition(u0=1)
t3, u3 = rk4.solve(t_span, N)
plt.plot(t3, u3, label='四阶 Runge-Kutta')
# 在同一张图中绘制精确解
time_exact = np.linspace(0, 3, 301)
plt.plot(time_exact, np.exp(time_exact), label='精确解')
plt.title('指数增长的 RK 求解器，Δt = 0.5')
plt.xlabel('t')
plt.ylabel('u(t)')
plt.legend()
plt.show()
```]

这段代码用三种不同方法求解同一个简单方程，并在同一个窗口中绘制解，如图 2.1 所示。为了突出各方法在精度上的差异，我们取 $N = 6$，这对应一个非常大的时间步长（$Delta t = 0.5$）。

#fig("2.1", [用 `ForwardEuler`、`ExplicitMidpoint` 和 `RungeKutta4` 计算的指数增长问题的数值解。所有求解器都使用 $Delta t = 0.5$，以突出精度差异。], [#figph("2.1")])

== 测试求解器

在第 1 章中，我们演示了如何计算数值解的误差，特别是如何验证误差的行为是否符合所用求解器理论收敛性的预测。这类测试对于验证 ODE 求解器是否实现正确极为宝贵，而且很容易推广到更高阶的求解器。作为示例，下面的代码定义了一个包含三个不同求解器类及其理论阶数的字典，并用这三个求解器分别求解简单的指数 ODE。

#py[```
from ODESolver import *
import numpy as np

def rhs(t, u):
    return u

def exact(t):
    return np.exp(t)

solver_classes = [(ForwardEuler, 1), (Heun, 2),
                  (ExplicitMidpoint, 2), (RungeKutta4, 4)]
for solver_class, order in solver_classes:
    solver = solver_class(rhs)
    solver.set_initial_condition(1.0)
    T = 3.0
    t_span = (0, T)
    N = 30
    print(f'{solver_class.__name__}, order = {order}')
    print(f'时间步长 (dt)    误差 (e)     e/dt**{order}')
    for _ in range(10):
        t, u = solver.solve(t_span, N)
        dt = T / N
        e = abs(u[-1] - exact(T))
        if e < 1e-13:
            # 若误差接近机器精度则提前结束
            break
        print(f'{dt:<14.7f}  {e:<12.7f}  {e/dt**order:5.4f}')
        N = N * 2
```]

这段代码与第 1.5 节中的 FE 收敛性测试几乎完全相同，唯一的区别是我们遍历了一个包含四个方法类及其对应阶数的元组列表。输出也与前一版本类似，只是现在对全部四个求解器重复执行。代码使用了内置的类属性 `__name__` 来提取并打印每个求解器的名称。输出显示三列，分别表示时间步长 $Delta t$、时刻 $t = 3.0$ 处的误差 $e$，以及最后的 $e \/ Delta t^p$，其中 $p$ 是方法的阶数。对于前两个方法，输出与预期值相符：最右一列中的数值大致保持常数，证实误差确实与 $Delta t^p$ 成正比。不过，对于四阶 RK 方法，输出的最后一部分看起来是这样的：

#py[```
RungeKutta4 order = 4
时间步长 (dt)    误差 (e)     e/dt**4
0.1000000       0.0000462    0.4620
0.0500000       0.0000030    0.4817
0.0250000       0.0000002    0.4918
0.0125000       0.0000000    0.4969
0.0062500       0.0000000    0.4995
0.0031250       0.0000000    0.5006
0.0015625       0.0000000    0.5025
0.0007813       0.0000000    0.5436
0.0003906       0.0000000    5.1880
0.0001953       0.0000000    102.5391
```]

可以看到，$e \/ Delta t^p$ 的数值在一段时间内大致保持常数，与方法收敛阶一致。然而，当 $Delta t$ 非常小时，这些值开始增大。这种现象在收敛性测试中并不罕见，尤其是对于高阶方法，它是由计算机中数值表示的有限精度造成的。随着数值误差越来越小并接近机器精度（约为 $10^(-16)$），舍入误差开始主导总误差，导致收敛性丧失。

检查 ODE 求解器实现的方法还有很多。一种方法是考虑一个更简单的 ODE，其右端为常数，即 $u'(t) = f(t, u) = C$。这个简单 ODE 的解为 $u(t) = C t + u_0$，其中 $u_0$ 是初始条件。本书讨论的所有数值方法都能以机器精度复现这个解，因此我们可以编写一个通用测试函数来利用这一点：

#py[```
def test_exact_numerical_solution():
    solver_classes = [ForwardEuler, Heun,
                      ExplicitMidpoint, RungeKutta4]
    a = 0.2
    b = 3

    def f(t, u):
        return a

    def u_exact(t):
        """与上面 f 对应的精确解 u(t)。"""
        return a * t + b

    u0 = u_exact(0)
    T = 8
    N = 10
    tol = 1e-14
    t_span = (0, T)
    for solver_class in solver_classes:
        solver = solver_class(f)
        solver.set_initial_condition(u0)
        t, u = solver.solve(t_span, N)
        u_e = u_exact(t)
        max_error = abs((u_e - u)).max()
        msg = f'{solver_class.__name__} failed, error={max_error}'
        assert max_error < tol, msg
```]

与下面展示的收敛性检查类似，这段代码会遍历所有求解器类，求解这个简单的 ODE，并检查所得误差是否落在指定容限以内。

这里展示的两种验证求解器实现的方法都有一定局限。最重要的一点是，它们都只求解非常简单的 ODE，代码中可能存在某些错误，只有处理更复杂的问题时才会暴露出来。不过，这些方法具有简单性和通用性的优点，可以应用于任何新实现的 ODE 求解器类。许多常见的实现错误（例如在 RK 方法中把某个参数写错）即使是在求解这些简单问题时通常也会显现出来。因此，这些方法可以初步指示实现是否正确；如有需要，之后还可以进行更广泛的测试。
