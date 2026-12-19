#import "../template.typ": *

= 编者前言

电池是构建于太阳能和风能等具有强烈间歇性的可再生能源之上的世界未来能源系统的关键要素。尽管当前占主导地位的锂离子电池市场仍在以惊人速度增长，技术边界不断被推进，但人们对相应原材料需求以及相关环境和社会影响的担忧也日益强烈。这促使锂离子电池回收、材料需求和可持续性领域的研究活动不断增加，同时也推动了对基于更丰富、毒性更低且广泛可得材料的新型电池技术的探索与开发。在这方面，基于钠、镁或铝等材料的技术可能发挥关键作用，因为人们预期它们在性能、成本和可持续性方面具有优势。然而，这些体系仍处于早期开发阶段，而许多可持续性问题直到技术得到广泛实施并形成足够强大的市场力量、进而引发产业格局、全球资源和材料流动以及相应采矿和废物处理活动的改变时才会显现。此处的首要挑战在于，在早期研究阶段识别有前景的技术，外推其未来可能的大规模部署，从而以前瞻性的视角评估潜在的可持续性热点，并预判回收和循环经济方面的挑战。这需要融合多种视角，包括电化学与材料科学、能源系统建模、市场预测与物质流分析、系统分析与环境评价，以及社会对技术和可持续性的期望。

本书从前瞻性和跨学科视角，以涵盖环境、社会和经济方面的广义可持续性视角，分析电池领域最相关的技术进展。通过假设所讨论的新兴技术将在市场中得到广泛引入，从系统与技术评估的视角预判潜在的环境、社会和经济影响，从而展望未来电池系统所满足的储能需求。因此，本书对于所有从事或关注新型电池技术或其他储能技术的开发或评估，以及这些技术集成到电力系统或车载应用中的学者都具有参考价值。

#align(right)[
  Stefano Passerini \
  Linda Barelli \
  Manuel Baumann \
  Jens F. Peters \
  Marcel Weil \
]

= 本书概述

可充电电池无处不在，从我们的手机及其无线耳机、汽车、卡车和公交车，到取代传统发电厂以保证电网稳定性的大型电池装置。然而，这一蓬勃发展的市场的可持续性一再受到质疑，能源密集型的电芯制造、资源需求与短缺，或有限的回收性，只是此类讨论中经常听到的部分关键词。此外，现有技术在满足季节性储能需求方面也存在局限。人们正在开发新型电池技术，旨在通过使用地球储量丰富的材料、采用面向回收的设计原则，或将性能和经济边界推至远超当前锂离子电池技术水平，至少解决其中一些问题。但这些期望真能实现吗？本书试图通过融合技术开发者与系统分析师的视角，对这一问题给出初步回答，介绍可能有助于不同应用领域短期和长期储能的新兴电池技术。此外，本书还对未来脱碳经济中这些新兴技术潜在的可持续性挑战与机遇进行了前瞻性分析。由此，读者不仅能够在技术层面，还能够在系统层面获取知识，从微观和宏观两个尺度分析整个行业。

= 致谢

编者感谢所有从一开始就以专业知识和宝贵时间支持本项目的作者。此外，编者感谢卡尔斯鲁厄理工学院技术评估研究所（ITAS）的资助，特别是亥姆霍兹能源系统设计计划以及能源转型材料与技术计划、欧盟储能研究基础设施生态系统项目#footnote[https://www.storiesproject.eu/]和欧洲能源研究联盟储能联合计划。#footnote[https://www.eera-energystorage.eu/]

= 撰稿人

#contribitem([Abdur-Rahman Ali], [可持续制造与生命周期工程教研室，机床与生产技术研究所（IWF），布伦瑞克工业大学，德国布伦瑞克; Fraunhofer 表面工程与薄膜研究所（IST），德国不伦瑞克])
#contribitem([Joao Avelar], [TES – Sustainable Technology Solutions（TES），雷克林豪森，德国])
#contribitem([Joris Baars], [Fraunhofer 表面工程与薄膜研究所（IST），德国不伦瑞克])
#contribitem([Manuel Baumann], [卡尔斯鲁厄理工学院—技术评估与系统分析研究所（ITAS），德国卡尔斯鲁厄])
#contribitem([Sergio Brutti], [罗马第一大学化学系，罗马，意大利])
#contribitem([Johannes Büngeler], [HOPPECKE Batterien GmbH & Co. KG，德国布里隆])
#contribitem([Maurizio Cellura], [巴勒莫大学，意大利巴勒莫])
#contribitem([Felipe Cerdas], [可持续制造与生命周期工程教研室，机床与生产技术研究所（IWF），布伦瑞克工业大学，德国布伦瑞克; Fraunhofer 表面工程与薄膜研究所（IST），德国不伦瑞克])
#contribitem([Paul Christensen], [工程学院，纽卡斯尔大学，纽卡斯尔，英国])
#contribitem([Cristian Giovanni Colombo], [米兰理工大学能源系，米兰，意大利])
#contribitem([Amrita Dasgupta], [国际能源署（IEA），法国巴黎])
#contribitem([Shannon Helen Davies], [廷德尔气候变化研究中心，工程学院，纽卡斯尔大学，纽卡斯尔，英国])
#contribitem([Eduardo Sanchez Diéz], [替代能源合作研究中心（CIC EnergiGUNE），巴斯克研究与技术联盟（BRTA），阿拉瓦科技园，维多利亚-加斯泰斯，西班牙])
#contribitem([Christian Doetsch], [德国奥博豪森 Fraunhofer 环境、安全与能源技术 UMSICHT 研究所; 德国奥博豪森 Fraunhofer UMSICHT 研究所])
#contribitem([Nicolas von Drachenfels], [不伦瑞克电池实验室工厂（BLB），布伦瑞克工业大学，德国不伦瑞克])
#contribitem([Ulrike Ehrenstein], [德国奥博豪森 Fraunhofer 环境、安全与能源技术 UMSICHT 研究所])
#contribitem([Laura Mesa Estrada], [卡尔斯鲁厄理工学院—技术评估与系统分析研究所（ITAS），德国卡尔斯鲁厄])
#contribitem([Marco Ferraro], [意大利巴勒莫，CNR—先进能源技术研究所“Nicola Giordano”（ITAE）])
#contribitem([Federica Foiadelli], [米兰理工大学能源系，米兰，意大利])
#contribitem([Giorgia Greco], [罗马第一大学化学系，罗马，意大利])
#contribitem([Anna Grevé], [德国奥博豪森 Fraunhofer 环境、安全与能源技术 UMSICHT 研究所])
#contribitem([Martina Haase], [卡尔斯鲁厄理工学院—技术评估与系统分析研究所（ITAS），德国卡尔斯鲁厄])
#contribitem([Oliver Heidrich], [廷德尔气候变化研究中心，工程学院，纽卡斯尔大学，纽卡斯尔，英国])
#contribitem([Christoph Helbig], [拜罗伊特大学，巴伐利亚电池技术中心（BayBatt），德国拜罗伊特])
#contribitem([Martin Hillenbrand], [拜罗伊特大学，巴伐利亚电池技术中心（BayBatt），德国拜罗伊特])
#contribitem([Thomas Holberg], [TES – Sustainable Technology Solutions（TES），雷克林豪森，德国])
#contribitem([Nathalie Iofrida], [雷焦卡拉布里亚地中海大学农业系，意大利雷焦卡拉布里亚])
#contribitem([Alissa Kendall], [美国加利福尼亚州戴维斯市加利福尼亚大学戴维斯分校])
#contribitem([Michela Longo], [米兰理工大学能源系，米兰，意大利])
#contribitem([Anna Irene De Luca], [雷焦卡拉布里亚地中海大学农业系，意大利雷焦卡拉布里亚])
#contribitem([Michael Lüken], [新愿景大学（New Vision University, NVU）政治与外交学院，气候与可持续治理研究，格鲁吉亚第比利斯])
#contribitem([Christine Minke], [循环经济系统讲席，克劳斯塔尔工业大学，德国克劳斯塔尔-采勒费尔德])
#contribitem([Seyed Mahdi Miraftabzadeh], [米兰理工大学能源系，米兰，意大利])
#contribitem([Marina Mistretta], [雷焦卡拉布里亚地中海大学信息、基础设施与可持续能源系，意大利雷焦卡拉布里亚])
#contribitem([Tim Müller], [卡尔斯鲁厄理工学院—热能技术与安全研究所（ITES），德国卡尔斯鲁厄])
#contribitem([Maria Assunta Navarra], [罗马第一大学化学系，罗马，意大利])
#contribitem([Oladele Ogunseitan], [美国加利福尼亚州欧文市加利福尼亚大学欧文分校])
#contribitem([Javier Olarte], [CIC energiGUNE，Parque Tecnológico de Álava, Albert Einstein，西班牙维多利亚-加斯泰斯（Vitoria-Gasteiz），阿拉瓦省])
#contribitem([Drahomíra Pavelková], [管理与经济学院，托马斯巴塔大学，捷克兹林])
#contribitem([Viera Pechancová], [大学研究所，托马斯巴塔大学，捷克兹林])
#contribitem([Federico Poli], [博洛尼亚大学（Alma Mater Studiorum Universitá di Bologna）“Giacomo Ciamician”化学系，博洛尼亚，意大利; ENERCube，能源、环境与海洋研究中心（Centro Ricerche Energia, Ambiente e Mare），工业研究跨系中心——可再生能源、环境、海洋与能源（CIRI-FRAME）——博洛尼亚大学（Alma Mater Studiorum），拉文纳滨海镇（Marina di Ravenna），拉文纳省（RA），意大利; BETTERY Srl，马萨夫拉，意大利; 国家电化学储能参考中心（GISEL）– INSTM，佛罗伦萨，意大利])
#contribitem([Bernhard Riegel], [HOPPECKE Batterien GmbH & Co. KG，德国布里隆])
#contribitem([Petr Sáha], [大学研究所，托马斯巴塔大学，捷克兹林])
#contribitem([Eva Schischke], [德国奥博豪森 Fraunhofer 环境、安全与能源技术 UMSICHT 研究所])
#contribitem([Max Schönfisch], [国际能源署（IEA），法国巴黎])
#contribitem([Francesca Soavi], [博洛尼亚大学（Alma Mater Studiorum Universitá di Bologna）“Giacomo Ciamician”化学系，博洛尼亚，意大利; ENERCube，能源、环境与海洋研究中心（Centro Ricerche Energia, Ambiente e Mare），工业研究跨系中心——可再生能源、环境、海洋与能源（CIRI-FRAME）——博洛尼亚大学（Alma Mater Studiorum），拉文纳滨海镇（Marina di Ravenna），拉文纳省（RA），意大利; BETTERY Srl，马萨夫拉，意大利; 国家电化学储能参考中心（GISEL）– INSTM，佛罗伦萨，意大利])
#contribitem([Brian Tarroja], [美国加利福尼亚州欧文市加利福尼亚大学欧文分校])
#contribitem([Akiko Tsurumaki], [罗马第一大学化学系，罗马，意大利])
#contribitem([Giovanni Tumminia], [意大利巴勒莫，CNR—先进能源技术研究所“Nicola Giordano”（ITAE）])
#contribitem([Brent Wanner], [国际能源署（IEA），法国巴黎])
#contribitem([Stefan Wolf], [VDI/VDE Innovation + Technik GmbH，德国柏林])
#contribitem([Dario Zaninelli], [米兰理工大学能源系，米兰，意大利])
