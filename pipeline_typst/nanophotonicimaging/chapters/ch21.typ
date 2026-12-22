#import "../template.typ": *
#chapter(21, "用于显微与吸收光谱的实验室尺度软 X 射线源")[
#chap-author[Matthias Müller、Klaus Mann]
#chap-affil[德国格廷根激光实验室 eV.,Hans-Adolf-Krebs-Weg 1,37077 Göttingen,德国]

#block(width: 100%, above: 0.2em, below: 0.9em)[
 #set par(leading: 0.78em, spacing: 0.7em, first-line-indent: 0em)
 #text(weight: "bold")[摘要] 软 X 射线显微和吸收光谱是在多个科学领域高分辨率成像与样品化学分析极其有用的工具。然而,由于所需软 X 射线辐射的高光子通量,这两类方法迄今几乎只在同步辐射源进行。因此人们努力发展发射软 X 射线光谱范围($lambda = 1$–5 nm)的台式源。此处介绍由脉冲气体射流产生激光等离子体源的进展,可建造几乎无碎屑、紧凑且长期稳定的 X 射线源。基于该源建造了工作波长 $lambda = 2.88$ nm 的紧凑软 X 射线显微镜(空间分辨率 50 nm),并用于各种测试和生物物体成像。此外建立了实验室尺度 NEXAFS 光谱仪,可可靠分析 250 到 1250 eV 光子能量间不同吸收边。
]
#text(size: 9pt)[PACS 主题分类:07.85.Fv · 07.85.Nc · 07.85.Tt · 32.30.Rj · 52.38.Ph · 52.50.Dg · 52.50.Jm · 61.10.Ht · 68.37.Yz · 78.70.Dm]

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[21.1 使用脉冲气体射流的台式软 X 射线源]]
产生强软 X 射线辐射的激光产生等离子体源基于气团靶和 Nd:YAG 激光系统(波长 $lambda = 1064$ nm,脉冲能量 700 mJ,脉宽 7 ns,重复率 5 Hz),示意于图21.1。辐射特性强烈依赖所用气体(见图21.3a,b):低原子序数气体(如氧和氮)的光子发射谱由单个孤立线组成,而高原子序数气体(氩、氪、氙)由于可能电子跃迁数更多而呈准连续。

#figfile("21.1", [德国格廷根激光实验室台式激光产生软 X 射线等离子体源示意图(左)和照片(右)], width: 88%)

脉冲气体射流由快阀后的锥形喷嘴(直径 $d_1 approx 550$ µm,$d_2 approx 300$ µm,锥半角 $7 degree$)产生。后者基于 Proch-Trickl 装置[1],由压电盘平移器产生短气体脉冲($t_"open" = 900$ µs),允许运行期间背景压约 $5 dot 10^(-3)$ mbar(气体压 $p = 10$–20 bar)。

与采用固体或液体靶的替代激光产生等离子体源相比,气体射流源有几个优势,特别是:
• 碎屑产生低,即清洁,
• 靶材料连续供应,
• 长期稳定性。

然而由于气体射流粒子密度降低,峰值亮度明显较小,因为等离子体尺寸增大到数百微米。通过使用团簇束靶[2]或双流气团靶[3]已取得提高气体密度的进展。另一个成功方法是产生所谓"桶形激波",对从喷嘴发出的超声流施加小背景压 $p_b$([4],见图21.2a)。通过该桶形激波系统时,粒子局部集中形成高密度区。把激光束聚焦到其中一个激波后的高密度区,可电离更多气体原子,产生更亮更小等离子体(见图21.2b)。对 $lambda = 2.88$ nm 孤立氮线,源峰值亮度提高一个数量级到 $3.15 dot 10^(16)$ photons/(mm² mrad s)。

#figfile("21.2", [a "桶形激波"中等离子体产生示意:通过 X 射线透明背景气体(He,$p_b > 10$ mbar)局部约束靶气体原子,允许相比标准膨胀到真空($p_b < 10^(-4)$ mbar)在距喷嘴更远处点燃等离子体。b 针孔相机图像指示 $lambda = 2.88$ nm 等离子体强度,叠加在真空条件和 He 气氛中气体射流的 Schlieren 图像上[4]], width: 88%)

软 X 射线等离子体的发射特性不仅受靶气体及其粒子密度影响,也受激光参数影响。用两个脉冲能量约相同(500 mJ,$lambda = 1064$ nm)但脉宽分别为 7 ns 和 170 ps 的激光器研究激光脉宽影响[5]。由图21.3汇总可见,等离子体发射谱特性明显受脉宽(即功率密度)影响:亮度强烈增强,某些发射线超过 10 倍。皮秒谱显著移向更短波长,因为更高功率密度导致更高电离度。

通过把谱与使用磁流体动力学代码的模型计算比较,获得电子温度和密度,指示等离子体最大可达到电离度。例如图21.3c显示 ns 和 ps 激光激发氩等离子体的测量与计算发射谱。模拟所得平均电子温度为 ps 等离子体 66 eV(比 ns 大 33%),而电子密度约高 3 倍($22.4 dot 10^(19)$ eV/cm³)。伴随更高激发度,ps 激光产生等离子体也明显更小,可由软 X 射线敏感针孔相机监测(见图21.3c插图)。

#figfile("21.3", [激光脉宽对氮(a)和氪(b)来自 ns(红)和 ps(蓝)激光等离子体发射谱的影响(靶气压 10 bar,200 nm Al 滤片,100 脉冲平均)。c ns 和 ps 激光的氩发射谱测量与计算比较及相应针孔相机图像[5]], width: 90%)

最近对激光产生等离子体角发射特性的研究表明,向后方向软 X 射线发射强烈占优。这可解释为沿激光束方向光程更短从而气体射流再吸收减少。相比先前选择的 90° 几何,在相对于入射激光束 30° 角利用发射软 X 射线辐射时,等离子体强度增强 1.6 倍(见图21.4)。此外等离子体有效辐照面积小 4 倍,源位置稳定性提高 5 倍。

#figfile("21.4", [与入射激光束成 90° 和 30° 拍摄的氪等离子体针孔相机图像(100 脉冲平均)], width: 66%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[21.2 软 X 射线显微]]
得益于碳和氧之间高吸收对比,"水窗"光谱范围($lambda = 2.3$–4.4 nm)透射 X 射线显微非常适合生物样品研究。使用 Fresnel 波带片作为高放大物镜,在同步辐射源已达到约 10 nm 空间分辨率[6]。然而为铺平软 X 射线显微更广泛传播的道路,也明确需要台式系统。虽然该领域已取得相当进展[7–10],这类显微镜仍需进一步紧凑和简化。利用脉冲氮气射流靶长期稳定且几乎无碎屑的激光产生等离子体,安装并测试了在水窗区 $lambda = 2.88$ nm 运行的极紧凑软 X 射线显微镜[11,12]。该台式软 X 射线显微镜装置示于图21.5a。它基本上由第21.1节所述激光产生等离子体源、椭球聚光镜、标准光刻技术制造的 Fresnel 波带片物镜、软 X 射线敏感背照 CCD 相机组成,全部集成到基础压 $10^(-6)$ mbar 的真空系统。

#figfile("21.5", [a 台式软 X 射线显微镜照片。b 椭球聚光镜后沿光轴不同位置 $lambda = 2.88$ nm 软 X 射线空间强度分布;在 $z = 0$ mm(物面)最小斑直径约 400 µm(FWHM)。c–f 软 X 射线显微图:c Siemens 星,d 硅胶体,e 细菌耐辐射奇球菌(DSM no. 20539)和 f 藻类 *Trachelomonas oblonga*(SAG 1283-11)。放大倍率和曝光时间分别从 175 到 500、5 min 到 60 min。a、e、f 经 AIP Publishing 许可重印自[12]。d 经 Optical Society of America 许可重印自[11]], width: 90%)

氮等离子体发射的软 X 射线辐射由钛(Ti)滤片滤波以阻挡带外辐射,确保在 $lambda = 2.88$ nm 波长对样品单色照射。通过测量沿光轴不同位置强度分布优化掠入射聚光镜调节。图21.5b显示不同相机位置对应分布。焦面测得一 Gaussian 状空间分布,直径约 400 µm(FWHM),代表软 X 射线显微镜物面。

为评估显微镜性能,成像 Siemens 星测试图。图21.5c显示相应显微图,指示约 10 µm 视场内几乎均匀照明。所有方向可分辨约 50 nm 结构[12]。此外研究各种生物和地质样品(见图21.5d,e)。这些物体特征形状清晰可见,但因样品厚度几乎无明显内部结构。由于等离子体亮度相对低,显微图信噪比相当低。然而所展示系统提供光子通量可扩展的各种机会(见第21.1节),同时保持显微镜紧凑性,特别是软 X 射线源固有清洁性。

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[21.3 X 射线吸收光谱]]
软 X 射线辐射另一个突出应用是吸收光谱,通过把芯能级电子激发到更高未占据态探测 X 射线吸收边精细结构(近边 X 射线吸收精细结构——NEXAFS)。由于初态和末态能级都依赖所涉及分子键及其化学环境,近边精细结构的光谱特征代表样品"分子指纹"。因此 NEXAFS 光谱是成分表面分析非常常用的分析方法,如今是同步辐射最重要应用之一[13]。然而与软 X 射线显微相反,迄今用实验室尺度源只进行过少数几次[14–17],尽管可获得与储存环辐射几乎相同的结果。

在格廷根激光实验室(LLG),已发展基于激光产生软 X 射线等离子体源的紧凑光谱仪并用于 NEXAFS 测量。图21.6显示台式光谱仪当前装置,它使用凹面平场光栅和软 X 射线敏感 CCD 相机。在同步辐射,吸收光谱主要通过用单色辐射激发记录总电子产额进行。相反,实验室尺度源发射的宽带辐射允许多色光谱方法。

#figfile("21.6", [实验室尺度 NEXAFS 光谱仪示意图(上)和照片(下)], width: 72%)

迄今已在各种元素软 X 射线吸收边进行相当数量 NEXAFS 研究。图21.7a 简要概览目前碳 K 边测得谱,显示聚酰亚胺[16]、腐殖物质和 Luvisol 有机质[18]。光谱特征差异指出例如芳香、酚和羰基官能团的不同影响。

#figfile("21.7", [用 LLG 紧凑光谱仪在各种吸收边获取的 NEXAFS 谱:a 聚酰亚胺、腐殖酸、富里酸和淋溶土全土[19]的 C K 边谱;b NaCl 的 Cl L 边谱[20]指示 EXAFS 振荡,与相应同步辐射结果[21]比较;c PCMO 概览谱[22];d 各种 Mn 化合物的 O K 边和 Mn L 边谱[23];e 不同厚度赤铁矿样品的 O K 边和 Fe L 边谱], width: 90%)

此外在 Si、S、Cl(见图21.7b,[20])、Ca[24]、O[22,23]吸收边进行 NEXAFS 研究,并首次用实验室尺度装置在光子能量 >500 eV 的 Mn、Fe、Cu L 边进行[22,23,25](图21.7c–e)。所有情形光谱特征与同步辐射所得谱极好一致。光谱仪能量分辨率在 430 eV 光子能量约 $E/(Delta E) approx 450$。然而需要更高光谱分辨率,例如分析 Fe 氧化物以分辨 530 eV 附近边前特征及 700 到 725 eV 间 L₃,₂ 峰下分裂。

除研究不同吸收边外,该软 X 射线源用于钙钛矿型锰氧化物 Pr₀.₇Ca₀.₃MnO₃(PCMO)时间分辨 NEXAFS。泵浦-探测实验揭示氧 K 边的微小变化,源于光诱导相变[22],与同步辐射数据[26]吻合良好。

由于软 X 射线在空气中平均自由程短(仅几毫米),台式光谱仪 NEXAFS 实验迄今在高真空中进行,排除许多有趣样品的谱学研究。为克服该限制,建造新样品室,用两个氮化硅膜作真空窗(见图21.8a,b),也可在大气条件下测量样品。

在该样品室于不同条件(即真空、空气和氦)记录 NEXAFS 谱,例如结晶四水或六水氯化钙的钙 L 边和氧 K 边[25]。显然钙 L 边在所有条件都可进行 NEXAFS 测量(见图21.8c)。然而氧信号在真空和空气中缺失(见图21.8d)。真空测量期间,晶体结构随大气压降低从四水或六水合物变为无水畸变"金红石结构"[27],因此检测不到水迹。空气中这些水合物结构仍存在,但在氮 K 边以上强吸收使其无法测量。因此氦吹扫对敏感样品恰当研究必不可少。

#figfile("21.8", [a 氦吹扫样品室图和 b 照片。c Ca L 边和 d 不同条件记录 CaCl₂·H₂O 的 O K 边谱。经 American Vacuum Society 许可重印自[25]], width: 82%)

#block(above: 0.9em, below: 0.6em)[#text(size: 12pt, weight: "bold")[21.4 展望]]
目前台式光谱仪 NEXAFS 研究在透射模式进行,需要很薄样品(约 100 nm)。反射几何实验也可研究不能制备用于透射测量的厚样品。此外利用掠入射软 X 射线短穿透深度(小于 30 nm),反射测量将产生高度表面敏感信息。因此将修改装置以同时实现透射和反射模式 NEXAFS 实验。

软 X 射线显微镜应扩展为 STED 集成 X 射线纳米镜。结合两种方法因互补成像对比可全面研究生物物体。这样除样品纯成像外,无需在不同装置间转移样品即可获得化学组成信息。

此外,台式 EUV 源可用于微光刻波长 $lambda = 13.5$ nm 的计量应用,例如材料测试或光化传感器鉴定。

#refhead()
#refs-list(
 [1. Proch, D., Trickl, T.: A high-intensity multi-purpose piezoelectric pulsed molecular beam source. Rev. Sci. Instrum. *60*(4), 713–716 (1989)],
 [2. Kubiak, G., Richardson, M.: US Patent 5,577,092 (1996)],
 [3. Fiedorowicz, H., Bartnik, A., Daido, H., Choi, I., Suzuki, M., Yamagami, S.: Strong extreme ultraviolet emission from a double-stream xenon/helium gas puff target irradiated with a Nd:YAG laser. Opt. Commun. *184*(1–4), 161–167 (2000)],
 [4. Mey, T., Rein, M., Großmann, P., Mann, K.: Brilliance improvement of laser-produced soft x-ray plasma by a barrel shock. New J. Phys. *14*(7), 073045 (2012)],
 [5. Müller, M., Kühl, F.-C., Großmann, P., Vrba, P., Mann, K.: Emission properties of ns and ps laser-induced soft x-ray sources using pulsed gas jets. Opt. Express *21*(10), 12831 (2013)],
 [6. Chao, W., Fischer, P., Tyliszczak, T., Rekawa, S., Anderson, E., Naulleau, P.: Real space soft x-ray imaging at 10 nm spatial resolution. Opt. Express *20*(9), 9777–9783 (2012)],
 [7. Berglund, M., Rymell, L., Peuker, M., Wilhein, T., Hertz, H.: Compact water-window transmission x-ray microscopy. J. Microsc. *197*(3), 268–273 (2000)],
 [8. Jansson, P., Vogt, U., Hertz, H.: Liquid-nitrogen-jet laser-plasma source for compact soft x-ray microscopy. Rev. Sci. Instrum. *76*, 043503 (2005)],
 [9. Legall, H., Blobel, G., Stiel, H., Sandner, W., Seim, C., Takman, P., Martz, D., Selin, M., Vogt, U., Hertz, H., Esser, D., Sipma, H., Luttmann, J., Höfer, M., Hoffmann, H., Yulin, S., Feigl, T., Rehbein, S., Guttmann, P., Schneider, G., Wiesemann, U., Wirtz, M., Diete, W.: Compact x-ray microscope for the water window based on a high brightness laser plasma source. Opt. Express *20*(16), 18362–18369 (2012)],
 [10. Takman, P.A., Stollberg, H., Johansson, G.A., Holmberg, A., Lindblom, M., Hertz, H.M.: High-resolution compact x-ray microscopy. J. Microsc. *226*(2), 175–181 (2007)],
 [11. Müller, M., Mey, T., Niemeyer, J., Mann, K.: Table-top soft x-ray microscope using laser-induced plasma from a pulsed gas jet. Opt. Express *22*(19), 23489 (2014)],
 [12. Müller, M., Mey, T., Niemeyer, J., Lorenz, M., Mann, K.: Table-top soft x-ray microscopy with a laser-induced plasma source based on a pulsed gas-jet. AIP Conf. Proc. *1764*, 030003 (2016)],
 [13. Stöhr, J.: NEXAFS spectroscopy. Springer, Berlin (2003)],
 [14. Przemyslaw, W., Duda, M., Bartnik, A., Sarzynski, A., Wegrzynski, L., Nowak, M., Jancarek, A., Fiedorowicz, H.: Compact system for near edge X-ray fine structure (NEXAFS) spectroscopy using a laser-plasma light source. Opt. Express *26*(7), 8260–8274 (2018)],
 [15. Mantouvalou, I., Witte, K., Grötzsch, D., Neitzel, M., Günther, S., Baumann, J., Jung, R., Stiel, H., Kanngießer, B., Sandner, W.: High average power, highly brilliant laser-produced plasma source for soft X-ray spectroscopy. Rev. Sci. Instrum. *86*, 035116 (2015)],
 [16. Peth, C., Barkusky, F., Mann, K.: Near-edge x-ray absorption fine structure measurements using a laboratory-scale XUV source. J. Phys. D Appl. Phys. *41*(10), 105202 (2008)],
 [17. Vogt, U., Wilhein, T., Stiel, H., Legall, H.: High resolution x-ray absorption spectroscopy using a laser plasma radiation source. Rev. Sci. Instrum. *75*, 4606 (2004)],
 [18. Sedlmair, J., Gleber, S.-C., Peth, C., Mann, K., Niemeyer, J., Thieme, J.: Characterization of refractory organic substances by NEXAFS using a compact X-ray source. J. Soils Sediments *12*, 24–34 (2012)],
 [19. Sedlmair, J.: Soft x-ray spectromicroscopy of environmental and biological samples. Ph.D. thesis, Universität Göttingen (2011)],
 [20. Olschewski, M.: Aufbau und Charakterisierung eines Absorptions- und Reflektionsspektrometers für den EUV-Bereich unter Verwendung eines laserinduzierten Plasmas. Master's thesis, TU Clausthal (2012)],
 [21. Kasrai, M., Fleet, M., Bancroft, G., Tan, K., Chen, J.: X-ray-absorption near-edge structure of alkali halides: the interatomic-distance correlation. Phys. Rev. B *43*(2), 1763–1772 (1991)],
 [22. Großmann, P., Rajkovic, I., More, R., Norpoth, J., Techert, S., Jooß, C., Mann, K.: Time resolved near-edge X-ray absorption fine structure spectroscopy on photo-induced phase transitions using a tabletop soft-X-ray spectrometer. Rev. Sci. Instrum. *83*, 053110 (2012)],
 [23. Schellhorn, M.: Präparation von Probensystemen pedochemisch relevanter Metallverbindungen zur Untersuchung durch ein tabletop Röntgen-Nahkanten Spektrometer. Master's thesis, Universität Hohenheim (2015)],
 [24. Kühl, F.-C.: Nah-Kanten-Absorptionsspektroskopie im weichen Röntgenbereich bei Atmosphärendruck. Bachelor's thesis, HAWK Göttingen (2013)],
 [25. Kühl, F.-C., Müller, M., Schellhorn, M., Mann, K., Wieneke, S., Eusterhues, K.: Near edge X-ray absorption fine structure spectroscopy at atmospheric pressure with a table-top laser-induced soft X-ray source. J. Vac. Sci. Technol. A *34*, 041302 (2016)],
 [26. Rini, M., Zhu, Y., Wall, S., Tobey, R.-I., Ehrke, H., Garl, T., Freeland, J.-W., Tomioka, Y., Tokura, Y., Cavalleri, A., Schoenlein, R.-W.: Transient electronic structure of the photoinduced phase of Pr₀.₇Ca₀.₃MnO₃ probed with soft X-ray pulses. Phys. Rev. B *80*, 155113 (2009)],
 [27. Galasso, F.S.: Structure and properties of inorganic solids. In: Kurti, N., Smoluchowski, R. (eds.) International Series of Monographs in Solid State Physics. Elsevier, Amsterdam (2013)],
)
]
