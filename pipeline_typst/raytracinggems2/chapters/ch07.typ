// 第 7 章（自动生成 + 译文叠加）
#import "../template.typ": *
#pchead(7, [面向光线锥的纹理坐标梯度估计])
#block(above: 0.2em, below: 0.8em)[
  #set par(first-line-indent: 0pt, leading: 0.75em)
  #set text(size: 10pt, fill: luma(70))
  Wessam Bahnassi　NVIDIA
]
#heading(level: 2)[摘要]
光线锥被提出作为一种快速近似方法，用于在光线追踪着色器配置中为特定纹理采样计算合适的 mip 层索引。虽然原技术完成了计算最终 mip 层索引所需的全部数学，本章以不同方式重构该问题，依托硬件已支持的指令。这样得到的视觉效果几乎相同，着色器代码更便利，并进一步简化、减少了指令数；不过我们并不声称这必然会带来更好的性能。

#heading(level: 2)[7.1　背景]
实时光线追踪下的纹理采样，与在像素着色器之外的着色器阶段采样纹理面临相同限制：缺少纹理坐标导数，因而无法依赖硬件逻辑为给定样本选择合适的 mip 层索引。特别是硬件无法在内部推导屏幕空间导数，导致不能使用诸如 HLSL 的 Texture.Sample()（其内部会计算合适的 mip 层索引）这类采样函数。手动计算正确纹理 mip 层索引的技术已有若干，《Ray Tracing Gems》\[2\] 中发表了最新的方法，其中提到两种技术：光线微分与光线锥。光线锥计算比光线微分更快，且对实时渲染能给出良好质量。本章详细介绍计算一条随发射光线传播、在击中表面后继续跟随的锥体的过程，并利用每次命中处的锥体尺寸，为命中三角形采样的纹理计算合适 mip 层索引。计算从一个基于三角形的细节层次（LOD）值开始，

再叠加两个因子：基于距离与基于法线的因子。完整计算得到一个 mip 层索引，可传给 HLSL 的 Texture.SampleLevel() 等函数。由于该方法计算的是 mip 层索引，该计算（至少其中一部分）与纹理相关——这很合理，因为相同采样位置下不同纹理尺寸会得到不同 mip 层索引。对光线锥，可以把数学分成两部分：依赖 UV 坐标的部分与依赖纹理尺寸的部分。这样在相同 UV 坐标处采样多个纹理时可减少重复计算；但依赖纹理尺寸的部分必须对每个纹理重复。这首先需要以某种方式获得纹理尺寸，可将其作为着色器常量传入，或调用 HLSL 的 Texture.GetDimensions() 等函数。下面的代码清单给出了该技术的完整 HLSL 实现，并演示了用这些函数采样纹理的伪代码。

```
  float2 TriUVInfoFromRayCone(
     float3 vRayDir, float3 vWorldNormal , float vRayConeWidth ,
     float2 aUV[3], float3 aPos[3], float3x3 matWorld)
  {
     float2 vUV10 = aUV[1]-aUV[0];
     float2 vUV20 = aUV[2]-aUV[0];
     float fTriUVArea = abs(vUV10.x*vUV20.y - vUV20.x*vUV10.y);

     float3 vEdge10 = mul(aPos[1]-aPos[0],matWorld);
     float3 vEdge20 = mul(aPos[2]-aPos[0],matWorld);
     float3 vFaceNrm = cross(vEdge10, vEdge20); // In world space

     // Triangle-wide LOD offset value
     float fTriLODOffset = 0.5f*log2(fTriUVArea/length(vFaceNrm));
     float fDistTerm = vRayConeWidth * vRayConeWidth;
     float fNormalTerm = dot(vRayDir, vWorldNormal);

     return float2(fTriLODOffset , fDistTerm/(fNormalTerm*fNormalTerm));
  }

  float TriUVInfoToTexLOD(uint2 vTexSize, float2 vUVInfo)
  {
     return vUVInfo.x + 0.5f*log2(vTexSize.x * vTexSize.y * vUVInfo.y);
  }

  // Compute ray cone parameters for a particular UV coordinate set.
  float2 vTriUVInfo = TriUVInfoFromRayCone(...);

  // Then for each texture to be sampled on that
  // UV coordinate set, do:
  uint2 vSize;
  tex.GetDimensions(vSize.x, vSize.y);
  float fMipIndex = TriUVInfoToTexLOD(vSize, vTriUVInfo);
  float4 vSample = tex.SampleLevel(sampler, vUV, fMipIndex);
```
下一节将说明，光线锥技术中的计算还可以进一步精简。

#heading(level: 2)[7.2　光线锥梯度]
硬件纹理采样支持多个层级。用 HLSL 术语说，Texture.SampleLevel() 是可直接使用的最低层采样函数：调用者负责提供 mip 层索引，函数最多提供三线性过滤（混合 8 个纹素）。在高端的 Texture.Sample() 只需采样位置，依赖硬件内部计算 mip 层索引，甚至可在内部混合多于 8 个纹素——例如采样器请求各向异性采样时。如前所述，Texture.Sample() 需要满足光线追踪着色器中不成立的条件。两者之间，HLSL 提供 Texture.SampleGrad()：它接收的不是特定 mip 层索引，而是 Texture.Sample() 在内部发挥全部能力所需的导数信息。Texture.SampleGrad() 不受 Texture.Sample() 所受限制，因此可以像 Texture.SampleLevel() 一样在光线追踪着色器中工作。对光线锥而言，Texture.SampleGrad() 相比 Texture.SampleLevel() 有几项好处：1. 梯度仅是 UV 坐标集的属性，而 mip 层索引同时取决于 UV 坐标集与纹理尺寸。使用 Texture.SampleGrad() 可让着色器跳过所有与纹理相关的计算（如纹理尺寸与 mip 层索引计算），意味着执行的着色器指令更少，使用也更方便。2. 若采样器要求，Texture.SampleGrad() 还能支持各向异性过滤，前提是所提供的导数包含各向异性。不过本章不讨论各向异性导数数学，因为目标是为标准三线性过滤情形提供快速计算；若只需普通三线性过滤，则不需要各向异性采样导数数学。支持光线锥各向异性的细节请参考 Möller 等人 \[1\]。Texture.SampleGrad() 的一个可能缺点是：它比 Texture.SampleLevel() 复杂得多，因此执行可能更慢。

为使用 Texture.SampleGrad()，必须修改光线锥数学，使其计算 UV 导数而非 mip 层索引。概念很简单：光线锥在整个光线追踪过程中跟踪像素尺寸。在任意命中点，光线锥可投影到命中表面上；投影尺寸表示所投影像素覆盖了多大三角形面积，也就表示该像素覆盖了多少 UV 坐标面积。由于 UV 梯度将用于各向同性三线性过滤，无须精确知道梯度方向或二者夹角，可以安全地假定其夹角为 90°。于是可假定被覆盖的 UV 坐标面积为正方形，其面积平方根即边长。所得梯度可取任意两个相互垂直、长度等于该边长的二维向量；为简单起见，我们使用 $("side"_("length"), 0)$ 与 $(0, "side"_("length"))$。下面的代码清单给出该思路的示例实现。可见梯度计算需要的指令更少：不再需要查询纹理尺寸，也移除了 mip 层索引计算所需的 log2() 调用。注意此清单中的计算按四边形面而非三角形面处理，这省去了几次不必要的乘法，且不影响最终结果，因为计算只关心覆盖比。

```
  float4 UVDerivsFromRayCone(
     float3 vRayDir, float3 vWorldNormal , float vRayConeWidth ,
     float2 aUV[3], float3 aPos[3], float3x3 matWorld)
  {
     float2 vUV10 = aUV[1]-aUV[0];
     float2 vUV20 = aUV[2]-aUV[0];
     float fQuadUVArea = abs(vUV10.x*vUV20.y - vUV20.x*vUV10.y);

     float3 vEdge10 = mul(aPos[1]-aPos[0],matWorld);
     float3 vEdge20 = mul(aPos[2]-aPos[0],matWorld);
     float3 vFaceNrm = cross(vEdge10, vEdge20);
     float fQuadArea = length(vFaceNrm);

     float fNormalTerm = abs(dot(vRayDir,vWorldNormal));
     float fPrjConeWidth = vRayConeWidth/fNormalTerm;
     float fVisibleAreaRatio = (fPrjConeWidth*fPrjConeWidth)/fQuadArea;

     float fVisibleUVArea = fQuadUVArea*fVisibleAreaRatio;
     float fULength = sqrt(fVisibleUVArea);
     return float4(fULength ,0,0,fULength);
  }

  // Compute ray cone parameters for a particular UV coordinate set.
  float4 vUVGrads = UVDerivsFromRayCone(...);
```
#fig([图 7-1], [示例应用程序生成的对比图像。], image("../figures/ch07_fig01.png", width: 12.47cm))
```

    // Then for each texture to be sampled on that
    // UV coordinate set, do:
    float4 vSample = tex.SampleGrad(sampler, vUV, vUVGrads.xy, vUVGrads.zw);
```
#heading(level: 2)[7.3　对比与结果]
我们对 Texture2D.SampleLevel() 与 Texture2D.SampleGrad() 两种光线锥实现的质量与性能进行了比较。图 7-1 的视觉对比显示两者差异很小，这源于为 Texture2D.SampleGrad() 所作的数学重构。请注意差异图像中的原始范围在 0 到 1\/255 之间，为便于人眼分辨已将颜色大幅放大；差异图像放大的是对比图中红框区域。把两幅图像分别与参考的 Texture2D.Sample() 实现比较时，两种光线锥实现的差异比率相近。差异有两个原因：第一，光线锥本身使用近似以加速计算，因此原实现与这里基于梯度的方法都会与参考实现存在偏差；

#block(above: 0.7em, below: 0.35em, width: 100%)[#set par(first-line-indent: 0pt)
#set text(size: 9.4pt, weight: "bold")
表 7-1　在 NVIDIA RTX 3080 显卡上收集的性能结果。]
时间　Mip 2　Mip 3　Mip 4　Mip 5　Texture2D.Sample() 7.15 ms 69,136 254,604 77,100 0　原始光线锥 21.23 ms 5,208 169,262 209,900 16,470　带梯度的光线锥 24.33 ms 5,202 169,234 209,924 16,480

……第二，Texture2D.Sample() 与 Texture2D.SampleGrad() 内部的 mip 层索引，很可能与着色器中手写的实现不同，也可能因硬件厂商而异。这略微降低了以 Texture2D.Sample() 作为 mipmapping 结果绝对参考的价值：例如一种实现可能略微偏向更高细节的 mipmap，另一种则可能偏向相反方向；这些差异还可能因数据访问模式与缓存机制而影响性能。表 7-1 的比较数据来自以实例化在单次绘制调用中把一个简单静态带纹理三维立方体绘制 1000 次：所有实例相同并相互叠加，采用大于等于深度测试，以最大化像素着色器调用次数。这一点很重要，因为否则性能差异太小，在典型渲染场景中很容易淹没在噪声里。像素着色器使用双线性采样器、mipmap 采用点过滤，采样 6 张不同的 2048 × 2048 32 位（ARGB8888）纹理。每张纹理在不同 mip 中颜色不同，以便统计各 mip 采样的像素数。表中比较三种纹理采样方式：标准 Texture2D.Sample()（本测试以像素着色器运行，故可用）、原始光线锥计算加 Texture2D.SampleLevel()（通过模拟主光线），以及使用带梯度的光线锥采样（Texture2D.SampleGrad()）。时间是在 RTX 3080 GPU 上测得的完整场景渲染时间。表中的“Mip”列表示纹理各 mip 层产生的像素数；每一行像素总数相同，但各 mip 间的分布随技术而异。请注意每个像素采样纹理 6 次、再乘以 1000 次运行，因此实际纹理采样数为表中数字乘以 6000。

#fig([图 7-2], [性能测试生成的图像。被采样纹理的尺寸为 2048 × 2048。], image("../figures/ch07_fig02.png", width: 11.98cm))
#align(center, image("../figures/ch07_eq03.png", width: 9.42cm))
表 7-1 与图 7-2 展示了三种技术的差异。显然光线锥相比直接的 Texture2D.Sample() 指令代价很大。不过有趣的是，梯度方法虽在此特定测试设置下总体似乎略微偏向细节较少的 mipmap，却比原始光线锥方法带来了性能损失。验证生成的着色器反汇编时，梯度方法采样纹理确实只产生原始光线锥一半的指令数；这把性能差异指向了测试 GPU 上 Texture2D.SampleGrad() 指令本身的成本。该测试场景也未能体现算术指令节省的好处，因为它完全受纹理采样限制。请记住该测试作了高度夸张：典型场景通常不会有 1000 层重复绘制。典型场景中原始光线锥与梯度方法之间的性能差异可能完全看不出来，但简化代码与使用 Texture2D.SampleGrad() 采样本身带来的便利就是不错的收益。

#heading(level: 2)[7.4　示例代码]
本章所述技术的示例代码可在本书的 GitHub 源代码仓库获取。应用面向 D3D12 编写，含多条代码路径以展示此处提及的各种技术之间的差异。场景为一个从环绕相机观察的立方体，按用户选择的模式用光栅化或光线追踪绘制。模式如下：1. 模式 1：用光栅化绘制，使用标准 HLSL 指令 Texture2D.Sample()，作为 mipmapping 质量的参考，也是应用初始模式。2. 模式 2：用光线追踪绘制，使用 Texture2D.SampleLevel() 采样纹理，mip 层索引固定为 0（最详细层）；因缺少 mipmapping，视觉上会有严重混叠。3. 模式 3：用光线追踪绘制，使用 Texture2D.SampleLevel() 采样，按原始光线锥实现计算 mip 层索引。4. 模式 4：用光线追踪绘制，使用 Texture2D.SampleGrad() 采样，按本章所述新方法计算 mip 层索引。按键盘上对应数字（1–4）即可在模式间切换。

#heading(level: 2)[7.5　结论]
光线锥是在无法获得屏幕导数（如光线追踪着色器）的环境中支持 mipmapped 纹理的简单快速方式。本章提出一种基于 Texture2D.SampleGrad() 的光线锥实现，作为原始光线锥与 Texture2D.SampleLevel() 所需拆分方案更方便的替代。视觉结果与原始光线锥非常接近。该方法减少了原始光线锥实现中的算术运算，但已表明使用 Texture2D.SampleGrad() 指令会有性能代价，取决于应用瓶颈，可能超过算术指令节省带来的收益。

#heading(level: 2)[参考文献]
#refentry("[1]", [Akenine-Möller, T., Crassin, C., Boksansky, J., Belcour, L., Panteleev, A., and Wright, O. Improved shader and texture level of detail using ray cones. Journal of Computer Graphics Techniques, 10(1):1–24, 2021. http:\/\/jcgt.org\/published\/0010\/01\/01\/.])
#refentry("[2]", [Akenine-Möller, T., Nilsson, J., Andersson, M., Barré-Brisebois, C., Toth, R., and Karras, T. Texture level of detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller, editors, Ray Tracing Gems, chapter 20, pages 321–345. Apress, 2019.])
#note([本章依据知识共享署名-非商业性使用-禁止演绎 4.0 国际许可(CC BY-NC-ND 4.0，http:\/\/creativecommons.org\/licenses\/by-nc-nd\/4.0\/)开放获取，允许在任何媒介或格式中非商业性使用、分享、分发与复制，须适当署名原作者、提供许可链接并注明是否修改；不得分享由本章或其部分改编的材料。除非另有说明，本章图片与其他第三方材料均包含在本章许可内；超出许可范围使用须另行取得版权持有人许可。])
