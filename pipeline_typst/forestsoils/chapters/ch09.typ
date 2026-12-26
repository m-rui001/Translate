#import "../template.typ": *

#chapter-title[第 9 章　土壤制图、监测与评估]

#author-line[Mark J. Kimsey, Larry E. Laing, Sarah M. Anderson, Jeff Bruggink, Steve Campbell, David Diamond, Grant M. Domke, James Gries, Scott M. Holub, Gregory Nowacki, Deborah S. Page-Dumroese, Charles H. (Hobie) Perry, Lindsey E. Rustad, Kyle Stephens, and Robert Vaughan]

#affil-block(("M. J. Kimsey（*） 爱达荷大学自然资源学院，美国爱达荷州莫斯科市，电子邮箱：kimsey@uidaho.edu", "L. E. Laing 美国农业部林务局森林管理、牧场管理与植被生态处，美国华盛顿特区", "S. M. Anderson 美国农业部林务局森林管理、牧场管理与植被生态处，美国华盛顿特区", "J. Bruggink 美国农业部林务局山间地区，美国犹他州奥格登市", "S. Campbell 美国农业部自然资源保护局西部国家中心，美国俄勒冈州波特兰市", "D. Diamond 大黄石协调委员会，美国蒙大拿州博兹曼市", "G. M. Domke · C. H.（Hobie）Perry 美国农业部林务局北部研究站，美国明尼苏达州圣保罗市", "J. Gries 美国农业部林务局东部地区，美国威斯康星州密尔沃基", "S. M. Holub Weyerhaeuser公司，美国俄勒冈州斯普林菲尔德市", "G. Nowacki 美国农业部林务局东部地区，美国威斯康星州密尔沃基市", "D. S. Page-Dumroese USDA林务局落基山研究站，Moscow，ID，USA", "L. E. Rustad 美国农业部林务局北部研究站生态系统变化研究中心，美国新罕布什尔州达勒姆市", "K. Stephens 美国农业部自然资源保护局，美国俄勒冈州波特兰市", "R. Vaughan 美国农业部林务局地理空间技术应用中心，美国犹他州盐湖城市",))

== 引言

土壤是一种不可再生资源，支撑着广泛的生态系统功能。这些功能的范畴取决于地球上特定地点土壤的性质与特性。自19世纪土壤学发展以来，人们对更优质土壤信息的需求不断增长。近年来的这种关注源于人们日益认识到理解土壤特性所带来的生态、经济和社会效益，以及这种知识对于实现农业、放牧、林业和其他土地利用管理目标的价值。土壤调查是积累土壤数据和绘制各种土壤类型分布范围的一种方法。联邦政府一直是美国土壤调查的长期唯一赞助者。Helms等（2008）对这些调查的历史进行了详尽的记录和阐述。土壤调查描述土壤的水平属性（如土系）和垂直属性（如土层深度）。土壤制图有助于评估土壤发育和特性随地质、气候、地形和植被而发生的空间变异。对土壤进行广泛采样并结合其他属性（如森林或牧场组成），可以提供有针对性的估计，并增进对土壤与植被生长、死亡率和碳储量之间联系的理解（O’Neill et al. 2005）（专栏 9.1）。因此，土壤并非独立于生物地球物理环境和气候，而是这些变量的产物。对土壤功能和过程（如侵蚀、潜在植被生长）的管理解释，以及土壤与潜在植被的关系，是利用土壤图编制现状植被图的一个关键要素。美国农业部自然资源保护局（USDA NRCS）将生态立地定义为在相似管理和干扰制度下支撑相似植物群落的生物地球物理环境，且每种生态立地类型都是独特的（见 USDA NRCS 2012）。在这方面，它们类似于美国农业部林务局在其生态区、土地类型和立地类型等级分类中所使用的生态立地类型和立地类型相概念（ECOMAP 1993）。

#boxhead[专栏 9.1 案例研究：利用土壤图进行美国南部的植被分类与管理。]

全州范围的数字土壤图是得克萨斯州和俄克拉何马州以相对精细分辨率绘制生态系统图的关键输入数据，堪萨斯州和内布拉斯加州也在开展类似工作（Diamond and Elliott 2015）。生态系统代表单个或成组的共位植物群落（见 NatureServe 2019）。

在得克萨斯州和俄克拉何马州，数字土壤调查地理（SSURGO）数据集与卫星遥感土地覆盖数据相交，生成了相对精细分辨率（10 m）的现状植被图（专栏图 9.1）。借助立地类型描述（见 USDA NRCS n.d.）所提供的信息，利用相似生态立地类型的组合来推断现状植被（专栏图 9.2）。基于土壤图推断了杂草类和入侵性植被类型的分布位置与范围。例如，草原土壤上的常绿林和林地土地覆盖被归类为“杂草性东部红柏林地与森林”（专栏图 9.3）。

对于得克萨斯州的国有林和草地，可以获得关于植物群落与土壤和地貌关系的更多信息，这些数据被用于绘制生态土地类型和土地类型相图（图框9.4）（Diamond and Elliott 2010; Van Kley et al. 2007）。这些图件经过改进和修改，可作为森林经营和规划的指南。例如，绘制了潜在的长叶松（Pinus palustris）恢复区域的位置图（图框9.5）。

使土壤图能够用于植被制图和管理方案确定的关键要素，是将土壤与生态立地或生态土地类型概念明确联系起来。管理措施（如木材采伐、放牧）对同一植物群落产生的影响会因其处于不同土壤和生态立地而有所不同。因此，在得克萨斯州东南部重新种植长叶松，最有可能在曾经支持（持续存在）长叶松群落的土壤和地球物理环境中取得成功。在任何给定树种上，在沙土与黏土上、或在陡坡与平地上进行采伐和种植，数十年后可能导致不同的未来木材蓄积量，甚至可能形成不同的植物群落类型。因此，土壤管理可被视为与植物群落管理不可分割，而关于土壤（生态立地）的知识将为适当的管理选项和预期提供依据。

#boxhead[图框9.1基于土壤和坡度百分比的差异，为得克萨斯州和俄克拉何马州的交叉林区（Crosstimbers）绘制了六种不同的落叶林生态系统类型。（来源：土壤数据来自NRCS SSURGO图；土地覆盖来自卫星遥感）]

#boxhead[专栏9.1（续）]

#boxhead[图框9.2生态分类系统（ECS）土地类型相（LTP）概念的发展及用于绘制这些概念模型的建模数据概述。土壤图是该过程的关键组成部分]

#boxhead[图框9.3通过参考土壤调查地理（SSURGO）数据集中记录的历史植被生态立地描述，在俄克拉何马州佩恩县绘制了杂草（入侵）落叶群落类型（绿色所示）和东部红柏（Juniperus virginiana）群落类型（红色所示）。俄克拉何马州斯蒂尔沃特（左上）和库欣（右下）的城市土地覆盖以灰色显示]

（续）水文功能综合了这些因素，并为土地利用的限制和机遇提供了指标。

#boxhead[专栏9.1（续）]

#boxhead[图框9.4用于生态分类系统（ECS）土地类型相（LTP）概念建模和制图的主要数据图层。通过野外采样定义的38种LTP概念类型中有29种被绘制成图。（SSURGO=土壤调查地理数据库；DEM=数字高程模型）]

#boxhead[图框9.5得克萨斯州东南部四个国有林单元（黑色轮廓）周边区域的生态土地类型。每种颜色代表基于土壤和地貌的独特生态立地类型。例如，棕褐色、黄色和橄榄色表示历史上曾出现长叶松（Pinus palustris）群落的立地类型，并指示该群落类型可恢复的潜在位置]

在早期的土壤制图工作中，纸质平面图是通过将野外调查获得的信息与利用立体镜获取的航空影像信息相结合而制作的。后来，这些地图经过了地理配准并转换为数字数据产品。现代技术则涉及更精确的地理配准、利用来自遥感或地面测量的数字高程模型，以及纳入植被图，这些有助于在多种尺度上提供更详细的制图。

起初，美国的土壤调查工作集中于农田，因为在那里理解和管理与作物生产相关的土壤的需求最为迫切。随着时间的推移，联邦和州管理的森林与牧场也得到了制图。后者的工作更加重视植物群落与景观位置及土壤特征的关系，并将精细分辨率的单元归入空间嵌套的等级体系中（Schoeneberger et al. 2012）。早期的土壤制图通常以1:24,000的比例尺进行（例如，图上1 cm = 地面24,000 cm），尽管一些荒地的制图采用了较粗的比例尺（例如1:63,360）。土壤调查现在通常可以在线获取，并可通过诸如Web Soil Survey（https://websoilsurvey.sc.egov.usda.gov/）等门户网站访问，这是一个由美国农业部自然资源保护局（USDA NRCS）开发的基于Web的土壤属性制图程序。

美国农业部自然资源保护局（USDA NRCS）和美国农业部林务局（以下简称林务局）采用不同的多尺度方法来获取土壤信息并提供背景信息。每个机构都有空间嵌套的多分辨率制图系统，但这些系统在美国全国范围内并不统一完整。USDA NRCS的产品最常聚焦于土壤，而林务局则明确将土壤和植被作为一个综合单元一起考虑进行制图（例如，陆地生态单元调查（TEUI）；https://www.fs.fed.us/soils/teui.shtml）。随着制图重点转向全土地背景（见框9.2），两个机构都在朝着更加综合的产品方向发展，这些产品利用生态的、空间嵌套的和多分辨率的背景。差异所在之处与两个机构之间不同的政策和管理需求有关。

未来，土壤制图很可能与更多生态变量相结合，并将更加重视预测土壤对气候变化的响应及其对农业、牧场和森林管理、湿地以及许多相关生态服务的后续影响。土壤及其相关立地特征将被用于预测水分平衡和温度的变化，包括植被群落对气候变化的潜在响应。土壤相关信息的各种尺度将得到更多利用。例如，土地类型关联（见第8章）在森林规划中用于归并更精细分辨率的综合土壤和植被单元，并提供生态背景以评估生态完整性并框定管理的期望状态。反过来，土壤及相关数据的较粗尺度分组可用于支持更大尺度的规划（例如，跨国家森林边界）。

由于生态系统在多种空间和时间尺度上处于永久变化的状态，遥感在数字化探测植被类型和覆盖量随时间的变化方面发挥着关键作用（Coppin et al. 2004）。这些数据可用于确定高程和植被格局，并提高土壤及相关生态制图产品的一致性、准确性和精度。利用遥感数据进行地貌建模可在多个空间分辨率上完成，并能在各种尺度上提供新的见解，这在评估土地利用和野火对诸如坡面稳定性等因素的影响时尤为有用。计算机硬件和软件的能力与效率将不断提升，从而确保更高质量的数据分析并提高用户的可获取性。

当置于生态背景中时，土壤有助于为管理活动或自然扰动之后的未来监测与评估提供基线。根据《牛津词典》，监测某事物意味着“在一段时间内观察并检查（某事物）的进展或质量；使其处于系统性审查之下”，而评估则被定义为“对某事物的性质、质量或能力的评价或估计”。监测是对状况随时间的系统性观察和记录，而评估则综合监测数据以服务于决策和规划。

在监测过程中，土壤状况随时间被系统地测量，以评估土壤特性的变化。有时这些变化是直接而明显的，而在其他情况下则是推断得出的。例如，北美长期土壤生产力（LTSP）研究——一项涉及林务局和全球合作伙伴的计划——的目标之一，是监测土壤压实和有机质去除的一次性脉冲变化对树木生长与健康、土壤恢复以及一系列生态背景下生态功能变化的影响（Ponder et al. 2012）。其目的是验证土壤监测工作，并评估与土壤扰动相关的生产力变化，特别是那些被认为有害的变化（即土壤功能恢复缓慢）。此外，林务局森林清查与分析（FIA）计划开展的土壤采样是作为“再测量”进行的，这有助于相对于初始立地特征数据检测时空变化。还存在其他选择，可促进在林务局实验林与牧场系统（EFR）、长期生态研究（LTER）网络、NRCS自然资源清查、国家生态观测网络（NEON）以及国家公园管理局清查与监测网络范围内开展强化土壤监测。此外，国家土壤监测网络可与各种国际土壤监测网络相链接，为时空观测到的变化提供全球背景（见框 9.3）。

#tbl("tBox9_2", "框 9.2　土壤清查产品与交付机制", block(width: 100%)[
#table(
  columns: (1.3fr, 3.1fr, 0.95fr, 0.55fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.1pt, "产品")], [#text(weight: "bold", size: 7.1pt, "描述")], [#text(weight: "bold", size: 7.1pt, "交付系统")], [#text(weight: "bold", size: 7.1pt, "机构a")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.1pt, "土壤调查地理（SSURGO）数据库")], [#text(size: 7.1pt, "国家合作土壤调查的旗舰产品。包含过去118年间收集的经实地验证的表格和空间土壤信息，已汇编为统一的数字标准。数据开发比例尺范围为1:12,000至1:63,360，但主要以1:24,000比例尺开发。适用于美国本土大部分地区以及由USDA NRCS服务的领地、联邦和岛屿国家。阿拉斯加有有限的SSURGO数据。")], [#text(size: 7.1pt, "网络土壤调查 土壤数据访问 地理空间网关")], [#text(size: 7.1pt, "NRCS")],
  [#text(size: 7.1pt, "州土壤地理（STATSGO2）数据库")], [#text(size: 7.1pt, "美国及其岛屿领地的国家合作土壤调查（NCSS）通用土壤图。一项基础广泛的清查成果，在美国本土、夏威夷、波多黎各和维尔京群岛以1:250,000比例尺制图，在阿拉斯加以1:1,000,000比例尺制图。是唯一覆盖美国及其岛屿领地所有区域的NCSS产品。专为涵盖州、区域和多州范围的广泛规划与管理用途而设计。美国通用土壤图由通用土壤组合单元组成，并作为空间和表格数据集进行维护和分发。")], [#text(size: 7.1pt, "网络土壤调查 土壤数据访问 地理空间网关")], [#text(size: 7.1pt, "NRCS")],
  [#text(size: 7.1pt, "网格化土壤调查图形（gSSURGO）数据库")], [#text(size: 7.1pt, "SSURGO的栅格化版本，以Environmental Systems Research Institute, Inc.（ESRI®）文件地理数据库格式交付。文件地理数据库比传统SSURGO产品具有存储更多数据和更大空间范围的能力。这使得可以按州甚至美国本土（CONUS）图幅提供这些数据。gSSURGO数据库包含SSURGO中所有原始土壤属性表。所有空间数据存储在 geodatabase 内部，而非外部作为单独的 shapefile。")], [#text(size: 7.1pt, "地理空间网关")], [#text(size: 7.1pt, "NRCS")],
  [#text(size: 7.1pt, "栅格组分图")], [#text(size: 7.1pt, "针对美国少数选定区域的基于组分的土壤清单，以栅格产品形式提供，格式与 gSSURGO 相同。这一相对较新的产品目前覆盖范围有限，但预计在未来几年将会扩大。")], [#text(size: 7.1pt, "地理空间网关")], [#text(size: 7.1pt, "NRCS")],
  [#text(size: 7.1pt, "国家合作土壤调查（NCSS）土壤表征数据库")], [#text(size: 7.1pt, "包含来自 NCSS Kellogg 土壤调查实验室及合作实验室的土壤表征数据（实验室数据）。数据可查询、查看并下载为逗号分隔的文本文件。另有两个文件可供下载：一个包含几乎所有实验室分析结果的 NCSS Microsoft Access 数据库，以及一个包含采样点位置的对应 ESRI® 文件地理数据库。")], [#text(size: 7.1pt, "NCSS 表征数据库")], [#text(size: 7.1pt, "NRCS")],
  [#text(size: 7.1pt, "森林资源清查与分析（FIA）")], [#text(size: 7.1pt, "FIA 报告全国所有所有权类型森林资源的状况与趋势。收集的信息包括林地面积及其位置；树木的物种、大小和健康状况；以及树木总生长量、死亡率和因采伐及土地利用变化导致的移除量。林务局通过将周期性调查改为年度调查，显著增强了 FIA 计划。数据收集范围也已扩大，在部分样地上纳入了土壤、林下植被、树冠状况、粗木质残体以及作为空气质量和气候指示物的地衣群落。通过增强分析和发布基础数据及信息以及基于数据衍生的知识产品的能力，现在可以更容易地获取更多信息。")], [#text(size: 7.1pt, "FIA 数据超市")], [#text(size: 7.1pt, "USFS")],
  [#text(size: 7.1pt, "土壤资源清单（SRI）与土地系统清单（LSI）")], [#text(size: 7.1pt, "土地系统清单和土壤资源清单基于 20 世纪 70 年代和 80 年代林务局的指导方针，旨在提供满足管理需求的土地基础综合清单。土地系统清单是一项制图工作，侧重于基于地质、地貌、土壤和植被的综合生态清单；大部分制图集中在山地地区的爱达荷州。该制图旨在与国家生态单元等级体系相衔接。这些制图工作通常在宏观尺度上由地质和地貌界定，并在局部尺度上由土壤和植被细化。在太平洋西北地区完成的部分 SRI 描述了土壤特征并对给定区域的土壤进行分类，绘制了土壤的边界和空间格局，并对土壤行为做出预测。LSI 和 SRI 清单的数据和描述性信息可在林务局地区级、国家森林级和林区办公室获取。")], [#text(size: 7.1pt, "林务局区域办公室、森林办公室及林区")], [#text(size: 7.1pt, "USFS")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#tbl-note[USFS，美国农业部林务局；NRCS，美国农业部自然资源保护局]

评估旨在描述和量化与干扰相关的土壤影响，无论干扰原因为何。随时间重复进行的评估提供了一个监测框架，用以测量恢复速率。这一评估—监测连续体提供了与严重干扰程度相关的量度和解释，这些干扰会损害受森林和牧场管理活动影响区域（如木材销售单元、牧场配额草地或燃料处理区）的土壤生产力和立地可持续性。林务局、土地管理局（BLM）及其他机构已制定了土壤干扰采样指南，以帮助数据收集和最佳管理实践。许多评估是在更精细的尺度上进行的（例如设备造成的土壤车辙），并倾向于关注对土壤特性的特定影响（例如土壤压实导致的水分入渗减少）以及这些变化对生态系统或农业服务产生的后果。其他评估，如林务局的陆地状况评估和可变宽度河岸模型，则查明与不同景观及其相关土壤/植被格局有关的状况，以帮助评估生态系统健康和生产力（Abood et al. 2012）。

#tbl("tBox9_3", "框 9.3　土壤监测网络示例", block(width: 100%)[
#table(
  columns: (1.25fr, 0.55fr, 0.65fr, 0.55fr, 0.55fr, 1.6fr, 1.1fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.1pt, "网络名称")], [#text(weight: "bold", size: 7.1pt, "缩写")], [#text(weight: "bold", size: 7.1pt, "主要机构a")], [#text(weight: "bold", size: 7.1pt, "站点数量")], [#text(weight: "bold", size: 7.1pt, "建立年份")], [#text(weight: "bold", size: 7.1pt, "重点")], [#text(weight: "bold", size: 7.1pt, "网址")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  table.cell(colspan: 7, align: left)[#text(weight: "bold", size: 7.1pt, "综合研究计划")],
  [#text(size: 7.1pt, "实验林与牧场")], [#text(size: 7.1pt, "EFR")], [#text(size: 7.1pt, "USFS")], [#text(size: 7.1pt, "80")], [#text(size: 7.1pt, "1909")], [#text(size: 7.1pt, "森林、牧场和流域：管理和恢复样地；表征植物和动物群落；观测和解释长期环境变化")], [#text(size: 7.1pt, "https://www.fs.fed.us/research/efr/")],
  [#text(size: 7.1pt, "长期生态研究")], [#text(size: 7.1pt, "LTER")], [#text(size: 7.1pt, "NSF")], [#text(size: 7.1pt, "26")], [#text(size: 7.1pt, "1876")], [#text(size: 7.1pt, "自然系统：研究长期和大尺度现象对不同生态系统的影响")], [#text(size: 7.1pt, "https://lternet.edu/")],
  [#text(size: 7.1pt, "国家生态观测网络")], [#text(size: 7.1pt, "NEON")], [#text(size: 7.1pt, "NSF")], [#text(size: 7.1pt, "81")], [#text(size: 7.1pt, "2015")], [#text(size: 7.1pt, "自然陆地与水生系统：测量环境变化的原因与效应")], [#text(size: 7.1pt, "http://www.neonscience.org/")],
  [#text(size: 7.1pt, "国家关键带观测站网络")], [#text(size: 7.1pt, "CZO")], [#text(size: 7.1pt, "NSF")], [#text(size: 7.1pt, "10")], [#text(size: 7.1pt, "2007")], [#text(size: 7.1pt, "自然、未受干扰系统：研究化学、物理和生物过程如何相互联系")], [#text(size: 7.1pt, "http://criticalzone.org/national/")],
  [#text(size: 7.1pt, "生物野外站组织")], [#text(size: 7.1pt, "OBFS")], [#text(size: 7.1pt, "多种")], [#text(size: 7.1pt, "241")], [#text(size: 7.1pt, "1963")], [#text(size: 7.1pt, "理解各个尺度上的自然过程")], [#text(size: 7.1pt, "http://www.obfs.org/")],
  table.cell(colspan: 7, align: left)[#text(weight: "bold", size: 7.1pt, "定向研究网络")],
  [#text(size: 7.1pt, "森林资源清查与分析")], [#text(size: 7.1pt, "FIA")], [#text(size: 7.1pt, "USFS")], [#text(size: 7.1pt, "每6000英亩1个")], [#text(size: 7.1pt, "1930")], [#text(size: 7.1pt, "美国森林")], [#text(size: 7.1pt, "https://www.fia.fs.fed.us/")],
  [#text(size: 7.1pt, "土壤气候与分析网络")], [#text(size: 7.1pt, "SCAN")], [#text(size: 7.1pt, "NRCS")], [#text(size: 7.1pt, "219")], [#text(size: 7.1pt, "1991")], [#text(size: 7.1pt, "农业区")], [#text(size: 7.1pt, "https://www.wcc.nrcs.usda.gov/scan/")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

#tbl-note[a USFS 美国林务局，NSF 美国国家科学基金会，NRCS 美国农业部自然资源保护局]

== 土壤制图

=== 历史背景

美国土壤清查工作自 1899 年就已开始，当时新成立的农业土壤司首任司长 Milton Whitney 博士启动了马里兰州和康涅狄格州烟草（Nicotiana tabacum）农田的调查。最初，大多数土壤调查集中于耕地，因为早期土壤制图的目标是更好地了解土壤化学性质及其对作物生产的影响。在过去的 118 年里，情况发生了很大变化，土壤清查的目标已大大扩展，现在包括水土保持、木材生产、放牧、野生动物栖息地、贝类栖息地、休闲、空气质量、灾害响应、土地利用规划和生态系统管理。此外，土壤清查不再属于早已撤销的农业土壤司的职权范围，而是由国家合作土壤调查（NCSS）负责，这是一个由联邦、区域、州和地方机构以及私营实体和机构组成的全国性伙伴关系。土壤科学司是美国农业部自然资源保护局（USDA NRCS）的一个下属部门，是唯一负责清查所有土地土壤的机构，因此它是 NCSS 的主要合作伙伴之一。为实现当代土壤清查目标，NCSS 项目涵盖美国所有土地，包括湿地、林地、牧场和城市地区（表 9.1）。

早期的土壤科学家是其领域的先驱，因此遇到了许多挑战。他们面临的最大问题之一是缺乏基础图层，如地形图、航空影像或其他资源清单。随着20世纪20年代商业航空的出现，航空摄影变得越来越普及，并被纳入土壤调查流程。1931年，密歇根州首次使用了立体镜，这是在观察和划分地貌能力方面的一次变革性技术飞跃。立体镜的使用价值极高，直到21世纪初至中期地理信息系统（GIS）被广泛采用后，它们才逐渐被淘汰。如今，几乎所有土壤科学家都接受过GIS使用培训，知道如何为编制预编图和最终出版多边形图层而显示、创建和操作数字基础图层。

#tbl("t9_1", "表 9.1 SSURGO 制图的美国本土（CONUS）不同土地类别的公顷数", block(width: 100%)[
#table(
  columns: (0.9fr, 1.1fr, 2.8fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 8.0pt, "类别")], [#text(weight: "bold", size: 8.0pt, "CONUS 中 SSURGO 制图的公顷数")], [#text(weight: "bold", size: 8.0pt, "描述")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 8.0pt, "牧场")], [#text(size: 8.0pt, "262 396 147")], [#text(size: 8.0pt, "包括国家土地覆盖数据集中识别为草地/草本或灌木/灌丛的所有区域。")],
  [#text(size: 8.0pt, "森林")], [#text(size: 8.0pt, "175 809 364")], [#text(size: 8.0pt, "包括国家土地覆盖数据集中识别为落叶林、常绿林或混交林的所有区域。")],
  [#text(size: 8.0pt, "城市")], [#text(size: 8.0pt, "44 154 084")], [#text(size: 8.0pt, "包括国家土地覆盖数据集中识别为开发开阔地、低强度开发、中强度开发和高强度开发的所有区域。SSURGO 数据在制图单元概念中并不总是识别城市土地，而是将其识别为原生未扰动土壤。")],
  [#text(size: 8.0pt, "湿地")], [#text(size: 8.0pt, "39 313 672")], [#text(size: 8.0pt, "包括国家土地覆盖数据集中识别为木本湿地或挺水草本湿地的所有区域。")],
  [#text(size: 8.0pt, "裸地")], [#text(size: 8.0pt, "7 559 042")], [#text(size: 8.0pt, "包括国家土地覆盖数据集中识别为裸地（岩石/沙/黏土）的所有区域。")],
  [#text(size: 8.0pt, "多年冰/雪")], [#text(size: 8.0pt, "87 924")], [#text(size: 8.0pt, "包括国家土地覆被数据集中确定为多年冰/雪的所有区域。")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

随着数字土壤制图技术的快速发展，土壤调查的下一个主要阶段正在进行中。过去118年间，美国大部分地区已完成土壤清查，但许多地区仍缺乏高质量数据。预计随着数字土壤制图（DSM）被纳入NCSS计划，这些土地的土壤清查将以更快的速度生成。例如，2011年，NRCS土壤调查地理（SSURGO）计划在佛蒙特州埃塞克斯县（土壤调查区VT009）发布了其首个经认证的DSM制图成果。随后，佛罗里达州、明尼苏达州、北达科他州、得克萨斯州、华盛顿州、怀俄明州和犹他州迅速开展了DSM或DSM辅助的土壤调查。尽管NRCS正在推进DSM土壤制图，但该技术在林务局土地上的应用一直有限。DSM在林务局土地上最成功的应用是NRCS与林务局的一项联合工作，涵盖东北区苏必利尔国家森林边界水域独木舟区荒野内的土壤调查区MN613。这项协作工作汇集了多个机构的土壤科学家，采用了多种建模方法以及由LiDAR（激光探测与测距）方法获得的高分辨率地形数据，生成了由DSM生成的土壤制图单元栅格图和相关的多边形矢量图（图 9.1）。其他DSM制图工作仍在进行中，包括林务局北部区火山灰覆盖层的制图，这一土壤特征因其高持水能力，在缓解夏末植物干旱胁迫方面发挥着关键作用。

在过去118年中，土壤信息的管理、存储与传递方法也不断发展演变。土壤调查通常以县为单位开展，并高度重视跨政治边界的信息匹配与关联。联邦土地管理区域，如国家森林、国家公园或土地管理局（BLM）辖区，也被用来替代县界，尤其是在西部各州。每个调查区域都手工编写并印刷了纸质手稿。这些报告包含土壤图（通常叠加在正射校正航空影像之上），以及关于土壤性质和解释的数据表。1972年，土壤调查项目进入计算机时代，表格信息开始存储于爱荷华州立大学的一个主机国家数据库中。20世纪90年代，土壤图被转换为数字格式，并创建了第一版土壤调查地理（SSURGO）数据库（图 9.2）。2003年，Web Soil Survey 程序发布，使用户能够通过互联网轻松交互并获取土壤信息（Soil Survey Staff 2017）。在持续改进并开发新工具和新产品的同时，NCSS 土壤调查项目也着力解决满足未来需求所必需的产品与服务的形式和功能问题。从根本上说，这一过程评估 NCSS 合作组织如何收集、开发、管理和传递土壤信息。这一转型过程往往需要组织运作的文化转变，以及 NCSS 标准的变更，而这一过程需要时间、相当的前瞻性和机构间的合作。

#fig("9.1", "/figures/fig_9_1.png", [图 9.1边界水域独木舟区荒野、苏必利尔国家森林（MN613；明尼苏达州圣路易斯县，Crane Lake 部分）的土壤调查地理（SSURGO）土壤图：(a) 美国农业部自然资源保护局（USDA NRCS）SSURGO 组分级别栅格（10 m）土壤调查图，其中每个像元代表一个单独的土壤制图单元组分；(b) 叠加在栅格土壤制图单元组分图之上的 SSURGO 土壤制图单元多边形], width: 15.80cm)

#fig("9.2", "/figures/fig_9_2.png", [图 9.2美国及其岛屿领地的土壤调查地理（SSURGO）制图现状], width: 15.80cm)

=== 方法

=== 传统土壤制图

传统土壤图通常以 1:24,000 比例尺（或更粗比例尺）生成。这一比例尺可能使土壤制图人员无法在空间上 delineate 在更精细制图比例尺下出现的不同土壤特征，这些特征往往是地形要素（如坡度或坡向）变化的结果。因此，制图人员依赖组分制图。组分制图创建的单个制图单元图斑由一种以上的土壤类型组成，特定土壤类型的位置在属性数据中描述，但未在空间数据中表示。例如，一个名为“Alpha-Beta 复合体，3%至20%坡度”的单个土壤制图单元。该制图单元包含两种主要土壤，即 Alpha 和 Beta，称为组分，它们具有不同的性质，但在所采用的制图比例尺下无法单独制图。

土壤制图的第一步是编制预图。预图是基于地貌对土壤制图单元及其在景观中相对位置的清查。接下来，花费大量时间采集野外数据，用于验证、更新和完善土壤地貌模型。野外工作包括描述土壤发生层、识别植物类型与覆盖、识别任何欧洲人定居前的历史植物群落、标注地貌、布设土壤采样样线、测量地下水位、记录洪水和积水证据、识别地质建造以及穿越地貌单元。野外工作之后是模型调整、土壤制图单元概念的细化、最终界线放置，以及根据野外和实验室数据生成表格形式的土壤数据。虽然这被认为是“传统土壤制图”，但它确实包括利用多种数字数据输入来开发、完善、验证和最终确定预测模型与土壤调查图。这些数字输入包括点数据图层、航空影像、红外卫星影像、地形图层、地质图层、植被清查、地貌图层、气候数据、其他土壤清查、数字高程模型（DEM）以及众多DEM衍生数据。DEM衍生数据包括山体阴影、坡度、坡向、湿度指数、坡形、太阳辐射模型以及衍生产品的定制组合等产品。

#fig("9.3", "/figures/fig_9_3.png", [图 9.3 蒙大拿州比特鲁特国家森林火山灰出现概率百分比图，其上叠加了土壤调查地理（SSURGO）制图单元多边形（黑线）。红色表示火山灰覆盖土壤的概率较高，蓝色表示出现概率较低。利用数字土壤制图技术绘制单个土壤特征图，有助于土地管理者识别美国西部森林景观中的木材适宜性和再造林潜力。（来源：MT647；蒙大拿州比特鲁特国家森林区域。栅格分辨率 30 m）], width: 15.80cm)

未来，传统土壤图信息的交付最有可能从矢量（界线勾绘）产品过渡到栅格（基于像元）产品（图 9.3）。随着建模和解译技术的改进，栅格产品将具有更精细的空间分辨率。大地理区域的土壤数据将通过桌面和移动平台以更快的速度获取。目前以制图单元形式交付的数据将开始被解析为连续土壤类别的具体土壤组分，或者将利用现代DSM技术生成全新的清查产品。例如，较新的自动化制图产品之一称为SoilGrids1km。该制图产品以1 km分辨率呈现全球三维土壤信息，包含六个标准深度的土壤属性信息，同时纳入了土壤碳（C）、pH、砂粒、粉粒、黏粒、基岩深度等的实验室分析（Hengl et al. 2014）。SoilGrids1km能够一致地使用土壤空间数据作为全球模型的输入。

=== 数字土壤制图

数字土壤制图是20世纪末兴起的土壤科学中一个相对较新的领域，随着数字技术在计算能力和存储方面的进步而不断发展。数字土壤制图侧重于通过对野外土壤观测数据及相关环境数据进行计算机建模，开发基于栅格的土壤信息（Lagacherie and McBratney 2007; Minasny and McBratney 2016; Soil Science Division Staff 2017）。McBratney等人（2003）提出了一个被广泛引用的DSM基础，他们提出，通过将Jenny（1941）的土壤形成因子置于地理背景中，可以对土壤属性进行空间建模；即S = f (cl, o, r, p, t)，其中景观中的自然土壤体（S）是气候（cl）、生物（o）、地形或地貌（r）、土壤母质（p）和时间（t）的函数。现代计算机软硬件的进步，加上免费遥感影像（如Landsat TM）和高分辨率DEM模型的获取，使DSM从纯粹的学术研究转变为在NCSS中应用的完全业务化制图系统。

#fig("9.4", "/figures/fig_9_4.png", [图 9.4 根据美国农业部林务局森林资源清查与分析（FIA）样地推算的美国本土2000—2009年土壤有机碳密度。（来源：Wilson et al. 2013，经许可使用）], width: 15.80cm)

与传统土壤图相比，DSM产品的一个独特之处在于能够以不同的像元大小在景观尺度上连续制图一系列土壤属性（如制图单元组分）或单一土壤属性（如土壤有机碳）（Soil Science Division Staff 2017; Wilson et al. 2013）（图 9.4）。数字土壤制图还具备在新信息（如野外观测数据或更高分辨率的环境特征）可用时快速更新制图产品的能力。与所有模型一样，任何预测都会伴随一定的误差。然而，DSM提供了每个栅格像元的预测误差分布，使最终用户能够评估地图是否适合纳入其他模型，或为管理、监管和决策提供依据（Soil Science Division Staff 2017）。DSM项目实施过程中常采用的方法示例包括监督（基于分析人员）或非监督（基于计算机）光谱分类、线性和逻辑回归、克里金以及模糊逻辑。更复杂的技术涉及分类与回归树以及神经网络等深度学习算法。大多数DSM项目并不只依赖单一模型或软件工具，而是采用混合方法，根据土壤科学家的培训和技能需要多种方法。模型性能和精度往往决定了科学家是否需要调整并尝试不同的方法。

近期若干旨在大陆尺度上对连续土壤属性和土壤类别进行建模的数字土壤制图（DSM）工作，通过采用云计算和高性能计算（HPC）平台，在DSM领域取得了重大进展。Chaney等人（2016）采用一种称为“通过重采样分类树实现土壤制图单元解聚与协调”（DSMART）的并行化分类回归树方法，以30 m分辨率绘制了美国本土全境的土壤系列图。更近期，Ramcharan等人（2018）以100 m分辨率编制了美国本土48州的土壤类别（土壤分类）图和土壤属性图，其中土壤类别图采用基于简单随机森林分类树的方法，而土壤属性图则采用基于树的模型的模型平均法，即对所有模型输出的预测值取平均。

=== 土壤监测与评估

监测是指为特定目的（如确定管理措施的影响）而重复收集并归档数据。监测是有组织的，以生物物理因子（如土壤、水、植被覆盖、作物）为对象，并记录较长时间尺度（如数年至数十年）内的动态过程（如水文功能）。这与研究不同，研究通常在相对较短的时间内收集有限的一组观测或测量数据，用于假设检验（Vogt et al. 2011）。评估是对信息进行的批判性评价，目的在于为复杂的公共议题决策提供指导，或为退化土地制定恢复策略。评估评价某一过程在特定时间和地点的状态。评估往往重复进行，可为政策提供依据，但通常不具有规定性（Reed et al. 2011）。评估综合诸如气候变化或土地退化等复杂现象。在本文档中，监测与评估被视为一个连续的努力过程，二者常常相互提供信息。

监测与评估有两种途径：（1）业务性监测和（2）学习型监测。业务性监测（有效性监测）旨在为生态系统或物种的变化轨迹提供信息，并在必要时及时采取干预措施（Noon et al. 1999），或为恢复成功设定基准（Block et al. 2001）。业务性监测是一种使生态系统保持在可接受范围内、并在正常范围内运行的方法。有时它表现为合规性监测或实施监测，即管理者监测并报告有关景观或流域状况的行动，以便直接为路线调整提供依据。它还能增进对管理目标和实施效率的理解。业务性监测还包括对管理策略的设计和目标进行监测（Herrick et al. 2006）。

学习型监测广义上是一种旨在理解生态系统的监测方法；该方法与业务性监测的目的存在根本差异。业务性监测将结果与环境和行动联系起来，而动态生态系统则需要长期监测（学习型监测）来阐明一系列条件和行动的作用。当某项行动的时机对结果起决定性作用时，这一点尤为重要。学习型监测拓展了业务性监测，可涵盖一系列运行条件或实践，使当前行动能够为特定生态系统或功能的未来管理或恢复方法提供依据。这种监测策略有助于理解生态系统如何响应自然和人为干扰，进而可在生态系统对恢复努力无响应时提供干预。这种认识往往决定着恢复的成败。因此，学习型监测方案的设计与制定将使监测数据更具科学稳健性（Ewen and Armstrong 2007），并可用于确定管理成效或制定其他目标与策略（MacMahon and Holl 2001）。

=== 美国监测与评估设施

=== 长期生态研究站点

美国拥有丰富的环境研究与监测历史，其依托长期生态研究（LTER）网络，该网络由分布于全国各地的定点野外站点组成，由联邦、州和私人组织共同支持（图 9.5）。这些站点的数据集有的跨越数十年甚至数百年，由多学科科学家团队以代际交叠的方式、采用相似方法从单一地点采集而来。LTER 站点为美国提供了一个宝贵的网络，能够监测气候、空气质量、土壤、水量与水质、植被分布与生产力以及有害生物、病原体和入侵物种扩散的长期变化。这些数据还提供了历史视角，在评估生态系统对极端扰动（包括天气事件、火灾、有害生物暴发或病原体暴发）的响应时极具价值。此外，它们还为科学野外与实验室实验提供背景信息，并为生态系统、区域和地球系统模型提供参数化依据。尽管有时被批评为成本高昂，但 LTER 计划为重要科学发现以及环境政策制定与决策提供了基础和关键信息（Lovett et al. 2007）。

=== 森林资源清查与分析（FIA）计划

LTER 站点代表的是集约化的定点监测，而森林资源清查与分析（FIA）计划则在多种空间尺度（图 9.6）和土壤属性上提供广泛的全国性环境监测（Amacher and Perry 2010; O’Neill et al. 2005; Woodall et al.

#fig("9.5", "/figures/fig_9_5.png", [图 9.5 北美、美国属地和南极洲长期生态研究（LTER）站点分布图。（来源：LTER-NCO \[CC BY-SA 4.0.\]，经由 https:// lternet.edu/graphic-resources/ \[2019 年 4 月 16 日访问\]）], width: 12.97cm)

2011）。FIA 成立于 20 世纪 30 年代，是一项基于样地的资源清查计划。如今，样地网络仍然是该清查计划记录全国森林资源状况与趋势能力之核心。FIA 计划在共享数据以支持其各项评估方面有着悠久历史。这些数据传统上既以可下载格式在专门网站上提供，也通过定制工具提供，便于用户生成查询并获取答案。越来越明显的是，这些数据虽然公开可用，但对许多人而言仍然过于复杂或过于晦涩而难以使用。为克服这一问题，FIA 正在制作带有相应精度的权威地图产品（Riemann et al. 2010; Wilson et al. 2013），这些产品可下载或直接导入 Environmental Systems Research Institute, Inc.（ESRI®）ArcGIS Online 等平台。

森林清查与分析计划还在为利用遥感影像和辅助数据的模型提供训练数据方面发挥着强大作用。Domke 等人（2016, 2017）利用成土因素（气候、地形与地势、母质）的数字化表达、土地覆盖以及来自国际土壤碳网络（http://iscn.fluxdata.org/）的数据，将 3636 个样地的土壤 C 观测值插补到 FIA 数据库中的所有样地。这种方法与原位观测相结合，使 FIA 的 C 数据更能反映景观尺度上的变异和管理活动。与以往方法相比，这是一个相当大的进步；以往方法通常将森林地表 C 估算为森林类型和林龄的函数（Smith and Heath 2002），并将森林土壤有机 C 估算为州土壤地理数据库（STATSGO）与 FIA 森林类型组的融合（Amichev and Galbraith 2004）。例如，基于经验的 FIA 模型发现，估算的森林凋落物 C 储量被显著高估，而土壤有机 C 储量被显著低估。这导致凋落物/土壤 C 比值从基于历史模型的 0.30（18.77 Mg ha−1: 62.87 Mg ha−1）显著下降至 0.09（9.99 Mg ha−1: 109.66 Mg ha−1）（Domke et al. 2016, 2017）。这些发现进一步说明了 FIA 作为美国环境保护局和联合国气候变化框架公约的全国森林与土壤 C 储量官方来源的价值（US EPA 2017）。

#fig("9.6", "/figures/fig_9_6.png", [图 9.6 FIA 监测框架及用于森林景观评估的尺度扩展网络示例。（来源：Amacher and Perry 2010）], width: 13.13cm)

=== “智能”环境传感器技术

历史上，LTER 和 FIA 的监测数据由依赖机械采样设备的野外技术人员团队在多个时间采样期获取。随着数字传感器、无线数据传输以及新一代数据挖掘与可视化技术的进步，“智能”环境监测技术的出现使高频、高质量数据能够近实时地在互联网上获取，并正在彻底改变环境科学与监测领域（图 9.7）。这些传感器系统通过提供与干旱、洪水、火灾及其他极端事件相关的环境参数近实时数据，为已知和未知的环境威胁提供了新一代预警装置。

这些数字设备通常部署在全国各地的单个研究站点，并越来越多地用于实时连接研究站点网络（例如，林务局的智能森林网络）。最雄心勃勃的计划是国家科学基金会的NEON计划，其20个领域站点和40个卫星站点分布在美国本土的环境梯度上。NEON并非历史上为解决地方或区域问题而建立的自下而上的独立站点网络，而是被设想为一个综合性的科学基础设施，配备最先进的数字传感器和监测系统，能够在大陆尺度上开展关于生态变化的研究、发现和教育。

=== 指南

有效的监测与评估需要既能适应地方和区域生态背景、又能提供可无论地点统一应用的标准化规程的方法。为满足这一需求，在1976年《国家森林管理法》颁布之后，林务局制定了土壤质量标准和指南，用以评估土地管理作业后森林土壤生产力和可持续性的变化（Page-Dumroese et al. 2000）。此外，美国的土壤生产能力还受许多政策制约，其中最重要的包括1960年《多用途持续产量法》、1969年《国家环境政策法》和1974年《森林与牧场可再生资源规划法》。美国森林与纸业协会的林业行业成员必须通过采用适合土壤、地形和气候的策略，满足可持续林业倡议（SFI）对土壤生产力的要求。作为与EPA环境监测与评估计划以及林务局森林健康监测计划合作的成果，土壤指标成为FIA计划观测指标体系的一部分（O’Neill et al. 2005）。这些计划开发了在多个空间和时间尺度上监测和评估国家生态资源状况与趋势所需的工具（Pellant et al. 2005）。

#fig("9.7", "/figures/fig_9_7.png", [图 9.7智能传感器阵列实时监测土壤和大气特性。（照片来源：Ian Halm，USDA Forest Service）], width: 15.80cm)

与森林区域类似，维持牧场生产力的指南侧重于土壤和立地稳定性、流域功能以及生物完整性（Herrick et al. 2005）。牧场监测指南通常遵循一系列步骤来选择和解释土壤质量指标：(1) 确定一组与一个或多个关键生态系统过程的功能状态始终相关的指标；(2) 根据固有的土壤和立地特征以及针对具体立地或具体项目的资源关注点（例如侵蚀、入侵物种）选择指标；(3) 利用空间变异性来制定和解释指标，使其更能代表生态过程；(4) 在理解由阈值定义的动态、非线性生态过程的背景下解释指标（Herrick et al. 2002）。

在评估森林或牧场土壤质量时，确定可作为土壤功能指标的关键土壤属性十分复杂。由多种不同管理措施导致的土壤压实、侵蚀和有机质损失（Burger 2002; Powers et al. 1990）是造成生态系统生产力下降的主要因素。这些因素会改变碳分配与储存、养分含量与有效性、水分储存与通量、根际过程以及昆虫与病害动态（Neary et al. 2010）。对土壤质量的实用评估需要考虑所有这些功能及其在空间和时间上的变化（Amacher et al. 2007; Larson and Pierce 1991）。

FIA土壤指标规程以及由公共和私营机构制定的其他土壤监测指南，旨在专门测量土壤侵蚀、压实、内部排水、有机质（土壤有机碳）、理化性质、对全球碳预算的贡献以及有毒物质积累的状况和趋势（Amacher and Perry 2010; O’Neill et al. 2005）。这些数据可用于评估：(1) 森林或牧场生态系统的生产力与可持续性，(2) 土壤和水资源的保护，(3) 森林和牧场土壤对全球气候循环的贡献，以及 (4) 持久性有毒物质的积累。

强有力的政策要求正在增加许多尺度上对有效土壤监测的需求。所监测的土壤属性代表了综合的土壤过程，如分解、养分循环、水分保持和微生物种群（Ritz et al. 2004）。美国各地的众多监测方案中有许多指标。因此，监测数据被整理成一个评估或框架，以便于在更大尺度上确定趋势和状况（例如 Perry and Amacher 2009, 2012），从而使监测数据易于理解并对土地管理者和政策制定者有用。监测数据可用作“早期预警”系统，并可引导管理避免对土壤质量产生不利影响。

可靠的监测规程也被确定为森林和牧场土壤保护项目任何适应性管理过程的关键组成部分（Curran et al. 2005; Reeves et al. 2013）。这些规程必须提供与生态系统生产力和水文功能相关的土壤扰动类别的统一且明确的定义（Page-Dumroese et al. 2012）。例如，森林土壤扰动监测规程（FSDMP）（Page-Dumroese et al. 2009）是基于太平洋西北地区开创性的监测工作（Howes et al. 1983）而设计的。FSDMP使用目视土壤扰动类别和通用术语，并拥有一个易于访问的数据库，同时员工可以快速轻松地接受如何使用它的培训（表 9.2）。在监测预算不断下降的时代，该数据库为明智地确定监测地点和时间提供了关键信息，并能够跨景观和所有权整合监测工作（Page-Dumroese et al. 2012）。

总之，长期研究记录——尤其是与有针对性的研究网络和遥感相结合时——是监测国家森林和牧场健康状况的关键工具，同时为自然资源政策和管理决策提供科学依据。长期数据已用于探测地方、区域和大陆尺度上的短期和较长期环境变化，并已成为关于历史与当前环境问题的科学发现的来源。目前需要统一并综合所有这些平台的数据，以期解决当今的社会-生态问题，并回答未来尚未设想的问题。

#tbl("t9_2", "表9.2 有害土壤扰动的目视指标定义", block(width: 100%)[
#table(
  columns: (1.0fr, 3.2fr),
  stroke: (x: 0.45pt + luma(120), y: 0.45pt + luma(120)),
  inset: 3pt,
  table.hline(stroke: 0.8pt + luma(70)),
  table.header(
    [#text(weight: "bold", size: 7.9pt, "目视扰动")], [#text(weight: "bold", size: 7.9pt, "定义")],
  ),
  table.hline(stroke: 0.6pt + luma(70)),
  [#text(size: 7.9pt, "森林地表受影响")], [#text(size: 7.9pt, "森林地表物质包括矿质土表面以上的所有有机层。")],
  [#text(size: 7.9pt, "表土位移")], [#text(size: 7.9pt, "表层矿质土主要包括A层，但若A层较浅或未发育，则可能包括其他土层。此种扰动通常由机械造成，但不包括车辙（见下文描述）。")],
  [#text(size: 7.9pt, "车辙")], [#text(size: 7.9pt, "车辙深度不一，但主要由设备行驶造成。车辙定义为机械产生的土壤位移或压实。车辙内常存在土壤泥浆化现象。")],
  [#text(size: 7.9pt, "燃烧（轻度、中度或重度）")], [#text(size: 7.9pt, "燃烧严重程度仅包括对森林地表和矿质土的影响，不包括对地上植被的影响。")],
  [#text(size: 7.9pt, "压实")], [#text(size: 7.9pt, "设备压实会导致土壤剖面压缩或贯入阻力增大（或两者兼有）。")],
  [#text(size: 7.9pt, "片状结构（块状或泥浆化）")], [#text(size: 7.9pt, "矿质土中呈平卧状或板状的结构。块状表示不存在结构单元，土壤物质为连贯的整体。泥浆化土壤常见于雨后湿润条件下的采伐作业之后（土壤孔隙被涂抹封闭，阻碍水分入渗）。")],
  table.hline(stroke: 0.8pt + luma(70)),
)
], extra: none, notes: (), breakable: true)

== 工具与技术

=== 网络土壤调查（WSS）

网络土壤调查提供由 NCSS 制作的土壤数据和信息。它由 NRCS 运营，可访问世界上最大的自然资源信息系统。自然资源保护局已在线提供全国 95% 以上县的土壤图和数据，并预计在不久的将来可提供 100% 县的数据。该网站作为土壤调查信息的唯一权威来源在线更新和维护（https://websoilsurvey.nrcs.usda.gov/）。

=== 网格化土壤调查地理（gSSURGO）数据库

网格化土壤调查地理（gSSURGO）数据库与标准的 NRCS SSURGO 数据库产品类似，但采用 ESRI® 文件地理数据库格式。与传统的 SSURGO 产品相比，文件地理数据库能够存储多得多的数据，因而可覆盖更大的空间范围，这使得以全州甚至美国本土（CONUS）分块的形式提供这些数据成为可能。gSSURGO 数据库包含 SSURGO 中所有原始的土壤属性表。所有空间数据都存储在地理数据库内部，而非作为单独的 shapefile 外部存储。SSURGO 和 gSSURGO 均被视为 NCSS 合作关系的产品。gSSURGO 数据集是为国家、区域和全州范围的资源规划与土壤数据分析而创建的。其栅格地图图层数据可与其他国家、区域和地方栅格图层轻松组合，包括国家土地覆盖数据库（NLCD）、国家农业统计局（NASS）作物数据图层（CDL）和国家高程数据集（NED）（https://www.nrcs.usda.gov/wps/portal/nrcs/detail/ soils/home/?cid=nrcs142p2\_053628）。

=== 土壤数据查看器（SDV）

土壤数据查看器（SDV）工具是作为 ESRI® ArcMap 的扩展模块构建的，允许用户创建基于土壤的专题地图。该应用程序也可以独立于 ArcMap 运行，但此时输出仅限于表格报告。与空间土壤图相关联的土壤调查属性数据库是一个包含 50 多张表的复杂数据库。土壤数据查看器为用户提供土壤解释和土壤属性的访问途径，同时使其免受土壤数据库复杂性的困扰。每个土壤制图单元（通常是一组多边形）可能包含多个具有不同用途和管理方式的土壤组分。借助 SDV，最终用户可以为制图单元计算单一的土壤特征值，并在空间上显示结果，从而减轻了查询土壤数据库、处理数据并将其与空间地图关联的负担。为确保数据的恰当使用，SDV 还包含处理规则，为用户提供一种用于资源评估和管理中土壤数据快速地理空间分析的工具（https://www.nrcs.usda.gov/wps/portal/nrcs/ detailfull/soils/home/?cid=nrcs142p2\_053620）。

=== ESRI® ArcGIS 土壤推理引擎（ArcSIE）

ArcSIE 是当今业务化数字土壤建模中最常用的软件工具之一。它由达特茅斯大学的 Xun Shi 开发，利用土壤科学家关于土壤-景观关系的知识以及模糊逻辑来推断整个景观中的土壤类别（Shi et al. 2009）。ArcSIE 主要 intended 用于已具备土壤-景观关系知识的地区，但它也正成功应用于正在进行初始制图的地区，例如东北区的白山国家森林（Philippe, J. 2017. 个人通信. 2017. 土壤科学家，USDA NRCS，土壤科学部，481 Summer Street, Suite 202, St. Johnsbury, VT 05819。）（http:// www.arcsie.com/index.htm）。

=== 陆地生态单元清查（TEUI）地理空间工具包

林务局的陆地生态单元清查（TEUI）项目开发了 TEUI 工具包系统，用于在不同空间尺度上对生态系统类型进行分类并绘制生态单元图。TEUI 系统区分在地质、气候、土壤、水文和植被等重要生态因素上存在差异的土地区域。通过 TEUI 过程获得的生态单元地图和信息应用于土地利用规划，以描述土地能力并确定各种用途的适宜性。该工具包用于加速 TEUI 和土壤调查制图过程，但也可用于其他自然资源制图工作。TEUI 系统是一个 ArcGIS 扩展模块，帮助用户利用地理空间数据对景观进行制图和分析。该工具包利用栅格数据（如坡度、坡向、高程）、多边形数据（如制图单元）和点数据（如土壤单个土体或植被样地）来计算分区统计，并以表格或图形格式显示结果。该软件程序由位于犹他州盐湖城的林务局地理空间技术与应用中心（GTAC）开发和维护（Fisk et al. 2010; Winthers et al. 2005）（https://www.fs.fed.us/soils/teui. shtml）。

== 主要发现

#li[自然资源保护局和林务局提供层次嵌套的、多分辨率的土壤制图系统。]

#li[林务局提供综合的土壤与植被生态制图产品。]

#li[数字建模不断发展，提供更精细的单项土壤属性制图产品。]

#li[长期生态系统监测设施提供大量数据，有助于在多个尺度上评估土地利用和气候变化对土壤与植被格局的影响。]

#li[地面监测设施与遥感的结合正在提供对土壤和植被属性变化的近实时评估。]

#li[林务局及其他联邦机构制定的指南和规程有助于评估管理对生态系统功能与服务的影响，并为管理和政策决策提供指导。]

== 关键信息需求

#li[针对美国及其岛屿领地的一致、多尺度土壤制图产品。]

#li[具有一致元数据的数据交换中心，用于跨机构和组织协作共享。]

#li[基于野外数据和遥感数据开发的综合、多尺度生态调查。]

#li[标准化且尺度适当的监测数据，以满足生态系统服务（提供清洁水、健康森林等）和生境破碎化背景下的规划与管理需求。]

#li[关联的监测与评估数据，用于评估土壤属性和生态系统功能的变化。]

#li[扩大对所有土地利用管理项目的评估。]

#li[各级行政管理部门认识到评估土地利用活动对土壤资源影响的重要性。]

#li[加深对历史遗留影响作用于当前管理实践的理解，并将当前影响与历史遗留效应区分开来。]

#li[对受影响区域进行初始监测和后续监测、评估或两者兼施，以提供基线数据来指导适应性管理。受影响区域包括干旱、野火、过度放牧、气候变化以及昆虫/病害暴发，所有这些都有可能使西部生态系统动态发生剧烈变化。]

#li[持续开发用于监测、评估和管理生态完整性的可靠方法。]

== 参考文献

== 参考文献

#refs-wrap[
#ref-entry[#text("Abood SA, Maclean AL, Mason LA (2012) Modeling riparian zones utilizing DEMS and flood height data. Photogramm Eng Remote Sens 78(3):259–269")]
#ref-entry[#text("Amacher MC, Perry CH (2010) The soil indicator of forest health in the Forest Inventory and Analysis program. In: Page-Dumroese DS, Neary D, Trettin C (eds) Scientific background for soil monitoring on national forests and rangelands: Proceedings, RMRS-P-59. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, pp 83–108")]
#ref-entry[#text("Amacher MC, O'Neil KP, Perry CH (2007) Soil vital signs: a new Soil Quality Index (SQI) for assessing forest soil health, Research Paper RMRS-RP-65. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, 12 p")]
#ref-entry[#text("Amichev BY, Galbraith JY (2004) A revised methodology for estimation of forest soil carbon from spatial soils and forest inventory data sets. Environ Manag 33:S74–S86")]
#ref-entry[#text("Block WM, Franklin AB, Ward JP et al (2001) Design and implementation of monitoring studies to evaluate the success of ecological restoration on wildlife. Restor Ecol 9(3):293–303")]
#ref-entry[#text("Burger JA (2002) Environmental sustainability of forest energy production. 6.2: soil and long-term site productivity values. In: Richardson J, Smith T, Hakkila P (eds) Bioenergy from sustainable forestry: guiding principles and practices. Elsevier, Amsterdam. Chapter 6")]
#ref-entry[#text("Chaney NW, Wood EF, McBratney AB et al (2016) POLARIS: a 30-meter probabilistic soil series map of the contiguous United States. Geoderma 274:54–67")]
#ref-entry[#text("Coppin P, Jonckheere I, Nackaerts K, Muys B (2004) Digital change detection methods in ecosystem monitoring: a review. Int J Remote Sens 25:1565–1596")]
#ref-entry[#text("Curran MP, Miller RE, Howes SW et al (2005) Progress towards a more uniform assessment and reporting of soil disturbance for operations, research, and sustainability protocols. For Ecol Manag 220:17–30")]
#ref-entry[#text("Diamond DD, Elliott LF (2010) Ecological land type association modeling for East Texas, Final Report. U.S. Forest Service, National Forests and Grasslands in Texas, Lufkin")]
#ref-entry[#text("Diamond DD, Elliott LF (2015) Oklahoma ecological systems mapping interpretive booklet: methods, short type descriptions, and summary results. Norman: Oklahoma Department of Wildlife Conservation. Available at https://www.wildlifedepartment.com/lands-andminerals/eco-system-mapping.htm. Accessed 29 May 2020")]
#ref-entry[#text("Domke GM, Perry CH, Walters BF et al (2016) Estimating litter carbon stocks on forest land in the United States. Sci Total Environ 557–558:469–478")]
#ref-entry[#text("Domke GM, Perry CH, Walters BF et al (2017) Toward inventory-based estimates of soil organic carbon in forests of the United States. Ecol Appl 27(4):1223–1235")]
#ref-entry[#text("ECOMAP (1993) National hierarchical framework of ecological units. Unpublished administrative paper. Washington, DC: U.S. Department of Agriculture, Forest Service. Ecoregions of the United States [map, rev. ed.]. Robert G. Bailey, cartog. 1994. Washington, DC: U.S. Department of Agriculture, Forest Service. Scale 1:7,500,000; colored. 20 p")]
#ref-entry[#text("Ewen JG, Armstrong DP (2007) Strategic monitoring of reintroductions in ecological restoration programs. Ecoscience 14(4):401–409")]
#ref-entry[#text("Fisk H, Benton R, Unger C et al (2010) U.S. Department of Agriculture (USDA) TEUI Geospatial Toolkit: an operational ecosystem inventory application. In: Boettinger JL, Howell DW, Moore AC, Hartemink AE, Kienast-Brown S (eds) Digital soil mapping. Progress in Soil Science, vol 2. Springer, Dordrecht, pp 399–410")]
#ref-entry[#text("Forest and Rangeland Renewable Resources Planning Act of 1974; Act of August 17, 1974; 16 U.S.C. 1601")]
#ref-entry[#text("Helms D, Effland ABW, Durana PJ (2008) Profiles in the history of the U.S. soil survey. Wiley, New York, pp 327–331")]
#ref-entry[#text("Hengl T, Mendes de Jesus J, MacMillan RA et al (2014) SoilGrids1km: global soil information based on automated mapping. PLoS One 9(8):e105992")]
#ref-entry[#text("Herrick JE, Brown JR, Tugel AJ et al (2002) Application of soil quality to monitoring and management. Agron J 94(1):3–11")]
#ref-entry[#text("Herrick JE, Van Zee JW, Havstad KM et al (2005) Monitoring manual for grassland, shrubland and savanna ecosystems, Volume I: quick start. volume II: design, supplementary methods and interpretation. U.S. Department of Agriculture, Agricultural Research Service, Jornada Experimental Range, Las Cruces, 206 p")]
#ref-entry[#text("Herrick JE, Schuman GE, Rango A (2006) Monitoring ecological processes for restoration projects. J Nat Conserv 14:161–171")]
#ref-entry[#text("Howes S, Hazard J, Geist MJ (1983) Guidelines for sampling some physical conditions of surface soils, R6-RWM-145. U.S. Department of Agriculture, Forest Service, Pacific Northwest Region, Portland, 34 p")]
#ref-entry[#text("Jenny H (1941) Factors of soil formation. McGraw-Hill, New York")]
#ref-entry[#text("Lagacherie P, McBratney AB (2007) Spatial soil information systems and spatial soil inference systems: perspectives for digital soil -mapping. In: Lagacherie P, Mcbratney AB, Voltz M (eds) Digital soil mapping: an introductory perspective. Elsevier, New York, pp 3–24")]
#ref-entry[#text("Larson WE, Pierce FJ (1991) Conservation and enhancement of soil quality. In: Evaluation for sustainable land management in the developing world, Vol. 2. IBSRAM Proc. 12(2). International Board for Research and Management, Bangkok, pp 175–203")]
#ref-entry[#text("Lovett GM, Burns DA, Driscoll CT et al (2007) Who needs environmental monitoring? Front Ecol Environ 5:253–260")]
#ref-entry[#text("MacMahon JA, Holl KD (2001) Ecological restoration: a key to conservation biology’s future. In: Soulé ME, Orians GH (eds) Conservation biology: research priorities for the next decade. Island Press, Washington, DC, pp 245–269")]
#ref-entry[#text("McBratney AB, Mendonça Santos ML, Minasny B (2003) On digital soil mapping. Geoderma 117:3–52")]
#ref-entry[#text("Minasny B, McBratney AB (2016) Digital soil mapping: a brief history and some lessons. Geoderma 264:301–311")]
#ref-entry[#text("Multiple-Use Sustained-Yield Act of 1960; Act of June 12, 1960; 16 U.S.C. 528 et seq")]
#ref-entry[#text("National Environmental Policy Act of 1969; Act of January 1, 1970; 42 U.S.C. 4321 et seq")]
#ref-entry[#text("National Forest Management Act of 1976; Act of October 22, 1976; 16 U.S.C. 1600")]
#ref-entry[#text("Natureserve (2019) Terrestrial Ecological Systems of the United States. http://services.natureserve.org. Accessed 6 Mar 2019")]
#ref-entry[#text("Neary DG, Trettin CC, Page-Dumroese DS (2010) Soil quality monitoring: examples of existing protocols. In: Page-Dumroese DS, Neary D, Trettin C (eds) Scientific background for soil monitoring on national forests and rangelands: Proceedings, RMRS-P-59. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, pp 61–83")]
#ref-entry[#text("Noon BR, Spies TA, Raphael MG (1999) Conceptual basis for designing an effectiveness monitoring program. In: Mulder BS, Noon BR, Spies TA et al (eds) The strategy and design of the effectiveness monitoring program for the Northwest Forest Plan, General Technical Report, PNW-GTR-437. U.S. Department of Agriculture, Forest Service, Pacific Northwest Research Station, Portland, pp 49–68")]
#ref-entry[#text("O’Neill KP, Amacher MC, Perry CH (2005) Soils as an indicator of forest health: a guide to the collection, analysis, and interpretation of soil indicator data in the Forest Inventory and Analysis program, General Technical Report, NC-GTR-258. U.S. Department of Agriculture, Forest Service, North Central Research Station, St. Paul, 53 p")]
#ref-entry[#text("Page-Dumroese D, Jurgensen M, Elliot W et al (2000) Soil quality standards and guidelines for forest sustainability in northwestern. For Ecol Manag 138(1–3):445–462")]
#ref-entry[#text("Page-Dumroese DS, Rice TM, Abbott AM (2009) Forest soil disturbance monitoring protocol: Vol. II—supplementary methods, statistics, and data collection, General Technical Report, WO-GTR-82b. U.S. Department of Agriculture, Forest Service, Washington, DC, 64 p")]
#ref-entry[#text("Page-Dumroese DS, Abbott AM, Curran MP, Jurgensen MF (2012) Validating visual disturbance types and classes used for forest soil monitoring protocols, General Technical Report, RMRS-GTR-267. U.S. Department of Agriculture, Forest Service, Rocky Mountain Research Station, Fort Collins, 17 p")]
#ref-entry[#text("Pellant M, Shaver P, Pyke DA, Herrick JE (2005) Interpreting indicators of rangeland health, ver. 4, Technical reference, 1734-6. U.S. Department of the Interior, Bureau of Land Management, National Science and Technology Center, Denver, 122 p")]
#ref-entry[#text("Perry CH, Amacher MC (2009) Forest soils. In: Smith WB, Miles PD, Perry CH, Pugh SA (Technical coordinators) Forest resources of the United States, 2007. General Technical Report, WO-GTR-78. U.S. Department of Agriculture, Forest Service, Washington Office, Washington, DC, pp 42–44")]
#ref-entry[#text("Perry CH, Amacher MC (2012) Chapter 9: Patterns of soil calcium and aluminum across the conterminous United States. In: Potter KM, Conkling BL (eds) Forest health monitoring: 2008 national technical report, General Technical Report SRS-GTR-158. U.S. Department of Agriculture, Forest Service, Southern Research Station, Asheville, pp 119–130")]
#ref-entry[#text("Ponder F Jr, Fleming RL, Berch S et al (2012) Effects of organic matter removal, soil compaction and vegetation control on tenth year biomass and foliar nutrition: LTSP continent-wide comparisons. For Ecol Manag 278:35–54")]
#ref-entry[#text("Powers RF, Alban DH, Miller RE et al (1990) Sustaining productivity of north American forests: problems and prospects. In: Gessel SP, Lacate DS, Weetman GF, Powers RF (eds) Sustained productivity of forest soils, proceedings of the seventh North American forest soils conference. University of British Columbia Faculty of Forestry, Vancouver, pp 49–79")]
#ref-entry[#text("Ramcharan A, Hengl T, Nauman T et al (2018) Soil property and class maps of the conterminous US at 100-meter spatial resolution based on a compilation of national soil point observations and machine learning. Soil Sci Soc Am J 82(1):186–201")]
#ref-entry[#text("Reed MS, Buenemann M, Atlhopheng J et al (2011) Cross-scale monitoring and assessment of land degradation and sustainable land management: a methodological framework for knowledge management. Land Degrad Dev 22:261–271")]
#ref-entry[#text("Reeves D, Coleman M, Page-Dumroese D (2013) Evidence supporting the need for a common soil monitoring protocol. J Ecosyst Manage 14(2):1–16")]
#ref-entry[#text("Riemann R, Wilson BT, Lister A, Parks S (2010) An effective assessment protocol for continuous geospatial datasets of forest characteristics using USFS Forest Inventory and Analysis (FIA) data. Remote Sens Environ 114:2337–2352")]
#ref-entry[#text("Ritz K, McNicol JW, Nunan N et al (2004) Spatial structure in soil chemical and microbiological properties in an upland grassland. FEMS Microbiol Ecol 49(2):191–205")]
#ref-entry[#text("Schoeneberger PJ, Wysocki DA, Benham EC, Soil Survey Staff (2012) Field book for describing and sampling soils, version 3.0. Natural Resources Conservation Service, National Soil Survey Center, Lincoln, 300 p")]
#ref-entry[#text("Shi X, Long R, Dekett R, Philippe J (2009) Integrating different types of knowledge for digital soil mapping. Soil Sci Soc Am J 73:1682–1692")]
#ref-entry[#text("Smith JE, Heath LS (2002) A model of forest floor carbon mass for the United States forest types, Research paper NE-722. U.S. Department of Agriculture, Forest Service, Northeastern Research Station, Newtown Square, 37 p")]
#ref-entry[#text("Soil Science Division Staff (2017) Soil survey manual. In: Ditzler C, Scheffe K, Monger HC (eds) USDA handbook 18. Government Printing Office, Washington, DC")]
#ref-entry[#text("Soil Survey Staff (2017) Web soil survey. U.S. Department of Agriculture, Natural Resources Conservation Service Washington, DC. Available at https://websoilsurvey.sc.egov.usda.gov/App/ HomePage.htm. Accessed 6 Mar 2019")]
#ref-entry[#text("U.S. Environmental Protection Agency [US EPA] (2017) Land use, land-use change, and forestry. In: Inventory of U.S. greenhouse gas emissions and sinks. EPA 430-P-17-001. Chapter 6")]
#ref-entry[#text("USDA Natural Resources Conservation System [USDA NRCS] (2012) Ecological Site Information System (ESIS): ecological site descriptions. https://esis.sc.egov.usda.gov/About.asp. Accessed 6 Mar 2019")]
#ref-entry[#text("USDA Natural Resources Conservation System [USDA NRCS] (n.d.) Ecological site information system (ESIS). https://esis.sc.egov.usda. gov/. Accessed 6 Mar 2019")]
#ref-entry[#text("Van Kley JE, Turner RL, Smith LS, Evans RE (2007) Ecological classification system for the national forests and adjacent areas of the west gulf coastal plain: second approximation. The Nature Conservancy and Stephen F. Austin State University, Nacogdoches, 379 p")]
#ref-entry[#text("Vogt JV, Safriel U, Von Maltitz G et al (2011) Monitoring and assessment of land degradation and desertification: towards new conceptual and integrated approaches. Land Degrad Dev 22(2):150–165")]
#ref-entry[#text("Wilson B, Tyler R, Woodall CW, Griffith DM (2013) Imputing forest carbon stock estimates from inventory plots to a nationally continuous coverage. Carbon Balance Manag 8(1):1–15")]
#ref-entry[#text("Winthers E, Fallon D, Haglund J et al (2005) Terrestrial ecological unit inventory technical guide. U.S. Department of Agriculture, Forest Service, Washington Office, Ecosystem Management Coordination Staff, Washington, DC, 245 p")]
#ref-entry[#text("Woodall CW, Amacher MC, Bechtold WA et al (2011) Status and future of the forest health indicators program of the USA. Environ Monit Assess 177:419–436")]
]

#license-note[本章依据 Creative Commons Attribution 4.0 International（CC BY 4.0）许可协议开放获取。本章中的图像及其他第三方材料均包含在本章的 CC BY 4.0 许可范围内，除非材料署名处另有说明；若拟按其他方式使用本章内容，请直接联系版权持有人。]
