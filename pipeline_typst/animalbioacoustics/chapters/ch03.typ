#import "../template.typ": *

#h1[第 3 章　生物声学数据与元数据的采集、记录与归档]
#align(center)[#text(size:9.8pt, fill:luma(60))[William L. Gannon, Rebecca Dunlop, Anthony Hawkins, and Jeanette A. Thomas]]
#v(0.35em)
#h2[3.1 引言]
在过去100年中，生物声学研究在声音对动物行为的作用方面带来了许多重要发现。随着时间的推移，生物声学研究中的最佳实践不断演进，往往是通过反复试验实现的。本章基于文献以及合著者的经验和观点，对这些最佳实践进行了总结。我们推荐合理采集和保存数据、使用适当设备、节省时间甚至可能使研究更经济的方法。当然，建议研究人员在开始工作之前进行最新的文献综述，因为方法和技术的发展日新月异。

尽管生物声学研究中的方法通常是非侵入性的，但研究应以合乎伦理的方式进行，并获取任何必要的许可。生物声学研究应能够可靠地重复，即另一位研究者应能够理解录音的情况、复现并应用结果，并确信方法适合研究目标。录音的详细日志非常重要，应包括研究人员姓名；日期和时间；地点；环境条件；设备规格；物种、年龄和性别；以及录音期间动物的行为背景。数据采集和信号分析的详细信息应伴随任何结果，例如频率范围、采样率、位分辨率、分析带宽和间隔、幅度范围以及所使用的任何滤波或加权。

在此，我们还讨论了水生与陆生野外环境中声学研究的特殊考虑或方法调整，以及对圈养动物研究的考虑。“回放”技术——即向动物播放声音并记录其反应——是生物声学研究中常用的一种方法，本章为设计稳健的回放研究提供了建议。最后，提供了数据归档方法和当前的生物声学数据存储库，作为有兴趣检查现有数据或保存自己录音者的资源。

#h2[3.2 伦理研究]
与所有科学事业一样，生物声学家通过观察或操纵自然界来回答问题和检验假设。我们有伦理义务记录程序和方法，以便所报告的结果可被其他研究者理解和复现。理解数据及其采集方式的一种可靠方法是记录与录音相关的元数据。元数据是对录音时采集的基本信息的描述，例如录音者；日期和时间；具体位置（GPS坐标）；设备和设置；水深或海拔；水或空气介质；水温或气温/湿度；天气条件；以及动物的物种、性别、年龄和行为。了解声学录音的人物、内容、时间和地点，可使声学数据更有用，并允许其他研究者审查方法以验证或补充数据。

尽管生物声学研究通常是非侵入性的，但研究者需要考虑并尽量减少其工作对动物的任何潜在影响（例如，避免播放可能干扰关键繁殖和觅食区域动物的极响亮或有害声音）。在许多情况下，需要从研究将开展的国家、州、县或任何其他政治实体获得动物伦理许可和/或研究许可。如果物种濒危，可能需要额外许可。大多数获得美国政府资助的研究机构要求研究者在开展涉及任何动物的研究之前，向机构动物护理和使用委员会（IACUC）提交动物研究方案以供批准。研究的伦理行为不仅仅是满足IACUC的要求，还包括负责任的数据采集和管理、适当的统计分析、全面的数据呈现和归档，以及可复现的研究。此外，研究应以合乎伦理的方式报告、同行评审和发表。这属于研究伦理原则和以科学诚信开展的研究（图3.1）。大多数研究者认为他们与动物的工作是无害的，因而是合乎伦理的。然而，在准备IACUC方案时思考动物可能受到的影响并提出研究方法，这个过程可能非常有启发性。在某些情况下，准备方案以供审查可以使项目免于错误（例如统计功效低、动物饲养或处理方法不充分或非法、不必要的重复、不必要的开支或未被认识到的替代假设）。事实上，制定研究方案可以使研究更加稳健。

Gannon（2014）提供了两个例子来说明潜在的不合伦理研究，并提出了是否需要研究许可的问题。1991年，一只罕见的迁徙黄绿绿鹃（Vireo flavoviridis）在美国新墨西哥州响尾蛇泉的保护公园中被发现。这一目击消息在稀有鸟类热线中公布，许多人前往该地区观赏这只鸟并将其加入自己的“生命清单”。在此期间，一名博士生正在采集北美金翅雀（Spinus tristis）。了解到遗传材料和凭证标本对分类学和保护研究很重要，他决定采集这只稀有鸟用于博物馆研究收藏。为了诱使这只鸟到未受保护的区域以便轻松合法地采集，他录制了绿鹃的鸣叫，然后在他可以合法采集的地方回放。观鸟界变得难以置信和愤怒。录制并使用该物种鸣叫的回放来诱使这只鸟到未受保护的区域进行采集是否合乎伦理（见Gluck 1998）？更近期的事例，如图3.2所示，一款智能手机观鸟应用程序被用来诱使一只雄性普通黄喉地莺（Geothlypis trichas）进入视野。White（2013）描述道，使用智能手机应用程序播放鸣叫通常会引起一只通常隐蔽的鸟的快速反应。这只雄性黄喉地莺可能认为声音来自同种另一只雄性并威胁其领地，于是俯冲到一个观鸟团的正前方

#imgfig("3.1", [用于为动物研究负责任行为提供建议的常见参考资料和期刊拼贴图。对完整性之考量], "assets/figs/fig_3_1.png")
并被拍摄下来。诱使一只鸟来打动观鸟团是否合乎伦理，还是回放给鸟带来了不必要的压力，甚至可能降低其适合度？声学诱引应该对所有鸟类物种禁止，还是仅对濒危动物禁止？反过来，是否应该鼓励这些技术，以提高越来越远离自然的公众对野生事物的认识？

对动物的伦理对待有助于使研究项目严谨、结果更有说服力。考虑到设计实验、获取许可和开展生物声学研究所需的人员时间，以及费用和对动物的潜在干扰，这个项目值得做吗？如果值得做，就值得做好。

#h2[3.3 生物声学研究中的良好实践]
一旦研究问题确定并且设备选定（设备选择见第2章），录音就可以开始了！动物可以在受控的实验室或野外环境中进行录音。生物声学家在野外采集声学数据时往往需要创新，因为额外设备、交流电源和维修渠道并不总是可用。以下是对初学生物声学家的一些建议汇总。除非另有说明，所有建议均适用于陆地和水生环境。

#imgfig("3.2", [一位鸟类学家通过播放鸟叫录音引诱鸟类的漫画（经插画师Rohan Chakravarty许可）], "assets/figs/fig_3_2.png")
#h2[3.3.1 录制声音]
最好尽可能录制最纯净的录音，以便进行准确的声学分析。务必对录音机上的增益和电平控制有扎实的理解。增益和电平表协同工作，录音者在开始严肃的声学研究之前需要熟悉这些设置。理想情况下，整个录音链路都应经过校准。校准通常是指将仪器的读数与标准仪器的读数进行关联，以检查仪器的准确性。录制声音时，应在所有录音的开头放置一个已知频率和幅度的校准信号（纯音）。一些录音机内置有校准音。该音也可用于标记录音的重要段落。录音中有校准音可以测量绝对幅度，而不仅仅是相对幅度。如果研究者想要报告动物或环境声源的声源级，这一步是必要的。录音设备的校准参见本卷第2章。理想情况下，应知道到声源（在我们的情况中是发声动物）的距离。一个常见的“技巧”是在开始录音的位置投放一枚彩色扑克筹码，然后向声源移动时继续投放筹码，直到此前一直在鸣叫的动物大概已经跑开的位置。之后可以很容易地测量筹码之间的距离。在野外研究中，绝对距离和录音系统的校准是困难的。

如果录音机有多个通道可用，使用一个通道口述元数据和动物行为，第二个通道专门用于录制动物声音。这样可以实时记录 situation 的所有细节和条件，并与动物的声音和行为同步。每次录音结束后，研究者应回听录音，以确保信号已被录制且设备工作正常。我们建议为每份录音制作副本，并将备份和原始文件存放在不同地点。

尽可能使用电池供电或直流电（DC），而非交流电（AC）市电或岸电。使用电池可消除背景电子噪声并使设备便携。交流电可能在录音中产生50-Hz（欧洲电力）或60-Hz（北美电力）的哼声或背景噪声。这种特定频率的噪声容易识别和滤除，最好在录音时进行。然而，如果动物产生低频信号（例如某些须鲸的20-Hz叫声、鱼类的低频敲击声和咕噜声、大象的隆隆声），则不应滤波。注意在极寒地点，电池寿命会缩短，任何类型的机械部件如皮带、齿轮、拨动开关、卷盘或数字设备都可能停止正常工作。我们建议备有备用电池或保持充电以便快速更换电池。

#h2[3.3.2 环境条件]
应根据野外站点的环境条件选择设备，包括环境温度和湿度、风和波浪的发生频率、降水的量和类型，以及目标物种的频率和幅度（图3.3；设备选择见第2章）。在开始野外工作之前，查看天气预报。在降水、大风或高海况期间录制动物声音往往是徒劳的，因为入射信号会被掩蔽。此外，动物有时在这些条件下不鸣叫。在陆地环境中，来自风、天气、移动植被或其他动物声音的噪声会掩蔽目标物种的录音（空气声的源—路径—接收器模型见第5章）。在水生栖息地中，风、海况、破碎波、降水和其他动物声音会产生嘈杂的背景。在陆地和水生环境中，人为噪声（来自车辆和船只、工业作业、军事活动等）基本上无处不在（声景见第7章）。如果使用远程录音系统，应保护设备免受天气影响并尽可能固定好。要注意即使在偏远地点，野外设备也会被盗。

受到保护以供蝙蝠安全栖息。偶尔的采样通过活捕（左下）和声学监测（右下）完成。除左下外所有照片均由作者拍摄（MNH野外生物学家采集蝙蝠标本，摄影：Florante A. Cruz；https://www.wikiwand.com/en/UPLB\_ Museum\_of\_Natural\_History；依据CC BY-SA 4.0许可；https://creativecommons.org/licenses/by-sa/4.0/

#imgfig("3.4", [研究人员在南极洲录制虎鲸（Orcinus orca；左）和威德尔海豹（Leptonychotes weddellii；右）的照片。设备既受到保护以免被动物干扰，但也不会过于显眼而引起动物注意。注意右侧的研究人员与海豹保持一定距离，以免打扰它。], "assets/figs/fig_3_4.png")
在研究变温陆生动物（如爬行动物、蛙类、蟾蜍、昆虫或其他无脊椎动物）时，记录环境温度和湿度尤为重要。在低环境温度下，变温动物活动较少，声音频率低于较高环境温度时。例如，Kissner et al. (1997) 的研究表明，变温动物（如响尾蛇 Crotalus viridis）的声音随环境温度和湿度而变化。

#h2[3.3.3 动物因素]
换能器的放置应能录制到目标动物的声音，但动物不会损坏设备。具有攻击性或好奇心的动物可能迅速摧毁录音系统（图3.4）。用于回放研究的设备尤其容易受到动物攻击。录音的目的是记录自然情况下的声音，而非来自冲锋或受惊动物的声音。圈养动物往往对围栏内的水听器或麦克风感到好奇，可能需要时间来适应设备，之后才会发出未受干扰的声音。可能需要将换能器放置在受保护的区域或保护性网笼中。

研究者在录音时不应干扰动物（图3.5）。如果可能，录音者应隐藏在隐蔽处，或使用无观察者在场的自动录音系统。注意，有时在录音期间口述对动物行为的观察是有用的，这意味着研究者需要在远程设置和就近设置之间做出选择。为了同时监测动物行为，可以使用三脚架上的摄像机，对动物的干扰最小。然而，研究者应注意摄像机的音轨频率响应有限且具有自动自适应电平控制，这意味着这些录音不应依赖于声学分析。闭路电视（CCTV）与超声波探测器上的全向麦克风同步，并通过手机和报时时钟协调，已被用于记录新发声和行为模式——针对芭芭斯特耳蝠（Barbastella barbastellus；Young et al. 2018）。稍加巧思，研究者就能创建一个稳健的录音系统。

为了节省时间和费用，了解一个物种是否有产生声音的偏好时间段或季节非常重要。许多物种在繁殖季节最为活跃。一些鸟类和两栖动物在黎明和黄昏时最为鸣叫频繁，而许多合唱

#imgfig("3.5", [可能出什么问题？在野外，设备故障是必然的。过度规划、备份、冗余系统、检查清单等将有助于避免数据采集失败], "assets/figs/fig_3_5.png")
昆虫主要在黄昏时产生声音。例如，Thomas and DeMaster (1982) 表明，南极食蟹海豹（Lobodon carcinophaga）偏好在水下2100 h至0500 h之间发声，而在其他时间则上岸栖息在冰上。如果以发声次数作为种群计数，那么在1200 h对食蟹海豹进行调查所得的种群估计值将远低于在2400 h进行调查的结果。蝙蝠显然在夜间活动。然而，通常在黄昏后约30分钟会出现一个明显的活动高峰（Kunz and Parsons 2009）。一些物种（许多属于Myotis属和Tadarida属）更可能在前四个小时的夜间被记录到，而其他物种则在午夜之后才出现（Euderma、Artibeus）。一些蝙蝠具有多模态活动模式（Sherwin et al. 2000），许多松鼠科动物（如Marmota和Neotamias）在早晨活跃发声，然后在傍晚再次发声（Gannon 1999）。一些物种（如草原犬鼠Cynomys和鼠兔Ochotona）在全天具有季节性发声行为（Slobodchikoff et al. 1998; Smith et al. 2016）。

了解一天中不同时间和月份的影响对于解释录音的行为背景非常重要。例如，北美雄性棕胁唧鹀（Pipilo erythrophthalmus）的繁殖数据显示，雄性大约在四月中旬达到繁殖状态。睾丸在7月20日时处于退化状态，到9月中下旬已变得不活跃（Davis 1958）。因此，如果研究人员希望记录该物种与繁殖相关的声音，研究应在四月中旬至七月中旬进行。此外，该物种的鸣唱相对于民用曙暮光的时间会提前开始。随着春分和夏至之间昼长的增加，民用曙暮光相对于日出发生得更早，导致黎明鸣叫期延长。

#h2[3.3.4 记录与数据表]
记录非常重要。每段录音都应附有日志，以提供关于录音者的元数据；录音系统和设备设置（如任何滤波器或增益设置）；地点、日期和时间；环境条件；记录的声音类型；动物的行为（如繁殖、觅食或社交）；特定的动物编号（如果已标记）；以及任何其他对分析有价值的情况。

许多设备可以自动记录部分元数据。例如，Echo Meter Touch 2 PRO超声波模块使用

#tabblock("3.1", [示例日志，显示需要记录的重要元数据。示例来自作者（JAT）关于威德尔海豹（Leptonychotes weddellii）和海獭（Enhydra lutris）的记录], (([磁带], [计数器], [采集者], [日期], [时间], [地点], [对象], [质量], [备注]), ([2], [234], [JA Thomas], [2004年3月23日], [16:00], [麦克默多], [威德尔海豹], [差], [水下，成年雄性，839W，风速20 knts]), ([13], [22], [CM Smith], [2004年9月18日], [13:15], [阿拉斯加州瓦尔迪兹], [海獭], [优], [空气中，母兽与幼崽，无标记，无风]),), breakable: true)
Kaleidoscope Pro软件1（Wildlife Acoustics, Maynard, MA, USA）将叫声记录到iPhone或其他设备，并收集每次录音的元数据。然后可以用Kaleidoscope软件显示元数据，或导出到电子表格。直接录制到计算机可以生成带时间戳（通常还有GPS标记）的文件。

如果使用数据表（电子表格），将元数据标题放在第一列，并在各行中填写您的观察结果（表3.1）。每个声音或一段声音应分配一个唯一编号以便日后参考，然后可以为每个声音记录各种变量（表3.2）。电子表格可以直接导入各种统计和绘图软件产品进行分析（参见第9章关于分析方法的讨论）。注意，回放研究的数据表通常包含关于动物行为的额外变量（表3.3）。

#h2[3.3.5 设备故障排除]
野外工作通常在偏远地区进行，有时难以方便地接入互联网、电力或设备维修。要考虑所有可能的设备问题，并始终备有备份——所有东西的备份。野外工作的一条好格言是“带一个来用，带一个来丢”（图3.5）。研究通常耗资昂贵且耗时——尤其是在偏远地区。没有什么比因缺少一根电缆或一块电池而错失野外机会更糟糕的了。

携带适当的工具到野外现场进行维修：电烙铁、焊锡、电线、

热缩管、扎带、电工胶带、备用电缆和连接器、电池（最好是可充电的，带充电器）、万用表等。如果可能，打包替换设备：风速计、温度计、带备用充电器的笔记本电脑、外置扬声器、数据录入软件、备用水听器或麦克风、耳机、对讲机、智能手机、用于向PC narration的麦克风，以及数据存储设备（SD卡、U盘、外置硬盘）。为什么需要 duplicates？如果你无法修理某样东西，就使用备份，这样研究工作就不会白费。

移动或运输设备常常会导致连接松动或接头松动的问题。如果设备运行不正常，拧紧设备外壳上的紧固件，确保电路板正确就位，检查电池是否充满电，并确保所有电缆都已连接且工作正常。要检查电缆故障，使用欧姆表确保电缆的电阻为零。如果在研究中使用新设备，务必在前往野外之前在实验室中拆包并检查其运行情况。携带所有设备的手册到野外现场，或知道在哪里可以可靠地获取它们。

#h2[3.4 回放方法与控制]
向动物投射声音（或回放）是生物声学中常见的研究方法（图3.6）。多位作者使用回放通过测量动物的行为反应来确定特定动物声音的功能（Morton and Morton 1998）。

#tabblock("3.2", [加州海狮（Zalophus californianus）空气中发声声学测量示例数据表；na表示不适用。由Schwalm提供], (([速率], [单次], [均匀，2个一组], [单次], [加速，4个一组], [不规则，6个一组]), ([总时长（s）], [0.838], [5.211], [0.139], [3.477], [5.57]), ([至第二成分的间隔（s）], [na], [0.148], [na], [0.146], [0.146]), ([第一成分时长（s）], [0.838], [0.253], [0.139], [0.388], [0.165]), ([第一谐波间隔（Hz）], [453], [377], [na], [26], [400]), ([谐波], [是], [是], [否], [是], [是]), ([优势最低频率（Hz）], [491], [415], [294], [480], [427]), ([优势最高频率（Hz）], [943], [717], [720], [881], [747]), ([优势终止频率（Hz）], [755], [566], [534], [800], [667]), ([优势起始频率（Hz）], [642], [566], [640], [614], [587]), ([声音], [1], [2], [3], [4], [5]), ([日期], [2011年7月3日], [2011年7月4日], [2011年7月5日], [2011年7月9日], [2011年7月9日]),), breakable: true)
#tabblock("3.3", [白颊长臂猿（Nomascus leucogenys）回放研究样本数据表；na 表示不适用。由 Yegge（2012）提供], (([视线外], [否], [否], [否], [否]), ([理毛], [否], [是], [否], [是]), ([移动], [跑], [na], [走], [na]), ([攀爬], [是], [否], [否], [否]), ([静止], [否], [是], [否], [是]), ([远离扬声器移动], [否], [否], [是], [否]), ([接近扬声器], [是], [否], [否], [否]), ([叫声次数], [0], [0], [2], [4]), ([同一象限内的配偶], [是], [否], [是], [是]), ([象限编号], [2], [2], [3], [4]), ([动物], [CJ], [Max], [CJ], [Max]), ([回放类型], [对照], [对照], [自身二重唱], [自身二重唱]), ([时间], [16:00], [16:00], [16:30], [16:30]), ([日期], [8月29日], [8月29日], [8月30日], [8月30日]), ([场次], [3], [3], [4], [4]),), breakable: true)
#imgfig("3.6", [播放研究是指向一只动物或一群动物播放其叫声（或同种个体的叫声），然后记录其反应的研究。使用播放的研究已常用于哺乳动物（如松鼠、草原犬鼠、鼠兔、食肉动物和灵长类）、鸟类、爬行动物、鱼类及其他许多动物。画作《他主人的声音》由弗朗西斯·巴劳（Francis Barraud，1856–1924）创作。来源：Victor Talking Machine Company。公有领域；https://commons.wikimedia.org/wiki/File:His\_Master%27s\_Voice.jpg], "assets/figs/fig_3_6.png")
对鱼类的回放研究已被用于确定从特定声音进行物种识别、分类不同的叫声类型、识别声音对鱼类行为的影响、研究叫声是如何编码的，以及测量与通信相关的叫声声学参数（Zelick et al. 1999）。例如，Myrberg and Riggio (1985) 研究双色雀鲷（Stegastes partitus）时发现，雄性对同种声音的回放比对其他物种的声音反应更频繁地发出声音，并且对非驻留鱼类的声音比对其最近邻居的声音更容易做出反应。将马拉维湖雄性慈鲷（Pseudotropheus zebra）声音回放给雌性慈鲷，导致它们比另一种马拉维湖慈鲷物种（Pseudotropheus emmiltos；Amorim et al. 2008）的对照雌鱼更早产卵。Simpson et al. (2011) 将不同珊瑚礁的环境声音回放给珊瑚礁鱼类，表明鱼类会接近其原生珊瑚礁的声音而非外来珊瑚礁的声音。Hawkins et al. (2014) 回放了脉冲式打桩声音的录音食肉动物和灵长类动物）、鸟类、爬行动物、鱼类以及许多其他动物。Francis Barraud (1856–1924) 的绘画《His Master’s Voice》。来源：Victor Talking Machine Company。公有领域；https://commons.wikimedia.org/wiki/File: His\_Master%27s\_Voice.jpg在海中中层水域吸引欧洲鲱（Sprattus sprattus）（图3.7）。

许多鸟类通过接近投影仪甚至有时攻击扬声器来对自身或其他动物声音的回放做出反应（图3.8）。Emlen (1972) 通过改变靛蓝彩鹀（Passerina cyanea）鸣唱的组成部分并将修改后的鸣唱回放给雄性领域持有者，研究了信息如何在鸟鸣中编码。他量化了对修改后鸣唱的反应强度，从而推断出时间、结构和句法特征对个体识别和物种识别的重要性。

Beecher and Burt (2004) 回放了来自邻近领域与远处领域的雄性歌带鹀（Melospiza melodia）的领域声音。雄性对来自邻居的声音比来自远处雄性的叫声反应更慢，且更不可能飞过去探索。当播放来自远处领域雄性的鸣唱时，受试者几乎总是匹配或复制该鸣唱，并接近扬声器，仿佛在寻找入侵者。相比之下，当播放几秒后重新出现，略微更靠近海床。(c) 一个大欧洲鲱鱼群在声音开始时被切断，并以较低密度在更大深度重新出现。(d) 一个小欧洲鲱鱼群响应声音暴露而密度增加。引自 Hawkins et al. 2014。\# Acoustical Society of America, 2014。版权所有邻居雄性的鸣唱时，85%的情况下受试者唱出不同的鸣唱，但却是邻居熟悉的鸣唱。通过以不同但共享的鸣唱回应，受试雀鹀表明它识别出这些声音来自邻居。

确定地松鼠和草原犬鼠（分别为Spermophilus和Cynomys）警报叫声功能的许多工作，是通过在野外将先前录制的叫声回放给一个警觉的这些啮齿动物群体并观察其反应来确定或证实的（例如，Slobodchikoff et al. 2009）。Prat et al. (2016) 使用从埃及果蝠（Rousettus aegyptiacus）录制的叫声的回放技术，表明从该蝙蝠录制并回放的16种声音提供了足够的信息来识别谁在叫、从哪里叫、为什么叫，以及接收者对发声做出何种反应。

Yegge (2012) 和 Thomas et al. (2016) 报道使用二重唱回放来恢复黄颊长臂猿（Nomascus gabriellae）的配对关系。一对圈养繁殖的长臂猿在展览馆附近持续约6个月的施工期间停止了二重唱。之后，作者回放了这对长臂猿先前二重唱的声音，以及静音和音乐对照。这对长臂猿缓慢恢复了二重唱，建立了配对关系，并持续二重唱，大约5年后仍然如此。

由于在海上进行这些实验的后勤挑战，海洋哺乳动物的回放实验较少见。然而，有一些例子。威德尔海豹（Leptonychotes weddellii）产生地理上不同的发声曲目，具有识别南极海豹离散繁殖种群的潜力（Thomas et al. 1983）。Charrier et al. (2013) 使用回放方法证实髯海豹（Erignathus barbatus）能识别来自不同区域的同种发声。具有领域性的雄性港海豹（Phoca vitulina）利用入侵海豹发出的吼叫声来定位并挑战那些入侵者（Hayes et al. 2004）。Deecke (2003) 使用回放来检验圈养港海豹能否区分来自虎鲸（Orcinus orca）的声音，这些声音吃海豹的虎鲸与吃鱼的虎鲸；当播放前者的声音时，海豹表现出恐惧反应。野生虎鲸要么接近要么忽略来自另一个虎鲸群的声音回放，但不会以叫声回应。然而，当播放它们自己的叫声时，大多数虎鲸会接近声源，整个鲸群开始以叫声回应（Filatova et al. 2011）。Clark and Clark（1980）通过回放实验描述了露脊鲸（Balaena australis）的行为，实验中露脊鲸能够区分同种声音和其他声音。向野生座头鲸（Megaptera novaeangliae）回放其自身的歌声或社会性声音，导致一些个体接近、一些冲向声源、另一些则离开（Mobley et al. 1988; Tyack 1983）。

在回放实验之前，研究者应始终检查动物附近的投射声音，以确保声音不失真且振幅足以模拟预期声音。理想情况下，回放实验应在能在自然栖息地内自由活动的野生动物身上进行。圈养动物往往对反复出现的声音产生脱敏，而狭小空间内的禁锢会极大地改变其行为和发声。确保回放实验在适当的声学条件下进行尤为重要，即传输的声音无失真，且反射和混响最小。这在鱼类回放实验中是一个尤其突出的问题，因为声音可能被声学环境大幅改变，特别是在小型水族箱中（Parvulescu 1964; Grey et al. 2016; Rogers et al. 2016）。回放研究需要对照，以确保动物是对投射声音作出反应，而不是对设备的噪声/嗡鸣或新声音的新奇性作出反应。当前的声分析和声音生成软件允许操纵许多声音特征，可用作对照。研究者使用的对照类型有几种：1）仅打开设备以复制电子/背景噪声。2）播放动物自身的声音，但倒放。这会以不同的顺序投射实际声音的相同频率、振幅和时间关系。3）以更高或更低的速度播放动物的声音。这将投射的声音转换到不同的频率范围。4）播放经过部分滤波的叫声。5）播放对动物完全新奇的声音，例如来自其从未遇到过的另一物种的声音、音乐、机械噪声或人类语音。6）播放动物自然环境的典型声音。

#h2[3.5 陆地野外研究的注意事项]
如果在陆地上录音，从车辆上进行（例如在卡车调查蝙蝠声音时），地面产生的噪声可能是一个问题。事实上，Borkin et al.（2019）报告了新西兰公路上蝙蝠活动与夜间交通量之间的负相关关系；当交通量增加时，探测到蝙蝠的概率降低。这些研究者使用固定式自动蝙蝠探测器来避免自身的道路噪声。一些解决方案包括：停车并关闭车辆，在安静中录音；使用新铺设的沥青路面而非较旧且噪声较大的道路或土路；以及使用电动汽车进行车辆样线调查。道路调查很有价值，但减少非生物噪声将使这些样线调查更有价值。陆地录音可能受到附近交通噪声的污染。因此，建议进行样本录音，检查环境噪声，并选择最佳的安静区域。

气温可能是一个问题。Thomas、Zinnel 和 Ferm（1983）在记录威德尔海豹繁殖群落时，将水激活化学加热包放置在录音设备和电池旁边，置于保温箱中，以在南极保持设备温暖达24小时。在极端高温高湿的地点，湿气会积聚在录音机或麦克风上。将录音设备放入带有干燥剂的保温箱中可最大限度地减少湿气问题。在雨林中，设备必须完全防水。在大雨期间，动物的声音要么听不到，要么被雨声掩蔽。

陆地环境中生物声学研究的一个常见问题是有声学活性的非目标动物的存在。如果非目标物种在特定频带内鸣叫，也许可以将其声音滤除，但在许多情况下这是不可能的。一些分析软件允许定义目标物种叫声的频率和振幅，并在录音中自动仅识别这些叫声。然而，在许多情况下，找到只有单个动物发声的地点和时间，是获得高质量录音的最佳机会。

对于蝙蝠等动物，一个良好的解决方案是使用独立且耐候的单元（见第2章关于蝙蝠探测器的章节）。每个单元可包括接收换能器、存储设备或编程为间隔录音的笔记本电脑，并可由可充电电池组或太阳能板供电。数据可每日、每周、每月回收，甚至在Wi-Fi附近上传以进行自动数据检索。蝙蝠探测器阵列已被用于记录蝙蝠的超声叫声，以及采样声景、估计生物多样性和估计物种密度（Carles et al. 2007; Sherwin et al. 2000）。

#h2[3.6 水生野外研究的注意事项]
淡水中的研究对设备而言比盐水环境更容易；盐水的腐蚀性要求水下设备使用后用淡水冲洗，录音机和水听器需擦拭以去除从空气中沉积的盐水。当然，无论设备部署在盐水、淡水还是陆地上，使用后擦拭并干燥所有设备以避免生锈或沉积物积累，都是良好的做法。

水听器等设备的维护和校准已被证明对长期监测研究和数据完整性非常重要。这包括诸如水听器的压力额定值和防水电缆的长度等考虑因素；电缆越长，阻抗越高，信号衰减越大。一些塑料涂层电缆如果长时间部署，容易受到海洋生物、鲨鱼咬伤甚至海胆的损坏。聚四氟乙烯（PTFE）涂层电缆较不易受到此类损坏。此外，声学释放机构（用于使设备浮出水面）在被海洋生物附着时可能发生故障。在一篇关于水下声景生态学用于监测栖息地健康（特别是鱼类产卵）的综述中，Lindseth 和 Lobel（2018）总结了当前的录音和采样方法，包括水生声学数据分析中常用的指标。他们指出，设备特别是水听器已取得显著的技术进步。

在水生环境中，根据船上运行的电子设备类型（例如灯、无线电、冰柜、发电机、绞车、风扇、空调或加热器），船舶接地不当可能产生电子干扰。船上接地问题的一个快速解决方法是 dropping 一根裸线入水，另一端连接到录音设备。然而，可能需要反复试验的方法来解决这个问题。

水流噪声是一个在录音中产生伪影的问题。水流经过水听器及其系泊系统产生的噪声可形成湍流和小涡流（涡旋脱落）。这些导致水听器周围波动的压力被水听器感测到，并在 recordings 中表现为噪声。但这种“噪声”并非由传播的声波引起，因此也不是由环境中的声音引起的。它是一种伪迹。水流噪声在河流中常常是个问题，在近海也是如此（参见 Erbe et al. 2015 中图 3.3 声谱图中标注的水流噪声）。它可能需要使用屏蔽罩或导流板，或将水听器放置在受庇护的区域。

录音声学标记附着在海洋动物身上，以记录它们的发声，并研究与动物产生的声音相比，人为噪声在海洋环境中的影响。在这种情况下，水流噪声（仅由水流经标记周围而产生）可能是有用的，因为它可以测量鲸的速度（von Benda-Beckmann et al. 2016; 图 3.9）。然而，背景噪声的干扰也是一个常见问题。遗憾的是，调查船在作业时会产生噪声。因此，为避免录音过程中不必要的机械背景噪声，应关闭任何非必要设备（如发动机、泵、过滤器、风扇、发电机、灯、冰箱、绞车等）。然而，渔船、军用船、科研船和观鲸船的经营者往往不愿意这样做。或者，这些船只的声音可以在录音或分析过程中被滤除。

在河流或浅海沿岸地区，水流和潮汐输送沉积物，可能产生噪声。当整个录音被不停地在水听器上来回沙沙作响的沙子所毁坏时，可能会令人相当震惊，产生 10 Hz 到 2 kHz 之间的噪声（Erbe 2009）。也许更有趣的浅水“系泊噪声”发生在一群十几岁的女孩游到系泊处，抓住浮标并唱了 20 分钟 ABBA 歌曲的时候——录音非常清晰。整个录音过程不得不被丢弃（Erbe 2013）。

同样，固定在水听器上的船、小船、浮标或码头会上下浮动，并产生虚假信号，例如水流经过水听器时的水流噪声，以及水听器深度变化时静水压力变化产生的伪迹。录音可能被此类信号饱和。这种噪声可以通过用弹力绳悬挂水听器、通过悬链线将浮动水听器与水面解耦，或将水听器安装在海床上来减少（图 3.10；另见第 2 章关于 PAM 系统的章节）。减少水流噪声的另一种解决方案是使用声呐浮标或抗垂荡浮标（见第 4 章关于声呐浮标的章节中的照片）。声呐浮标的长电缆起到弹力绳的作用，以阻尼水听器的垂直振荡。声呐浮标与船只的自噪声隔离，但在船只移出范围之前会探测到来自船只的声音。

局部声音传播条件会影响录音（见第 6 章关于水下声音传播的内容）。测量和理解研究区域内的声速剖面非常重要，以了解信号的传播模式和范围，这些会影响录制的 sound。多年来，世界各国的海军使用一次性、电池供电的 CTD（电导率、温度、深度）单元测量声速剖面，这些单元被抛入海洋，当单元在水中下落并展开一根长铜线时，数据被发送回船上。这些单元未被回收。如今，使用的是可回收的数字 CTD 单元。声速剖面可能在一天之内发生变化——在海面以下最上面的几米内。Turl 和 Thomas（1992）记录到，在美国夏威夷 Kaneohe 湾的目标探测距离实验中，一头伪虎鲸（Pseudorca crassidens）在进行回声定位时，上午的表现始终优于下午；也就是说，鲸在上午能够在更远的距离探测到目标。在上午和下午的测试之前进行 CTD 测量后，研究人员意识到，由于中午的降雨，两个时段之间的水柱以及声速剖面非常不同。

由于海面和海底形成的边界距离很近，浅水中的声传播尤为复杂（Rogers and Cox 1988）。声音被反射、

在这些边界处被散射和吸收。与深水相比，浅水中低频声音的衰减要大得多。Rogers and Cox（1988）提出，在深度小于1 m的水中能够传播的最低频率约为300 Hz，但这在很大程度上取决于海底的性质（沙、岩石或泥）。

环境噪声是一个无处不在的问题，可能会掩蔽所需记录的信号（参见第7章关于声景的内容）。风和降水在从近岸到近海的区域产生水下噪声。在极地地区，冰的爆裂声和开裂声可能主导声景。当把一个水听器投放到一群南极威德尔海豹旁边的冰覆盖水域中时（JAT，个人观察），竟然听到了约2 km外新西兰南极研究站广播电台的音乐！从微小的鼓虾到巨大的歌唱鲸类，各种生物也可能掩蔽目标物种的记录。船舶噪声在世界海洋中几乎无处不在，因此在安静的水环境中获取目标物种的记录可能很困难。

#h2[3.7 圈养动物研究的注意事项]
由于对圈养动物的饲养和照料有相关规定，针对圈养物种的研究许可和IACUC要求可能更为详细。然而，这些规定往往是针对医学研究中使用的实验室动物（主要是Rattus和Mus）制定的，并未针对野生动物研究作出明确规定或适用。例如，我们中的一位（WLG）不得不说服大学兽医允许使用沙漠沙土而非大鼠垫料来饲养更格卢鼠（Heteromyidae, Dipodomys），以便这些野生动物能够正常进行沙浴和打洞。

动物园和水族馆支持对多种物种（包括濒危物种）进行生物声学研究。在动物园研究圈养动物的一些好处是，它们的背景信息通常是已知的（即野外捕获还是圈养出生、性别、年龄、繁殖史、与其他动物的亲缘关系以及健康状况）。应注意研究健康的动物，而非患病或康复中的动物，以最好地代表其野生同类的声学能力。然而，Therrien et al.（2012）的新兴研究表明，宽吻海豚（Tursiops truncatus）和加州海狮（Zalophus californianus）发声行为的变化实际上可用于指示健康问题（Schwalm 2012）。此外，圈养动物，尤其是那些经过人工手养或在孵化场中培育的动物（如鲑鱼或海鲈），可能表现出一定程度的选择性遗传、脱敏以及对高水平环境声音存在的习惯化。它们对声音的反应可能远不如野生动物敏感。

大多数动物园都存在由扩音器广播、音乐、表演、游乐设施或设施车辆产生的噪声。关键事件，如听到表演音乐或送食物的车辆，可能会影响动物行为；因此，研究不应在这些时段进行。令人想起19世纪90年代Ivan Pavlov的实验中，狗因在铃声响起时喂食而形成行为条件反射（流涎）（条件反应），研究人员需要留意动物行为的规律性触发因素。当然，圈养研究中一个常见的噪声来源是游客、饲养员和维护人员。如果可能的话，最好在人员接近研究地点之前或之后进行研究（即在动物园开放之前或之后）。如果可能，应停止或尽量减少空调、暖气、空气过滤器和照明设备的运行，以减少或消除录音中的背景声音。一些设施将其机械设备隔离在动物环境之外的独立建筑中；这大大减少了动物暴露于噪声的程度。使用声压级计对动物围栏中的噪声进行初步调查，有助于识别任何特别嘈杂或安静的区域。

有时，超声波噪声或水下噪声可能存在而动物园或水族馆工作人员并不知情。我们中的一位（JAT，个人观察）提供了两个例子。在一项关于太平洋白

#imgfig("3.11", [开阔大洋（美国夏威夷卡内奥赫湾）和水池中宽吻海豚回声定位咔嗒声的波形和频谱。水池中咔嗒声的频谱在40 kHz处具有较低频率峰值，声源级较低，为170–185 dB re 1 μPa m。经Springer Nature许可转载。Hearing by Whales and Dolphins，W. W. L. Au、A. N. Popper和R. R. Fay编，第364–408页，Echolocation in dolphins，W. W. L. Au；https://doi. org/10.1007/978-1-4612- 1150-1\_9。 \# Springer Nature, 2000。版权所有], "assets/figs/fig_3_11.png")
侧海豚（Lagenorhynchus obliquidens）的水下听觉研究中，Tremel et al.（1998）发现受试动物在不同日期一致地报告在两个不同的阈值处听到32 kHz信号。对水池中环境噪声的频谱分析揭示了32 kHz附近存在间歇性噪声。因此，在噪声存在的测试日，动物在该频率处的阈值远低于噪声不存在时的测试日。由于该噪声是超声波的，工作人员和研究人员都不知情。在Therrien et al.（2012）的另一项研究中，对宽吻海豚的24小时录音检测到水中几乎连续不断的敲击噪声。动物园工作人员不知道该噪声，潜水员检查水池后发现一个金属门铰链损坏并产生了敲击声。在这两个例子中，工作人员都不知道噪声的存在，而该噪声可能对动物造成困扰并干扰生物声学研究。

研究人员应了解展览环境对动物声学行为的可能影响。例如，生活在高混响混凝土水池中的海豚比在野外进行回声定位的次数更少、幅度更低（图3.11）（Au 2000）。

如今，展览设计师在水池、室内围栏和室外展区中加入不规则的墙壁和地面表面，以尽量减少混响。将信号投射到形状规则（如圆形或方形）且底部平坦的水池中（如在听觉测试期间），可能会形成驻波，导致声场随接收器位置和频率发生剧烈变化。共振水池会在其共振频率处放大声音并衰减其他频率，实质上扭曲了研究人员所需的信号。虽然动物园或水族馆中的混凝土墙壁易于建造和清洁，但它们提供的反射表面往往会产生令人烦恼的洞穴状混响。

在尺寸仅有几米甚至更小的充水水箱中尝试对鱼类或无脊椎动物进行听觉测试和声音暴露实验时，会遇到特殊问题。其复杂性小型水箱中声场的（问题）首先由 Parvulescu（1964）指出，最近由 Duncan et al.（2016）、Grey et al.（2016）、Rogers et al.（2016）以及 Popper and Hawkins（2018）进行了讨论。即使在相当大的水箱中，即使是由简单声源产生的声场也会因与边界（即墙壁、池底和水面）的相互作用而发生改变，并且会随空间和频率快速变化。由此产生的声场可能难以建模，甚至难以表征，且声级可能与自然环境中的声级差异很大。特别是，声音的质点运动分量（鱼类对此敏感）的级别可能非常高。通过添加“马毛”或气泡膜等材料来抑制混响的尝试在高频下可能有效，但对鱼类敏感的低频几乎没有效果，而且在低频下声波波长通常超过水箱的尺寸（Popper and Hawkins 2018）。相比之下，在深水和开阔水域中进行的实验可以建立相对简单、控制良好且可预测的声场（Hawkins 2014）。

Grey et al.（2016）测量了几个大型实验室水箱中的声场，并得出以下结论：1）水箱，即使是大型水箱，也不能作为开阔水域环境的适当替代物。2）水箱壁厚基本上无关紧要。背靠空气的墙壁基本上呈现低阻抗，而与固体基础或地面接触的墙壁呈现由基底材料定义的有限（非刚性）阻抗。3）水箱壁的共振可以主导水下声场特性。4）在水箱壁上衬以吸声材料是徒劳的，因为低频所需的厚度将没有空间容纳鱼类。5）需要同时测量声音的声压和质点运动，并通过计算声压梯度得到的质点运动进行相互验证。需要基于地震加速度计的特殊水听器系统来测量质点运动（见第2章）。

#h2[3.8 数字文件格式]
有几种文件格式可用于保存数字录音。数字文件扩展名包括 WAV、PCM、MP3、au、ram、MIDI、ogg 等。最好使用未压缩格式或 WAV 或 PCM（脉冲编码调制）格式进行录音，以便进行忠实的频谱分析。

MP3 是一种数字音频编码格式，使用数据压缩来减小文件大小。它是消费类音频的常见音频格式，也是用于音乐传输和播放的数字音频压缩的事实标准。然而，MP3 文件和其他压缩方法不适合频谱分析，因为压缩仅保留高达 16 kHz（即人类听觉范围）频带内的信号。因此，使用 MP3 文件进行频谱分析在 16 kHz 以上不可靠。基于心理声学的压缩算法除了将频率限制在 16 kHz 以下（在更高压缩比下甚至更低）之外，还会丢弃人类听不到的精细细节。压缩引入的切口在声谱图中表现为令人不快的“空洞”，并可能破坏可能具有意义的细节。然而，MP3 文件对于已知声音的时间和空间模式的生态监测可能很有价值。

少数数字录音机提供免费无损音频编解码器（FLAC）格式，其压缩程度较低，可在不丢失细节的情况下将存储空间减少多达 50%。此外，少数数字录音机采用直接流数字（DSD）格式；这是一种专有系统，用于为超级音频 CD 数字重建可听信号，使用 delta-sigma 1 位 A/D 转换器，采样率为 2.8 或 5.6 MHz。由于 1 位 A/D 转换器进行的 delta-sigma 转换的固有特性，这些录音机有潜力记录远超 100 kHz 的频率，但高频噪声会增加。以 DSD 格式制作的录音进行频谱分析是合适的。

波形声音文件（WAV；由 Microsoft 创建）可能是存储音频样本的常见格式中最简单的一种。与MPEG 和其他压缩格式不同，WAV 文件及其衍生物（如广播波形文件 BWF）以“原始”方式存储样本，除数据格式化外不使用任何预处理。当有录音文件格式选择时，应选择 WAV（或 BWF）格式，而不是 MP3 格式。

在连续录音时，WAV 文件可能变得相当大，从而难以用声音分析软件处理。例如，以 96 kHz 和 24 位采样 1 小时的 WAV 录音将占用大约 1 GB 的存储容量（96,000 样本/秒 × 24 位 × 1 字节/8 位 × 60 分钟 × 60 秒/分钟 = 1.04 GB）。因此，如果需要长时间监测，选择适当的采样率以节省存储空间很重要。例如，如果中频鱼类声音是主要关注特征，那么仅以 22 kHz 或更低的采样频率采样即可。有几种可能的采样频率，有时还有位深选择（16 或 24 位），但并非所有录音机都有。一些录音机可以限制每个录音文件的最大大小。或者，可以采用录音协议来限制每次录音的长度。

#h2[3.9 数据存储]
所有存储介质都应仔细标注何人、何事、何地、何时。每个录音时段应有一个唯一编号。创建录音编号的主目录可以使研究人员能够与日志本中的元数据进行交叉引用。

磁性介质，包括磁带（如开盘带、盒式磁带或 DAT 磁带）和计算机硬盘，需要存放在干燥、避光且远离任何类型磁场的区域。暴露于磁体可能会擦除数据。如果磁带不经常播放，紧密 packed 的磁带可能会从一段“渗”到另一段，从而污染数据。因此，将磁带上的旧录音转换为现代存储介质对于保存历史声景和动物的数据免于丢失正变得迫在眉睫。

将模拟格式转换为数字格式时，通常使用 A/D 转换器，采样频率必须至少是所记录最高频率的两倍，并且录音者需要确保存储介质的参数适合任务。有许多免费软件应用程序可用于将模拟格式转换为数字格式。

数字录音的存储可以在硬盘、光盘驱动器、固态存储器或互联网云上进行。蓝牙（一种无线技术标准）可在短距离内提供固定设备和移动设备之间可靠的数据交换。蓝牙使用 UHF 无线电波，在短距离内有效。

#h2[3.10 录音归档]
经过妥善整理的录音对于评估声景、环境噪声以及动物存在/缺失和声学行为随时间的变化至关重要。例如，美国海军在加利福尼亚海岸附近进行的水下录音表明，过去 60 年（从 1960 年代起）海洋背景噪声级持续增加。Marie Poland Fish 是一位海洋学家和海洋生物学家，她记录并分析了从哺乳动物到贻贝的 300 多种海洋生物的声音。她的工作（在 Fish and Mowbray 1970 中描述并提供了声谱图）帮助美国海军将鱼类和其他动物的声音与潜艇发出的声音区分开来，并且仍然是分析海洋鱼类声音的主要来源。

座头鲸歌曲的录音可追溯至20世纪70年代，并持续记录了不同种群内其歌曲的年度变化。Williams et al. (2013) 研究了雄性稀树草鹀（Passerculus sandwichensis）在三十年间（1980–2011）于新不伦瑞克省芬迪湾肯特岛录制的歌曲变化。对白冠带鹀（Zonotrichia leucophrys）歌曲的终生录制发现，它们会记住在10–50日龄时听到的音节，并在其一生中唱同一首歌。相比之下，对北方小嘲鸫（Mimus polyglottos）的终生录制发现，它们终生都在向自己的歌曲中添加元素。只有长期存档数据才能用于分析这些趋势。在全球变暖和冰层加速融化的时代，来自极地地区的存档录音可能对监测气候变化速率（通过量化冰裂噪声）以及对声景和生态的影响起到关键作用（Obrist et al. 2010）。这里的关键启示是，良好的研究实践配合可靠的记录和数据存档，能够为未来的知识生成提供支持。

#h2[3.11 生物声学数据存储库]
Hafner et al. (1997) 指出，附带辅助数据的动物录音收藏是生物声学研究丰富的参考材料来源。通过转换为数字格式来存档模拟数据，在保存数据以供未来使用方面发挥了重要作用。来自不同地区和时期的物种特异性声音，连同相关的凭证标本和元数据，可在多个机构供研究人员使用。所有收藏及其对应链接截至2022年6月13日均有效。在欧洲，录制动物声音尤其是鸟鸣有着悠久的传统，许多收藏已以黑胶唱片和CD形式出版，主要在法国和英国。1969年，英国野生声音图书馆2建立了超过160,000份记录详实的野外录音的馆藏，涵盖来自许多地区的所有发声动物类别。超过10,000种无脊椎动物、昆虫、两栖动物、爬行动物、鱼类、鸟类和哺乳动物，包括许多稀有和受威胁物种。其中大量录音是由BBC自然历史部为广播制作的。英国图书馆支持了一项公民科

学项目，于2015年绘制了英国海岸声景地图。3 其他欧洲在线声音库包括：Tierstimmen Archiv4 （约120,000份声音录音；德国柏林自然博物馆）Xeno-Canto5（约10,250种鸟类的595,000份录音，荷兰莱顿Naturalis生物多样性中心），以及FonoZoo6 （1621种动物的11,657份录音；西班牙马德里国家自然科学博物馆（CSIC）动物声音库）。

在美国，Macaulay Library7（Cornell Lab of Ornithology, Ithaca, NY, USA）归档了较早的模拟、数字和视频录音。迄今为止，其馆藏约有2400万张照片、915,000份音频和192,000份视频录音可供研究人员使用。K. Lisa Yang保护生物声学中心8 （Cornell Lab of Ornithology, Ithaca, NY, USA）涵盖一切与“鸟类”相关的内容，包括公民科学以及鸟类学方面精湛的指南和信息（包括鸟类鸣声识别应用程序和鸟类摄像头）。西南生物学博物馆9（University of New Mexico, Albuquerque, NM, USA）和脊椎动物学博物馆10（University of California, Berkeley, CA, USA）拥有数十万份编目的自然史期刊和凭证标本，并于2000年代开始将鸟类发声与凭证标本相关联。这些博物馆馆藏已表现出在2023年之前纳入蝙蝠叫声库的意愿。Watkins声音图书馆11（Woods Hole Oceanographic Institution, Woods Hole, MA, USA）提供了特别优质的海洋哺乳动物声音馆藏，并设有一个突出的“精选”片段栏目，包含1694段声音3 https://www.bl.uk/sounds-of-our-shores 4 http://www.tierstimmenarchiv.de/ 5 https://www.xeno-canto.org/ 6 http://www.fonozoo.com/index\_eng.php 7 http://macaulaylibrary.org 8 https://www.birds.cornell.edu/ccb/ 9 https://arctosdb.org/; http://www.msb.unm.edu/ 10 http://mvz.berkeley.edu/General\_Information.html 11 https://cis.whoi.edu/science/B/whalesounds/index.cfm

#imgfig("3.12", [商业公司及其他机构销售由Bernie Krause等研究人员录制的动物声音和声景。录制和分析自然声音既有成就感又富有洞见，可以成为产生知识的深刻源泉。左], "assets/figs/fig_3_12.png")
片段，这些片段被认为来自32种不同海洋哺乳动物物种，具有更高的声音质量和更低的噪声。

多家商业公司销售自然声音的黑胶唱片和CD。Bernie Krause12 （Wild Sanctuary, Glen Ellen, CA, USA; 图3.12）在研究人员、商业机构和艺术家中独树一帜。来自Wild Sanctuary网站：“Wild Sanctuary音频档案代表了自1960年代末以来大量而重要的整体栖息地野外录音和精确元数据收藏。这一独特的生物声学资源包含海洋和陆地声景，代表了从幼虫到大型哺乳动物的生物之声，以及它们所来自的众多热带、温带和北极生物群落。目录目前包含超过4500小时的野生声景和超过15,000个已识别的生命形式。”声学世界不仅触手可及，而且这个世界正变得可供所有人聆听。

照片由作者拍摄；右图，“Capturing the sounds of the lake”由S. Shiller拍摄；https://www.flickr.com/photos/ 12289718\@N00/9454414945；依据CC BY 2.0许可；https://creativecommons.org/licenses/by/2.0/

#h2[3.12 小结]
与科学的其他领域一样，应采用生物声学研究的良好实践，并认识到该研究的伦理意涵。本章提供了陆地、水生和圈养研究的考虑事项清单——随着技术和声学世界获取途径的改善，这份清单无疑将得到改进。进行高质量、有意义的声学录音不再需要大型、沉重和昂贵的设备。声学数据的重要性超出项目的直接范围，但数据必须用元数据（包括野外记录和辅助信息）充分记录，并以一种能够保存并可供未来研究访问的方式存储。还讨论了设计良好的数据表对于便捷数据录入和分析的重要性，以及研究设计的特殊考虑事项。向动物播放声音是生物声学家常用的方法，并推荐了播放和对照的程序。

若干声音图书馆可公开用于研究。这些机构投入了大量时间将模拟录音转换为数字格式，以便更永久地保存。动物和自然声音的CD现已可商业购买。档案馆可用于教育和研究。当我们评估与全球变暖相关的当前假说时，或许我们能够听到世界的变化。

#h2[3.13 附加资源]
来自eBird的录音技巧：https://www. macaulaylibrary.org/how-to/recordingtechniques/ • 生物声学设备和野外技术，Centro Interdisciplinare di Bioacustica e Ricerche Ambientali, Università degli Studi di Pavia：http://www.unipv.it/cibra/edu\_equip ment\_uk.html • 《所有分类群生物多样性调查与监测的野外录音技术和方案手册》（Eymann et al. 2010）：https://issuu.com/ysamyn/docs/ abctaxa\_vol\_8\_part1\_lr所有网络资源最后访问日期为2022年6月13日。

#h2[参考文献]
#ref-entry[Amorim MCP, Simões JM, Fonseca PJ, Turner GF (2008) Species differences in courtship acoustic signals among five Lake Malawi cichlid species (Pseudotropheus spp.). Fish Biol 72:1355–1368. https://doi.org/10.1111/j.1095-8649.2008.01802.x]
#ref-entry[Au WWL (2000) Chapter 9: Echolocation in dolphins. In: WWL A, Popper AN, Fay RR (eds) Hearing by whales and dolphins. Springer-Verlag, New York, pp 364–408]
#ref-entry[Beecher MD, Burt JM (2004) The Role of Social Interaction in Bird Song Learning. Curr Dir Psychol Sci 13:224–228. https://doi.org/10.1111/j.0963-7214.2004.00313.x]
#ref-entry[Borkin KM, Smith DHV, Shaw WB, McQueen JC (2019) More traffic, less bat activity: the relationship between overnight traffic volumes and Chalinolobus tuberculatus activity along New Zealand highways. Acta Chiropterologica 21:321–329. https://doi.org/10.3161/15081109ACC2019.21.2.007]
#ref-entry[Carles F, Torre I, Arrizabalaga A (2007) Comparison of Sampling Methods for Inventory of Bat Communities. J Mammal 88:526–533. https://doi.org/10.1644/06-MAMM-A-135R1.1]
#ref-entry[Charrier I, Mathevon H, Aubin T (2013) Bearded seal males perceive geographic variation in their trills. Behav Ecol Sociobiol 67(10):1679–1689. https://doi.org/10.1007/s00265-013-1578-6]
#ref-entry[Clark CW, Clark JM (1980) Sound playback experiments with southern right whales (Eubalaena australis). Science 20:663–665]
#ref-entry[Davis J (1958) Singing behavior and the gonad cycle of the Rufous-sided towhee. Condor 60:308–336]
#ref-entry[Deecke V (2003) Seals are guided by voices. Discover April p. 17.]
#ref-entry[Duncan AJ, Lucke K, Erbe C, McCauley RD (2016) Issues associated with sound exposure experiments in tanks. Proc Meet Acoust 27(1):070008. https://doi.org/10.1121/2.0000280]
#ref-entry[Emlen ST (1972) An Experimental Analysis of the Parameters of Bird Song Eliciting Species Recognition. Anim Behav 41:130–171]
#ref-entry[Erbe C (2009) Underwater noise from pile driving in Moreton Bay, Qld. Acoust Aust 37(3):87–92]
#ref-entry[Erbe C (2013) Underwater noise of small personal watercraft (jet skis). J Acoust Soc Am 133(4):EL326–EL330. https://doi.org/10.1121/1.4795220]
#ref-entry[Erbe C, Verma A, McCauley R, Gavrilov A, Parnum I (2015) The marine soundscape of the Perth Canyon. Prog Oceanogr 137:38–51. https://doi.org/10.1016/j.pocean.2015.05.015]
#ref-entry[Erbe C, Marley S, Schoeman R, Smith JN, Trigg L, Embling CB (2019) The effects of ship noise on marine mammals--A review. Front Mar Sci 11. https://doi.org/10.3389/fmars.2019.00606]
#ref-entry[Eymann J, Degreef J, Hauser C, Monje JC, Samyn Y, VanDerSpiegel D (2010) Manual on field recording techniques and protocols for all taxa biodiversity inventories and monitoring. Abc Taxa series, The Belgian Development Corporation, Brussels, Belgium http://www.abctaxa.be ISSN 1784-1291.]
#ref-entry[Filatova OA, Fedutin ID, Burdin AM (2011) Responses of Kamchatkan fish-eating killer whales to playbacks of conspecific calls. Mar Mam Sci 27(2):E26–E42]
#ref-entry[Fish MP, Mowbray WH (1970) Sounds of Western North Atlantic fishes. A reference file of biological underwater sounds. The John Hopkins Press, Baltimore, MA, USA, 207 p]
#ref-entry[Gannon WL (1999) Tamias siskiyou. In: Wilson DE, Ruff S (eds) Complete book of North American Mammals. Smithsonian Institution Press, Washington, DC]
#ref-entry[Gannon WL (2014) Integrating research ethics with graduate education in Geography. J Geography High Ed 38:481–499. https://doi.org/10.1080/03098265.2014.958656]
#ref-entry[Gluck JP (1998) The death of a vagrant bird. In: Orlans BF, Beauchamp TL, Dresser R, Morton D, Gluck JP (eds) The human use of animals; Case studies in ethical choice. Oxford University Press, New York, pp 191–208]
#ref-entry[Grey MD, Rogers PH, Popper AN, Hawkins AD, Fay RR (2016) Large tank acoustics: How big is big enough? In: Popper AN, Hawkins A (eds) The effects of noise on aquatic life II, Advances in experimental Medicine and biology. Springer Science + Business Media, New York. https://doi.org/10.1007/978-1-4939-2981-8\_43]
#ref-entry[Hafner MS, Gannon WL, Salazar-Bravo J, Alvarez-Castaneda ST (1997) Mammal collections of the Western Hemisphere: a survey and directory of existing collections. In: American Society of Mammalogists. Allen Press, Lawrence KS, p 97. ISBN 0-89338-055-5. http://www.mammalsociety.org/uploads/committee\_files/collsurvey.pdf]
#ref-entry[Hawkins AD (2014) Examining fish in the sea: a European perspective on fish hearing experiments. In: Popper AN, Fay RR (eds) Perspectives on auditory research. Springer 247 Handbook of Auditory Research, p 50. https://doi.org/10.1007/978-1-4614-9102-6\_14]
#ref-entry[Hawkins AD, Roberts L, Cheesman S (2014) Responses of free-living coastal pelagic fish to impulsive sounds. J Acoust Soc Am 135(5):3101–3116]
#ref-entry[Hayes SA, Kumar A, Costa DP, Mellinger DK, Harvey J (2004) Evaluating the function of the male harbour seal, Phoca vitulina, roar through playback experiments. Anim Behav 67:1133–1139. https://doi.org/10.1016/j.anbehav.2003.06.019]
#ref-entry[Kissner KJ, Forbes MR, Secoy DM (1997) Rattling behavior of prairie rattlesnakes (Crotalus viridis viridis, Viperidae) in relation to sex, reproductive Status, Body Size, and Body Temperature. Ethology 103(12):1042–1050. https://doi.org/10.1111/j.1439-0310.1997.tb00146.x]
#ref-entry[Kunz TH, Parsons S (eds) (2009) Ecological and behavioral methods for the study of bats, 2nd edn. The John Hopkins Press, Baltimore, MD, p 920]
#ref-entry[Lindseth AV, Lobel PS (2018) Underwater soundscape monitoring and fish bioacoustics: a review. Fishes 3:1–15. https://doi.org/10.3390/fishes3030036]
#ref-entry[Mobley JR Jr, Herman IM, Frankel AS (1988) Responses of wintering humpback whales (Megaptera novaeangliae) to playback of recordings of winter and summer vocalisations and of synthetic sound. Behav Ecol Sociobiol 23:211–223]
#ref-entry[Morton SL, Morton ES (1998) Sound playback studies. In: Evans CS (ed) Animal acoustic communication. Springer-Verlag, Berlin, pp 323–352]
#ref-entry[Myrberg AA Jr, Riggio RJ (1985) Acoustically mediated individual recognition by a coral reef fish (Pomacentrus partitus). Anim Behav 33:411–416]
#ref-entry[Obrist MK, Pavan G, Sueur J, Riede K, Llusia D, Márquez R (2010) Bioacoustic approaches in biodiversity inventories. In: Manual on field recording techniques and protocols for all taxa biodiversity inventories, Abc Taxa series, vol 8, http://www.abctaxa.be, ISSN 1784-1291 edn. The Belgian Development Corporation, Brussels, pp 68–99]
#ref-entry[Parvulescu A (1964) Problems of propagation and processing. In: Tavolga WN (ed) Marine bio-acoustics. Pergamon Press, Oxford, pp 87–100]
#ref-entry[Popper AN, Hawkins AD (2018) The importance of particle motion to fishes and invertebrates. J Acoust Soc Am 143(1):470–488. https://doi.org/10.1121/1.5021594]
#ref-entry[Prat Y, Taub M, Yovel Y (2016) Everyday bat vocalizations contain information about emitter. Nature 39419(2016):1. https://doi.org/10.1038/srep39419]
#ref-entry[Rogers PH, Cox M (1988) Underwater sound as a biological stimulus. In: Atema J, Fay RR, Popper AN, Tavolga WN (eds) Sensory biology of aquatic animals. Springer-Verlag, New York, pp 131–149]
#ref-entry[Rogers PH, Hawkins AD, Popper AN, Fay RR, Grey MD (2016) Parvulescu revisited: small tank acoustics for bioacousticians. In: Popper AN, Hawkins A (eds) The effects of noise on aquatic life II, Advances in experimental medicine and biology. Springer Science + Business Media, New York. https://doi.org/10.1007/978-1-4939-2981-8\_43]
#ref-entry[Schwalm A (2012) Analysis of aerial vocalizations of California sea lions in rehabilitation as an indicator of health. PhD Dissertation, Western Illinois University.]
#ref-entry[Sherwin RE, Gannon WL, Haymond S (2000) The efficacy of acoustic techniques to infer differential use of habitat by bats. Acta Chiropterologica 2(2):145–153]
#ref-entry[Simpson SD, Radford AN, Tickle EJ, Meekan MG, Jeffs AG (2011) Adaptive avoidance of reef noise. PLoS One 6(2):e16625. https://doi.org/10.1371/journal.pone.0016625]
#ref-entry[Slobodchikoff CN, Ackers SH, Van Ert M (1998) Geographical variation in alarm calls of Gunnison’s prairie dogs. J Mammal 79:1265–1272]
#ref-entry[Slobodchikoff CN, Perla BS, Verdolin JL (2009) Prairie dogs: Communication and community in an animal society. Harvard University Press, Boston, MA]
#ref-entry[Smith AT, Nagy JD, Millar CI (2016) Behavioral ecology of American pikas (Ochotona princeps) at Mono Craters, California: Living on the edge. West N Am Nat 76(4):459–484]
#ref-entry[Therrien SC, Thomas JA, Therrien RE, Stacey R (2012) Time of day and social change affects underwater sound production of bottlenose dolphins (Tursiops truncatus) at the Brookfield Zoo. Aquat Mamm 38(1):65–75]
#ref-entry[Thomas JA, DeMaster DP (1982) An acoustic technique for determining haulout pattern in leopard (Hydrurga leptonyx) and crabeater (Lobodon carcinophagus) seals. Can J Zool 60(8):2028–2031]
#ref-entry[Thomas JA, Zinnel KC, Ferm LM (1983) Analysis of Weddell seal (Leptonychotes weddelli) vocalizations using underwater playbacks. Can J Zool 61:1448–1456]
#ref-entry[Thomas JA, Friel B, Yegge S (2016) Restoring duetting behavior in a mated pair of buffy cheeked gibbons after exposure to construction noise at a zoo through playbacks of their own sounds ASA abstract Dec 2016.]
#ref-entry[Tremel DP, Thomas JA, Ramirez KT, Dye GS, Bachman WA, Orban AN, Grimm KK (1998) Underwater hearing sensitivity of a Pacific white-sided dolphin, Lagenorhynchus obliquidens. Aquat Mamm 24(2):63–69]
#ref-entry[Turl CW, Thomas JA (1992) Possible relationship between oceanographic conditions and long-range target detection by a false killer whale. In: Thomas JA, Kastelein RA, Supin AY (eds) Marine Mammal Sensory Systems. Plenum Press, New York, pp 421–432. 773 pp. ISBN 9780306443510]
#ref-entry[Tyack P (1983) Differential responses of humpback whales, Megaptera novaeangliae, to playback of song or social sounds. Behav Ecol Sociobiol 13:49–55]
#ref-entry[von Benda-Beckmann AM, Wensveen PJ, Samarra FIP, Beerens SP, Miller PJO (2016) Separating underwater ambient noise from flow noise recorded on stereo acoustic tags attached to marine mammals. J Exp Biol 219, 2271–2275. https://doi.org/10.1242/jeb.133116.]
#ref-entry[White M (2013) The ethical flap over birdsong apps. National Geographic, https://www.nationalgeographic.com/news/2013/6/130614-bird-watching-birdsong-smartphone-app-ethics/]
#ref-entry[Williams H, Levin II, Ryan-Norris D, Newman AEM, Wheelwright NT (2013) Three decades of cultural evolution in Savannah Sparrow songs. Anim Behav 85(1):213. https://doi.org/10.1016/j.anbehav.2012.10.028]
#ref-entry[Yegge SA (2012) Playbacks of conspecific vocalizations and music to Gabriella’s crested gibbons at Niabi Zoo to restore their duetting behavior Western Illinois University. PhD Dissertation.]
#ref-entry[Young S, Carr A, Jones G (2018) CCTV enables the discovery of new barbastelle (Barbastella barbastellus) vocalizations and activity pattern near a roost. Acta Chiropterologica 20:262–272]
#ref-entry[Zelick R, Mann DA, Popper AN (1999) Acoustic communication in fishes and frogs. In: Fay RR, Popper AN (eds) Comparative hearing: fish and amphibians. Springer-Verlag, New York, pp 363–411]

#block(above: 0.8em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.6pt, fill: luma(75))
  Open Access This chapter is licensed under the terms of the Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/), which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if changes were made.
]
#imgfig("3.3", [野外条件往往与受控实验室环境形成鲜明对比。在美国内华达州，正在努力将蝙蝠（汤氏大耳蝠，Corynorhinus townsendii）从金矿作业中排除（左上）。录音确保在因矿物开采而摧毁隧道系统之前将动物排除。确定了缓解地点（右上），这些地点设有大门并受到保护，供蝙蝠安全栖息。偶尔的采样通过活体捕捉（左下）和声学监测（右下）完成。除左下照片外，所有照片均由作者拍摄（左下：MNH 野外生物学家采集蝙蝠标本，摄影 Florante A. Cruz；https://www.wikiwand.com/en/UPLB\_Museum\_of\_Natural\_History；按 CC BY-SA 4.0 许可；https://creativecommons.org/licenses/by-sa/4.0/）。], "assets/figs/fig_3_3.png")
#imgfig("3.7", [黍鲱（Sprattus sprattus）鱼群对声音暴露的响应。垂直线表示每个声音序列的开始和结束。(a) 一个中等大小黍鲱鱼群的回声图，在声音开始后突然中断，几秒后重新出现为一个更密集的鱼群，位置略微更靠近海床。(b) 一个中等大小的黍鲱鱼群在声音开始时中断，几秒后重新出现在略微更靠近海床的位置。(c) 一个大型黍鲱鱼群在声音开始时中断，并在更深处以较低密度重新出现。(d) 一个小型黍鲱鱼群因声音暴露而密度增加。引自 Hawkins 等 2014。© Acoustical Society of America, 2014。版权所有。], "assets/figs/fig_3_7.png")
#imgfig("3.8", [使用两种不同鸟类鸣声的回放实验示意图。录音和扬声器应匹配原始信号的频率范围和电平。由G Pavan提供], "assets/figs/fig_3_8.png")
#imgfig("3.9", [非动物产生的声音会对水生录音产生不利影响，除非研究有一套能够区分噪声与动物发声的系统。仅仅将水听器或标记附着在海洋哺乳动物身上，就可能因水流绕过附着物体而产生流动噪声], "assets/figs/fig_3_9.png")
#imgfig("3.10", [避免噪声伪影的系泊方案：(a) 记录仪置于海床上，(b) 记录仪通过弹力绳和降落伞状浮标悬挂于浮体下方，(c) 记录仪通过悬链线悬挂（Erbe et al. 2019）。\# Erbe], "assets/figs/fig_3_10_zh.png")
#v(0.4em)
#fnblock[A. Hawkins The Aquatic Noise Trust, Kincraig, Blairs, Aberdeen, UK]
#fnblock[The Author(s) 2022 C. Erbe, J. A. Thomas (eds.), Exploring Animal Behavior Through Sound: Volume 1, https://doi.org/10.1007/978-3-030-97540-1\_3]
#fnblock[1 https://www.wildlifeacoustics.com/products/echometer-touch-2-pro-ios 和 https://www.wildlifeacoustics. com/products/kaleidoscope-pro；访问日期2022年6月13日]
#fnblock[(2012)]
#fnblock[et al.; https://www.frontiersin.org/articles/10.3389/fmars. 2019.00606/full。根据 Creative Commons Attribution License (CC BY) 发布；https://creativecommons. org/licenses/by/4.0/]
#fnblock[2 https://www.bl.uk/collection-guides/wildlife-and-envi ronmental-sounds；访问于2022年6月13日]
#fnblock[12 http://www.wildsanctuary.com/]
#fnblock[更多交通，更少蝙蝠活动：新西兰公路沿线夜间交通量与Chalinolobus tuberculatus活动之间的关系。Acta Chiropterologica 21:321–329. https://doi.org/10. 3161/15081109ACC2019.21.2.007 Carles F, Torre I, Arrizabalaga A (2007) 比较]
#fnblock[蝙蝠群落清查的采样方法。J Mammal 88:526–533. https://doi.org/10.1644/06- MAMM-A-135R1.1]
#fnblock[(2016) 大型水槽声学：多大才算足够大？载于：Popper AN, Hawkins A (编) 噪声对水生生物的影响 II，实验医学与生物学进展。Springer Science + Business]
#fnblock[颗粒运动对鱼类和无脊椎动物的影响。J Acoust Soc Am 143(1):470–488. https://doi.org/10.1121/1. 5021594]
#fnblock[海洋学条件与伪虎鲸远距离目标探测之间的关系。In: Thomas JA,]
#fnblock[本章中的图像或其他第三方材料均包含在本章的Creative Commons许可中，除非在材料的署名行中另有说明。如果材料未包含在本章的Creative Commons许可中，且您的预期使用未获法定法规许可或超出许可使用范围，则您需要直接向版权持有人获得许可。]