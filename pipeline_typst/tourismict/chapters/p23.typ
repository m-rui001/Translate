#import "../template.typ": *
#import "../figures.typ": *

// 论文 23：目的地之间有何关系？ Instagram 上的目的地视觉品牌研究
#paper-head(
  [目的地之间有何关系？ Instagram 上的目的地视觉品牌研究],
  [Lyndon Nixon],
  [维也纳 MODUL 大学应用数据科学学院，Am Kahlenberg 1, 1190 Vienna, Austria lyndon.nixon\@modul.ac.at],
  [目的地营销人员意识到，由于 Instagram 等社交网络的日益普及，有关目的地的在线交流越来越依赖视觉媒体而不是文本。准确理解如何通过这种媒体向用户呈现目的地对于数字营销活动至关重要，例如：了解是否存在所需的目的地品牌，或者游客是否关注目的地的其他方面，而不是营销中宣传的方面。文本挖掘拥有从文本语料库中提取关键字和关联的成熟技术，与此不同的是，文本挖掘缺乏一种一致的方法来理解图像内容并表达最终的目的地品牌。本文提出了一种视觉分类器，专门针对使用 18 个视觉类别的图像进行目的地品牌测量而进行训练和微调。它对如何在 Instagram 上直观地呈现不同的目的地进行了探索性研究，并讨论了目的地营销人员如何利用这些见解来调整和改进他们的数字营销。],
  [目的地营销·DMO·视觉分类·Instagram],
  lbl: "p23",
)
#srcnote[原文信息：收入 B. Ferrer-Rosell 等（编）《ENTER 2023》，Springer Proceedings in Business and Economics，2023。]

#psec(1, [介绍])

数字消费者行为（尤其是 Z 世代和千禧一代）转向网络上的视觉内容以发现目的地和获取灵感，这给旅游利益相关者带来了新的挑战。 Insights into how destinations are being perceived by online consumers, which are necessary for optimal decision making by managers about how to manage the brand of the destination online, will only be meaningful if the whole story is being considered, i.e. that the online digital photography of the destination is included in the marketing data analytics alongside textual content and statistical analytics.However, these off-the-shelf solutions demonstrate certain limitations: the available models are trained on highly generic visual data (not specifically touristic imagery) for a very broad set of fine-grained labels (not specifically destination related). As a result, users still need to train these systems to work for specific use cases, both determining the appropriate set of (visual) classes to be supported and ensuring sufficient training data for those classes so that the system can learn to distinguish between them in previously unseen content.在本文中，激发了对从图像中提取目的地品牌的新方法的需求（Sect.2), we present our visual classifier which was trained and finetuned specifically on tourist photography of destinations to classify into classes which are aligned to those accepted in past e-tourism research as capturing the various attributes of a destination’s brand (Sect. 3).这为通过视觉媒体对目的地品牌进行共享、一致的评估提供了机会。 This is demonstrated in an explanatory study extracting the brands of nine different destinations from user generated content on Instagram and comparing them (Sect. 4).本研究的结果提供了一个机会来讨论目的地营销人员如何使用目的地视觉品牌来适应和改进他们的目的地营销（第 5 节）。我们最后总结了这项工作对电子旅游领域应用计算机视觉方法的研究的贡献，以及利用视觉目的地品牌的未来研究的想法（第 6 节）。

#psec(2, [背景])

Destination management includes the management of the mental image of the consumer when they think of the destination, promoting desirable attributes that achieve an intention to visit and differentiating the destination from others, which then becomes the destination brand.这一成功将增加目的地对潜在游客的吸引力\[1\]并提高目的地的经济盈利能力\[2\]。 Destination marketers have always wanted to understand the image that their target audience has of their destination (perceived image) and how to influence that image to be closer to the intended brand through their own marketing activities (projected image).随着网络、社交网络、移动和数码摄影的兴起，目的地的形象越来越少地由目的地自身的营销决定，而越来越多地由旅行者在 Facebook 和 Instagram 等平台上发布和消费的 UGC（用户生成内容）决定。 While marketers suffer a loss of control over the destination’s own branding, UGC also provides the opportunity to discover what the audience itself associates with the destination \[3\] and adapt marketing strategies to emphasize more strongly the positively seen aspects and mitigate negative aspects \[4\].Multiple studies have confirmed the increasingly important role of social media and UGC on travel inspiration and planning \[5–8\].虽然目的地品牌是线上和线下多种信息和消息来源的集合，但社交媒体和 UGC 发挥着重要作用。

L. Nixon Instagram 被认为是最具影响力的旅行社交网络1，特别是在千禧一代和 Z 世代中，“Instagram 吸引力”已成为旅行的标准。据说 Instagram 上发布的照片​​ 70% 与旅行相关2。 48% 的 Instagram 用户依靠在社交媒体平台上看到的图像和视频来做出旅行决策，35% 的用户使用该平台来发现新地点3。人们发现视觉内容是目的地图像形成的重要因素\[9\]，并通过社交网络上的全球公众共享照片而得到增强\[10\]。\[11\]和\[12\]都表明Instagram内容可以积极影响一个人对目的地的看法。因此，目的地营销需要包括创建和发布能够积极吸引潜在消费者注意力的图像和视频\[13\]。数码摄影的出现及其在网络上的全球传播引发了对在线目的地照片内容进行比较的研究，例如DMO 网站上的内容以及 Flickr 上的 UGC \[14, 15\]。旅游管理研究最近才开始探索图像共享社交网络在目的地营销中的使用\[16\]。然而，研究的局限性是需要手动注释每个图像并确保注释者之间的一致性。图像数据自动分析的不可访问性可以与文本进行比较，文本挖掘已经在自然语言处理中发展了数十年的成熟技术。在过去的十年中，由于通过具有多个处理层的神经网络（深度学习）实现了计算机视觉的新进展，这种情况发生了变化\[17\]。年复一年，新的架构在计算机视觉任务上带来了更好的准确度分数，通常以 ImageNet-1k 数据集（标记有 1000 个视觉类别的 120 万张照片）为基准4。At the time of writing, 9 of the 10 top models use the Transformers architecture.许多性能最佳的计算机视觉模型都是公开可用的，并且可以用于“迁移学习”\[18\]：模型使用大型通用图像数据集（例如 ImageNet-1k）进行预训练，然后使用新数据进行微调以实现更具体的任务。为了克服手动注释的局限性，电子旅游研究最近开始使用此类计算机视觉模型来自动注释更大的照片集。 \[19\]比较了游客对北京的看法，将35,356张游客照片分类为103个场景之一，然后使用ResNet101模型将其手动重新分类为11类。\[20\] 分析了 58,392 张位于香港的 Flickr 照片，比较了居民和游客之间感知的目的地图像，采用与 \[19\] 相同的方法。 \[21\] used the DenseNet161 model to identify 365 scenes in 531,629 photos of Jiangxi, then LDA to determine the five major tourism topics. \[22\]使用了InceptionV3

#psec(1, [Miller, C. “How Instagram Is Changing Travel”.在线提供。 https://www.nationalgeograp])

hic.com/travel/article/how-instagram-is-changing-travel, National Geographic, Jan 26, 2017 (last accessed 9 Sept 2022). 2 Delgado, A.“千禧一代正在跳过那些不‘适合在 Instagram 上发布’的旅游目的地”。在线提供。 https://www.cbsnews.com/news/millennials-are-skipping-out-on-travel-destinations-that-arent-instagrammable，哥伦比亚广播公司新闻，2018 年 7 月 20 日。（最后访问时间：2022 年 9 月 9 日）。

3 Rezab, J.“Instagram：旅游品牌的聚集地”可在线获取。 https://www.mediap ost.com/publications/article/263167/instagram-the-place-to-be-for-travel-brands.html。 Mediapost，2015 年 11 月 23 日。（上次访问日期：2022 年 9 月 9 日）。 4 “ImageNet 上的图像分类”，https://paperswithcode.com/sota/image-classification-onimagenet。评估首尔目的地形象的模型。他们使用了 39,157 张 Flickr 照片，这些照片被分为 858 个类别，然后分为 14 个类别。 \[23\] 使用 Google Cloud Vision API5 测量 Instagram 摄影呈现的奥地利目的地图像。平均每张图像返回 8-12 个标签（置信度阈值 \> = 0.5），并产生 5290 个唯一标签。然后将机器学习与文本标签结合使用，生成 15 个簇，并用最重要的相关标签进行标记，例如维也纳摄影与“随机旅行摄影”最相关，其次是“城市感受”、“历史视角”和“大教堂景观”。在该文献中，没有针对旅游领域（例如目的地摄影）专门训练的计算机视觉模型。相反，一个通用模型在广泛的视觉类别上进行训练（例如ImageNet 的 1000 个标签）已被用来注释一组旅游照片，随后的聚类步骤用于将大量的唯一标签减少为较小的一组特征。

#psec(3, [方法论])

先前对目的地摄影进行分类的方法之一是缺乏针对目的地视觉特征的一致词汇。这意味着不同的方法无法进行比较，甚至相同的方法也会为不同的目的地产生不同的集群标签集。电子旅游研究长期以来一直在考虑什么是衡量目的地形象或“一个人对目的地的信念、想法和印象的总和”的适当特征。 \[24\]。目的地图像的视觉或认知成分——该位置的心理图像\[25\]——与人们在搜索旅行相关信息时主动接触的目的地的物理方面有关\[26\]。目的地图像研究主要集中于通过一组有限的已消除歧义的属性来捕获和测量认知方面，这些属性被认为是人们对目的地的心理构造所共有的\[27\]。然而，对于这些不同的认知属性以及确定它们的研究方法尚未达成一致意见\[28\]。作者比较了文献中四项关键研究工作中使用的属性（基于 Google Scholar 提供的术语“目标图像”的引用数量）\[15, 29–31\]，并将它们排列成与视觉分类任务一致的列表。表 1 比较了这些作品的属性并列出了作者自己的列表（最右一列）。结果（18类）涵盖了过去研究中通过调查或专家启发确定的品牌属性；作者排除了气候/天气和旅游活动/设施，因为它们在视觉上过于通用。通过 18 个视觉类，我们准备了一个新的、特定的目的地摄影数据集，用于训练我们的视觉分类器。深度学习领域的文献反复强调了适当训练数据的重要性，无论要训练的神经网络的复杂性或能力如何（训练数据的不平衡导致了广泛报道的“人工智能偏差”案例）。毕竟，神经网络通过 5 个 Google Cloud Vision API 构建视觉类别的共同特征来学习视觉分类。 https://cloud.google.com/vision/。

L. Nixon 提出了多层，随着网络变得更深，从更简单的特征（线条等）到更复杂的特征（形状等）。现成的模型通常在 ImageNet 上进行训练，但 ImageNet 因其图像注释的质量而受到批评 \[32\]。我们使用代表目的地品牌的 18 个类别的训练数据集对现有模型进行微调。我们的训练数据是通过 Google 图片搜索收集的，结果是包含 4949 张照片的数据集（每类约 275 张照片，更多详细信息请参见 \[33\]）。表 1. 研究中使用的目的地图像的认知属性列表。

与深度学习领域的惯例一样，我们使用数据集的训练-测试分割 (80%/20%)，通过针对测试数据集的评估来改进多个周期（时期）内模型的训练。为了验证生成的模型并为不同实现的基准测试提供基础，我们还从 YFCC100M 数据集（1 亿张标记的 Flickr 照片）创建了一个新的地面实况数据集，使用匹配标签收集每类 100 张以前未见过的照片（总共 1800 张照片）。我们的初始分类器是根据在 ImageNet 上训练的 InceptionNetV2 模型进行微调的，在测试数据集上的准确度为 0.91，在地面实况数据集上的准确度为 0.75。然后，我们将此实现与其他模型的使用进行了比较，重点关注性能最佳的 Transformer 架构。 ViT-L/16 has the best test accuracy score to date (0.986) but almost perfect test accuracy can also be a consequence of overfitting (fine tuning the model so well on the training data that it performs much worse on new, unknown data) so we focus on the model with the best accuracy score on the ground truth data, which is BEiT-L (0.944) \[34\].

#psec(4, [结果])

Tourism destination marketers aim to align the perceived destination image of the consumer to their projected destination image (the image they want consumers to have of their destination according to their marketing strategy, i.e. their intended destination brand). \[15\] state in their paper that “DMOs need to know what images dominate the internet and whether these images are consistent with the information projected by the destination itself, so that they can reinforce positive images or counter unfavorable images, if necessary”. Instagram 是当今分享目的地图像最重要的视觉媒体。我们没有对数据集进行任何进一步的准备：我们保留了“现实世界”数据可能发生的潜在随机性。表 2. 选择的目的地、主题标签和下载的照片数量。 Bali \#balitravel, \#visitbali 1137 New Orleans \#onetimeinnola Marrakesh \#visitmarrakech Maldives \#visitmaldives 1045 Paris \#jetaimeparis Dubai \#visitdubai Bora Bora \#visit\_borabora 1258 New York \#itstimefornyc Dubrovnik \#lovedubrovnik The classifier labels each photo with a single visual class – a confidence score is calculated for all 18 classes and the class with the highest confidence is the chosen label as long as it crosses a threshold (after some heuristical testing, we chose 0.5).To provide a representation of the destination brand (based on the labels of all the photos), we can sum the number of photos labelled with each class. Since the number of photos differs for each destination, that sum is divided by the total number of photos from the destination to produce a part-to-whole ratio.这意味着现在可以跨目的地比较值。从数学上来说，代表 18 个视觉类别中每一个视觉类别的比率的 18 个数字的列表可以表示为一个向量。The resulting vector for Bali’s destination brand, for example, is: \[0.07124011 0.04309587 0.10202287 0.01319261 0.02022867 0.03605981 0.06068602 0.06508355 0.09146878 0.01055409 0.01319261 0.01055409 0.09234828 0.05013193 0.08531223 0.0351803 0.02726473 0.17238347\]。最高比例是

#psec(6, [Bloom, L.B.，“遗愿清单旅行：世界上 50 个最佳地点”。可用的])

在线的。 https://www.forbes.com/sites/laurabegleybloom/2019/09/04/bucket-list-travel-the-top50-places-in-the-world/（最后访问时间：2021 年 7 月 28 日）。

L. Nixon last number (in 18th position) which is the value for the visual class of water, followed by the third number which is the visual class of beach.然而，巴厘岛的目的地品牌与其他目的地品牌相比如何呢？可以对向量进行数学比较和操作。余弦相似度是一种常见的算法选择，用于测量两个向量之间的角度。两个向量之间的角度越接近，它们的特征（值）分布就越相似。表 3 显示了四个选定目的地对（新奥尔良、纽约、马尔代夫、波拉波拉岛）之间的余弦相似度。两个最相似的目的地是马尔代夫和波拉波拉岛 (0.99)，最不相似的目的地是新奥尔良和波拉波拉岛 (0.2)。表 3. 所选目的地对之间的余弦相似度。 NORL NYC MAL BOR NORL X 0.79 0.25 0.2 NYC 0.79 X 0.51 0.47 MAL 0.25 0.51 X 0.99 BOR 0.2 0.47 0.99 X To have a visualisation of all nine destinations according to their overall destination brand, we need to do dimensionality reduction. We use the t-Distributed Stochastic Neighbor Embedding (t-SNE) which approximates the distances between multidimensional objects inside a lower dimensional space.使用 sklearn Python 库，我们将代表目的地品牌的 18 维向量减少为二维，并将它们绘制在散点图上（图 1，由 matplotlib、mpl\_toolkits 和 pylab Python 库创建。t-SNE 算法，困惑度 = 5）。虽然维度的减少掩盖了不同目的地的个别特征（视觉类别）或多或少相似的复杂性，但可以看出马尔代夫和波拉波拉岛在 2D 空间的一个角落彼此最接近，而纽约和新奥尔良在对角形成一对。这两对是彼此距离最远的两对，即最不相似，这符合我们的余弦相似度测量（表 3）。这种可视化显示了数据中的潜在特征，即目的地品牌中以前未知的相似性。例如，马拉喀什和巴厘岛彼此接近，通过矢量减法来找出差异，表明住宿和娱乐在其品牌中都有相似的存在。为了探索特定品牌属性的目的地，我们可以选择视觉类别的子集。我们使用三个类的集合，因为三维数据比其他维度更容易可视化和理解： • 海滩、树木和水的三个维度代表“海滨”品牌。 • 娱乐、美食、商店市场三个维度代表“旅游服务”品牌。 • 历史建筑、现代建筑、道路交通三个维度代表“城市”品牌。

#figimg(1, [目的地品牌向量的 2D 可视化。], "figures/p23_f1.svg", width: 94%)

图 2（由 matplotlib、mpl\_toolkits 和 pylab Python 库创建）显示了目的地的海滨品牌。我们清楚地看到波拉波拉岛和马尔代夫拥有最强的品牌（在右手边一个在另一个之上）。巴厘岛和杜布罗夫尼克与水的品牌联系同样强烈，但与海滩的联系较弱。其余目的地的海滨品牌效应较弱，只有纽约和迪拜与水的联系略高于其他目的地。

#figimg(2, [“海滨”品牌目的地品牌矢量的 3D 图 图 3 显示了目的地的旅游服务品牌。波拉波拉岛和马尔代夫最不注重这些服务，即该品牌更多的是关于放松。杜布罗夫尼克、巴黎和迪拜 UGC 非常注重美食。巴厘岛和马拉喀什在所有三个维度上都非常平衡，马拉喀什与商店和市场的联系更紧密。纽约在娱乐和美食方面拥有最强大的品牌，但新奥尔良在整体上拥有最强大的旅游服务品牌，特别是从商店和市场的角度来看。], "figures/p23_f2.png", width: 94%)

L. Nixon 图 3. “旅游服务”品牌的目的地品牌向量 3D 图 图 4 显示了目的地的城市品牌。马尔代夫、波拉波拉岛和马拉喀什的城市品牌最少。新奥尔良、纽约和迪拜是与现代建筑和道路/交通有着密切联系的最城市化的目的地。巴黎与历史建筑的联系最为紧密。有趣的是，杜布罗夫尼克和巴厘岛的品牌暗示着低度城市化，但有一个强大的维度：杜布罗夫尼克的历史建筑和巴厘岛的道路和交通。后者表明，虽然巴厘岛也是一个“海滨”目的地，但它比马尔代夫和波拉波拉岛更具城市形象。

#figimg(4, [“城市”品牌目的地品牌向量的 3D 图], "figures/p23_f4.svg", width: 94%)

#psec(5, [讨论])

Our explanatory study has shown how the visual classifier can be used to extract a destination brand from image data, in this case Instagram UGC photography.结果表明，这是一种准确的方法，可以深入了解如何以视觉方式向消费者（实际上是该目的地的目标受众）呈现目的地。 UGC 对于目的地营销人员尤其重要，因为游客使用摄影来捕捉他们的体验中目的地最显着的属性 \[35\]。一组来自目的地的照片可以被视为游客感知的目的地形象的具体化\[36\]，因此是构建现有目的地品牌的有效数据源\[37\]。对于营销人员来说，这个目的地品牌可以用来确定他们的营销成功（他们的品牌有多少反映在 UGC 图像中）。将 UGC 品牌与 DMO 的预期品牌进行比较，可以帮助识别品牌策略中未包含但在访客摄影中重点关注的理想方面，以及可能需要通过调整营销策略来缓解的不良方面。例如，巴厘岛 UGC 显示的城市基础设施（道路和交通）似乎超出了预期，而海滩的代表性不足。当然，巴厘岛可能不希望像马尔代夫那样仅仅被视为海滩和水上目的地。另一方面，新奥尔良——一个拥有强大娱乐品牌的目的地——在购物和美食属性方面也有显着的 UGC 表现，这可能向 DMO 表明其营销活动应重点关注的新方面。最后，目的地可以识别向同一受众展示类似品牌的其他目的地，建议其社交媒体营销的目标机会（即访问过 X 的人可能也想访问……），例如马拉喀什和巴厘岛在某些方面呈现出相似的品牌。

#psec(6, [结论])

本文介绍了我们的视觉分类器，专门针对目的地摄影进行训练和微调，将照片分类为 18 个品牌属性之一。由于每个分类任务都使用同一组视觉类别，因此这种方法可用于比较不同的目的地品牌，甚至可以跟踪目的地品牌随时间或跨平台的变化。我们当前的版本使用 BEiT-L Transformer 架构，在前所未见的 Flickr 照片上获得了 94% 的准确率。它可在 HuggingFace 平台7上使用，可以通过 Web 界面对单张照片进行分类，或通过 API 对较大的照片集进行分类。我们的地面实况数据可在 Google Drive8 上供其他想要对其视觉分类器进行基准测试的人使用。我们相信目的地营销人员和其他旅游利益相关者将从视觉 UGC 中提取目的地品牌的分类器中受益。正如文本挖掘长期以来帮助营销人员通过分析博客和评论来了解游客与目的地的关联一样，视觉分类使营销人员可以通过分析游客的摄影来获得对游客目的地更重要方面的同等见解。

L. Nixon 品牌与其他营销成功指标，例如社交媒体参与度、访客数量或过夜住宿。我们希望未来的研究能够以目的地品牌的衡量为起点，提出诸如“我的品牌与竞争对手不同吗？”等基本问题。或者“什么是最佳的品牌推广，可以最大限度地提高我的营销成功率并吸引访客？”。

#include "refs/p28.typ"
