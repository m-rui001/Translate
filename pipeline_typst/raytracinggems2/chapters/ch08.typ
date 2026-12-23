// 第 8 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(8, [反射与折射公式])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Eric Haines　NVIDIA
]
#heading(level: 2)[摘要]
表面会反射。玻璃、水等类似材质既反射又折射。反射与折射公式是光线追踪的核心，但在文献中并不容易找到生成光线所需的向量形式。本章是简化、理想条件下确定出射光线方向的参考。

#heading(level: 2)[8.1　反射]
对镜面反射表面，反射公式为 r = i – 2(i · n) n，　(8.1)　其中 i 为入射光线方向，n 为表面法线，r 为反射方向，见图 8-1。此形式中法线应为归一化（长度为 1）；法线可指向任一方向（向上或向下），公式仍有效。入射光线方向不必归一化，出射方向向量计算所得长度与入射向量相同。本书源代码网站上的伪代码很简单：

```
    void ReflectionDirection(Vector I, Vector N, Vector & R)
    {
       R = I - 2*VecDot(I,N)*N;
    }
```
#heading(level: 2)[8.2　折射]
照到水、玻璃或其他透明材质上的光，既可从表面反射，也可沿折射方向进入介质。这些材料还有一个额外因子决定其如何影响光线：折射率（index of refraction \/ refractive index）\[6\]。从物理上说，光在材质中的速度……

#fig([图 8-1], [反射与折射术语。], image("../figures/ch08_fig01.png", width: 11.98cm))
……等于真空光速除以该材质的折射率。材质的这一取值通常随波长变化，这正是棱镜工作及我们看到彩虹的原因；温度与压力也会影响折射率，例如热霾。在渲染中，我们常简化为折射率在各波长上恒定，因而只有一条折射光线方向。折射率的测量标准化为在正常环境条件下取黄色“钠双线”中心波长（约 589 纳米）处。真空的折射率精确定义为 1.0，空气及其他气体略高于 1.0。水的折射率为 1.333，窗玻璃为 1.52，金刚石为 2.417 \[3, 5\]。折射率通常用希腊字母 η 表示，读作“eta”。斯涅尔定律 \[3\] 指出，当光从一种介质进入另一种介质时，入射角 θ1 的正弦与折射角 θ2 的正弦与其各自折射率 η1、η2 满足 η1 sin θ1 = η2 sin θ2。　(8.2)　例如从空气进入水时，η1 基本为 1.0，η2 为 1.333；若入射角 θ1 为 60 度，则出射角 θ2 为 arcsin(sin(60)\/1.333)，即 40.51 度。又如从水族箱玻璃壁进入其中的水时，η1 为 1.52，η2 为 1.333。从高折射率介质进入……

……低折射率介质时，可能发生全内反射 \[3, 7\]，此时没有透射：η1 sin θ1 \/ η2 ；1。　(8.3)　整理该式可计算临界角：θ1 = arcsin(η2\/η1)。　(8.4)　对玻璃到水的例子，全内反射发生在入射角大于 arcsin(1.333\/1.52)（约 61.28 度）时。考虑到这种可能性，下面伪代码计算归一化折射方向 T，并仅在未发生全内反射时返回 true。它假定入射光线方向 I 也已归一化。注意 n1 代表 η1，n2 代表 η2。

```
    bool TransmissionDirection(float n1, float n2,
          Vector I, Vector N, Vector & T)
    {
       float eta = n1/n2; /* relative index of refraction */
       float c1 = -VecDot(I, N); /* cos(theta1) */
       float w = eta*c1;
       $"float" "c2m" = (w-"eta")*(w+"eta"); /* cos^2("theta2") - 1 */$
       if (c2m < -1.0f)
          return false; /* total internal reflection */
       T = eta*I + (w-sqrt(1.0f+c2m))*N;
       return true;
    }
```
这是 Bec 的方法 \[1\] 之一，在预期光线方向归一化时很高效。其他可比公式包括 Whitted 的公式 \[4\]（不假定入射方向归一化）以及 Heckbert 的两种方法 \[2\]（其中第二种通过使用更多除法减少了总运算数）。Heckbert \[2\] 与 Pharr 等人 \[3\] 给出了推导。反射与折射光线对表面着色的贡献强度是第 9 章的主题。

#heading(level: 2)[参考文献]
#refentry("[1]", [Bec, X. Faster refraction formula, and transmission color filtering. Ray Tracing News, 10(1), 1997. http:\/\/www.raytracingnews.org\/rtnv10n1.html.])
#refentry("[2]", [A. S. Glassner, editor. An Introduction to Ray Tracing. Academic Press Ltd., 1989. http:\/\/bit.ly\/AITRT.])
#refentry("[3]", [Pharr, M., Jakob, W., and Humphreys, G. Physically Based Rendering: From Theory to Implementation. Morgan Kaufmann, third edition, 2016. http:\/\/www.pbr-book.org\/.])
#refentry("[4]", [Whitted, T. An improved illumination model for shaded display. Communications of the ACM, 23(6):343–349, 1980. DOI: 10.1145\/358876.358882.])
#refentry("[5]", [Wikipedia. List of refractive indices. https:\/\/en.wikipedia.org\/wiki\/List\_of\_refractive\_indices. Last accessed January 26, 2021.])
#refentry("[6]", [Wikipedia. Refractive index. https:\/\/en.wikipedia.org\/wiki\/Refractive\_index. Last accessed January 26, 2021.])
#refentry("[7]", [Wikipedia. Total internal reflection. https:\/\/en.wikipedia.org\/wiki\/Total\_internal\_reflection. Last accessed January 26, 2021.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
