#import "../template.typ": *
#import "../figures.typ": *

#h1[附录 J　各国/地区 EMC 法规]

#align(center)[
  #set par(first-line-indent: 0pt)
  #set text(size: 10pt, fill: luma(50))
  若产品因无法符合政府 EMC 要求而不能合法销售，那么即使它能执行具有巨大销售潜力的功能也无关紧要！\ 
  ——克莱顿·R·保罗博士
]

各国政府都会为本国发布自己的 EMC 法规（法律、指令）。本附录列出不同国家和关税同盟有关 EMC 的法律依据与要求。

作者对本附录及全书内容不承担任何责任或义务。本附录及全书提供的信息均按原样提供，不作任何保证，不应用作符合性测试的参考。请务必在认可的 EMC 实验室按公认 EMC 标准测试您的产品。

#h2[J.1　澳大利亚和新西兰]

监管合规标志（RCM，图 J.1）是澳大利亚和新西兰的合规标志。到 2016 年 3 月底，RCM 取代了原称为 A-Tick（电信设备要求）和 C-Tick（EMC 要求）的合规标志。

#fig("J.1", [监管合规标志（RCM）。澳大利亚和新西兰的强制性合规标志], image("../figures/figJ.1.svg", width: 18%))

#blist((
  [适用国家：澳大利亚、新西兰。],
  [主管机构：EMC：澳大利亚通信与媒体管理局（ACMA，澳大利亚）、无线电频谱管理组（RSM，新西兰）；电气安全：电气监管机构理事会（ERAC）。],
  [法律依据：EMC 监管安排（Radiocommunications Act 1992）。],
  [RCM 标志范围：所有适用的 ACMA 监管安排，包括电信、无线电通信、电磁兼容（EMC）、电磁能量（EME）、电磁辐射（EMR）、电气安全 [13]。],
  [电子产品 RCM 标志义务：强制 [14]。],
  [需要发射测试：是 [5]。],
  [需要抗扰度测试：否 [5]。],
  [EMC 标准：澳大利亚和新西兰 EMC 标准（AS/NZS），基于 IEC 和 CISPR 标准。ACMA 强制 EMC 标准在线发布 [12]。],
))

#h2[J.2　巴西]

ANATEL 标签（图 J.2）是巴西无线电和电信设备的强制标签。它由 ANATEL 标志和数字代码 HHHHH-AA-FFFFF 组成 [36]，其中：

#blist((
  [HHHHH 标识产品（5 个字符的顺序编号）。],
  [AA 标识批准签发年份（2 位数字）。],
  [FFFFF 标识产品制造商（5 位数字字符）。],
))

#fig("J.2", [ANATEL 标签是巴西无线电和电信设备的强制标签], image("../figures/figJ.2.svg", width: 16%))

#blist((
  [适用国家：巴西。],
  [主管机构：国家电信局（Agência Nacional de Telecomunicações）。],
  [法律依据：关于电信产品认证和批准的决议：第 715 号决议（2019 年 10 月 23 日）[39]；关于数字代码的决议：第 662 号决议（2016 年 3 月 8 日）[38]。],
  [ANATEL 标签范围：电信产品（见 Ato No. 2222（2020 年 4 月 20 日））[35]。],
  [电子产品 ANATEL 标志义务：电信产品 [35]。],
  [需要发射测试：是 [34]。],
  [需要抗扰度测试：是 [34]。],
  [EMC 标准：ANATEL 发布法令（称为 Ato），其中包含适用限值并引用适用 EMC 和安全标准（IEC/CISPR/ITU-T 标准）。对于 EMC，Ato No. 1120 有效（原第 442 号决议）[35]；对于安全，Ato No. 950 有效（原第 529 号决议，基本为 IEC 60950 (2005)）[37]。],
))

#h2[J.3　加拿大]

创新、科学与经济发展部（ISED）认证号由 ISED 的 CEB 分配的公司号（CN）后接唯一产品号（UPN）组成。例如 IC: CN-UPN。CN 只能从 ISED 的认证与工程局（CEB）获得。注册号（图 J.3）可以电子形式（设备显示屏上）或物理形式出现在产品标签上。如果 FCC 测试报告不足 1 年，ISED 会接受 [27]。

#fig("J.3", [Apple iPhone 6s 的 ISED 标签], image("../figures/figJ.3.svg", width: 28%))

#blist((
  [适用国家：加拿大。],
  [主管机构：加拿大创新、科学与经济发展部（ISED，相当于美国 FCC）[26]；认证与工程局（提供无线电设备认证服务和终端设备注册服务）[25]。],
  [法律依据：Radiocommunication Act (R.S.C., 1985, c. R-2)。],
  [产品标签：ISED 认证号（前缀“IC:”），强制。],
  [需要发射测试：是（接受 FCC 测试报告 [27]）。],
  [需要抗扰度测试：否 [27]。],
  [EMC 标准：发射限值：引起干扰设备标准（ICES）引用 CAN/CSA-CISPR 标准 [8]；测试方法：CISPR 16 [8]、ANSI C63.x [9]。],
))

#h2[J.4　中国]

中国强制性产品认证标志（CCC）是在中国市场销售产品的强制标志（图 J.4）。

#fig("J.4", [中国强制性产品认证标志（CCC）], image("../figures/figJ.4.svg", width: 16%))

#blist((
  [适用国家：中国。],
  [主管机构：国家市场监督管理总局（SAMR）[18]。],
  [CCC 标志范围：安全、健康、环境保护、电磁兼容（发射和抗扰度）及其他技术法规或标准。],
  [法律依据：强制性产品认证管理规定。],
  [电子产品 CCC 标志义务：强制。],
  [EMC 标准：GB 标准（GB 代表 Guobiao，即国家标准），基于国际 IEC 标准。],
))

#h2[J.5　欧亚经济联盟]

欧亚符合性（EAC）标志（图 J.5）是欧亚经济联盟（EAEU，前欧亚关税同盟 EACU）的产品符合性标志。

#fig("J.5", [欧亚符合性标志（EAC）], image("../figures/figJ.5.svg", width: 16%))

#blist((
  [适用国家：亚美尼亚、白俄罗斯、哈萨克斯坦、吉尔吉斯斯坦和俄罗斯（欧亚经济联盟）[41]。],
  [主管机构：欧亚经济委员会（EEC）。],
  [法律依据：关税同盟技术设备电磁兼容技术法规：CU TR 020/2011 [33]。],
  [EAC 范围：安全、健康、环境保护、电磁兼容及其他技术法规或标准。],
  [电子产品 EAC 标志义务：强制。],
  [需要发射测试：是 [33]。],
  [需要抗扰度测试：是 [33]。],
  [EMC 标准：俄罗斯 GOST-R 标准，大多与欧洲 EN 标准相同。],
))

#h2[J.6　欧盟]

Conformité Européenne（CE）标志（图 J.6）是欧盟的产品符合性标志 [11]。

#fig("J.6", [CE 符合性标志], image("../figures/figJ.6.svg", width: 16%))

#blist((
  [适用国家：欧洲经济区（EEA）：28 个欧盟成员国、挪威、冰岛和列支敦士登（所谓 EEA-EFTA 国家），以及瑞士和土耳其。],
  [主管机构：欧盟。],
  [法律依据：],
))

#blist((
  [EMC 指令（EMCD）：欧洲议会和理事会 2014 年 2 月 26 日关于成员国电磁兼容法律协调的指令 2014/30/EU [42]。注意 EMC 指令可被其他欧盟指令或条例推翻 [2014/30/EU 第 2 条第 3 款]。例如：],
))

#blist((
  [汽车：条例 (EC) 661/2009。EMCD 指南 [21] 指出，受 UNECE 第 10 号法规型式批准的车辆和设备完全排除在 EMCD 范围之外。2019 年 4 月 3 日修订条例 (EC) 661/2009 附件 IV 的委员会条例 (EU) 2019/543 对电磁兼容引用联合国欧洲经济委员会第 10 号法规（UNECE R 10）。],
  [无线电设备：指令 2014/53/EU。RED 根据前言“鉴于”第 (8) 点推翻 EMCD。但在第 3 条第 1b 款中，RED 要求与 EMCD 相同的 EMC 保护。一般而言，RED 下设备的 EMC 测试必须应用与 EMCD 相同的协调 EMC 标准，外加 ETSI EN 301 489-x 系列。],
  [医疗：条例 (EU) 2017/745。医疗器械条例（MDR）第 1 条第 11 款推翻 EMCD。],
  [体外诊断：条例 (EU) 2017/746。体外诊断条例（IVDR）第 1 条第 5 款推翻 EMCD。],
  [CE 标志：关于认可和市场监督的条例 (EC) 765/2008（RAMS）。],
))

#blist((
  [CE 标志范围：安全、健康、环境保护、电磁兼容及其他技术法规或标准。],
  [电子产品 CE 标志义务：强制。但并非所有产品都必须有 CE 标志。仅大多数受新方法指令覆盖的产品强制。禁止把 CE 标志贴到不受至少一个新方法指令覆盖的产品上 [1]。],
  [需要发射测试：是 [42]。],
  [需要抗扰度测试：是 [42]。],
  [EMC 标准：欧洲标准，包括协调标准，通常完全或部分基于国际 ISO 或 IEC 标准，以字母 EN 开头（European Norm）。EN EMC 标准由 CENELEC、CEN 和 ETSI 制定。图 J.7 给出一些 IEC/CISPR 标准及对应 EN 标准。],
))

#fig("J.7", [一些 IEC/CISPR 标准及其对应 EN 标准], image("../figures/figJ.7.svg", width: 62%))

欧盟内 EMC 标准和产品合规的一个重要概念是符合性推定。证明符合协调标准（通过欧盟官方公报 OJEU 发布 [2]）的产品受益于对适用立法相应基本要求（指令和条例）的符合性推定 [40]。协调标准是应欧盟委员会请求为应用欧盟协调立法而采纳的欧洲标准。

应用协调标准或其他标准是自愿的。制造商始终可应用其他技术规范以满足要求（但需承担证明这些技术规范满足基本要求的举证责任，通常通过涉及第三方符合性评估机构的流程——即举证责任倒置）[40]。

#blist((
  [欧洲标准化组织（EOS = CEN、CENELEC、ETSI）发布标准及其撤销日期（DOW）[10]。],
  [欧盟（通过官方公报 OJEU [2]）发布必须应用哪些协调 EMC 标准以获得符合性推定。重要：EMC 标准的 DOW（例如 CENELEC 发布的）不具有法律约束力。EMC 标准失去符合性推定地位的监管/法律日期是欧盟通过 OJEU 发布的停止日期（DOC）。],
  [欧盟在线发布每个欧盟指令的协调标准 [1]。],
))

除协调 EMC 标准外，还有行业特定 EMC 标准，如欧洲民用航空设备组织（EUROCAE）的 ED-14D。ED-14D 标准定义机载设备的环境条件和测试程序。ED-14D 与美国 RTCA DO-160 标准协调 [32]。

#blist((
  [指南：EMCD：检查 EMCD 指南 [21]，确认产品是否属于 EMCD 范围以及是否需要 CE 标志。此外，无线电设备指令合规协会（REDCA）发布了关于 EMCD 的免费技术指导说明（TGN）[3]。],
  [RED：无线电设备指令合规协会（REDCA）发布了关于 RED 的 EUANB 技术指导说明（TGN）[4]。],
))

#h2[J.7　印度]

印度标准协会（ISI）标志（图 J.8）是印度的产品符合性标志，电信工程中心（TEC）标志对电信设备是强制的。

#fig("J.8", [左：电信工程中心（TEC）标志。右：印度标准协会（ISI）标志], image("../figures/figJ.8.svg", width: 40%))

#blist((
  [适用国家：印度。],
  [主管机构：通信与信息技术部，电信设备还包括电信部。],
  [法律依据：Bureau of Indian Standards Act 2016 No. 11、Indian Telegraph Amendment Rules 2017（TEC 标志，电信设备强制测试与认证（MTCTE）认证）。],
  [ISI 标志范围：安全、健康、环境保护、电磁兼容及其他技术法规或标准。],
  [TEC 标志（MTCTE 认证）范围：电信网络性能、最终用户安全以及射频发射。],
  [电子产品 ISI 标志义务：强制认证产品清单可在线查找 [23]。],
  [电子产品 TEC 标志义务：电信设备必须进行 MTCTE 认证，因此必须有 TEC 标志 [22]。],
  [EMC 标准：印度标准局（BIS）制定的印度标准（IS），基于 IEC 和 CISPR 标准 [24]。对于电信设备强制测试与认证（MTCTE），测试和认证程序 TEC 93009 定义适用的 TEC 标准，TEC 标准定义适用的 IEC 或 ETSI 标准。],
))

#h2[J.8　日本]

PSE A 类标签（菱形）是日本特定产品的符合性标志。PSE B 类标签（圆形）是日本非特定产品的符合性标志。PSE 代表 Product Safety Electrical Appliance & Material。经济产业省（METI）决定哪些产品属于 A 类（特定产品）、哪些属于 B 类（非特定产品）。A 类（菱形）与 B 类（圆形）的区别在于 A 类产品必须通过注册符合性评估机构的额外符合性评估 [28]。

干扰自愿控制委员会（VCCI）标志是基于 CISPR 建议的自愿性日本信息技术设备（ITE）符合性标志（图 J.9）。

#fig("J.9", [日本特定电气用品材料（A 类，菱形）、非特定电气用品材料（B 类，圆形）合规标签及干扰自愿控制委员会（VCCI）标志], image("../figures/figJ.9.svg", width: 14%))

#blist((
  [适用国家：日本。],
  [主管机构：经济产业省（METI）。],
  [法律依据：电气用品安全法（DEN-AN 法）。],
  [标签范围：安全（PSE）；EMC 和 EMI（VCCI）。],
  [电子产品 PSE 和 VCCI 标签义务：PSE A 类（菱形）对特定产品强制 [28]；PSE B 类（圆形）对非特定产品强制 [28]；VCCI 为信息技术设备（ITE）发出的无线电骚扰自愿控制。],
  [EMC 标准：基于 CISPR 和 IEC 标准的 JIS 标准。],
))

#h2[J.9　韩国]

韩国认证（KC）标志（图 J.10）是大韩民国（韩国）的产品符合性标志。

#fig("J.10", [韩国认证（KC）标志], image("../figures/figJ.10.svg", width: 12%))

#blist((
  [适用国家：大韩民国（韩国）。],
  [主管机构：EMC：无线电研究所（RRA）；安全：韩国技术与标准局（KATS）。],
  [法律依据：EMC：电波法；安全：电气用品安全管理法。],
  [KC 标志范围：安全、健康和 EMC。],
  [电子产品 KC 标志义务：强制。],
  [EMC 标准：韩国 EMC 标准（KS），大多与国际标准（IEC）相同。参见欧盟—韩国自由贸易协定（FTA）电磁兼容（EMC）和电气安全认证用户指南附件 6 [16]。],
))

#h2[J.10　瑞士]

CH 标志是瑞士符合性标志。瑞士也接受带 CE 标志的产品（依据欧洲共同体与瑞士联邦关于符合性评估相互承认的协定 [6]）（图 J.11）。

#fig("J.11", [瑞士符合性（CH）标志], image("../figures/figJ.11.svg", width: 14%))

#blist((
  [适用国家：瑞士。],
  [主管机构：联邦通信局（OCOM，BAKOM）。],
  [法律依据：2015 年 11 月 25 日第 734.5 号电磁兼容条例（OEMC）。],
  [CH 标志范围：电磁干扰（EMI）、电磁兼容（EMC）。],
  [电子产品 CH 标志义务：产品上必须贴 CH 或 CE。CE 不是强制的（因为 CE 标志属于欧盟）。],
  [需要发射测试：是 [29]。],
  [需要抗扰度测试：是 [29]。],
  [EMC 标准：OCOM 发布 EMC 标准，基本上与 EN 标准相同。],
))

#h2[J.11　台湾]

商品检验标志（图 J.12），也称标准检验局（BSMI）标志或产品安全标志，是台湾信息技术设备（ITE）、音视频设备、电器和无线产品的产品符合性标志。

#fig("J.12", [BSMI 标志是台湾的符合性标志], image("../figures/figJ.12.svg", width: 18%))

#blist((
  [适用国家/地区：台湾。],
  [主管机构：标准检验局（BSMI）。],
  [法律依据：商品检验法及相关法规和指令。],
  [BSMI 标志范围：安全、健康、环境保护、电磁兼容及其他技术法规或标准 [7]。],
  [电子产品 BSMI 标志义务：强制。],
  [EMC 标准：大多数中国国家标准（CNS）源自 IEC 和 CISPR EMC 标准。],
))

#h2[J.12　土耳其]

根据关于 EMC 指令 2014/30/EU 的 EMCD 指南 [21]，EMCD 也适用于土耳其。因此，若 CE 标志的符合性声明翻译成土耳其语，土耳其接受 CE 标志。

对于无线电设备，所用射频决定如何获得批准。若设备使用协调频率（欧盟、土耳其），可应用 RED 2014/53/EU (2014/53/AB)。对于非协调频率（欧盟不允许或未规定的频率），需要土耳其 BTK 型式批准。

TSE 标志是土耳其电子产品的符合性标志（图 J.13），表明产品符合相关土耳其标准（TSE），并允许在产品上和/或包装上使用 TSE 标志。若产品有 CE 符合性，TSE 标志为可选。

TSEK 标志（符合 TSE 标准的符合性证书）是在没有相关土耳其标准且产品未获 CE 认证时的土耳其符合性标志。此类产品须符合土耳其标准学会基于土耳其和/或其他国家条件接受的技术条件。

#fig("J.13", [TSE 标志是土耳其符合性标志], image("../figures/figJ.13.svg", width: 18%))

#blist((
  [适用国家：土耳其。],
  [主管机构：科学技术工业部（SANAYI）、信息和通信技术管理局（BTK）。],
  [法律依据：EMC 指令（EMCD）：ELEKTROMANYETİK UYUMLULUK YÖNETMELİĞİ (2014/30/AB)；无线电设备指令（RED）：TELSİZ EKİPMANLARI YÖNETMELİĞİ TASLAĞI (2014/53/AB)。],
  [需要发射测试：是 [15]。],
  [需要抗扰度测试：是 [15]。],
  [EMC 标准：土耳其标准学会（TSE）发布土耳其 EMC 标准，基本上与 EN 标准相同。],
))

#h2[J.13　英国]

英国（UK）于 2020 年 2 月 1 日脱离欧盟。UKCA 标志（图 J.14）是英国本土（英格兰、威尔士和苏格兰）新的强制符合性标志，表明产品符合英国立法。

北爱尔兰适用特殊规则。北爱尔兰议定书于 2021 年 1 月 1 日生效。只要该议定书有效，北爱尔兰将遵循与制成品投放市场相关的相关欧盟规则 [19]。

从 2023 年 1 月 1 日起，大多数情况下 UKCA 标志必须直接贴在产品上 [20]。在此之前仍可使用 CE 标志。但 CE 标志在英国本土只在英国和欧盟规则保持相同的领域有效。若欧盟修改规则且您基于新规则给产品贴 CE 标志，即使在 2022 年 12 月 31 日之前，也不能用 CE 标志在英国本土销售 [20]。

#fig("J.14", [英国符合性标志（UKCA 标志）是大不列颠的强制符合性标志], image("../figures/figJ.14.svg", width: 18%))

#blist((
  [适用国家：大不列颠（英格兰、苏格兰和威尔士）。北爱尔兰要求 CE 标志 [20]。],
  [主管机构：商业、能源与工业战略部。],
  [法律依据：UK Statutory Instruments 2019/696（Product Safety and Metrology etc. (Amendment etc.) (EU Exit) Regulations 2019）。],
  [UKCA 标志范围：安全、健康、环境保护、电磁兼容及其他法规。],
  [电子产品 UKCA 标志义务：强制。],
  [需要发射测试：是。],
  [需要抗扰度测试：是。],
  [EMC 标准：英国标准学会（BSI）维护 EMC 标准。大多数 EMC 标准与欧盟 EN 标准相同，但使用前缀“BS”表示其为 BSI 作为英国国家标准机构采纳的标准 [20]。],
))

#h2[J.14　美国]

联邦通信委员会（FCC）标志（图 J.15）是美利坚合众国的产品符合性标志。

#fig("J.15", [联邦通信委员会（FCC）标志], image("../figures/figJ.15.svg", width: 18%))

#blist((
  [适用国家：美利坚合众国（USA）。],
  [主管机构：联邦通信委员会（FCC）。],
  [法律依据：47 CFR Part 15 (ITE) [31]、47 CFR Part 18 (ISM) [31]。],
  [FCC 标志范围：电磁干扰（EMI）、电磁兼容（EMC）。],
  [电子产品 FCC 标志义务：适用于电子设备。],
  [需要发射测试：是。],
  [需要抗扰度测试：否（对 FCC 标志）。但例如军用或医疗设备，适用 MIL 或 AAMI 标准，这些标准要求抗扰度测试。],
  [EMC 标准：发射限值：47 CFR [31]。测试方法：FCC MP-5-1986 [17]、IEEE/ANSI C63x。],
))

美国联邦法规（CFR）第 47 编（电信）第 I 章（联邦通信委员会）包含以下各编，可视为美国 EMC 法规：

#blist((
  [Part 15——射频设备。],
  [Part 18——工业、科学和医疗设备（ISM）。],
  [Part 68——电话网络终端设备通信。],
  [Part 87——航空服务。],
  [Part 90——专用陆地移动无线电服务。],
  [Part 97——业余无线电服务。],
))

美国法规与欧盟法规的一个区别是，美国法规（FCC，第 47 编第 I 章）在法律中也规定限值，例如非故意辐射体的传导限值 47 CFR 15.107。而欧盟指令则不同，测试限值规定在 IEC 和/或 ISO 组织发布的 EMC 标准中。另一方面，美国的测试方法大多由标准组织（例如 ANSI、IEEE 或 AAMI）规定。以下是美国最重要的 EMC 标准：

#blist((
  [IEEE/ANSI C63.4：美国国家标准——9 kHz 至 40 GHz 低电压电气和电子设备无线电噪声发射测量方法。涉及传导发射测试、导电接地平面、数字设备、电场测量、线性阻抗稳定网络、低电压电气设备、低电压电子设备、磁场测量、归一化场地衰减、辐射发射测试、无线电噪声发射、无线电噪声功率、场地衰减、非故意辐射体。],
  [IEEE/ANSI C63.10：美国国家标准——无许可证无线设备符合性测试程序。涵盖各种无许可证无线发射机（也称有意辐射体和免许可证发射机）的符合性测试程序，包括但不限于遥控和安全无许可证无线设备、跳频和直接序列扩频设备、防盗装置、无绳电话、医疗无许可证无线设备、无许可证国家信息基础设施（U-NII）设备、入侵探测器、工作频率低于 30 MHz 的无许可证无线设备、自动车辆识别系统以及无线电监管机构授权的其他无许可证无线设备。本标准排除已由其他已发布标准涵盖的无许可证无线设备测试程序（例如无许可证个人通信服务（UPCS）设备）。],
  [IEEE/ANSI C63.15：美国国家标准——电气和电子设备抗扰度测量推荐实践。该抗扰度测试和测试仪器规范推荐实践补充 ANSI C63.4 和 ANSI C63.10 规定的发射测量程序。这些抗扰度测试方法可供希望最大化产品可靠性、通过提高产品抗扰度（超出适用法规要求）或纠正部署中遇到的与法规要求无关的问题来减少客户投诉的制造商使用。本推荐实践一般覆盖 30 Hz 至 10 GHz 频率范围。],
  [IEEE/ANSI C63.17：美国国家标准——无许可证个人通信服务（UPCS）设备电磁与运行兼容性测量方法。建立验证无许可证个人通信服务（UPCS）设备（包括宽带语音和数据设备）符合性的具体测试程序，包括有关射频发射电平和频谱接入程序的适用法规要求。],
  [FCC MP-5-1986：工业、科学和医疗（ISM）设备无线电噪声发射测量方法。],
  [ANSI/AAMI：美国食品药品管理局（FDA）负责定义医疗设备和医疗器械要求。FDA 参考医疗器械促进协会（AAMI）标准进行符合性 [30]。],
  [SAE：SAE International（前身为汽车工程师学会 SAE）是总部在美国、面向各行业工程专业人员（尤其运输行业）的协会和标准制定组织。SAE EMC 标准分为两类：SAE J1113-xx（部件）和 SAE J551-xx（车辆）。许多 SAE EMC 标准已提交 ISO 和 CISPR 国际组织考虑作为国际标准。许多 SAE EMC 标准已成为国际标准并因此撤销，但仍有一些尚未被 ISO 和 CISPR 采纳的现行 SAE EMC 标准。],
  [MIL-STD：MIL-STD 是美国军用标准。以下是两个最重要的美国国防部（DoD）EMC 标准：MIL-STD-461《子系统与设备电磁干扰特性控制要求》，包含发射和抗扰度要求。与 FCC 或 IEEE/ANSI 标准不同，MIL-STD-461 不是法律约束性 EMC 标准，而是合同标准，测试限值和发射电平可协商并可能豁免。该标准最适合以下特点的项目：电子机壳不大于设备机架、电气互连为机壳之间的分立线束、电源输入来自主电源。MIL-STD-461 不应直接应用于电子机壳内模块或整个平台等项目；其原理可作为为这些应用制定合适要求的基础。MIL-STD-464《系统电磁环境效应（E3）要求》是 DoD EMC 标准，建立机载、海上、空间和地面系统（包括相关弹药）的电磁环境效应（E3）接口要求和验证准则。MIL-STD-464 在系统或平台级应用。],
  [RTCA DO-160：包含机载设备环境条件和测试程序，是商用航空电子硬件环境测试的最低标准，由航空无线电技术委员会（RTCA）发布。与 MIL-STD 一样，RTCA DO-160 是合同标准（不具法律约束力）。欧洲民用航空设备组织（EUROCAE）与 RTCA 共同制定标准，并发布相同标准 EUROCAE ED-14D [32]。],
))

#h2[参考文献]

#ref-entry[[1] European Commission (EC). Internal Market, Industry, Entrepreneurship and SMEs - Harmonised Standards. Feb. 13, 2021. URL: https://ec.europa.eu/growth/single-market/european-standards/harmonised-standards_en.]
#ref-entry[[2] European Union (EU). EU Official Journal. Feb. 13, 2021. URL: https://eur-lex.europa.eu/oj/direct-access.html.]
#ref-entry[[3] Radio Equipment Directive Compliance Association (REDCA). European Union Association of Notified Bodies (EUANB) - Technical Guidance Notes (TGN). Feb. 13, 2021. URL: http://redca.eu/Pages/Documents3.htm.]
#ref-entry[[4] Radio Equipment Directive Compliance Association (REDCA). REDCA - Technical Guidance Notes (TGN). Feb. 13, 2021. URL: http://redca.eu/Pages/Documents1.htm#4.]
#ref-entry[[5] ACMA-mandated Electromagnetic Compatibility (EMC) standards. Melbourne, VIC. Australian Communications and Media Authority (ACMA). 2020.]
#ref-entry[[6] Agreement between the European Community and the Swiss Confederation on mutual recognition in relation to conformity assessment - Official Journal L 114 p. 0369 - 0429. European Commission and Swiss Confederation. Apr. 30, 2002.]
#ref-entry[[7] Metrology Bureau of Standards and Inspection (BSMI). BSMI Marks and Labels. Feb. 20, 2021. URL: https://www.bsmi.gov.tw/.]
#ref-entry[[8] Government of Canada. Interference-Causing Equipment Standards. Feb. 12, 2021. URL: https://www.ic.gc.ca/eic/site/smt-gst.nsf/eng/h_sf06127.html.]
#ref-entry[[9] Government of Canada. Normative Test Standards and Acceptable Alternate Procedures. Feb. 12, 2021. URL: https://www.ic.gc.ca/eic/site/ceb-bhst.nsf/eng/h_tt00094.html.]
#ref-entry[[10] CEN and CENELEC. European Standardization Organizations. Feb. 13, 2021. URL: https://www.cencenelec.eu/.]
#ref-entry[[11] European Commission. CE marking. Feb. 26, 2014. URL: https://ec.europa.eu/growth/single-market/ce-marking_en.]
#ref-entry[[12] Australian Communications and Media Authority (ACMA). ACMA mandated EMC standard. Feb. 12, 2021. URL: https://www.acma.gov.au/publications/2019-06/rules/acma-mandated-emcstandard.]
#ref-entry[[13] Australian Communications and Media Authority (ACMA). Follow our rules to supply your electrical product. Feb. 12, 2021. URL: https://www.acma.gov.au/step-1-check-rules-follow.]
#ref-entry[[14] Australian Communications and Media Authority (ACMA). Follow our rules to supply your electrical product. Feb. 12, 2021. URL: https://www.acma.gov.au/step-5-label-your-product.]
#ref-entry[[15] ELEKTROMANYETİK UYUMLULUK YÖNETMELİĞİ (2014/30/AB). Turkish Ministry of Science, Industry and Technology. Oct. 2, 2016.]
#ref-entry[[16] EU-Korea FTA User Guide for Electromagnetic Compatibility (EMC) and Electric Safety Certification. European Commission and Republic of Korea. July 16, 2013.]
#ref-entry[[17] FCC/OST MP-5. FCC Methods of measurement of radio noise emissions from industrial, scientific, and medical equipment. Office of Science and Technology - Federal Communications Commission. 1986.]
#ref-entry[[18] China Government. State Administration for Market Regulation (SAMR). Feb. 13, 2021. URL: http://www.samr.gov.cn.]
#ref-entry[[19] UK Government. Guidance - Placing manufactured goods on the market in Northern Ireland. Dec. 18, 2021. URL: https://www.gov.uk/guidance/placing-manufactured-goods-on-the-marketin-northern-ireland.]
#ref-entry[[20] UK Government. Guidance - Using the UKCA marking. Feb. 13, 2021. URL: https://www.gov.uk/guidance/using-the-ukca-marking.]
#ref-entry[[21] Guide for the EMCD (Directive 2014/30/EU). European Commission (EC). Dec. 19, 2018.]
#ref-entry[[22] TELECOMMUNICATION ENGINEERING CENTRE INDIA. Mandatory Testing & Certification Of Telecommunication Equipment (MTCTE). Oct. 13, 2021. URL: https://www.mtcte.tec.gov.in/.]
#ref-entry[[23] Bureau of Indian Standards - The National Standards Body of India. Following products are covered under Compulsory Registration Scheme. Feb. 13, 2021. URL: https://www.crsbis.in/BIS/products.do.]
#ref-entry[[24] Bureau of Indian Standards - The National Standards Body of India. Public Safety Standards of the Republic of India. Feb. 13, 2021. URL: https://law.resource.org/pub/in/bis/manifest.litd.9.html.]
#ref-entry[[25] Science Innovation and Economic Development (ISED). Certification and Engineering Bureau. Feb. 12, 2021. URL: http://www.ic.gc.ca/eic/site/ceb-bhst.nsf/eng/home.]
#ref-entry[[26] Science Innovation and Economic Development (ISED). Innovation, Science and Economic Development Canada. Feb. 12, 2021. URL: https://www.ic.gc.ca/eic/site/icgc.nsf/eng/home.]
#ref-entry[[27] Science Innovation and Economic Development (ISED). Wireless Program - Frequently asked questions. Feb. 12, 2021. URL: https://www.ic.gc.ca/eic/site/ceb-bhst.nsf/eng/h_tt00051.html#Q19.]
#ref-entry[[28] Trace Ministry of Economy and Industry - Japan (METI). Procedures of the Notifying Suppliers based on the Act. Feb. 13, 2021. URL: https://www.meti.go.jp/english/policy/economy/consumer/pse/procedures.html#p01.]
#ref-entry[[29] Ordinance on Electromagnetic Compatibility. Swiss Confederation. Nov. 25, 2015.]
#ref-entry[[30] Recognized Consensus Standards. U.S. Food and Drug Administration (FDA). URL: https://www.accessdata.fda.gov/scripts/cdrh/cfdocs/cfStandards/results.cfm.]
#ref-entry[[31] Rules and Regulations for Title 47 of the Code of Federal Regulations (CFR). Federal Communication Commission (FCC, USA). URL: https://www.fcc.gov/wireless/bureau-divisions/technologies-systems-and-innovation-division/rules-regulationstitle-47.]
#ref-entry[[32] DO-160 Services. RTCA DO-160G - Environmental Conditions and Test Procedures for Airborne Equipment. Feb. 16, 2021. URL: https://do160.org/rtca-do-160g/.]
#ref-entry[[33] Technical Regulations CU TR 020/2011 on the Electromagnetic Compatibility. Eurasian Customs Union (EACU). 2011.]
#ref-entry[[34] Agência Nacional de Telecomunicações. Act No. 1120, of February 19, 2018. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/index.php/component/content/article?id=1181.]
#ref-entry[[35] Agência Nacional de Telecomunicações. Act No. 2222, of April 20, 2020. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/atos-de-certificacao-de-produtos/2020/1403-ato-2222.]
#ref-entry[[36] Agência Nacional de Telecomunicações. Act No. 4088, of July 31, 2020. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/atos-de-certificacao-de-produtos/2020/1451-ato-4088.]
#ref-entry[[37] Agência Nacional de Telecomunicações. Act No. 950, of February 8, 2018. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/index.php/component/content/article?id=1193.]
#ref-entry[[38] Agência Nacional de Telecomunicações. Resolution No. 662, of March 8, 2016. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/resolucoes/2016/897-resolucao-662.]
#ref-entry[[39] Agência Nacional de Telecomunicações. Resolution No. 715, of October 23, 2019. Feb. 12, 2021. URL: https://www.anatel.gov.br/legislacao/resolucoes/2019/1350-resolucao-715.]
#ref-entry[[40] The ‘Blue Guide’ on the implementation of EU products rules 2016 (2016/C 272/01). European Commission (EC). 2016.]
#ref-entry[[41] Eurasian Economic Union. About the Eurasian Economic Union. Feb. 13, 2021. URL: http://www.eaeunion.org/#about.]
#ref-entry[[42] European Union. Directive 2014/30/EU of the European Parliament and of the Council of 26 February 2014 on the harmonisation of the laws of the Member States relating to electromagnetic compatibility. Feb. 26, 2014. URL: https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32014L0030.]
