#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(35, "PETSc 非线性系统", "PETSc nonlinear systems")

== 非线性系统

非线性系统求解意味着寻找一般非线性函数的零点，即 $f(x)=0$，其中 $f: bb(R)^n -> bb(R)^n$。在线性函数特例 $f(x)=A x - b$ 中，用第34章任何方法求解。

一般情况可用若干方法求解，最著名的是 Newton 法，其迭代：

$x_(n+1) = x_n - F(x_n)^(-1) f(x_n)$

其中 $F$ 是 Hessian，$F_(i j)=partial f_i \/ partial x_j$。

可见需要指定两个依赖具体问题的函数：目标函数本身及其 Hessian。

=== 基本设置

PETSc 非线性求解器对象类型为 `SNES`（simple nonlinear equation solver）。与线性求解器一样，在通信器上创建求解器、设置类型、纳入选项，并调用求解例程 `SNESSolve`：

```c
Vec value_vector,solution_vector;
/* vector creation code missing */
SNES solver;
SNESCreate( comm,&solver );
SNESSetFunction( solver,value_vector,formfunction, NULL );
SNESSetFromOptions( solver );
SNESSolve( solver,NULL,solution_vector );
```

函数类型为：

```c
PetscErrorCode formfunction(SNES,Vec,Vec,void*)
```

参数是：

- 求解器对象，以便访问其内部参数；
- 要评估函数的 $x$ 值；
- 给定输入的結果向量 $f(x)$；
- 用于进一步应用特定信息的上下文指针。

示例：

```c
PetscErrorCode evaluation_function( SNES solver,Vec x,Vec fx, void *ctx ) {
  const PetscReal *x_array;
  PetscReal *fx_array;
  VecGetArrayRead(fx,&fx_array);
  VecGetArray(x,&x_array);
  for (int i=0; i<localsize; i++)
    fx_array[i] = pointfunction( x_array[i] );
  VecRestoreArrayRead(fx,&fx_array);
  VecRestoreArray(x,&x_array);
};
```

与开头描述比较可见，这里没有指定 Hessian。如果让 PETSc 用有限差分近似它，就不需要解析 Hessian：

$H(x) y approx (f(x + h y) - f(x)) / h$

其中 $h$ 是某个有限差分。命令行选项 `snes_fd` 强制使用该有限差分近似。但它可能导致大量函数求值。选项 `snes_fd_color` 对变量着色，大幅减少函数求值次数。

如果能构造解析 Jacobian/Hessian，可以用 `SNESSetJacobian` 指定，其中 Jacobian 是 `SNESJacobianFunction` 类型的函数。

指定 Jacobian：

```c
Mat J;
ierr = MatCreate(comm,&J); CHKERRQ(ierr);
ierr = MatSetType(J,MATSEQDENSE); CHKERRQ(ierr);
ierr = MatSetSizes(J,n,n,N,N); CHKERRQ(ierr);
ierr = MatSetUp(J); CHKERRQ(ierr);
ierr = SNESSetJacobian(solver,J,J,&Jacobian,NULL); CHKERRQ(ierr);
```

== 时间步进

对 $u_t = G(t,u)$，调用 `TSSetRHSFunction`。

```c
#include "petscts.h"
PetscErrorCode TSSetRHSFunction
   (TS ts,Vec r,
    PetscErrorCode (*f)(TS,PetscReal,Vec,Vec,void*),
    void *ctx);
```

对隐式情形 $F(t,u,u_t)=0$，调用 `TSSetIFunction`：

```c
#include "petscts.h"
PetscErrorCode TSSetIFunction
   (TS ts,Vec r,TSIFunction f,void *ctx)
```
