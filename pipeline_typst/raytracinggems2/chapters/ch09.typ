// 第 9 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(9, [Schlick 菲涅耳近似])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Zander Majercik　NVIDIA
]
#heading(level: 2)[摘要]
反射与折射强度用 Fresnel 反射方程的近似——Schlick 近似——来建模。本章介绍 Schlick 近似，分析它与完整 Fresnel 反射方程相比的误差，并说明在光线追踪电介质（非导体）材料时采用它的动机；进一步在金属表面语境下讨论 Schlick 近似，并给出一种更准确模拟金属反射率的可能扩展。

#heading(level: 2)[9.1　引言]
光线追踪中光线击中表面时，需要计算有多少光应沿该光线返回（对主光线是返回相机，对次级光线是返回前一个路径顶点）。击中表面后沿光线返回的光要么从表面反射，要么发生折射。某些材料（如玻璃）既反射又折射光：对这类材料，入射光线的一部分能量被反射，其余被折射。

#heading(level: 2)[9.2　Fresnel 方程]
反射与折射强度随材料的折射率 η 及入射光角度 θi（相对表面法线的入射角）而变化。当光线穿过折射率为 η1 的材料，以角度 θi 击中折射率为 η2 的材料时，反射部分由 Fresnel 方程给出：

角度 θi 的 Fresnel 方程为：

#align(center, image("../figures/ch09_eq01.svg", width: 10.02cm))
s 与 p 下标表示光的偏振：s 垂直于传播方向，p 平行。多数光线追踪器忽略光的偏振，简单地对两式取平均，得到最终反射强度 R = (Rs + Rp)\/2。

#heading(level: 2)[9.3　Schlick 近似]
Fresnel 方程精确但计算复杂。计算机图形学中常改用更简单的近似——Schlick 近似：$R(θ_i) = R_0 + (1 – R_0)(1 – cos θ_i)^5$，　(9.3)　其中 θi 仍为入射光线角度，R0 为材料在法向入射时的反射率（代入 θi = 0 即可验证）。Schlick 近似的代码如下：

```
   /** Compute reflectance , given the cosine of the angle of incidence and the
       reflectance at normal incidence. */
  vec3 schlickFresnel(vec3 R0, float cos_i) {
     return lerp(R0, vec3(1.0f), pow((1.0f - cos_i), 5.0f));
  }
```
Schlick 近似比完整 Fresnel 方程计算快得多。在优化实现中，它可快 32 倍，平均误差小于 1% \[4\]。此外，Schlick 近似只依赖法向入射反射率 R0（许多材料已知），而 Fresnel 方程依赖折射率 η1 与 η2。

#note([可对任意材质界面的反射率使用 Schlick 近似;最常见与空气的边界只需法向入射反射率。])
#fig([图 9-1], [Fresnel 方程曲线：s 偏振（蓝）、p 偏振（红）、s 与 p 偏振的平均（紫色虚线）以及 Schlick 近似（绿）。x 轴为入射光角度（θi，单位度），y 轴为……], image("../figures/ch09_fig02.svg", width: 11.98cm))
#align(center, image("../figures/ch09_eq03.svg", width: 11.58cm))
#note([入射光被反射;Schlick 近似与平均 Fresnel 方程吻合;Fresnel 取 η1=1、η2=1.5(空气\/玻璃界面,光从空气入射),Schlick 法向入射反射率取 0.04。])
图 9-1 给出光线穿过空气（η = 1.0）击中玻璃（η = 1.5）时，反射辐射亮度随入射角的变化。图中显示 s 偏振、p 偏振、二者平均及 Schlick 近似的反射率。相对平均后的 Fresnel 方程，Schlick 近似平均误差小于 1%，在入射角 85° 处最大误差约 3.6%。关键洞见是：对 Rs 与 Rp 取平均本身已引入对偏振反射率的近似，若入射光偏振不均匀，该近似误差可能很高（偏振在光线追踪中的经典讨论见 Wolff 与 Kurlander \[5\]）。既然这已是近似，就有理由用简单多项式拟合近似曲线，而不必计算完整 Fresnel 再取平均——Schlick 近似正是如此。

#heading(level: 2)[9.4　电介质与导体]
到目前为止谈到的反射\/折射材料都是电介质——不导电的材料，如水、木材或石头。导电的材料（如金属）称为导体。导体需要更高级形式的 Fresnel 方程，增加一个参数称为消光系数（κ）。消光系数表示光在体积中的衰减（振幅减小）——消光系数越低，材料导电性越弱。光线穿过折射率为 ηd 的电介质、以入射角 θi 击中折射率为 ηc、消光系数为 κ 的导体时，反射率为 Rs = (a² + b² – 2a cos θi + cos² θi) \/ (a² + b² + 2a cos θi + cos² θi)，　(9.4)　Rp = Rs (a² + b² – 2a sin θi tan θi + sin² θi tan² θi) \/ (a² + b² + 2a sin θi tan θi + sin² θi tan² θi)，　(9.5)　其中 a² 与 b² 由式 (9.6) 与 (9.7) 给出：

#align(center, image("../figures/ch09_eq04.svg", width: 12.34cm))
当消光系数 κ 设为 0 时，这些方程简化为电介质 Fresnel 方程（式 9.1 与 9.2）。9.5　金属反射率建模的近似：复 Fresnel 方程比原 Fresnel 方程更复杂、计算更昂贵。而且实际使用复 Fresnel 方程时，很难获得更高计算代价本应带来的物理正确性收益（Hoffman 对此有讨论 \[2\]）。因此，我们希望像对电介质一样，继续对导体使用 Schlick 近似（或其他近似）。

#fig([图 9-2], [铝在 450 nm 波长下，复 Fresnel 方程（品红）、Schlick 近似（绿）与重新参数化的 Schlick–Lazányi 近似（青）给出的反射率。], image("../figures/ch09_fig05.svg", width: 11.98cm))
#align(center, image("../figures/ch09_eq06.svg", width: 11.46cm))
#note([波长,a 为标量值。])
……电介质。实践中最简单且效果良好的选择，是对 R0 使用 RGB 颜色值（而非式 9.3 中的标量值），以近似可见光谱上不同的反射行为；使用 RGB 颜色还允许用同一材质着色器同时评估金属与电介质的反射强度。即便使用 RGB 颜色，Schlick 近似对导体计算时仍可能误差显著，尤其在掠射角（Gulbrandsen \[1\] 给出了专门处理掠射角的参数化）。该误差可用 Lazányi–Schlick 近似 \[3\] 减小：它在 RGB Schlick 近似中增加一个误差项以考虑金属：$R(θ_i) = R_0 + (1 – R_0)(1 – cos θ_i)^5 – a cos θ_i (1 – cos θ_i)^α$，　(9.8)　其中 R0 为法向入射的 RGB 反射率，a 与 α 为可配置参数；可使用默认 α = 6。

#note([脚注 3:式 9.8 给出 RGB Schlick 近似的误差项(与 Hoffman \[2\] 一致),与 Lazányi 和 Szirmay-Kalos \[3\] 以 η、κ 参数化的原始论文略有不同。])
参数 a 按材质基于 Lazányi 误差项最大处角度的 Fresnel 反射率计算。a 的精确方程及 alpha 默认值的推导见 Hoffman \[2\]。Lazányi–Schlick 近似代码如下：

```
   /** Return reflectance , given the cosine of the angle of incidence and the
      reflectance at normal incidence. */
  vec3 schlickLazanyi(vec3 R0, float cos_i, vec3 a, float alpha) {
     return schlickFresnel(R0, cos_i) -
           a * cos_i * pow(1 - cos_i, alpha);
  }
```
图 9-2 显示铝在 450 nm 波长下，复 Fresnel 方程、基本 Schlick 近似与重新参数化 Schlick–Lazányi 近似的反射率曲线。与复 Fresnel 方程相比，Schlick 近似平均误差 1.5%，最大误差 6.6%；重新参数化的 Schlick–Lazányi 近似接近得多，平均误差 0.22%，最大误差 0.65%。

#heading(level: 2)[参考文献]
#refentry("[1]", [Gulbrandsen, O. Artist friendly metallic Fresnel. Journal of Computer Graphics Techniques, 3(4):64–72, 2014. http:\/\/jcgt.org\/published\/0003\/04\/03\/.])
#refentry("[2]", [Hoffman, N. Fresnel equations considered harmful. In Eurographics Workshop on Material Appearance Modeling, pages 7–11, 2019. DOI: 10.2312\/mam.20191305.])
#refentry("[3]", [Lazányi, I. and Szirmay-Kalos, L. Fresnel term approximations for metals. In World Society for Computer Graphics, pages 77–80, Jan. 2005.])
#refentry("[4]", [Schlick, C. An inexpensive BRDF model for physically-based rendering. Computer Graphics Forum, 13(3):233–246, 1994. DOI: 10.1111\/1467-8659.1330233.])
#refentry("[5]", [Wolff, L. B. and Kurlander, D. J. Ray tracing with polarization parameters. IEEE Computer Graphics and Applications, 10(6):44–55, 1990. DOI: 10.1109\/38.62695.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
