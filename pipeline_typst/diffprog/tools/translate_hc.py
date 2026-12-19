import json, urllib.request, os, sys, time, re, concurrent.futures, pathlib

BASE = "https://api.hcnsec.cn/v1/chat/completions"
KEY = "sk-XhbXBEaRNkUjggDBi7rqVX5hye1VRrK1uEZqqfTCviKiDyGH"
ROOT = pathlib.Path(__file__).resolve().parents[3]
SRC = ROOT / "work/typst/diffprog/raw/src"
OUT = ROOT / "work/typst/diffprog/tex_zh"
LOG = ROOT / "work/typst/diffprog/logs"

GLOSSARY = """
术语统一（务必遵守）：
differentiable programming 可微编程；automatic differentiation / autodiff 自动微分；computation graph / computational graph 计算图；
forward-mode 前向模式；reverse-mode 反向模式；Jacobian-vector product (JVP) 雅可比-向量积（JVP）；vector-Jacobian product (VJP) 向量-雅可比积（VJP）；
gradient 梯度；Jacobian 雅可比矩阵/雅可比；Hessian 海森矩阵；adjoint 伴随；primal 原始量；linear map 线性映射；transpose 转置；
convex conjugate / Fenchel conjugate 凸共轭/Fenchel 共轭；infimal convolution 下确卷积；convolution 卷积；smoothing 平滑；Moreau envelope Moreau 包络；
subgradient 次梯度；subdifferential 次微分；envelope theorem 包络定理；implicit function theorem 隐函数定理；adjoint state method 伴随状态法；
inverse function theorem 反函数定理；stationary point 驻点；saddle point 鞍点；bilevel optimization 双层优化；
score function estimator 得分函数估计器；reparameterization trick 重参数化技巧；pathwise gradient estimator 路径梯度估计器；
pushforward 推前；pullback 拉回；tangent space 切空间；cotangent space 余切空间；exponential map 指数映射；
probability distribution 概率分布；exponential family 指数族；log-partition function 对数配分函数；sufficient statistic 充分统计量；
maximum likelihood estimation 最大似然估计；negative log-likelihood 负对数似然；KL divergence KL 散度；expectation 期望；variance 方差；
loss function 损失函数；objective function 目标函数；regularization 正则化；stochastic 随机；importance sampling 重要性采样；
graphical model 图模型；Bayesian network 贝叶斯网络；Markov random field 马尔可夫随机场；conditional independence 条件独立；
marginal inference 边缘推断；maximum a-posteriori (MAP) 最大后验；partition function 配分函数；forward-backward algorithm 前向-后向算法；Viterbi algorithm 维特比算法；
control flow 控制流；data structure 数据结构；list 列表；dictionary 字典；for loop for 循环；while loop while 循环；scan function 扫描函数；
step function 阶跃函数；logistic function logistic 函数；sigmoid sigmoid 函数；softmax softmax；softargmax softargmax；log-sum-exp log-sum-exp；
normalization layer 归一化层；batch normalization 批归一化；layer normalization 层归一化；residual neural network 残差神经网络；
recurrent neural network (RNN) 循环神经网络（RNN）；transformer Transformer；attention 注意力；self-attention 自注意力；multi-head attention 多头注意力；
token 词元；embedding 嵌入；positional encoding 位置编码；encoder 编码器；decoder 解码器；autoencoder 自编码器；
finite differences 有限差分；complex-step derivative 复步长导数；checkpointing 检查点；recursive halving 递归折半；reversible layer 可逆层；
Gauss-Newton matrix 高斯-牛顿矩阵；Fisher information matrix 费舍尔信息矩阵；block diagonal 块对角；diagonal 对角；unbiased 无偏；
ordinary differential equation (ODE) 常微分方程（ODE）；gradient descent 梯度下降；momentum 动量；conjugate gradient 共轭梯度；quasi-Newton 拟牛顿；
duality 对偶；Lagrange multiplier 拉格朗日乘子；KKT conditions KKT 条件；strong duality 强对偶；weak duality 弱对偶。
"""

PROMPT = """你是数学与机器学习教材的专业译者。请把下面这段英文 LaTeX 章节完整翻译为自然、准确、术语一致的简体中文。

硬性要求：
1. 只输出翻译后的 LaTeX 正文，不要输出代码围栏、解释、前言或后记。
2. 完整保留原有 LaTeX 结构：所有 \\chapter、\\section、\\subsection、\\subsubsection、\\paragraph、\\label、\\cref、\\Cref、\\ref、\\eqref、\\citep、\\citet、\\href、\\includegraphics、\\caption、\\begin{...}、\\end{...}、数学环境、表格、算法环境、注释结构等一律保留。
3. 所有数学公式（$...$、\\[...\\]、equation/align 等环境内部）原样保留，不要改动任何符号、变量、宏、下标、上标；数学公式中除自然语言 \\text{...}、\\mbox{...}、算法注释外不要翻译。\\texttt{...} 中的代码标识符保持不变。
4. 所有 \\label{...}、引用键、文件路径、URL、算法标签原样保留，绝不修改拼写。
5. 把所有自然语言正文、章节标题、图表标题、box 环境标题、算法标题、\\paragraph 标题、算法中的说明文字与 \\Comment{...} 译为中文。
6. 保留每一个段落、列表项、公式、图表和算法，不增删、不概括、不合并。
7. 中文使用全角标点；引号使用中文引号“”。技术缩写首次出现可保留英文原词。
8. 算法伪代码中的关键字（\\State、\\For、\\If、\\Else、\\While、\\EndFor、\\EndIf、\\EndWhile、\\Statex、\\Comment、\\Return 等）原样保留，只翻译其自然语言内容。
9. 不要在本章末尾添加任何总结或译者注。

""" + GLOSSARY + """

现在开始翻译以下 LaTeX 内容：
"""

def call(model, src, maxtok=50000, retries=3):
    body = {"model": model, "messages": [{"role": "user", "content": PROMPT + src}], "temperature": 0.15, "max_tokens": maxtok, "reasoning_effort": "low"}
    req = urllib.request.Request(BASE, data=json.dumps(body).encode(), headers={"Content-Type": "application/json", "Authorization": "Bearer " + KEY})
    last = None
    for a in range(retries):
        try:
            with urllib.request.urlopen(req, timeout=600) as r:
                data = json.load(r)
            return data["choices"][0]["message"]["content"], data.get("usage", {})
        except Exception as e:
            last = e
            time.sleep(5 + a*10)
    raise last

def strip_fence(s):
    s = s.strip()
    if s.startswith("```"):
        s = re.sub(r'^```[a-zA-Z]*\s*', '', s)
        s = re.sub(r'\s*```$', '', s)
    return s.strip() + "\n"

def main():
    tasks = [
        ("abstract.tex", "abstract.tex"),
        ("ack.tex", "ack.tex"),
        ("chapters/notation/notation_main.tex", "notation.tex"),
        ("chapters/intro/intro_main.tex", "ch01_intro.tex"),
        ("chapters/diff/diff.tex", "ch02_diff.tex"),
        ("chapters/proba_learning/proba_learning.tex", "ch03_proba.tex"),
        ("chapters/neural_nets/neural_nets_main.tex", "ch04_neural_nets.tex"),
        ("chapters/control_flows/control_flows.tex", "ch05_control_flows.tex"),
        ("chapters/data_struct/data_struct.tex", "ch06_data_struct.tex"),
        ("chapters/num_diff/num_diff_main.tex", "ch07_num_diff.tex"),
        ("chapters/auto_diff/auto_diff.tex", "ch08_auto_diff.tex"),
        ("chapters/higher_order/higher_order.tex", "ch09_higher_order.tex"),
        ("chapters/graphical_models/graphical_models.tex", "ch10_graphical_models.tex"),
        ("chapters/diff_thru_opt/implicit_diff_main.tex", "ch11_implicit_diff.tex"),
        ("chapters/diff_thru_int/grad_est_main.tex", "ch12_grad_est.tex"),
        ("chapters/diff_thru_int/ode.tex", "ch13_ode.tex"),
        ("chapters/smoothing/smoothing.tex", "ch14_smoothing.tex"),
        ("chapters/convolution/convolution.tex", "ch15_convolution.tex"),
        ("chapters/optim/basics.tex", "ch16_optim_basics.tex"),
        ("chapters/optim/first_order.tex", "ch17_first_order.tex"),
        ("chapters/optim/second_order.tex", "ch18_second_order.tex"),
        ("chapters/duality/duality.tex", "ch19_duality.tex"),
    ]
    only = set(sys.argv[1:])
    todo = [(a,b) for a,b in tasks if not only or b in only]
    def work(item):
        src_rel, out_name = item
        src_path = SRC / src_rel
        out_path = OUT / out_name
        src = src_path.read_text(encoding="utf-8")
        # skip if exists and non-empty unless forced? process all requested
        model = "glm-5.3-flash"
        t0=time.time()
        txt, usage = call(model, src, maxtok=50000)
        txt = strip_fence(txt)
        out_path.write_text(txt, encoding="utf-8")
        (LOG / (out_name + ".usage.json")).write_text(json.dumps({"model":model,"usage":usage,"sec":round(time.time()-t0,1)}, ensure_ascii=False, indent=2), encoding="utf-8")
        return out_name, model, len(src), len(txt), round(time.time()-t0,1), usage
    with concurrent.futures.ThreadPoolExecutor(max_workers=5) as ex:
        futs = {ex.submit(work, t): t for t in todo}
        for f in concurrent.futures.as_completed(futs):
            try:
                print("OK", f.result(), flush=True)
            except Exception as e:
                print("FAIL", futs[f], repr(e), flush=True)

if __name__ == "__main__":
    main()
