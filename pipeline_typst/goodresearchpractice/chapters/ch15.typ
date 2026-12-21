#import "../template.typ": *
#import "../figures.typ": *

#chap(15, [数据存储])

#byline([Christopher Frederick Isambard Blumzon and Adrian-Tudor Pănescu])

#affil-note(([Abstract], [C. F. I. Blumzon (\*)], [Figshare, London, UK], [e-mail: c.george\@digital-science.com; chris\@figshare.com], [A.-T. Pănescu], [Figshare, London, UK], [“Gheorghe Asachi” Technical University of Iași, Iași, Romania], [e-mail: tudor\@figshare.com],))

#chap-outline((([1], [引言]), ([2], [数据存储系统]), ([2.1], [存储的类型]), ([2.2], [存储系统的特征]), ([2.3], [数据文件格式]), ([2.4], [数据集结构与组织]), ([3], [元数据：描述数据的数据]), ([3.1], [唯一且持久的标识符]), ([3.2], [FAIR 原则]), ([4], [数据存储的法律层面]), ([4.1], [研究数据的匿名化]), ([4.2], [需要考虑的法律框架]), ([4.3], [许可]), ([4.4], [区块链：满足法律要求的技术解决方案]), ([5], [研究数据存储库与工具概览]), ([5.1], [存储库]),))

尽管研究数据已成为学术事业不可或缺的组成部分，但仍有诸多

挑战阻碍着其开发、管理与传播。本章

沿着研究数据的生命周期展开，考察从存储与保存到共享与法律因素等各个方面。

本章既对当前生态系统作了广泛概述，也明确指出了构成

现代研究共享实践的各个要素，例如元数据创建、FAIR 原则、

标识符、知识共享（Creative Commons）许可及各种仓储选项。

此外，本章还讨论了影响数据共享的强制性要求与法规，

以及应对其复杂性的可能技术手段，

例如区块链系统。

性，例如区块链系统。

#kw-line[区块链 · FAIR · 标识符 · 许可 · 元数据 · 保存 · 仓储 · 可重复性 · 存储]

#sec("1", [引言])

科学研究的演进近来受到所谓可重复性危机的影响，这一现象因多项未能重复先前结果的研究而受到关注（参见，例如 Eklund et al. 2016; Phillips 2017）。这凸显了公开以期刊、文章和会议论文等较传统媒介发表的研究所依据的研究数据的必要性，资助机构（European Commission 2017; National Institutes of Health 2018）和出版业（Elsevier 2018; Springer Nature 2018）都迅速对此提出了强制要求。

这使学术传播的主要参与者——研究人员——处于一种既有趣味又可能颇为艰难的境地。尽管公开数据的必要性无可争议——尤其是当数据由公共资助的研究产生或具有重大影响时——但仍存在诸多挑战，因为技术、法律或社会环境均未为这一前景做好充分准备。

在 2017 年一项针对 Springer Nature 和 Wiley 作者的研究中，不到一半的受访者报告经常共享研究数据，超过 30% 的受访者很少或从不共享（Digital Science 2017）。已经确定了缺乏共享的各种原因，从缺乏经验、技术知识或时间，到害怕蒙羞（如果已发表的数据集中发现错误），再到发表结果的竞争（Federer et al. 2015; Youngseek and Zhang 2015）。虽然后者更难克服，需要对整个学术交流领域进行深刻变革，但更实际的方面可以通过技术手段或专门的指导来解决。

本章试图对涵盖研究数据共享的所有组成部分进行高层面的概述，同时详细说明一些更重要的方面，如存储、元数据或数据匿名化。

#sec("2", [数据存储系统])

虽然数据存储的历史与计算机的历史密切相关，但研究数据带来了若干新的独特挑战，尤其是在持久性和隐私方面。通常大多数技术细节将由专业技术人员处理，但对各种选项的内部运作、优势和局限性获得基本了解，有助于制定针对每个研究项目、社区或学科领域需求定制的数据管理计划。

#subsec("2.1", [存储的类型])

需要考虑的存储首要方面是实际介质和所采用的技术；目前，最普遍的选项是：

#glist([磁性（硬盘驱动器（HDD）、磁带）：利用特殊表面的磁化模式存储数据。], [光学（光盘、蓝光盘）：数据存储在圆形表面的形变中，在激光二极管照射时可被读取。], [半导体：使用基于半导体的集成电路存储数据。虽然传统上这类技术用于易失性存储（与磁性或光学存储不同，如果不供电，数据就会丢失），但如今消费级计算机中已包含所谓的固态硬盘（SSD），提供了一种非易失性选项，其访问速度优于磁性存储介质。])

在考虑这些选项时，需要考虑各种方面，如便利性、成本和可靠性。例如，虽然磁带驱动器往往比硬盘便宜（2016 年的一项分析确定 1 GB 磁带存储成本为 0.02 美元，而 HDD 为 0.033 美元（Coughlin 2016）），但其数据检索速度慢，且需要专用硬件。

在考虑科学数据时，可靠性是最重要的方面之一，因为信息丢失可能导致延误甚至实验失败。虽然在固态硬盘的早期，其故障率高于 HDD 同类产品，但 2016 年的一项研究将其置于相当甚至更低的水平；不到 2% 的 SSD 在其使用第一年发生故障（Schroeder et al. 2016）。可靠性还可以由品牌和型号决定；Klein（2017）确定平均年故障率为 1.94%，但某一型号最高超过 14%。由于没有任何技术能提供关于可靠性的绝对保证，因此需要考虑其他保护机制，如备份，将在下一节讨论。

#subsec("2.2", [存储系统的特征])

大多数情况下，存储数据的底层技术对学术与科学研究的关联可能较小，但在选择解决方案时，其他特性可能发挥重要作用。

数据存储的位置是首先考虑的方面。将数据存储在本地机器上是有利的，因为研究者可以快速访问数据，但在尝试与更大的团队共享数据时可能会遇到障碍，而且还需要该机器的所有者完全负责数据的保存。

由机构层面管理的存储设施，如存储区域网络（SAN）系统，将管理数据存储的负担从单个研究者转移到专业人员身上，从而提供更高的可靠性，并增强在同侪之间共享数据的可能性。

最后，数据可以异地存储在专业设施中；这种模式随着云系统（如 Amazon Web Services、Microsoft Azure 或 Google Cloud Platform）的出现而变得突出，并在可靠性、可扩展性和可访问性方面具有优势。当单个研究者或机构不具备管理存储解决方案所需的资源、需要存储大量数据，或需要在庞大的合作者网络中共享数据时，可能更倾向于采用这种模式。与此同时，还需要考虑隐私和法律方面的影响，因为存储通常由第三方处理；关于这一点的更深入讨论，见第 4 节。值得注意的是，云部署也可以由政府机构或类似的官方实体管理，这缓解了部分法律问题（例如，澳大利亚国家研究数据存储服务为澳大利亚的研究者提供此类设施，包括存储临床试验数据集等敏感数据（Australian Research Data Commons 2018））。

从技术角度来看，存储解决方案的选择需要考虑以下方面：

#glist([冗余：如前所述，没有任何存储系统能够保证无故障运行，因此重要的是将数据复制并同时存储在不同的系统上。副本数量越多、分布越广，数据持久保存的保障就越高。], [持久性与保存：仅仅将数据存储在某种介质上，并不能保证随着时间推移它不会变得无法访问。例如，磁带驱动器和硬盘都可能退磁，从而损坏所存储的数据。这种现象通常被称为位衰减。因此，需要定期检测数据，并在出现问题时进行修复。一种常用的检测问题的方法是使用所谓的校验和，即数据文件的指纹，只要 1 个字节的值发生变化，指纹就会改变。如果检测到某个文件发生了变化，通常会用冗余副本替换它。], [转换：随着技术的发展，存储数据的方法也在演进，这同时也会导致旧方法被淘汰；例如，尽管软盘几年前还随处可见，如今却已很少使用。存储和归档系统需要考虑到这一点，将数据迁移以适应当前的技术要求，同时确保其内容在语义上不被修改。])

当然，对各项要求的侧重取决于底层数据的特点；例如，对于原始数据，转换方面可能不太相关，因为它并不是数据的最终考量形式，但由于其作为研究产出物而单独存在，冗余性可能发挥更重要的作用。

#subsec("2.3", [数据文件格式])

研究数据的文件格式甚至结构与组织方式，通常由产生这些数据的各种实验室仪器和软件所限定。不过，对原始输出进行转换可能是有益的，以确保其长期持久保存、易于使用，并便于他人使用这些数据开展工作。

尽管在文件格式方面并不存在万能的解决方案，但仍有一些考量因素有助于选择正确的方案。第一个问题是选择专有格式还是开源格式。专有格式会给需要访问数据文件的其他协作者造成障碍，因为读取和修改这些文件可能需要专用软件甚至硬件许可；例如，用于存储表格数据的 Microsoft Office 格式（如 XLS 和 XLSX 等 Excel 文件）只能由某些应用程序打开，而逗号分隔值（CSV）文件则可以用任何文本编辑器处理。

另一点需要考虑的是格式的标准化；有成熟标准支持的文件格式在数据的可获取性和长期保存方面提供更高的保障，因为此类标准明确规定了数据如何封装与结构化的规则。例如，医学数字成像和通信（DICOM）格式是存储和传输医学信息的事实标准；使用该格式可确保任何实现该标准的系统都能完整读取数据文件。类似地，临床数据交换标准协会（CDISC）（2018）已制定了一系列涵盖整个研究工作流程的标准，如确立数据采集程序的临床数据采集标准协调（CDASH），或作为临床数据组织与格式标准的 SDTM（Study Data Tabulation Model）。作为反例，CSV 格式背后并没有完整的标准，因此可能在结构层面和语义层面都出现特殊情况。

最后，还需考虑对研究生命周期的影响。生成数据文件通常只是研究工作流程的第一步。数据文件需要经过处理、与同行共享，甚至与期刊论文等更

传统的产出物一同发表。尽管数据在整个周期中保持相同格式的可能性极低（已发表的数据很少包含完整的原始数据集），但明智的选择有助于这一过程。

#subsec("2.4", [数据集结构与组织])

另一个重要方面涉及数据集的组织与拆分。尽管单个文件似乎是存储数据集的较简单方法，但当数据集规模增大，且需要处理或传输至其他系统时就会出现问题。类似地，大量文件也可能在导航和理解结构方面造成问题；因此做出选择同样需要是一个知情决策的过程。

首先需要考虑的是数据集的规模。大型实例，尤其是超过 1 TB 的实例，处理起来可能较为困难。例如，考虑通过网络传输如此大的文件的必要性#footnote[即便使用光纤网络连接，传输 1 TB 数据也需要 1 小时以上。]，以及出现的可能性

：连接可能在中途中断；大多数情况下传输需要重新开始，从而白白浪费已付出的努力。在这种情况下，拆分数据集可能是更好的解决方案，因为每个较小的文件都可以单独传输，相互独立，网络问题只会导致重传未发送的文件。许多存储系统都包含所谓的分块文件传输选项，系统会自动将较大的文件拆分为较小的块，使这些块能够在任意时间点独立传输。

在大量文件构成一个数据集的情况下，重要的是描述其整体结构，以便其他应用程序或人类用户能够理解。传统上，文件夹用于对内容进行分类和结构化，但它们可能无法有效地描述全部组织结构，而且某些系统甚至可能不提供这一功能。针对此问题的一种常见解决方案是在数据集中附带描述结构的单独文件，通常称为清单。这些清单最好遵循标准的结构和语义；为此，已建立了 BagIt#footnote[https://tools.ietf.org/html/draft-kunze-bagit-16.] 和元数据编码与传输标准（Metadata Encoding and Transmission Standard，METS）#footnote[https://www.loc.gov/standards/mets/.] 等标准。除结构描述外，

这些文件还可以包含技术信息（例如校验和），从而便利学术工作流程中的其他环节，例如保存。

#sec("3", [元数据：描述数据的数据])

存储研究数据有许多目的，从促进研究重复到使更多假设得以检验。然而，如果只归档数据点，而不提供关于其目的、来源或采集

方法的信息，那么随着时间推移，数据的价值将呈指数级下降，因为如果没有关于其语法和语义的更多信息，其他研究人员和数据作者都将无法重用这些数据。

元数据是关于数据的数据，即为描述对象（无论是实体对象还是数字对象）而创建、存储和共享的信息，它有助于与这些对象进行交互以获取知识（Riley 2017）。元数据可以描述底层数据集的各个方面，通常根据其用途来划分各种属性是有益的。

描述性元数据，例如数据集的标题、创建者或描述，有助于他人找到数据集并获得对其的基本了解。与之相关的通常是许可与权利元数据，它描述了数据可以被共享和重用的合法方式，包括版权声明、权利人和重用条款。

技术元数据通常包含数据文件的信息，例如其格式和大小，可用于跨系统传输和处理数据以及一般性的数据管理。保存元数据通常通过包含有助于确保数据保持可访问和可用的信息（例如校验和或副本替换事件（见第 2.2 节））来增强技术属性。最后，结构元数据描述数据文件的组织方式及其格式。

鉴于其复杂性，生成元数据可能成为一项相当繁重的工作，在某些情况下其复杂度甚至超过底层数据本身。这正是元数据标准化成为强制性要求的原因之一，而标准化主要在三个层面进行。

在结构层面，标准化一方面确保数据集始终附带一组最低限度的属性，另一方面确保存在足够的属性以保证对任何可能的 artefacts 进行恰当描述，无论其来源、学科领域或地理位置如何。目前已开发出多种此类标准，从较为简洁的 DataCite Schema#footnote[https://schema.datacite.org/meta/kernel-4.1/.] 或 Dublin Core Metadata Element Set#footnote[http://dublincore.org/documents/dces/.]，到更为详尽的 MARC21#footnote[https://www.loc.gov/marc/bibliographic/.] 或欧洲通用研究信息格式（Common European Research Information Format, CERIF）#footnote[See https://www.eurocris.org/cerif/main-features-cerif.]。这些标准的使用

可能因学科领域而异（例如，Document, Discover and Interoperate (DDI) 标准针对社会、行为与健康科学中的调查数据（DDI Alliance 2018）），也可能因元数据的主要目的而异（例如，METS 标准比 DataCite schema 更强调技术、保存与结构元数据）。

在语义层面，重点在于确保用于描述数据的语言在研究领域内部及跨领域之间保持一致的可控变化。例如，CRediT 词汇表（CASRAI 2012）定义了

研究活动中涉及的各种角色，Friend of a Friend (FOAF) 确立了用于描述和关联人员、机构及其他实体的术语（Brickley and Miller 2014），而多用途互联网邮件扩展（Multipurpose Internet Mail Extensions, MIME）标准则定义了各种文件格式（Freed Innosoft and Borenstein 1996）。

从标准化的角度考虑的第三点涉及用于存储和传输元数据的格式。可扩展标记语言（Extensible Markup Language, XML）8 是最为流行的格式之一，几乎所有标准都提供

使用它的 schema 和指南。JavaScript 对象表示法（JavaScript Object Notation, JSON）#footnote[https://www.json.org/.]

格式也开始受到青睐，这既归因于它在当今 Web 服务中的普遍性，也归因于某些倡议，例如将其作为事实上的输出格式的 schema.org。

#subsec("3.1", [唯一且持久的标识符])

大多数标准、词汇表和格式所考虑的元数据的一个重要方面涉及标识符的使用。类似于人类的社会保障号码或设备的序列号，就研究数据而言，标识符的目的是唯一且持久地描述数据。在互联网时代，这已成为一项严格的要求，这既是因为需要使资源在数年甚至数十年的时间跨度内保持可访问，无论保存它们的系统在任何一个离散时刻处于何种状态或位于何处，#footnote[与位腐（bit rot）类似，链接腐（link rot）是指网络地址随时间推移而失效的现象，例如由于服务器下线所致。这会对研究产物造成重大问题，因其社会重要性而需要长期保持可用；然而，已有研究证明链接腐在学术资源中普遍存在（Sanderson et al. 2011）。] 也是

因为需要跨系统关联各种资源。因此，研究数据的各种要素开始获得标识符，各种倡议和标准也随之出现。

甚至早在研究数据共享普及之前，书目记录就已获得标识符，例如用于图书的国际标准书号（ISBN）和用于期刊的国际标准连续出版物号（ISSN）。对于研究数据，存档资源键（ARK）和 Handle#footnote[http://handle.net/.] 更为普遍，

因为这些机制便于颁发新的标识符，因而更适合于处理数量更大的已产出记录。

数字对象标识符（Digital Object Identifier，DOI）系统#footnote[https://doi.org.]正迅速成为业界

标准；它建立在 Handle 基础设施之上，但在此之上增加了一个额外维度，即持久性（DOI Foundation 2017）。在实践层面，这是通过若干流程来实现的，这些流程确保已标识的对象即使在原始

存储服务器不可用、且资源需要转移至他处时，仍可在线获取（可能仅保留元数据层面）。DOI 与对象的元数据相关联，通常在对象公开时分配。对象的元数据可随时更新，例如，当对象的位置发生变化时，可更新对象所在的在线地址；所谓解析器应用程序负责将 DOI 的访问重定向至底层对象的实际地址。

研究产出的第二个重要维度涉及人员与机构。ORCiD 目前是研究者使用最广泛的标识符，注册量超过 500 万（ORCID 2018），而国际标准名称标识符（International Standard Name Identifier，ISNI）#footnote[http://www.isni.org/.]和全球研究标识符数据库（Global Research Identifier Database，GRID）#footnote[https://grid.ac.]

则为研究机构、团体和资助机构提供标识符。

针对在共享与互操作性方面具有重要意义的其他实体，也已开发了相应的标识符。例如，蛋白质数据库（Protein Data Bank）为蛋白质、核酸及其他复杂组装体提供标识符（RCSB PDB 2018），而 GenBank 则使用所谓的登录号对遗传序列建立索引（National Center for Biotechnology Information 2017）。

研究资源标识符（Research Resource Identifiers，RRID）（FORCE11 2018）旨在覆盖更广泛的领域，为科学研究中所用的任何类型的资源提供标识符；目前的登记库所包含的实体涵盖从生物体、细胞和抗体到软件应用程序、数据库乃至机构的各种对象。研究资源标识符已被相当多的出版机构采纳，并正迅速趋近于成为社区标准。

这里的要点是，在描述和引用与研究相关的实体时，通常最好使用一种标准的、唯一的、且可能具有持久性的标识符，因为这可确保其获得共同理解并随时间推移仍可访问。

#subsec("3.2", [FAIR 原则])

如前所述，为研究数据产出高质量的元数据可能是一项繁重的努力，其原因在于标准与格式方面存在大量选择、目标受众广泛，或者要求数量众多。为克服这一困难，社区制定了 FAIR 原则（Wilkinson et al. 2016），这是一套关于科学数据管理与治理的简洁建议，其重点在于元数据的目标。

FAIR 原则是系统性地解决数据管理与治理相关问题的首批尝试之一；它们由一个由研究个人和机构组成的大型联盟制定，面向数据生产者和数据发布者，旨在促进数据的最大程度使用与再利用。FAIR 这一缩写代表研究数据应当具备的四种属性。

可发现性是指利用众多互联网设施之一找到该资源的可能性。这要求所附元数据足够丰富（例如，描述和关键词对此至关重要）、关联并包含持久标识符，且所有这些信息均在互联网上公开可用。

可访问性主要考虑检索数据所采用的方法。因此，应采用标准且开放的协议，例如互联网上使用的协议。此外，即使对象不复存在，元数据也应始终可用，以保持记录的连续性。

互操作性考虑数据在系统之间、由人类操作员和机器使用、处理和分析的方式。为此，元数据应“使用一种正式、可访问、共享且广泛适用的知识表示语言”（FORCE11 2015），并采用标准化词汇表。#footnote[在此，这些原则具有递归性，要求描述 FAIR 数据集的词汇表本身也应遵循同样的原则，参见 FORCE11 (2015)。]

此外，互操作性指南要求元数据包含对其他元数据的限定引用。这不仅将前面所述的持久标识符和唯一标识符关联起来，还将它们之间的关系关联起来，这是关联数据的基础——该概念由万维网的发明者 Tim Berners-Lee 提出。这一概念在很大程度上依赖于资源描述框架（RDF）规范，该规范允许描述一个连接各信息片段的图（W3C RDF Working Group 2014）。关联数据概念对学术工作流程至关重要，因为它能够提供更广阔的科学研究图景，SciGraph 等项目即证明了这一点——该项目定义了期刊、机构、资助方或临床试验等实体之间超过十亿条关系（Springer Nature 2017），SCHOLIX#footnote[https://scholix.org.] 则将研究数据与引用它的产出

关联起来。

最后，FAIR 原则要求研究数据应可重用，从而实现研究的可重复性与可再现性。为此，它要求元数据包含准确且相关的属性（例如描述表格数据的列）以及关于其来源的信息。此外，它还涉及某些法律层面，例如需要清晰且可访问的许可，以及遵循“领域相关的社区标准”，例如患者数据保护方面的要求。

#sec("4", [数据存储的法律层面])

在存储和共享研究数据方面，有若干法律层面需要考虑；某些要素会因地理位置而异。本节概述需要考虑的要点。

#subsec("4.1", [研究数据的匿名化])

广义而言，匿名化允许在保护隐私的同时共享数据。匿名性不应与保密性混淆，尽管二者相互关联。匿名性是指不披露研究参与者身份或某一观点或意见的作者身份的过程。保密性是指不向其他方披露研究过程中收集的意见或信息的过程（Clark 2006）。

研究数据的匿名化处理要求更改或遮蔽关键标识符。个人的身份可能通过直接标识符（如姓名或地理信息）或间接标识符（如职业或年龄）被披露，后者与其他可用数据关联后便可识别出某人。匿名化应在研究早期阶段进行规划，否则后期成本可能变得沉重。在获取数据共享同意时，就应将匿名化因素纳入考虑。

匿名化的挑战之一在于平衡。处理过度可能导致重要信息缺失或得出错误结论，同时还要兼顾重新识别的潜在风险。如果研究数据用于公开发布，则潜在重新识别的概率需要较低。对于私有或半公开的情况，这一概率可以较高，因为可采取其他控制措施（El Emam et al. 2015）。

例如，在美国，1996 年《健康保险携带与责任法案》（HIPAA）直接针对匿名化问题作出了规定（U.S. Department of Health and Human Services 2017）；该法案要求处理此类信息的系统和存储库必须确保物理、技术和管理方面的保障措施，以满足法案所规定的义务。

#subsec("4.2", [需要考虑的法律框架])

如前所述，需要考虑的法律框架因地域而异。需要考虑的三个重要框架是欧盟的《通用数据保护条例》（GDPR）#footnote[https://www.eugdpr.org/.]、英国的《1998/2018 年数据保护法》#footnote[https://www.gov.uk/government/collections/data-protection-act-2018.]以及美国的《爱国者法案》。#footnote[https://www.justice.gov/archive/ll/highlights.htm.]

欧盟《通用数据保护条例》（GDPR）与新的英国《数据保护法》于 2018 年 5 月 25 日生效，并规范英国境内个人数据的处理（保存或使用）。尽管并非专门针对研究，仍需考虑其中的一些变化。GDPR 对个人数据的定义更为清晰，即个人数据是关于可据以识别出

其身份的活体个人的数据。除包含姓名和出生日期等明显标识符的数据外，这还包括某些对个人而言具有唯一性的遗传、生物识别和在线数据。经假名化处理（标识符已分离）的数据，若数据集与标识符由同一组织保存，仍属于个人数据。

英国《1998 年数据保护法》及其 2018 年更新版适用于苏格兰、英格兰、威尔士和北爱尔兰。该法赋予个人访问权，可要求获取研究者收集的其个人数据的副本。该法要求任何个人数据处理者必须遵守八项原则，这些原则确保个人数据：

1. 公平、合法地处理 2. 为有限的目的处理 3. 充分、相关且不过量 4. 准确且保持最新 5. 保存时间不超过必要期限 6. 按照您的权利处理 7. 安全 8. 未经充分保护不转移至其他国家

作为研究一部分而收集的个人数据存在例外情况。如有需要，可无限期保存，并在某些情况下可用于其他目的。若上述情况适用，仍应告知相关人员。

敏感数据同样受英国数据保护规则的约束。敏感数据包括但不限于种族或民族出身、政治观点、宗教信仰或身心健康状况。敏感数据只有在以下情况下才可为研究目的进行处理：已获得明确同意（最好以书面形式），数据具有重大公共利益且不会造成重大损害和困扰，或者对种族/民族出身的分析是用于平等机会监测的目的。

个人数据的法律定义十分复杂，并受到该法案 2018 年后续更新以及 GDPR 的影响，但最简单也最安全的定义是：关于在世、可识别个人的任何信息。这与匿名化相关，因为如果研究数据经过适当匿名化处理，英国数据保护法案将不再适用。各机构通常设有数据保护官，应利用其来处理有关研究产出的任何具体关切。

《PATRIOT 法案》（PATRIOT Act）于 2001 年在美国签署成为法律。这项立法同样并非专门针对研究，但在数据存储方面具有影响，使美国政府有可能获取由美国云服务器提供商存储的数据。一个常见的误解是，避开位于美国的服务器就能解决问题，但这只是部分正确。该法案在理论上允许美国司法当局和情报机构请求获取存储在美国境外的云服务中的数据。警方、司法机关和情报机构能够以某种方式向高等教育和研究机构以及任何其他相关方索取信息（van Hoboken et al. 2012）。

从法律角度看，对云端数据的访问无法被拒绝，且“云服务提供商在这方面无法给出任何保证”（van Hoboken et al.2012）。在实践中，访问可以通过以下两种方式之一进行：

#subsec("4.3", [许可])

#glist([如果云服务提供商受美国司法管辖，则可直接向位于美国的服务提供商公司提出数据发布请求。], [如果云服务提供商不受美国司法管辖，则可从服务提供商或机构处获取数据，或在相关当地司法当局或情报机构的协助下获取数据。])

与任何类型的科学产出一样，研究数据需要一个框架，以便在实现共享的同时获得恰当的署名。数据与期刊论文等的不同之处在于，它可以以更多方式被再利用，而适用于研究引用的版权协议在诸如从现有数据集中提取新假设等方面可能显得不足。这就是为什么人们要么设计了新的许可与版权执行方式，要么从再利用率较高的其他领域借用了这些方式。共享数据时，原始版权所有者通常保留版权（UK Data Service 2012），但可以施加许可来规定数据可如何被再利用。需要注意的是，如果未施加适当的许可条款，内容就无法被再分发或再利用（Brock 2018）。

知识共享（Creative Commons，CC）许可选项套件#footnote[https://creativecommons.org/.]是最

在研究数据领域颇受欢迎；该模型由一组模块化的条款组成，可通过组合这些条款获得在再利用自由度上各不相同的许可。因此，CC BY 许可允许不受限制地再利用，只要注明原作者署名即可；而限制性更强的选项，如 CC BY-NC-SA 或 CC BY-NC-ND，则分别不允许对衍生作品使用不同的许可（SA，相同方式共享），或完全不允许衍生作品（ND，禁止演绎），并附带一项附加条款，禁止将数据用于任何商业利益（NC，非商业性使用）。

除此之外，人们还针对更为具体的用例设计了其他许可选项。例如，研究软件可以使用软件开发生态系统中常用的某一种许可声明，如 MIT 许可#footnote[https://opensource.org/licenses/MIT.]或 GNU 通用公共许可协议（GPL）。#footnote[https://www.gnu.org/licenses/gpl-3.0.en.html.]另一个例子涉及由

国家机构制定的许可，以确保更好地符合地区法律与法规；此类实例包括欧盟公共许可（EUPL）#footnote[https://joinup.ec.europa.eu/collection/eupl.]或开放政府许可（OGL）。#footnote[http://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/.]最后，数据可以置于公有

领域，放弃任何版权或再利用条款；此类内容可附带一则声明，如知识共享组织提供的 CC0。#footnote[https://creativecommons.org/share-your-work/public-domain/cc0/.]

尽管一般而言，研究人员应力求允许对其数据不受限制地使用，这也是 FAIR 原则所要求的，但由于各种伦理、法规甚至技术原因，这当然并非总是可行或可取的。在这种情况下，最好咨询在许可与版权问题上具有专长的人员，例如图书馆员或律师，以避免某些许可声明可能造成的妨碍再利用的不利障碍。例如，CC 许可组合中的非商业性使用（NC）条款不仅可能禁止商业公司使用数据，也可能禁止收入极低的研究机构使用数据（Klimpel 2013）。

#subsec("4.4", [区块链：满足法律要求的技术解决方案])

随着研究领域相关的法律要求日益复杂，目前正在研究缓解这些要求的技术解决方案。其目的是简化工作流程，使缺乏法律专业知识的用户保持较低的使用门槛，同时确保达到所要求的合规水平。

近年来，区块链技术已被作为一种解决其中部分问题的潜在手段加以考察，这一方向的推进得益于金融领域（如比特币）的应用所激发的兴趣增长。从很高的层面上看，区块链允许记录数据并验证其真实性，而无需中心化机构。在最流行的实现方式中，区块链中的每个参与者都持有一份完整记录集的副本，每条记录都通过一个由记录内容提炼而成的密码学值与之前的一条记录相关联；因此，即便最微小的改动也会传播到整条链上，从而标示出修改。

区块链背后的基本思想可以在真实性、来源追溯和匿名化都十分重要的领域发挥作用，研究便是其中之一。在 Digital Science and van Rossum (2017) 中，作者指出了区块链可在整个学术工作流程中实施的若干方式，例如：

#glist([假设注册：使研究人员能够宣告一项发现、证明或新数据集，同时在未来任何情形下提供所有权证据。], [研究预注册：尽管在执行研究计划之前先将其确定下来已是一种做法（例如参见“预注册挑战”\#footnote\[https://cos.io/prereg/.\]），但在实验进行期间，很难确保这些计划不被修改，以掩盖与实际结果之间可能存在的差异；区块链系统可以轻而易举地检测出此类改动。], [数字版权管理：区块链系统可以轻松记录所有权，而一项相关技术——智能合约，即一种用于定义、执行和实施一组条款的系统——可用于确保未来对数据的使用尊重并归属于所有权人以及任何相关规定（Panescu 和])

Manta 2018）。这在统计引用次数以及

了解数据如何被进一步重用方面也可能证明是有用的。

#glist([数据匿名化与溯源：这在医学与药理学研究中可能被证明至关重要，因为一方面对患者隐私和数据匿名化有严格要求，另一方面数据的来源应当是可验证的。使用密码学控制手段以及区块链系统的分布式架构有助于应对这些挑战。])

区块链技术在各种现实问题中的应用仍处于起步阶段，尚有许多挑战有待克服。尽管如此，这一领域值得密切关注，因为它可以让人窥见研究数据共享的未来。

#sec("5", [研究数据存储库与工具概览])

数据共享的含义很少被明确定义。由此会产生如下问题：

#glist([数据应当有多“原始”？], [应当在何处以及如何共享数据？], [应当如何对数据进行标准化和结构化以使其有用？])

使问题更加复杂的是，这些答案会因提问者所属的具体学科而异。该领域的一些成功范例，如通过 Genbank 共享 DNA 序列（National Center for Biotechnology Information 2017）以及通过人类连接组计划（Human Connectome Project）共享功能磁共振成像（fMRI）扫描#footnote[http://www.humanconnectomeproject.org/.]，都是适于标准化的研究成果。

这些成功经验在其他学科中可能难以复制。

药理学对数据共享提出了一些特殊挑战，诸如电生理测量的原始轨迹和大型影像文件等常见研究成果，对现有解决方案而言可能过于庞大而难以处理。正因如此，《英国药理学杂志》（British Journal of Pharmacology，BJP）实行的是推荐而非强制性的数据共享政策（George et al. 2017）。

放眼更广泛的研究数据存储库领域，可用的选择有很多。本节将探讨共享研究数据的一些原因，以及这如何影响选择发表用存储库的发现路径。本节还将探讨一些需要考虑的关键特征，这些特征的重要性会因使用需求的不同而有所差异。

在仅进行特征分析之外，选择在何处共享研究数据时还有许多其他需要考虑的因素。有多种认证可供考察，首先是数据认证印章/CoreTrustSeal。CoreTrustSeal 是一个非营利组织，其既定目标是促进可持续且

值得信赖的数据基础设施。评估中提出的 16 个问题是一组极佳的问题，在决定在何处以及如何存储数据时值得思考（Data Seal of Approval, ICSU World Data System 2016）。

其他值得关注的认证还有 Nestor 印章#footnote[http://www.dnb.de/Subsites/nestor/EN/Siegel/siegel.html.]和 ISO16363#footnote[https://www.iso.org/standard/56510.html.]；

其目的是就数据存储库应遵循的流程提供更严格的指南，以便在数据和元数据的保存与可访问性方面提供更高的保证。

#subsec("5.1", [存储库])

如前所述，既有更通用的数据共享存储库，也有众多非常专用的存储库。根据数据共享的原因不同，选择在哪里以及如何共享数据的方法也有很多。一个良好的起点是牛津大学等机构提供的 FAIRsharing#footnote[https://fairsharing.org/.] 之类的工具

e-Research 中心，其在存储库之外还拥有其他资源，包括数据政策与标准；以及 r3data，#footnote[https://doi.org/10.17616/R3D.]一个可浏览的综合性索引

按学科和国家浏览。

出版商强制要求是发表文章时共享数据最常见的情形之一。有些期刊要求、另一些期刊则仅建议将论文背后的数据随论文一同共享。在这些情况下，期刊通常会提供一份经批准的存储库清单，它们要么直接与这些存储库合作并集成，要么仅予以推荐。示例可参见 Nature（2018，Recommended Repositories）和 Elsevier（2018，Link with data repositories）。

资助方的强制要求在开放研究数据共享中是一股日益增强的力量（Digital Science 2017），一些资助方选择推行一项政策，即所有能够共享的研究数据都必须共享。在某些情况下，资助方会有更严格的要求，要求提供所谓的数据管理计划（Netherlands Organisation for Scientific Research 2015），该计划详述研究数据的整个生命周期，从采集到发表。

生命科学领域的研究数据共享通常依据对 ALCOA 原则的遵循情况来审视，这是一系列被众多大型资助与监管机构（如美国食品药品监督管理局、美国国立卫生研究院或世界卫生组织）采纳的指南。这些原则确立了质量数据应具备的若干属性，并且通过传递性，生成、处理和保存数据的系统也应具备这些属性：

#glist([可归属：数据的生成者应被明确标识。], [清晰可读：记录应随时间推移保持可读，尤其是对人类用户而言。], [同步性：数据点应尽可能在产生它们的事件发生时即刻记录，从而避免任何信息损失。], [原始性：分析应使用最初收集的数据或其严格受控的副本进行，以避免诸如将手写数据转录到电子记录中而产生的错误。], [准确性：数据应完整、正确且真实地反映所记录的事件。], [完整性\#footnote\[最后四点对应的是对 ALCOA 原则的后期增补，即 ALCOA Plus。\]：数据在任何时点都不应被删除。], [一致性：研究数据应按时间顺序记录。], [持久性：研究数据应在较长时期内予以保存。], [可获取性：研究数据应在最终研究成果（如研究论文）或实物产品（如药物）的整个生命周期内保持可访问。])

当然，数据也可以在任何强制要求之外进行共享。这可能是为了促进开放科学运动日益增长的成功与重要性（Ali-Khan et al. 2018）、提高工作的可见度和影响力，或稳妥地确保数据的长期可得性，抑或出于其他诸多原因。在这种情况下，更广泛的存储库世界可供选择。首先需要作出的决定之一，是选择专业领域的存储库还是某种更为通用的存储库。

专业领域存储库的优势在于，可能具备与您所在领域直接相关的功能和元数据模式，同时拥有潜在的特定受众群体。此类存储库的例子包括：

Clinical Trials#footnote[https://clinicaltrials.gov.] 是一个由私立和公共资金资助的临床研究数据库

#glist([这些研究在世界各地开展。SICAS 医学图像存储库\#footnote\[https://www.smir.ch.\] 托管医学研究数据和图像。], [TCIA\#footnote\[http://www.cancerimagingarchive.net.\] 是一项对大量肿瘤医学图像档案进行去标识化处理并托管], [供公众下载的服务。])

尽管已有大量针对通用数据存储库的比较（参见 Amorim et al. 2015; Stockholm University Library 2018; Dataverse Project 2017），但这些平台的发展速度很快，可能意味着相关内容难以维护，因此应在使用时对存储库进行评估。

Figshare#footnote[https://figshare.com/.] 于 2011 年 1 月上线，托管着来自

整个研究领域的数百万项成果。它可免费使用、上传和访问。它有多种组织数据的方式，从单个条目到主题合集。Figshare

提供一系列文件可视化选项，可根据所使用的具体文件加以选用，颇具吸引力。

Zenodo37 于 2013 年 3 月上线，是来自

OpenAIRE 和 CERN 的非营利性通用存储库。它可免费使用和访问。它是一个成熟、功能完善的产品，其中特别值得关注的是 Communities（社区）功能。这些经策划的群组能够满足特定学科存储库的部分需求。

DataDryad38 于 2008 年 1 月上线，是一个非营利性存储库，它

与传统的出版流程联系更为紧密。虽然各类数据均可被接收，但它们必须与已发表或待发表的论文相关联。DataDryad 上的成果可免费下载和重复使用；与上述示例不同，上传需要支付提交费。它与期刊有深度整合，如果这一点非常重要，则这一选项值得考虑。

其他可考虑的选择是机构或国家级数据存储库。机构数据存储库日益普及，应加以调研，可作为唯一的发表方式，或作为所选存储目的地的一份参考记录。示例包括：

#glist([剑桥大学数据存储库39], [谢菲尔德大学数据存储库\#footnote\[https://www.sheffield.ac.uk/library/rdm/orda.\]], [莫纳什大学数据存储库\#footnote\[https://monash.figshare.com/.\]])

国家级乃至国际级存储库同样是一个仍处于起步阶段、但世界许多国家正在积极发展的领域。示例包括：

#glist([挪威研究数据中心\#footnote\[http://www.nsd.uib.no/nsd/english/index.html.\]], [英国数据服务\#footnote\[https://www.ukdataservice.ac.uk.\]], [瑞典国家数据服务（Swedish National Data Service）\#footnote\[https://snd.gu.se/en.\]], [欧洲开放科学云（European Open Science Cloud, EOSC）\#footnote\[https://www.eoscpilot.eu/.\]])

所选择的存储库应能与前述 FAIR 原则良好契合。尽管需要考虑的众多因素会因用途不同而权重各异，但以下几个方面的通用考量是值得关注的：

#glist([禁运与访问选项：存储库是否能够对文件和/或元数据设置不同级别的访问条件？数据能否以非公开方式共享？文件、元数据或两者能否设置禁运期？], [许可证：存储库是否提供数据发表所需的必要许可证选项？能否添加你自己的许可证？], [计量指标与引用：存储库追踪哪些类型的计量指标？它们是否向任何追踪机构报告这些指标？它们是否追踪数据的引用情况？它们是否追踪非传统的网络关注度，例如替代计量指标（altmetrics）？], [可用性：该存储库的可持续性模式是什么？它们对数据的持续可用性提供哪些保证？数据是否能通过程序便捷访问以便于导出？])

#sec-plain([参考文献])

#refs-list(([Ali-Khan SE, Jean A, MacDonald E, Gold ER (2018) Defining success in open science. MNI Open Res 2:2. Gates Found Author Manuscript. https://doi.org/10.12688/mniopenres.12780.1], [Amorim RC, Castro JA, da Silva JR, Ribeiro C (2015) A comparative study of platforms for research data management: interoperability, metadata capabilities and integration potential. In: Rocha A, Correia A, Costanzo S, Reis L (eds) New contributions in information systems and technologies, Advances in intelligent systems and computing, vol 353. Springer, Cham], [Australian Research Data Commons (2018) Australian National Data Service – what we do. https://web.archive.org/web/20180319112156/https://www.ands.org.au/about-us/what-wedo. Accessed 11 Sept 2018], [Brickley D, Miller L (2014) FOAF vocabulary specification 0.99. http://xmlns.com/foaf/spec/https://web.archive.org/web/20180906035208/http://xmlns.com/foaf/spec/. Accessed 6 Sept 2018], [Brock J (2018) ‘Bronze’ open access supersedes green and gold. Nature Index. https://web.archive.org/web/20180313152023/https://www.natureindex.com/news-blog/bronze-open-access-supersedesgreen-and-gold. Accessed 13 Sept 2018], [CASRAI (2012) CRediT. https://casrai.org/credit/. Accessed 6 Sept 2018], [Clark A (2006) Anonymising research data (NCRM working paper). ESRC National Centre for Research Methods. Available via NCRM. http://eprints.ncrm.ac.uk/480/], [Clinical Data Interchange Standards Consortium (2018) CDISC standards in the clinical research process. https://web.archive.org/web/20180503030958/https://www.cdisc.org/standards. Accessed 21 Oct 2018], [Coughlin T (2016) The costs of storage. Forbes. https://web.archive.org/web/20170126160617/https://www.forbes.com/sites/tomcoughlin/2016/07/24/the-costs-of-storage/. Accessed 19 Aug 2018], [Data Seal of Approval, ICSU World Data System (2016) Core trustworthy data repositories requirements. https://web.archive.org/web/20180906181720/https://www.coretrustseal.org/wp-content/uploads/2017/01/Core\_Trustworthy\_Data\_Repositories\_Requirements\_01\_00.pdf. Accessed 6 Sept 2018], [Dataverse Project (2017) A comparative review of various data repositories. https://web.archive.org/web/20180828161907/https://dataverse.org/blog/comparative-review-various-data-repositories. Accessed 6 Sept 2018], [DDI Alliance (2018) Document, discover and interoperate. https://web.archive.org/web/20180828151047/https://www.ddialliance.org/. Accessed 6 Sept 2018], [Digital Science (2017) The state of open data 2017 – a selection of analyses and articles about open data, curated by Figshare. Digital Science, London], [Digital Science, van Rossum J (2017) Blockchain for research. Digital Science, London], [DOI Foundation (2017) DOI system and the handle system. https://web.archive.org/web/20180112115303/https://www.doi.org/factsheets/DOIHandle.html. Accessed 6 Sept 2018], [Eklund A, Thomas EN, Knutsson H (2016) Cluster failure: why fMRI inferences for spatial extent have inflated false-positive rates. PNAS 113:7900. https://doi.org/10.1073/pnas.1602413113], [El Emam K, Rodgers S, Malin B (2015) Anonymising and sharing individual patient data. BMJ 350:h1139. https://doi.org/10.1136/bmj.h1139], [Elsevier (2018) Sharing research data. https://web.archive.org/web/20180528101029/https://www. elsevier.com/authors/author-services/research-data/. Accessed 6 Sept 2018], [European Commission, Directorate-General for Research & Innovation (2017) 2020 programme –guidelines to the rules on open access to scientific publications and open access to research data in horizon 2020, version 3.2. https://web.archive.org/web/20180826235248/http://ec.europa.eu/research/participants/data/ref/h2020/grants\_manual/hi/oa\_pilot/h2020-hi-oa-pilot-guide\_en.pdf. Accessed 15 July 2018], [Federer L, Lu Y-L, Joubert DJ, Welsh J, Brandy B (2015) Biomedical data sharing and reuse: attitudes and practices of clinical and scientific research staff. PLoS One 10:e0129506. https://doi.org/10.1371/journal.pone.0129506], [FORCE11 (2015) The FAIR data principles. https://web.archive.org/web/20180831010426/https://www.force11.org/group/fairgroup/fairprinciples. Accessed 6 Sept 2018], [FORCE11 (2018) Resource identification initiative. https://web.archive.org/web/20181005133039/https://www.force11.org/group/resource-identification-initiative. Accessed 21 Oct 2018], [Freed Innosoft N, Borenstein N (1996) Multipurpose internet mail extensions (MIME) part two: media types. https://web.archive.org/web/20180819062818/https://tools.ietf.org/html/rfc2046. Accessed 19 Aug 2018], [George C et al (2017) Updating the guidelines for data transparency in the British Journal of Pharmacology – data sharing and the use of scatter plots instead of bar charts. Br J Pharm 174:2801. https://doi.org/10.1111/bph.13925], [Klein A (2017) Backblaze hard drive stats for 2016. https://web.archive.org/web/20180611041208/https://www.backblaze.com/blog/hard-drive-benchmark-stats-2016/. Accessed 19 Aug 2018], [Klimpel P (2013) Consequences, risks and side-effects of the license modules “non-commercial use only – NC”. https://web.archive.org/web/20180402122740/https://openglam.org/files/2013/01/iRights\_CC-NC\_Guide\_English.pdf. Accessed 6 Sept 2018], [National Center for Biotechnology Information (2017) GenBank. https://web.archive.org/web/20180906065340/https://www.ncbi.nlm.nih.gov/genbank/. Accessed 6 Sept 2018], [National Institutes of Health (2018) NIH public access policy details. https://web.archive.org/web/20180421191423/https://publicaccess.nih.gov/policy.htm. Accessed 6 Sept 2018], [Netherlands Organisation for Scientific Research (2015) Data management protocol. https://web. archive.org/web/20170410095202/http://www.nwo.nl/en/policies/open+science/data+manage ment. Accessed 21 Oct 2018], [ORCID (2018) ORCID. https://web.archive.org/web/20180904023120/https://orcid.org/. Accessed 6 Sept 2018], [Panescu A-T, Manta V (2018) Smart contracts for research data rights management over the Ethereum blockchain network. Sci Technol Libr 37:235. https://doi.org/10.1080/0194262X.2018.1474838], [Phillips N (2017) Online software spots genetic errors in cancer papers. Nature 551:422. https://doi. org/10.1038/nature.2017.23003], [RCSB PDB (2018) Protein data bank. https://www.rcsb.org/. Accessed 15 July 2018], [Riley J (2017) Understanding metadata – what is metadata, and what is it for? NISO, Baltimore], [Sanderson R, Phillips M, Van de Sompel H (2011) Analyzing the persistence of referenced web resources with memento. https://arxiv.org/abs/1105.3459], [Schroeder B, Lagisetty R, Merchant A (2016) Flash reliability in production: the expected and the unexpected. In: Proc of 14th USENIX Conference on File and Storage Technology (FAST 16)], [Springer Nature (2017) SN SciGraph. https://web.archive.org/web/20180823083626/https://www. springernature.com/gp/researchers/scigraph. Accessed 6 Sept 2018], [Springer Nature (2018) Research data support. https://web.archive.org/web/20180309193834/https://www.springernature.com/gp/authors/research-data-policy. Accessed 6 Sept 2018], [Stockholm University Library (2018) Data repositories. https://web.archive.org/web/20180828161808/https://www.su.se/english/library/publish/research-data/data-repositories. Accessed 6 Sept 2018], [U.S. Department of Health and Human Services (2017) Research. https://web.archive.org/web/20180828205916/https://www.hhs.gov/hipaa/for-professionals/special-topics/research/index.html. Accessed 6 Sept 2018], [UK Data Service (2012) Copyright for data sharing and fair dealing. https://web.archive.org/web/20180828160153/https://www.ukdataservice.ac.uk/manage-data/rights/sharing. Accessed 28 Aug 2018], [van Hoboken J, Arnback A, van Ejik NANM (2012) Cloud computing in higher education and research institutions and the USA Patriot Act. SSRN. https://doi.org/10.2139/ssrn.2181534], [W3C RDF Working Group (2014) Resource description framework (RDF). https://www.w3.org/RDF/. Accessed 6 Sept 2018], [Wilkinson MD et al (2016) The FAIR guiding principles for scientific data management and stewardship. Sci Data 3:160018. https://doi.org/10.1038/sdata.2016.18], [Youngseek K, Zhang P (2015) Understanding data sharing behaviors of STEM researchers: the roles of attitudes, norms, and data repositories. Libr Inf Sci Res 37:189. https://doi.org/10.1016/j.lisr.2015.04.006],))

#oa-note()
