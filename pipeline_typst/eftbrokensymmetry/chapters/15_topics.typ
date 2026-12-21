#import "../template.typ": *
#import "../cetz_figs.typ": *

= 第15章　本书未涉及的主题

自发对称破缺(SSB)及其有效场论(EFT)描述的故事不会在此结束。SSB 还有若干方面本应在本书目录中占有一席之地。然而要给它们适当篇幅,要么会使本书卷册超出合理限度,要么需要大量额外背景。本章将简要介绍这些激动人心的 SSB 高级方面。基于书中其他部分涵盖的材料,在可行处我将深入细节。对与正文相差较大的主题,我将只给少数基本评论并附进一步阅读参考文献。

== 15.1 非零温度效应

本书第三与第四部分绝大多数限于 NG 玻色子 EFT 导数展开的领头阶。这只是基于领头阶有效拉格朗日量并仅使用树级费曼图的 EFT 经典近似。在少数例外处,如 6.2 节 Goldstone 定理证明或 10.1 节 Adler 零点性质证明,所述论证显然超出经典近似仍有效。不过除了概述圈修正在导数展开中的作用(参见 9.1.1 与 9.2.1 节),我没有显式讨论微扰论圈修正。

因此非零温度效应与其他圈修正一起从缝隙中漏掉了。即在所谓虚时间形式中,热力学平衡系统的温度通过圈图中松原频率的离散求和进入。这是场论的标准部分,因此不赘述细节。对热微扰论应用于 NG 玻色子 EFT 感兴趣的读者可在例如 [1]($pi$ 介子的手征微扰论)或 [2](铁磁磁振子的 EFT)找到更多信息。SSB 的一个值得显式提及的一般特征是序参量倾向于被热涨落减小。作为规律,对称性自发破缺的相只持续到某个临界温度,高于它对称性“恢复”。这当然是行话。系统对称性在所有温度都约束其动力学。然而在临界温度以上,SSB 序参量消失,谱中激发按完整对称群的多重态组织。热场论中对称性恢复的讨论见 [3] 第 7 章。

NG 玻色子谱的热效应是什么?首先,只要对称性自发破缺,Goldstone 定理在非零温度仍有效。非零温度下存在稳定无能隙准粒子即 NG 玻色子的证明见 [4] 第 26 章。同样,A 型与 B 型 NG 玻色子的区分在非零温度下仍存在。[5] 对 NG 玻色子的热谱作了详细研究。非零温度下,准粒子表现为复能量下半平面传播子的极点。两类 NG 模式的区别在于其热宽度在长波极限如何随动量标度。作为规律,A 型 NG 玻色子的复能量示意地有 $E(bold(p)) ∝ |bold(p)| - i p^2$,而 B 型 NG 玻色子有 $E(bold(p)) ∝ p^2 - i p^4$。两种情形中热宽度与能量实部之比在 $bold(p) -> 0$ 极限都趋于零。这保证 NG 模式的稳定性。

虚时间形式只适合描述热力学平衡中的物质。过去二十年,非平衡热力学系统的量子场论方法取得很大进展。这些技术向基于对称性非线性实现的 EFT 的推广相当新。读者可在 [6–8] 找到进一步细节。

== 15.2 自发对称破缺的禁戒定理

整本书基于给定系统对称性自发破缺的假设。然而试图理解 SSB 在何种情况下实际可能发生同样有趣。这方面最引人注目的结果构成一批“禁戒”定理,在特定理论类中禁止 SSB。以下据我所知是有代表性的列表。所包含结果的严格性程度以及证明所需数学技术各不相同。刚讨论了圈修正效应,自然从几个序参量涨落起关键作用的相关命题开始。

*Coleman 定理*　在洛伦兹不变系统中,NG 玻色子必然具有相对论色散关系 $E(bold(p))=|bold(p)|$。容易看出坐标空间相应自由传播子

#eqn("15.1", $ integral (dif^D p e^(-i p dot x)) / ((2 pi)^D p^2) , $)

在 $D=2$ 时空维红外发散。这转化为序参量两点关联函数在长距离发散。换言之,来自 NG 玻色子的涨落破坏所设想的序参量。这就是 Coleman 定理 [9] 的精髓,它禁止二维相对论系统中连续对称性的自发破缺。

这一论证可作广泛推广。考虑一般有效拉格朗日量,其双线性部分从空间导数 $2 n$ 阶开始。虽然 $n=1$ 选项最自然,我们在 13.3.2 节也看到了 $n=2$ 系统例子,至少在某些空间方向。更一般地,动能项空间部分缺乏低导数贡献可由存在坐标依赖对称性自然解释 [10,11]。至于有效拉格朗日量带时间导数的部分,对 A 型与 B 型 NG 玻色子分别预期一个或两个导数。这导致 NG 玻色子细分为 $A_n$ 型或 $B_(2 n)$ 型。相应自由粒子传播子与色散关系示意形式综述见表 15.1 前三列。对导致 Coleman 定理的论证稍作修改现在表明,零温时 $A_n$ 型 NG 玻色子在 $D <= n+1$ 时空维被禁止。有趣的是,$B_(2 n)$ 型 NG 玻色子不存在此类约束。为有任何准粒子谱,当然至少必须存在一个空间维。然而对任意 $D >= 2$,$B_(2 n)$ 型玻色子在零温的传播子红外有限。总结见表 15.1 第四列。

表 15.1 根据有效拉格朗日量非相互作用部分对 NG 玻色子的分类。后者决定(逆)传播子形式,进而给出 NG 模式的色散关系。表的最后两列指出由坐标空间传播子在长距离不发散的条件所允许的时空维数。

#tabcap("15.1", [基于非相互作用拉格朗日量的 NG 玻色子分类])
#booktable(columns: 4,
  [类型], [逆传播子], [色散关系], [维数 ($T=0$) / 维数 ($T>0$)],
  [$A_n$], [$E^2 - bold(p)^(2 n)$], [$E(bold(p)) ∝ |bold(p)|^n$], [$D >= n+2$ / $D >= 2 n+2$],
  [$B_(2 n)$], [$E - bold(p)^(2 n)$], [$E(bold(p)) ∝ |bold(p)|^(2 n)$], [任意 $D >= 2$ / $D >= 2 n+2$],
)

*Hohenberg–Mermin–Wagner 定理*　非零温度下情况戏剧性改变。这里闵可夫斯基时空积分 (15.1) 被如下示意类型的虚时间求和-积分替代,

#eqn("15.2", $ T sum_(k=-infinity)^(+infinity) integral (dif^d p exp(-i omega_k t + i bold(p) dot bold(x))) / ((2 pi)^d [(i omega_k "或" omega_k^2) + bold(p)^(2 n)]) , $)

其中 $omega_k equiv 2 k pi T$ 是玻色松原频率,$T$ 是温度。$A_n$ 型与 $B_(2 n)$ 型情形分别对应于分母中的 $i omega_k$ 与 $omega_k^2$。由于松原求和的离散性,所有 $k != 0$ 项贡献红外有限。红外发散只能来自零松原模,并且在 $d >= 2 n+1$ 或 $D >= 2 n+2$ 时不存在 [12](表 15.1 最后一列)。虽然 $A_n$ 型与 $B_(2 n)$ 型 NG 玻色子的临界维数相同,注意这里 $n$ 计数拉格朗日量中空间导数个数。对色散关系中固定动量幂次,$A_(2 n)$ 型 NG 玻色子的临界维数高于 $B_(2 n)$ 型。

非零温度下不存在 SSB 的原始结果来自 Hohenberg [13](对超流体)以及 Mermin 与 Wagner [14](对各向同性晶格铁磁与反铁磁模型)。这些隐含涵盖 A_1 型与 B_2 型 NG 玻色子情形。然而他们的方法与上述直观论证不同,并不依赖准 NG 模式传播子。相反,他们使用所谓 Bogoliubov 不等式给序参量加以上界。该界表明序参量在无限体积与对称破缺微扰趋于零极限下趋于零。综述与进一步参考文献见 [15]。

*Landau–Peierls 不稳定性*　还有一个相关结果适用于序参量在一维空间调制的系统,因而自发破缺平移。这正是例如 13.3.2 节所见近晶-A 相液晶情形。简要回顾其中推理路线以强调其一般性。假设序参量由基态中发展出非零梯度的标量场 $phi$ 给出。可以把 $chevron.l nabla phi chevron.r$ 当作次级矢量序参量。平移只在一维自发破缺的假设相当于 $chevron.l nabla phi chevron.r$ 在空间中处处指向相同方向。接着把 $phi$ 在其期望值附近展开为 $phi equiv chevron.l phi chevron.r + pi$,并聚焦有效拉格朗日量双线性于涨落 $pi$ 的部分。假设的(且也自发破缺的)旋转不变性规定拉格朗日量中不能有双线性于 $nabla pi$ 中垂直于 $chevron.l nabla phi chevron.r$ 部分的项。拉格朗日量的梯度展开以正比于 $(nabla_parallel pi)^2$ 与 $(nabla_perp^2 pi)^2$ 的项开始,其中 $parallel$ 与 $perp$ 表示对平行与垂直于 $chevron.l nabla phi chevron.r$ 子空间的投影。(15.2) 中大分式的分母随后应替换为 $(i omega_k "或" omega_k^2) + p_parallel^2 + p_perp^4$。对 $k=0$ 项关于 $p_parallel$ 积分表明,当 $d <= 3$ 时序参量在任何非零温度都被热涨落抹平。这称为 Landau–Peierls 不稳定性;更详细讨论见 [16] 的 1.6 节以及 [17] 在凝聚态与核物理背景中的讨论。

*时间晶体的缺席*　说到在一维方向自发破缺平移,必须考虑该方向对应时间的可能性。时间平移可以自发破缺的想法由 [18,19] 提出。这类系统此后称为时间晶体。这种可能性直到二十一世纪才被注意到的原因是时间晶体不易实现。原始提议后不久即证明,在任何具有足够短程相互作用的哈密顿量热力学平衡中其存在被禁止 [20,21]。不过存在通往量子时间晶体的非平衡路线;近期综述见 [22]。

*Vafa–Witten 定理*　最后,没有 Vafa–Witten 定理 [23],禁戒定理列表就不完整。这与上述所有其他结果性质相当不同,适用于以矢量式方式耦合到费米子物质的洛伦兹不变规范理论。这种理论的重要例子是量子色动力学(QCD)。假设理论具有矢量式对称性,即对左右手费米子以相同方式作用的对称性。在 QCD 中,这可以是例如 $U(1)_B$ 重子数对称性,或在夸克质量相等极限中的 $S U(2)_V$ 同位旋对称性。定理指出这类矢量式对称性不能在基态自发破缺。证明是技术性的。相关数学方法及其在 QCD 与强子物理应用的综述见 [24]。

== 15.3 自发对称破缺的拓扑方面

我们已在多个场合遇到 NG 玻色子 EFT 的各种拓扑方面。下面将推广先前的一些观察,并添加新的有趣物理。

*拓扑缺陷与孤子*　拓扑缺陷分类是拓扑在物理中的第一个主要应用;相关数学导论见 [25]。回忆陪集空间 $G\/H$ 可视为具有 SSB 的理论的真空流形,其点指示基态中序参量的可能取值。缺陷是取值于 $G\/H$ 的序参量的非均匀构型,它在空间某子维区域奇异。点缺陷与线缺陷的简单例子见图 15.1。缺陷的存在可由远离奇点的序参量性质确定。因此 $RR^d$ 中 $p$ 维缺陷可被拓扑为球面 $S^(d-p-1)$ 的 $(d-p-1)$ 维超曲面 $Sigma_(d-p-1)$ 包围。缺陷等价类随后可通过研究映射 $S^(d-p-1) -> G\/H$ 确定,它们由同伦群 $pi_(d-p-1)(G\/H)$ 分类。这给缺陷赋予唯一标记:其拓扑荷。例外是畴壁,其在空间中余维为一,把空间分为两半。畴壁因此由两侧序参量取值刻画。基本拓扑缺陷类型综述见表 15.2。

表 15.2 按空间 $RR^d$ 中余维对基本拓扑缺陷的分类。

#tabcap("15.2", [基本拓扑缺陷的分类])
#booktable(columns: 3,
  [缺陷], [维数 $p$], [分类群],
  [畴壁], $d-1$, $pi_0(G\/H) times pi_0(G\/H)$,
  [涡旋], $d-2$, $pi_1(G\/H)$,
  [单极子], $d-3$, $pi_2(G\/H)$,
)

#subhead[例 15.1]

我们在 13.4 节看到畴壁例子。双阱势 (13.78) 在 $phi -> -phi$ 下具有离散 $G tilde.eq ZZ_2$ 对称性。这在其极小破缺到 $H tilde.eq {e}$,因此 $G\/H tilde.eq ZZ_2$,同样 $pi_0(G\/H) tilde.eq ZZ_2$。另一方面,余弦势 (13.80) 有对称群 $G tilde.eq ZZ_2 ⋉ ZZ$。$ZZ_2$ 因子由反演 $phi -> -phi$ 生成,而 $ZZ$ 因子由移位 $phi -> phi + 2 pi v$ 生成。在势的任何极小中,对称性破缺到同构于 $H tilde.eq ZZ_2$ 的子群。因此此情形 $G\/H tilde.eq ZZ$,相应地 $pi_0(G\/H) tilde.eq ZZ$。表 15.2 所示 $pi_0(G\/H) times pi_0(G\/H)$ 的元素对应于在不同极小对之间插值的畴壁解。

关注奇异场构型可能令人惊讶;若把序参量“抹平”,物理不应改变。然而这只有在把陪集空间 $G\/H$ 嵌入更大序参量流形 $cal(M)$ 的代价下才可能。

#subhead[例 15.2]

考虑 $d=2$ 维超流体。这里序参量 $chevron.l psi chevron.r$ 取值于 $CC$,而真空流形对任意 $chevron.l psi chevron.r != 0$ 为 $G\/H tilde.eq U(1)\/{e} tilde.eq S^1$。超流体中点缺陷(涡旋)由光滑复场 $psi(bold(x))$ 描述。相应拓扑荷是绕数,定义 $pi_1(G\/H) tilde.eq pi_1(S^1) tilde.eq ZZ$ 的元素;另见例 12.4。重要的是,非零绕数由辐角原理([26] 第 7 章)意味着存在点 $bold(x) in RR^2$ 使 $psi(bold(x))=0$:涡旋核。这是我们所说的“奇点”,序参量在该处不能位于真空流形 $G\/H tilde.eq S^1$。

另一个例子,考虑 $d=3$ 维自旋系统,$G\/H tilde.eq S^2$。假设如图 15.1 所示球面 $Sigma_2$ 上,由单位矢量 $bold(n) in S^2$ 表示的序参量处处径向向外。这种自旋构型有时称为刺猬。若现在试图把场延拓到球面内部,不可避免遇到点奇点:单极子。其拓扑荷可能取值由 $pi_2(G\/H) tilde.eq pi_2(S^2) tilde.eq ZZ$ 分类。只有以把自旋构型形变出陪集空间 $G\/H$ 为代价才能避免奇点。自然方式是把 $G\/H tilde.eq S^2$ 嵌入 $RR^3$ 并允许 $bold(n)$ 改变大小。随后可以缩放其大小使在单极子位置为零,从而把 $Sigma_2$ 上刺猬场延拓到内部。

与缺陷相对的是拓扑孤子([25] 第 IX 节)。这些是 $RR^d$ 中处处光滑且取值于 $G\/H$ 的场。非平凡拓扑来自在空间无穷远施加特定边界条件。因此 $p$ 维孤子的场构型要求在远离固定 $p$ 维超曲面 $cal(C)_p subset RR^d$ 处趋于常数。现在考虑与 $cal(C)_p$ “横截”的开超曲面 $Sigma_(d-p)$。边界条件有效地把此超曲面紧化为球面 $S^(d-p)$。因此 $RR^d$ 中 $p$ 维孤子等价类由同伦群 $pi_(d-p)(G\/H)$ 分类。

#subhead[例 15.3]

最简单类型拓扑孤子是 $p=0$。这类孤子可视为在空间所有方向局域的准粒子,通常携带有限能量。横截超曲面 $Sigma_d$ 在此情形是整个空间 $RR^d$。我们已在第 9 章遇到两个例子:QCD 中的斯格明子,对应 $d=3$ 与 $pi_3(G\/H) tilde.eq pi_3(S^3) tilde.eq ZZ$;以及二维铁磁体中的婴儿斯格明子,其 $pi_2(G\/H) tilde.eq pi_2(S^2) tilde.eq ZZ$。后者可容易推广到更高维,只需使场与任何额外坐标无关。因此三维铁磁体中的斯格明子局域到一条线 $cal(C)_1$。其拓扑荷由与 $cal(C)_1$ 横截的二维曲面 $Sigma_2$ 上单位矢量场性质决定。

*作用量中的拓扑项*　我们在 8.1 节看到 NG 玻色子有效拉格朗量中具有单个时间导数的部分可能拓扑非平凡。类似地,9.1 节表明 QCD 低能 EFT 中考虑手征反常的部分本质上是拓扑的。现在推广这些观察,从而发现来自陪集空间 $G\/H$ 拓扑的一大类 NG 玻色子 EFT 贡献。

假设 $G\/H$ 紧致,考虑属于第 $p$ 个 de Rham 上同调群 $H^p(G\/H)$ 中非平凡上同调类的闭 $p$-形式 $omega^((p))$。通过定义 NG 场的映射 $cal(M) -> G\/H$ 把它拉回到 $D$ 维时空 $cal(M)$ 后,它成为 $cal(M)$ 上同样闭的 $p$-形式。现在按 $p$ 与 $D$ 关系有三种可能。若 $p=D$,时空 $p$-形式可直接积分并加到 EFT 作用量中。这称为 $theta$-项。由于其起源于闭 $D$-形式,它在拉格朗日量中只是表面项,因而不影响 EFT 微扰动力学。这就是 $theta$-项在书中完全未出现的原因。若存在,它们对生成泛函贡献相位因子,可能影响理论非微扰物理。

另一个相关可能是 $p=D+1$。此情形 $G\/H$ 上存在局部良定义的 $D$-形式 $omega^((D))$ 使 $dif omega^((D))=omega^((p))$。拉回到时空后,$omega^((D))$ 对拉格朗日量给出在 $G$ 作用下准不变的贡献。这是 Wess–Zumino(WZ) 项。QCD 低能有效拉格朗日量的反常贡献显然属于此类;参见 9.1.4 节。然而 8.1.3 节构造的有效拉格朗日量单时间导数部分 $L_"eff"^((0,1))$ 也属于同一范畴。这里只有 NG 场随时间的变化重要,因此有效 $D=1$,使 $H^2(G\/H)$ 成为相关 de Rham 上同调群。遵循 9.2.4 节推理路线,还可看到此类 WZ 项一般在基态受外场驱动时产生 Berry 相位 [27]。总结见表 15.3。作用量中拓扑 WZ 与 $theta$ 项构造的进一步技术细节见近期研究 [28]。对拓扑项更偏凝聚态的视角见 [29] 第 9 章。

表 15.3 de Rham 上同调群 $H^p(G\/H)$ 生成元的物理解释,取决于它们被拉回到的时空维数 $D$。对 $p<D$,拉回导致时空上的闭 $p$-形式,其 Hodge 对偶是秩 $D-p$ 的恒等守恒张量流。表中流 $J^(mu nu dots.c)$ 的秩由指标数表示。

#tabcap("15.3", [de Rham 上同调群生成元的物理解释])
#booktable(columns: 6,
  [维数], [$p=1$], [$p=2$], [$p=3$], [$p=4$], [$p=5$],
  [$D=1$], [$theta$-项], [WZ 项], [–], [–], [–],
  [$D=2$], $J^mu$, [$theta$-项], [WZ 项], [–], [–],
  [$D=3$], $J^(mu nu)$, $J^mu$, [$theta$-项], [WZ 项], [–],
  [$D=4$], $J^(mu nu lambda)$, $J^(mu nu)$, $J^mu$, [$theta$-项], [WZ 项],
)

== 15.4 广义对称性

还需澄清表 15.3 左下角的内容。对 $p<D$,由拉回 $omega^((p))$ 得到的时空 $p$-形式可表为 $(D-p)$-形式 $star J^((D-p))$ 的 Hodge 对偶。形式 $J^((D-p))$ 的余微分消失;参见附录 A.6.5。在平坦时空中,这可按分量写成

#eqn("15.3", $ partial_mu J^(mu nu dots.c) = 0 , $)

其中 $J^(mu nu dots.c)$ 在其所有指标上完全反对称。方程 (15.3) 不过是具有秩 $D-p$ 张量流的局域守恒律。它在经典层面编码一种广义对称性。这种(及其他)守恒律推广在过去十年备受关注。感兴趣的读者可在例如 [30–32] 找到全面导论。

在 NG 玻色子 EFT 背景中,恒等守恒流 $J^(mu nu dots.c)$ 给我们计算 15.3 节分类的缺陷与孤子拓扑荷的工具。数学上,这基于通过 Hurewicz 定理(见附录 A.8.2)$G\/H$ 的同伦群与 de Rham 上同调群之间的对应。物理上,守恒律 (15.3) 提示存在守恒荷,通过把时间分量 $J^(0 r s dots.c)$ 在空间超曲面上积分得到。对静态缺陷或孤子,最容易的是直接把 $omega^((p))$ 拉回到空间 $RR^d$ 并在其中表为 $star J^((d-p))$。$(d-p)$-形式 $J^((d-p))$ 是我们拓扑荷的密度。拓扑荷本身通过在 $RR^d$ 中有效闭 $p$ 维曲面 $Sigma_p$ 上积分得到,

#eqn("15.4", $ Q(Sigma_p) equiv integral_(Sigma_p) star J^((d-p)) . $)

$Sigma_p$ 为闭保证 $Q(Sigma_p)$ 取值在曲面光滑形变下不变。依情况不同,(15.4) 表示由 $Sigma_p$ 包围的 $(d-p-1)$ 维缺陷的拓扑荷,或与 $Sigma_p$ 相交的 $(d-p)$ 维孤子的拓扑荷。

#subhead[例 15.4]

超流体的陪集空间 $G\/H tilde.eq U(1) tilde.eq S^1$ 具有非平凡第一 de Rham 上同调群 $H^1(G\/H) tilde.eq RR$。把其生成元拉回到空间并在闭圈 $Sigma_1$ 上积分定义 $(d-2)$ 维缺陷即涡旋的绕数。铁磁与反铁磁的陪集空间 $G\/H tilde.eq S U(2)\/U(1) tilde.eq S^2$ 具有非平凡第二 de Rham 上同调群 $H^2(G\/H) tilde.eq RR$。把其生成元拉回到 $RR^2$ 并在整个平面 $Sigma_2=RR^2$ 上积分定义 0 维孤子即婴儿斯格明子的荷。

目前讨论的所有 (15.3) 型守恒律都是演生的。即它们的存在来自陪集空间 $G\/H$ 的拓扑,后者本身参数化我们所开始对称性的破缺。不过还有广义守恒律的其他重要例子。例如无物质时 Maxwell 方程取秩二守恒律形式 $partial_mu F^(mu nu)=0$。此情形由闭空间曲面上的积分得到的荷 (15.4) 正是通过该曲面的电通量。“缺陷”是曲面所包围的局域电荷。有趣的是,电动力学广义对称性的自发破缺是光子无质量的终极原因。这把我们带回全书开头:我们始终被 NG 玻色子的海洋包围,即声与光。想知道 NG 玻色子分为 A 型与 B 型是否也适用于广义对称性的读者会高兴地得知确实如此。广义对称性的 NG 玻色子分类与计数讨论见 [33];光子耦合到特定类型物质表现为 B 型 NG 模式的系统非平凡例子见 [34]。

#figcetz("15.1", [三维空间中拓扑缺陷及定义其拓扑荷的曲面示例。左面板为点缺陷(单极子),右面板为线缺陷(涡旋)。], fig_15_1())

#heading(level: 2)[参考文献]

#refs[
#ref(1)[P. Gerber, H. Leutwyler, Nucl. Phys. B321, 387 (1989). https://doi.org/10.1016/0550-3213(89)90349-0]
#ref(2)[C.P. Hofmann, Phys. Rev. B65, 094430 (2002). https://doi.org/10.1103/PhysRevB.65.094430]
#ref(3)[J.I. Kapusta, C. Gale, *Finite-Temperature Field Theory: Principles and Applications* (Cambridge University Press, Cambridge, 2006). https://doi.org/10.1017/CBO9780511535130]
#ref(4)[F. Strocchi, *Symmetry Breaking*. Theoretical and Mathematical Physics (Springer Nature Switzerland AG, Cham, 2021). https://doi.org/10.1007/978-3-662-62166-0]
#ref(5)[T. Hayata, Y. Hidaka, Phys. Rev. D91, 056006 (2015). https://doi.org/10.1103/PhysRevD.91.056006]
#ref(6)[M.J. Landry, J. High Energy Phys. 07, 200 (2020). https://doi.org/10.1007/JHEP07(2020)200]
#ref(7)[M. Hongo, S. Kim, T. Noumi, A. Ota, Phys. Rev. D103, 056020 (2021). https://doi.org/10.1103/PhysRevD.103.056020]
#ref(8)[C.O. Akyuz, G. Goon, R. Penco, https://arxiv.org/abs/2306.17232]
#ref(9)[S.R. Coleman, Commun. Math. Phys. 31, 259 (1973). https://doi.org/10.1007/BF01646487]
#ref(10)[T. Griffin, K.T. Grosvenor, P. Hořava, Z. Yan, Commun. Math. Phys. 340, 985 (2015). https://doi.org/10.1007/s00220-015-2461-2]
#ref(11)[T. Griffin, K.T. Grosvenor, P. Hořava, Z. Yan, Phys. Rev. Lett. 115, 241601 (2015). https://doi.org/10.1103/PhysRevLett.115.241601]
#ref(12)[R. Argurio, D. Naegels, A. Pasternak, Phys. Rev. D100, 066002 (2019). https://doi.org/10.1103/PhysRevD.100.066002]
#ref(13)[P.C. Hohenberg, Phys. Rev. 158, 383 (1967). https://doi.org/10.1103/PhysRev.158.383]
#ref(14)[N.D. Mermin, H. Wagner, Phys. Rev. Lett. 17, 1133 (1966). https://doi.org/10.1103/PhysRevLett.17.1133]
#ref(15)[A. Gelfert, W. Nolting, J. Phys. Condens. Matter 13, R505 (2001). https://doi.org/10.1088/0953-8984/13/27/201]
#ref(16)[P.G. de Gennes, J. Prost, *The Physics of Liquid Crystals* (Clarendon Press, Oxford, 1993)]
#ref(17)[G. Baym, B.L. Friman, G. Grinstein, Nucl. Phys. B210, 193 (1982). https://doi.org/10.1016/0550-3213(82)90239-5]
#ref(18)[F. Wilczek, Phys. Rev. Lett. 109, 160401 (2012). https://doi.org/10.1103/PhysRevLett.109.160401]
#ref(19)[A. Shapere, F. Wilczek, Phys. Rev. Lett. 109, 160402 (2012). https://doi.org/10.1103/PhysRevLett.109.160402]
#ref(20)[P. Bruno, Phys. Rev. Lett. 111, 070402 (2013). https://doi.org/10.1103/PhysRevLett.111.070402]
#ref(21)[H. Watanabe, M. Oshikawa, Phys. Rev. Lett. 114, 251603 (2015). https://doi.org/10.1103/PhysRevLett.114.251603]
#ref(22)[M.P. Zaletel, M. Lukin, C. Monroe, C. Nayak, F. Wilczek, N.Y. Yao, Rev. Mod. Phys. 95, 031001 (2023). https://doi.org/10.1103/RevModPhys.95.031001]
#ref(23)[C. Vafa, E. Witten, Nucl. Phys. B234, 173 (1984). https://doi.org/10.1016/0550-3213(84)90230-X]
#ref(24)[S. Nussinov, M.A. Lampert, Phys. Rept. 362, 193 (2002). https://doi.org/10.1016/S0370-1573(01)00091-6]
#ref(25)[N.D. Mermin, Rev. Mod. Phys. 51, 591 (1979). https://doi.org/10.1103/RevModPhys.51.591]
#ref(26)[T. Needham, *Visual Complex Analysis* (Oxford University Press, Oxford, 1997)]
#ref(27)[H. Watanabe, H. Murayama, Phys. Rev. X4, 031057 (2014). https://doi.org/10.1103/PhysRevX.4.031057]
#ref(28)[J. Davighi, B. Gripaios, J. High Energy Phys. 09, 155 (2018). https://doi.org/10.1007/JHEP09(2018)155]
#ref(29)[A. Altland, B. Simons, *Condensed Matter Field Theory* (Cambridge University Press, Cambridge, 2010). https://doi.org/10.1017/CBO9780511789984]
#ref(30)[P.R.S. Gomes, SciPost Phys. Lect. Notes 74, (2023). https://doi.org/10.21468/SciPostPhysLectNotes.74]
#ref(31)[T.D. Brennan, S. Hong, https://arxiv.org/abs/2306.00912]
#ref(32)[L. Bhardwaj, L.E. Bottini, L. Fraser-Taliente, L. Gladden, D.S.W. Gould, A. Platschorre, H. Tillim, https://arxiv.org/abs/2307.07547]
#ref(33)[Y. Hidaka, Y. Hirono, R. Yokokura, Phys. Rev. Lett. 126, 071601 (2021). https://doi.org/10.1103/PhysRevLett.126.071601]
#ref(34)[N. Sogabe, N. Yamamoto, Phys. Rev. D99, 125003 (2019). https://doi.org/10.1103/PhysRevD.99.125003]
]