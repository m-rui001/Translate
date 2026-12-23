#import "../template.typ": *

#h1[第 1 章　声音记录与分析设备的历史]
#align(center)[#text(size:9.8pt, fill:luma(60))[Gianni Pavan、Gregory Budney、Holger Klinck、Hervé Glotin、Dena J. Clink 和 Jeanette A. Thomas]]
#v(0.35em)
#h2[1.1 引言]
几个世纪以来，科学家们已经认识到记录人类、动物和环境声音的重要性。然而，近几十年来，生物声学领域经历了一个非凡的增长期，主要得益于记录和分析声学信号的新技术和新方法的快速发展。该领域最重大的革命是数字记录、数据存储和分析技术的引入， H. Klinck · D. J. Clink K. Lisa Yang保护生物声学中心，康奈尔大学康奈尔鸟类学实验室，美国纽约州伊萨卡 电子邮箱：holger.klinck\@cornell.edu; dena.clink\@cornell.edu

随着1980年左右光盘（CD）的引入而进入消费市场。在“模拟时代”，研究人员不得不携带笨重庞大的设备和电池前往野外地点；录音时长往往受限于磁带和电池的过度消耗。

研究人员使用Kay Sona-Graph™机器制作声音显示的硬拷贝，并拼接声谱图以生成出版用的图件。最初，频率和时间测量是用普通尺子从这些硬拷贝上进行的，感兴趣的信号或声音事件由人类观察者通过聆听手动识别。因此，使用生物声学方法的研究寥寥无几。如今，由于当前设备的可及性、经济性和扩展的录音能力，使用生物声学的研究数量不断增加，研究人员难以跟上其步伐。

本章是作者们在生物声学领域集体经验的汇编，每位作者在 studying 各种陆地和水生环境中发声动物声音方面都拥有丰富的经验。即使考虑到生物声学研究“美好旧时光”的种种不便，作者们也一致认为他们非常幸运能够以研究迷人的动物声音为职业。随着记录和分析技术的进步，从动物声音录音中可提取的信息类型不断增加。目前，物种级别的识别在大多数情况下是可能的，并且取决于目标动物，个体的年龄、性别、繁殖状态、行为、活动模式甚至健康状况都可以从声学录音中估计。声学数据可用于估计发声动物的种群密度，而方言可以指示种群的地理边界。然而，通过声学进行密度估计仍处于起步阶段，需要利用多个传感器对声环境进行空间分析的进一步进展才能变得可靠且广泛适用。在群落层面，整个声环境或声景可用于估计物种丰度和生物多样性。发声行为的变化可以指示环境压力源，如人为噪声或栖息地退化（Pavan 2017）。

最初，陆生动物的声音是用为军事需求、人类语音分析和音乐处理而开发的设备和方法来研究的（Koenig et al. 1946; Potter et al. 1947; Marler 1955）。后来，科学家们对水生动物声音产生了兴趣，水下研究得益于海军用于监测船舶和潜艇噪声的技术。由于换能器（即麦克风和水听器）、录音机和分析设备的频率限制，大多数早期生物声学研究是在可听声范围内（即人类可听频率范围：20 Hz–20 kHz）进行的。即使在数字革命的早期阶段，录音机和分析设备通常也仅限于可听频率。

采集野外录音的一个主要障碍是早期模拟设备的庞大尺寸和重量，以及高功耗，导致录音时间有限。更小、更轻便的录音设备的发展使声学数据的采集变得显著更容易。目前，随着具有大容量固态存储器的微型数字录音机的出现，任何人——包括研究人员、专业人士和业余爱好者——都可以在较长时间内连续采集大量高质量声学数据。然而，使用手持录音机时，人类观察者对动物声学行为的潜在影响是一个令人担忧的问题。通过开发和使用的自主录音机、摄像机和声学动物标签，人类观察者的影响可以最小化，现在可以在偏远地点进行长时间（数天至数月）的无人值守数据采集。

在本章中，我们描述了换能器、录音机和声音分析仪的发展历史，以及这些发展所促进的生物声学领域的进步。录音设备现在可以捕获从次声到超声（分别低于和高于人类听觉范围的声音）的广泛频率范围，并用于从个体和种群研究到整个声景的广泛应用。声音记录和分析领域的数字革命使生物声学领域取得了重大进展（Obrist et al. 2010），并促成了新学科的发展，如计算生物声学（Frommolt et al. 2008）、声学生态学、声景生态学（Pijanowski et al. 2011a, b; Farina 2014）和生态声学（Farina and Gage 2017）。声学原理概述及音乐应用中声音记录系统的演变见Rumsey and McCormick (2009)和Rossing (2007)。

#h2[1.2 录音机的进展]
录音技术最重大的进步是从模拟设备向数字设备的转变。伴随这一转变的是录音机尺寸和重量的减小、电池寿命的延长、可充电电池、更稳定和更大容量的存储介质、更宽的频率范围以及计算机接口的可及性。这些进步共同为生物声学家提供了一个适应性强的系统，可记录多种物种，具有更好的野外便携性，以及总体上更经济的高质量设备。

为了理解模拟录音机和数字录音机之间的基本差异，有必要对这些术语进行清晰的解释。人类以模拟方式感知世界；这意味着一切事物都是被看作和听作连续的信息流。相比之下，数字信息通过在离散间隔上采样并将样本值描述为用二进制编码表示的有限数来估计模拟数据（Pohlmann 1995）。例如，黑胶唱片播放器（留声机）是模拟的，而CD播放器是数字的。留声机将黑胶唱片上的纹槽调制转换为连续的电信号，而CD播放器读取凹坑结构，将其解释为一系列1和0（比特），这是二进制编码的典型特征。同样，盒式录像机（VCR）是模拟的，而数字视频光盘（DVD）播放器是数字的。VCR从磁带上读取音频和视频数据作为磁信息的连续变化，而DVD播放器从光盘上读取1和0，类似于CD。

数字设备能够以依赖于采样率和位深度（即每个样本的位数）的精度水平来近似模拟音频或视频信号。香农-奈奎斯特采样定理证明，对于给定的频率范围，至少为最高频率两倍的采样率可以捕获该频段内的所有信息，从而实现模拟波形的完美重建。

通过适当的采样，模拟信号可以在数字域中以使其与原始信号无法区分的水平进行转换。数字数据的一个显著优势是它比模拟录音更容易存储和处理。对于模拟录音机，每次复制都会产生轻微的劣化，这种劣化在多次连续复制中累积。模拟磁带也容易随时间劣化。数字复制是完美的复制，除非添加特定的数据代码来标识它们，否则与原始文件无法区分。更重要的是，数字录音可以直接传输到计算机进行处理，或通过互联网传输以在不同实验室之间共享。如果研究人员想要从旧模拟磁带传输音频或视频文件以便计算机能够识别和处理，他们必须使用基于模数转换器（AD转换器）的声音接口来将模拟信号数字化并转换为数字序列。1 要从计算机播放声音，需要带有数模转换器（DA转换器）的声音接口。接下来，我们概述模拟和数字录音设备演变的简要历史。关于数字录音技术的更多细节，参见Pohlmann 1995。

#h2[1.2.1 模拟录音机]
最早据称的声音录音由Édouard-Léon Scott de Martinville于1860年完成。该录音仅持续几秒钟，是使用声波记录仪（phonautograph）制作的。声波记录仪有一个振动 stylus，在覆盖烟灰的纸上移动以绘制声音波形。2 它发明于1857年，虽然可以记录声音，但从未发展到能够再现所记录声音的程度。

在1870年代，Thomas Edison发明了蜡筒录音机（图1.1和1.2），它有一个振动膜片，通过机械方式连接到刻划凹槽的针。最初记录在铝箔上，然后记录在覆盖圆柱体的蜡层上，圆柱体在螺旋轴上缓慢旋转和平移。该设备将声音振动编码为凹槽的调制，然后通过相同的针-膜系统实现所记录振动的回放。

据Ranft（2001）记载，已知最早的动物声音录音（一只笼养的印度鸟——鹊鸲）于1889年在德国用Edison蜡筒制作。最早的动物声音科学研究之一发生在1892年，当时Richard Lynch Garner在美国一家动物园用蜡筒录制了灵长类动物的声音（Garner 1892）。Garner还

#imgfig("1.1", [Thomas Alva Edison及其留声机。图片来源：https://commons.wikimedia.org/wiki/File: Edison\_and\_phonograph\_edit2.jpg，由Levin C. Handy拍摄], "assets/figs/fig_1_1.png")
实验了录音的回放以观察灵长类动物的反应。

第一张平板唱片发明于1870年代末，它比之前的技术具有优势，因为唱片可以轻松复制。然后于1887年，Emile Berliner获得了一种留声机变体的专利，名为gramophone，它使用平板唱片而非旋转圆柱体（图1.3）。声音以调制凹槽的形式记录在唱片上，使用的系统类似于Edison为蜡筒开发的系统。第一张已出版的鸟类声音录音于1910年在德国发行，第一次鸣禽的无线电广播于1927年在英国进行（Ranft 2001）。

丹麦工程师Lademar Poulsen于1898年发明了电报电话机或钢丝录音机（Poulsen 1900）。钢丝录音机是第一批磁性录音设备，它们使用细金属丝，该金属丝穿过电磁录音头。金属丝上的每个点根据录音头中信号的强度和极性被磁化。钢丝录音机经常出现金属丝扭结的问题，

#imgfig("1.2", [Edison蜡筒播放机（左）和蜡筒录音（右）的照片。图片来源：（左）https://commons.wikimedia.org/wiki/File: EdisonPhonograph.jpg，由Norman Bruderhofer拍摄，www. cylinder.de，CC BY-SA 3.0 http://creativecommons.org/], "assets/figs/fig_1_2.png")
但编辑相对容易，因为可以简单地剪掉金属丝的某些段。

在1900年代初，RCA Victor开发了Victrola，它播放普通公众 readily 可获得的唱片或专辑。声音以调制凹槽的形式记录在唱片上，该唱片用于制作母版金属板，其中凹槽表现为脊线。然后使用母版和Bakelite（或合成塑料）材料模制复制品来生产专辑以供分发。1920年，AT&T发明了Vitaphone，它将声音记录和再现为照相胶片上的光学声轨；胶片印痕由被声音调制的细光束制成。

Cornell大学鸟类学实验室的创始人Arthur Allen和Peter Kellogg于1929年在美国纽约州Ithaca的一个城市公园进行了首次野生鸟类录音。Albert R. Brand（Allen的研究生）和M. Peter Keane建造了第一套用于野外录音的设备。他们一起在头两年内录制了40多种鸟类。利用物理系可用的第一次世界大战抛物线模具，Keane和True McLean（Cornell电气工程教授）建造了一个抛物面反射器以改善licenses/by-sa/3.0/，经由 Wikimedia Commons；（右）https://commons.wikimedia.org/wiki/File:Bettini\_1890s\_ brown\_wax\_cylinder.jpg，作者 Jalal Gerald Aro，CC BY-SA 2.0 https://creativecommons.org/licenses/by-sa/2.0，经由 Wikimedia Commons野外鸟类鸣声的录音3（Ranft 2001）。那些年，Fox Case Corporation的Theodore Case联系Arthur Allen录制鸣唱野生鸟类并演示声音同步胶片技术。在Allen的指导下，Fox Case Corporation的一个摄制组在北美拍摄并录制了野生鸟类的鸣声（Little 2003）。今天，其中两段录音可以在Macaulay Library网站上听到。4 在与Fox Case摄制组成功合作之后，Allen和他的同事Peter Paul Kellogg录制了野生动物声音用于研究和教育目的。自然声音图书馆（现称为Macaulay Library）于1930年在Cornell鸟类学实验室开始。1932年，Allen和Kellogg使用视觉和音频录音向美国鸟类学联合会演示披肩榛鸡（Bonasa umbellus）产生鼓声（Little 2003）。1935年，Cornell的生物学家

#imgfig("1.3", [Emile Berliner与圆盘唱片留声机——1910年至1929年间。图片来源：https://commons. wikimedia.org/wiki/File:Emile\_Berliner\_with\_disc\_], "assets/figs/fig_1_3.png")
进行了一次探险，录制正在消失的鸟类物种的声音，包括象牙嘴啄木鸟（Campephilus principalis），为此他们使用骡拉货车将录音设备运送到野外（图1.4）。5即使在空间有限和条件恶劣的情况下，Alton Lindsay于1934年携带一台留声机录音机参加了南极洲Little America探险队，并录制了威德尔海豹（Leptonychotes weddellii）的空气传播声音，这些录音今天可在Smithsonian Institution获取。

在1930年代末，一家德国公司发明了Magnetaphone，它基于相同的

原理与磁线录音机相同，但不用金属线，而是用浸渍了细氧化铁颗粒的长而薄的纸带，将其拉过电磁头。二战后，美国公司Ampex完善了德国技术，用薄塑料薄膜取代了纸。近50年来，盘式磁带是录音/放音设备上使用的标准介质（图1.5）。盘式录音机（或开盘式录音机）使用可变带速来记录不同频率范围，较快的录音速度可提供较高频率的录音。另一家与Ampex同时代的美国公司——美国放大器公司（Amplifier Corporation of America）是最早开发真正便携式盘式录音机的公司之一，其产品Magnemite 610于1951年推出，并被

#imgfig("1.4", [鸟类学家Peter Paul Kellogg于1935年的照片，他身处一辆骡拉马车中，车上载有用于在Singer捕获象牙嘴啄木鸟声音的放大器（中间）和光学胶片记录器（右侧）], "assets/figs/fig_1_4.png")
#imgfig("1.5", [AEG制造的开盘式录音机（1939年）。图片来源：https://commons.wikimedia.org/wiki/File:AEG\_ Magnetophon\_K4\_1939.jpg，由Friedrich Engel拍摄，CC], "assets/figs/fig_1_5.png")
#imgfig("1.6", [20世纪50年代初野外录音系统的照片。Peter Paul Kellogg与Amplifier Corporation of America Magnemite 610开盘磁带录音机以及安装于抛物面反射器中的Western Electric 633麦克风。由Cornell Laboratory of Ornithology提供], "assets/figs/fig_1_6.png")
生物声学领域的许多先驱所使用。图1.6展示了Peter Paul Kellogg使用20世纪50年代的Magnemite 610录音机，配有安装在抛物面反射器中的Western Electric 633麦克风。

最初，磁带录音是单声道录音，磁带上只有一条音轨。立体声录音技术（提供两个录音/放音通道）于20世纪60年代发展起来。起初，这些录音机体积庞大，不便野外携带。后来，为满足广播、音乐和电影行业快速发展的户外录音需求，便携式开盘录音机应运而生。立体声录音机可以将两个同步信号记录在一条磁带的平行磁轨上。在生物声学应用中，通常一条磁轨由录音者用于注释，第二条磁轨用于记录动物声音。

在20世纪70年代和80年代，生物声学家最常用的盘式录音机是Nagra III和IV系列以及Uher 4000系列。它们提供多种录音和放音速度（视型号而定，为3.75、7.5、15或30英寸/秒），相对轻便、坚固且由电池供电，这意味着它们更适合野外研究。最终，录音机拥有了更多通道（某些音乐录音棚中多达24个），使科学家能够同时从多个声学传感器记录和回放信号。

还开发了可记录宽频率范围的录音机。Griffin（1944）、Sales和Pye（1974）以及Au（1993）的研究提供了证据，表明动物（蝙蝠和海豚）能产生宽范围的超声信号。蝙蝠和海豚超声回声定位信号的最早录音是在昂贵的专用磁带录音机上以非常快的带速（60和120英寸/秒）录制的。其中，RACAL Store4DS录音机在20世纪80年代和90年代被使用，它提供高达60英寸/秒的带速，可记录高达300 kHz的频率。它由电池供电，便携性尚可。然而，这些磁带的有限数据存储容量意味着录音只能持续几分钟。

1964年，Philips推出了紧凑型盒式磁带，它由一个小塑料盒组成，内含两个小卷盘，上面缠绕着1/8英寸宽的

#imgfig("1.7", [左：半专业立体声盒式录音机Marantz CP430的照片，自然录音师使用至20世纪最后十年。右：单声道盒式录音机（Philips K7，1968年）的照片，内含麦克风和盒式磁带。图片来源：https://commons.wikimedia.org/wiki/File:Philips\_EL3302.jpg，由德语维基百科的 mib18 拍摄，CC BY-SA 3.0（http://creativecommons.org/licenses/by-sa/3.0/），经由维基共享资源。], "assets/figs/fig_1_7.png")
磁带，运行速度为4.75 cm/s（1.875英寸/秒）。20世纪70年代，能够轻松录制和回放声音的模拟盒式录音机以实惠的价格面世，但主要用于音乐和人声，因此频率局限于人类听觉范围。这些录音机（图1.7）比盘式设备小得多，也便宜得多。盒式磁带每面可录制长达一小时（典型总录音时长为60、90或120分钟），但磁带非常薄且脆弱，容易产生透印效应（已录信号磁转移到相邻磁带层）。1976年，Sony推出了更大的盒式磁带Elcaset，使用1/4英寸磁带，运行速度为9.5 cm/s，但收效甚微。然而，如今几乎不可能找到新的盘式或盒式磁带，因为这些介质的制造商极少。

磁带录音的优点之一是可以以低于或高于原始录音速度的速度回放磁带。这样，就可以将所记录的超声信号的频率降低到人类听觉范围，使其可听（且持续时间更长）；反之，次声录音则以较高速度回放，使其可听（且持续时间更短）。

如今，同样的技巧用数字系统即可轻松实现。回放是生物声学中常用的实验方法，即将先前录制的声音播放给目标动物。许多回放研究使用包含动物声音的磁带录音作为刺激。

研究人员可以轻松地倒放声音（通过反转拼接磁带的读取方向），或插入一段包含另一物种、个体或噪声声音的磁带作为对照刺激。磁带也用于录制实时视频图像。第一台实用录像机（VTR）由Ampex公司于1956年制造。最早的录像机是用于电视演播室的盘式录音机，使电视录制更便宜、更容易。

20世纪70年代推出的VHS磁带录像机是第一种在同一磁带上同时记录音频和视频信号的紧凑型模拟设备。商用摄像机很快进入家庭使用。盒式录音机和VHS摄像机/录像机的电池供电使这些设备在动物行为和声音的野外研究中广受欢迎。

许多磁模拟录音存在问题，因为当磁带未储存在适当气候控制的条件下时，介质会退化。不幸的是，一些较早的模拟录音已经丢失，或者在某些情况下，没有可用的播放器来提取所录制的声音。在过去的几十年里，各大声音图书馆付出了巨大努力来保存旧录音（蜡筒、唱片、磁带和盒式磁带），并将其转移到更安全的数字存储中（Ranft 1997, 2001, 2004）。这通常并非易事，因为磁带录音使用了种类繁多的磁带类型、速度和磁轨格式布局。不幸的是，许多珍贵的磁带录音尚未转换为数字格式并归档。如果没有长期保存策略和支持，这些介质可能永远丢失。

#h2[1.2.2 数字录音机]
1983年音乐行业推出CD，将数字音频带入消费市场，开启了新的音频录音时代（Pohlmann 1995）。以数字格式存储声音的能力极大地改善了声学数据采集。它使录音的轻松完美复制成为可能，实现了精确的数字编辑，并提供了更永久的数据存储手段，可由计算机直接访问以进行处理和分析。

1987年，旋转数字音频磁带（R-DAT或DAT）录音机是最早广泛使用的数字录音机（图1.8）。然而，这些设备仍然记录在薄磁带上封装在一个小型磁带盒中，使用旋转螺旋扫描磁头，从而实现了更快的磁头-磁带速度和更高的数据密度。许多R-DAT录音机允许以32.0、44.1或48.0 kHz的不同采样率和16位分辨率进行录音（CD标准为44.1 kHz、16位）（Pohlmann 1995）。R-DAT格式由于成本高昂在消费市场鲜有成功，但被专业录音师广泛用作昂贵且笨重的开盘式录音机的替代品。

一些专用R-DAT型号允许在单通道上录制高达100 kHz的频率（即通过使用204.8 kHz采样频率和加倍的磁带速度）。R-DAT提供的录音质量可与开盘式录音机相媲美，然而螺旋扫描磁头在潮湿条件下容易出现问题，而且R-DAT磁带盒中使用的薄磁带容易损坏。R-DAT的替代方案是飞利浦于1992年推出的数字紧凑磁带（DCC）。DCC与已有的模拟磁带兼容，但未能获得商业成功。

采用光盘（CD-R和DVD-R）的数字录音机从未在野外应用中普及，因为录音时设备必须保持静止。同时，磁盘（硬盘）迅速成为最先进的数据存储介质。相比之下，索尼于1992年开发和销售的微型光盘MiniDisc（MD）在自然录音师中获得了更大的成功，因为MD便携式录音机比DAT录音机更小、更轻且便宜得多。MD提供对录音的随机访问（DAT和模拟磁带录音机仅允许顺序访问），这使得查找和收听录音的特定片段更加容易。这些设备使用与CD相同的采样模式（44.1 kHz、16位）。MD的主要缺点是基于自适应变换声学编码（ATRAC）的有损信号压缩，类似于运动图像专家组开发的MP3编解码器（Budney and Grotke 1997）。该压缩将74分钟的声学数据装入标称容量为140兆字节（MB）的小型数字光盘中，压缩率为5:1。有损数据压缩方案会显著影响动物声音声学结构某些测量的精度（Araya-Salas et al. 2017）。

随着硬盘录音机以及随后固态存储录音机的发展，2000年代初出现了具有无与伦比容量的新一代高质量设备（图1.9和1.10）。固态存储录音机不需要机械运动部件来存储和检索数字信息，而是使用存储卡，如数码摄影市场中同样使用的Compact Flash（CF）或Secure Digital（SD和microSD）卡。

随后面向消费市场的袖珍数字录音机的发展使科学家和爱好者能够以高质量录制数小时的声音。便携性和存储空间增加，而成本降低。如今，磁带录音机已完全被带有外接麦克风（图1.9a）或内置麦克风（图1.9c）的固态数字录音机所取代。基于手持便携式计算机或掌上电脑开发便携式数字录音机的尝试从未广泛流行，因为袖珍录音机发展迅速。专业和半专业录音机（图1.9a）为专业电容麦克风提供48 V幻象供电（P48），具有低噪声麦克风前置放大器、多种供电选项，最多可具有8个通道。大多数袖珍录音机缺少专业麦克风所需的幻象供电，但可以低电压为外接麦克风供电（插入式供电，即PIP；见第1.3.1节）。

大多数数字录音机可以以不同的采样频率（如44.1、48、96和192 kHz）进行采样，分辨率为16位或24位，从而产生非常高的声音质量。一些型号可以采样高达192 kHz，但其中一些型号的输入电子器件将带宽限制在60 kHz以下，远超人类听觉极限，但不足以录制动物超声。在音乐行业中，已开发出其他标准以实现更高的声学质量（Melchior 2019），最高可达384 kHz采样率和32位深度，但这些尚未在低成本消费级录音机中提供。

#h2[1.2.3 录制到计算机]
在1990年代，首批用于个人计算机的声音采集板问世，彻底改变了科学家收集和分析声学数据的方式。一旦声音以数字格式录制，录音就可以轻松且无退化地传输到计算机，并使用不同的算法进行存储、编辑、复制、分发、播放、处理和分析。可在笔记本电脑上使用的软件（无论是免费软件还是商业软件）为科学家提供了“装在包里的生物声学实验室”。消费和专业市场提供大量的声音接口，可通过USB或其他标准连接到PC，能够提供非常高的音频质量和多个输入/输出通道。这种配置的较小版本，或成本仅几十美元的紧凑型单板计算机，正被用于自主固定式和移动式录音系统，允许在偏远地区一次收集数据并实时处理数据长达数月（如Klinck et al. 2012）。

#imgfig("1.9", [(a) 专业便携式高质量录音机（Sound Devices, SD722）的照片，具备硬盘和固态存储录音能力，连接两个低噪声麦克风（Rode NT1A）用于声景录音。(b) SONY TC-510开盘式录音机（1982年）和配有microSD存储卡的SONY PCM-M10数字录音机的照片], "assets/figs/fig_1_9.png")
#h2[1.2.4 自主可编程录音机]
研究人员很快意识到他们在录音时的存在可能会影响动物的行为，因此需要一个可以在没有人类观察者的情况下使用的远程系统。人们也越来越有兴趣在长时间内收集声环境样本。为了满足这些新的卡。（c）五台广泛使用的数字录音机排成一列进行对比测试的照片。从左至右：Sony PCM-M10、Sony PCM-D50、Olympus LS-3、Roland R05和Zoom H1。它们具有内置麦克风，但也可以连接到外接插入式供电（PIP）麦克风或水听器。由M Pesente提供（2016）

需求，现成的录音机被改装并连接到定时器，从而能够按预定时间表录音。便携式计算机的使用也允许在野外进行定时录音（图1.10）。然而，主要限制是需要外接电池，只能维持几天的运行。此外，长期录音需要将设备保护在防水箱中并配备额外电池。国防和科研实验室都有

#imgfig("1.10", [左：由一对麦克风、带USB接口的AD转换器（Edirol UA25）、低功耗笔记本电脑和备用电池组成的便携式数字录音与分析系统的照片（2004年）。右：Wildlife Acoustics自主陆生记录器（型号SM3，2014年）配外部电池部署于意大利自然保护区的照片], "assets/figs/fig_1_10.png")
关于其自主录音设备演变的有趣故事（如McCauley et al. 2017）。

第一款商用可编程自主录音机 SongMeter 1（SM1）由 Wildlife Acoustics 于 2007 年末售出，开启了一个快速发展的市场。此后，各公司和研究团队不断推出新产品，性能和自主性日益提高。这些设备可编程为在既定间隔录音（例如每天在黎明和黄昏时段录音），或按更规律的采样计划录音（例如每 10 分钟录 1 分钟，或每半小时录 10 分钟），以对声景中变化的时间模式进行采样。通过这种方式，可以在不受录音者干扰的情况下，昼夜长时间记录目标动物的声学行为。这些录音机需要坚固可靠，以便部署在恶劣环境中。录音机能够采集数据的时间长短取决于可用电池电量和存储器的组合。根据这些因素，陆地录音机可运行数周至数月。自主录音机网格可用于监测大范围区域（例如整个国家；Obrist et al. 2010）的生物多样性，甚至可覆盖超声频段。图 1.10b 展示了 Wildlife Acoustics 制造的一种自主录音系统。目前有几种不同类型的自主录音机可供使用。然而，随着对偏远地区连续长期声学监测的兴趣不断增加（Pavan et al. 2015; Righini and Pavan 2019），新设备将继续出现在市场和开源领域中。在某些情况下，音频录音机可与拍照和摄像陷阱耦合，以便在动物距离足够近时获取其图像。

近期的开源自主录音机围绕 Raspberry Pi 及类似的小型单板计算机搭建。然而，这些设备往往电源优化效率不高，需要大容量电池才能长时间供电。Solo 声学监测平台6 （由 Raspberry Pi 加外接麦克风组成）需要一块 12-V 汽车电池才能录音 40 天。自主录音机需要低功耗，以便在电池供应可控的情况下实现长时间录音。AudioMoth7 是一款开源设备，也可购买组装好的成品，它采用低功耗微控制器，并配有板载微机电系统（MEMS）

#imgfig("1.11", [JASON Qualilife还配备四个不同波长的高动态照度计以及直接USB HDD或micro SD存储], "assets/figs/fig_1_11.png")
麦克风（Hill et al. 2018）。MEMS 非常小且便宜，使得自主录音设备能够以极低成本生产。自主录音机还可围绕无线接口构建，以实时、近实时或按计划间隔发送原始或处理后数据。然而，数据传输需要电力，并需要建立或使用合适的无线网络（Sethi et al. 2018）。

配有外接电池的智能手机是用于探索动物声音和声景的另一种选择。自动化远程生物多样性监测网络（RFCx ARBIMON）可以从基于手机的远程录音器接收声学数据，如果有网络覆盖，该录音器可直接将数据发送到可在线访问的中央服务器。8 该系统与人工智能识别算法相结合，可以识别声音类别并生成警报，以防止盗猎和森林砍伐。关于自主录音器的更多信息见第2章。

#h2[1.2.5 多通道录音器]
采集多通道声学数据可以实现声源的声学定位。多通道录音有助于减轻劳埃德镜效应，即近地面的低频声音由于直达声与表面反射声的干涉而可能无法被正确记录的现象。对采集多通道声学数据日益增长的兴趣，加之

环境信息，推动了新型多通道、多参数仪器的发展。主要为民用专业音乐录音开发的多通道便携式录音器和计算机接口可用于生物声学应用，然而，针对特定研究系统，人们也在开发具有极高采样率的专用录音器。

最近开发的JASON Qualilife9可记录多达5个数据通道，每通道最高采样频率可达800 kHz，全部具有16位分辨率、防止混叠的陡峭滤波器以及可调模拟增益，适用于大范围用途（图1.11）。

尽管已针对低功耗（12 V，100 mA）进行设计，但为进一步降低功耗并实现长期延长录音，可使用扩展板（Qualilife Wake-Up Detector；Fourniol et al. 2018; Glotin et al. 2018），在接收到指定频率的信号时触发录音器。这可以降低功耗和数据存储量，同时也减少了不必要的后处理工作。此外，它还包括一个高动态照度计（可从太阳天顶工作到月食），与声学录音器同步。

#h2[1.3 麦克风的进展]
19世纪中后期，Johann Philipp Reis 和 Elisha 曾有过若干早期尝试

#imgfig("1.12", [左：碳精按钮麦克风图纸（1916年）。图片来源：https://commons.wikimedia.org/ wiki/File:Carbon\_button\_microphone\_1916.png；作者不详，公有领域，通过Wikimedia Commons获取。右：Sennheiser MKH416指向性], "assets/figs/fig_1_12.png")
Gray曾多次尝试开发麦克风的前身。Reis开发了声音发射器，其中包含一条金属条，该金属条搁置在膜片上，当膜片振动时，金属条上的金属点与电路之间产生间歇性接触。Elisha Gray开发了液体发射器，由一个与可移动导电杆相连的膜片组成，导电杆浸入酸性溶液中。1876年，Alexander Graham Bell发明了磁发射器，Edison和Berliner开发了松散填充碳粒麦克风（图1.12）。David Edward Hughes于1878年为其基于碳粒的麦克风系统创造了“麦克风”一词，按今天的标准来看其性能较差（由于高自噪声和失真）。然而，这是向前迈出的重要一步，为远距离语音通信或电话技术提供了使能技术（更多细节见Robjohns 2010）10 1886年，Thomas Alva Edison改进了碳粒麦克风并开发了碳精盒发射器。该发射器由一个填充有颗粒的腔室组成

用于生物声学研究的麦克风；https://commons.wikimedia.org/wiki/File:Sennheiser\_MKH416.jpg，作者Galak76，CC BY-SA 3.0 http://creativecommons.org/licenses/by-sa/3.0/，来自Wikimedia Commons碳化无烟煤颗粒，这些颗粒被限制在两个电极之间。一个电极与铁膜片相连。Edison的发射器耐用、高效、结构简单且制造成本低。他的发射器成为世界各地数百万电话发射器的基础。

#h2[1.3.1 生物声学研究中使用的麦克风]
20世纪初，大多数麦克风都是碳粒传感器。这些早期麦克风噪声大，灵敏度和频率响应有限。这意味着这些早期麦克风仅适合记录人声。在早期阶段，基于膜片和浸入磁场中的线圈的动圈麦克风难以制造，因为它们需要小而强的磁体。

1917年，Edward Wente发明了电容麦克风，取得了重大进步，该麦克风至今仍广泛用于各种应用中。20世纪20年代，随着广播无线电的大幅增长，对更高质量麦克风的需求很高。

#imgfig("1.13", [PRIMO EM172麦克风音头（左）的照片，许多自然录音师将其用于自制麦克风（中和右）。由M Pesente提供], "assets/figs/fig_1_13.png")
压电麦克风是基于压电晶体制成的，压电晶体对压力变化敏感，在压缩/去压缩时产生电压；反之，如果受到电信号激励，它们会振动并产生声波。最初，它们使用石英或罗谢尔盐晶体，但音质较差。随着强磁体的发展，动圈麦克风因其简单性和可靠性而被使用了数十年。然而，对于生物声学研究，它们不够灵敏，且频率响应通常不超过人类听觉范围。如今，每年制造的麦克风中近90%是驻极体电容麦克风（Rossing 2007），因为与动圈麦克风相比它们具有许多优势，包括更高的灵敏度、更高的保真度和更宽的频率响应。压电换能器现在主要用于水听器，其采用专用陶瓷以提供高音质。Robjohns（2010）提供了麦克风演变的历史，并概述了广播无线电、电话、电视和音乐产业的进步，以及对指向性和超声录音的需求，如何推动了多种新型麦克风（如电容式、动圈式、铝带式和碳粒式麦克风）的设计。

与动圈麦克风相比，广泛使用的电容麦克风相当灵敏，并具有扩展的频率响应，但它们需要外部供电。专业电容麦克风通常通过信号电缆由录音设备、前置放大器或电源单元提供48 V（幻象电源，P48）供电。消费级麦克风通常使用驻极体电容音头，需要录音器通过麦克风插头提供3–5 Vdc供电（插入式电源，PIP）。非常适合生物声学研究的麦克风可以用仅几美元的驻极体电容音头制成（图1.13）。关于麦克风特性和操作的详细讨论，见第2章关于选择麦克风的一节。

许多动物，包括昆虫、蛙类、蝙蝠以及其他陆生和海洋哺乳动物，都会发出超声（Sales and Pye 1974）。超声信号的研究需要能够响应极高频率信号的宽带麦克风。相比之下，一些动物（如大象）产生极低频的声音，需要能够检测20 Hz或以下信号的次声麦克风（Payne et al. 1986）。以前，超声和次声录音需要非常昂贵且复杂的换能器、录音器和分析仪。随着随着笔记本电脑和智能手机中宽带AD转换器的出现，现在可以以合理的成本记录超声和次声动物声音。超声麦克风可以使用小型驻极体电容胶囊或MEMS，后者主要用于智能手机中。MEMS体积小、成本低，具有扩展的频率响应（包括超声频率范围），可包含AD转换器，并能直接集成到数字系统中。一些麦克风还集成了高速AD转换器和USB接口，可直接连接到计算机、智能手机或平板电脑进行录制和实时显示。Dodotronic Ultramic系列提供一系列USB超声麦克风，采样频率从192 kHz到384 kHz不等（Buzzetti et al. 2020）；最先进的型号还包括在内部microSD存储卡上录制的能力。11当研究人员想要分离来自不同方向的声音，或针对某个个体动物进行录音时，可以使用指向性麦克风、抛物面反射器或麦克风阵列。最早有文献记载的尝试之一是在1932年，Peter Paul Kellogg和Arthur Allen使用安装在抛物面反射器焦点处的麦克风来录制鸟类声音（Wahlstrom 1985; Ranft 2001）。抛物面反射器已被广泛用于录制动物声音、采集远距离语音，以及在第一次和第二次世界大战期间探测来袭车辆和飞机的噪声（即在雷达发明之前；关于抛物面反射器的用途和特点的讨论见第2章）。作为抛物面反射器的替代方案，超指向性麦克风即所谓枪式麦克风被开发出来。枪式麦克风的设计基于干涉管原理来衰减离轴声音；这些麦克风被开发为具有狭窄的前向接收角度。枪式麦克风最初是为录音室环境设计的（而非录制远距离

声音），以尽量减少离轴声音（例如来自公众的噪声和房间反射）。

单麦克风（即单声道）录音不能提供任何空间信息。这些录音使用单个麦克风进行，该麦克风可以是全向麦克风以捕获周围所有声音，也可以是指向性麦克风以捕获来自特定声源或方向的声音。然而，麦克风可以配对以立体声方式录制声音，从而提供空间声像，使听者能够识别声源的感知空间位置。目前已开发出许多不同类型的麦克风配置，主要用于录制音乐，但也用于录制声景。

进一步发展主要是为电影院和视频游戏构思的环绕声系统，它基于多麦克风（即麦克风阵列）录音和放置在听者周围的扬声器，以创造更具沉浸感的声学体验（Streicher and Everest 1998; Rayburn 2011）。利用3D音频，可以用麦克风阵列录制整个声学空间。由此可以提取声音信息来构建立体声、双耳或环绕声节目。如今3D音频主要用于3D虚拟现实，包括视频游戏、电影院或科学用途，允许用户置身于3D音频和视频环境中（使用特殊面罩和耳机，或在特殊VR房间中），并在其中移动以朝任意方向观看和聆听。目前使用最广泛的3D音频系统是Ambisonics（图1.14），它基于4（一阶）、8（二阶）、16（三阶）或更多通道（Zotter and Frank 2019）。

麦克风阵列在生物声学中的具体应用包括定位声源，无论是静止的还是移动的，如飞行中的蝙蝠（Blumstein et al. 2011）。使用特定算法，可以从麦克风阵列中提取信号，并通过将声音地图叠加在摄像机拍摄的图像上来识别声源的方向和强度。这类应用称为声学相机，主要被汽车工业用于定位车辆中的噪声源。

#imgfig("1.14", [配备4个麦克风的Ambisonic录音机（一阶）Zoom H3VR], "assets/figs/fig_1_14.png")
声学相机有助于可视化室内和室外噪声的模式（例如驶过的汽车、火车、飞机或风力涡轮机周围的噪声）。声学相机有潜力帮助定位生物声源；然而，它们价格昂贵，在生物声学研究中很少使用；Stoeger et al. (2012) 给出了一个识别大象声源的例子。

#h2[1.3.2 测量麦克风]
测量麦克风是一类特殊的麦克风，设计用于对从次声到超声的声音进行精确的幅度测量。虽然测量麦克风可用于录音，但它们通常用于表征信号或位置的声学特性。通常，测量麦克风是针对特定频率范围优化的电容麦克风，用于在连接到声级计（或声级仪）时表征声场或声级；关于测量麦克风特点和操作的讨论见第2章。这种麦克风技术随时间变化不大；然而，与麦克风连接测量设备在几十年内已从笨重昂贵的模拟设备发展为小型、强大且灵活的数字设备，后者还能提供频谱分析。

#h2[1.3.3 加速度计]
加速度计测量物体的加速度（即速度的变化率）。单轴和多轴加速度计可以检测加速度的大小和方向，作为矢量量。因此它们可以测量动物的运动（例如安装在项圈中）或感测身体部位的振动。微型加速度计用于检测昆虫和其他动物为交流而产生的振动。最近定义的生物振动学使用加速度计和激光测振仪来研究昆虫和其他动物类群的振动交流（Hill et al. 2019），通过检测它们的运动或通过基质传递的振动。MEMS加速度计现在非常微小，广泛用于电子设备中，如智能手机和游戏控制器，以感测它们在空间中的运动。

#h2[1.3.4 激光和光学麦克风]
激光麦克风，也称为激光干涉仪、激光加速度计或测振仪，设计用于在无需与声源接触的情况下检测表面上的振动。这些麦克风可以在很大距离范围内检测振动，从几厘米到数十

#imgfig("1.15", [左：来自Donald Griffin实验室的早期超声蝙蝠探测器的照片。由Cornell Laboratory of Ornithology提供。右：超声USB麦克风的照片], "assets/figs/fig_1_15.png")
以及数百米的距离。例如，激光麦克风可以测量玻璃窗的振动，以捕获室内产生的声音。这些设备最初是为间谍目的而开发的，现在主要用于工业领域记录机械的振动。在生物声学研究中，特别是生物振动学研究中（Hill et al. 2019），该技术用于记录动物身体部位的振动（例如，昆虫发声时翅膀或腹部的振动）或基质的振动（例如，植物茎、树干、蜘蛛网和洞穴壁），这些振动可以表明动物的存在。目前的仪器轻便且易于使用；然而，它们要求被记录的目标不动且位于稳定的平台上。这些设备不应与光学麦克风和水听器混淆，后者正在开发中，具有完全光学的链路，其中换能器直接产生光学信号，通过光纤电缆以模拟或数字方式从换能器发送到记录器。

#h2[1.3.5 蝙蝠探测器]
在十八世纪，意大利科学家Lazzaro Spallanzani认识到蝙蝠能够在黑暗中导航和捕获猎物。虽然Spallanzani假设这与它们的听觉有关，但直到20世纪40年代初超声波记录器和麦克风的发展（图1.15），科学家才能够研究蝙蝠用于回声定位的超声波声音（Griffin 1944）。Donald Griffin当时正在使用连接到示波器的压电换能器，他观察到了蝙蝠在他敞开的实验室窗外飞行时产生的高频信号。这一发现开辟了一个全新的蝙蝠回声定位研究领域。

早期的蝙蝠探测器基于外差原理和分频计数器（Obrist et al. 2010），在接收超声波叫声时会产生可听但高度失真的声音。外差探测器只能将高达几千赫兹的窄频率范围下移至可听范围。用户随后将探测器调谐到感兴趣的频率，仅在调谐频率附近收听和记录信号。该频率范围之外的信息被丢弃。

分频（或倒计数）探测器覆盖较宽的频率范围。它们基于过零检测。它们计算信号波形穿过零压力的次数，并每 n 个输入波产生一个合成波。输出信号频率是原始频率的分数（即 1/n），先进的系统保留原始信号的幅度包络。分频方法比外差法好得多；然而，两者产生的信号都有失真，通常不适用于科学研究。第一批数字模型称为时间扩展探测器，以高采样率数字记录输入的蝙蝠叫声，并以降低的采样率回放，使人类观察者能够听到叫声并将其记录在传统录音机上（Obrist et al. 2010）。这种方法保留了所有声学特征，因此录音可用于科学分析。

数字蝙蝠探测器包括内置超声波麦克风、板上信号采样和处理、数字数据存储内存、显示声谱图及相关设置的图形显示屏，以及用于通过减慢或频移来监听输入超声波的扬声器。当前型号完全数字化，连续记录和存储数据，并可使用快速傅里叶变换（FFT）算法通过频谱偏移（或频谱压缩）将超声波实时转换为可听声音（见第4章信号处理）。一些蝙蝠探测器可用作自主记录器，能够选择性地记录回声定位蝙蝠的超声波，连续多夜，具有可编程的定时器在日落时启动、日出时停止。一些还具有识别物种的分析软件，当然误差范围因物种而异（见第2章蝙蝠探测器部分）。鉴于当前平板电脑和智能手机的计算和存储能力，带有集成 AD 接口的专用超声波麦克风也可用于记录蝙蝠叫声并在设备屏幕上显示其特征（图 1.15）。

#h2[1.4 水听器的进展]
1826年，Jean-Daniel Colladon 和 Charles-Francois Sturm 在瑞士日内瓦湖进行了一项实验，以测定水中的声速（Colladon 1893）。他们在湖的两侧使用两艘小船，相距约14 km。一艘船上有一个水下钟，在点燃火药的同时敲击钟，产生成对的水下声音和水上火药闪光。第二艘船的操作员使用水下听音喇叭探测钟声（图 1.16）。看到火药闪光与听到钟声之间的时间差使科学家能够计算水中的声速。他们的测量相当准确，表明水中的声速约为空气中声速的五倍。

在水听器出现之前，人们认为海洋、河流和溪流是安静的环境。水听器的大部分发展是由第一次和第二次世界大战期间的军事需求推动的，当时使用水听器和声呐发射器通过监听敌方船只（特别是潜艇）的声音（即被动声呐）或监听发射声脉冲的反射（即主动声呐）来促进探测。声呐操作员是最早能够区分声呐信号和海洋动物声音的生物声学家之一（Fish and Mowbray 1970）。如今，水听器被用于大量生物学研究应用中，以监测海洋无脊椎动物、鱼类和哺乳动物的种群动态和行为（Au and Hastings 2008; Tremblay et al. 2009）。水听器还广泛用于监测船舶交通和其他侵入性活动产生的水下噪声，例如使用气枪的地震勘探和海军声呐（Pavan et al. 2004）。

#h2[1.4.1 单水听器]
水听器是用于接收水下声音的换能器；它们通常基于压电材料。水听器通常由压电换能器构成，在压缩/减压时产生电压；反之，如果受到电信号激励，它可以振动并产生声波。压电换能器既可作为接收器也可作为发射器操作。1917年，Paul Langevin 获得了一块 10 cm × 10 cm × 1.6 cm 的天然石英晶体切片，并用它开发了一种发射器，能够发出强大到杀死附近鱼类的声波。第二次世界大战后，使用其他材料（磷酸二氢钾、磷酸二氢铵和钛酸钡）代替石英来制造水听器换能器（Rossing 2007）。

随着世界各国海军开始认识到水下监听的作用，水听器技术发展相当迅速，也被用于海洋学和生物学研究（Wenz 1962; Munk and Wunsch 1979; Urick 1983; Naramoto 2000）。早期大多数关于水生动物的生物声学研究都是使用电池供电的单水听器（图 1.17）进行的，水听器从岸边、小船或海冰悬挂在水中，并且需要研究人员在场。

传统水听器具有模拟输出（电压或电流），可选配或不配前端前置放大器。具有集成 AD 转换器并在传感器处直接对模拟信号进行数字化的水听器现已市售。一些数字水听器还集成了信号处理和存储能力（例如实时报告噪声级）。由于数字水听器功耗增加，它们主要用于有线传感器网络，如海底传感器或水下拖曳阵列。

#h2[1.4.2 声呐浮标]
世界各国海军认识到需要一种能够远程操作、可移动并能监测不同水深声音的水听器，这促成了声呐浮标的发展。声呐浮标是漂浮在水面的独立罐体，内含水听器、阻尼电缆、电池、记录/发射电子设备和发射天线。关于声呐浮标的特征和操作的详细信息见第2章。世界各国海军使用声呐浮标进行水下监听，通过从飞机或舰船部署来探测潜艇。一些实验室获得了军用声呐浮标，并将其用于接收和记录海洋动物。

#h2[1.4.3 自主水声记录器]
近年来，已开发出多种固定式自主被动声学监测（PAM）系统，用于记录海洋环境中自然发生的生物和地球物理声源以及人为声源的声学活动（图 1.19、1.20、1.21 和 1.22）。这些系统相对于依赖人类观察者的系统具有优势，因为它们是非侵入性的，能够独立于天气和光照条件从偏远地区长期收集数据（Mellinger et al. 2007; Lammers et al. 2008; Tremblay et al. 2009; Obrist et al. 2010; Sousa-Lima et al. 2013; Jacobson et al. 2016）；见第2章。

#h2[1.4.4 拖曳式水听器阵列]
拖曳式阵列包含多个封装在充油塑料套管中的水听器，由不同大小的船只拖曳前行。拖曳式水听器阵列可实现波束形成（一种将来自多个水听器的时延信号进行组合以增强特定方向增益的处理技术），从而提高信噪比并估计特定声源的方位。连续的方位估计可实现对声源的定位并确定其距离。拖曳式阵列实际上提供了一种高增益、方向性的传感器，可在实时处理或记录的后处理中向不同方向进行转向（拖曳式水听器阵列的详细内容见第2章）。第一次世界大战期间，美国海军物理学家Harvey Hayes开发了一种称为“电鳗”的拖曳式声呐阵列（第一个有文献记载的拖曳式阵列）（Naramoto 2000）。伍兹霍尔海洋研究所的Bill Watkins和William Schevill是最早使用该技术记录和研究海洋哺乳动物声音的生物声学家之一（如Watkins and Schevill 1977; Watkins et al. 1987）。早期的拖曳式阵列主要关注较低频率的信号（即外国船只噪声的典型频率），但Schevill和Watkins开发了新仪器来记录海豚发射的较高频率。他们的录音具有很高的科学价值，并以数字格式在线提供于WHOI Watkins声音库。12 1983年，Thomas等人（1986, 1987）与一家地球物理公司合作，专门为研究海洋哺乳动物声音而建造了一种改进的拖曳式阵列（图1.18），该阵列能够

#imgfig("1.18", [左：1983年接收、记录和处理拖曳阵数据所需的水上电子设备的照片。右：从金枪鱼围网渔船MV Queen甲板上部署拖曳阵的照片], "assets/figs/fig_1_18.png")
捕获低频和中频水下声音（20 Hz–15 kHz）。阵列上的深度和温度传感器测量了该区域的温跃层和声传播条件。移动船只的自噪声存在，但已尽可能滤除。记录到了许多种类的海洋哺乳动物声音，这帮助渔民找到了金枪鱼，因为它们往往与海豚群相伴。

近年来，已开发出轻量型拖曳式阵列，以满足从帆船等小型平台研究海洋哺乳动物声音的需求（Pavan and Borsani 1997）。从帆船上布放拖曳式阵列可将拖曳船只的记录自噪声降至最低。当前的拖曳式阵列能够捕获大范围地理区域内的声音，并覆盖宽频率范围（从次声到超声）。

#h2[1.4.5 海底水听器阵列]
海底安装的水听器阵列曾是海军用于监视海洋中敌方船只和潜艇的存在与移动的重要资产。20世纪50年代，在冷战高峰期，美国海军启动了一项名为声音监视系统（SOund SUrveillance System, SOSUS）的机密项目。SOSUS大孔径阵列使海军能够在数百公里的距离上探测信号。SOSUS阵列在探测和跟踪当时苏联潜艇方面非常成功。操作早期SOSUS阵列的水兵还探测到了大量来源不明的生物声音。一种未知的低频声音曾被归因于“Jezebel Monster”，但后来发现来自蓝鲸（Balaenoptera musculus）和长须鲸（Balaenoptera physalus）。冷战结束后，SOSUS系统向科学家开放（Nishimura and Conlon 1994; Stafford et al. 1998; Watkins et al. 2000），科学家们监测海洋哺乳动物声音的存在并追踪其跨洋的长距离季节性移动。在一个案例中，利用一头蓝鲸反复产生的20 Hz信号，沿美国东海岸对其进行了80天的追踪。

目前，海底安装的水听器阵列部署于全球各大洋，其中一些完全用于军事应用，另一些则用于监测

#imgfig("1.19", [H Glotin定制的阵列中的JASON Qualilife DAQ 3x600 kHz，2018年用于近场记录抹香鲸。由V Sarano提供], "assets/figs/fig_1_19.png")
地震或核爆炸，例如全面禁止核试验条约组织（CTBTO）运营的阵列。在过去十年中，建立了多学科海底网络：加拿大的东北太平洋时间序列海底网络实验（NEPTUNE）和维多利亚海底实验网络（VENUS）13；美国MBARI运营的受控、敏捷和新颖海洋网络（CANON）；欧洲运营的欧洲多学科海底观测站（EMSO）；意大利管理的海底多学科观测站（SMO）；以及由中微子地中海观测站运营的中微子地中海观测站（NEMO，也称KM3net）。其中一些阵列配备了宽带水听器，使科学家能够监测多种海洋哺乳动物物种以及环境噪声水平（Nosengo 2009; Favali et al. 2013; Caruso et al. 2015; Sciacca et al. 2015; Viola et al. 2017）。NEPTUNE和VENUS还提供记录数据的在线公共访问。聆听深海（Listening Into the Deep Ocean, LIDO）项目提供声学数据的实时流传输，是多个水下数据采集系统的门户（André et al. 2011）。

#h2[1.4.6 小型阵列]
近年来，由François Sarano领导的团队开发了新型水听器阵列配置，自2013年起在海洋巨型动物保护组织的授权下，作为全球项目Maubydick的一部分，对同一群抹香鲸进行纵向研究。2017年和2018年，该团队使用由土伦大学开发的定制声学天线和JASON Qualilife DAQ（数据采集）系统采集了一组视听记录，以非常高的频率在近场记录动物（600 kHz采样频率，图1.19）。类似的天线已部署在亚马逊地区，实现了对亚马逊河豚（Inia geoffrensis）的高清3D追踪和click分析（Glotin et al. 2018）。

#h2[1.5 自主移动系统]
#h2[1.5.1 空中移动系统]
自主移动监测系统是为陆地应用而开发的，例如田纳西大学开发的自主空中声学记录系统（AAARS）（Buehler et al. 2014）。该系统基于一个高度可控的气象气球，配备声学记录器和带无线电发射器的GPS单元。它根据当地风向安静地移动，并可通过无线电接收器进行追踪。如果锚定在地面，该系统可记录特定位置的声音。相反，基于无人机的移动系统可以 stationary 或编程巡视特定区域，然而它们噪声很大，这会严重影响动物行为以及录音的质量和可用性。

#h2[1.5.2 水下移动系统]
从大型科考船进行视觉和声学海洋调查的高昂成本推动了使用自主载具的新监测方案的开发；这些载具或在水面移动（无人水面艇，USV），或在水下移动（自主水下航行器，AUV）。这些系统由岸上操作员远程操控，可一次对近海区域进行数周或数月的监测（Klinck et al. 2012, 2015）。

用于监测海洋声环境的最常用的自主移动系统是水下滑翔机（Baumgartner et al. 2013）。这些仪器（图1.20）使用小型通过浮力变化与机翼的配合，将垂直运动转换为水平运动，从而以极低的功耗向前推进。滑翔机以锯齿形轨迹在水中缓慢下潜（水平速度约 0.25 m/s）。下潜后浮出水面时，滑翔机与岸上基站通信以交换数据和指令（例如发送位置、剩余电池容量、鲸类探测结果和环境噪声级，并接收新的航路点）。当前型号的最大工作深度约为 1000 m。因此，这些仪器非常适合监测深潜齿鲸类，如喙鲸（Klinck et al. 2012）。

该类别的其他仪器包括深潜漂流器（Matsumoto et al. 2013）和海面漂流器（Griffiths and Barlow 2015）。这些仪器随洋流漂移，无法编程使其沿预定测线航行。然而，它们比滑翔机便宜得多。近期的自主水面航行器（ASV）能够沿预定航线执行调查；其中，Sphyrna（图 1.20）具有先进算法，可通过固定在龙骨上的四个水听器对深潜动物进行三维被动声学跟踪（Poupard et al. 2019）。

#imgfig("1.20", [左：华盛顿大学应用物理实验室研制的被动声学seaglider™照片。由G Shilling提供。右：Sphyrna ASV 可对潜水鲸类进行三维被动声学追踪。], "assets/figs/fig_1_20.png")
#imgfig("1.21", [DTAG十五年来的演变。每种设计均包含电子元件、电池、吸盘、浮力材料和VHF发射器，以便标签漂浮在海面上时进行回收。所有标签均将声音、深度和运动记录到固态存储器中。然而，其尺寸、功能和续航能力多年来发生了变化。最早开发的版本于], "assets/figs/fig_1_21.png")
#h2[1.5.3 动物声学标签]
用于原位研究动物的最新进展是动物佩戴式声学标签。此类设备能够对佩戴标签动物的运动和行为声学进行详细观测。然而，对于某些物种（如鲸类），开发可靠且长期的仪器附着方式一直是个难题。

类似用于无线电跟踪的项圈式记录器也已被尝试用于记录陆生动物自由活动时的声音和活动，但应用较少。更为成功的是使用国家地理开发并使用的 crittercam，主要提供野生动物在陆上或水下的精彩视频14。Lynch et al. (2013) 在科罗拉多州将一种廉价的项圈式记录设备佩戴在十只野生骡鹿（Odocoileus hemionus）上，持续两周。记录的

2000 年版本（a）具有 400 MB 内存，能以 16 kHz 采样频率录制单声道声音数小时。2009 年开发的最新版本（b）能以高达 500 kHz 的采样频率录制立体声近两天。（c）是该标签的中间版本。由 P Tyack 和 M Johnson 提供（2016）

声音包括反刍，这使研究人员能够记录觅食活动。

视频标签已被附着在鲸、海豚、海牛目动物和企鹅身上，用于记录水下生活。精密的声学标签是海洋哺乳动物生物声学的重要进步。这些标签的开发主要源于记录和理解鲸类对水下声音（如海军声呐、气枪和打桩机）反应的需要。D-TAG（Johnson and Tyack 2003）、A-Tag（Akamatsu et al. 2007）、Acousonde 记录器（Burgess et al. 2011）及其他类似仪器配备了多种动物运动检测器（三轴加速度计、磁力计、深度传感器、光传感器等）和声学传感器（水听器）。这些标签通过无创吸盘附着在动物身上，通常附着数小时，但也可在动物身上停留长达数天。一旦脱落，标签漂浮到水面并发送无线电信号以辅助回收。此类技术（图 1.21）已使重要的关于动物声音使用及对人为声音（如海军声呐）行为反应的研究成为可能（Tyack 2009; Tyack et al. 2011）。

通常可以将多种传感器附着在动物身上，以提供伴随声学记录的额外环境或行为数据。Evans et al. (2004) 将防水摄像机与水听器、VHS 录像机和深度传感器一起附着在动物身上，以检查南极威德尔海豹下潜时的发声行为。海豹每次发声时，都会记录声音的深度和时间，录制音频和视频，随后在实验室分析叫声类型。研究人员必须取回 VHS 磁带，但该物种在繁殖季节始终靠近群落，每天上岸到冰上，且易于（重新）捕获以回收标签和数据。当前的数字视频设备高度小型化，为探索野生环境中的动物生活提供了令人兴奋的新选择。

#h2[1.6 声音分析硬件和软件的进展]
声音分析设备最重要的进步是从模拟系统向数字系统的过渡，以及从硬件信号处理向软件信号处理的过渡。这提供了轻便、现场便携、电池供电的单元，具有更高的存储容量、更稳定的存储介质和宽带分析能力，且价格通常比以前更实惠。现在，甚至智能手机也能实时生成声谱图。另一个重要突破是科学家能够利用互联网和云端共享存储来共享数字数据。

最初，声学信号的基本分析使用示波器完成。这些仪器提供了声学信号波形的视觉表示，称为示波图，即以振幅为 y 轴、时间为 x 轴的图。最初，示波器体积大、重量重、价格昂贵、交流供电，并使用真空管。为了获得波形的硬拷贝，使用相机从显示器上拍摄图像。在某些情况下，波形被通过振荡笔（类似于地震仪）描记在纸上。

Kay Electric Company（后更名为 Kay Elemetrics）开发了 Sona-Graph™ 机器，这是一种完全模拟的仪器，也是最早创建声音图像（称为 SonaGramTM）的仪器之一。该技术主要为民用海军应用而开发，最初称为 vibralyzer，后被成功应用于人类语音和动物声音的研究（Koenig et al. 1946; Borror and Reese 1953; Thorpe 1954; Marler 1955：图 1.22）。SonaGram（生物学家有时称为 sonogram）是声音中频率（y 轴）和强度（颜色或灰度作为 z 轴）随时间（x 轴）变化的视觉表示。这种图像可视化也称为声谱图。Sona-Graph™ 非常昂贵，仅能分析持续几秒、最高 8 或 16 kHz 的信号。该设备提供两种分析设置：宽带（300 Hz）和窄带（45 Hz）。宽带设置提供更好的时间分辨率，而窄带设置提供更好的频率分辨率（Beecher 1988）。声音可以从开盘式录音机回放，并记录在氧化铁磁轨上，磁轨沿大型内部转盘的圆周运行。一种特殊的热敏纸包裹在安装在转盘顶部的鼓上。当信号通过可变带通滤波器或滤波器组回放时，鼓与转盘同步旋转，唱针根据滤波器给定频率处的声音电平将信号烧灼到旋转鼓上的纸上（图 1.23）。

这是一个气味难闻、烟雾缭绕的过程，使研究人员在操作过程中感到不适。为了分析一段较长的录音，必须打印若干段短声谱图并将它们粘贴在一起。由此得到的纸张往往需要占用大量墙面或桌面空间来进行审查和进一步分析。由于尺寸较大，这些声谱图也难以缩小并调整以适应出版物的排版要求。

20世纪70年代，一台使用柯达相纸（35毫米胶片尺寸）的相机被安装在一台先进的

#imgfig("1.22", [L. Irby Davis使用早期Kay Electric Co. Sona-Graph声音频谱分析仪的照片（20世纪50年代末）。注意分析仪顶部滚筒上所缠纸张上的声谱图。由康奈尔鸟类学实验室提供], "assets/figs/fig_1_22.png")
#imgfig("1.23", [Ken Norris制作的两幅声谱图，展示了Kay Sona-Graph 6061A频谱分析仪的宽带（上）和窄带（下）设置。注意输出上未打印x轴和y轴的数值。x轴为时间（秒），y轴为频率（赫兹）。由康奈尔鸟类学实验室提供], "assets/figs/fig_1_23.png")
oscilloscope capable of performing real-time FFT spectrum analysis (Hopkins et al. 1974)的屏幕上。随着声音的播放，屏幕上出现声谱图图像，相机实时拍摄所得图像。频率和时间的测量可以在显示声谱图的同时进行。相纸必须在暗室中冲洗，产生一卷约4米长的35毫米纸卷。该系统的一个优势是能够实时查看声音，这使科学家能够研究声音的模式。该系统产生的持久声谱图在40年后仍然可以使用（声图输出样本见Thomas and Kuechle 1982）。一旦热敏成像纸（类似于旧式传真机所用纸张）被开发出来，Kay、Unigon和其他公司便开发了实时声谱图成像设备，使用大卷（8英寸宽）热敏成像纸进行连续输出。为了进一步分析，必须用剪刀将片段剪下。然而，这些数据难以分析、存储和准备出版。频率和时间的测量可以在分析仪上显示图像时进行，但输出本身并不提供这些测量值。如果暴露在光线或热量下，硬拷贝会逐渐变褐，通常在几年后便无法使用。

20世纪70年代中期，人们首次尝试使用通用计算机来分析声音，主要用于语音分析。这些尝试使用了快速傅里叶变换（Strong and Palmer 1975），这是一种将信号段分解为有限数量正弦波的算法，每个正弦波由频率、幅度和相位表征。该算法成功应用于人声和动物声音，以不同格式生成声谱图。随后几年计算机的速度和数据处理能力使得实现更复杂的数学信号处理算法成为可能（关于信号处理见第4章）。

几年后，即1980年，意大利帕维亚大学开发了一台基于计算机的数字声谱工作站，能够在计算机屏幕上生成动物声音的黑白声谱图，并用移动光标进行测量。该工作站生成并打印一段1秒信号的声谱图约需40分钟（Pavan 1983, 1985）。AD转换器允许用户以51.2 kHz的采样频率采集和分析5、10和20 kHz范围的声音。显示结果的硬拷贝在计算机打印机上打印，然后拼接在一起（图1.24）。

大约同一时期，即1984年，洛克菲勒大学的一群声学家和

#imgfig("1.25", [1985年基于HP1000主机的数字信号处理工作站生成的包络图和彩色声谱图照片。录音为巴巴里石鸡（Alectoris barbara）的鸣叫], "assets/figs/fig_1_25.png")
Engineering Design Inc.开发了一款名为Signal的软件程序。该软件为计算机开发，能够控制录音硬件并与之通信。该系统能够实时显示声谱图，提供记录信号的基本时频信息，并将数据以数字方式存储在计算机硬盘上。这些发展彻底改变了生物声学声音分析；然而，当时这些设备价格昂贵、定制制造，且存储容量非常小（1985年典型的可用存储为15英寸磁盘上的5 MB）。

1985年，该声谱工作站经过升级，可在与AD转换器和图形工作站相连的大型计算机（HP 1000）上生成彩色声谱图（图1.25；Pavan 1992）。15 大约此时，第一批个人计算机（PC）出现，软件被重写以使用

Intel 8086/8087处理器和意大利生产的高质量Audiologic Duetto声卡实时生成彩色声谱图和信号包络，采样频率高达48 kHz，16位分辨率，后来则使用广泛可得且廉价的Sound Blaster声卡。鼠标驱动的光标允许直接在计算机屏幕上进行精确测量，并可在标准点阵打印机或热敏打印机上以灰度打印输出。通过以数字格式存储录音，还可以编辑录音并以不同速度甚至倒放播放（例如，制作行为实验用的回放磁带）。

与此同时，其他研究人员开始尝试数字信号处理。Aubin（法国）和Specht（德国）开发了类似的数字声音分析系统，其中还包括用于回放实验的声音合成（Bremond and Aubin 1989; Specht 1992; Aubin et al. 2000）。市场上出现了专用AD转换器，能够以高速率对模拟信号进行采样，从而实现了对

#imgfig("1.26", [1989年帕维亚大学生物声学实验室设备的照片，包括一台Kay Sona-Graph DSP 5500、彩色显示器、热敏打印机、便携式开盘立体声录音机、盒式磁带录音机、滤波器组、扬声器和耳机。], "assets/figs/fig_1_26.png")
高达100 kHz频率的数字录音和分析。然而，实时处理超声信号需要专用处理器（数字信号处理器，DSP）（Pavan 1992, 1994）。

1987年，出现了新的商用数字声音分析仪器，其中包括Kay Sona-Graph DSP 5500（图1.26）。这台非常昂贵的设备能够实时分析和显示高达32 kHz的立体声信号。可以使用开盘式或盒式录音作为输入，该设备配有热敏纸打印机，用于打印灰度声谱图。

随着数字计算机技术和数据存储的改进，加上个人计算机的普及以及专用声音分析软件包的开发，数字声音存储和分析变得广泛普及。这些进步还促进了高质量电声和音乐设备（麦克风、录音机和AD转换器）的发展，以满足音乐家和音乐爱好者迅速扩大的消费市场。在最早的专用生物声学分析软件中，值得提及的是康奈尔大学为Macintosh计算机开发的Canary，后来被同一所大学开发的多平台软件Raven16所取代。关于基于计算机的生物声学声音分析及相关算法的概述，见Hopp et al. (1998)、Zimmer (2011)和Sueur (2018)。许多学术机构和公司开始为PC、Mac和Linux计算机开发软件程序。17这些软件程序使信号的记录、处理、分析和显示变得简便。如今，研究人员能够采集庞大的声学数据集，计算生物声学面临着大数据问题。最新的软件程序，无论是商业软件还是开源软件，还使用户能够运行复杂的检测/

录音与分析领域的数字化革命极大地推动了生物声学领域的发展，并促成了生态声学（将生物声学与生态学相结合）以及计算生物声学的形成。声学研究者如今能够在各种地点、昼夜不分、全年不间断地，且往往以远程方式研究发声物种的声音。许多用于记录和分析声学数据的免费及商用软件包已被开发出来，适用于计算机、平板电脑和智能手机。人工智能正被应用于大数据问题及生物声学录音，以期在物种水平上对声音进行分类和识别。研究从次声到超声的声学世界从未如此便捷或廉价。然而，了解每件设备或软件的内在局限性、环境背景所给定的约束条件及其对最终结果的所有潜在影响始终至关重要。同样值得考虑的是，生物声学和生态声学如今正被广泛用于研究和监测关键物种及濒危物种，并监测整个生态系统以理解气候变化的影响。18 http://www.bat-pi.eu/；访问日期 2021 年 10 月 11 日。

对长期数据集应用分类算法以自动检测目标声音的出现（参见第 8 章关于检测与分类方法的内容）。这节省了大量时间，并避免了必须手动查看和聆听整个录音。科学家还可以利用现成的编程环境（包括 MATLAB、Octave、Python、R）来开发自己的分析，这通常得益于专用于声音处理和生物声学分析的程序库（例如 Sueur et al. 2008; Sueur 2018; Ulloa et al. 2021）。

20世纪90年代末，智能手机技术得以发展，同时针对这些设备的声分析软件也应运而生。21世纪的智能手机拥有与台式PC相同的计算能力。针对Android和iPhone操作系统（iOS）平台均开发了录音和可视化应用程序。此外，物联网和低成本计算机平台（如Arduino、Raspberry PI等）的发展使科学家能够构建支持网络的数据记录与分析系统。这些新技术和分析方法不仅可应用于可听声，还可应用于次声和超声信号。例如，蝙蝠产生的超声回声定位信号如今可以很容易地通过手持数字设备移频至人耳听觉范围、进行可视化并实时分析，或使用配备超声麦克风的智能手机进行处理，或通过网络连接的记录器进行远程监测。18得益于为军事用途、专业音乐应用、人类语音分析以及广播、电视和电影行业开发的设备。一种设备的改进往往推动另一种设备的进步。将数据存储在磁带上的模拟设备被数字设备所取代，如光盘、硬盘和固态存储卡。麦克风和水听器现在用于阵列中，可实现长期监测、发声动物的定位以及3D声学记录。拖曳水听器阵列可对海洋声音进行移动调查，并可与动物目击和环境数据相结合。自主换能器/记录器单元可部署用于远程栖息地空气和水中生物与非生物声音的长期监测。近年来，智能手机应用程序为爱好者、公民科学家和研究人员 alike 提供了一个经济实惠且便携的生物声学实验室。

#h2[1.7 小结]
过去100年间电子技术的进步，包括设备尺寸的显著缩小、电池寿命的延长、数据存储容量的增加、从模拟记录器向数字记录器的转变，以及从模拟信号处理向数字信号处理的过渡，促进了生物声学领域研究的爆发式增长。其中许多进展是

#h2[参考文献]
#ref-entry[Akamatsu T, Telemann J, Miller LA, Tougaard J, Dietz R, Wang D, Wang K, Siebert U, Naito Y (2007) Comparison of echolocation behaviour between coastal and reverie porpoises. Deep-Sea Res II 54(3–4):290–297]
#ref-entry[André M, van der Schaar M, Zaugg S, Houégnigan L, Sánchez AM, Castell JV (2011) Listening to the deep: live monitoring of ocean noise and cetacean acoustic signals. Mar Pollut Bull 63:18–26]
#ref-entry[Araya-Salas M, Smith-Vidaurre G, Webster M (2017) Assessing the effect of sound file compression and background noise on measures of acoustic signal structure. Bioacoustics 28(1):57–73. https://doi.org/10.1080/09524622.2017.1396498]
#ref-entry[Au WWL (1993) The Sonar of Dolphins, Springer, Berlin, 278 pp]
#ref-entry[Au WWL, Hastings MC (2008) Principles of marine bioacoustics. Springer, Berlin]
#ref-entry[Aubin T, Rybak F, Moulin B (2000) A simple method for recording low-amplitude sounds. Application to the study of the courtship song of the fruit fly Drosophila melanogaster. Bioacoustics 11:51–67]
#ref-entry[Baumgartner MF, Fratantoni DM, Hurst TP, Brown MW, Cole TVN, Van Parijs SM, Johnson M (2013) Real-time reporting of baleen whale passive acoustic detections from ocean gliders. J Acoust Soc Am 134:1814–1823]
#ref-entry[Beecher MD (1988) Spectrographic analysis of animal vocalizations: implications of the “uncertainty principle”. Bioacoustics 1:187–208]
#ref-entry[Blumstein DT, Mennill DJ, Clemins P, Girod L, Yao K, Patricelli G, Deppe JL, Krakauer AH, Clark CW, Cortopassi KA, Hanser SF, McCowan B, Ali AM, Kirschel ANG (2011) Acoustic monitoring in terrestrial environments using microphone arrays: applications, technological considerations and prospectus. J Appl Ecol 48:758–767]
#ref-entry[Borror DJ, Reese CR (1953) The analysis of bird songs by means of a vibralyzer. Wilson Bulletin 65(4):271–303]
#ref-entry[Bremond JC, Aubin T (1989) Choice and description of a method of sound synthesis adapted to the study of bird calls. Biol Behav 14:229–237]
#ref-entry[Budney GF, Grotke RW (1997) Techniques for audio recording vocalizations of tropical birds. In: Remsen JV (ed) Ornithological Monographs 48: studies in neotropical ornithology honoring Ted Parker. American Ornithologists’ Union, Chicago, IL, pp 147–163]
#ref-entry[Buehler, DA, Hockman EV, Prevost EC, Wilkerson JB, Smith DR, Fischer RA (2014) Demonstration and implementation of autonomous aerial acoustic recording systems (AAARS) to monitor bird populations in inaccessible areas. Proceedings of AOUCOSSCO 2014, Estes Park, Colorado, USA, p 17]
#ref-entry[Burgess WC, Oleson EM, Baird RW (2011) A hydrodynamic acoustic recording tag for small cetaceans and first results from a pantropical spotted dolphin. Poster presented at the 19th Biennial Conference on the Biology of Marine Mammals, Tampa, Florida, November–December 2011]
#ref-entry[Buzzetti F, Brizio C, Pavan G (2020) Beyond the audible: wide band (0-125 kHz) field investigation on Italian Orthoptera (Insecta) songs. Biodivers J 11(2):443–496]
#ref-entry[Caruso F, Sciacca V, Bellia G, De Domenico E, Larosa G, Papale E, Pellegrino C, Pulvirenti S, Riccobene G, Simeone F, Speziale F, Viola S, Pavan G (2015) Size distribution of sperm whales acoustically identified during long term deep-sea monitoring in the Ionian Sea. PLoS One 10:e0144503. https://doi.org/10.1371/journal.pone.0144503]
#ref-entry[Colladon JD (1893) Souvenirs et memories. Albert-Schuchardt, Geneva]
#ref-entry[Evans WE, Thomas JA, Davis R (2004) Sounds used during underwater navigation by a Weddell seal (Leptonychotes weddellii). In: Thomas JA, Moss C, Vater V (eds) Echolocation in bats and dolphins. Univ Chicago Press, pp 541–547]
#ref-entry[Farina A (2014) Soundscape ecology. Springer:315 pp]
#ref-entry[Farina A, Gage SH (eds) (2017) Ecoacoustics: the ecological role of sounds. Wiley, Hoboken. 352 pp]
#ref-entry[Favali P, Chierici F, Marinaro G, Giovanetti G, Azzarone A, Beranzoli L, De Santis A, Embriaco D, Monna S, Lo Bue N, Sgroi T, Cianchini G, Badiali L, Qamili E, De Caro M. G, Falcone G, Montuori C., Frugoni F., Riccobene G, Sedita M., Barbagallo G, Cacopardo G, Calì C, Cocimano R, Coniglione R, Costa M, D’Amico A, Del Tevere F., Distefano C, Ferrera F, Valentina Giordano V, Massimo Imbesi M, Dario Lattuada D, Migneco E, Musumeci M, Orlando A, Papaleo R, Piattelli P, Raia G, Rovelli A, Sapienza P, Speziale F, Trovato A, Viola S, Ameli F, Bonori M, Capone A, Masullo R, Simeone F, Pignagnoli L, Zitellini N, Bruni F, Gasparoni F, Pavan G (2013) NEMO-SN1 abyssal cabled observatory in the Western Ionian Sea. IEEE J Ocean Engineer 38(2): 358–374]
#ref-entry[Fish MP, Mowbray WH (1970) Sounds of Western North Atlantic fishes. A reference file of biological underwater sounds. The John Hopkins Press, Baltimore]
#ref-entry[Fourniol M, Gies V, Barchasz V, Kussener E, Barthelemy H, Vauche R, Glotin H (2018) Low-power frequency trigger for environmental internet of things, in IEEE/ASME Mechatronic & Embedded Systems. http://sabiod.org/bib]
#ref-entry[Frommolt KH, Bardeli R, Clausen M, (editors), 2008) Computational bioacoustics for assessing biodiversity. Proceedings of the International Expert meeting on IT-based detection of bioacoustical patterns. Published by Federal Agency for Nature Conservation, Bonn, Germany]
#ref-entry[Garner RL (1892) The speech of monkeys. William Heinemeann, London]
#ref-entry[Glotin H, Blakefield G, Trone M, Bonnett DE, Giraudet P, Giès V, Barchasz V, Patris J, Malige F, Balestriero R (2018) 1 MHz SR high definition 3D tracking of wild Amazon River dolphins with JASON tiny array, results and perspectives, in detection, classification, localisation, & density estimation workshop. Sorbonne, Paris]
#ref-entry[Griffin DR (1944) Echolocation by blind men, bats and radar. Science 29:589–590]
#ref-entry[Griffiths ET, Barlow J (2015) Design of the drifting acoustic spar buoy recorder (DASBR). Proceedings of the 7th international workshop on detection, classification, localization, and density estimation of marine mammals using passive acoustics, San Diego, CA, USA, pp. 86]
#ref-entry[Hill AP, Prince P, Covarrubias EP, Doncaster CP, Snaddon JL, Rogers A (2018) AudioMoth: evaluation of a smart open acoustic device for monitoring biodiversity and the environment. Methods Ecol Evol:1–13]
#ref-entry[Hill P, Lakes-Harlan R, Mazzoni V, Narins PM, Virant-Doberlet M, Wessel A (eds) (2019) Biotremology: studying vibrational behavior. Springer Verlag, p 534. https://doi.org/10.1007/978-3-030-22293-2]
#ref-entry[Hopkins CD, Rosetto M, Lutjen A (1974) A continuous sound Spectrum analyzer for animal sounds. Z Tierpsychol 34(3):313–320. https://doi.org/10.1111/j.1439-0310.1974.tb01804.x]
#ref-entry[Hopp SL, Owren MJ, Evans CS (eds) (1998) Animal acoustic communication: sound analysis and research methods. Springer, p 421]
#ref-entry[Jacobson EK, Forney KA, Harvey JT (2016) Evaluation of a passive acoustic monitoring network for harbor porpoise in California. Tech rep no. CEC-500-2016-008. https://doi.org/10.13140/RG.2.1.2282.9680]
#ref-entry[Johnson MP, Tyack PL (2003) A digital acoustic recording tag for measuring the response of wild marine mammals to sound. IEEE J Ocean Eng 28:3–12]
#ref-entry[Klinck H, Mellinger DK, Klinck K, Bogue NL, Luby JC, Jump WA, Shilling GS, Litchendorf T, Wood AS, Schorr GS, Baird RW (2012) Near-real-time acoustic monitoring of beaked whales and other cetaceans using a seaglider™. PLoS One 7(5):e36128. https://doi.org/10.1371/journal.pone.0036128]
#ref-entry[Klinck H, Fregosi S, Matsumoto H, Turrpin A, Mellinger DK, Erofeev A, Barth JA, Shearman RK, Jafarmadar K, Stelzer R (2015) Mobile autonomous platforms for passive-acoustic monitoring of high-frequency cetaceans. Proceedings of the 8th International Robotic Sailing Conference, Mariehamn, Åland, Finland, August 2015: 29–38]
#ref-entry[Koenig W, Dunn HK, Lacy LY (1946) The sound spectrograph. J Acoust Soc Am 18:19–49]
#ref-entry[Lammers MO, Brainard RE, Whitlow WWL, Mooney TA, Wong KB (2008) An ecological acoustic recorder (EAR) for long term monitoring of biological and anthropogenic sounds on coral reefs and other marine habitats. J Acoust Soc Am 123:1720–1728]
#ref-entry[Little RS (2003) For the birds: the Laboratory of Ornithology and Sapsucker Woods at Cornell University. Basking Ridge, NJ]
#ref-entry[Lynch E, Angeloni L, Fristrup K, Joyce D, Wittemyer G (2013) The use of on-animal acoustical recording devices for studying animal behavior. Ecol Evol 3(7):2030–2037. https://doi.org/10.1002/ece3.608]
#ref-entry[Marler P (1955) Characteristics of some animal calls. Nature 176:6–8]
#ref-entry[Matsumoto H, Jones C, Klinck H, Mellinger DK, Dziak RP, Meinig C (2013) Tracking beaked whales with a passive acoustic profiler float. J Acoust Soc Am 133:731–740]
#ref-entry[McCauley RD, Thomas F, Parsons MJG, Erbe C, Cato D, Duncan AJ, Gavrilov AN, Parnum IM, Salgado-Kent C (2017) Developing an underwater sound recorder. Acoust Aust 45(2):301–311. https://doi.org/10.1007/s40857-017-0113-8]
#ref-entry[Melchior VR (2019) High resolution audio: a history and perspective. J Audio Eng Soc 67(5):246–257]
#ref-entry[Mellinger DK, Stafford KM, Moore SE, Dziak RP, Matsumoto H (2007) An overview of fixed passive acoustic observation methods for cetaceans. Oceanography 20(4):36–45]
#ref-entry[Munk W, Wunsch C (1979) Ocean acoustic tomography: a scheme for large scale monitoring. Deep-Sea Res 26A:123–161]
#ref-entry[Naramoto MV (2000) A concise history of acoustics in warfare. Appl Acoust 59:137–147]
#ref-entry[Nishimura CE, Conlon DM (1994) IUSS dual use: monitoring whales and earthquakes using SOSUS, marine tech. Soc J 27:13–21]
#ref-entry[Nosengo N (2009) The neutrino and the whale. Nature 462:560–561]
#ref-entry[Obrist MK, Pavan G, Sueur J, Riede K, Llusia D, Marquez R (2010) Bioacoustic approaches in biodiversity inventories. In: manual on field recording techniques and protocols for all taxa biodiversity inventories. Abc Taxa 8:68–99]
#ref-entry[Pavan G (1983) Ricerche di elettronica applicata alla biologia. 1. Analisi computerizzata del canto degli uccelli. Pubbl Ist Entom Univ di Pavia 24:1–43]
#ref-entry[Pavan G (1985) Analisi con calcolatore delle emissioni acustiche degli uccelli. Annuario EST (Enciclopedia della Scienza e della Tecnica). Arnoldo Mondadori, Milano, pp 135–140]
#ref-entry[Pavan G (1992) A portable DSP workstation for real-time analysis of cetacean sounds in the field. European Research on Cetaceans 6:165–169]
#ref-entry[Pavan G (1994) A digital signal processing workstation for bioacoustical research. Atti 6 conv. Ital. Ornit. Torino 1991:227–234]
#ref-entry[Pavan G (2017) Fundamentals of soundscape conservation. In: Farina A, Gage SH (eds) Ecoacoustics: the ecological role of sound. Wiley, pp 235–258]
#ref-entry[Pavan G (web) http://www.unipv.it/cibra/res\_dspwstory\_uk.html. Accessed 28 March 2018]
#ref-entry[Pavan G, Borsani JF (1997) Bioacoustic research on cetaceans in the Mediterranean Sea. Mar Freshw Behav Physiol 30:99–123]
#ref-entry[Pavan G, Fossati C, Manghi M, Priano M (2004) Passive acoustics tools for the implementation of acoustic risk mitigation policies. In: Evans PGH, Miller LA (eds) Proceedings of the workshop on active sonar and cetaceans, 17th ECS conference, March 2003. European Cetacean Society Newsletter no. 42 – Special Issue: 52-58]
#ref-entry[Pavan G, Favaretto A, Bovelacci B, Scaravelli D, Macchio S, Glotin H (2015) Bioacoustics and ecoacoustics applied to environmental monitoring and management. Rivista Italiana di Acustica 39(2):68–74]
#ref-entry[Payne KB, Langbauer WR Jr, Thomas EM (1986) Infrasonic calls of the Asian elephant (Elephas maximus). Behav Ecol Sociobiol 18:297–301]
#ref-entry[Pijanowski BC, Farina A, Gage SH et al (2011a) What is soundscape ecology? An introduction and overview of an emerging new science. Landsc Ecol 26:1213–1232. https://doi.org/10.1007/s10980-011-9600-8]
#ref-entry[Pijanowski BC, Villanueva-Rivera LJ, Dumyahn SL et al (2011b) Soundscape ecology: the science of sound in the landscape. Bioscience 61:203–216. https://doi.org/10.1525/bio.2011.61.3.6]
#ref-entry[Pohlmann KC (1995) Principles of digital audio. McGraw-Hill, New York]
#ref-entry[Potter RK, Kopp GA, Green HC (1947) The visible speech, Bell Laboratory, Cambridge, MA]
#ref-entry[Poulsen V (1900) Method of recording and reproducing sounds or signals. US Patent 661619A]
#ref-entry[Poupard M, Ferrari M, Schluter J, Marxer R, Giraudet P, Barchasz V, Gies V, Pavan G, Glotin H (2019) Real-time passive acoustic 3D tracking of deep diving cetacean by small non-uniform Mobile surface antenna. IEEE ICASSP:8251–8255]
#ref-entry[Ranft R (1997) The wildlife section of the British library National Sound Archive. Bioacoustics 7:315–319]
#ref-entry[Ranft R (2001) Capturing and preserving the sounds of nature. In: Linehan A (ed) Aural history: essays on recorded sound. The British Library, London, pp 65–78]
#ref-entry[Ranft R (2004) Natural sound archives: past, present and future. An Acad Bras Cienc 76(2):455–465]
#ref-entry[Rayburn RA (2011) Eargle’s the microphone book: from mono to stereo to surround - a guide to microphone design and application, 3rd edn. Elsevier, Oxford]
#ref-entry[Righini R, Pavan G (2019) First assessment of the soundscape of the integral nature reserve “Sasso Fratino” in the central Apennine, Italy. Biodivers J 21(1):4–14. https://doi.org/10.1080/14888386.2019.1696229]
#ref-entry[Robjohns H (2010) A brief history of microphones. http://microphone-data.com/media/filestore/articles/History-10.pdf]
#ref-entry[Rossing TD (ed) (2007) Springer handbook of acoustics. Springer, New York. 1167 pp with CD-ROM]
#ref-entry[Rumsey F, McCormick T (2009) Sound and recording. Focal Press, New York. 628 pp]
#ref-entry[Sales G, Pye D (1974) Ultrasonic communication by animals. Chapman and Hall, London]
#ref-entry[Sciacca V, Caruso F, Beranzoli L, Chierici F, De Domenico E, Embriaco D, Favali P Giovanetti, Larosa G, Marinaro G, Papale E, Pavan G, Pellegrino C, Pulvirenti S, Simeone F, Viola S, Riccobene G (2015) Annual acoustic presence of fin whale (Balaenoptera physalus) offshore eastern Sicily, Central Mediterranean Sea, PLoS One, 10 (11): e0141838. https://doi.org/10.1371/journal.pone.0141838]
#ref-entry[Sethi SS, Ewers RM, Jones NS, Orme CDL, Picinali L (2018) Robust, real-time and autonomous monitoring of ecosystems with an open, low-cost, networked device. Methods Ecol Evol 9(12):2383–2387]
#ref-entry[Sousa-Lima R, Norris TF, Oswald JN, Fernandes DP (2013) A review and inventory of fixed autonomous recorders for passive acoustic monitoring of marine mammals. Aquat Mamm 39:23–53]
#ref-entry[Specht R (1992) Sonagraphishce Analysen mit dem personal computer. Der Falke 1992:281–283]
#ref-entry[Stafford KM, Fox CG, Clark DS (1998) Long-range acoustic detection and localization of blue whale calls in the Northeast Pacific Ocean. J Acoust Soc Am 104(6):36161–33625]
#ref-entry[Stoeger AS, Heilmann G, Zeppelzauer M, Ganswindt A, Hensman S, Charlton BD (2012) Visualizing sound emission of elephant vocalizations: evidence for two rumble production types. PLoS One 7(11):e48907. https://doi.org/10.1371/journal.pone.0048907]
#ref-entry[Streicher R, Everest FA (1998) The new stereo Soundbook. AES Publishing, Pasadena, CA]
#ref-entry[Strong WJ, Palmer EP (1975) Computer-based sound spectrograph system. J Acoust Soc Am 58:899–904]
#ref-entry[Sueur J (2018) Sound analysis and synthesis with R. Springer, New York]
#ref-entry[Sueur J, Aubin T, Simonis C (2008) Seewave: a free modular tool for sound analysis and synthesis. Bioacoustics 18:213–226]
#ref-entry[Thomas JA, Kuechle VB (1982) Quantitative analysis of Weddell seal (Leptonychotes weddellii) underwater vocalizations at McMurdo Sound, Antarctica. J Acoust Soc Am 72(6):1730–1738]
#ref-entry[Thomas JA, Awbrey FT, SR Fisher (1986) Use of acoustic techniques for studying whale behavior. Rep Int Whal Commn Special Issue 8, No. SC/A82/Bw10: 121–138]
#ref-entry[Thomas JA, Fisher SR, Ferm LM, Holt RS (1987) Acoustic detection of cetaceans using a towed-array of hydrophones. Rep Int Whal Commn Special Issue 8, No. SC/37/03: 139–148]
#ref-entry[Thorpe WH (1954) The process of song-learning in the chaffinch as studied by means of the sound spectrograph. Nature 173:465]
#ref-entry[Tremblay C, Calupca T, Clark CW, Robbins M, Spaulding E, Warde A, Kemp J, Newhall K (2009) Autonomous seafloor recorders and auto detection buoys to monitor whale activity for long-term and near-real-time applications. J Acoust Soc Am 125:2548]
#ref-entry[Tyack PL (2009) Human-generated sound and marine mammals. Phys Today, November: 39–44]
#ref-entry[Tyack PL, Zimmer WMX, Moretti D, Southall BL, Claridge DE, Claridge DE, Durban JW, Clark CW, D’Amico A, DiMarzio N, Jarvis S, McCarthy E, Morrissey R, Ward J, Boyd IL (2011) Beaked whales respond to simulated and actual navy sonar. PLoS One 6(3):e17009. https://doi.org/10.1371/journal.pone.0017009]
#ref-entry[Ulloa JS, Haupert S, Latorre JF, Aubin T, Sueur J (2021) Scikit-maad: an open-source and modular toolbox for quantitative soundscape analysis in Python. Methods Ecol Evol 12(12):2334–2340. https://doi.org/10.1111/2041-210X.13711]
#ref-entry[Urick RJ (1983) Principles of underwater sound. McGraw-Hill, New York]
#ref-entry[Viola S, Grammauta R, Sciacca V, Bellia G, Beranzoli L, Buscaino G, Caruso F, Chierici F, Cuttone G, Embriaco D, Giovanetti G, Favali P, Pavan G, Pellegrino C, Pulvirenti S, Riccobene G, Simeone F (2017) Continuous monitoring of noise levels in the Gulf of Catania (Western Ionian Sea). Study of correlation with ship traffic. Mar Pollut Bull 121(1–2):97–103. https://doi.org/10.1016/j.marpolbul.2017.05.040]
#ref-entry[Wahlstrom S (1985) The parabolic reflector as an acoustical amplifier. J Audio Eng Soc 33(6):418–430]
#ref-entry[Watkins WA, Schevill WE (1977) Sperm whale codas. J Acoust Soc Am 62:1485–1490]
#ref-entry[Watkins WA, Tyack PL, Moore KE (1987) The 20 Hz signals of finback whales (Balaenoptera physalus). J Acoust Soc Am 82:1901–1912]
#ref-entry[Watkins WA, George GE, Daher MA, Mullin K, Martin DL, Haga SH, DiMarzio N (2000) Whale call data for the North Pacific November 1995 through July 1999. Occurrence of calling whales and source locations from SOSUS and other acoustic systems. WHOI Technical Report 2000–02: 160 pp]
#ref-entry[Wenz G (1962) Acoustic ambient noise in the ocean: spectra and sources. J Acoust Soc Am 34:1936–1956]
#ref-entry[Zimmer WMX (2011) Passive acoustic monitoring of cetaceans. Cambridge University Press, Cambridge]
#ref-entry[Zotter F, Frank M (2019) Ambisonics. Springer Verlag, Cham]

#block(above: 0.8em, below: 0.3em, width: 100%)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.68em)
  #set text(size: 8.6pt, fill: luma(75))
  Open Access This chapter is licensed under the terms of the Creative Commons Attribution 4.0 International License (http://creativecommons.org/licenses/by/4.0/), which permits use, sharing, adaptation, distribution and reproduction in any medium or format, as long as you give appropriate credit to the original author(s) and the source, provide a link to the Creative Commons license and indicate if changes were made.
]
#imgfig("1.8", [(a) 便携式R-DAT录音机Sony TCD-D7（1992年）的照片，配有DAT磁带以及能够向PC传输数字数据的光纤。(b) MiniDisc录音机及光盘（1997年）], "assets/figs/fig_1_8.png")
#imgfig("1.16", [测定水下声速的实验装置。图片来源：J. D. Colladon, Souvenirs et Memoires, Albert- Schuchardt, Geneva, 1893], "assets/figs/fig_1_16.png")
#imgfig("1.17", [简单压电水听器（Aquarian Audio HC2a），采用PIP供电，连接至数字口袋录音机（SONY PCM-M10）], "assets/figs/fig_1_17.png")
#imgfig("1.24", [一段2.4秒鸟鸣（Thekla lark）的黑白声谱图，于1981年通过拼接三份各800毫秒的打印输出制作而成；声谱图生成耗时2小时。x轴为时间（秒），y-], "assets/figs/fig_1_24.png")
#v(0.4em)
#fnblock[H. Glotin 土伦大学，艾克斯-马赛大学，CNRS，LIS，DYNI，法国马赛 电子邮箱：glotin\@univ-tln.fr]
#fnblock[作者 2022 C. Erbe, J. A. Thomas (编)，通过声音探索动物行为：第1卷，https://doi.org/10.1007/978-3-030-97540-1\_1]
#fnblock[1 模拟的定义和含义：www.webopedia.com/ TERM/A/analog.html；访问于2021年10月24日。2 Édouard-Léon Scott de Martinville的声波记录图：http://www.firstsounds.org/sounds/scott.php；访问于2021年10月24日。]
#fnblock[3 Macaulay Library：早期里程碑（1920–1950）：https://www.macaulaylibrary.org/about/history/earlymilestones/；访问于2021年10月24日。4 Macaulay Library：收听玫胸白斑翅雀的录音https://macaulaylibrary.org/asset/16968 和歌带鹀的录音https://macaulaylibrary.org/asset/16737；访问于2021年10月11日。]
#fnblock[5 Macaulay Library：聆听用光学胶片录音机录制的象牙喙啄木鸟录音 https:// macaulaylibrary.org/asset/6784；访问于2021年10月11日。]
#fnblock[BY-SA 3.0 https://creativecommons.org/licenses/by-sa/ 3.0，通过Wikimedia Commons]
#fnblock[6 项目网站：https://solo-system.github.io/home. html；访问于 2021 年 10 月 1 日。7 https://www.openacousticdevices.info/audiomoth；访问于 2022 年 6 月 22 日。]
#fnblock[8 项目网站：https://rfcx.org/ 和 https://arbimon.rfcx.org；访问日期2021年10月1日。]
#fnblock[9 项目网站：https://www.univ-tln.fr/SMIoT.html；访问日期2022年6月20日。]
#fnblock[10 麦克风简史：http://microphonedata.com/media/filestore/articles/History-10.pdf；访问日期2021年10月11日。]
#fnblock[11 Dodotronic网页：http://www.dodotronic.com；访问日期2022年6月20日。]
#fnblock[12 WHOI图书馆：http://cis.whoi.edu/science/B/whalesounds/index.cfm；访问日期2021年10月11日。]
#fnblock[13 加拿大海底网络：http://www.oceannetworks.ca；访问日期2021年10月11日。]
#fnblock[Sphyrna ASV 可对下潜的鲸类进行三维被动声学跟踪]
#fnblock[14 https://www.nationalgeographic.org/education/ crittercam-education/；访问日期 2021 年 10 月 11 日。]
#fnblock[轴为频率，单位为赫兹。频率范围0–5 kHz，采样频率20,480 Hz，12位分辨率（72-dB动态范围）。从上至下：声谱图、包络、主频跟踪和以dB表示的幅度图]
#fnblock[15 http://www.unipv.it/cibra/res\_dspwstory\_uk.html；访问于2021年10月29日。]
#fnblock[16 取自K. Lisa Yang保护生物声学中心 https://ravensoundsoftware.com/soft ware/raven-pro/；访问于2021年10月11日。17 可用软件列表：http://tcabasa.org/?page\_ id=2666；访问于2021年10月4日。https://github.com/rhine3/ bioacoustics-software；访问于2022年6月20日。]
#fnblock[用于小型鲸类的动态声学记录标签及来自泛热带斑点海豚的初步结果。海报发表于第19届双年会]
#fnblock[Giès V, Barchasz V, Patris J, Malige F, Balestriero R (2018) 利用JASON微型阵列对野生亚马逊河豚进行1 MHz SR高分辨率3D追踪，结果与展望，见于检测、分类、]
#fnblock[康奈尔大学鸟类学实验室与Sapsucker Woods。Basking Ridge, NJ Lynch E, Angeloni L, Fristrup K, Joyce D, Wittemyer G]
#fnblock[(2013) 动物携带式声学记录的应用]
#fnblock[用于实施声学风险缓解政策的声学工具。见：Evans PGH, Miller LA (eds) 主动声纳与]
#fnblock[Domenico E、Embriaco D、Favali P Giovanetti、Larosa G、Marinaro G、Papale E、Pavan G、Pellegrino C、Pulvirenti S、Simeone F、Viola S、Riccobene G (2015) 长须鲸的年度声学存在]
#fnblock[Claridge DE, Claridge DE, Durban JW, Clark CW, D’Amico A, DiMarzio N, Jarvis S, McCarthy E, Morrissey R, Ward J, Boyd IL (2011) 喙鲸对模拟和实际海军声纳的响应。PLoS One]
#fnblock[本章中的图像或其他第三方材料均包含在本章的Creative Commons许可范围内，除非在材料的署名行中另有说明。如果材料未包含在本章的Creative Commons许可范围内，且您的预期使用未获法定法规许可或超出许可使用范围，则需直接向版权持有人获取许可。]