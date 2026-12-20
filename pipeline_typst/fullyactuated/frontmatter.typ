#import "template.typ": *

// 前置部分（扉页、版权、前言、目录、作者简介、符号表）

#align(center)[#text(size: 14pt, weight: "bold")[版权信息]]

#block[#set par(first-line-indent: 0pt); Guang-Ren Duan]

#block[#set par(first-line-indent: 0pt); 控制理论与制导技术研究中心，哈尔滨工业大学，中国哈尔滨；广东省全驱系统控制理论与技术重点实验室，南方科技大学，中国深圳]

#block[#set par(first-line-indent: 0pt); ISBN 978-981-96-8394-9]

#block[#set par(first-line-indent: 0pt); ISBN 978-981-96-8395-6（电子书）]

#block[#set par(first-line-indent: 0pt); https://doi.org/10.1007/978-981-96-8395-6]

#block[#set par(first-line-indent: 0pt); 本工作得到 Guang-Ren Duan 的支持。]

#block[#set par(first-line-indent: 0pt); © 编者（如适用）与作者 2026。本书为开放获取出版物。]

#block[#set par(first-line-indent: 0pt); 开放获取 本书依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）的条款授权，该协议允许以任何媒介或格式使用、共享、改编、分发和复制，只要您适当署名原作者和来源、提供知识共享许可协议的链接，并说明是否进行了修改。本书中的图片或其他第三方材料均包含在本书的知识共享许可协议中，除非在材料的署名说明中另有说明。如果某材料未包含在本书的知识共享许可协议中，且您的预期使用未获法定法规许可或超出许可使用范围，则您需要直接向版权持有人取得许可。]

#block[#set par(first-line-indent: 0pt); 本出版物中使用的一般描述性名称、注册名称、商标、服务标记等，即使没有明确声明，也不意味着这些名称不受相关保护法律和法规的约束，因此可自由用于一般用途。]

#block[#set par(first-line-indent: 0pt); 出版者、作者和编者可安全地假定，本书中的建议和信息在出版之日被认为是真实和准确的。对于本书所含材料或可能发生的任何错误或遗漏，出版者、作者和编者均不作任何明示或暗示的保证。出版者对于已出版地图中的司法管辖权主张和机构隶属关系保持中立。]

#block[#set par(first-line-indent: 0pt); 本施普林格印记由注册公司 Springer Nature Singapore Pte Ltd. 出版。注册公司地址为：152 Beach Road, \#21-01/04 Gateway East, Singapore 189721, Singapore]

#block[#set par(first-line-indent: 0pt); 处置本产品时，请回收纸张。]

= 前言

== 全驱系统方法的诞生

控制界普遍认为，物理全驱系统（FAS）是一类完美的系统，因为其控制器可以很容易地设计，并且所得闭环系统通常可以做成全局常线性。非全驱系统是指要么是物理欠驱系统（UAS），要么是无法归类为全驱系统或欠驱系统的系统。如果非全驱系统能够以某种方式转换为全驱系统，那么所有非全驱系统的控制设计都可以得到系统性解决。然而，在物理限制下，这一目标并不实际，通常也无法实现。

然而，最近在发现动力系统的数学广义全驱系统模型方面取得的一项重大成就，朝着这一目标迈出了重要里程碑。即，尽管非全驱系统无法转换为物理全驱系统，但它可以转换为数学广义全驱系统。此外，与物理全驱系统一样，数学广义全驱系统的控制也可以很容易地实现。这些事实和逻辑自然地促使作者提出了所谓的全驱系统方法，即基于广义全驱系统模型来解决控制系统设计问题。具体而言，作者于 2020-2021 年通过发表两个系列论文提出了全驱系统方法，第一个系列包含 3 篇论文，于 2020 年发表在 ACTA Automatica Sinica 上，第二个系列包含 10 篇论文，发表在 International Journal of Systems Science 上。

到目前为止，许多研究人员已经加入了全驱系统方法的研究，因此关于这一主题已经有数百篇论文。很高兴看到

#li([•], [#set par(first-line-indent: 0pt); 全驱系统理论与应用国际会议（FASTA）已经举办了四届，最近的一届 FASTA 2025 收到了超过 1000 名参会者；])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 全驱系统理论与应用技术委员会已在中国自动化学会（CAA）和亚洲控制协会（ACA）下成立；])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 到目前为止，许多研究人员已经加入了全驱系统方法的研究，因此关于这一主题已经有数百篇论文。很高兴看到])

#v(0.2em)

所提出的 FAS 方法乍看之下可能容易被误解。它并非处理物理二阶 FAS 的方法，而是聚焦于数学上广义化的 FAS 的方法。随着定义的推广，数学上广义化的 FAS 被证明可作为动力系统的一般模型，最终所谓 FAS 方法自然成为控制系统分析与设计的一般方法论。

== FAS 方法丛书

由于其巨大优势，FAS 方法自出现以来便受到广泛关注。迄今为止，已有数百篇关于 FAS 方法的论文发表，涉及 FAS 理论发展或相应的实际控制应用，包括但不限于无人机、航空航天器、工业机器人与机械臂以及高速列车。这种情况促使我们与 Springer 共同提出以下 FAS 方法丛书：

该丛书隶属于作者发起的全驱系统理论与应用国际会议（FASTA）。

== FAS 方法导论卷

作为上述丛书的一部分，以下 FAS 方法导论卷旨在对 FAS 方法作入门性介绍：

全驱系统方法 $b u l l e t$ 第 I 卷. 全局全驱系统 $b u l l e t$ 第 II 卷. 子全驱系统 $b u l l e t$ 第 III 卷. 单向连接 FAS $b u l l e t$–

这些导论卷期望为初学者提供最佳且最容易的入门途径，帮助控制科学家提升其深度和广度

本卷第 I 卷聚焦全局 FAS，为 FAS 方法提供基本思想和更基础的方案。非线性控制领域的资深研究人员可能会发现，本卷并未解决状态空间方法未解决的问题，但它确实以更好的方式解决了许多问题。在第二卷和第三卷中将发现，FAS 方法确实能够解决许多状态空间方法无法解决的问题。本卷第 I 卷是一本入门之书，而第二卷和第三卷则供研究人员进一步深入研究。

需要指出，FAS 方法在处理时变和时滞系统方面更为优越。然而，作为 FAS 方法的入门性介绍，目前规划的这些书卷不包含与时滞系统相关的内容。

== 读者对象

本书主要面向两类读者。

首先，由于本书对全驱系统方法进行了全面而系统的介绍，因此可作为控制系统理论与应用领域高年级本科生和研究生某些控制相关课程的主教材或辅助教材，也可能适用于应用数学、机械工程、电气工程和航空航天工程等专业的学生。

其次，本书还可作为控制系统与应用、应用数学、机械工程、电气工程和航空航天工程等领域的研究生、研究人员、科学家、工程师和高校教师的参考书。

== 致谢

我谨对中华人民共和国国家自然科学基金委员会（NSFC）通过基础科学中心项目（批准号 62188101）和重大项目（批准号 61690210）提供的慷慨资助表示衷心感谢。同时，我也要感谢以下几组人员：

#li([•], [#set par(first-line-indent: 0pt); 我的一些已毕业博士生，Xiubo Wang、Weizhen Liu 和 Qin Zhao；])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 我的几位博士后，Ping Li、Ping Wang、Liang Feng 和 Wenshun Lv；])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 我在哈尔滨工业大学的所有在读博士生，特别是 Zhijun Chen、Shiyu Zhang、Lin Liu、Hong Jiang 和 Shunli Li；])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 本书主要面向两类读者。])

#v(0.2em)

他们在建立参考文献数据库和制作图表，或校对书稿方面给予了极大帮助。

借此机会，作者还要向所有在全驱系统方法出现后立即投身于该方法研究的研究人员表示衷心感谢。正是这一庞大研究群体中众多学者和研究人员的积极努力，才使这一非常年轻的学科今天如此繁荣并充满前景。

最后，我要预先感谢所有读者。如果读者能通过电子邮件 g.r.duan\@hit.edu.cn 或 rduangr\@sustech.edu.cn 提供关于所发现任何问题的反馈，我将不胜感激。您的帮助必将使本书今后的任何版本都更加完善。

中国 哈尔滨

Guang-Ren Duan

利益冲突声明

作者声明不存在与本手稿内容相关的竞争利益。

#pagebreak()

#outline(title: [目录], depth: 2)

= 作者简介

Guang-Ren Duan 是 IEEE、IFAC、CAA 和 IET 会士，中国科学院院士。他于1989年在中国哈尔滨工业大学（HIT）获得控制系统科学博士学位。在哈尔滨工业大学完成两年博士后研究后，他于1991年成为哈尔滨工业大学控制系统理论正教授。1996年12月至2002年10月，他访问了英国赫尔大学、谢菲尔德大学以及贝尔法斯特女王大学。他是哈尔滨工业大学控制理论与制导技术研究中心的创始人，现任该中心名誉主任。2021年至2024年，他在中国深圳的南方科技大学（SUSTech）建立了控制科学与工程学科，并担任南方科技大学自动化与智能制造学院院长。

他是六部著作的作者和合著者，并发表了600余篇SCI收录论文，在2025年 Elsevier-Stanford “World’s Top 2% Scientists” 计划中按单年度科学影响力在工业工程与自动化子领域排名第一。他的研究兴趣包括线性和非线性控制。特别是，他于2021年发现了一般动力系统的数学广义全驱系统（FAS）模型，并建立了控制的全驱系统方法。他分别于2022年和与中国自动化学会及亚洲控制协会成立了全驱系统理论与应用（FASTA）技术委员会，以及

他是多项奖项的获得者，包括两项国家自然科学奖、黑龙江省自然科学大奖、中国自动化学会（CAA）科学技术成就奖、中国自动化学会控制理论专业委员会杰出贡献奖，以及由中共中央组织部、中国人事部和中国科学技术部颁发的第四届中国青年科技奖。此外，他发现的FAS方法入选由中华人民共和国教育部组织的2023年度中国高等学校十大科技进展。同时，他是国家自然科学基金基础科学中心项目获得者，并担任国家自然科学基金创新研究群体负责人和中华人民共和国教育部“长江学者”创新团队负责人。他是深圳市工业联合会首席科学家、中华人民共和国教育部科学技术委员会委员，以及中国国务院学位委员会第八届控制科学与工程学科评议组召集人。

= 符号说明

== 与子空间相关的符号

#li([$diameter$], [#set par(first-line-indent: 0pt); 空集])

#v(0.2em)

#li([$bb(R)$], [#set par(first-line-indent: 0pt); 所有实数构成的集合])

#v(0.2em)

#li([$bb(R)^(+)$], [#set par(first-line-indent: 0pt); 所有正实数构成的集合])

#v(0.2em)

#li([$bb(R)^(-)$], [#set par(first-line-indent: 0pt); 所有负实数构成的集合])

#v(0.2em)

#li([$bb(C)$], [#set par(first-line-indent: 0pt); 所有复数构成的集合])

#v(0.2em)

#li([$bb(C)^(+)$], [#set par(first-line-indent: 0pt); 复右半平面])

#v(0.2em)

#li([$bb(C)^(-)$], [#set par(first-line-indent: 0pt); 左半复平面])

#v(0.2em)

#li([$bb(R)^n$], [#set par(first-line-indent: 0pt); 所有 \( n \) 维实向量的集合])

#v(0.2em)

#li([$bb(C)^n$], [#set par(first-line-indent: 0pt); 所有 \( n \) 维复向量的集合])

#v(0.2em)

#li([$bb(R)^(m times n)$], [#set par(first-line-indent: 0pt); 所有维数为 的实矩阵的集合])

#v(0.2em)

#li([$bb(R)^(m times n) [s]$], [#set par(first-line-indent: 0pt); 所有维数为 的实系数多项式矩阵的集合 #parbreak 具有实系数])

#v(0.2em)

#li([$bb(C)^(m times n)$], [#set par(first-line-indent: 0pt); 所有维数为 的复矩阵的集合])

#v(0.2em)

#li([$bb(C)^(m times n) [s]$], [#set par(first-line-indent: 0pt); 所有维数为 的复系数多项式矩阵的集合 #parbreak 具有复系数])

#v(0.2em)

#li([$bb(R)_r^(m times n)$], [#set par(first-line-indent: 0pt); 集合 #parbreak 秩为 r 的实矩阵])

#v(0.2em)

#li([$bb(C)_r^(m times n)$], [#set par(first-line-indent: 0pt); ……的集合 #parbreak 秩为 r 的复矩阵])

#v(0.2em)

#li([$macron(bb(C))^(+)$], [#set par(first-line-indent: 0pt); 闭右半复平面，])

#v(0.2em)

#li([ker(T)], [#set par(first-line-indent: 0pt); 变换或矩阵 T 的核])

#v(0.2em)

#li([Image(T)], [#set par(first-line-indent: 0pt); 变换或矩阵 T 的像])

#v(0.2em)

#li([$upright(Omega)_1 without upright(Omega)_2$], [#set par(first-line-indent: 0pt); 集合的补集 #parbreak 在集合中])

#v(0.2em)

#li([$upright(Omega)_1 times upright(Omega)_2$], [#set par(first-line-indent: 0pt); 集合的直积 #parbreak 与])

#v(0.2em)

== 与向量和矩阵相关的记号

#li([$0_n$], [#set par(first-line-indent: 0pt); 中的零向量])

#v(0.2em)

#li([$0_(m times n)$], [#set par(first-line-indent: 0pt); 中的零矩阵])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 与子空间相关的记号])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); 空集])

#v(0.2em)

#li([•], [#set par(first-line-indent: 0pt); R #parbreak 全体实数构成的集合])

#v(0.2em)

#li([$\( A \)$], [#set par(first-line-indent: 0pt); 具有实系数])

#v(0.2em)

#li([$\( A \)$], [#set par(first-line-indent: 0pt); 所有维数为的复矩阵构成的集合])

#v(0.2em)

#li([$(A)$], [#set par(first-line-indent: 0pt); Cm×n[s]])

#v(0.2em)

#li([$lambda (A)$], [#set par(first-line-indent: 0pt); m × n])

#v(0.2em)

#li([$sigma_i (A)$], [#set par(first-line-indent: 0pt); 像(T)])

#v(0.2em)

#li([$parallel A parallel_2$], [#set par(first-line-indent: 0pt); 集合的直积])

#v(0.2em)

#li([$parallel A parallel_oo$], [#set par(first-line-indent: 0pt); 0n])

#v(0.2em)

#li([$dot.double(x) \( t \)$], [#set par(first-line-indent: 0pt); Rm×n])

#v(0.2em)

== 关系与运算的记号

#li([$arrow.r.double$], [#set par(first-line-indent: 0pt); 蕴含])

#v(0.2em)

#li([$arrow.l.r.double$], [#set par(first-line-indent: 0pt); 当且仅当])

#v(0.2em)

#li([$in$], [#set par(first-line-indent: 0pt); 属于])

#v(0.2em)

#li([$subset$], [#set par(first-line-indent: 0pt); 子集])

#v(0.2em)

#li([$inter$], [#set par(first-line-indent: 0pt); 交集])

#v(0.2em)

#li([$union$], [#set par(first-line-indent: 0pt); 并集])

#v(0.2em)

#li([$forall$], [#set par(first-line-indent: 0pt); 任意选取])

#v(0.2em)

#li([$exists$], [#set par(first-line-indent: 0pt); 存在])

#v(0.2em)

#li([0], [#set par(first-line-indent: 0pt); 适当维数的零矩阵])

#v(0.2em)

#li([$A ⊗ B$], [#set par(first-line-indent: 0pt); $n$ 阶单位矩阵])

#v(0.2em)

#li([$square.filled.medium$], [#set par(first-line-indent: 0pt); diag])

#v(0.2em)

#li([$triangle.filled.small.l$], [#set par(first-line-indent: 0pt); 表示对角元素为……的对角矩阵])

#v(0.2em)

== 缩写

#li([DOF], [#set par(first-line-indent: 0pt); 自由度])

#v(0.2em)

#li([ESA], [#set par(first-line-indent: 0pt); 特征结构配置])

#v(0.2em)

#li([ESO], [#set par(first-line-indent: 0pt); 扩张状态观测器])

#v(0.2em)

#li([FAS], [#set par(first-line-indent: 0pt); 全驱系统])

#v(0.2em)

#li([GSE], [#set par(first-line-indent: 0pt); 广义 Sylvester 方程])

#v(0.2em)

#li([GUA], [#set par(first-line-indent: 0pt); 全局一致渐近])

#v(0.2em)

#li([HOFAS], [#set par(first-line-indent: 0pt); 高阶全驱系统])

#v(0.2em)

#li([LMI], [#set par(first-line-indent: 0pt); 线性矩阵不等式])

#v(0.2em)

#li([LTI], [#set par(first-line-indent: 0pt); 线性时不变])

#v(0.2em)

#li([LTV], [#set par(first-line-indent: 0pt); 线性时变])

#v(0.2em)

#li([MAS], [#set par(first-line-indent: 0pt); 多智能体系统])

#v(0.2em)

#li([MIMO], [#set par(first-line-indent: 0pt); 多输入多输出])

#v(0.2em)

#li([MMO], [#set par(first-line-indent: 0pt); 机动运动目标])

#v(0.2em)

#li([NHS], [#set par(first-line-indent: 0pt); 非完整系统])

#v(0.2em)

#li([PMD], [#set par(first-line-indent: 0pt); 多项式矩阵描述])

#v(0.2em)

#li([PVTOL], [#set par(first-line-indent: 0pt); 平面垂直起降])

#v(0.2em)

#li([RCF], [#set par(first-line-indent: 0pt); 右互质分解])

#v(0.2em)

#li([RoEA], [#set par(first-line-indent: 0pt); 指数吸引域])

#v(0.2em)

#li([SFS], [#set par(first-line-indent: 0pt); 严格反馈系统])

#v(0.2em)

#li([sub-FAS], [#set par(first-line-indent: 0pt); 子全驱系统])

#v(0.2em)

#li([sub-SFS], [#set par(first-line-indent: 0pt); 子严格反馈系统])

#v(0.2em)

#li([UAS], [#set par(first-line-indent: 0pt); 欠驱系统])

#v(0.2em)

#li([UAV], [#set par(first-line-indent: 0pt); 无人机])

#v(0.2em)

#li([UC-FAS], [#set par(first-line-indent: 0pt); 单向连接全驱系统])

#v(0.2em)
