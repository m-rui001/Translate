#import "../template.typ": *

#appendix-heading("B", [模拟 RBC 模型])

第14章概述了RBC模型的基本构件。本附录将带你一步步估计该模型，然后计算其与经济周期数据相对应的经验结果。步骤相当简单。先设想你要手工完成这项工作。当然，起点是你的具体模型及其相应的参数值。描述模型的条件通常是关于模型的一阶条件（FOC）与预算约束的组合，它们决定了变量随时间的演化。把参数值代入模型后，你就可以计算出经济的稳态（与我们在第14章中所做的差不多）。（我们说“可以”，是因为这一步可能相当困难。）一旦知道了稳态，你就可以围绕该稳态对模型进行线性化（与我们在例如第3章中所做的差不多）。这样你就得到了一个线性动态系统，可以对其施加冲击来计算变量的响应轨迹。对于一个RBC模型，你会反复施加冲击，得到变量的时间序列，进而计算出需要与数据对照的相关系数。这说起来容易，但涉及计算鞍点路径，即变量收敛到均衡的路径。而要做到这一点，我们还需要先检验该动态系统的性质是否满足收敛所需的条件（相关讨论另见第3章和数学附录）。好吧，如果这一切看起来有点令人生畏，那你很幸运，因为大部分工作都将由计算机自己完成。本附录的剩余部分将向你展示如何操作。首先，你需要安装MATLAB，并且我们假设你具备起码的使用知识。MATLAB提供免费试用，所以你可以先用它来练习。在开始之前，你需要下载Dynare#super[1]，它已经预先编好程序来运行这类模型。下面我们将写出模型，比如说，我们把它命名为Model1。然后我们在MATLAB中运行 Dynare Model1.mod。就是这么简单，但在此之前我们需要做一些设置。在MATLAB中，进入HOME选项卡，找到Set Path按钮。在新窗口中，点击Add Folder命令，在Dynare的下载目录中找到“matlab”文件夹。也就是说要进入“dynare/xxx/matlab”（其中xxx指你所安装的MATLAB版本；换句话说，你需要进入Dynare中的“matlab”文件夹），选中该文件夹，然后选择添加。它通常会被排在最前面，如果没有，请务必用左侧的按钮把它移到最前面。然后保存。接下来我们需要打开一个文件夹来保存结果（你电脑上的任何常规文件夹都可以）。我们将把模型（见下文）写好并保存在这个文件夹里。重要的是保存模型时要使用 .mod 扩展名。所以如果你把模型命名为“Model1”，就需要在这个文件夹中把它保存为“Model1.mod”。这样当你运行“Dynare Model1.mod”时，MATLAB就会知道这是一个Dynare文件。然后，你必须告诉MATLAB你当前正在所需的文件夹中工作。你可以通过点击“browse for folder”按钮来实现：

现在来看模型。我们将使用的设定与第14章相同。你可以在Dynare的框架内找到更复杂的结构（包括开放经济版本）。就我们迈出建模第一步的目的而言，这个简单设定就足够了。下面我们将带你一步步运行这个简单的模型。首先，我们需要定义变量。

```matlab
var y c n ii lambda k z r w;
varexo u_z;
parameters BETA PHI ALPHA VARPHI DELTA;
parameters n_ss r_ss z_ss;
```

“var”命令设定模型的所有变量，包括外生和内生变量。在本例中，我们有产出（y）、消费（c）、劳动（n）、投资（ii）、消费的影子价格（lambda）、资本存量（k）、名义利率（r）、生产率（z）以及工资（w）。“varexo”命令定义冲击。u_z 表示将冲击变量 z 的外生冲击。“parameters”命令用于定义模型的参数。此外，一些稳态值将保持自由，以便我们的模型能够匹配变量的某些矩。接下来我们需要为这些参数提供数值。为此，你通常要依赖已有的文献，或者使用我们在本章中看到的校准练习。一旦确定了要使用的数值，在模型中设定这些值就很简单了，这就是下一步。（之后你可以尝试改变这些参数的取值，观察模型的不同响应。）这里我们假设，例如

```matlab
ALPHA=1/3;
PHI=2/3;
```

```matlab
VARPHI=0.95;
DELTA=0.1;
z_ss=1;
r_ss=0.01;
n_ss=0.32353;
```

在定义了变量并确定了参数值之后，接下来我们要设定模型。为此我们使用“model”命令，并以“end”命令结束这一部分。我们还为冲击定义一个过程，这里是一个自回归过程。滞后变量和超前变量分别在变量名后紧跟的括号内用 −1 或 +1 表示，可以毫无问题地添加。Dynare处理的是对数线性化的版本，所以我们需要把变量定义为原始变量的对数形式。但这不成问题，只是意味着原来写 y 的地方现在写 exp(y)。（不过，这种变量替换只能对始终取正值的变量进行，所以要当心！）于是模型就是一系列FOC和预算约束。例如，下面的第一个方程是资源约束，第二和第三个是消费和劳动的最优选择，第四个是关于资本的一阶条件，第五个是利率的定义。最后的几个方程分别是生产函数、资本的运动规律、实际工资作为劳动边际产出的定义，以及生产率的过程。

```matlab
model;
// Aggregate Demand
exp(y)=exp(c)+exp(ii);
// FOC for consumption
(1-PHI)/(exp(c))=exp(lambda);
// FOC for labour
PHI/(1-exp(n))=(1-ALPHA)*((exp(y)/exp(n))*exp(lambda));
// FOC for capital
exp(lambda)=BETA*exp(lambda(+1))*(ALPHA*exp(y(+1))/exp(k)+1-DELTA);
// The interest rate equation
exp(r) = exp(z)*ALPHA*(exp(k(-1)))^(ALPHA-1)*(exp(n))^(1-ALPHA);
// Production Function

exp(y)=exp(z)*(exp(k(-1)))^(ALPHA)*(exp(n))^(1-ALPHA);
// 资本的运动规律
exp(k)=(1-DELTA)*exp(k(-1))+exp(ii);
// 工资方程
exp(w)=(1-ALPHA)*exp(z)*exp(k(-1))^ALPHA*exp(n)^(-ALPHA);
// 生产率过程
log(exp(z)/z_ss)=VARPHI*log(exp(z(-1))/z_ss)+u_z;
end;
```

接下来我们需要手工计算稳态（把内生变量表示为外生变量的函数）。Dynare 需要在稳态的基础上工作，所以如果你不把稳态写出来，Dynare 会尝试直接计算它。然而，在非线性模型（比如这个 RBC 模型）中这样做通常行不通。因此，建议手动提供稳态。为此，我们必须引入如下所示的 “steady_state_model” 命令。这并不像听起来那么难，而且理解模型的稳态性质总是有益的。最后，我们需要设定模型的初始值为（对数形式的）稳态值。

```dynare
steady_state_model;
BETA=1/(1+r_ss);
y_to_k_ss=(1-BETA*(1-DELTA))/(BETA*ALPHA);
k_ss=((y_to_k_ss)^(1/(1-ALPHA))*(1/z_ss)^(1/(1-ALPHA))*(1/n_ss))^(-1);
y_ss=y_to_k_ss*k_ss;
ii_ss=DELTA*k_ss;
c_ss=y_ss-ii_ss;
lambda_ss=(1-PHI)/c_ss;
w_ss=(1-ALPHA)*z_ss*(k_ss)^ALPHA*n_ss^(-ALPHA);
z=log(z_ss);
y=log(y_ss);
n=log(n_ss);
k=log(k_ss);
c=log(c_ss);
ii=log(ii_ss);
r=log(r_ss);
lambda=log(lambda_ss);
w=log(w_ss);
end;
```

然后我们要检验稳态是否定义良好。为此我们使用 “steady” 和 “check” 命令，它们会计算模型在稳态附近的特征值，以验证动态性质是否符合预期。

```dynare
steady;
check;
```

接下来，我们必须设定想要研究的冲击。在这个简化模型中，我们想分析生产率冲击的效应。为此我们使用 “shocks” 命令。例如，一个 10% 的冲击可以编码为

```dynare
shocks;
var u_z = .1;
end;
```

最后，我们设定模拟，让 Dynare 向我们展示脉冲响应函数。为此我们使用 “stoch_simul”

```dynare
stoch_simul(periods=10000, irf = 100, order = 1);
```

至此模型的脚本就完成了。它大致应当如下所示：

```dynare
%----------------------------------------------------------------
% 1. Defining variables
%----------------------------------------------------------------
// Endogenous variables (7)
var y c n ii lambda k z r w;
//
// Exogenous variables (1)
varexo u_z;
//
// Parameters
parameters BETA PHI ALPHA VARPHI DELTA;
parameters n_ss r_ss z_ss;
%----------------------------------------------------------------
% 2. Calibration
%----------------------------------------------------------------
ALPHA=1/3;
PHI=2/3;
VARPHI=0.95;
DELTA=0.1;
// Targeted steady state values
z_ss=1;
r_ss=0.01;
n_ss=0.32353;
%----------------------------------------------------------------
% 3. Model
%----------------------------------------------------------------
model;
//Agreggate Demand
exp(y)=exp(c)+exp(ii);
//FOC for the consumption
(1-PHI)/(exp(c))=exp(lambda);
PHI/(1-exp(n))=(1-ALPHA)*((exp(y)/exp(n))*exp(lambda));
exp(lambda)=BETA*exp(lambda(+1))*(ALPHA*exp(y(+1))/exp(k)+1-DELTA);
//Production Function
exp(y)=exp(z)*(exp(k(-1)))^(ALPHA)*(exp(n))^(1-ALPHA);
//interest rate equation
exp(r) = exp(z)*ALPHA*(exp(k(-1)))^(ALPHA-1)*(exp(n))^(1-ALPHA);
//Law of movement of capital
exp(k)=(1-DELTA)*exp(k(-1))+exp(ii);
//Wage equation
exp(w)=(1-ALPHA)*exp(z)*exp(k(-1))^ALPHA*exp(n)^(-ALPHA);
//stochastic proccess
log(exp(z)/z_ss)=VARPHI*log(exp(z(-1))/z_ss)+u_z;
end;

%----------------------------------------------------------------
% 4. Steady State
%----------------------------------------------------------------
steady_state_model;  // Computing the steady state and calibrated parameters
BETA=1/(1+r_ss);
y_to_k_ss=(1–BETA*(1–DELTA))/(BETA*ALPHA);
k_ss=((y_to_k_ss)^(1/(1–ALPHA))*(1/z_ss)^(1/(1–ALPHA))*(1/n_ss)^(–1);
y_ss=y_to_k_ss*k_ss:
ii_ss=DELTA*k_ss;
c_ss=y_ss–ii_ss;
lambda_ss=(1–PHI)/c_ss;
w_ss=(1–ALPHA)*z_ss*(k_ss)^ALPHA*n_ss^(–ALPHA);
z=log(z_ss);
y=log(y_ss);
n=log(n_ss);
k=log(k_ss);
c=log(c_ss);
ii=log(ii_ss);
r=log(r_ss);
lambda=log(lambda_ss);
w=log(w_ss);
end;
%----------------------------------------------------------------
% 4. Computation
%----------------------------------------------------------------
steady;
check;
shocks;
var u_z = .1;
end;
stoch_simul(periods=10000, irf = 100, order = 1);
```

现在我们运行“Dynare Model1.mod”，瞧！输出结果将如下所示：

#unnum[注释]

#note(1)[https://www.dynare.org/]
