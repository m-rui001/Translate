// Front matter: title, copyright, dedication, acknowledgements, reading guide, glossary, abbreviations.

#let glossary-entry(term, refs, sub: false) = block(
  width: 100%,
  above: 0.08em,
  below: 0.08em,
  inset: (left: if sub { 1.8em } else { 0em }),
  {
    set par(first-line-indent: 0em, justify: false)
    set text(size: 9.6pt)
    grid(
      columns: (1fr, auto),
      column-gutter: 1em,
      inset: (x: 0pt, y: 1.8pt),
      text(font: "Noto Sans SC", weight: if sub { "regular" } else { "bold" })[#term],
      text(fill: luma(85))[#refs],
    )
  },
)

#let abbr-row(a, m) = (text(font: "Noto Sans SC", weight: "bold")[#a], m)

#let title-page() = {
  pagebreak(weak: true)
  v(4.2cm)
  align(center)[
    #set par(first-line-indent: 0em, justify: false)
    #text(font: "Noto Sans SC", size: 28pt, weight: "bold")[计算机科学家所需的法律]
    #v(0.5em)
    #text(font: "Noto Sans SC", size: 14pt, fill: luma(70))[Law for Computer Scientists and Other Folk]
    #v(2.2em)
    #text(size: 15pt)[米蕾耶·希尔德布兰特　著]
    #v(0.5em)
    #text(size: 13pt)[坟头草　译]
    #v(3.2em)
    #line(length: 38%, stroke: 0.5pt + luma(150))
    #v(1.2em)
    #text(size: 10pt, fill: luma(90))[牛津大学出版社　2020　|　中文译本]
  ]
  pagebreak(weak: true)
  v(1.2cm)
  [
    #set par(first-line-indent: 0em, justify: false)
    #text(font: "Noto Sans SC", size: 13pt, weight: "bold")[出版信息]
    #v(0.6em)
    #set text(size: 9.4pt)
    原书：Mireille Hildebrandt, *Law for Computer Scientists and Other Folk*, First Edition, Oxford University Press, 2020.

    ISBN 978–0–19–886088–4（平装）、ISBN 978–0–19–886087–7（精装）。

    原书为开放获取出版物，依 Creative Commons Attribution – Non Commercial – No Derivatives 4.0 International（CC BY-NC-ND 4.0）许可发布，https://creativecommons.org/licenses/by-nc-nd/4.0/。

    中文译本由坟头草翻译，仅供学习与研究交流；原书著作权归作者及出版者所有。
  ]
  pagebreak(weak: true)
  v(7.5cm)
  align(center)[
    #set par(first-line-indent: 0em, justify: false)
    #text(size: 12pt)[献给唐·伊德（Don Ihde）]
  ]
  pagebreak(weak: true)
}

#let acknowledgements() = {
  counter(footnote).update(0)
  heading(level: 1, outlined: true, bookmarked: true)[致谢]
  [
    2003年，巴特·雅各布斯（Bart Jacobs）以“法治之下的计算机”为题发表其数字安全教授就职演讲。自那以后，荷兰奈梅亨拉德堡德大学（Radboud University）的计算与信息科学研究所（iCIS）在将法律教育融入计算机科学课程方面发挥了引领作用。自2011年我被任命为“智能环境、数据保护与法治”教授以来，我有幸向计算机科学硕士生讲授法律。

    这是一段非常富有成效的经历，我发现计算机科学专业的学生对法律的基础语法和词汇、对法治的架构异常开放。我深深感激我所遇到的卓越、所提出的有趣问题以及学生提交的高质量作业和论文。我在2018年秋季讲授2018—19学年课程期间撰写了各章草稿（并在2019年底的文字编辑过程中补充了一些更新）。其中两名学生阿尼克·登·特林（Aniek den Teuling）和鲁本·艾克伦伯格（Ruben Eijkelenberg）提供了重要而广泛的反馈。

    本书是对八年来向计算机科学硕士生讲授法律课程的总结，我相信我的新同事弗雷德里克·泽德芬·博尔赫修斯（Frederik Zuiderveen Borgesius）也会在教学中发现类似的知识愉悦。由于我获得了欧洲研究委员会（ERC）的“高级资助”，用于我关于“计算法时代作为人而计数”（COHUBICOL）的研究项目，我正在退出教学以专注于研究。我很高兴自己不知怎么竟找到了时间，将这门课程转化为一本书，融合了教科书与学术探究两种体裁，这与COHUBICOL项目的核心理念高度一致；正是该项目使我能够以开放获取方式与牛津大学出版社（OUP）出版本书。

    COHUBICOL也让我有幸与我们的协调员伊琳娜·巴拉柳克（Irina Baraliuc）共事，她在将草稿手稿通过MIT的pubpub软件上线以进行公开评审的过程中创造了奇迹。#footnote[由欧洲研究委员会（ERC）在欧盟“地平线2020”研究与创新计划下资助（资助协议编号788734）。见 http://www.cohubicol.com。]#footnote[https://lawforcomputerscientists.pubpub.org。]

    我要为牛津大学出版社的亚历克斯·弗拉赫（Alex Flach）鼓掌，他提议与MIT合作将这份草稿上线公开评审，使我能够接触到比那些为本书出版背书的一流匿名审稿人更广泛的社群（希望他们会喜欢最后一章，该章处理了他们的一些评论）。

    公开评审带来了尖锐而详细的评论（在线上、通过电子邮件以及在喝咖啡时），使我能够从非欧盟的视角阅读文本（提醒我不同的术语，例如美国话语中的“法律权力”而非欧洲大陆话语中的“法律权限”），揭示空白（指出我没有讨论权利概念，或者没有明确将宪法列为法律渊源），发现错误（我的一个学生敏锐地指出一个“和”应当是“或”，从而精确指出一个实际上是选择性法律条件的累积性法律条件），以及只读某一章的非法学读者常见的误解（例如将网络犯罪与网络安全混淆，或将版权侵权的私法责任与网络犯罪混淆）。许多暖心的回应也通过推特传来，在线版本被誉为一项急需且期待已久的资源，填补了一项空白，希望它将有助于增进法律与计算机科学之间的理解。特别是关于封闭、比较法律与伦理并讨论其关系与互动的最后一章，似乎激发了想象力。

    非常感谢我的主要单位布鲁塞尔自由大学（Vrije Universiteit Brussels）的“法律、科学、技术与社会”（LSTS）研究小组，它以独特的方式同时聚焦于实证法和法律理论的研究。我的长期同事塞尔日·古特维尔特（Serge Gutwirth）和保罗·德·赫特（Paul de Hert）以无数方式引领这个研究小组，培养学术独立，同时承认研究始终是一种与他人合作完成的实践，无论是面对面还是通过阅读（这产生了蒙田所说的“内心独白”，尽管“内心对话”甚至“内心多声对话”似乎更贴切）。

    承载我走到今天的智识肩膀，即便不是博尔赫斯的图书馆，也足以填满一个宇宙：律师、法哲学家、技术哲学家和计算机科学家。然而，要真正理解法律及其与书面和印刷文本技术的基础关系，人们应当“仅仅”阅读判例法。仅仅沉浸于例如欧盟法院或欧洲人权法院的复杂推理之中，就会使人们对那些必须跨越各国法域进行思考、同时解决基本权利与自由、公共利益、私人利益、法律确定性、正义与法律工具性之间高度复杂互动的人产生钦佩。我希望本书将有助于更好地理解法律在数据与代码驱动环境领域中的作用，其基础是对法律的目标、运作与限度的恰当理解。

    然而，本书献给唐·伊德（Don Ihde），美国技术哲学之父，他对“我们发明技术时技术如何重新发明我们”的理解，对于更好地把握我们新的代码与数据驱动生活世界的假定与意涵至关重要——即使这可能并非他的主要关注点。唐深深启发了我对计算机科学家所开发系统的欣赏，以及探究这些系统如何同时影响法律与法治的必要性。

    #v(0.6em)
    #align(right)[米蕾耶·希尔德布兰特\
    2019年9月\
    布鲁塞尔]
  ]
  pagebreak(weak: true)
}

#let reading-guide() = {
  heading(level: 1, outlined: true, bookmarked: true)[阅读指南]
  [
    由于本书既是一部教科书，也是一篇向计算机科学家（及其他民众）介绍法律的论说文，因此似乎需要对如何阅读本书略作指引。

    请注意，本书并非试图把计算机科学家变成律师，也不声称完备。它呈现的是法律与法治如何保护对宪政民主至关重要的东西，以及这与计算机科学家和其他民众何以相关。它概述了适用于计算系统开发者以及将此类系统投放市场或以其他方式分享者的法律框架。他们都应当意识到自己的行为可能如何违法以及负有何种义务。在宪政民主中，没有人高于法律。

    对于计算系统的开发者——无论是基于机器学习、区块链还是其他代码——法律知识也至关重要，因为他们的系统将共同决定法律的有效性。如果计算机系统削弱人权的实质内容或使法律救济失效，它们就削弱了人的能动性，甚至可能摧毁宪政民主的架构。然而，在那发生之前，我们应当预期法院和立法机关会介入。这是另一个理由，要求我们敏锐关注法律如何运作，以及计算系统如何能够通过保护基本权利与自由的实质内容来维护民主与法治。

    本书应作为整体来阅读，因为法律是一种架构，只有把握整体与部分（包括它们之间的摩擦）才能恰当理解。

    然而，

    - 对理论不感兴趣的读者可以跳过第一章，甚至第二章；
    - 在阅读他们认为相关的部分时，会回头参照这些章节的相关性（电子书中支持交叉引用）；
    - 第十一章是一章附赠内容，针对伦理与代码的复杂之处以及它们如何与法律互动（可与第二章一起阅读）。

    首先，请查阅术语表，它将法律的基础概念与使用这些概念的章节联系起来。遵循维特根斯坦，这些概念的解释“栖居”于律师使用它们的方式之中。因此，术语表有助于恰当理解它们的含义，而不是以（可形式化的）定义草草收场。

    为保持本书的教科书性质，脚注较少，仅用于引用相关法律渊源（制定法、判例法、条约）或网站。每章末尾都有一组简明的经典参考文献，以便进一步阅读。

    我祝愿读者获得乐趣、愉悦与洞见。理解法律往往像解谜，同时又能瞥见我们如何组织基础性的选择架构。
  ]
  pagebreak(weak: true)
}

#let glossary() = {
  heading(level: 1, outlined: true, bookmarked: true)[术语表]
  [
    本术语表梳理本书的概念骨架，向读者提供作为一种特定语言的法律的词汇与语法。

    各术语与引入或以其他方式解释它们的章节相联系。由于主题的复杂性，此处不给出简短定义。要“领会”其含义，读者必须“开采”语境。
  ]
  v(0.4em)
  {
    set par(first-line-indent: 0em)
    glossary-entry([绝对权], [3.1.1])
    glossary-entry([代理（法律）], [9.2])
    glossary-entry([能动性（哲学）], [9])
    glossary-entry([论证], [2.1.3])
    glossary-entry([自动化决定], [10.3.3.3])
    glossary-entry([自主], [])
    glossary-entry([私法], [3.1.2], sub: true)
    glossary-entry([隐私], [5.2.1], sub: true)
    glossary-entry([伦理], [11.1.2], sub: true)
    glossary-entry([区块链], [10.2])
    glossary-entry([依设计], [10.3])
    glossary-entry([权限], [2.1.2.2])
    glossary-entry([同意], [])
    glossary-entry([国际法], [4.2.1], sub: true)
    glossary-entry([GDPR], [5.5.2.5; 5.5.2.7; 5.5.2.8], sub: true)
    glossary-entry([智能合约], [10.2.2; 10.3.3.3], sub: true)
    glossary-entry([知识产权法], [7.1], sub: true)
    glossary-entry([网络犯罪], [6.2.1.3], sub: true)
    glossary-entry([可争议性], [])
    glossary-entry([文本驱动型法律], [1.3; 1.4], sub: true)
    glossary-entry([法律推理], [2.1.3], sub: true)
    glossary-entry([私法], [3.2], sub: true)
    glossary-entry([行政法], [3.3.1.2], sub: true)
    glossary-entry([刑法], [3.3.2.2], sub: true)
    glossary-entry([机器学习], [10.1.3], sub: true)
    glossary-entry([智能合约], [10.2.1], sub: true)
    glossary-entry([自动化决定], [10.3.3.3], sub: true)
    glossary-entry([依设计的法律保护], [10.3.2], sub: true)
    glossary-entry([法律确定性], [11.2.1], sub: true)
    glossary-entry([依设计的公平], [11.3.2], sub: true)
    glossary-entry([合同法], [3.2.2], sub: true)
    glossary-entry([以及智能“合约”], [10.2.2], sub: true)
    glossary-entry([版权], [7])
    glossary-entry([刑事犯罪], [3.3.2.1])
    glossary-entry([刑事诉讼程序], [3.3.2.2])
    glossary-entry([网络犯罪], [6])
    glossary-entry([网络安全], [])
    glossary-entry([与隐私], [5.2], sub: true)
    glossary-entry([CIA], [6.1], sub: true)
    glossary-entry([欧盟法], [6.3], sub: true)
    glossary-entry([默认法], [3.1.2])
    glossary-entry([指令（欧盟）], [4.3.2])
    glossary-entry([歧视], [11.3])
    glossary-entry([分布式账本技术], [10.2])
    glossary-entry([二元论（国际法中）], [4.2])
    glossary-entry([伦理], [])
    glossary-entry([功利主义], [11.1.1], sub: true)
    glossary-entry([道义论伦理], [11.1.2], sub: true)
    glossary-entry([德性伦理], [11.1.3], sub: true)
    glossary-entry([实用主义伦理], [11.1.4], sub: true)
    glossary-entry([可解释性（技术上的）], [10.1.3])
    glossary-entry([公平], [])
    glossary-entry([GDPR], [5.5.2.6], sub: true)
    glossary-entry([伦理], [11.1.2], sub: true)
    glossary-entry([依设计], [11.3], sub: true)
    glossary-entry([形式化], [11.3.1])
    glossary-entry([哈特], [2.2.1])
    glossary-entry([横向效力], [5.3.1])
    glossary-entry([人权法], [5.1])
    glossary-entry([信息与通信基础设施（ICI）], [1.3])
    glossary-entry([不可计算性], [11.1.3])
    glossary-entry([工具性（法律的）], [2.2.2; 11.2])
    glossary-entry([知识产权], [7])
    glossary-entry([国际法], [4])
    glossary-entry([解释（法律）], [2.1])
    glossary-entry([文本驱动型法律], [1.3; 1.4], sub: true)
    glossary-entry([可解释机器学习], [10.1.3], sub: true)
    glossary-entry([分布式账本技术中的解释], [10.2], sub: true)
    glossary-entry([依设计的法律保护中的解释], [10.3], sub: true)
    glossary-entry([管辖权], [4.1])
    glossary-entry([正义], [])
    glossary-entry([作为公平的正义], [11.1.2; 11.2.1], sub: true)
    glossary-entry([作为平等的正义], [2.2.2], sub: true)
    glossary-entry([合法性], [])
    glossary-entry([行政法], [3.3.1.2], sub: true)
    glossary-entry([刑法], [3.3.2.2], sub: true)
    glossary-entry([GDPR], [5.5.2.6; 5.5.2.7], sub: true)
    glossary-entry([依设计的法律], [10.3.1])
    glossary-entry([法律确定性], [2.2.2; 11.2.1])
    glossary-entry([私法中的法律确定性], [3.1.2], sub: true)
    glossary-entry([侵权法中的法律确定性], [3.2.3], sub: true)
    glossary-entry([行政法中的法律确定性], [3.3.1], sub: true)
    glossary-entry([刑法中的法律确定性], [3.3.2], sub: true)
    glossary-entry([智能合约中的法律确定性], [10.2.1], sub: true)
    glossary-entry([参见伦理], [11.1.5], sub: true)
    glossary-entry([依设计], [11.3.1], sub: true)
    glossary-entry([法律的“实证性”], [2.2.2], sub: true)
    glossary-entry([法律条件], [2.1.3])
    glossary-entry([法律效果], [2.1.3])
    glossary-entry([法律客体], [3.1.1])
    glossary-entry([法律人格], [9])
    glossary-entry([法律保护], [])
    glossary-entry([在线生活世界中], [1.5], sub: true)
    glossary-entry([欧洲人权法院], [5.3.5], sub: true)
    glossary-entry([欧盟法院], [4.3.3], sub: true)
    glossary-entry([依设计的法律保护], [10.3.2], sub: true)
    glossary-entry([法律推理], [2.1.3], sub: true)
    glossary-entry([法律救济], [])
    glossary-entry([私法与公法中], [3.1.2], sub: true)
    glossary-entry([行政法中], [3.3.1.2], sub: true)
    glossary-entry([隐私侵害], [5.4.3], sub: true)
    glossary-entry([智能合约], [10.2.1], sub: true)
    glossary-entry([依设计的法律], [10.3.1], sub: true)
    glossary-entry([法律主体性], [9.1])
    glossary-entry([合法性原则], [])
    glossary-entry([私法与公法中], [3.1.2], sub: true)
    glossary-entry([私法与刑法中], [3.1.3], sub: true)
    glossary-entry([宪法中], [3.3.1.1], sub: true)
    glossary-entry([行政法中], [3.3.1.2], sub: true)
    glossary-entry([刑法中], [3.3.2], sub: true)
    glossary-entry([国际法中], [4.4], sub: true)
    glossary-entry([正当利益], [])
    glossary-entry([法律依据], [5.5.2.5], sub: true)
    glossary-entry([数据保护影响评估（DPIA）], [10.3.3.1], sub: true)
    glossary-entry([责任], [8])
    glossary-entry([机器学习（ML）], [10.1])
    glossary-entry([机器学习中的偏差], [11.3.2.1], sub: true)
    glossary-entry([强行法], [3.1.2])
    glossary-entry([微观定向], [10.1])
    glossary-entry([一元论（国际法中）], [4.2.2])
    glossary-entry([必要性], [])
    glossary-entry([人权法], [5.3.4; 5.3.5], sub: true)
    glossary-entry([GDPR], [4.3.3; 5.5.2.5; 5.5.2.6], sub: true)
    glossary-entry([客观法], [3.1.3], sub: true)
    glossary-entry([义务], [])
    glossary-entry([法律义务（法律渊源）], [2.1.1], sub: true)
    glossary-entry([法律义务（法律规则的性质）], [2.2.1], sub: true)
    glossary-entry([道德义务（道义论）], [11.1.2], sub: true)
    glossary-entry([在线生活], [1.4; 1.6.3; 11.1])
    glossary-entry([实证法], [1; 1.4; 1.5])
    glossary-entry([法律的“实证性”或“实在性”], [2.2.2])
    glossary-entry([相称性检验], [])
    glossary-entry([《欧洲人权公约》], [5.3.4], sub: true)
    glossary-entry([警方访问], [6.2.2.1], sub: true)
    glossary-entry([作为平衡检验], [6.2.2.2], sub: true)
    glossary-entry([目的限制], [5.5.2.6])
    glossary-entry([拉德布鲁赫], [2.2.2])
    glossary-entry([规制], [10.2.3])
    glossary-entry([欧盟条例], [4.3.2], sub: true)
    glossary-entry([技术规制], [10.3], sub: true)
    glossary-entry([相对权], [3.1.1])
    glossary-entry([代表], [9.2])
    glossary-entry([权利], [2.1.2.2])
    glossary-entry([规则], [])
    glossary-entry([初级规则], [2.2.1], sub: true)
    glossary-entry([次级规则], [2.2.1], sub: true)
    glossary-entry([法治], [2.2])
    glossary-entry([安全／保障], [])
    glossary-entry([数字安全], [5.2; 6.1], sub: true)
    glossary-entry([公共安全], [5.3.5], sub: true)
    glossary-entry([敏感数据], [5.5.2.8])
    glossary-entry([智能合约], [10.2])
    glossary-entry([智能规制], [10.2])
    glossary-entry([法律渊源], [2.1.1])
    glossary-entry([主权], [4.1.2])
    glossary-entry([主观权利], [3.1.3])
    glossary-entry([权利（见“权利”条）], [])
    glossary-entry([文本驱动型法律], [1.4])
    glossary-entry([侵权法], [8])
    glossary-entry([透明度], [])
    glossary-entry([宪政民主中], [2.2], sub: true)
    glossary-entry([数据保护法中], [5.4.1], sub: true)
    glossary-entry([GDPR], [5.5.2.6], sub: true)
    glossary-entry([微观定向], [10.1.3], sub: true)
    glossary-entry([智能合约], [10.2.1], sub: true)
    glossary-entry([无效（智能合约）], [10.2.2])
    glossary-entry([沃尔德伦], [4.4; 6.2.2.2])
    glossary-entry([成文法], [1.4; 2.1])
  }
  pagebreak(weak: true)
}

#let abbreviations() = {
  heading(level: 1, outlined: true, bookmarked: true)[缩略语表]
  [
    下表保留原书英文缩略语，并给出中文释义，以便阅读。
  ]
  v(0.5em)
  let rows = (
    ("AG", "总法务官（Advocate General）"),
    ("CC", "《民法典》（Civil Code）"),
    ("CFREU", "《欧盟基本权利宪章》"),
    ("CI", "情境完整性（contextual integrity）"),
    ("CIA", "保密性、完整性、可用性"),
    ("CJEU", "欧盟法院"),
    ("CoE", "欧洲委员会"),
    ("COMPAS", "替代性制裁的矫正罪犯管理画像"),
    ("DDOS", "分布式拒绝服务"),
    ("DLTs", "分布式账本技术"),
    ("DPbDD", "依默认或依设计的数据保护"),
    ("DPD", "《数据保护指令》"),
    ("DPIA", "数据保护影响评估"),
    ("DPO", "数据保护官"),
    ("DRM", "数字版权管理"),
    ("EC", "欧盟委员会"),
    ("ECHR", "《欧洲人权公约》"),
    ("ECSC", "欧洲煤钢共同体"),
    ("ECtHR", "欧洲人权法院"),
    ("EDPB", "欧洲数据保护委员会"),
    ("EEC", "欧洲经济共同体"),
    ("EP", "欧洲议会"),
    ("ePD", "《电子隐私指令》"),
    ("EU", "欧盟"),
    ("FIPs", "公平信息原则"),
    ("FSF", "自由软件基金会"),
    ("FTC", "联邦贸易委员会"),
    ("GCC", "德国宪法法院"),
    ("GDPR", "《通用数据保护条例》（欧盟）"),
    ("GPL", "通用公共许可证"),
    ("ICCPR", "《公民权利和政治权利国际公约》"),
    ("ICI", "信息与通信基础设施"),
    ("iCIS", "计算与信息科学研究所"),
    ("ICJ", "国际法院"),
    ("ICS", "工业控制系统"),
    ("ICT", "信息与通信技术"),
    ("iot", "物联网"),
    ("IP", "知识产权"),
    ("IPL", "国际私法"),
    ("ISPs", "互联网服务提供商"),
    ("LbD", "依设计的法律"),
    ("LPbD", "依设计的法律保护"),
    ("ML", "机器学习"),
    ("MLATs", "相互法律协助条约"),
    ("MSs", "成员国"),
    ("NCC", "《荷兰刑法典》"),
    ("NCCP", "《荷兰刑事诉讼法典》"),
    ("NGOs", "非政府组织"),
    ("OECD", "经济合作与发展组织"),
    ("OS", "操作系统"),
    ("OSI", "开源倡议"),
    ("PCIJ", "常设国际法院"),
    ("PDPD", "《警方数据保护指令》"),
    ("PII", "个人可识别信息"),
    ("PSR", "判前调查报告"),
    ("RIPA", "《2000年调查权力规制法》"),
    ("SARs", "数据主体访问请求"),
    ("TEU", "《欧盟条约》"),
    ("TFEU", "《欧盟运行条约》"),
    ("TRIPs Agreement", "《与贸易有关的知识产权协定》"),
    ("UN", "联合国"),
    ("WTO", "世界贸易组织"),
  )
  {
    set par(first-line-indent: 0em, justify: false)
    set text(size: 9.4pt)
    for (a, m) in rows {
      grid(
        columns: (5.4em, 1fr),
        column-gutter: 0.6em,
        inset: (y: 2.4pt),
        text(font: "Noto Sans SC", weight: "bold")[#a],
        m,
      )
    }
  }
  pagebreak(weak: true)
}

#let toc-page() = {
  heading(level: 1, outlined: false, bookmarked: false)[目录]
  outline(title: none, depth: 5, indent: auto)
  pagebreak(weak: true)
}
