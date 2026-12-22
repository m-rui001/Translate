// 第 5 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(5, [采样缺乏导数的纹理])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Maksim Aizenshtein、Matt Pharr　NVIDIA
]
#heading(level: 2)[摘要]
无混叠地渲染高质量图像的一个关键，是利用纹理坐标的一阶微分确定随空间变化的过滤核，以进行纹理贴图查询。在传统光栅化中已发展出多种方法，今天最常用的是在 2×2 像素 quad 中计算相邻像素之差。然而在现代渲染技术中，包括某些延迟着色形式和光线追踪，这并不总是可行。基于光线微分与光线锥的方法已成功应用于光线追踪中的这一问题，但也可以根据投影变换与场景几何解析地计算这些微分。本章推导了这样一种方法：无需辅助存储，计算高效，仅需几十行代码即可实现。补充材料中包含该技术的实现。

#heading(level: 2)[5.1　引言]
现代 GPU 像素着色器提供显式导数函数：HLSL 中的 ddx() 与 ddy()，GLSL 中的 dFdx() 与 dFdy()。这些函数能估计任何表达式的导数，方式是计算与相邻像素的一阶差分。着色器中使用纹理查询函数时，GPU 会依据提供的纹理坐标自动计算此类导数，以确定使用哪个 mip 层以及在该层上过滤多大区域。在现代渲染技术中，这些函数可能不可用或不适用。例如在延迟着色中，若需要在 G-buffer 创建后执行纹理查询，那么对相邻像素的纹理坐标取差……

……若相邻像素属于同一图元，结果尚合理；否则可能错得离谱。在光栅化期间获取纹理时，GPU 会（可以说）处理这种边缘情形，因此无须担心。虽然可以把纹理坐标导数作为额外通道存入 G-buffer，但这会消耗内存与带宽。另一个重要情形是光线追踪。光线微分 \[5\] 等方法可随光线携带导数信息，给出准确的纹理坐标导数估计，从而得到抗锯齿良好的图像，但存储成本相对较高。尤其在 GPU 上，保持光线载荷（ray payload）较小对性能很重要，这一成本可能难以承受。Akenine-Möller 等人 \[1, 2\] 开发了更轻量、效果良好的光线导数表示。这两种方法都可用于计算相机直接可见几何体上的纹理导数，且无需辅助存储。本章方法提供了另一种选择：直接计算场景中任意点的导数，对相机直接可见的点完全准确，无需额外存储。不过，与光线微分和光线锥不同，它在计算次级光线交点的过滤估计时不考虑表面反射或折射的影响；若场景中存在曲面镜面，次级反射处的纹理查询可能出现混叠或模糊。

#heading(level: 2)[5.2　可见点处的纹理坐标导数]
对于位于视锥体内的三角形上的点，在给定相机矩阵（含到屏幕的投影）、三角形顶点的三维坐标、各顶点纹理坐标以及该点时，可以解析地计算该点处三角形纹理坐标的导数。我们的方法先计算三角形上该点处重心坐标的导数，再用链式法则计算纹理坐标导数。（Ewins 等人 \[4\] 描述了相关方法，他们也评估了若干近似，如在整个三角形上取常数的导数。）

我们将在光线追踪中直接可见点的语境下描述该方法，但它同样适用于延迟着色中的纹理查询。本章末尾将讨论如何用该技术为光线追踪器中的次级交点计算近似纹理过滤宽度。

#heading(level: 3)[5.2.1　输入与记号]
我们假定已知相机光线与场景几何体的世界空间交点以及相机矩阵 M，并假定原始三角形顶点 X0、X1、X2 以齐次坐标给出。由于矩阵 M 是从世界空间到屏幕形状的组合投影，我们的策略是先求出交点重心坐标 (u, v) 的屏幕空间导数；一旦已知这些导数，便可通过链式法则轻松得到所需纹理坐标的屏幕空间导数。（更一般地，重心导数可用于计算该点处任意逐顶点插值的导数。）若尚未获得，重心坐标可通过计算由三角形两个顶点与光线交点构成的两个三角形面积，再除以三角形总面积得到；这些重心坐标同样可在世界空间中计算，或使用对应点的二维屏幕空间投影计算。下文用带波浪号的符号表示相应变量的屏幕空间投影：X̃ = MX。　(5.1)　我们将频繁使用符号 w 表示线性形式（行向量）w = (0, 0, 0, 1)。此外，上标索引表示坐标分量。

#heading(level: 3)[5.2.2　概述]
为得到纹理坐标的导数，我们利用单应坐标与重心坐标之间的关系。给定三角形顶点处的三个纹理坐标 (si, ti)，对应重心坐标 (u, v) 的点的 (s, t) 纹理坐标为：(s, t) = (s0, t0) + (s1 – s0, t1 – t0) · u + (s2 – s0, t2 – t0) · v。　(5.2)

我们关心的是屏幕空间中点 X̃ 处 (s, t) 对 (x, y) 坐标的导数，即 d(s, t)\/d(X̃1, X̃2) = ((s1 – s0, s2 – s0), (t1 – t0, t2 – t0)) · d(u, v)\/d(X̃1, X̃2)。　(5.3)

给定重心导数后，纹理导数可用以下着色器代码轻松计算：

```
  float2x2 ComputeTexCoordDerivatives(
        float2x2 dst_dx1x2, float2 st0, float2 st1, float2 st2) {
     float2x2 dtc_duv = float2x2(st1.x - st0.x, st2.x - st0.x,
                          st1.y - st0.y, st2.y - st0.y);
     return mul(dtc_duv, dst_dx1x2);
  }
```
于是我们的任务是计算式 5.3 右端。在考虑如何求值之前，有一个重要技术细节：X̃ 的各坐标并不独立，因此导数不能作为偏导数求值。其依赖性在第三个分量（深度），它通过三角形内的线性屏幕空间插值完全由前两个分量决定。用链式法则改写为偏导数：d(u, v)\/d(X̃1, X̃2) = (∂(u, v)\/∂X̃) · dX̃\/d(X̃1, X̃2)。　(5.4)　再对右侧第一个因子应用链式法则：d(u, v)\/d(X̃1, X̃2) = (∂(u, v)\/∂X) · (∂X\/∂X̃) · dX̃\/d(X̃1, X̃2)。　(5.5)

尽管记号下隐藏着一些微妙之处，式 5.5 右端的三个因子给出了任务的路线图。从左到右：先求重心坐标关于世界空间点 X 的导数；再把它们转换为关于屏幕空间 X̃ 的导数；最后理清屏幕空间中单独的 (x, y) 与完整屏幕空间点 X̃ 之间的关系，得到 x、y 两个独立导数。下面逐个考虑这些因子。

#heading(level: 3)[5.2.3　世界空间导数]
对于式 5.5 右端第一个因子，先定义 A 为由三角形两条边对应的两个向量组成的 2×3 矩阵：A = \[X1 – X0, X2 – X0\]。　(5.6)　于是三角形内具有重心坐标 u、v 的点 X 满足 A \[u; v\] = X – X0。　(5.7)　因此偏导数 ∂(u, v)\/∂X 为 ∂(u, v)\/∂X = A+，　(5.8)　其中 A+ 为 Moore–Penrose 逆，也称伪逆矩阵。虽然 A+ 是 2×4，但相关 2×3 部分有简单闭式。设 A 的列为 A1、A2，叉积记为 ×，则 N̂ = A1 × A2，　(5.9)　A+ = 1\/(N̂ · N̂) \[A2 × N̂; N̂ × A1\]。　(5.10)　计算 A+ 并返回重心坐标关于世界空间坐标偏导数的函数可直接写出。

```
    void BarycentricWorldDerivatives(
          float3 A1, float3 A2,
          out float3 du_dx, out float3 dv_dx) {
       float3 Nt = cross(A1, A2) / dot(Nt, Nt);
       du_dx = cross(A2, Nt);
       dv_dx = cross(Nt, A1);
    }
```
#heading(level: 3)[5.2.4　从世界空间到屏幕空间]
下一步是求式 5.5 右端中间因子。未投影的笛卡尔点 X 可用相机矩阵 M 的逆并除以投影齐次分量之逆得到：X = M⁻¹ X̃ \/ (w M⁻¹ X̃)，　(5.11)　利用乘积法则可由此直接求得偏导数：∂X\/∂X̃ = (M⁻¹ – (M⁻¹ X̃)(w M⁻¹)) \/ (w M⁻¹ X̃)²，　(5.12)　可化简为 ∂X\/∂X̃ = (w M X I – X w) M⁻¹。　(5.13)　相应实现很直接：

由该方程用乘积法则可直接得到偏导 ∂X M⁻¹。

```
  float3x3 WorldScreenDerivatives(
        float4x4 WorldToTargetMatrix , float4x4 TargetToWorldMatrix ,
        float4 x) {
     float wMx = dot(WorldToTargetMatrix[3], x);
     float3x3 dx_dxt = (float3x3)TargetToWorldMatrix;
     dx_dxt[0] -= x.x * TargetToWorldMatrix[3].xyz;
     dx_dxt[1] -= x.y * TargetToWorldMatrix[3].xyz;
     dx_dxt[2] -= x.z * TargetToWorldMatrix[3].xyz;
     return dx_dxt;
  }
```
#heading(level: 3)[5.2.5　深度导数]
最后须求屏幕空间深度关于屏幕空间 x、y 的导数，以计算式 5.5 右端最后一个因子。对三角形可显式求值，因为此时深度在屏幕空间中是线性的；但为适用于其他表面，这里采用更一般的方法。局部上曲面可写为隐式 F(x, X̃) = 0。　(5.14)　由隐函数定理，dX̃3\/d(X̃1, X̃2) = –(∂F\/∂(X̃1, X̃2)) · (dF\/dX̃3)⁻¹，　(5.15)　而 dF\/dX̃ = (∂F\/∂X) · (∂X\/∂X̃)。　(5.16)　这里 x 是齐次向量，最后一个坐标不显式出现在 F 中，因此 F 不依赖它。可得 ∂F\/∂X = \[γ n, 0\]，　(5.17)

其中 n 为曲面单位法线的线性形式，γ 为其某个缩放。结合式 5.13、5.16 与 5.17，得 dF\/dX̃ = w M X \[γ n, –n, 0\] · X M⁻¹。　(5.18)　记 ñ = \[n, –n, 0\] · X M⁻¹。　(5.19)　再把各分量合并回式 5.15：∂X̃3\/∂(X̃1, X̃2) = –ñ1,2 \/ ñ3。　(5.20)　下标为协变坐标。因此，若已知该点处曲面法线，就得到了深度导数：

```
    float2 DepthGradient(
          float4 x, float3 n, float4x4 TargetToWorldMatrix) {
       float4 n4 = float4(n, 0);
       n4.w = -dot(n4.xyz, x.xyz);
       n4 = mul(n4, TargetToWorldMatrix);
       n4.z = max(abs(n4.z), 0.0001) * sign(n4.z);
       return n4.xy / -n4.z;
    }
```
#heading(level: 3)[5.2.6　综合起来]
将式 5.8、5.13、5.20 代入式 5.5，即得重心坐标关于屏幕空间坐标的所需导数。下面函数利用前面定义的函数计算对应值并返回导数：

```
    float2x2 BarycentricDerivatives(
          float4 x, float3 n, float3 x0, float3 x1, float3 x2,
          float4x4 WorldToTargetMatrix , float4x4 TargetToWorldMatrix) {
       // Derivatives of barycentric coordinates with respect to
       // world-space coordinates (Section 5.2.3).
       float3 du_dx, dv_dx;
       BarycentricWorldDerivatives(x1 - x0, x2 - x0, du_dx, dv_dx);

       // Partial derivatives of world-space coordinates with respect
       // to screen-space coordinates (Section 5.2.4). (Only the
       // relevant 3x3 part is considered.)
       float3x3 dx_dxt = WorldScreenDerivatives(WorldToTargetMatrix ,
                                      TargetToWorldMatrix , x);

       // Partial derivatives of barycentric coordinates with respect
       // to screen-space coordinates.
       float3 du_dxt = du_dx.x * dx_dxt[0] + du_dx.y * dx_dxt[1] +
                   du_dx.z * dx_dxt[2];
       float3 dv_dxt = dv_dx.x * dx_dxt[0] + dv_dx.y * dx_dxt[1] +
                   dv_dx.z * dx_dxt[2];
```
```

     // Derivatives of barycentric coordinates with respect to
     // screen-space x and y coordinates (Section 5.2.5).
     float2 ddepth_dXY = DepthGradient(x, n, TargetToWorldMatrix);
     float wMx = dot(WorldToTargetMatrix[3], x);
     float2 du_dXY = (du_dxt.xy + du_dxt.z * ddepth_dXY) * wMx;
     float2 dv_dXY = (dv_dxt.xy + dv_dxt.z * ddepth_dXY) * wMx;
     return float2x2(du_dXY, dv_dXY);
  }
```
#heading(level: 2)[5.3　进一步应用]
#heading(level: 3)[5.3.1　三线性采样]
若只需要三线性采样，可以直接得到小数 mip 层级的表达式。式 5.3 左端矩阵把屏幕空间切向量变换为纹理空间切向量。只考虑单位长度切向量 v：u = (d\/d(X̃1, X̃2)) (w · s, h · t) · v，　(5.21)　其中 w、h 分别为纹理宽度与高度。可以问：向量 v 经变换后，哪个方向（u 的方向）使缩放最小、哪个使缩放最大？这两个方向即纹理采样的各向异性方向，缩放因子即各向异性大小；它们分别是该矩阵的左奇异向量与奇异值。若只需三线性采样，只需奇异值确定要采样的 mip 层。此时有几种选择：；使用最大奇异值；；使用最小奇异值；；使用奇异值谱中的其他值。取奇异值谱之外的值必然导致模糊或混叠。使用最大奇异值会产生最平滑但可能模糊的结果；使用最小奇异值会产生最锐利但可能混叠的结果；也可以在两者之间插值取折中。实际 mip 层为所选值的以 2 为底对数。

#heading(level: 3)[5.3.2　次级光线交点]
为在次级交点处计算准确过滤核，尤其经过曲面镜面散射后，需要随光线携带一些信息。可应用前述方法，或采用 Belcour 等人 \[3\] 更精细的方法。不过在许多情况下，用次级点在直接可见时会有的相同导数来近似其纹理坐标导数效果尚可 \[6\]。然而我们的技术要求可见点位于视锥体内，次级交点未必如此。此时可以把点旋转到视锥体内；把它放在视轴上效果良好。Möller 与 Hughes \[7\] 描述了一种生成此类旋转矩阵的高效算法。

#heading(level: 3)[5.3.3　材质图]
当通过材质图（而非固定材质）评估材质时，导数可作为材质图系统的输入。若系统支持自动微分，则每个样本的导数都能被正确求值。

#heading(level: 2)[5.4　对比]
图 5-1 与图 5-2 展示各向异性过滤与从 mip 0 进行双线性过滤的效果对比；图 5-3 给出累积双线性过滤作为参考。

#heading(level: 2)[5.5　结论]
我们提出了一种高效计算光线追踪与延迟着色中纹理导数的方法，它完全基于可见点的局部几何与相机投影矩阵。它不能直接处理次级光线交点，此时过滤宽度估计不准确，尤其在镜面反射情况下。但对于直接可见点以及不关心该问题的应用，我们的方法有效。

#fig([图 5-1], [各向异性过滤。], image("../figures/ch05_fig01.png", width: 11.98cm))
#fig([图 5-2], [从 mip 0 进行双线性过滤。], image("../figures/ch05_fig02.png", width: 11.98cm))
#fig([图 5-3], [从 mip 0 进行累积双线性过滤。], image("../figures/ch05_fig03.png", width: 11.98cm))
#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Crassin, C., Boksansky, J., Belcour, L., Panteleev, A., and Wright, O. Improved shader and texture level of detail using ray cones. Journal of Computer Graphics Techniques (JCGT), 10(1):1–24, 2021. http:\/\/jcgt.org\/published\/0010\/01\/01\/.])
#refentry("[2]", [Akenine-Möller, T., Nilsson, J., Andersson, M., Barré-Brisebois, C., Toth, R., and Karras, T. Texture level of detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, pages 321–345. Apress, 2019. DOI: 10.1007\/978-1-4842-4427-2\_20.])
#refentry("[3]", [Belcour, L., Yan, L.-Q., Ramamoorthi, R., and Nowrouzezahrai, D. Antialiasing complex global illumination effects in path-space. ACM Transactions on Graphics, 36(4), Jan. 2017. DOI: 10.1145\/3072959.2990495.])
#refentry("[4]", [Ewins, J. P., Waller, M. D., White, M., and Lister, P. F. Mip-map level selection for texture mapping. IEEE Transactions on Visualization and Computer Graphics, 4(4):317–329, Oct. 1998. DOI: 10.1109\/2945.765326.])
#refentry("[5]", [Igehy, H. Tracing ray differentials. In Proceedings of the 26th Annual Conference on Computer Graphics and Interactive Techniques, pages 179–186, 1999. DOI: 10.1145\/311535.311555.])
#refentry("[6]", [Li, Y. K. Mipmapping with bidirectional techniques. https:\/\/blog.yiningkarlli.com\/2018\/10\/bidirectional-mipmap.html, October 28, 2018.])
#refentry("[7]", [Möller, T. and Hughes, J. F. Efficiently building a matrix to rotate one vector to another. Journal of Graphics Tools, 4(4):1–4, 1999. DOI: 10.1080\/10867651.1999.10487509.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
