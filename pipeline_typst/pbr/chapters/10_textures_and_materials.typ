// 10 Textures and Materials
#import "../cetz_figs.typ": *
= 第 10 章 纹理与材质

上一章介绍的双向反射分布函数（BRDF）和双向透射分布函数（BTDF）只解决了描述表面如何散射光这一问题的一部分。虽然它们描述了光在表面上某一点如何被散射，但渲染器还需要确定表面某一点上存在#emph[哪些] BRDF 和 BTDF，以及它们的参数是什么。本章将描述一种解决这一问题的程序化着色机制。

#raw("pbrt") 的方法包含两个组成部分：纹理，用于描述某个标量或光谱值在表面上的空间变化；以及材质，它在表面上的点处对纹理求值，以确定其关联 BSDF 的参数。通过材质将纹理的图案生成职责与反射模型的实现分离开来，使得二者可以以任意方式组合，从而更容易创建出丰富多样的外观。

在 #raw("pbrt") 中，#emph[纹理]是一个相当宽泛的概念：它是一个函数，将某个定义域中的点（例如表面的 $(u , v)$ 参数空间或 $(x , y , z)$ 物体空间）映射到另一个定义域中的值（例如光谱或实数）。系统中提供了多种纹理类的实现。例如，#raw("pbrt") 包含表示零维函数的纹理，它们返回常量，以支持在所有位置参数值都相同的表面。图像贴图纹理是二维函数，它使用二维像素值数组来计算特定点处的纹理值（将在 10.4 节中介绍）。甚至还有一些纹理函数，它们基于其他纹理函数计算出的值来求值。

纹理可能是最终图像中高频变化的一个来源。图 10.1 展示了一幅因纹理而产生严重锯齿的图像。虽然第 8 章介绍的非均匀采样技术可以减轻这种锯齿的视觉影响，但更好的解决方案是实现能够根据采样速率调整自身频率内容的纹理函数。对于许多纹理函数而言，以这种方式计算其频率内容的合理近似并进行抗锯齿并不太困难，而且比通过提高图像采样率来减少锯齿要高效得多。

#figure(
  [
#image("/figures/Textures_and_Materials__sphere-point-vs-ewa.jpg", width: 455.0pt)
  ],
  caption: [图 10.1：纹理锯齿。两个球体都应用了相同的网格纹理，并且每个像素都在其中心处采样。左侧球体未进行抗锯齿；由于纹理的频率高于像素采样率，因此产生了严重的锯齿。右侧球体的纹理函数考虑了图像采样率，对函数进行了预滤波并去除了高频细节，因此即使每个像素只有一个样本，也能得到抗锯齿的结果。],
  numbering: none,
  gap: 8pt,
)

本章第一节将讨论纹理锯齿问题及其一般解决方案。随后我们将介绍基本的纹理接口，并通过多种纹理函数演示其用法。在定义纹理之后，最后一节 10.5 将介绍 #raw("Material") 接口及若干种实现。

== 10.1 纹理采样与抗锯齿

第 8 章中的采样任务令人沮丧，因为从一开始我们就知道锯齿问题无法彻底解决。无论图像采样率多高，几何边缘和硬阴影所具有的无限频率内容都必然会在最终图像中造成锯齿。（我们唯一的安慰是，只要使用足够多且位置得当的样本，就能将这种残留锯齿的视觉影响降低到可以接受的程度。）

所幸，对于纹理而言，问题从一开始并没有这么困难：纹理函数通常要么具有便于使用的解析形式，使我们能够在采样前去除过高的频率；要么可以在计算函数值时谨慎处理，从一开始就避免引入高频。在纹理实现中认真解决这一问题后——本章余下部分都将这样做——通常每个像素只需一个样本，就足以渲染出没有纹理锯齿的图像。（当然，要充分降低光照计算中的蒙特卡洛噪声，则可能是另一回事。）

为了消除纹理函数中的锯齿，必须解决两个问题：

+ 必须计算纹理空间中的采样率。屏幕空间中的采样率可由图像分辨率和像素采样率得知，但这里我们需要确定场景中某个表面上的相应采样率，从而得到纹理函数被采样的速率。

+ 给定纹理采样率后，必须运用采样理论来指导纹理值的计算，使纹理值的变化频率不高于该采样率所能表示的频率（例如，从纹理函数中去除超出奈奎斯特极限的频率）。



本节余下部分将依次讨论这两个问题。

=== 10.1.1 确定纹理采样率

考虑一个任意纹理函数，它是位置 $T (upright(p))$ 的函数，并定义在场景中的某个表面上。如果忽略可见性所带来的复杂情况——即另一个物体可能遮挡图像中相邻样本所对应的表面，或者该表面在图像平面上的范围可能有限——那么这个纹理函数也可以表示为图像平面上点 $(x , y)$ 的函数 $T (f (x , y))$，其中 $f (x , y)$ 是将图像点映射到表面点的函数。因此，$T (f (x , y))$ 给出了在图像位置 $(x , y)$ 处看到的纹理函数值。

作为这一思路的一个简单示例，考虑将二维纹理函数 $T (s , t)$ 应用于一个垂直于 $z$ 轴的四边形，该四边形的顶点位于世界空间中的点 $(0 , 0 , 0)$、$(1 , 0 , 0)$、$(1 , 1 , 0)$ 和 $(0 , 1 , 0)$。如果放置一台沿 $z$ 轴方向观察的正交相机，使该四边形恰好充满图像平面，并且四边形上的点 $upright(p)$ 按以下方式映射到二维 $(s , t)$ 纹理坐标：

#align(center)[$ s = upright(p)_(x) t = upright(p)_(y) , $]

那么 $(s , t)$ 与屏幕 $(x , y)$ 像素之间的关系就很直接：

#align(center)[$ s = frac(x, x_(upright(r))) t = frac(y, y_(upright(r))) , $]

其中整幅图像的分辨率为 $(x_(upright(r)) , y_(upright(r)))$（图 10.2）。因此，若图像平面中的采样间距为一个像素，则 $(s , t)$ 纹理参数空间中的采样间距为 $(1 / x_(upright(r)) , 1 / y_(upright(r)))$，纹理函数必须去除所有频率高于该采样率所能表示范围的细节。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f02.svg", width: 246.6pt)
  ],
  caption: [图 10.2：如果使用正交投影观察一个四边形，并使该四边形恰好充满图像平面，那么很容易计算 $(x , y)$ 像素坐标中的采样率与纹理采样率之间的关系。],
  numbering: none,
  gap: 8pt,
)

像素坐标与纹理坐标之间的这种关系，以及由此确定的二者采样率之间的关系，是决定纹理函数所允许的最高频率内容的关键信息。作为一个稍复杂的示例，给定一个各顶点具有 $(u , v)$ 纹理坐标、并通过透视投影观察的三角形，可以解析地求出图像平面上各采样点之间 $u$ 和 $v$ 的差值。在图形处理器变得可编程之前，这种方法正是其纹理抗锯齿的基础。

对于更复杂的场景几何、相机投影以及到纹理坐标的映射，要精确确定图像位置与纹理参数值之间的关系困难得多。所幸，对于纹理抗锯齿，我们并不需要能够对任意 $(x , y)$ 计算 $f (x , y)$，而只需找出图像中某一特定点处，像素采样位置的变化与由此产生的纹理采样位置变化之间的关系。这个关系由该函数的偏导数 $∂ f / ∂ x$ 和 $∂ f / ∂ y$ 给出。例如，可以利用它们求得 $f$ 值的一阶近似：

#align(center)[$ f (x' , y') ≈ f (x , y) + (x' - x) frac(∂ f, ∂ x) + (y' - y) frac(∂ f, ∂ y) . $]

如果这些偏导数随距离 $x' - x$ 和 $y' - y$ 的变化很缓慢，那么这就是一个合理的近似。更重要的是，这些偏导数的值分别给出了像素在 $x$ 和 $y$ 方向上移动一个像素时纹理采样位置变化的近似值，因此可以直接得到纹理采样率。例如，在前面的四边形示例中，$∂ s / ∂ x = 1 / x_(upright(r))$、$∂ s / ∂ y = 0$、$∂ t / ∂ x = 0$ 和 $∂ t / ∂ y = 1 / y_(upright(r))$。

在一般情况下求这些导数值的关键在于第 3.6.1 节中定义的 #raw("RayDifferential") 结构中的信息。该结构由 #raw("Camera::GenerateRayDifferential()") 方法为每条相机光线进行初始化；它不仅包含正在场景中追踪的光线，还包含两条额外的光线：一条从相机光线出发水平偏移一个像素采样，另一条垂直偏移一个像素采样。所有几何光线求交例程在计算时只使用主相机光线；辅助光线被忽略（这很容易做到，因为 #raw("RayDifferential") 是 #raw("Ray") 的子类）。

我们可以利用偏移光线来估计从图像位置到世界空间位置的映射 p$(x , y)$ 的偏导数，以及从 $(x , y)$ 到 $(u , v)$ 参数坐标的映射 $u (x , y)$ 和 $v (x , y)$ 的偏导数，从而得到渲染空间位置 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$ 的偏导数，以及 $(u , v)$ 参数坐标 $∂ u / ∂ x$、$∂ v / ∂ x$、$∂ u / ∂ y$ 和 $∂ v / ∂ y$ 的导数。在第 10.2 节中，我们将看到如何利用这些导数来计算基于 $upright(p)$ 或 $(u , v)$ 的任意量在屏幕空间中的导数，进而得到这些量的采样率。这些导数在交点处的值存储在 #raw("SurfaceInteraction") 结构中。

```
<<SurfaceInteraction Public Members>>+=
Vector3f dpdx, dpdy;
Float dudx = 0, dvdx = 0, dudy = 0, dvdy = 0;
```

#raw("SurfaceInteraction::ComputeDifferentials()") 方法负责计算这些值。它由 #raw("SurfaceInteraction::GetBSDF()") 在调用 #raw("Material") 的 #raw("GetBxDF()") 方法之前调用，以便材质所调用的任何纹理求值例程都能使用这些值。

系统追踪的光线并非都带有光线微分——例如，用于光子映射或双向路径追踪的、从光源出发的光线。此外，尽管我们将在第 10.1.3 节中看到如何在光线经历镜面反射和透射之后计算光线微分，但在漫反射之后如何计算光线微分却不太明确。在这类情形下，以及在某条微分光线方向垂直于表面法线这一边界情形下（这会导致下文中的数值未定义），我们会采用另一种方法，即近似估计从相机到交点的光线微分。

```
<<SurfaceInteraction Method Definitions>>=
void SurfaceInteraction::ComputeDifferentials(const RayDifferential &ray,
        Camera camera, int samplesPerPixel) {
    if (ray.hasDifferentials && Dot(n, ray.rxDirection) != 0 &&
        Dot(n, ray.ryDirection) != 0) {
        <<Estimate screen-space change in
normal p Subscript






 using ray differentials>>
    } else {
        <<Approximate screen-space change in
normal p Subscript






 based on camera projection>>
    }
    <<Estimate screen-space change in
left-parenthesis u comma v right-parenthesis














>>
}
```

估计这些导数的关键假设是：在被着色点处，表面相对于采样率而言是局部平坦的。在实践中这是一个合理的近似，而且很难做得更好。由于光线追踪是一种点采样技术，对于已追踪光线之间的场景，我们没有任何额外信息。对于曲率很大的表面或轮廓边缘处，这一近似可能会失效，不过这很少成为明显误差的来源。

对于这一近似，我们需要过主光线与表面的交点 $upright(p)$ 且与表面相切的平面。该平面由如下隐式方程给出：

#align(center)[$ a x + b y + c z + d = 0 , $]

其中 $a = bold(n)_(x)$、$b = bold(n)_(y)$、$c = bold(n)_(z)$，且 $d = - (bold(n) ⋅ upright(p))$。然后我们可以计算辅助光线 $r_(x)$ 和 $r_(y)$ 与该平面的交点 $upright(p)_(x)$ 和 $upright(p)_(y)$（图 10.3）。基于前向差分，这些新点给出了表面上位置偏导数 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$ 的近似值：

#align(center)[$ frac(∂ upright(p), ∂ x) ≈ upright(p)_(x) - upright(p) , frac(∂ upright(p), ∂ y) ≈ upright(p)_(y) - upright(p) . $]

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f03.svg", width: 230.7pt)
  ],
  caption: [图 10.3：通过用过 $upright(p)$ 的切平面来近似交点处的局部表面几何，可以通过求辅助光线 $r_(x)$ 和 $r_(y)$ 与切平面的交点 $upright(p)_(x)$ 和 $upright(p)_(y)$，得到它们与表面交点的近似值。],
  numbering: none,
  gap: 8pt,
)

由于微分光线在各个方向上偏移了一个像素采样，因此无需将这些差分除以某个 $upright(Delta)$ 值，因为 $upright(Delta) = 1$。

```
<<Estimate screen-space change in normal p Subscript using ray differentials>>=
<<Compute auxiliary intersection points with plane, px and py>>
dpdx = px - p();
dpdy = py - p();
```

第 6.1.2 节中描述的光线-平面求交算法给出了由原点 $upright(o)$ 和方向 $bold(d)$ 描述的光线与由 $a x + b y + c z + d = 0$ 描述的平面相交处的 $t$ 值：

#align(center)[$ t = frac(- ((a , b , c) ⋅ upright(o)) - d, (a , b , c) ⋅ bold(d)) . $]

为了对两条辅助光线计算该值，需要先计算平面的 $d$ 系数。由于 $a$、$b$ 和 $c$ 系数已在 #raw("n") 中可用，因此无需计算它们。然后我们可以直接套用该公式。

```
<<Compute auxiliary intersection points with plane, px and py>>=
Float d = -Dot(n, Vector3f(p()));
Float tx = (-Dot(n, Vector3f(ray.rxOrigin)) - d) /
           Dot(n, ray.rxDirection);
Point3f px = ray.rxOrigin + tx * ray.rxDirection;
Float ty = (-Dot(n, Vector3f(ray.ryOrigin)) - d) /
           Dot(n, ray.ryDirection);
Point3f py = ray.ryOrigin + ty * ray.ryDirection;
```

对于光线微分不可用的情况，我们将在 #raw("Camera") 接口中添加一个方法，返回场景表面上某一点处 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$ 的近似值。它们应当是对在该点求得交点的相机光线微分的合理近似。相机的该方法实现必须返回合理的结果，即使对于其视锥之外、无法实际生成光线的点也是如此。

```
<<Camera Interface>>+=
void Approximate_dp_dxy(Point3f p, Normal3f n, Float time,
    int samplesPerPixel, Vector3f *dpdx, Vector3f *dpdy) const;
```

#raw("CameraBase") 提供了一种近似这些微分的方法的实现，它基于整幅图像上相机光线微分的最小值。由于 #raw("pbrt") 目前所有的相机实现都继承自 #raw("CameraBase")，因此下面这个方法可以覆盖所有这些相机。

```
<<CameraBase Public Methods>>+=
void Approximate_dp_dxy(Point3f p, Normal3f n, Float time,
        int samplesPerPixel, Vector3f *dpdx, Vector3f *dpdy) const {
    <<Compute tangent plane equation for ray differential intersections>>
    <<Find intersection points for approximated camera differential rays>>
    <<Estimate
partial-differential normal p slash partial-differential x













 and
partial-differential normal p slash partial-differential y













 in tangent plane at intersection point>>
}
```

该方法首先调整相机的朝向，使相机空间的 $z$ 轴与从相机位置指向交点的向量对齐。然后，它利用相机提供的光线在图像上散布范围的下界来求出近似的微分光线，再将这些光线与交点处的切平面求交。（见图 10.4。）

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f04.svg", width: 133.4pt)
  ],
  caption: [图 10.4：#raw("CameraBase::Approximate_dp_dxy()") 实际上是重新调整相机朝向，使其指向给定的交点。在相机空间中，指向交点的光线原点为 $(0 , 0 , 0)$，方向为 $(0 , 0 , 1)$。随后即可求出光线微分在由交点处表面法线所定义的切平面上的范围。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f05.svg", width: 334.0pt)
  ],
  caption: [图 10.5：常规光线微分估计的滤波面积与 #raw("CameraBase::Approximate_dp_dxy()") 估计的面积之比的可视化。我们将滤波面积表示为乘积 $max (abs(∂ u / ∂ x) , abs(∂ u / ∂ y)) max (abs(∂ v / ∂ x) , abs(∂ v / ∂ y))$，并可视化两种技术所计算面积之比以 2 为底的对数。对数比大于 0 表示基于相机的近似估计出了更大的滤波面积。],
  numbering: none,
  gap: 8pt,
)

这种近似存在若干误差来源。除了它没有考虑多次弹射光线路径中光在中间表面上的散射之外，还在于它基于所有光线中相机微分的最小值。一般而言，它倾向于低估而非高估这些导数，因为我们在此更希望出现走样而非模糊。前者至少可以通过增加像素采样来缓解。为了让人了解其中一些近似的影响，图 10.5 给出了可视化，比较了这些导数在交点处估计的局部面积与使用相机实际生成的光线微分所计算的面积。

算法的第一步是：我们在渲染空间中得到一个交点 #raw("p")，希望将它变换到一个以相机为原点、且该交点位于 $z$ 轴上的坐标系中。先变换到相机空间，再额外进行一次旋转，将从原点指向交点的向量旋转到与 $z$ 对齐，即可完成这一过程。随后，对变换后的点与表面法线做点积，便可得到平面方程的 $d$ 系数。由于变换后点的 $x$ 和 $y$ 分量均为 0，该点积可以优化为一次乘法。

```
<<Compute tangent plane equation for ray differential intersections>>=
Point3f pCamera = CameraFromRender(p, time);
Transform DownZFromCamera =
    RotateFromTo(Normalize(Vector3f(pCamera)), Vector3f(0, 0, 1));
Point3f pDownZ = DownZFromCamera(pCamera);
Normal3f nDownZ = DownZFromCamera(CameraFromRender(n, time));
Float d = nDownZ.z * pDownZ.z;
```

继承自 #raw("CameraBase") 并使用此方法的相机实现，必须用相应的值初始化下列成员变量；这些值分别是图像中所有像素上各位置微分与方向微分的下界。

```
<<CameraBase Protected Members>>+=
Vector3f minPosDifferentialX, minPosDifferentialY;
Vector3f minDirDifferentialX, minDirDifferentialY;
```

在该坐标系中，主光线的原点为 $(0 , 0 , 0)$，方向为 $(0 , 0 , 1)$。分别将位置微分向量和方向微分向量加到二者上，就得到每条微分光线的原点和方向。有了这些数据，采用与前面相同的计算即可得到微分光线与平面求交时的 $t$ 值，进而求出交点。

```
<<Find intersection points for approximated camera differential rays>>=
Ray xRay(Point3f(0,0,0) + minPosDifferentialX,
         Vector3f(0,0,1) + minDirDifferentialX);
Float tx = -(Dot(nDownZ, Vector3f(xRay.o)) - d) / Dot(nDownZ, xRay.d);
Ray yRay(Point3f(0,0,0) + minPosDifferentialY,
         Vector3f(0,0,1) + minDirDifferentialY);
Float ty = -(Dot(nDownZ, Vector3f(yRay.o)) - d) / Dot(nDownZ, yRay.d);
Point3f px = xRay(tx), py = yRay(ty);
```

对于正交相机，这些微分可以直接计算。方向向量不会发生变化，而且每个像素的位置微分都相同。它们的值已在 #raw("OrthographicCamera") 的构造函数中计算出来，因此可以直接用来初始化基类的成员变量。

```
<<Compute minimum differentials for orthographic camera>>=
minDirDifferentialX = minDirDifferentialY = Vector3f(0, 0, 0);
minPosDifferentialX = dxCamera;
minPosDifferentialY = dyCamera;
```

所有其他相机都会调用 #raw("FindMinimumDifferentials()")。该函数通过在图像对角线上的许多点处采样来估计这些值，并保存所遇到的全部微分中的最小值。这个函数没有太多值得讨论的地方，因此这里不再列出。

```
<<Compute minimum differentials for PerspectiveCamera>>=
FindMinimumDifferentials(this);
```

给定交点 #raw("px") 和 #raw("py")，现在可以通过它们与主交点作差来估计 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$。为了得到偏导数的最终估计值，必须将这些向量逆变换回渲染空间，并进行缩放以反映实际的像素采样率。与在 \<\<Scale camera ray differentials based on image sampling rate\>\> 片段中生成的初始光线微分一样，这里也要进行缩放，以反映像素采样率。

```
<<Estimate partial-differential normal p slash partial-differential x and partial-differential normal p slash partial-differential y in tangent plane at intersection point>>=
Float sppScale = GetOptions().disablePixelJitter ? 1 :
    std::max<Float>(.125, 1 / std::sqrt((Float)samplesPerPixel));
*dpdx = sppScale *
    RenderFromCamera(DownZFromCamera.ApplyInverse(px - pDownZ), time);
*dpdy = sppScale *
    RenderFromCamera(DownZFromCamera.ApplyInverse(py - pDownZ), time);
```

调用此方法即可在 #raw("ComputeDifferentials()") 方法中完成 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$ 微分的计算。

```
<<Approximate screen-space change in normal p Subscript based on camera projection>>=
camera.Approximate_dp_dxy(p(), n, time, samplesPerPixel, &dpdx, &dpdy);
```

现在，我们已经得到了偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$，并且也以某种方式得到了 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$。接下来，我们希望由它们计算 $∂ u / ∂ x$、$∂ u / ∂ y$、$∂ v / ∂ x$ 和 $∂ v / ∂ y$。利用链式法则可以推出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ upright(p), ∂ x) = frac(∂ upright(p), ∂ u) frac(upright(d) u, upright(d) x) + frac(∂ upright(p), ∂ v) frac(upright(d) v, upright(d) x) . $, text(size: 8.5pt)[( 10.1 )])

（$∂ upright(p) / ∂ y$ 也有类似的表达式，只需将 $∂ u / ∂ x$ 替换为 $∂ u / ∂ y$，并将 $∂ v / ∂ x$ 替换为 $∂ v / ∂ y$。）

式 (10.1) 可以写成矩阵方程。下面两个包含 $∂ upright(p)$ 的矩阵各有三行，分别对应 $upright(p)$ 的三个分量 $x$、$y$ 和 $z$：

#align(center)[$ mat(delim: "(", frac(∂ upright(p), ∂ x)) = mat(delim: "(", frac(∂ upright(p), ∂ u), frac(∂ upright(p), ∂ v)) mat(delim: "(", frac(upright(d) u, upright(d) x); frac(upright(d) v, upright(d) x)) . $]

这是一个超定线性系统，因为它有三个方程，却只有 $∂ u / ∂ x$ 和 $∂ v / ∂ x$ 两个未知数。在这种情况下，一种有效的求解方法是采用线性最小二乘。对于形如 $bold(A) bold(x) = bold(b)$ 的线性系统，在 $bold(A)$ 和 $bold(b)$ 已知时，$bold(x)$ 的最小二乘解为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ bold(x) = (bold(A)^(T) bold(A))^(-1) bold(A)^(T) bold(b) . $, text(size: 8.5pt)[( 10.2 )])

在这种情况下，$bold(A) = mat(delim: "(", ∂ upright(p) / ∂ u, ∂ upright(p) / ∂ v)$、$bold(b) = mat(delim: "(", ∂ upright(p) / ∂ x)$ 和 $bold(x) = mat(delim: "(", ∂ u / ∂ x, ∂ v / ∂ x)^(T)$。

```
<<Estimate screen-space change in left-parenthesis u comma v right-parenthesis >>=
<<Compute
bold upper A Superscript upper T Baseline bold upper A









 and its determinant>>
<<Compute
bold upper A Superscript upper T Baseline bold b










 for
x






 and
y






>>
<<Compute
u






 and
v






 derivatives with respect to
x






 and
y






>>
<<Clamp derivatives of
u






 and
v






 to reasonable values>>
```

$bold(A)^(T) bold(A)$ 是一个 $2 × 2$ 矩阵，其元素由位置偏导数的点积给出：

#align(center)[$ bold(A)^(T) bold(A) = mat(delim: "(", ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ u, ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ v; ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ v, ∂ upright(p) / ∂ v ⋅ ∂ upright(p) / ∂ v) . $]

它的逆矩阵为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ (bold(A)^(T) bold(A))^(-1) = frac(1, abs(bold(A)^(T) bold(A))) mat(delim: "(", ∂ upright(p) / ∂ v ⋅ ∂ upright(p) / ∂ v, - ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ v; - ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ v, ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ u) . $, text(size: 8.5pt)[( 10.3 )])

注意，在这两个矩阵中，两个非对角元素相等。因此，计算 $bold(A)^(T) bold(A)$ 各元素的片段只需要计算三个值。这里还会计算矩阵行列式的倒数。如果该值为无穷大，则无法求解该线性系统；将 #raw("invDet") 设为 0 会使随后计算出的导数均为 0，从而得到点采样的纹理，这是此时剩下的最佳选择。

```
<<Compute bold upper A Superscript upper T Baseline bold upper A and its determinant>>=
Float ata00 = Dot(dpdu, dpdu), ata01 = Dot(dpdu, dpdv);
Float ata11 = Dot(dpdv, dpdv);
Float invDet = 1 / DifferenceOfProducts(ata00, ata11, ata01, ata01);
invDet = IsFinite(invDet) ? invDet : 0.f;
```

解中的 $bold(A)^(T) bold(b)$ 部分很容易计算。对于关于屏幕空间 $x$ 的导数，我们得到一个包含两个元素的矩阵

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ bold(A)^(T) bold(b) = mat(delim: "(", ∂ upright(p) / ∂ u ⋅ ∂ upright(p) / ∂ x, ∂ upright(p) / ∂ v ⋅ ∂ upright(p) / ∂ x) . $, text(size: 8.5pt)[( 10.4 )])

屏幕空间 $y$ 的解与之类似。

```
<<Compute bold upper A Superscript upper T Baseline bold b for x and y >>=
Float atb0x = Dot(dpdu, dpdx), atb1x = Dot(dpdv, dpdx);
Float atb0y = Dot(dpdu, dpdy), atb1y = Dot(dpdv, dpdy);
```

每个偏导数对应的式 (10.2) 的解，都可以通过将式 (10.3) 与式 (10.4) 相乘得到。这里略过具体的代数推导；其结果可以直接用目前已经计算出的值来表示。

```
<<Compute u and v derivatives with respect to x and y >>=
dudx = DifferenceOfProducts(ata11, atb0x, ata01, atb1x) * invDet;
dvdx = DifferenceOfProducts(ata00, atb1x, ata01, atb0x) * invDet;
dudy = DifferenceOfProducts(ata11, atb0y, ata01, atb1y) * invDet;
dvdy = DifferenceOfProducts(ata00, atb1y, ata01, atb0y) * invDet;
```

在某些棘手的情况下（例如 $(u , v)$ 参数化高度扭曲，或位于物体轮廓边缘处），估计出的偏导数可能为无穷大，或具有很大的幅值。此时最好将它们钳制到合理范围内，以避免后续基于这些导数的计算中出现上溢和非数值。

```
<<Clamp derivatives of u and v to reasonable values>>=
dudx = IsFinite(dudx) ? Clamp(dudx, -1e8f, 1e8f) : 0.f;
dvdx = IsFinite(dvdx) ? Clamp(dvdx, -1e8f, 1e8f) : 0.f;
dudy = IsFinite(dudy) ? Clamp(dudy, -1e8f, 1e8f) : 0.f;
dvdy = IsFinite(dvdy) ? Clamp(dvdy, -1e8f, 1e8f) : 0.f;
```

=== 10.1.2 介质转换处的光线微分

现在正好处理与光线微分相关的另一个细节：回想第 9.1.5 节，材质可能返回一个未设置的 #raw("BSDF")，以表示两个散射介质之间的界面，而该界面本身不散射光。在这种情况下，需要沿相同方向生成一条新光线，但它的起点应越过表面上的交点。此时，我们希望光线微分产生的效果与未发生散射时相同。要做到这一点，可以将微分光线的原点设置为在交点参数 $t$ 处计算光线方程所得到的点（见图 10.6）。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f06.svg", width: 120.4pt)
  ],
  caption: [图 10.6：当光线与标示两个介质边界的表面相交时，会在边界另一侧生成一条新光线。如果通过在交点 $t$ 处计算原始微分光线的光线方程来设置这条新光线的微分原点，那么当它随后与某个表面相交时，新光线将表示与原始光线相同的覆盖范围。],
  numbering: none,
  gap: 8pt,
)

```
<<SurfaceInteraction Method Definitions>>+=
void SurfaceInteraction::SkipIntersection(RayDifferential *ray,
                                          Float t) const {
    *((Ray *)ray) = SpawnRay(ray->d);
    if (ray->hasDifferentials) {
        ray->rxOrigin = ray->rxOrigin + t * ray->rxDirection;
        ray->ryOrigin = ray->ryOrigin + t * ray->ryDirection;
    }
}
```

=== 10.1.3 镜面反射与透射的光线微分

鉴于光线微分在确定相机光线的纹理抗锯齿滤波区域方面非常有效，将该方法扩展到通过镜面反射或折射间接看到的物体也很有用，这样便能确定这些物体在纹理空间中的采样率。例如，镜中看到的物体不应出现纹理混叠，这一点与直接可见的物体相同。Igehy (1999) 针对如何求得镜面反射和折射对应的微分光线提出了一个巧妙的解决方案，#raw("pbrt").#footnote[Igehy 的表述与这里略有不同——他实际上跟踪的是主光线与偏移光线之间的差值，而我们则显式保存偏移光线。两种方法在数学上最终完全等价；我们选择后一种方式，是因为我们认为它更容易理解该算法对相机光线的处理过程。] 采用的正是这一方法。

图 10.7 展示了为镜面反射和透射进行恰当的纹理过滤所带来的差异：图中有一个玻璃球和一个镜面球，它们位于一个带有高频成分纹理贴图的平面上。光线微分确保通过球体的反射和折射看到的纹理图像不会出现混叠伪影。在这里，光线微分消除了混叠，同时又不会过度模糊纹理。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__spheres-raydiffs.svg", width: 100%)), align(center, text(size: 8pt)[(a) 使用光线微分])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__spheres-no-raydiffs.svg", width: 100%)), align(center, text(size: 8pt)[(b) 不使用光线微分])),
)
  ],
  caption: [图 10.7：(a) 对反射光线和折射光线追踪光线微分，可以确保球体中看到的图像贴图纹理得到滤波以避免走样。左边的球是玻璃，同时呈现反射和折射；右边的球是镜子，只呈现反射。注意两个球上的纹理都得到了良好的滤波。(b) 展示了不使用光线微分时出现的走样伪影。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f08.svg", width: 132.4pt)
  ],
  caption: [图 10.8：镜面反射公式给出了表面上一点处反射光线的方向。光线微分 $r'$（虚线）的偏移光线通常会与表面相交于不同的点，并被反射到不同的方向。新方向既受该点处不同表面法线的影响，也受偏移光线不同入射方向的影响。#raw("pbrt") 中为偏移光线计算反射方向的计算过程，将反射方向的变化估计为图像空间位置的函数，并用主光线方向加上估计出的方向变化来近似光线微分的方向。],
  numbering: none,
  gap: 8pt,
)

为了在表面交点处计算反射或透射的光线微分，我们需要对光线微分中两条会命中表面的偏移光线在各自交点处本应追踪的光线进行近似（图 10.8）。主光线的新光线通过采样 BSDF 得到，因此这里只需为 $r_(x)$ 和 $r_(y)$ 微分计算出射光线。这一任务由另一个 #raw("SurfaceInteraction::SpawnRay()") 变体处理，它接收一个入射光线微分以及关于 BSDF 和所发生散射类型的信息。

```
<<SurfaceInteraction Method Definitions>>+=
RayDifferential SurfaceInteraction::SpawnRay(
        const RayDifferential &rayi, const BSDF &bsdf, Vector3f wi,
        int flags, Float eta) const {
    RayDifferential rd(SpawnRay(wi));
    if (rayi.hasDifferentials) {
        <<Compute ray differentials for specular reflection or transmission>>
    }
    <<Squash potentially troublesome differentials>>
    return rd;
}
```

在非镜面散射的情况下，光线微分应当是什么并没有良好定义。因此，该方法只处理两种类型的镜面散射；对于所有其他类型的光线，将在它们后续的交点处用 #raw("Camera::Approximate_dp_dxy()") 计算近似微分。

```
<<Compute ray differentials for specular reflection or transmission>>=
<<Compute common factors for specular ray differentials>>
if (flags == BxDFFlags::SpecularReflection) {
    <<Initialize origins of specular differential rays>>
    <<Compute differential reflected directions>>
} else if (flags == BxDFFlags::SpecularTransmission) {
    <<Initialize origins of specular differential rays>>
    <<Compute differential transmitted directions>>
}
```

两种散射类型都会用到一些变量，包括表面法线关于图像上 $x$ 和 $y$ 的偏导数，以及 $∂ bold(n) / ∂ x$ 和 $∂ bold(n) / ∂ y$，后者通过链式法则计算。

```
<<Compute common factors for specular ray differentials>>=
Normal3f n = shading.n;
Normal3f dndx = shading.dndu * dudx + shading.dndv * dvdx;
Normal3f dndy = shading.dndu * dudy + shading.dndv * dvdy;
Vector3f dwodx = -rayi.rxDirection - wo, dwody = -rayi.ryDirection - wo;
```

无论是反射还是透射，每条微分光线的原点都可以利用已经计算出的、表面位置关于图像平面上 $(x , y)$ 位置的变化量 $∂ upright(p) / ∂ x$ 和 $∂ upright(p) / ∂ y$ 的近似值来求得。

```
<<Initialize origins of specular differential rays>>=
rd.hasDifferentials = true;
rd.rxOrigin = p() + dpdx;
rd.ryOrigin = p() + dpdy;
```

求这些光线的方向则稍微棘手一些。如果我们知道反射方向 $omega_(upright(i))$ 随图像平面上像素采样在 $x$ 和 $y$ 方向上的移动而变化的量，就可以利用这一信息来近似偏移光线的方向。例如，在 $x$ 方向上偏移的光线方向为

#align(center)[$ omega ≈ omega_(upright(i)) + frac(∂ omega_(upright(i)), ∂ x) . $]

回顾式 (9.1)，对于法线 $bold(n)$ 和出射方向 $omega_(upright(o))$，完美镜面反射的方向为

#align(center)[$ omega_(upright(i)) = - omega_(upright(o)) + 2 (omega_(upright(o)) ⋅ bold(n)) bold(n) . $]

该表达式的偏导数很容易计算：

#align(center)[$ mat(delim: #none, align: #left, frac(∂ omega_(upright(i)), ∂ x), = frac(∂, ∂ x) (- omega_(upright(o)) + 2 (omega_(upright(o)) ⋅ bold(n)) bold(n)); , = - frac(∂ omega_(upright(o)), ∂ x) + 2 ((omega_(upright(o)) ⋅ bold(n)) frac(∂ bold(n), ∂ x) + frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) bold(n)) .) $]

利用点积的性质，可以进一步证明

#align(center)[$ frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) = frac(∂ omega_(upright(o)), ∂ x) ⋅ bold(n) + omega_(upright(o)) ⋅ frac(∂ bold(n), ∂ x) . $]

$∂ omega_(upright(o) / ∂ x)$ 的值已经由光线微分主光线的方向与 $r_(x)$ 偏移光线的方向之差计算得出，而所有其他所需的量都可以从 #raw("SurfaceInteraction") 中直接获得。

```
<<Compute differential reflected directions>>=
Float dwoDotn_dx = Dot(dwodx, n) + Dot(wo, dndx);
Float dwoDotn_dy = Dot(dwody, n) + Dot(wo, dndy);
rd.rxDirection = wi - dwodx +
    2 * Vector3f(Dot(wo, n) * dndx + dwoDotn_dx * n);
rd.ryDirection = wi - dwody +
    2 * Vector3f(Dot(wo, n) * dndy + dwoDotn_dy * n);
```

对镜面透射光线方向的方程即式 (9.4) 进行类似的求导过程，可以得到透射方向微分变化的方程。#raw("pbrt") 按如下方式计算折射光线：

#align(center)[$ omega_(upright(i)) = - frac(1, eta) omega_(upright(o)) + [frac(1, eta) (omega_(upright(o)) ⋅ bold(n)) - cos theta_(upright(i))] bold(n) , $]

其中 $bold(n)$ 在必要时会被翻转以位于与 $omega_(upright(o))$ 相同的半球内，而 $eta$ 是从 $omega_(upright(o))$ 所在介质到 $omega_(upright(i))$ 所在介质的相对折射率。

如果将方括号中的项记为 $mu$，则有 $omega_(upright(i)) = - (1 / eta) omega_(upright(o)) + mu bold(n)$。对 $x$ 取偏导数，得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ omega_(upright(i)), ∂ x) = - frac(1, eta) frac(∂ omega_(o), ∂ x) + mu frac(∂ bold(n), ∂ x) + frac(∂ mu, ∂ x) bold(n) . $, text(size: 8.5pt)[( 10.5 )])

利用计算镜面反射光线微分时得到的一些值，可以发现除了 $∂ mu / ∂ x$ 之外，我们已经知道如何计算所有这些值。

```
<<Compute differential transmitted directions>>=
<<Find oriented surface normal for transmission>>
<<Compute partial derivatives of
mu






>>
rd.rxDirection = wi - eta * dwodx + Vector3f(mu * dndx + dmudx * n);
rd.ryDirection = wi - eta * dwody + Vector3f(mu * dndy + dmudy * n);
```

在计算 $mu$ 的偏导数之前，我们先在必要时重新定向表面法线，使其位于与 $omega_(upright(o))$ 相同的一侧。这与 #raw("pbrt") 计算折射光线方向的方式一致。

```
<<Find oriented surface normal for transmission>>=
if (Dot(wo, n) < 0) {
    n = -n;
    dndx = -dndx;
    dndy = -dndy;
}
```

回到 $mu$ 并考虑 $∂ mu / ∂ x$，我们有

#align(center)[$ frac(∂ mu, ∂ x) = frac(∂, ∂ x) frac(1, eta) (omega_(upright(o)) ⋅ bold(n)) - frac(∂, ∂ x) cos theta_(upright(i)) = frac(1, eta) frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) - frac(∂ cos theta_(upright(i)), ∂ x) . $]

其第一项可以用已知的值求出。对于第二项，我们从斯涅尔定律出发，它给出

#align(center)[$ cos theta_(upright(i)) = sqrt(1 - frac(1 - (omega_(upright(o)) ⋅ bold(n))^(2), eta^(2))) . $]

将方程两边平方并取偏导数 $∂ / ∂ x$，可得

#align(center)[$ mat(delim: #none, align: #left, 2 cos theta_(upright(i)) frac(∂ cos theta_(upright(i)), ∂ x), = frac(∂, ∂ x) (1 - frac(1 - (omega_(upright(o)) ⋅ bold(n))^(2), eta^(2))); , = frac(∂, ∂ x) (frac((omega_(upright(o)) ⋅ bold(n))^(2), eta^(2))) = frac(2 (omega_(upright(o)) ⋅ bold(n)), eta^(2)) frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) .) $]

现在我们可以解出 $∂ cos theta_(upright(i) / ∂ x)$：

#align(center)[$ frac(∂ cos theta_(upright(i)), ∂ x) = frac(1, 2 cos theta_(upright(i))) frac(2 (omega_(upright(o)) ⋅ bold(n)), eta^(2)) frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) . $]

将所有结果合并并化简，得到

#align(center)[$ frac(∂ mu, ∂ x) = frac(∂ (omega_(upright(o)) ⋅ bold(n)), ∂ x) (frac(1, eta) + frac(1, eta^(2)) frac((omega_(upright(o)) ⋅ bold(n)), (omega_(upright(i)) ⋅ bold(n)))) . $]

关于 $y$ 的偏导数与之类似，实现代码如下。

```
<<Compute partial derivatives of mu >>=
Float dwoDotn_dx = Dot(dwodx, n) + Dot(wo, dndx);
Float dwoDotn_dy = Dot(dwody, n) + Dot(wo, dndy);
Float mu = Dot(wo, n) / eta - AbsDot(wi, n);
Float dmudx = dwoDotn_dx * (1/eta + 1/Sqr(eta) * Dot(wo, n) / Dot(wi, n));
Float dmudy = dwoDotn_dy * (1/eta + 1/Sqr(eta) * Dot(wo, n) / Dot(wi, n));
```

如果一条光线经历了多次镜面弹射，光线微分有时会漂移到非常大的量级，当它们用于纹理滤波计算时，可能会在其后留下一串无穷大和非数值。因此，这个 #raw("SpawnRay()") 方法的最后一个片段会计算所有微分的长度平方。如果任何一个大于 $10^(16)$，则丢弃这些光线微分，并将 #raw("RayDifferential") #raw("hasDifferentials") 值设为 #raw("false")。处理这一点的片段 \<\<Squash potentially troublesome differentials\>\> 很简单，因此这里不再列出。

=== 10.1.4 纹理函数的滤波

为了消除纹理走样，必须去除纹理函数中超出纹理采样率奈奎斯特极限的频率。目标是以尽可能少的近似来计算#emph[理想纹理重采样]过程的结果，该过程指出：为了在图像上的点 $(x , y)$ 处无走样地求值纹理函数 $T$，必须先对其进行带限处理，通过与 sinc 滤波器做卷积来去除超出奈奎斯特极限的频率：

#align(center)[$ T_(upright(b)) (x , y) = integral_(-∞)^(∞) integral_(-∞)^(∞) upright("sinc") (x') upright("sinc") (y') T' (f (x - x' , y - y')) upright(d) x' upright(d) y' , $]

其中，与 10.1.1 节一样，$f (x , y)$ 将像素位置映射到纹理函数定义域中的点。接着，带限后的函数 $T_(upright(b))$ 应再与以屏幕上我们想求值纹理函数的 $(x , y)$ 点为中心的像素滤波器 $g (x , y)$ 做卷积：

#align(center)[$ T_(upright("ideal")) (x , y) = integral_(- upright(y) upright(W) upright("idth") / 2)^(upright(y) upright(W) upright("idth") / 2) integral_(- upright(x) upright(W) upright("idth") / 2)^(upright(x) upright(W) upright("idth") / 2) g (x' , y') T_(upright(b)) (x - x' , y - y') upright(d) x' upright(d) y' . $]

这就给出了纹理投影到屏幕上的理论完美值。#footnote[这一理想滤波过程中存在的一个简化是隐含假设纹理函数对图像中的频率内容做线性贡献，从而滤除其高频即可去除图像中的高频。对于纹理的许多用途而言这是成立的——例如，图像贴图用于调制 #raw("DiffuseMaterial") 的漫反射项时。然而，例如当纹理用于确定光泽镜面对象的粗糙度时，这一线性假设就不正确了，因为粗糙度值的线性变化会对微表面 BRDF 的反射辐射亮度产生非线性影响。这里我们将忽略这一问题，因为它一般不易解决。“延伸阅读”一节对此主题有更多讨论。]

实际应用中，可以对这一过程做许多简化。例如，带限步骤可以使用盒式滤波器，而第二步通常会被完全忽略，相当于把像素滤波器当作盒式滤波器来处理。这样一来，抗锯齿工作就完全可以在纹理空间中完成。（第 10.4.4 节中的 EWA 滤波算法是一个显著的例外，因为它假设使用高斯像素滤波器。）

假设采用盒式滤波器，例如，如果纹理函数定义在参数化的 $(u , v)$ 坐标上，那么滤波任务就是在 $(u , v)$ 中的某个区域上对它求平均：

#align(center)[$ T_(upright("box")) (x , y) = frac(1, (u_(1) - u_(0)) (v_(1) - v_(0))) integral_(v_(0))^(v_(1)) integral_(u_(0))^(u_(1)) T (u' , v') upright(d) u' upright(d) v' . $]

滤波区域的范围可以利用前几节得到的导数来确定——例如，令

#align(center)[$ u_(0) = u - - frac(1, 2) max (frac(upright(d) u, upright(d) x) , frac(upright(d) u, upright(d) y)) upright("且") u_(1) = u + - frac(1, 2) max (frac(upright(d) u, upright(d) x) , frac(upright(d) u, upright(d) y)) $]

并对 $v_(0)$ 和 $v_(1)$ 进行类似处理，以保守地确定盒子的范围。

盒式滤波器很容易使用，因为只需计算纹理函数在适当区域内的平均值，即可解析地应用它。直观来看，这是解决纹理滤波问题的一种合理方法，而且对于许多纹理函数都可以直接计算。事实上，在本章余下部分，我们经常使用盒式滤波器对采样点之间的纹理函数值求平均，并非正式地使用术语 #emph[滤波区域] 来描述被求平均的范围。这是滤波纹理函数时最常用的方法。

即使盒式滤波器存在种种不足，在许多情况下，它仍能为纹理滤波给出可接受的结果。一个有利因素是，通常会在每个像素内采集多个样本。因此，即使每个样本所使用的滤波纹理值并非最优，在经过像素重建滤波器滤波之后，最终结果通常也不会受到太大影响。

除了使用盒式滤波器来滤波纹理函数，另一种方法是利用这样一个事实：理想 sinc 滤波器的作用是让低于奈奎斯特极限的频率分量原样通过，同时去除超过该极限的频率。因此，如果我们知道纹理函数的频率成分（例如，它是若干项之和，并且每一项的频率成分已知），那么用这些高频项的平均值替换它们，实际上就完成了 sinc 预滤波的工作。

最后，对于那些难以应用上述任何技术的纹理函数，还有一种选择是#emph[超采样]——在主求值点附近的多个位置对函数求值并滤波，从而提高纹理空间中的采样率。如果使用盒式滤波器来滤波这些采样值，就相当于对函数值求平均。如果纹理函数的求值很复杂，这种方法的代价可能很高；而且与图像采样一样，可能需要非常多的样本才能消除走样。尽管这是一种蛮力式的解决方案，但它仍然比提高图像采样率更高效，因为它不会增加在场景中追踪光线的成本。

== 10.2 纹理坐标生成

本章中的几乎所有纹理都是接受二维或三维坐标并返回纹理值的函数。有时，选择这些纹理坐标有显而易见的方法；对于参数曲面，例如第 6 章中的二次曲面，存在一种自然的二维 $(u , v)$ 曲面参数化，而对于所有类型的曲面，着色点 $upright(p)$ 都是三维坐标的自然选择。

在其他情况下，并不存在自然的参数化，或者自然的参数化可能并不理想。例如，球体两极附近的 $(u , v)$ 值会发生严重畸变。因此，本节将介绍一些类，它们为生成这些参数化的不同技术提供统一接口，并给出其中若干技术的实现。

本章后面的 #raw("Texture") 实现会视情况存储一个指向二维或三维映射函数的标记指针，并用它计算每个求值点处的纹理坐标。因此，无需修改所有 #raw("Texture") 实现，就能很容易地向系统中添加新的映射；而且，同一表面所关联的不同纹理可以使用不同的映射。在 #raw("pbrt") 中，我们将约定用 $(s , t)$ 表示二维纹理坐标；这有助于明确区分底层曲面固有的 $(u , v)$ 参数化与纹理化时可能采用的不同坐标值。

#raw("TextureMapping2D") 定义了二维纹理坐标生成的接口。它定义在文件 #raw("base/texture.h") 中。纹理映射类的实现位于 #raw("textures.h") 和 #raw("textures.cpp") 中。

```
<<TextureMapping2D Definition>>=
class TextureMapping2D
    : public TaggedPointer<UVMapping, SphericalMapping,
                           CylindricalMapping, PlanarMapping> {
  public:
    <<TextureMapping2D Interface>>
};
```

#raw("TextureMapping2D") 接口只包含一个方法，即 #raw("Map()")。该方法接受一个 #raw("TextureEvalContext")，其中存储着着色点处的相关几何信息，并返回一个小型结构 #raw("TexCoord2D")；该结构保存 $(s , t)$ 纹理坐标，以及 $(s , t)$ 相对于像素 $x$ 和 $y$ 坐标的变化量估计，使使用该映射的纹理能够确定 $(s , t)$ 采样率并据此进行滤波。

```
<<TextureMapping2D Interface>>=
TexCoord2D Map(TextureEvalContext ctx) const;
```

```
<<TexCoord2D Definition>>=
struct TexCoord2D {
    Point2f st;
    Float dsdx, dsdy, dtdx, dtdy;
};
```

在早期版本的 #raw("pbrt") 中，#raw("Map()") 接口被定义为接受一个完整的 #raw("SurfaceInteraction")；当时并不存在 #raw("TextureEvalContext") 结构。在本版本中，我们收紧了该接口，使其只包含对纹理坐标生成有用的特定值。这一改动主要是由 GPU 渲染路径促成的：在 CPU 渲染器中，调用 #raw("Map()") 方法的函数已经掌握了所有相关信息；很可能 #raw("SurfaceInteraction") 已经位于 CPU 缓存中。而在 GPU 上，所需的值必须从片外内存中读取。#raw("TextureEvalContext") 使 GPU 渲染器只需从内存中读取必要的值，从而带来可衡量的性能收益。

#raw("TextureEvalContext") 提供了三个构造函数，这里未列出。其中两个使用来自 #raw("Interaction") 或 #raw("SurfaceInteraction") 的相应值初始化各个字段，第三个则允许直接指定这些字段。

```
<<TextureEvalContext Definition>>=
struct TextureEvalContext {
    <<TextureEvalContext Public Methods>>
Point3f p;
    Vector3f dpdx, dpdy;
    Normal3f n;
    Point2f uv;
    Float dudx = 0, dudy = 0, dvdx = 0, dvdy = 0;
};
```

=== 10.2.1 $(u , v)$ 映射

#raw("UVMapping") 使用 #raw("TextureEvalContext") 中的 $(u , v)$ 坐标来计算纹理坐标，并可选择在每个维度上对这些坐标值进行缩放和偏移。

```
<<UVMapping Definition>>=
class UVMapping {
  public:
    <<UVMapping Public Methods>>
  private:
    Float su, sv, du, dv;
};
```

```
<<UVMapping Public Methods>>=
UVMapping(Float su = 1, Float sv = 1, Float du = 0, Float dv = 0)
    : su(su), sv(sv), du(du), dv(dv) {}
```

用于计算 $(s , t)$ 坐标的缩放与平移计算很直接：

```
<<UVMapping Public Methods>>+=
TexCoord2D Map(TextureEvalContext ctx) const {
    <<Compute texture differentials for 2D
left-parenthesis u comma v right-parenthesis














 mapping>>
Point2f st(su * ctx.uv[0] + du, sv * ctx.uv[1] + dv);
    return TexCoord2D{st, dsdx, dsdy, dtdx, dtdy};
}
```

对于一般的二维映射函数 $f (u , v) → (s , t)$，$s$ 和 $t$ 的屏幕空间导数可由链式法则给出：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ (s , t), ∂ (x , y)) = mat(delim: "(", frac(∂ s, ∂ (u , v)) ⋅ frac(∂ (u , v), ∂ x), frac(∂ s, ∂ (u , v)) ⋅ frac(∂ (u , v), ∂ y); frac(∂ t, ∂ (u , v)) ⋅ frac(∂ (u , v), ∂ x), frac(∂ t, ∂ (u , v)) ⋅ frac(∂ (u , v), ∂ y)) = mat(delim: "(", frac(upright(d) s, upright(d) x), frac(upright(d) s, upright(d) y); frac(upright(d) t, upright(d) x), frac(upright(d) t, upright(d) y)) . $, text(size: 8.5pt)[( 10.6 )])

注意，#raw("TextureEvalContext") 提供了值 $∂ (u , v) / ∂ (x , y)$。

在这种情况下，$f (u , v) = (s_(u) u + d_(u) , s_(v) v + d_(v))$，因此

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ (s , t), ∂ (x , y)) = mat(delim: "(", (s_(u) , 0) ⋅ frac(∂ (u , v), ∂ x), (s_(u) , 0) ⋅ frac(∂ (u , v), ∂ y); (0 , s_(v)) ⋅ frac(∂ (u , v), ∂ x), (0 , s_(v)) ⋅ frac(∂ (u , v), ∂ y)) = mat(delim: "(", s_(u) frac(upright(d) u, upright(d) x), s_(u) frac(upright(d) u, upright(d) y); s_(v) frac(upright(d) v, upright(d) x), s_(v) frac(upright(d) v, upright(d) y)) . $, text(size: 8.5pt)[( 10.7 )])

我们将略过实现公式 (10.7) 的那段直接明了的代码，它用于初始化 #raw("dsdx")、#raw("dsdy")、#raw("dtdx") 和 #raw("dtdy")。

=== 10.2.2 球面映射

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f09.svg", width: 322.0pt)
  ],
  caption: [图 10.9：#emph[Kroken] 场景中 #raw("SphericalMapping") 的使用。(a) 所得 $(u , v)$ 参数化的可视化。(b) 使用 #raw("SphericalMapping") 应用纹理后的效果。请注意，尽管该物体的外形是球形，但它是用三角形网格建模的，而 #raw("SphericalMapping") 正是应用于该网格。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

另一种有用的映射实际上是将一个球面包裹在物体周围。每个点都沿着从球心指向该点的向量投影到球面上。由于这种映射基于球坐标，因此可以应用公式 (3.8)，并将其返回的角度重新映射为 $[0 , 1]$：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (upright(p)) = (frac(1, 2 pi) (pi + arctan frac(upright(p)_(y), upright(p)_(x))) , frac(1, pi) arccos frac(upright(p)_(z), ‖ upright(p)_(x)^(2) + upright(p)_(y)^(2) + upright(p)_(z)^(2) ‖)) . $, text(size: 8.5pt)[( 10.8 )])

图 10.9 展示了这种映射在 #emph[Kroken] 场景中某个物体上的应用。

#raw("SphericalMapping") 还存储了一个在执行这种映射之前应用于各点的变换；这实际上允许映射球相对于物体以任意方式定位和定向。

```
<<SphericalMapping Definition>>=
class SphericalMapping {
  public:
    <<SphericalMapping Public Methods>>
  private:
    <<SphericalMapping Private Members>>
};
```

```
<<SphericalMapping Private Members>>=
Transform textureFromRender;
```

#raw("Map()") 函数首先计算纹理空间中的点 #raw("pt")。

```
<<SphericalMapping Public Methods>>=
TexCoord2D Map(TextureEvalContext ctx) const {
    Point3f pt = textureFromRender(ctx.p);
    <<Compute
partial-differential s slash partial-differential normal p Subscript













 and
partial-differential t slash partial-differential normal p Subscript













 for spherical mapping>>
    <<Compute texture coordinate differentials for spherical mapping>>
    <<Return
left-parenthesis s comma t right-parenthesis














 texture coordinates and differentials based on spherical mapping>>
}
```

对于基于三维点 $upright(p)$ 的映射函数，公式 (10.6) 的推广为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ (s , t), ∂ (x , y)) = mat(delim: "(", frac(∂ s, ∂ upright(p)) ⋅ frac(∂ upright(p), ∂ x), frac(∂ s, ∂ upright(p)) ⋅ frac(∂ upright(p), ∂ y); frac(∂ t, ∂ upright(p)) ⋅ frac(∂ upright(p), ∂ x), frac(∂ t, ∂ upright(p)) ⋅ frac(∂ upright(p), ∂ y)) = mat(delim: "(", frac(upright(d) s, upright(d) x), frac(upright(d) s, upright(d) y); frac(upright(d) t, upright(d) x), frac(upright(d) t, upright(d) y)) . $, text(size: 8.5pt)[( 10.9 )])

对映射函数，即公式 (10.8)，求偏导数，可以得到

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ mat(delim: #none, align: #left, frac(∂ s, ∂ upright(p)), = frac(1, 2 pi (x^(2) + y^(2))) (-y , x , 0); frac(∂ t, ∂ upright(p)), = frac(1, pi (x^(2) + y^(2) + z^(2))) (frac(x z, sqrt(x^(2) + y^(2))) , frac(y z, sqrt(x^(2) + y^(2))) , - sqrt(x^(2) + y^(2))) .) $, text(size: 8.5pt)[( 10.10 )])

这些量使用纹理空间位置 #raw("pt") 计算。

```
<<Compute partial-differential s slash partial-differential normal p Subscript and partial-differential t slash partial-differential normal p Subscript for spherical mapping>>=
Float x2y2 = Sqr(pt.x) + Sqr(pt.y);
Float sqrtx2y2 = std::sqrt(x2y2);
Vector3f dsdp = Vector3f(-pt.y, pt.x, 0) / (2 * Pi * x2y2);
Vector3f dtdp = 1 / (Pi * (x2y2 + Sqr(pt.z))) *
    Vector3f(pt.x * pt.z / sqrtx2y2, pt.y * pt.z / sqrtx2y2, -sqrtx2y2);
```

然后利用公式 (10.9) 中的四个点积求出最终的微分。

```
<<Compute texture coordinate differentials for spherical mapping>>=
Vector3f dpdx = textureFromRender(ctx.dpdx);
Vector3f dpdy = textureFromRender(ctx.dpdy);
Float dsdx = Dot(dsdp, dpdx), dsdy = Dot(dsdp, dpdy);
Float dtdx = Dot(dtdp, dpdx), dtdy = Dot(dtdp, dpdy);
```

最后，前面定义的球面几何工具函数计算公式 (10.8) 的映射。

```
<<Return left-parenthesis s comma t right-parenthesis texture coordinates and differentials based on spherical mapping>>=
Vector3f vec = Normalize(pt - Point3f(0,0,0));
Point2f st(SphericalTheta(vec) * InvPi, SphericalPhi(vec) * Inv2Pi);
return TexCoord2D{st, dsdx, dsdy, dtdx, dtdy};
```

=== 10.2.3 圆柱映射

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f10.svg", width: 426.0pt)
  ],
  caption: [图 10.10：圆柱纹理映射的使用。(a) #raw("CylindricalMapping") 中 $(u , v)$ 映射的可视化。(b) 应用了纹理贴图的水壶。(c) 使用圆柱纹理映射应用的划痕纹理。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

圆柱映射实际上是将一个圆柱面包裹在物体周围，然后使用该圆柱面的参数化。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ f (upright(p)) = (frac(1, 2 pi) (pi + arctan frac(upright(p)_(y), upright(p)_(x))) , upright(p)_(z)) . $, text(size: 8.5pt)[( 10.11 )])

其使用示例见图 10.10。

注意，它返回的 $t$ 纹理坐标不一定在 0 和 1 之间；应当在 $z$ 中对映射进行缩放，使被赋予纹理的物体具有 $t ∈ [0 , 1]$，或者使所使用的纹理能够针对该范围之外的坐标返回符合期望的结果。

```
<<CylindricalMapping Definition>>=
class CylindricalMapping {
  public:
    <<CylindricalMapping Public Methods>>
  private:
    <<CylindricalMapping Private Members>>
};
```

#raw("CylindricalMapping") 还支持一个用于调整映射圆柱方向的变换。

```
<<CylindricalMapping Private Members>>=
Transform textureFromRender;
```

由于 $s$ 纹理坐标的计算方式与球面映射相同，圆柱映射的 $∂ s / ∂ upright(p)$ 与公式 (10.10) 中球面映射的对应结果一致。很容易看出，$t$ 中的偏导数为 $∂ t / ∂ upright(p) = (0 , 0 , 1)$。由于圆柱映射函数及其导数计算只是球面映射的轻微变体，这里不再给出其 #raw("Map()") 函数的实现。

=== 10.2.4 平面映射

另一种经典的映射方法是平面映射。该点实际上被投影到一个平面上；随后，平面的一种二维参数化给出该点的纹理坐标。例如，可以将点 $upright(p)$ 投影到 $z = 0$ 平面上，从而得到由 $s = upright(p)_(x)$ 和 $t = upright(p)_(y)$ 给出的纹理坐标。

定义这种参数化平面的一种方法是使用两个不平行的向量 $bold(v)_(s)$ 和 $bold(v)_(t)$，以及偏移量 $d_(s)$ 和 $d_(t)$。纹理坐标由该点相对于平面坐标系的坐标给出，其计算方法是将从该点指向原点的向量分别与向量 $bold(v)_(s)$ 和 $bold(v)_(t)$ 做点积，然后加上相应的偏移量：

#align(center)[$ f (upright(p)) = ((upright(p) - (0 , 0 , 0)) ⋅ bold(v)_(s) + d_(s) , (upright(p) - (0 , 0 , 0)) ⋅ bold(v)_(t) + d_(t)) . $]

```
<<PlanarMapping Definition>>=
class PlanarMapping {
  public:
    <<PlanarMapping Public Methods>>
  private:
    <<PlanarMapping Private Members>>
};
```

一个简单直接的构造函数（此处未列出）初始化以下成员变量。

```
<<PlanarMapping Private Members>>=
Transform textureFromRender;
Vector3f vs, vt;
Float ds, dt;
```

```
<<PlanarMapping Public Methods>>=
TexCoord2D Map(TextureEvalContext ctx) const {
    Vector3f vec(textureFromRender(ctx.p));
    <<Initialize partial derivatives of planar mapping
left-parenthesis s comma t right-parenthesis














 coordinates>>
Point2f st(ds + Dot(vec, vs), dt + Dot(vec, vt));
    return TexCoord2D{st, dsdx, dsdy, dtdx, dtdy};
}
```

平面映射的微分可以直接利用映射函数的偏导数计算，而这些偏导数很容易求得。例如，$s$ 纹理坐标关于屏幕空间 $x$ 的偏导数就是 $∂ s / ∂ x = (bold(v)_(s) ⋅ ∂ upright(p) / ∂ x)$。

```
<<Initialize partial derivatives of planar mapping left-parenthesis s comma t right-parenthesis coordinates>>=
Vector3f dpdx = textureFromRender(ctx.dpdx);
Vector3f dpdy = textureFromRender(ctx.dpdy);
Float dsdx = Dot(vs, dpdx), dsdy = Dot(vs, dpdy);
Float dtdx = Dot(vt, dpdx), dtdy = Dot(vt, dpdy);
```

=== 10.2.5 三维映射

我们还将定义一个 #raw("TextureMapping3D") 类，用于定义生成三维纹理坐标的接口。

```
<<TextureMapping3D Definition>>=
class TextureMapping3D : public TaggedPointer<PointTransformMapping> {
  public:
    <<TextureMapping3D Interface>>
};
```

它指定的 #raw("Map()") 方法返回一个三维点以及偏导数向量，形式为 #raw("TexCoord3D") 结构。

```
<<TextureMapping3D Interface>>=
TexCoord3D Map(TextureEvalContext ctx) const;
```

#raw("TexCoord3D") 与 #raw("TexCoord2D") 相对应，同时存储该点及其屏幕空间导数。

```
<<TexCoord3D Definition>>=
struct TexCoord3D {
    Point3f p;
    Vector3f dpdx, dpdy;
};
```

一种自然的三维映射是获取该点在渲染空间中的坐标，并对其应用线性变换。这通常是一个将该点带回到图元物体空间的变换。#raw("PointTransformMapping") 类实现了这种映射。

```
<<PointTransformMapping Definition>>=
class PointTransformMapping {
  public:
    <<PointTransformMapping Public Methods>>
  private:
    Transform textureFromRender;
};
```

由于它应用的是线性变换，纹理坐标的微分变化可以通过对位置的偏导数应用相同的变换来求得。

```
<<PointTransformMapping Public Methods>>=
TexCoord3D Map(TextureEvalContext ctx) const {
    return TexCoord3D{textureFromRender(ctx.p), textureFromRender(ctx.dpdx),
                      textureFromRender(ctx.dpdy)};
}
```

== 10.3 纹理接口与基本纹理

既然有多种生成二维和三维纹理坐标的方法，现在我们来定义纹理函数的一般接口。如前所述，#raw("pbrt") 支持两种类型的 #raw("Texture")：标量 #raw("Float") 值和光谱值。

对于第一种类型，有 #raw("FloatTexture")，其定义见 #raw("base/texture.h")。目前，#raw("pbrt") 中有 14 个该接口的实现，这导致 #raw("TaggedPointer") 模板类的类型列表非常冗长。因此，我们将它们汇集到一个名为 \<\<FloatTextures\>\> 的片段中，此处不再列出。

```
<<FloatTexture Definition>>=
class FloatTexture : public TaggedPointer<<<FloatTextures>> > {
  public:
    <<FloatTexture Interface>>
};
```

#raw("FloatTexture") 接受一个 #raw("TextureEvalContext")，并返回一个 #raw("Float") 值。

```
<<FloatTexture Interface>>=
Float Evaluate(TextureEvalContext ctx) const;
```

#raw("SpectrumTexture") 对光谱纹理起着同样的作用。它也有许多实现，因此我们从正文中省略了它们的枚举。它同样定义在 #raw("base/texture.h") 中。

```
<<SpectrumTexture Definition>>=
class SpectrumTexture : public TaggedPointer<<<SpectrumTextures>> > {
  public:
    <<SpectrumTexture Interface>>
};
```

由于第 4.5.4 节中讨论过的原因，#raw("SpectrumTexture") 求值例程并不返回完整的光谱分布（例如第 4.5.1 节中 #raw("Spectrum") 接口的实现）。相反，它接收一组感兴趣的波长，并仅在这些波长处返回纹理的值。

```
<<SpectrumTexture Interface>>=
SampledSpectrum Evaluate(TextureEvalContext ctx,
                         SampledWavelengths lambda) const;
```

=== 10.3.1 常量纹理

常量纹理无论在哪里求值都返回相同的值。由于它们表示常量函数，因此可以用任意采样率精确重建，因而无需抗锯齿。尽管这两种纹理非常简单，但它们实际上相当有用。通过提供这些类，所有 #raw("Material") 的所有参数都可以表示为 #raw("Texture")，无论它们是否随空间变化。例如，一个红色漫反射物体会有一个 #raw("SpectrumConstantTexture")，它总是返回红色作为该材质的漫反射颜色。这样，材质系统总是通过求值纹理来获取某一点处的表面属性，从而避免了为材质分别实现带纹理和不带纹理两个版本的需要。否则，随着材质参数数量的增加，这种方法会变得越来越难以维护。

#raw("FloatConstantTexture") 与后面所有的纹理实现一样，定义在文件 #raw("texture.h") 和 #raw("texture.cpp") 中。

```
<<FloatConstantTexture Definition>>=
class FloatConstantTexture {
  public:
    FloatConstantTexture(Float value) : value(value) {}
    Float Evaluate(TextureEvalContext ctx) const { return value; }
  private:
    Float value;
};
```

光谱常量纹理 #raw("SpectrumConstantTexture") 同样简单。下面是它的 #raw("Evaluate()") 方法；其结构的其余部分与 #raw("FloatConstantTexture") 类似，故不再列出。

```
<<SpectrumConstantTexture Public Methods>>=
SampledSpectrum Evaluate(TextureEvalContext ctx,
                         SampledWavelengths lambda) const {
    return value.Sample(lambda);
}
```

=== 10.3.2 缩放纹理

我们对纹理接口的定义方式使得在计算另一个纹理时可以方便地使用某个纹理函数的输出。这很有用，因为它让我们能够基于任意其他纹理类型来定义通用的纹理操作。#raw("FloatScaledTexture") 接收两个 #raw("Float") 值的纹理，并返回它们值的乘积。

```
<<FloatScaledTexture Definition>>=
class FloatScaledTexture {
  public:
    <<FloatScaledTexture Public Methods>>
  private:
    FloatTexture tex, scale;
};
```

#raw("FloatScaledTexture") 忽略抗锯齿，把抗锯齿的工作留给它的两个子纹理各自处理，而不去对它们的乘积做抗锯齿。虽然很容易证明两个带限函数的乘积也是带限的，但乘积中出现的最高频率可能高于两个因子各自单独的最高频率。因此，即使缩放纹理和数值纹理都完美地做了抗锯齿，其结果也可能没有。幸运的是，这种纹理最常见的用途是用一个常量去缩放另一个纹理，在这种情况下，另一个纹理自身的抗锯齿就足够了。

在其 #raw("Evaluate()") 方法的实现中有一点值得注意：如果缩放纹理返回 0，它会跳过对 #raw("tex") 纹理的求值。在计算并非必要时避免付出这一计算开销是值得的。

```
<<FloatScaledTexture Public Methods>>=
Float Evaluate(TextureEvalContext ctx) const {
    Float sc = scale.Evaluate(ctx);
    if (sc == 0) return 0;
    return tex.Evaluate(ctx) * sc;
}
```

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f11.svg", width: 426.0pt)
  ],
  caption: [图 10.11：在 #emph[Watercolor] 场景中使用 #raw("SpectrumScaledTexture")。(a) 笔触纹理与 (b) 表示斑点的遮罩纹理的乘积得到 (c) 彩色斑点。(d) 将其应用到桌面表面上，就得到了一个令人信服的颜料泼洒效果。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f12.svg", width: 318.5pt)
  ],
  caption: [图 10.12：在 #emph[Kroken] 场景中使用混合纹理。(a) #raw("SpectrumMixTexture") 用于确定下方两个杯子表面上每一点的颜色。(b) 用这张图像纹理对两个固定的 RGB 颜色进行调制。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("SpectrumScaledTexture") 是较为直白的变体，因此不在此列出。其使用示例见图 10.11。

=== 10.3.3 混合纹理

混合纹理是缩放纹理更为通用的变体。它们基于一个标量混合因子，在两个相同类型的纹理之间进行混合。注意，混合因子可以使用常量纹理来实现均匀混合，也可以使用更复杂的 #raw("Texture") 来实现空间上非均匀的混合。图 10.12 展示了 #raw("SpectrumMixTexture") 的使用，其中一张图像被用来在两个常量 RGB 颜色之间进行混合。

```
<<FloatMixTexture Definition>>=
class FloatMixTexture {
  public:
    <<FloatMixTexture Public Methods>>
  private:
    FloatTexture tex1, tex2;
    FloatTexture amount;
};
```

求值混合时，会对三个纹理分别求值，并用浮点数值在两者之间做线性插值。当混合量 #raw("amt") 为零时，返回第一个纹理的值；当它为一时，返回第二个纹理的值。这里的 #raw("Evaluate()") 方法确保在混合量表明只需要其中一个纹理的值时，不会对纹理做不必要的求值。（第 15.1.1 节进一步讨论了为什么这里的逻辑要写成这样，而不是例如使用级联的 #raw("if") 测试、每个测试直接返回相应的值。）我们通常假定 #raw("amt") 介于零和一之间，但这一行为并未强制执行，因此也可以进行外插。

与缩放纹理一样，这里忽略了抗锯齿，因此有可能在此引入走样。

```
<<FloatMixTexture Public Methods>>=
Float Evaluate(TextureEvalContext ctx) const {
    Float amt = amount.Evaluate(ctx);
    Float t1 = 0, t2 = 0;
    if (amt != 1) t1 = tex1.Evaluate(ctx);
    if (amt != 0) t2 = tex2.Evaluate(ctx);
    return (1 - amt) * t1 + amt * t2;
}
```

我们不在此列出 #raw("SpectrumMixTexture") 的实现，因为它与 #raw("FloatMixTexture") 的实现类似。

根据表面的朝向在两个纹理之间进行混合也很有用。#raw("FloatDirectionMixTexture") 和 #raw("SpectrumDirectionMixTexture") 利用表面法线与一个指定方向的点积来计算这样的权重。由于二者非常相似，我们只讨论 #raw("SpectrumDirectionMixTexture")。

```
<<SpectrumDirectionMixTexture Definition>>=
class SpectrumDirectionMixTexture {
  public:
    <<SpectrumDirectionMixTexture Public Methods>>
  private:
    <<SpectrumDirectionMixTexture Private Members>>
};
```

```
<<SpectrumDirectionMixTexture Private Members>>=
SpectrumTexture tex1, tex2;
Vector3f dir;
```

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f13.svg", width: 312.0pt)
  ],
  caption: [图 10.13：在 #emph[Kroken] 场景中使用 #raw("SpectrumDirectionMixTexture")。该纹理用于在两个图像纹理之间进行选择：一个使用平面投影来指定杂志的封面图像，另一个使用不同的平面投影来指定其书脊。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

如果法线与指定方向一致，则返回 #raw("tex1")；如果二者垂直，则返回 #raw("tex2")。否则，对两个纹理进行混合。图 10.13 展示了这种纹理的一个使用示例。

```
<<SpectrumDirectionMixTexture Public Methods>>=
SampledSpectrum Evaluate(TextureEvalContext ctx,
                         SampledWavelengths lambda) const {
    Float amt = AbsDot(ctx.n, dir);
    SampledSpectrum t1, t2;
    if (amt != 0) t1 = tex1.Evaluate(ctx, lambda);
    if (amt != 1) t2 = tex2.Evaluate(ctx, lambda);
    return amt * t1 + (1 - amt) * t2;
}
```

== 10.4 图像纹理

图像纹理存储的是纹理函数点采样值的二维数组。它们利用这些采样值重建一个连续的图像函数，该函数可以在任意 $(s , t)$ 位置处求值。#footnote[术语 #emph[纹理映射] 常被用来指代这种类型的纹理，尽管这种用法模糊了计算纹理坐标的映射与纹理函数本身之间的区别。] 这些采样值通常被称为 #emph[纹素]，因为它们类似于图像中的像素，但用于纹理的语境中。图像纹理是计算机图形学中使用最广泛的纹理类型；数字照片、扫描的艺术作品、用图像编辑程序创建的图像，以及由渲染器生成的图像，都是这种特定纹理表示极为有用的数据来源（图 10.14）。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__watercolor-with-textures.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 有纹理])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__watercolor-without-textures.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 无纹理])),
)
  ],
  caption: [图 10.14：图像纹理示例。在 #emph[Watercolor] 场景中，图像纹理被广泛用于表示随空间变化的表面外观属性。(a) 使用图像纹理渲染的场景。(b) 每个图像纹理都被替换为其平均值。注意损失了多少视觉上的丰富细节。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

与大多数其他类型的纹理一样，#raw("pbrt") 同时提供 #raw("Float") 变体和光谱变体。两种实现都继承自 #raw("ImageTextureBase")，后者提供了一些公共功能。

```
<<ImageTextureBase Definition>>=
class ImageTextureBase {
  public:
    <<ImageTextureBase Public Methods>>
  protected:
    <<ImageTextureBase Protected Members>>
  private:
    <<ImageTextureBase Private Members>>
};
```

下面我们将介绍 #raw("SpectrumImageTexture") 的实现；#raw("FloatImageTexture") 与之类似，没有引入任何新内容。

```
<<SpectrumImageTexture Definition>>=
class SpectrumImageTexture : public ImageTextureBase {
  public:
    <<SpectrumImageTexture Public Methods>>
  private:
    <<SpectrumImageTexture Private Members>>
};
```

=== 10.4.1 纹理内存管理

#raw("SpectrumImageTexture") 构造函数的调用方会提供纹理映射函数、图像文件名，以及用于控制图像贴图滤波、边界条件处理方式和颜色到光谱样本转换方式的各种参数。所有必要的初始化都由 #raw("ImageTextureBase") 完成。

```
<<SpectrumImageTexture Public Methods>>=
SpectrumImageTexture(TextureMapping2D mapping, std::string filename,
        MIPMapFilterOptions filterOptions, WrapMode wrapMode, Float scale,
        bool invert, ColorEncoding encoding, SpectrumType spectrumType,
        Allocator alloc)
    : ImageTextureBase(mapping, filename, filterOptions, wrapMode,
                       scale, invert, encoding, alloc),
      spectrumType(spectrumType) {}
```

如第 4.6.6 节所述，RGB 颜色转换为光谱的方式取决于它们是否表示反射率。#raw("spectrumType") 会记录纹理表示的是哪一类 RGB。

```
<<SpectrumImageTexture Private Members>>=
SpectrumType spectrumType;
```

图像文件的内容用于创建 #raw("MIPMap") 类的一个实例，该实例将纹素存储在内存中，并负责重建与滤波的细节，以减少锯齿。

```
<<ImageTextureBase Public Methods>>=
ImageTextureBase(TextureMapping2D mapping, std::string filename,
        MIPMapFilterOptions filterOptions, WrapMode wrapMode, Float scale,
        bool invert, ColorEncoding encoding, Allocator alloc)
    : mapping(mapping), filename(filename), scale(scale), invert(invert) {
    <<Get MIPMap from texture cache if present>>
    <<Create MIPMap for filename and add to texture cache>>
}
```

可以为每个纹理指定一个浮点缩放值；它会应用于 #raw("Evaluate()") 方法返回的值。此外，将 #raw("invert") 参数设为 #raw("true") 值，会使纹理值在返回前先从 1 中减去。虽然使用缩放纹理和混合纹理也能实现相同功能，但在这里直接由纹理提供该功能也很方便。这样做可以提高 GPU 上的纹理求值效率，第 15.3.9 节将进一步讨论这一点。

```
<<ImageTextureBase Protected Members>>=
TextureMapping2D mapping;
std::string filename;
Float scale;
bool invert;
MIPMap *mipmap;
```

每个 MIP 映射都可能占用相当可观的内存，而复杂场景中可能有数千个图像纹理。由于磁盘上的同一幅图像可能在场景中被多个纹理重复使用，#raw("pbrt") 维护了一张已加载 MIP 映射的表，使它们即使被多个图像纹理使用，也只会载入内存一次。

#raw("pbrt") 会在场景描述解析完成后并行加载纹理；这样可以缩短开始渲染前的启动时间。因此，这里使用互斥锁来确保同一时刻只有一个线程访问纹理缓存。注意，如果缓存中找不到 #raw("MIPMap")，则会在读取它之前释放锁，以便其他线程在此期间访问缓存。

```
<<Get MIPMap from texture cache if present>>=
TexInfo texInfo(filename, filterOptions, wrapMode, encoding);
std::unique_lock<std::mutex> lock(textureCacheMutex);
if (auto iter = textureCache.find(texInfo); iter != textureCache.end()) {
    mipmap = iter->second;
    return;
}
lock.unlock();
```

纹理缓存本身使用 #raw("std::map") 管理。

```
<<ImageTextureBase Private Members>>=
static std::mutex textureCacheMutex;
static std::map<TexInfo, MIPMap *> textureCache;
```

#raw("TexInfo") 是一个简单的结构体，用作纹理缓存 #raw("std::map") 的键。它保存了将 #raw("MIPMap") 复用于另一个图像纹理时所有必须匹配的具体信息。

```
<<TexInfo Definition>>=
struct TexInfo {
    <<TexInfo Public Methods>>
    std::string filename;
    MIPMapFilterOptions filterOptions;
    WrapMode wrapMode;
    ColorEncoding encoding;
};
```

#raw("TexInfo") 的构造函数在此未给出，它使用传入的值设置成员变量。它唯一的另一个方法是比较运算符，#raw("std::map") 需要用到该运算符。

```
<<TexInfo Public Methods>>=
bool operator<(const TexInfo &t) const {
    return std::tie(filename, filterOptions, encoding, wrapMode) <
           std::tie(t.filename, t.filterOptions, t.encoding, t.wrapMode);
}
```

如果纹理尚未加载，调用 #raw("CreateFromFile()") 会返回其对应的 #raw("MIPMap")。如果找不到文件或读取时出错，#raw("pbrt") 会输出错误消息并退出，因此这里无需处理 #raw("nullptr") 返回值。

```
<<Create MIPMap for filename and add to texture cache>>=
mipmap = MIPMap::CreateFromFile(filename, filterOptions, wrapMode,
                                encoding, alloc);
lock.lock();
textureCache[texInfo] = mipmap;
```

=== 10.4.2 图像纹理求值

在介绍 #raw("MIPMap") 的实现之前，我们先讨论 #raw("SpectrumImageTexture") 的 #raw("Evaluate()") 方法。

```
<<SpectrumImageTexture Method Definitions>>=
SampledSpectrum SpectrumImageTexture::Evaluate(
        TextureEvalContext ctx, SampledWavelengths lambda) const {
    <<Apply texture mapping and flip
t






 coordinate for image texture lookup>>
    <<Lookup filtered RGB value in MIPMap>>
    <<Return SampledSpectrum for RGB image texture value>>
}
```

借助 #raw("TextureMapping2D") 的 #raw("Map()") 方法，可以轻松计算用于滤波的 $(s , t)$ 纹理坐标及其导数。不过，$t$ 坐标必须翻转，因为 #raw("pbrt") 的 #raw("Image") 类（以及基于它的 #raw("MIPMap")）将 $(0 , 0)$ 定义为图像左上角，而图像纹理以左下角为 $(0 , 0)$。（这些是计算机图形学中索引这些实体的惯用约定。）

```
<<Apply texture mapping and flip t coordinate for image texture lookup>>=
TexCoord2D c = mapping.Map(ctx);
c.st[1] = 1 - c.st[1];
```

#raw("MIPMap") 的 #raw("Filter()") 方法给出图像纹理在指定区域上的滤波值；任何指定的缩放或反转都很容易应用于它返回的值。这里调用 #raw("ClampZero()") 可确保反转后不会返回负值。

```
<<Lookup filtered RGB value in MIPMap>>=
RGB rgb = scale * mipmap->Filter<RGB>(c.st, {c.dsdx, c.dtdx},
                                            {c.dsdy, c.dtdy});
rgb = ClampZero(invert ? (RGB(1, 1, 1) - rgb) : rgb);
```

如第 4.6.2 节所述，为了解释 #raw("RGB") 颜色值的含义，必须知道其 RGB 色彩空间。通常，从磁盘读取图像文件格式的代码会随读入的图像返回一个 #raw("RGBCcolorSpace")。大多数 RGB 图像格式默认采用 sRGB，有些还允许指定其他色彩空间。（例如，OpenEXR 允许在图像文件的元数据中指定任意 RGB 色彩空间的原色。）有了色彩空间和 #raw("spectrumType") 的值，就可以创建适当类型的 RGB 光谱，进而可以调用其 #raw("Spectrum::Sample()") 来获得将要返回的 #raw("SampledSpectrum")。

如果 #raw("MIPMap") 没有关联的色彩空间，则假定图像在所有通道中具有相同的值，并对所有光谱样本返回一个常量值。在非优化构建中，会通过调用 #raw("DCHECK()") 来验证这一假设。

```
<<Return SampledSpectrum for RGB image texture value>>=
if (const RGBColorSpace *cs = mipmap->GetRGBColorSpace(); cs) {
    if (spectrumType == SpectrumType::Unbounded)
        return RGBUnboundedSpectrum(*cs, rgb).Sample(lambda);
    else if (spectrumType == SpectrumType::Albedo)
        return RGBAlbedoSpectrum(*cs, Clamp(rgb, 0, 1)).Sample(lambda);
    else
        return RGBIlluminantSpectrum(*cs, rgb).Sample(lambda);
}
DCHECK(rgb[0] == rgb[1] && rgb[1] == rgb[2]);
return SampledSpectrum(rgb[0]);
```

=== 10.4.3 MIP 映射

和往常一样，如果图像纹理函数的高频细节超过了纹理采样率所能表示的范围，最终图像中就会出现锯齿。在对函数求值之前，必须通过预滤波去除所有高于奈奎斯特极限的频率。图 10.15 展示了我们面临的基本问题：图像纹理的纹素是以固定频率对某个图像函数进行采样得到的样本。查找的滤波区域由其 $(s , t)$ 中心点，以及到相邻图像样本的估计纹理坐标位置的偏移量给出。由于这些偏移量是对纹理采样率的估计，为了满足奈奎斯特准则，我们必须去除所有高于相邻样本间距两倍的频率。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f15.svg", width: 120.2pt)
  ],
  caption: [图 10.15：给定执行图像贴图查找的点（由中心的实心点表示）以及纹理空间采样率的估计值（由相邻的实心点表示），可能需要对图像贴图中大量纹素（由空心点表示）的贡献进行滤波。],
  numbering: none,
  gap: 8pt,
)

纹理采样与重建过程和第 8 章讨论的图像采样过程有几个关键区别。这些区别使得我们可以用更有效且计算开销更低的技术来解决抗锯齿问题。例如，在这里获取一个样本的值代价很低——只需查找数组即可（而不必追踪多条光线来计算辐射亮度）。此外，由于纹理图像函数完全由样本集定义，而且其最高频率可能是什么并无疑问，因此不存在与样本之间函数行为相关的不确定性。这些区别使得我们可以在采样前去除纹理中的细节，从而消除锯齿。

然而，纹理采样率通常会逐像素变化。采样率由场景几何及其朝向、纹理坐标映射函数，以及相机投影和图像采样率决定。由于纹理采样率并不固定，纹理滤波算法需要能够高效地对纹理样本的任意区域进行滤波。

#raw("MIPMap") 类实现了多种滤波宽度随空间变化的纹理滤波方法。它位于 #raw("util/mipmap.h") 和 #raw("util/mipmap.cpp") 文件中。它提供的滤波算法从简单的点采样，到双线性插值和三线性插值，再到椭圆加权平均（EWA）；其中三线性插值速度快、易于实现，曾广泛用于早期图形硬件的纹理滤波，而 EWA 更复杂，但能返回质量极高的结果。图 10.16 比较了使用三线性插值和 EWA 算法进行纹理滤波的结果。

```
<<MIPMap Definition>>=
class MIPMap {
  public:
    <<MIPMap Public Methods>>
  private:
    <<MIPMap Private Methods>>
    <<MIPMap Private Members>>
};
```

#figure(
  [
#image("/figures/Textures_and_Materials__sphere-ewa-vs-trilerp.jpg", width: 455.0pt)
  ],
  caption: [图 10.16：正确地对图像映射进行滤波可以显著改善图像质量。左侧球体使用三线性插值，右侧球体使用 EWA 算法。这两种方法都比图 10.1 中左侧球体上未滤波的图像映射效果好得多。三线性插值在处理强各向异性的滤波足迹方面不如 EWA 有效，这就是左侧球体上的线条更加模糊的原因。在滤波足迹高度各向异性的区域，例如球体极点以及靠近边缘的区域，EWA 能够解析出多得多的细节。],
  numbering: none,
  gap: 8pt,
)

如果向 #raw("MIPMap") 构造函数提供 RGB 图像，其通道在内存中应按 R、G、B 的顺序存储；为提高效率，以下代码假定情况确实如此。当前在 #raw("pbrt") 中使用 #raw("MIPMaps") 的所有代码都确保了这一点。

```
<<MIPMap Method Definitions>>=
MIPMap::MIPMap(
        Image image, const RGBColorSpace *colorSpace, WrapMode wrapMode,
        Allocator alloc, const MIPMapFilterOptions &options)
    : colorSpace(colorSpace), wrapMode(wrapMode), options(options) {
    pyramid = Image::GeneratePyramid(std::move(image), wrapMode, alloc);
}
```

为了限制可能需要访问的纹素数量，这些滤波方法使用由原始图像的预滤波版本组成的#emph[图像金字塔]，这些版本的分辨率逐级降低，从而加速滤波操作。#footnote[“MIP map”这一名称源自拉丁语 #emph[multum in parvo]，意为“少中见多”，是对图像金字塔的一种形象描述。] 原始图像的纹素位于金字塔的最底层，每一层图像的分辨率都是前一层的一半，直到最顶层；最顶层只有一个纹素，表示原始图像中所有纹素的平均值。与只存储最精细层级相比，这组图像最多只需额外占用 $1 / 3$ 的内存，并且可用于快速求得原始图像大区域上的滤波值。金字塔背后的基本思想是：如果需要对一个较大的纹素区域进行滤波，那么合理的近似方法是使用金字塔中更高的层级，并在该层级上对相同区域进行滤波，从而访问少得多的纹素。

#raw("MIPMap") 的图像金字塔由一个包含多个 #raw("Image") 的向量表示。有关 #raw("Image") 的实现，请参见第 B.5 节；有关其生成图像金字塔的 #raw("GeneratePyramid()") 方法，请参见第 B.5.5 节。

```
<<MIPMap Private Members>>=
pstd::vector<Image> pyramid;
const RGBColorSpace *colorSpace;
WrapMode wrapMode;
MIPMapFilterOptions options;
```

滤波算法的选择以及 #raw("EWA") 方法使用的一个参数由 #raw("MIPMapFilterOptions") 表示。

```
<<MIPMapFilterOptions Definition>>=
struct MIPMapFilterOptions {
    FilterFunction filter = FilterFunction::EWA;
    Float maxAnisotropy = 8.f;
};
```

```
<<FilterFunction Definition>>=
enum class FilterFunction { Point, Bilinear, Trilinear, EWA };
```

一些简单的实用方法返回有关图像金字塔以及 #raw("MIPMap") 的色彩空间的信息。

```
<<MIPMap Public Methods>>=
Point2i LevelResolution(int level) const {
    return pyramid[level].Resolution();
}
int Levels() const { return int(pyramid.size()); }
const RGBColorSpace *GetRGBColorSpace() const { return colorSpace; }
const Image &GetLevel(int level) const { return pyramid[level]; }
```

给定图像金字塔，我们将定义一些实用的 #raw("MIPMap") 方法，用于获取指定金字塔层级和离散整数像素坐标处的纹素值。对于 #raw("RGB") 变体，隐含的假设是图像通道按 R、G、B（可能还有 A）的顺序排列。

```
<<MIPMap Method Definitions>>+=
template <>
RGB MIPMap::Texel(int level, Point2i st) const {
    if (int nc = pyramid[level].NChannels(); nc == 3 || nc == 4)
        return RGB(pyramid[level].GetChannel(st, 0, wrapMode),
                   pyramid[level].GetChannel(st, 1, wrapMode),
                   pyramid[level].GetChannel(st, 2, wrapMode));
    else {
        Float v = pyramid[level].GetChannel(st, 0, wrapMode);
        return RGB(v, v, v);
    }
}
```

这里未包含的 #raw("Texel()") 的 #raw("Float") 特化版本与之类似。

=== 10.4.4 图像映射滤波

#raw("MIPMap") 的 #raw("Filter()") 方法返回给定的 $(s , t)$ 坐标处的滤波图像函数值。它接受两个导数，用于给出 $(s , t)$ 相对于图像像素采样值的变化。

```
<<MIPMap Method Definitions>>+=
template <typename T>
T MIPMap::Filter(Point2f st, Vector2f dst0, Vector2f dst1) const {
    if (options.filter != FilterFunction::EWA) {
        <<Handle non-EWA MIP Map filter>>
    }
    <<Compute EWA ellipse axes>>
    <<Clamp ellipse vector ratio if too large>>
    <<Choose level of detail for EWA lookup and perform EWA filtering>>
}
```

下面将介绍的 #raw("EWA") 滤波技术使用 $(s , t)$ 的两个导数来计算#emph[各向异性滤波器]——即在不同维度上采用不同滤波量的滤波器。另外三种方法使用#emph[各向同性滤波器]，在两个维度上的滤波程度相同。各向同性滤波器比各向异性滤波器的计算效率更高，但结果质量不如后者。对于这些方法，只需一个值即可指定滤波器的宽度。这里保守地选择宽度，以避免在 $s$ 和 $t$ 两个方向上产生走样；不过，这种选择意味着以倾斜角度观察的纹理会显得模糊，因为在这种情况下，一个方向所需的采样率与另一个方向上的采样率会有很大差异。

```
<<Handle non-EWA MIP Map filter>>=
Float width = 2 * std::max({std::abs(dst0[0]), std::abs(dst0[1]),
                            std::abs(dst1[0]), std::abs(dst1[1])});
<<Compute MIP Map level for width and handle very wide filter>>
if (options.filter == FilterFunction::Point) {
    <<Return point-sampled value at selected MIP level>>
} else if (options.filter == FilterFunction::Bilinear) {
    <<Return bilinear-filtered value at selected MIP level>>
} else {
    <<Return trilinear-filtered value at selected MIP level>>
}
```

由于在滤波器宽度较大时对许多纹素进行滤波效率低下，该方法会从金字塔中选择一个 MIP 映射层级，使该层级上的滤波区域覆盖四个纹素。图 10.17 说明了这一思想。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f17.svg", width: 289.2pt)
  ],
  caption: [图 10.17：为三角形滤波器选择 MIP 映射层级。#raw("MIPMap") 选择一个层级，使滤波器覆盖四个纹素。],
  numbering: none,
  gap: 8pt,
)

由于金字塔各层级的分辨率都是 2 的幂，因此层级 $l$ 的分辨率为 $2^(upright(n) upright(L) upright("evels") - 1 - l)$。因此，要找到纹素间距宽度为 $w$ 的层级，需要求解

#align(center)[$ frac(1, w) = 2^(upright(n) upright(L) upright("evels") - 1 - l) $]

对于 $l$。一般而言，这将是一个位于两个 MIP 映射层级之间的浮点值。$l$ 的值大于金字塔层级数时，表示滤波器宽度大于图像宽度，此时返回顶层中的单个像素。

```
<<Compute MIP Map level for width and handle very wide filter>>=
int nLevels = Levels();
Float level = nLevels - 1 + Log2(std::max<Float>(width, 1e-8));
if (level >= Levels() - 1)
    return Texel<T>(Levels() - 1, Point2i(0, 0));
int iLevel = std::max(0, int(pstd::floor(level)));
```

对于点采样纹理查找，只需将 $[0 , 1]$ 上的连续纹理坐标转换为图像分辨率上的离散坐标，并通过 #raw("MIPMap") 的 #raw("Texel()") 方法获取相应的纹素值。

```
<<Return point-sampled value at selected MIP level>>=
Point2i resolution = LevelResolution(iLevel);
Point2i sti(pstd::round(st[0] * resolution[0] - 0.5f),
            pstd::round(st[1] * resolution[1] - 0.5f));
return Texel<T>(iLevel, sti);
```

双线性滤波等价于使用三角形滤波器进行滤波，很容易通过调用 #raw("Bilerp()") 来实现。

```
<<Return bilinear-filtered value at selected MIP level>>=
return Bilerp<T>(iLevel, st);
```

双线性插值在一个单独的方法中提供，以便它也可用于三线性滤波。

```
<<MIPMap Method Definitions>>+=
template <>
RGB MIPMap::Bilerp(int level, Point2f st) const {
    if (int nc = pyramid[level].NChannels(); nc == 3 || nc == 4)
        return RGB(pyramid[level].BilerpChannel(st, 0, wrapMode),
                   pyramid[level].BilerpChannel(st, 1, wrapMode),
                   pyramid[level].BilerpChannel(st, 2, wrapMode));
    else {
        Float v = pyramid[level].BilerpChannel(st, 0, wrapMode);
        return RGB(v, v, v);
    }
}
```

如图 10.17 所示，对采样点周围的四个纹素应用三角形滤波器时，滤波区域要么过小，要么过大（除非滤波器宽度经过非常谨慎的选择）。因此，#raw("Trilinear") 滤波选项会在这两个层级上分别应用三角形滤波器，并根据 #raw("level") 与这两个层级的接近程度在二者之间进行混合。这有助于隐藏最终图像中相邻像素从一个 MIP 映射层级过渡到下一个层级时的变化。虽然以这种方式在两个层级上分别对四个纹素应用三角形滤波器，通常不会得到与对原始像素应用三角形滤波器完全相同的结果，但实际差异并不大，而这种方法的效率值得付出这一代价。无论如何，在纹理质量较为重要时，应使用下面的椭圆加权平均滤波方法。

```
<<Return trilinear-filtered value at selected MIP level>>=
if (iLevel == 0)
    return Bilerp<T>(0, st);
else
    return Lerp(level - iLevel, Bilerp<T>(iLevel, st),
                Bilerp<T>(iLevel + 1, st));
```

椭圆加权平均（EWA）算法根据纹理空间中的两个微分向量拟合出一个椭圆，然后用高斯滤波函数对纹理进行滤波（图 10.18）。它被广泛认为是图形学中最优秀的纹理滤波算法之一，并且是从采样理论的基本原理精心推导出来的。与三角形滤波器不同，它可以对纹理中任意方向的区域进行滤波，并在不同方向上采用不同的滤波范围。由于它是各向异性滤波器，能够适应两个图像轴方向上不同的采样率，因此其结果质量更高。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f18.svg", width: 120.2pt)
  ],
  caption: [图 10.18：EWA 滤波器对求值点周围椭圆区域内的纹素应用高斯滤波器。椭圆的范围使其边缘经过由纹理坐标偏导数估计出的相邻纹理采样位置。],
  numbering: none,
  gap: 8pt,
)

这里不展示该滤波器的完整推导，不过需要指出，它的特点在于是一种#emph[统一重采样滤波器]：它同时计算经高斯滤波的纹理函数与图像空间中的高斯重建滤波器卷积后的结果。相比之下，许多其他纹理滤波方法忽略了图像空间滤波器的影响，或者等价地假定它是一个盒式滤波器。即使渲染图像时并未使用高斯滤波器对样本进行滤波，只要所用滤波器的形状与高斯滤波器 somewhat 相似，例如 Mitchell 滤波器和加窗 sinc 滤波器，适度考虑图像滤波器的空间变化也能改善结果。

纹理坐标在屏幕空间中的偏导数定义了这个椭圆。该查找方法首先确定两条轴中哪一条更长，并在必要时交换它们，使 #raw("dst0") 成为较长的向量。较短向量的长度将用于选择 MIP 贴图层级。

```
<<Compute EWA ellipse axes>>=
if (LengthSquared(dst0) < LengthSquared(dst1))
    pstd::swap(dst0, dst1);
Float longerVecLength = Length(dst0), shorterVecLength = Length(dst1);
```

接下来考虑较长向量与较短向量的长度之比。较大的比值意味着椭圆非常狭长。由于这种方法会根据较短微分向量的长度选择 MIP 贴图层级，并从该层级过滤纹素，因此较大的比值意味着需要过滤大量纹素。为避免这种开销，并确保任何 EWA 查找的耗时都有界，可以增加较短向量的长度，以限制这一比值。其结果可能会增加模糊程度，不过这种影响在实践中通常并不明显。

```
<<Clamp ellipse vector ratio if too large>>=
if (shorterVecLength * options.maxAnisotropy < longerVecLength &&
    shorterVecLength > 0) {
    Float scale = longerVecLength /
        (shorterVecLength * options.maxAnisotropy);
    dst1 *= scale;
    shorterVecLength *= scale;
}
if (shorterVecLength == 0)
    return Bilerp<T>(0, st);
```

与三角形滤波器一样，EWA 滤波器也利用图像金字塔来减少一次特定纹理查找所需过滤的纹素数量，它根据较短向量的长度选择 MIP 贴图层级。由于上述钳制限制了比值，所使用的纹素总数因此是有界的。给定较短向量的长度后，确定适当金字塔层级的计算与三角形滤波器所用的计算相同。类似地，这里的实现也会在计算得到的细节层级上下两个层级的滤波结果之间进行混合，以减少从一个层级过渡到另一个层级时产生的伪影。

```
<<Choose level of detail for EWA lookup and perform EWA filtering>>=
Float lod = std::max<Float>(0, Levels() - 1 + Log2(shorterVecLength));
int ilod = pstd::floor(lod);
return Lerp(lod - ilod, EWA<T>(ilod, st, dst0, dst1),
            EWA<T>(ilod + 1, st, dst0, dst1));
```

#raw("MIPMap::EWA()") 方法实际上会在特定层级上应用滤波器。

```
<<MIPMap Method Definitions>>+=
template <typename T>
T MIPMap::EWA(int level, Point2f st, Vector2f dst0, Vector2f dst1) const {
    if (level >= Levels())
        return Texel<T>(Levels() - 1, {0, 0});
    <<Convert EWA coordinates to appropriate scale for level>>
    <<Find ellipse coefficients that bound EWA filter region>>
    <<Compute the ellipse’s
left-parenthesis s comma t right-parenthesis














 bounding box in texture space>>
    <<Scan over ellipse bound and evaluate quadratic equation to filter image>>
}
```

该方法首先将 $[0 , 1]$ 中的纹理坐标转换为以所选 MIP 贴图层级的分辨率表示的坐标及微分。它还会从连续位置坐标中减去 $0.5$，使采样点与离散的纹素坐标对齐，这与 #raw("MIPMap::Bilerp()") 中所做的相同。

```
<<Convert EWA coordinates to appropriate scale for level>>=
Point2i levelRes = LevelResolution(level);
st[0] = st[0] * levelRes[0] - 0.5f;
st[1] = st[1] * levelRes[1] - 0.5f;
dst0[0] *= levelRes[0];
dst0[1] *= levelRes[1];
dst1[0] *= levelRes[0];
dst1[1] *= levelRes[1];
```

接下来，它计算由向量 #raw("(ds0,dt0)") 和 #raw("(ds1,dt1)") 定义、以原点为中心的椭圆的隐式方程系数。将椭圆放在原点而不是 $(s , t)$ 处，可以简化隐式方程及其系数的计算，而且在随后计算方程时很容易对此进行修正。对于位于该椭圆内部的所有点 $(s , t)$，隐式方程的一般形式为

#align(center)[$ e (s , t) = A s^(2) + B s t + C t^(2) < F , $]

不过，将等式两边除以 $F$ 并将其表示为以下形式，计算效率更高

#align(center)[$ e (s , t) = frac(A, F) s^(2) + frac(B, F) s t + frac(C, F) t^(2) = A' s^(2) + B' s t + C' t^(2) < 1 . $]

这里不推导给出这些系数值的方程，不过感兴趣的读者可以很容易地验证其正确性。#footnote[Heckbert 的论文给出了最初的推导（Heckbert 1989b，第 80 页）：A 和 C 中各多加了一项 1，使椭圆至少具有一个纹素间距的宽度。这可确保在最精细层级上进行放大时，椭圆不会落在纹素之间。]

```
<<Find ellipse coefficients that bound EWA filter region>>=
Float A = Sqr(dst0[1]) + Sqr(dst1[1]) + 1;
Float B = -2 * (dst0[0] * dst0[1] + dst1[0] * dst1[1]);
Float C = Sqr(dst0[0]) + Sqr(dst1[0]) + 1;
Float invF = 1 / (A * C - Sqr(B) * 0.25f);
A *= invF;
B *= invF;
C *= invF;
```

下一步是找出可能位于椭圆内部的纹素所对应的轴对齐包围盒，其坐标采用离散的整数纹素坐标。EWA 算法会遍历所有这些候选纹素，并过滤其中确实位于椭圆内部的纹素所做的贡献。该包围盒通过确定椭圆在 $s$ 和 $t$ 方向上取得的最小值与最大值来求得。这些极值可以通过求偏导数 $∂ e / ∂ s$ 和 $∂ e / ∂ t$，求出它们关于 $s = 0$ 和 $t = 0$ 的解，再加上椭圆中心的偏移量来计算。为简洁起见，这里不包含这些表达式的推导。

```
<<Compute the ellipse’s left-parenthesis s comma t right-parenthesis bounding box in texture space>>=
Float det = -Sqr(B) + 4 * A * C;
Float invDet = 1 / det;
Float uSqrt = SafeSqrt(det * C), vSqrt = SafeSqrt(A * det);
int s0 = pstd::ceil(st[0] - 2 * invDet * uSqrt);
int s1 = pstd::floor(st[0] + 2 * invDet * uSqrt);
int t0 = pstd::ceil(st[1] - 2 * invDet * vSqrt);
int t1 = pstd::floor(st[1] + 2 * invDet * vSqrt);
```

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f19.svg", width: 120.2pt)
  ],
  caption: [图 10.19：求取用于 EWA 滤波器查表的 $r^(2)$ 椭圆值。],
  numbering: none,
  gap: 8pt,
)

现在包围盒已经确定，EWA 算法会遍历其中的纹素，并通过平移将每个纹素变换到以纹理查找点 $(s , t)$ 为原点的坐标系中。随后，它计算椭圆方程，以判断该纹素是否位于椭圆内部（图 10.19）；如果位于内部，则计算该纹素的滤波权重。最终返回的滤波值是椭圆内部纹素 $T (s' , t')$ 的加权和，其中 $f$ 是高斯滤波函数：

#align(center)[$ frac(sum f (s' - s , t' - t) T (s' , t'), sum f (s' - s , t' - t)) . $]

```
<<Scan over ellipse bound and evaluate quadratic equation to filter image>>=
T sum{};
Float sumWts = 0;
for (int it = t0; it <= t1; ++it) {
    Float tt = it - st[1];
    for (int is = s0; is <= s1; ++is) {
        Float ss = is - st[0];
        <<Compute squared radius and filter texel if it is inside the ellipse>>
    }
}
return sum / sumWts;
```

隐式方程 $e (s , t)$ 的一个优点在于，它在某个纹素处的值等于从椭圆中心到该纹素的距离与沿经过该纹素的直线从椭圆中心到椭圆边界的距离之比的平方（图 10.19）。这个值可以用作索引，查询预先计算好的高斯滤波函数值查找表。

```
<<Compute squared radius and filter texel if it is inside the ellipse>>=
Float r2 = A * Sqr(ss) + B * ss * tt + C * Sqr(tt);
if (r2 < 1) {
    int index = std::min<int>(r2 * MIPFilterLUTSize, MIPFilterLUTSize - 1);
    Float weight = MIPFilterLUT[index];
    sum += weight * Texel<T>(level, {is, it});
    sumWts += weight;
}
```

该查找表是预先计算的，并以常量数组的形式提供。与用于图像重建的 #raw("GaussianFilter") 类似，滤波函数经过了偏移，使其在作用范围的末端降为零，而不是出现突兀的阶跃。其形式为

#align(center)[$ upright(e)^(- alpha r^(2)) - upright(e)^(-alpha) . $]

#raw("pbrt") 中的表使用了 $alpha = 2$。由于该表使用到滤波器中心距离的平方 $r^(2)$ 作为索引，因此每个表项存储的是值 $upright(e)^(- alpha r)$，而不是 $upright(e)^(- alpha r^(2))$。

```
<<MIPMap EWA Lookup Table Definition>>=
static constexpr int MIPFilterLUTSize = 128;
static PBRT_CONST Float MIPFilterLUT[MIPFilterLUTSize] = {
    <<MIPMap EWA Lookup Table Values>>
};
```

== 10.5 材质接口与实现

在介绍了多种可用纹理之后，我们将转向材质，首先介绍材质接口，然后介绍几种材质实现。#raw("pbrt") 的所有材质都采用相似的形式：先计算纹理以获取参数值，再用这些值初始化各自的 BSDF 模型。因此，正文中这里只包含其中几种材质的实现。

#raw("Material") 接口由 #raw("Material") 类定义，该类可在文件 #raw("base/material.h") 中找到。#raw("pbrt") 包含 11 种材质的实现；由于数量足够多，我们把它们的全部类型名集中放在一个代码片段中，但没有收入正文。

```
<<Material Definition>>=
class Material : public TaggedPointer<<<Material Types>> > {
  public:
    <<Material Interface>>
};
```

#raw("Material") 的实现必须提供的最重要方法之一是 #raw("GetBxDF()")。它具有如下签名：

```
template <typename TextureEvaluator>
ConcreteBxDF GetBxDF(TextureEvaluator texEval, MaterialEvalContext ctx,
                     SampledWavelengths &lambda) const;
```

它的声明中有几点需要注意。首先，它以类型 #raw("TextureEvaluator") 为模板参数。顾名思义，材质使用这个类来计算其纹理。再过一两页我们会进一步讨论它，也会讨论 #raw("MaterialEvalContext")，后者的作用与 #raw("TextureEvalContext") 类似。

最重要的是，注意返回类型 #raw("ConcreteBxDF")。该类型对每个 #raw("Material") 而言是特定的，应替换为该材质实际使用的 #raw("BxDF") 类型。（例如，#raw("DiffuseMaterial") 返回一个 #raw("DiffuseBxDF")。）因此，不同材质的 #raw("GetBxDF()") 方法具有不同的函数签名。这对 C++ 中的接口方法来说并不寻常，常规的 C++ 虚函数通常也不允许这样做，不过我们很快就会看到 #raw("pbrt") 是如何处理这些不同类型的。

每个 #raw("Material") 还需通过一个局部类型定义，在其类定义中声明 #raw("BxDF") 类型，即其 #raw("GetBxDF()") 方法所返回的类型 #raw("BxDF")。例如，#raw("DiffuseMaterial") 在其定义体中有

```
using BxDF = DiffuseBxDF;
```

这样的声明。

以这种方式定义接口的价值在于，可以编写以材质类型为模板参数的通用 BSDF 求值代码。这样，无论材质使用何种类型的 #raw("BxDF")，此类代码都可以在栈上为 #raw("BxDF") 分配存储空间。#raw("pbrt") 的 wavefront 渲染器（将在第 15 章介绍）就利用了这一点。（关于其用法的更多细节和讨论见 15.3.9 节。）这种设计的一个缺点是，材质无法根据其参数值返回不同的 #raw("BxDF") 类型；它们只能使用自己声明的那个类型。

#raw("Material") 类提供了一个 #raw("GetBSDF()") 方法，用于处理各种材质 #raw("BxDF") 返回类型。它需要用到一些 C++ 的冷门技巧，但它将处理 #raw("GetBxDF()") 方法所返回类型多样性的复杂度集中到了一处。

#raw("Material::GetBSDF()") 的大体形式与 #raw("pbrt") 中大多数动态分发方法的实现相同。（由于它们大多是样板代码，我们在正文中几乎全部省略了。）这里我们定义了一个 lambda 函数 #raw("getBSDF")，并调用 #raw("Material") 从 #raw("TaggedPointer") 继承而来的 #raw("Dispatch()") 方法。回忆一下，#raw("Dispatch()") 会使用编码在 64 位指针中的类型信息来确定 #raw("Material") 指向的具体材质类型，然后将指针转换为该类型并传给 lambda。

```
<<Material Inline Method Definitions>>=
template <typename TextureEvaluator>
BSDF Material::GetBSDF(
        TextureEvaluator texEval, MaterialEvalContext ctx,
        SampledWavelengths &lambda, ScratchBuffer &scratchBuffer) const {
    <<Define getBSDF lambda function for Material::GetBSDF()>>
    return Dispatch(getBSDF);
}
```

#raw("getBSDF") 是一个 C++ #emph[泛型 lambda]（generic lambda）：当它被调用时，#raw("auto mtl") 参数将具有具体类型，即指向 \<\<Material Types\>\> 片段中所列举的某种材质的指针的引用类型。于是，给定 #raw("mtl")，我们就能找到其材质的具体类型，进而得到其 #raw("BxDF") 的类型。如果某个材质不返回 #raw("BxDF")，则应在其 #raw("BxDF") 类型定义中使用 #raw("void")。在这种情况下，将返回一个未设置的 #raw("BSDF")。（#raw("MixMaterial") 是 #raw("pbrt") 中唯一这样的 #raw("Material")。）

```
<<Define getBSDF lambda function for Material::GetBSDF()>>=
auto getBSDF = [&](auto mtl) -> BSDF {
    using ConcreteMtl = typename std::remove_reference_t<decltype(*mtl)>;
    using ConcreteBxDF = typename ConcreteMtl::BxDF;
    if constexpr (std::is_same_v<ConcreteBxDF, void>)
        return BSDF();
    else {
        <<Allocate memory for ConcreteBxDF and return BSDF for material>>
    }
};
```

传入的 #raw("ScratchBuffer") 用于分配足够的内存来存储该材质的 #raw("BxDF")；在这里使用它比使用 C++ 的 #raw("new") 和 #raw("delete") 运算符高效得多。随后，这块内存会用该材质 #raw("GetBxDF()") 方法返回的值进行初始化，然后将完整的 #raw("BSDF") 返回给调用者。

```
<<Allocate memory for ConcreteBxDF and return BSDF for material>>=
ConcreteBxDF *bxdf = scratchBuffer.Alloc<ConcreteBxDF>();
*bxdf = mtl->GetBxDF(texEval, ctx, lambda);
return BSDF(ctx.ns, ctx.dpdus, bxdf);
```

包含次表面散射的材质必须定义一个形式类似的 #raw("GetBSSRDF()") 方法。它们还必须在类定义中包含一个 #raw("using") 声明，以定义具体的 #raw("BSSRDF") 类型。（渲染 BSSRDF 的代码仅包含在线版中。）

```
template <typename TextureEvaluator>
ConcreteBSSRDF GetBSSRDF(TextureEvaluator texEval, MaterialEvalContext ctx,
                         SampledWavelengths &lambda) const;
```

#raw("Material") 类提供了一个对应的 #raw("GetBSSRDF()") 方法，它使用传入的 #raw("ScratchBuffer") 为材质特定的 #raw("BSSRDF") 分配存储空间。

```
<<Material Interface>>=
template <typename TextureEvaluator>
BSSRDF GetBSSRDF(TextureEvaluator texEval, MaterialEvalContext ctx,
                 SampledWavelengths &lambda, ScratchBuffer &buf) const;
```

#raw("GetBxDF()") 和 #raw("GetBSSRDF()") 所接受的 #raw("MaterialEvalContext") 的作用与其他 #raw("*EvalContext") 类似：它只封装材质求值所必需的值。这些值是纹理求值所用值的超集，因此它继承自 #raw("TextureEvalContext")。这样做还有一个额外的好处：#raw("MaterialEvalContext") 可以直接传给纹理求值方法。

```
<<MaterialEvalContext Definition>>=
struct MaterialEvalContext : public TextureEvalContext {
    <<MaterialEvalContext Public Methods>>
Vector3f wo;
    Normal3f ns;
    Vector3f dpdus;
};
```

和之前一样，除了用一个 #raw("SurfaceInteraction") 来初始化 #raw("MaterialEvalContext") 的构造函数之外，还有一个逐个接受各成员值的构造函数（此处未列出）。

```
<<MaterialEvalContext Public Methods>>=
MaterialEvalContext() = default;
MaterialEvalContext(const SurfaceInteraction &si)
    : TextureEvalContext(si), wo(si.wo), ns(si.shading.n),
      dpdus(si.shading.dpdu) {}
```

#raw("TextureEvaluator") 是一个能够对 #raw("pbrt") 的部分或全部纹理类型进行求值的类。它的一个方法接受一组纹理并报告自己是否有能力对它们求值，而其他方法则实际执行纹理求值。乍看之下似乎并不需要这样一个类：为什么不直接让 #raw("Material") 调用 #raw("Texture") 的 #raw("Evaluate()") 方法呢？这一额外的抽象层有助于提升 wavefront 积分器的性能；它使我们可以将材质分为使用轻量级纹理和使用重量级纹理的两类，并分别进行处理。这有利于 GPU 上的性能；进一步的讨论见 15.3.9 节。

目前我们只定义 #raw("UniversalTextureEvaluator")，它可以对所有纹理求值。在实践中，它引入的间接层会被编译器优化掉，因此不会带来运行时开销。#raw("pbrt") 的所有积分器都使用它，只有第 15 章定义的那个积分器除外。

```
<<UniversalTextureEvaluator Definition>>=
class UniversalTextureEvaluator {
  public:
    <<UniversalTextureEvaluator Public Methods>>
};
```

#raw("TextureEvaluator") 必须提供一个 #raw("CanEvaluate()") 方法，接受 #raw("FloatTexture") 列表和 #raw("SpectrumTexture") 列表。它们随后可以检查所提供纹理的类型，以确定自己是否能够对它们求值。对于通用纹理求值器而言，答案总是相同的。

```
<<UniversalTextureEvaluator Public Methods>>=
bool CanEvaluate(std::initializer_list<FloatTexture>,
                 std::initializer_list<SpectrumTexture>) const {
    return true;
}
```

#raw("TextureEvaluator") 还必须提供 #raw("operator()") 方法的实现，用于对给定纹理求值。因此，给定一个纹理求值器 #raw("texEval")，材质代码应使用表达式 #raw("texEval(tex, ctx)") 而不是 #raw("tex.Evaluate(ctx)")。对于通用求值器，该方法的实现同样非常简单。（针对光谱纹理的对应方法实质上相同，此处不再列出。）

```
<<UniversalTextureEvaluator Method Definitions>>=
Float UniversalTextureEvaluator::operator()(FloatTexture tex,
                                            TextureEvalContext ctx) {
    return tex.Evaluate(ctx);
}
```

回到 #raw("Material") 接口：所有材质都必须提供一个接受纹理求值器的 #raw("CanEvaluateTextures()") 方法。它们应返回以自己的所有纹理为参数调用该求值器 #raw("CanEvaluate()") 方法的结果。使用 #raw("Material") 的代码则负责确保 #raw("Material") 的 #raw("GetBxDF()") 或 #raw("GetBSSRDF()") 方法只会以能够对其纹理求值的纹理求值器来调用。

```
<<Material Interface>>+=
template <typename TextureEvaluator>
bool CanEvaluateTextures(TextureEvaluator texEval) const;
```

材质还可以修改其所绑定对象的着色法线，通常是为了呈现出比实际存在的更多的几何细节外观。#raw("Material") 接口提供了两种实现方式：法线贴图和凹凸贴图。

#raw("pbrt") 的法线贴图代码（将在 10.5.3 节介绍）接受一幅指定着色法线的图像。如果材质不包含法线贴图，该接口方法应返回一个 #raw("nullptr") 值。

```
<<Material Interface>>+=
const Image *GetNormalMap() const;
```

另外，着色法线也可以通过凹凸贴图来指定，它接受一个以 #raw("FloatTexture") 指定表面细节的位移函数。如果未指定这样的位移函数，则应返回一个 #raw("nullptr") 值。

```
<<Material Interface>>+=
FloatTexture GetDisplacement() const;
```

#raw("HasSubsurfaceScattering()") 方法实现应返回什么是一目了然的；该方法用于确定场景中哪些材质需要执行额外的处理来模拟相应效果。

```
<<Material Interface>>+=
bool HasSubsurfaceScattering() const;
```

=== 10.5.1 材质实现

预备知识介绍完毕，现在我们来展示几个材质实现。#raw("pbrt") 中的所有 #raw("Material") 都是 #raw("Texture") 与 #raw("BxDF") 之间相当基础的桥梁，因此这里我们将聚焦于它们的基本形式以及其中一个的一些独特细节。

==== 漫反射材质

#raw("DiffuseMaterial") 是最简单的材质实现，是理解材质各项要求的良好起点。

```
<<DiffuseMaterial Definition>>=
class DiffuseMaterial {
  public:
    <<DiffuseMaterial Type Definitions>>
    <<DiffuseMaterial Public Methods>>
  private:
    <<DiffuseMaterial Private Members>>
};
```

这些是 #raw("DiffuseMaterial") 的 #raw("BxDF") 和 #raw("BSSRDF") 类型定义。由于该材质不包含次表面散射，#raw("BSSRDF") 可以设为 #raw("void")。

```
<<DiffuseMaterial Type Definitions>>=
using BxDF = DiffuseBxDF;
using BSSRDF = void;
```

构造函数使用传入的值初始化以下成员变量，因此这里不再列出。

```
<<DiffuseMaterial Private Members>>=
Image *normalMap;
FloatTexture displacement;
SpectrumTexture reflectance;
```

#raw("CanEvaluateTextures()") 方法很容易实现；用于 BSDF 求值的各种纹理会被传递给给定的 #raw("TextureEvaluator")。注意，位移纹理不包含在内；如果存在，它会由凹凸映射代码单独处理。

```
<<DiffuseMaterial Public Methods>>=
template <typename TextureEvaluator>
bool CanEvaluateTextures(TextureEvaluator texEval) const {
    return texEval.CanEvaluate({}, {reflectance});
}
```

#raw("GetBxDF()") 也没有太多内容；它对反射率纹理进行求值，在将结果传递给 #raw("DiffuseBxDF") 构造函数之前，先把结果钳制到有效反射率范围内，然后返回一个 #raw("DiffuseBxDF")。

```
<<DiffuseMaterial Public Methods>>+=
template <typename TextureEvaluator>
DiffuseBxDF GetBxDF(TextureEvaluator texEval, MaterialEvalContext ctx,
                    SampledWavelengths &lambda) const {
    SampledSpectrum r = Clamp(texEval(reflectance, ctx, lambda), 0, 1);
    return DiffuseBxDF(r);
}
```

#raw("GetNormalMap()") 和 #raw("GetDisplacement()") 返回相应的成员变量，其余方法都很简单；细节请参见源代码。

==== 电介质材质

#raw("DielectricMaterial") 表示一个电介质界面。

```
<<DielectricMaterial Definition>>=
class DielectricMaterial {
  public:
    <<DielectricMaterial Type Definitions>>
    <<DielectricMaterial Public Methods>>
  private:
    <<DielectricMaterial Private Members>>
};
```

它返回一个 #raw("DielectricBxDF")，并且不包含次表面散射。

```
<<DielectricMaterial Type Definitions>>=
using BxDF = DielectricBxDF;
using BSSRDF = void;
```

#raw("DielectricMaterial") 比 #raw("DiffuseMaterial") 多几个参数。折射率用一个 #raw("SpectrumTexture") 来指定，以便它可以随波长变化。另外注意，这里存储了两个粗糙度值，从而可以指定各向异性的微表面分布。如果分布是各向同性的，这会导致存储以及稍后的纹理求值上有一点低效，因为两者总是会被一起求值。

```
<<DielectricMaterial Private Members>>=
Image *normalMap;
FloatTexture displacement;
FloatTexture uRoughness, vRoughness;
bool remapRoughness;
Spectrum eta;
```

#raw("GetBxDF()") 的形式与 #raw("DiffuseMaterial") 类似，对各种纹理进行求值，并用其结果来初始化返回的 #raw("DielectricBxDF")。

```
<<DielectricMaterial Public Methods>>=
template <typename TextureEvaluator>
DielectricBxDF GetBxDF(TextureEvaluator texEval, MaterialEvalContext ctx,
                       SampledWavelengths &lambda) const {
    <<Compute index of refraction for dielectric material>>
    <<Create microfacet distribution for dielectric material>>
    <<Return BSDF for dielectric material>>
}
```

如果折射率对所有波长都相同，那么当光线发生折射时，所有波长都会沿同一路径传播。否则，它们会朝不同方向传播——这就是色散。在这种情况下，#raw("pbrt") 只根据 #raw("SampledWavelengths") 中的第一个波长沿单条光线路径传播，而不是追踪多条光线来跟踪每个波长，因此需要调用一次 #raw("SampledWavelengths::TerminateSecondary()")。（更多信息参见 4.5.4 节。）

因此，除非已知折射率是常数——通过检查 #raw("eta") 的 #raw("Spectrum") 类型是否为 #raw("ConstantSpectrum") 来判断——#raw("DielectricMaterial") 都会调用 #raw("TerminateSecondary()")。这种检查无法检测出所有采样光谱值都相同的情况，但在实践中能捕获其中的大多数，而且不必要地终止次要波长只会影响性能而不会影响正确性。这里实现的一个更大的缺陷是：当光在表面被反射而未被折射时，不存在色散。在这种情况下，所有波长本仍可以被跟踪。然而，在程序执行的这一时刻，还无法知道光线在表面处将如何被采样。

```
<<Compute index of refraction for dielectric material>>=
Float sampledEta = eta(lambda[0]);
if (!eta.template Is<ConstantSpectrum>())
    lambda.TerminateSecondary();
```

用 $[0 , 1]$ 中的标量参数来指定微表面分布的粗糙度会很方便，其中接近零的值对应于近乎完美的镜面反射，而不是直接指定 $alpha$ 值。#raw("RoughnessToAlpha()") 方法执行一种映射，为表面外观提供了相当直观的控制。

```
<<TrowbridgeReitzDistribution Public Methods>>+=
static Float RoughnessToAlpha(Float roughness) {
    return std::sqrt(roughness);
}
```

然后，#raw("GetBxDF()") 方法对粗糙度纹理进行求值，并在需要时对返回的值进行重映射。

```
<<Create microfacet distribution for dielectric material>>=
Float urough = texEval(uRoughness, ctx), vrough = texEval(vRoughness, ctx);
if (remapRoughness) {
    urough = TrowbridgeReitzDistribution::RoughnessToAlpha(urough);
    vrough = TrowbridgeReitzDistribution::RoughnessToAlpha(vrough);
}
TrowbridgeReitzDistribution distrib(urough, vrough);
```

给定折射率和微表面分布，很容易把这些部分组合起来返回最终的 #raw("BxDF")。

```
<<Return BSDF for dielectric material>>=
return DielectricBxDF(sampledEta, distrib);
```

==== 混合材质

我们将在正文中描述的最后一个材质实现是 #raw("MixMaterial")，它存储另外两种材质，并使用一个 #raw("Float") 值的纹理在它们之间进行混合。

```
<<MixMaterial Definition>>=
class MixMaterial {
public:
  <<MixMaterial Type Definitions>>
  <<MixMaterial Public Methods>>
private:
  <<MixMaterial Private Members>>
};
```

```
<<MixMaterial Private Members>>=
FloatTexture amount;
Material materials[2];
```

#raw("MixMaterial") 并不能完全契合 #raw("pbrt") 的 #raw("Material") 抽象。例如，它无法定义它将返回的单一 #raw("BxDF") 类型，因为它的两个组成材质可能具有不同的 #raw("BxDF")，而且就此而言，它们本身也可能是 #raw("MixMaterial")。因此，#raw("MixMaterial") 需要使用材质的代码进行特殊处理。（例如，10.5.2 节描述的 #raw("SurfaceInteraction::GetBSDF()") 方法中就有针对 #raw("MixMaterial") 的特殊情况。）

这并不理想：从软件设计的一般原则来看，更好的做法是设计出无需在调用代码中进行特殊处理就能提供这一功能的抽象。然而，我们无法找到一种干净的方式，同时还能静态地推断材质将返回的 #raw("BxDF") 的类型；#raw("Material") 接口的这一方面带来了足够的性能收益，因此我们不想改变它。

因此，当遇到一个 #raw("MixMaterial") 时，会随机选择它的一个组成材质，其概率由浮点型 #raw("amount") 纹理给出。这样，两种材质的 50/50 混合并不是用它们各自 BSDF 等的加权平均来表示，而是通过每种材质各有一半的时间被求值来表示。这实际上是 7.1.1 节所描述的随机 alpha 测试在材质上的类比。#raw("ChooseMaterial()") 方法实现了这一逻辑。

```
<<MixMaterial Public Methods>>=
template <typename TextureEvaluator>
Material ChooseMaterial(TextureEvaluator texEval,
                        MaterialEvalContext ctx) const {
    Float amt = texEval(amount, ctx);
    if (amt <= 0) return materials[0];
    if (amt >= 1) return materials[1];
    Float u = HashFloat(ctx.p, ctx.wo, materials[0], materials[1]);
    return (amt < u) ? materials[0] : materials[1];
}
```

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__dragon-mix-1spp.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 每像素 1 个采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__dragon-mix-128spp.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 每像素 128 个采样])),
)
  ],
  caption: [图 10.20：#raw("MixMaterial") 下采样率的影响。在这个场景中，#raw("MixMaterial") 被用来在龙的蓝色和红色漫反射材质之间进行混合，两者权重相等。（a）在每像素一个采样时，相应像素中存在可见噪声，因为每个像素只包含两种组成材质中的一种。（b）在有足够多的采样时（此处为 128），材质的随机选择不会造成视觉上的损害。在实践中，为减少模拟光传输的其他形式误差所需的像素采样率几乎总是足以解决随机材质采样的问题。],
  numbering: none,
  gap: 8pt,
)

在低采样率下，材质的随机选择可能会给图像引入噪声；参见图 10.20。不过，几十个采样通常就足以消除任何视觉误差。此外，这种方法确实带来了好处：对所得 #raw("BSDF") 的采样和求值，比对组成材质的 #raw("BSDF") 进行加权和更高效。

#raw("MixMaterial") 提供了一个访问器，可以遍历场景中的所有材质，包括嵌套在 #raw("MixMaterial") 内部的材质，从而可以执行诸如确定场景中存在哪些类型的材质、不存在哪些类型的材质等操作。

```
<<MixMaterial Public Methods>>+=
Material GetMaterial(int i) const { return materials[i]; }
```

如果 #raw("GetBxDF()") 方法被调用，则会发出致命错误。对 #raw("GetBSSRDF()") 的调用也以类似方式处理，相关代码未在此列出。

```
<<MixMaterial Public Methods>>+=
template <typename TextureEvaluator>
void GetBxDF(TextureEvaluator texEval, MaterialEvalContext ctx,
             SampledWavelengths &lambda) const {
    LOG_FATAL("MixMaterial::GetBxDF() shouldn't be called");
}
```

=== 10.5.2 求表面处的 BSDF

由于 #raw("pbrt") 的 #raw("Integrator") 使用 #raw("SurfaceInteraction") 类来收集与每个交点相关的必要信息，我们将为该类添加一个 #raw("GetBSDF()") 方法，用于处理在其交点处计算 BSDF 的所有相关细节。

```
<<SurfaceInteraction Method Definitions>>+=
BSDF SurfaceInteraction::GetBSDF(
        const RayDifferential &ray, SampledWavelengths &lambda,
        Camera camera, ScratchBuffer &scratchBuffer, Sampler sampler) {
    <<Estimate
left-parenthesis u comma v right-parenthesis














 and position differentials at intersection point>>
    <<Resolve MixMaterial if necessary>>
    <<Return unset BSDF if surface has a null material>>
    <<Evaluate normal or bump map, if present>>
    <<Return BSDF for surface interaction>>
}
```

该方法首先调用 #raw("SurfaceInteraction") 的 #raw("ComputeDifferentials()") 方法，计算交点周围表面区域在像平面上投影大小的信息，用于纹理抗锯齿。

```
<<Estimate left-parenthesis u comma v right-parenthesis and position differentials at intersection point>>=
ComputeDifferentials(ray, camera, sampler.SamplesPerPixel());
```

如 10.5.1 节所述，如果交点处存在一个 #raw("MixMaterial")，则需要将其解析为常规材质。这里的 #raw("while") 循环确保嵌套的 #raw("MixMaterial") 能被正确处理。

```
<<Resolve MixMaterial if necessary>>=
while (material.Is<MixMaterial>()) {
    MixMaterial *mix = material.Cast<MixMaterial>();
    material = mix->ChooseMaterial(UniversalTextureEvaluator(), *this);
}
```

如果最终材质是 #raw("nullptr")，它表示两种参与介质之间的非散射界面。在这种情况下，返回一个默认未初始化的 #raw("BSDF")。

```
<<Return unset BSDF if surface has a null material>>=
if (!material)
    return {};
```

否则，在创建 #raw("BSDF") 之前先执行法线映射或凹凸映射。

```
<<Evaluate normal or bump map, if present>>=
FloatTexture displacement = material.GetDisplacement();
const Image *normalMap = material.GetNormalMap();
if (displacement || normalMap) {
    <<Get shading
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 using normal or bump map>>
Normal3f ns(Normalize(Cross(dpdu, dpdv)));
    SetShadingGeometry(ns, dpdu, dpdv, shading.dndu, shading.dndv, false);
}
```

根据所使用的技术，调用相应的法线映射或凹凸映射工具函数。

```
<<Get shading partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v using normal or bump map>>=
Vector3f dpdu, dpdv;
if (normalMap)
    NormalMap(*normalMap, *this, &dpdu, &dpdv);
else
    BumpMap(UniversalTextureEvaluator(), displacement, *this, &dpdu, &dpdv);
```

现在，用于纹理过滤和着色几何的微分都已确定，可以调用 #raw("Material::GetBSDF()") 方法了。注意，这里以及该方法前面都使用了通用纹理求值器，因为系统的这一部分无须区分不同纹理的复杂程度。

```
<<Return BSDF for surface interaction>>=
BSDF bsdf = material.GetBSDF(UniversalTextureEvaluator(), *this, lambda,
                             scratchBuffer);
if (bsdf && GetOptions().forceDiffuse) {
    <<Override bsdf with diffuse equivalent>>
}
return bsdf;
```

#raw("pbrt") 提供了一个选项，可以用等效的漫反射 BSDF 覆盖场景中的所有材质；这在调试某些问题时很有用。在这种情况下，使用半球方向反射率来初始化 #raw("DiffuseBxDF")。

```
<<Override bsdf with diffuse equivalent>>=
SampledSpectrum r = bsdf.rho(wo, {sampler.Get1D()}, {sampler.Get2D()});
bsdf = BSDF(shading.n, shading.dpdu,
            scratchBuffer.Alloc<DiffuseBxDF>(r));
```

此处未列出的 #raw("SurfaceInteraction::GetBSSRDF()") 方法在调用 #raw("Material::GetBSSRDF()") 之前也遵循类似的流程。

=== 10.5.3 法线贴图

法线贴图是一种将图像中以表格形式存储的表面法线映射到表面，并用它们指定着色法线的技术，从而呈现出精细几何细节的外观。

使用法线贴图时，必须为所存储的法线选择一个坐标系。虽然可以选择任意坐标系，但最实用的坐标系之一是表面上各点处的局部着色坐标系，其中 $z$ 轴与表面法线对齐，切向量则与 $x$ 和 $y$ 对齐。（这与第 9.1.1 节介绍的反射坐标系相同。）采用这种坐标系的方法称为#emph[切线空间法线贴图]。使用切线空间法线贴图时，同一张法线贴图可以应用于多种形状；而如果选择物体空间之类的坐标系，法线贴图的编码就会与特定的几何物体紧密耦合。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f21.svg", width: 424.1pt)
  ],
  caption: [图 10.21：(a) 一张为枕头模型模拟褶皱的法线贴图。(b) 不使用法线贴图时的枕头几何体。(c) 将法线贴图应用于枕头后，它能令人信服地近似表现出实际并不存在的更精细几何细节。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

法线贴图传统上编码为 RGB 图像，其中红、绿、蓝三个通道分别存储表面法线的 $x$、$y$ 和 $z$ 分量。使用切线空间法线贴图时，法线贴图图像通常以蓝色为主，这是因为除非法线受到显著扰动，否则表面法线的 $z$ 分量幅值最大。（参见图 10.21。）

这种 RGB 编码带来了一个不幸的问题，其根源是本版 #raw("pbrt") 采用了光谱渲染：虽然 #raw("pbrt") 的 #raw("SpectrumTexture") 过去返回 RGB 颜色，但现在返回的是点采样的光谱值。如果将 RGB 图像贴图用作光谱纹理，就无法精确重建原始的 RGB 颜色；为了得到 RGB，必须计算蒙特卡洛估计量，而其中不可避免地会存在误差。在表面法线的方向中引入噪声是不可接受的，因为这会导致渲染图像出现系统性偏差。以一个凹凸不平的光亮物体为例：表面法线中的误差会使散射光线与一些物体相交，而使用正确法线时这些光线绝不会与之相交，这可能造成任意大的误差。

我们可以通过以下方式避免这个问题：扩展 #raw("SpectrumTexture") 接口，加入一个返回 RGB 颜色的方法；引入单独的 #raw("RGBTexture") 接口及相应的纹理实现；或者引入一个直接返回法线的 #raw("NormalTexture")。这些方案都能很好地支持法线贴图，但都需要大量额外代码。

由于只有法线贴图需要直接查询 RGB 值的能力，因此 #raw("NormalMap()") 函数采用 #raw("Image") 来指定法线贴图。它假定图像的前三个通道分别表示红、绿和蓝。采用这种方式后，我们便失去了缩放和混合纹理的能力，也无法再应用各种映射函数来计算纹理坐标。遗憾的是，这些功能在法线贴图中的使用频率确实低于在其他类型纹理中的使用频率，因此我们不愿仅仅为了法线贴图而使 #raw("Texture") 接口变得更加复杂。

```
<<Normal Mapping Function Definitions>>=
void NormalMap(const Image &normalMap, const NormalBumpEvalContext &ctx,
               Vector3f *dpdu, Vector3f *dpdv) {
    <<Get normalized normal vector from normal map>>
    <<Transform tangent-space normal to rendering space>>
    <<Find
partial-differential normal p slash partial-differential u













 and
partial-differential normal p slash partial-differential v













 that give shading normal>>
}
```

#raw("NormalMap()") 和 #raw("BumpMap()") 都接受一个 #raw("NormalBumpEvalContext")，用于指定计算着色几何的那一点处的局部几何信息。

```
<<NormalBumpEvalContext Definition>>=
struct NormalBumpEvalContext {
    <<NormalBumpEvalContext Public Methods>>
    <<NormalBumpEvalContext Public Members>>
};
```

和通常情况一样，它有一个此处未列出的构造函数，该构造函数根据 #raw("SurfaceInteraction") 执行初始化。

```
<<NormalBumpEvalContext Public Members>>=
Point3f p;
Point2f uv;
Normal3f n;
struct {
    Normal3f n;
    Vector3f dpdu, dpdv;
    Normal3f dndu, dndv;
} shading;
Float dudx = 0, dudy = 0, dvdx = 0, dvdy = 0;
Vector3f dpdx, dpdy;
```

它还提供了一个转换为 #raw("TextureEvalContext") 的转换运算符，而该转换只需要使用 #raw("NormalBumpEvalContext") 中所存储值的一个子集。

```
<<NormalBumpEvalContext Public Methods>>=
operator TextureEvalContext() const {
    return TextureEvalContext(p, dpdx, dpdy, n, uv, dudx, dudy,
                              dvdx, dvdy);
}
```

法线贴图计算的第一步是从图像贴图中读取切线空间法线向量。这里将图像环绕模式硬编码，因为几乎总是需要使用 #raw("Repeat") 模式；不过，通过参数来设置环绕模式也很容易。还要注意，$v$ 坐标被反转了，这同样遵循第 10.4.2 节讨论的图像纹理坐标约定。

法线贴图传统上编码为定点图像格式，其像素值范围为 0 到 1。这种编码方式既能使用紧凑的 8 位像素表示，也能使用 GPU 支持的压缩图像格式。因此，必须将从图像中读取的值重新映射到 $[-1 , 1]$ 范围，才能重建对应的法线向量。还必须对法线向量重新归一化，因为图像像素格式的量化以及双线性插值都可能使其长度不再为单位长度。

```
<<Get normalized normal vector from normal map>>=
WrapMode2D wrap(WrapMode::Repeat);
Point2f uv(ctx.uv[0], 1 - ctx.uv[1]);
Vector3f ns(2 * normalMap.BilerpChannel(uv, 0, wrap) - 1,
            2 * normalMap.BilerpChannel(uv, 1, wrap) - 1,
            2 * normalMap.BilerpChannel(uv, 2, wrap) - 1);
ns = Normalize(ns);
```

为了将法线变换到渲染空间，可以使用 #raw("Frame") 指定一个坐标系，使原始着色法线与 $+ z$ 轴对齐。将切线空间法线变换到该坐标系中，即可得到渲染空间法线。

```
<<Transform tangent-space normal to rendering space>>=
Frame frame = Frame::FromZ(ctx.shading.n);
ns = frame.FromLocal(ns);
```

该函数返回的是考虑了着色法线的表面偏导数，而不是着色法线本身。合适的偏导数可以分两步求得。首先，以原始的 $∂ upright(p) / ∂ u$ 和新的着色法线 $bold(n)_(bold(s))$ 调用 #raw("GramSchmidt()")，得到与 $∂ upright(p) / ∂ u$ 最接近且垂直于 $bold(n)_(bold(s))$ 的向量。随后，通过计算 $bold(n)_(bold(s))$ 与新的 $∂ upright(p) / ∂ v$ 的叉积得到 $∂ upright(p) / ∂ v$，从而构成一个正交坐标系。这两个向量随后分别被缩放，使其长度与原始的 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 向量相同。

```
<<Find partial-differential normal p slash partial-differential u and partial-differential normal p slash partial-differential v that give shading normal>>=
Float ulen = Length(ctx.shading.dpdu), vlen = Length(ctx.shading.dpdv);
*dpdu = Normalize(GramSchmidt(ctx.shading.dpdu, ns)) * ulen;
*dpdv = Normalize(Cross(ns, *dpdu)) * vlen;
```

=== 10.5.4 凹凸贴图

定义着色法线的另一种方式是使用一个 #raw("FloatTexture")，它定义表面上每个点处的位移：每个点 $upright(p)$ 都有关联的位移点 $upright(p)'$，其定义为 $upright(p)' = upright(p) + d (upright(p)) bold(n) (upright(p))$，其中 $d (upright(p))$ 是位移纹理在 $upright(p)$ 处返回的偏移量，$bold(n) (upright(p))$ 是 $upright(p)$ 处的表面法线（图 10.22）。我们可以利用该纹理计算着色法线，使表面看起来仿佛真的被位移函数偏移过，而无须修改其几何体。这个过程称为#emph[凹凸贴图]。对于相对较小的位移函数，凹凸贴图的视觉效果可以非常令人信服。

#figure(
  [
#image("/figures/Textures_and_Materials__pha10f22.svg", width: 94.3pt)
  ],
  caption: [图 10.22：与材质关联的位移函数会基于原表面定义一个新表面：原表面上每个点都沿该点处的法线偏移相应的位移量。#raw("pbrt") 不会在 #raw("BumpMap()") 函数中计算这个位移表面的几何表示，而是利用它来计算凹凸贴图所需的着色法线。],
  numbering: none,
  gap: 8pt,
)

图 10.23 展示了凹凸贴图的一个示例，其中显示了 #emph[San Miguel] 场景的一部分在使用和不使用凹凸贴图时的渲染结果。可以看到，凹凸贴图让墙壁和地板呈现出大量细节的外观，而这些细节在几何模型中实际上并不存在。图 10.24 展示了用于定义图 10.23 中凹凸函数的一幅图像贴图。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__sanmiguel-no-bump.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 不使用凹凸贴图])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Textures_and_Materials__sanmiguel-bump.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 使用凹凸贴图])),
)
  ],
  caption: [图 10.23：#emph[San Miguel] 场景的细节：(a) 不使用凹凸贴图渲染，(b) 使用凹凸贴图渲染。凹凸贴图显著提升了模型表观的几何复杂度，而无需像用几何方式表示同等规模的小尺度细节那样付出额外的渲染时间和内存开销。#emph[（场景由 Guillermo M. Leal Llaguno 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#image("/figures/Textures_and_Materials__sanmiguel-bumpmap.jpg", width: 455.0pt)
  ],
  caption: [图 10.24：图 10.23 中 #emph[San Miguel] 渲染结果里用作瓷砖凹凸贴图的图像。],
  numbering: none,
  gap: 8pt,
)

#raw("BumpMap()") 函数负责在给定特定位移纹理的情况下，计算被着色点处凹凸贴图的效果。其实现基于求位移后表面的偏导数 $∂ upright(p) / ∂ u$ 和 $∂ upright(p) / ∂ v$ 的近似值，并用它们代替表面实际的偏导数来计算着色法线。假设原始表面由参数函数 $p (u , v)$ 定义，凹凸偏移函数为标量函数 $d (u , v)$，那么位移后的表面可表示为

#align(center)[$ p' (u , v) = p (u , v) + d (u , v) bold(n) (u , v) , $]

其中 $bold(n) (u , v)$ 是 $(u , v)$ 处的表面法线。

```
<<Bump Mapping Function Definitions>>=
template <typename TextureEvaluator>
void BumpMap(TextureEvaluator texEval, FloatTexture displacement,
        const NormalBumpEvalContext &ctx, Vector3f *dpdu, Vector3f *dpdv) {
    <<Compute offset positions and evaluate displacement texture>>
    <<Compute bump-mapped differential geometry>>
}
```

$p'$ 的偏导数可以用链式法则求得。例如，沿 $u$ 方向的偏导数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(∂ p', ∂ u) = frac(∂ p (u , v), ∂ u) + frac(∂ d (u , v), ∂ u) bold(n) (u , v) + d (u , v) frac(∂ bold(n) (u , v), ∂ u) . $, text(size: 8.5pt)[( 10.12 )])

我们已经计算过 $∂ p (u , v) / ∂ u$ 的值，即 $∂ upright(p) / ∂ u$，它保存在 #raw("TextureEvalContext") 结构中，该结构还存储了表面法线 $bold(n) (u , v)$ 和偏导数 $∂ bold(n) (u , v) / ∂ u = ∂ bold(n) / ∂ u$。位移函数 $d (u , v)$ 可以直接求值，于是 $∂ d (u , v) / ∂ u$ 就是唯一剩下的项。

求 $∂ d (u , v) / ∂ u$ 和 $∂ d (u , v) / ∂ v$ 的值有两种可能的方法。一种选择是为 #raw("FloatTexture") 接口增加一个方法来计算底层纹理函数的偏导数。例如，对于利用表面的 $(u , v)$ 参数化直接映射到表面上的图像贴图纹理，可以通过在 $u$ 和 $v$ 方向上相减相邻纹素来计算这些偏导数。然而，这种方法难以推广到本章前面定义的某些复杂程序化纹理。因此，#raw("pbrt") 直接使用前向差分来计算这些值，而不修改 #raw("FloatTexture") 接口。

回顾偏导数的定义：

#align(center)[$ frac(∂ d (u , v), ∂ u) = lim_(upright(Delta)_(u) → 0) frac(d (u + upright(Delta)_(u) , v) - d (u , v), upright(Delta)_(u)) . $]

前向差分使用一个有限的 $upright(Delta)_(u)$ 值并在两个位置求 $d (u , v)$ 的值来近似。因此，$∂ p' / ∂ u$ 的最终表达式如下（为简单起见，我们对某些项省略了对 $(u , v)$ 的显式依赖）：

#align(center)[$ frac(∂ p', ∂ u) ≈ frac(∂ upright(p), ∂ u) + frac(d (u + upright(Delta)_(u) , v) - d (u , v), upright(Delta)_(u)) bold(n) + d (u , v) frac(∂ bold(n), ∂ u) . $]

有趣的是，大多数凹凸贴图实现都忽略了最后一项，其假设是 $d (u , v)$ 预期相对较小。（由于凹凸贴图主要用于近似小的扰动，这是一个合理的假设。）许多渲染器不计算 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$ 的值，这一事实可能也与这种简化有关。忽略最后一项的一个含义是，位移函数的大小不再影响凹凸贴图的偏导数；全局地给它加上一个常数值不会影响最终结果，因为只有凹凸函数的差值才会产生影响。#raw("pbrt") 计算了全部三项，因为它可以方便地得到 $∂ bold(n) / ∂ u$ 和 $∂ bold(n) / ∂ v$，尽管在实践中这最后一项很少带来视觉上可察觉的差异。

```
<<Compute offset positions and evaluate displacement texture>>=
TextureEvalContext shiftedCtx = ctx;
<<Shift shiftedCtx du in the
u






 direction>>
Float uDisplace = texEval(displacement, shiftedCtx);
<<Shift shiftedCtx dv in the
v






 direction>>
Float vDisplace = texEval(displacement, shiftedCtx);
Float displace = texEval(displacement, ctx);
```

剩下的一个问题是如何为有限差分计算选择偏移量 $upright(Delta)_(u)$ 和 $upright(Delta)_(v)$。它们应当足够小，以捕捉 $d (u , v)$ 中的细微变化，但又要足够大，使得可用的浮点精度足以给出良好的结果。这里，我们选择的 $upright(Delta)_(u)$ 和 $upright(Delta)_(v)$ 值使偏移量约为图像空间像素采样间距的一半，并用它们更新 #raw("TextureEvalContext") 中相应的成员变量，以反映向偏移位置的移动。

```
<<Shift shiftedCtx du in the u direction>>=
Float du = .5f * (std::abs(ctx.dudx) + std::abs(ctx.dudy));
if (du == 0) du = .0005f;
shiftedCtx.p = ctx.p + du * ctx.shading.dpdu;
shiftedCtx.uv = ctx.uv + Vector2f(du, 0.f);
```

\<\<Shift #raw("shiftedCtx") #raw("dv") in the $v$ direction\>\> 片段与移动 #raw("du") 的片段几乎相同，因此此处不再列出。

给定新位置以及位移纹理在这些位置上的值，就可以直接用式 (10.12) 计算偏导数：

```
<<Compute bump-mapped differential geometry>>=
*dpdu = ctx.shading.dpdu +
        (uDisplace - displace) / du * Vector3f(ctx.shading.n) +
        displace * Vector3f(ctx.shading.dndu);
*dpdv = ctx.shading.dpdv +
        (vDisplace - displace) / dv * Vector3f(ctx.shading.n) +
        displace * Vector3f(ctx.shading.dndv);
```

== 延伸阅读

==== 光线足迹

Amanatides（1984）的锥体追踪方法是最早为光线追踪自动估计滤波足迹的技术之一。Heckbert 和 Hanrahan（1984）的光束追踪算法是另一项将光线追踪扩展为使每条图像采样关联一个区域而非仅一条无穷小光线的早期工作。Shinya 等人（1987）的铅笔追踪方法是解决该问题的另一种途径。其他与将区域或足迹关联到光线这一主题相关的工作还包括 Mitchell 和 Hanrahan 关于渲染焦散的论文（1992）以及 Turkowski 的技术报告（1993）。

Collins（1994）通过保留从给定相机光线追踪出的所有光线构成的树，并检查同一层级和位置上的对应光线来估计光线足迹。#raw("pbrt") 中使用的光线微分基于 Igehy（1999）的表述，Suykens 和 Willems（2001）将其扩展到除完美镜面反射之外还能处理光泽反射。Belcour 等人（2017）将傅里叶分析应用于光传输方程，以便在散射发生后准确而高效地追踪光线足迹。

存储光线微分需要十二个浮点值，Belcour 等人的方法也有类似的存储需求。对于一次只处理一条或少数几条光线的 CPU 光线追踪器来说这不成问题，但在 GPU 上会累积成相当可观的存储量（进而带来带宽消耗）。为解决这一问题，Akenine-Möller 等人（2019）开发了多种更节省空间的替代方案，并展示了它们在抗锯齿方面的有效性，后续工作进一步改进了这些结果（Akenine-Möller 等人 2021；Boksansky 等人 2021）。我们在 #raw("CameraBase::Approximate_dp_dxy()") 中实现的方法由 Li（2018）描述。

Worley 在 #emph[Texturing and Modeling]（Ebert 等人 2003）一书中关于为滤波区域计算微分的章节提出了一种与我们类似的方法。关于将光线微分扩展到包含波长的工作，参见 Elek 等人（2014），这可以改善光谱渲染的结果。

==== 图像纹理贴图

Blinn 和 Newell（1976）首次将基于图像的二维纹理映射引入计算机图形学。自从 Crow（1977）指出走样是图形图像中许多误差的根源以来，人们为寻找高效且有效的图像映射抗锯齿方法开展了大量研究。Dungan、Stenger 和 Sutty（1978）最早提出构建预滤波纹理图像金字塔；查找纹理值时，他们使用适当层级中最近的纹理样本，并在屏幕空间中进行超采样来对结果抗锯齿。Feibush、Levoy 和 Cook（1980）研究的是空间变化的滤波函数，而非简单的盒式滤波器。（Blinn 和 Newell 当时已经了解 Crow 的研究结果，并对纹理使用了盒式滤波器。）

Williams（1983）使用 MIP 映射图像金字塔进行纹理滤波，并采用三线性插值。不久之后，Crow（1984）提出了求和面积表，使高效地滤过纹理空间中与坐标轴对齐的矩形区域成为可能。求和面积表对各向异性的处理优于 Williams 的方法，不过主要适用于与坐标轴对齐的滤波区域。Heckbert（1986）对早期纹理映射算法做了很好的综述。

Greene 和 Heckbert（1986）最初开发了椭圆加权平均技术，而 Heckbert 的硕士论文（1989b）为该方法奠定了坚实的理论基础。Fournier 和 Fiume（1988）开发了一种质量更高的纹理滤波方法，其重点是将每次查找所需的计算量限制在一定范围内。尽管如此，总体而言，他们的方法似乎仍不如 EWA 高效。Lansdale 的硕士论文（1991）详细介绍了 EWA 以及 Fournier 和 Fiume 的方法，其中包括实现细节。

许多研究者尝试使用一系列三线性 MIP 映射样本来推广 Williams 的原始方法，以期在不付出通用 EWA 算法代价的情况下提高质量。通过从 MIP 映射中采集多个样本，可以在保持计算效率的同时很好地处理各向异性。相关实例包括 Barkans（1997）对 Talisman 架构中纹理滤波的描述、McCormack 等人（1999）的 Feline 方法，以及 Cant 和 Shrubsole（2000）的技术。Manson 和 Schaefer（2013，2014）展示了如何用固定数量的双线性插值样本值准确近似多种滤波函数。Schuster 等人（2020）给出了一种算法，可在给定性能目标下，将任意滤波器转换为由多次遍历组成的双线性查找集合。这类方法在 GPU 上尤其有用，因为那里有硬件加速的双线性插值。

对于包含大量图像纹理、无法承受将它们同时全部读入内存的场景，一种有效的方法是为图像映射分配固定大小的内存（一个#emph[纹理缓存]），按需将纹理加载到这块内存中，并在内存占满时丢弃近期未被访问的图像映射（Peachey 1990）。为了让较小的纹理缓存也能获得良好性能，图像映射应以#emph[分块]格式存储，从而能够彼此独立地加载纹理中较小的方形区域。图形硬件也采用这类分块技术来提高其纹理内存缓存的性能（Hakura 和 Gupta 1997；Igehy 等人 1998，1999）。在并行执行环境下实现高性能纹理缓存可能颇具挑战，因为缓存内容可能会频繁更新；缓存实现应尽量减少互斥，使线程不会因其他线程正在更新缓存而停滞。关于这一问题的一种有效方法，参见 Pharr（2017）：他采用了#emph[读-复制-更新]技术（McKenney 和 Slingwine 1998）来实现这一目标。

Smith（2002）的网站及其关于音频重采样的文档，对一维信号重采样做了很好的概述。Heckbert（1989a）的 #raw("zoom") 源代码是图像重采样领域的经典参考。他的实现无需辅助存储便谨慎地避免了反馈。

人们已经开发出多种#emph[纹理合成]算法，它们以一幅示例纹理图像为输入，随后合成出更大的纹理图像；这些图像看起来与原始纹理相似，但并不完全相同。Wei 等人（2009）以及 Barnes 和 Zhang（2017）的综述文章总结了该领域的研究工作。卷积神经网络已被应用于这项任务（Gatys 等人 2015；Sendik 和 Cohen-Or 2017），并取得了令人瞩目的成果；Frühstück 等人（2019）则展示了生成对抗网络在解决这一问题上的有效性。

==== 实体纹理与噪声函数

三维实体纹理最初由 Gardner（1984，1985）、Perlin（1985a）和 Peachey（1985）开发。Norton、Rockwood 和 Skolmoski（1982）开发了广泛用于对基于实体纹理的纹理进行抗锯齿的#emph[钳制]方法。程序化纹理的基本思想由 Cook（1984）、Perlin（1985a）和 Peachey（1985）提出，即通过计算生成纹理，而不是从图像中查找数值。

#emph[噪声函数]会随机变化，同时其频率内容又受到限制，一直是许多程序化纹理技术的关键组成部分。Perlin（1985a）提出了第一个此类噪声函数，后来又对其进行修订，以修正若干细微缺陷（Perlin 2002）。（进一步的改进另见 Kensler 等人（2008）。）此后人们又开发了许多噪声函数；截至当年的相关研究综述见 Lagae 等人（2010）。Tricard 等人（2019）最近提出了一种可进行各向异性滤波的噪声函数（“相量噪声”），并允许控制噪声函数的方向、频率和对比度。他们的论文还引用了该主题的其他近期研究。

近年来，#emph[Shadertoy] 网站 shadertoy.com 已成为程序化建模与纹理创意应用的聚集地，其全部内容都可在网页浏览器中交互运行。#emph[Shadertoy] 由 Quilez 和 Jeremias（2021）开发。

==== 着色语言

最早支持用户自定义过程式着色器这一思想的语言和系统由 Cook（1984）和 Perlin（1985a）开发。（本章中的纹理组合模型与 Cook 的 shade trees 类似。）由 Hanrahan 和 Lawson（1990）在一篇论文中描述的 #emph[RenderMan] 着色语言至今仍是图形学中的经典着色语言，不过更现代的着色语言可见于开源且在制作级渲染中日益广泛使用的 #emph[Open Shading Language]（OSL）（Gritz 等，2010）。它遵循 #raw("pbrt") 的模型，即着色器返回材质的表示而非最终的颜色值。另见 Karrenberg 等（2010），他们提出了 #emph[AnySL] 着色语言，该语言专为高性能以及跨多种渲染系统（包括 #raw("pbrt")）的可移植性而设计。

关于编写过程式着色器的技术，可参见 Ebert 等（2003）以及 Apodaca 和 Gritz（2000）；这两本书都对过程式着色器中与抗锯齿相关的问题进行了出色的讨论。

==== 法线贴图、凹凸贴图与着色法线

Blinn（1978）发明了凹凸贴图技术。Kajiya（1985）将凹凸贴图对法线的扰动思想推广为#emph[框架贴图]（frame mapping），它还会扰动表面的主切向量，可用于控制各向异性反射模型的外观。法线贴图由 Cohen 等（1998）提出。

Mikkelsen 的学位论文（2008）仔细研究了凹凸贴图和法线贴图所基于的诸多假设，提出了推广方案，并解决了其在实时渲染应用中的若干微妙问题。

法线贴图和凹凸贴图在视觉上的一个不足是，这些技术无法自然地处理自遮挡阴影，即凸起部分会在表面上投射阴影，从而阻止光线到达附近的点。这类阴影对粗糙表面的外观有显著影响。Max（1988）开发了#emph[地平线贴图]（horizon mapping）技术，通过为每个凹凸贴图预计算的信息来高效地处理这一效应。最近，Conty Estevez 等人和 Chiang 等人提出了基于微表面阴影函数的技术，以提升凹凸贴图表面在阴影终结处（shadow terminator）的视觉保真度（Conty Estevez 等，2019；Chiang 等，2019）。

另一个具有挑战性的问题是，对包含超出图像所能表示的高频细节的凹凸贴图和法线贴图进行抗锯齿处理相当困难。具体而言，仅仅从底层函数中去除高频细节是不够的，通常还需要修改 BSDF 来考虑这些细节。Fournier（1992）将法线分布函数应用于这一问题，其中表面法线被推广为法线方向的分布。Becker 和 Max（1993）开发了在凹凸贴图与表示更高频细节的 BRDF 之间进行混合的算法。Schilling（1997，2001）针对图形硬件应用专门研究了这一问题。

Han 等（2007）以及 Olano 和 Baker（2010）开发了有效的凹凸贴图滤波方法。Dupuy 等（2013）和 Hery 等（2014）都开发了将位移转换为 Beckmann 微表面各向异性分布的技术。Kaplanyan 等（2016）、Tokuyoshi 和 Kaplanyan（2019）以及 Wu 等（2019）对这些方法做了进一步改进。

许多研究者研究过表面反射函数的抗锯齿问题。该领域的早期工作由 Amanatides 完成，他针对一种特定的 BRDF 模型开发了检测镜面走样的算法（Amanatides 1992）。Van Horn 和 Turk（2008）提出了一种自动生成反射函数 MIP 贴图的方法，用以表示着色器在有限区域上的特性，从而实现抗锯齿。Bruneton 和 Neyret（2012）综述了该领域的最新进展，Jarabo 等（2014b）还考虑了与这些函数输入滤波相关的感知问题。关于该主题的进一步工作另见 Heitz 等（2014）。

==== 位移贴图

凹凸贴图的一种替代方案是位移贴图，即用凹凸函数真正修改表面几何，而不仅仅是扰动法线（Cook 1984；Cook 等，1987）。位移贴图的优点包括物体轮廓上的几何细节，以及处理自遮挡阴影的可能性。Patterson 及其合作者描述了一种用于光线追踪的创新位移贴图算法：几何保持不变，但修改光线的方向，使得所求得的交点与位移后几何所求得的交点相同（Patterson 等，1991；Logie 和 Patterson 1994）。Heidrich 和 Seidel（1998）开发了一种与过程式定义的位移函数直接求交的技术。

位移贴图的一种做法是使用隐式函数来定义位移后的表面，然后沿光线逐步前进，直到找到与隐式函数的零交叉点——该点即为交点。这一方法最早由 Hart（1996）提出；关于在 GPU 上用该方法实现位移贴图的信息，参见 Donnelly（2005）。（这一方法近来因 Quilez（2015）在 #emph[Shadertoy] 网站上的工作而再度流行。）

另一种选择是对场景几何进行精细细分并位移其顶点，从而定义高分辨率网格。Pharr 和 Hanrahan（1996）描述了一种基于几何缓存的方法，Wang 等（2000）描述了一种可降低内存需求的自适应细分算法。Smits、Shirley 和 Stark（2000）对单个三角形进行惰性细分，从而节省了大量内存。

测量真实表面的细尺度几何以获取凹凸贴图或位移贴图可能颇具挑战性。Johnson 等（2011）开发了一种新颖的手持式系统，可测量小至几微米的细节，对这些用途而言绰绰有余。

==== 材质模型

Burley 的课程讲义（2012）描述了迪士尼为故事片开发的一种材质模型。这篇文章广泛讨论了在 Matusik 等（2003b）对一百个 BRDF 的测量中可以观察到的真实世界反射函数的特性，并分析了现有 BRDF 模型在哪些方面符合、哪些方面不符合这些特性。这些洞见随后被用于开发一种“对艺术家友好”的材质模型，它能够表达范围广泛的外观。该模型用一个颜色和十个标量参数来描述反射，所有参数都在 $[0 , 1]$ 范围内，并且对最终材质外观的影响相当可预测。更早的一种旨在提供直观艺术控制参数的材质模型由 Strauss（1990）开发。

#emph[双向纹理函数]（BTF）是 Dana 等人（1999）提出的 BRDF 的一种推广。（BTF 也称为空间变化 BRDF（SVBRDF）。）它是一种六维反射函数，在 BSDF 的基础上增加了两个维度，用于描述空间变化。因此，#raw("pbrt") 的材质模型可以看作是对 BTF 施加了一种特定的分解：空间维度带来的变化被纳入纹理，而纹理又为参数化 BSDF 提供取值，该 BSDF 定义了方向分布。BTF 表示对于材质采集尤其有用，因为它不对这六个维度规定特定的表示方式或具体的分解形式。Müller 等人（2005）以及 Filip 和 Haindl（2009）关于 BTF 采集与表示的综述文章，全面介绍了该领域的早期工作。

Rainer 等人（2019）最近训练了一个神经网络来表示给定的 BTF；网络求值以位置和光照方向作为参数，并返回相应的 BTF 值。随后，这项工作得到进一步推广，提出了一种训练单个网络的技术，该网络提供一种参数化，可将给定的 BTF 轻松映射到其中（Rainer 等人，2020）。Kuznetsov 等人（2021）也采用了神经网络方法，提出了一种紧凑表示，支持对位置、两个方向和滤波器尺寸进行 7D 查询。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., C. Crassin, J. Boksansky, L. Belcour, A. Panteleev, and O. Wright. 2021. Improved shader and texture level of detail using ray cones. #emph[Journal of Computer Graphics Techniques (JCGT)] #emph[10] (1), 1–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., J. Nilsson., M. Andersson, C. Barré-Brisebois, R. Toth, and T. Karras. 2019. Texture level of detail strategies for real-time ray tracing. In E. Haines and T. Akenine-Möller (ed.), #emph[Ray Tracing Gems,] 321–45. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Amanatides, J. 1984. Ray tracing with cones. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18] (3), 129–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Amanatides, J. 1992. Algorithms for the detection and elimination of specular aliasing. In #emph[Proceedings of Graphics Interface 1992], 86–93.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Apodaca, A. A., and L. Gritz. 2000. #emph[Advanced RenderMan: Creating CGI for Motion Pictures.] San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barkans, A. C. 1997. High-quality rendering using the Talisman architecture. In #emph[1997 SIGGRAPH/Eurographics Workshop on Graphics Hardware], 79–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Barnes, C., and F.-L. Zhang. 2017. A survey of the state-of-the-art in patch-based synthesis. #emph[Computational Visual Media] #emph[3], 3–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Becker, B. G., and N. L. Max. 1993. Smooth transitions between bump rendering algorithms. In #emph[Proceedings of SIGGRAPH ’93], Computer Graphics Proceedings, Annual Conference Series, 183–90.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Belcour, L., L.-Q. Yan, R. Ramamoorthi, and D. Nowrouzezahrai. 2017. Antialiasing complex global illumination effects in path-space. #emph[ACM Transactions on Graphics] #emph[36] (1), 9:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F. 1978. Simulation of wrinkled surfaces. In #emph[Computer Graphics (SIGGRAPH ’78 Proceedings)] #emph[12], 286–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Blinn, J. F., and M. E. Newell. 1976. Texture and reflection in computer generated images. #emph[Communications of the ACM] #emph[19], 542–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Boksansky, J., C. Crassin, and T. Akenine-Möller. 2021. Refraction ray cones for texture level of detail. In Marrs, A., P. Shirley, and I. Wald (eds.), #emph[Ray Tracing Gems II]. Berkeley: Apress, 127–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bruneton, E., and F. Neyret. 2012. A survey of nonlinear prefiltering methods for efficient and accurate surface shading. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[18] (2), 242–60.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Burley, B. 2012. Physically-based shading at Disney. #emph[Physically Based Shading in Film and Game Production, SIGGRAPH 2012 Course Notes].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cant, R. J., and P. A. Shrubsole. 2000. Texture potential MIP mapping, a new high-quality texture antialiasing algorithm. #emph[ACM Transactions on Graphics] #emph[19] (3), 164–84.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chiang, M. J.-Y., Y. K. Li, and B. Burley. 2019. Taming the shadow terminator. #emph[ACM SIGGRAPH 2019 Talks], 71:1–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cohen, J., M. Olano, and D. Manocha. 1998. Appearance-preserving simplification. In #emph[Proceedings of SIGGRAPH ’98], Computer Graphics Proceedings, Annual Conference Series, 115–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Collins, S. 1994. Adaptive splatting for specular to diffuse light transport. In #emph[Fifth Eurographics Workshop on Rendering], 119–35.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Conty Estevez, A., P. Lecocq, and C. Stein. 2019. A microfacet-based shadowing function to solve the bump terminator problem. In E. Haines and T. Akenine-Möller (eds.), #emph[Ray Tracing Gems], 149–58. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L. 1984. Shade trees. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18], 223–31.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., L. Carpenter, and E. Catmull. 1987. The Reyes image rendering architecture. #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)] #emph[21] (4), 95–102.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Crow, F. C. 1977. The aliasing problem in computer-generated shaded images. #emph[Communications of the ACM] #emph[20] (11), 799–805.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Crow, F. C. 1984. Summed-area tables for texture mapping. #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)] #emph[18], 207–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dana, K. J., B. van Ginneken, S. K. Nayar, and J. J. Koenderink. 1999. Reflectance and texture of real-world surfaces. #emph[ACM Transactions on Graphics] #emph[18] (1), 1–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Donnelly, W. 2005. Per-pixel displacement mapping with distance functions. In M. Pharr (ed.), #emph[GPU Gems 2], 123–35. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dungan, W. Jr., A. Stenger, and G. Sutty. 1978. Texture tile considerations for raster graphics. #emph[Computer Graphics (Proceedings of SIGGRAPH ’78)] #emph[12], 130–34.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dupuy, J., E. Heitz, J.-C. Iehl, P. Poulin, F. Neyret, and V. Ostromoukhov. 2013. Linear efficient antialiased displacement and reflectance mapping. #emph[ACM Transactions on Graphics] #emph[32] (6), 211:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ebert, D., F. K. Musgrave, D. Peachey, K. Perlin, and S. Worley. 2003. #emph[Texturing and Modeling: A Procedural Approach]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Elek, O., P. Bauszat, T. Ritschel, M. Magnor, and H.-P. Seidel. Spectral ray differentials. 2014. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 113–22.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Feibush, E. A., M. Levoy, and R. L. Cook. 1980. Synthetic texturing using digital filters. #emph[Computer Graphics (Proceedings of SIGGRAPH ’80)] #emph[14], 294–301.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Filip, J., and M. Haindl. 2009. Bidirectional texture function modeling: A state of the art survey. #emph[IEEE Transactions on Pattern Analysis and Machine Intelligence] #emph[31] (11), 1921–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fournier, A. 1992. Normal distribution functions and multiple surfaces. #emph[Graphics Interface ’92 Workshop on Local Illumination], 45–52.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fournier, A., and E. Fiume. 1988. Constant-time filtering with space-variant kernels. #emph[Computer Graphics (SIGGRAPH ’88 Proceedings)] #emph[22] (4), 229–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Frühstück, A., I. Alhashim, and P. Wonka. 2019. TileGAN: Synthesis of large-scale non-homogeneous textures. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 58:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gardner, G. Y. 1984. Simulation of natural scenes using textured quadric surfaces. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18] (3), 11–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gardner, G. Y. 1985. Visual simulation of clouds. #emph[Computer Graphics (Proceedings of SIGGRAPH ’85)] #emph[19], 297–303.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gatys, L. A., A. S. Ecker, and M. Bethge. 2015. Texture synthesis using convolutional neural networks. #emph[Proceedings of the 28th International Conference on Neural Information Processing Systems,] Volume 1, 262–70.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gritz, L., C. Stein, C. Kulla, and A. Conty. 2010. Open Shading Language. #emph[SIGGRAPH 2010 Talks], 3:1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hakura, Z. S., and A. Gupta. 1997. The design and analysis of a cache architecture for texture mapping. #emph[Proceedings of the 24th International Symposium on Computer Architecture], 108–20.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Han, C., B. Sun, R. Ramamoorthi, and E. Grinspun. 2007. Frequency domain normal map filtering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2007)] #emph[26] (3), 28:1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanrahan, P., and J. Lawson. 1990. A language for shading and lighting calculations. #emph[Computer Graphics (SIGGRAPH ’90 Proceedings)] #emph[24], 289–98.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hart, J. C. 1996. Sphere tracing: A geometric method for the antialiased ray tracing of implicit surfaces. #emph[The Visual Computer] #emph[12] (9), 527–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S. 1986. Survey of texture mapping. #emph[IEEE Computer Graphics and Applications] #emph[6] (11), 56–67.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S. 1989a. Image zooming source code. http://www.cs.cmu.edu/ ph/src/zoom/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S. 1989b. Fundamentals of texture mapping and image warping. M.S. thesis, Department of Electrical Engineering and Computer Science, University of California, Berkeley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heckbert, P. S., and P. Hanrahan. 1984. Beam tracing polygonal objects. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’84)] #emph[18], 119–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heidrich, W., and H.-P. Seidel. 1998. Ray-tracing procedural displacement shaders. In #emph[Proceedings of Graphics Interface 1998], 8–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Heitz, E., D. Nowrouzezahrai, P. Poulin, and F. Neyret. 2014. Filtering non-linear transfer functions on surfaces. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[20] (7), 996–1008.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hery, C., M. Kass, and J. Ling. 2014. Geometry into shading. #emph[Pixar Technical Memo 14-04].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Igehy, H. 1999. Tracing ray differentials. In #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 179–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Igehy, H., M. Eldridge, and K. Proudfoot. 1998. Prefetching in a texture cache architecture. In #emph[1998 SIGGRAPH/Eurographics Workshop on Graphics Hardware], 133–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Igehy, H., M. Eldridge, and P. Hanrahan. 1999. Parallel texture caching. In #emph[1999 SIGGRAPH/Eurographics Workshop on Graphics Hardware], 95–106.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jarabo, A., H. Wu, J. Dorsey, H. Rushmeier, and D. Gutierrez. 2014b. Effects of approximate filtering on the appearance of bidirectional texture functions. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[20] (6), 880–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Johnson, M. K., F. Cole, A. Raj, and E. H. Adelson. 2011. Microgeometry capture using an elastomeric sensor. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2011)] #emph[30] (4), 46:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kajiya, J. T. 1985. Anisotropic reflection models. #emph[Computer Graphics (Proceedings of SIGGRAPH ’85)] #emph[19], 15–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kaplanyan, A. S., S. Hill, A. Patney, and A. Lefohn. 2016. Filtering distributions of normals for shading antialiasing. In #emph[Proceedings of High Performance Graphics (HPG ’16)].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Karrenberg, R., D. Rubinstein, P. Slusallek, and S. Hack. 2010. AnySL: Efficient and portable shading for ray tracing. In #emph[Proceedings of High Performance Graphics 2010], 97–105.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kensler, A., A. Knoll, and P. Shirley. 2008. Better gradient noise. #emph[Technical Report UUSCI-2008-001], SCI Institute, University of Utah.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kuznetsov, A., K. Mullia, Z. Xu, M. Hašan, and R. Ramamoorthi. 2021. NeuMIP: Multi-resolution neural materials. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[40] (4), 175:1–13.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lagae, A., S. Lefebvre, R. Cook, T. DeRose, G. Drettakis, D. S. Ebert, J. P. Lewis, K. Perlin, and M. Zwicker. 2010. A survey of procedural noise functions. #emph[Computer Graphics Forum] #emph[29] (8), 2579–600.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lansdale, R. C. 1991. Texture mapping and resampling for computer graphics. M.S. thesis, Department of Electrical Engineering, University of Toronto.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Li, Y.-K. 2018. Mipmapping with bidirectional techniques. https://blog.yiningkarlli.com/2018/10/bidirectional-mipmap.html.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Logie, J. R., and J. W. Patterson. 1994. Inverse displacement mapping in the general case. #emph[Computer Graphics Forum] #emph[14] (5), 261–73.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Müller, G., J. Meseth, M. Sattler, R. Sarlette, and R. Klein. 2005. Acquisition, synthesis and rendering of bidirectional texture functions. #emph[Computer Graphics Forum (Eurographics State of the Art Report)] #emph[24] (1), 83–109.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Manson, J., and S. Schaefer. 2013. Cardinality-constrained texture filtering. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2013)] #emph[32] (4), 140:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Manson, J., and S. Schaefer. 2014. Bilinear accelerated filter approximation. #emph[Computer Graphics Forum (Proceedings of the 2014 Eurographics Symposium on Rendering)] #emph[33] (4), 33–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Matusik, W., H. Pfister, M. Brand, and L. McMillan. 2003b. A data-driven reflectance model. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2003)] #emph[22] (3), 759–69.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Max, N. L. 1988. Horizon mapping: Shadows for bump-mapped surfaces. #emph[The Visual Computer] #emph[4] (2), 109–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McCormack, J., R. Perry, K. I. Farkas, and N. P. Jouppi. 1999. Feline: Fast elliptical lines for anisotropic texture mapping. In #emph[Proceedings of SIGGRAPH ’99], Computer Graphics Proceedings, Annual Conference Series, 243–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McKenney, P. E., and J. D. Slingwine. 1998. Read-copy update: Using execution history to solve concurrency problems. #emph[Parallel and Distributed Computing and Systems], 509–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mikkelsen, M. 2008. Simulation of wrinkled surfaces revisited. M.S. thesis, University of Copenhagen.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Mitchell, D. P., and P. Hanrahan. 1992. Illumination from curved reflectors. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’92)], Volume 26, 283–91.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Norton, A., A. P. Rockwood, and P. T. Skolmoski. 1982. Clamping: A method of antialiasing textured surfaces by bandwidth limiting in object space. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’82)], Volume 16, 1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Olano, M., and D. Baker. 2010. LEAN mapping. In #emph[Proceedings of the 2010 ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games], 181–88.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Patterson, J. W., S. G. Hoggar, and J. R. Logie. 1991. Inverse displacement mapping. #emph[Computer Graphics Forum] #emph[10] (2), 129–39.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peachey, D. R. 1985. Solid texturing of complex surfaces. #emph[Computer Graphics (SIGGRAPH ’85 Proceedings)], Volume 19, 279–86.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Peachey, D. R. 1990. Texture on demand. #emph[Pixar Technical Memo \#217].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Perlin, K. 1985a. An image synthesizer. In #emph[Computer Graphics (SIGGRAPH ’85 Proceedings)], Volume 19, 287–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Perlin, K. 2002. Improving noise. #emph[ACM Transactions on Graphics] #emph[21] (3), 681–82.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M. 2017. The implementation of a scalable texture cache. https://www.pbrt.org/texcache.pdf.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Pharr, M., and P. Hanrahan. 1996. Geometry caching for ray-tracing displacement maps. In #emph[Eurographics Rendering Workshop 1996], 31–40.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Quilez, I. 2015. Distance estimation. http://iquilezles.org/www/articles/distance/distance.htm.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Quilez, I., and P. Jeremias. 2021. Shadertoy. https://shadertoy.com.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rainer, G., W. Jakob, A. Ghosh, and T. Weyrich. 2019. Neural BTF compression and interpolation. #emph[Computer Graphics Forum] #emph[38] (2), 235–44.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rainer, R., A. Ghosh, W. Jakob, and T. Weyrich. 2020. Unified neural encoding of BTFs. #emph[Computer Graphics Forum] #emph[39] (2), 167–78.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schilling, A. 1997. Toward real-time photorealistic rendering: Challenges and solutions. In #emph[1997 SIGGRAPH/Eurographics Workshop on Graphics Hardware], 7–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schilling, A. 2001. Antialiasing of environment maps. #emph[Computer Graphics Forum] #emph[20] (1), 5–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schuster, K., P. Trettner, and L. Kobbelt. 2020. High-performance image filters via sparse approximations. #emph[Proceedings of the ACM on Computer Graphics and Interactive Techniques] #emph[3] (2), 14:1–19.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sendik, O., and D. Cohen-Or. 2017. Deep correlations for texture synthesis. #emph[ACM Transactions on Graphics] #emph[36] (5), 161:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shinya, M., T. Takahashi, and S. Naito. 1987. Principles and applications of pencil tracing. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’87)], Volume 21, 45–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smith, J. O. 2002. Digital audio resampling home page. http://ccrma.stanford.edu/ jos/resample/.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smits, B., P. S. Shirley, and M. M. Stark. 2000. Direct ray tracing of displacement mapped triangles. In #emph[Rendering Techniques 2000: 11th Eurographics Workshop on Rendering], 307–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Strauss, P. S. 1990. A realistic lighting model for computer animators. #emph[IEEE Computer Graphics and Applications] #emph[10] (6), 56–64.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Suykens, F., and Y. Willems. 2001. Path differentials and applications. In #emph[Rendering Techniques 2001: 12th Eurographics Workshop on Rendering], 257–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tokuyoshi, Y., and A. S. Kaplanyan. 2019. Improved geometric specular antialiasing. #emph[Proceedings of the ACM SIGGRAPH Symposium on Interactive 3D Graphics and Games (I3D ’19)], 8:1–8.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Tricard, T., S. Efremov, C. Zanni, F. Neyret, J. Martínez, and S. Lefebvre. 2019. Procedural phasor noise. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 57:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Turkowski, K. 1993. The differential geometry of texture-mapping and shading. #emph[Technical Note], Advanced Technology Group, Apple Computer.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Van Horn, B., and G. Turk. 2008. Antialiasing procedural shaders with reduction maps. #emph[IEEE Transactions on Visualization and Computer Graphics] #emph[14] (3), 539–50.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wang, X. C., J. Maillot, E. L. Fiume, V. Ng-Thow-Hing, A. Woo, and S. Bakshi. 2000. Feature-based displacement mapping. In #emph[Rendering Techniques 2000: 11th Eurographics Workshop on Rendering], 257–68.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wei, L.-Y., S. Lefebvre, V. Kwatra, and G. Turk. 2009. State of the art in example-based texture synthesis. In #emph[Eurographics 2009, State of the Art Report].]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Williams, L. 1983. Pyramidal parametrics. In #emph[Computer Graphics (SIGGRAPH ’83 Proceedings)], Volume 17, 1–11.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Worley, S. P. 1996. A cellular texture basis function. In #emph[Proceedings of SIGGRAPH ’96], Computer Graphics Proceedings, Annual Conference Series, 291–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wu, L., S. Zhao, L.-Q. Yan, and R. Ramamoorthi. 2019. Accurate appearance preserving prefiltering for rendering displacement-mapped surfaces. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 137:1–14.]]

#v(0.25em)

== 习题

+ 阅读 Manson 和 Schaefer（2013、2014）关于使用 MIP 贴图和少量双线性采样来近似高质量滤波器的论文。添加一个选项，用他们的方法替代 #raw("pbrt") 中当前的 EWA 实现来进行纹理滤波。针对若干使用纹理的场景比较图像质量。运行时间有何差异？使用性能分析器比较两种方法运行纹理滤波代码所花费的时间，可能也会很有帮助。

+ 正确抗锯齿的图像贴图查找还有一个额外优势，即能够改善缓存性能。以对高分辨率图像贴图进行欠采样为例：屏幕上相邻的采样会访问图像贴图中相距很远的部分，因此，为某次纹理查找从主存取出的纹素，已存在于相邻像素采样所需缓存中的概率很低。修改 #raw("pbrt")，使其始终从 #raw("MIPMap") 的最精细层级查找图像纹理，同时注意确保访问的纹素数量保持不变。性能会发生怎样的变化？缓存分析工具报告的 CPU 缓存整体有效性有何变化？

+ 阅读 Worley 关于一种视觉特征与 Perlin 噪声显著不同的噪声函数的论文（Worley 1996）。实现这种胞元噪声函数，并向 #raw("pbrt") 添加基于它的 #raw("Texture")s。

+ 阅读本章“延伸阅读”一节中引用的一些关于凹凸贴图滤波的论文，从中选择其中描述的一种技术，并在 #raw("pbrt") 中实现。展示未采用该技术时凹凸贴图走样造成的视觉伪影，并给出示例说明你的实现能在多大程度上解决这些问题。

+ 修改 #raw("pbrt")，使其支持一种着色语言，允许用户编写程序来计算纹理值。除非你也有兴趣编写自己的编译器，否则 #emph[OSL]（Gritz 等人，2010）是一个很好的选择。


