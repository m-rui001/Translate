// 5 Cameras and Film
#import "../cetz_figs.typ": *
= 第 5 章 相机与胶片

在第 1 章中，我们描述了计算机图形学中常用的针孔相机模型。该模型易于描述和模拟，但它忽略了物理透镜对穿过它的光的重要影响。例如，用针孔相机渲染的一切都处于清晰对焦状态——这是真实透镜系统不可能做到的。这样的图像往往因其完美而显得像是计算机生成的。更一般地说，离开透镜系统的辐射亮度分布与进入它的分布大不相同；对透镜的这一效应建模对于准确模拟成像过程的辐射度量学十分重要。

相机透镜系统会引入各种影响其成像的像差；例如，#emph[渐晕]会导致图像边缘变暗，因为到达胶片或传感器边缘的光少于到达中心的光。透镜还可能引起#emph[枕形]或#emph[桶形]畸变，使直线成像为曲线。尽管透镜设计者努力在设计中最小化像差，它们仍可能对图像产生显著影响。

本章首先描述 #raw("Camera") 接口，然后给出若干实现，从理想的针孔模型开始。

光被相机捕获之后，由传感器进行测量。传统胶片使用化学过程来测量光，而大多数现代相机使用划分为像素的固态传感器，每个像素统计一段时间内到达的、处于某一波长范围内的光子数量。准确建模传感器测量光的辐射度量学是模拟成像过程的重要部分。

为此，#raw("pbrt") 的所有相机模型都使用一个 #raw("Film") 类的实例，该类为表示相机所捕获图像的类定义了基本接口。本章我们描述两个胶片实现，二者都使用 #raw("PixelSensor") 类来建模特定图像传感器（无论是胶片还是数字传感器）的光谱响应。胶片与传感器类将在本章最后一节中描述。

== 5.1 Camera 接口

#raw("Camera") 类采用常见的基于 #raw("TaggedPointer") 的方法，根据相机的实际类型对接口方法调用进行动态分发。（照例，我们不会在本书中包含这些方法的实现。）#raw("Camera") 定义在文件 #raw("base/camera.h") 中。

```
<<Camera Definition>>=
class Camera : public TaggedPointer<PerspectiveCamera, OrthographicCamera,
                                    SphericalCamera, RealisticCamera> {
  public:
    <<Camera Interface>>
};
```

相机必须实现的第一个方法是 #raw("GenerateRay()")，它负责计算与给定图像样本对应的光线。返回光线的方向分量必须归一化，这一点很重要——系统的许多其他部分都依赖这一行为。如果由于某种原因无法为给定的 #raw("CameraSample") 生成有效光线，那么应保持 #raw("pstd::optional") 返回值未设置。光线的 #raw("SampledWavelengths") 以非 #raw("const") 引用传递，因此相机可以对镜头中的色散建模；在这种情况下，每条光线只追踪单一波长的光，而 #raw("GenerateRay()") 方法会调用 #raw("SampledWavelengths::TerminateSecondary()")。

```
<<Camera Interface>>=
pstd::optional<CameraRay> GenerateRay(CameraSample sample,
                                      SampledWavelengths &lambda) const;
```

传递给 #raw("GenerateRay()") 的 #raw("CameraSample") 结构保存了指定相机光线所需的所有样本值。其 #raw("pFilm") 成员给出胶片上的点，所生成的光线应把辐射亮度传递到该点。光线穿过的镜头上的点保存在 #raw("pLens") 中（对于包含镜头概念的相机），而 #raw("time") 给出光线应在何时对场景进行采样。如果相机本身也在运动，#raw("time") 的值决定生成光线时应使用哪个相机位置。

最后，#raw("filterWeight") 成员变量是一个额外的缩放因子，在将光线的辐射亮度累加到胶片所存储的图像时应用；它对应于用于在每个像素处对图像样本进行滤波的重建滤波器。第 5.4.3 节和第 8.8 节将讨论这一主题。

```
<<CameraSample Definition>>=
struct CameraSample {
    Point2f pFilm;
    Point2f pLens;
    Float time = 0;
    Float filterWeight = 1;
};
```

#raw("GenerateRay()") 返回的 #raw("CameraRay") 结构同时包含一条光线及与其关联的光谱权重。简单的相机模型会让该权重保持默认值 1，而更复杂的模型（如 #raw("RealisticCamera")）则会返回一个权重，用于对成像的辐射度量进行建模。（第 5.4.1 节详细介绍了在后一种情况下这个权重究竟如何计算和使用。）

```
<<CameraRay Definition>>=
struct CameraRay {
    Ray ray;
    SampledSpectrum weight = SampledSpectrum(1);
};
```

相机还必须实现 #raw("GenerateRayDifferential()")。该方法像 #raw("GenerateRay()") 一样计算一条主光线，但还会计算胶片平面上分别沿 $x$ 和 $y$ 方向偏移一个像素的像素所对应的光线。这些关于相机光线如何随胶片位置变化的信息，可以让系统的其他部分了解某条相机光线的样本代表了多大范围的胶片面积，这对纹理查找的抗锯齿很有用。

```
<<Camera Interface>>+=
pstd::optional<CameraRayDifferential> GenerateRayDifferential(
    CameraSample sample, SampledWavelengths &lambda) const;
```

#raw("GenerateRayDifferential()") 返回一个 #raw("CameraRayDifferential") 结构实例。该结构等同于 #raw("CameraRay")，只是它存储的是 #raw("RayDifferential")。

```
<<CameraRayDifferential Definition>>=
struct CameraRayDifferential {
    RayDifferential ray;
    SampledSpectrum weight = SampledSpectrum(1);
};
```

相机实现还必须提供对其 #raw("Film") 的访问，使系统的其他部分能够确定输出图像的分辨率等信息。

```
<<Camera Interface>>+=
Film GetFilm() const;
```

与现实世界中的相机一样，#raw("pbrt") 的相机模型也包含快门的概念：快门会在一小段时间内开启，使胶片曝光。这种非零曝光时间带来的一个结果就是#emph[运动模糊]：在曝光期间相对于相机运动的物体会变得模糊。时间同样适合使用点采样和蒙特卡洛积分：只要在快门开启时刻与关闭时刻之间采用适当的光线时间分布，就可以计算出带有运动模糊的图像。

因此，#raw("SampleTime()") 接口方法应将范围 $[0 , 1)$ 内的均匀随机样本 #raw("u") 映射到相机快门处于开启状态的某个时刻。通常，只需在快门开启时刻与关闭时刻之间进行线性插值即可。

```
<<Camera Interface>>+=
Float SampleTime(Float u) const;
```

最后一个接口方法允许相机实现设置 #raw("ImageMetadata") 类中的字段，以指定与相机相关的变换矩阵。如果输出图像格式支持存储这类辅助信息，那么这些信息将被写入最终保存到磁盘的图像中。

```
<<Camera Interface>>+=
void InitMetadata(ImageMetadata *metadata) const;
```

=== 5.1.1 相机坐标空间

在开始介绍 #raw("pbrt") 的相机模型实现之前，我们先定义它们所使用的一些坐标空间。除了第 3.1 节介绍的世界空间之外，我们还将引入另外四个坐标空间：#emph[物体空间]、#emph[相机空间]、#emph[相机世界空间]和#emph[渲染空间]。#footnote[“相机世界空间”和“渲染空间”并非标准名称，不过据我们所知，这两个坐标空间也没有得到普遍认可的名称。] 总之，我们有：

- #emph[物体空间：]这是定义几何图元所用的坐标系。例如，#raw("pbrt") 中的球体被定义为以其物体空间的原点为球心。

- #emph[世界空间：]尽管每个图元都可能有自己的物体空间，但场景中的所有物体都相对于同一个世界空间来放置。物体到世界的变换决定了每个物体在世界空间中的位置。世界空间是定义所有其他空间所依据的标准坐标系。

- #emph[相机空间：]相机被放置在场景中世界空间的某个点上，并具有特定的观察方向和朝向。该相机会定义一个以相机位置为原点的新坐标系。该坐标系的 $z$ 轴对应观察方向，$y$ 轴对应上方向。

- #emph[相机世界空间：]与相机空间一样，该坐标系的原点也是相机的位置，但它保持世界空间的朝向（即，不同于相机空间，相机不一定沿 $z$ 轴方向观察）。

- #emph[渲染空间：]这是为了进行渲染而将场景变换到的坐标系。在 #raw("pbrt") 中，它可以是世界空间、相机空间或相机世界空间。



基于光栅化的渲染器传统上会在相机空间中完成大部分计算：在投影到屏幕并进行光栅化之前，三角形顶点会一路从物体空间变换到相机空间。在这种情况下，相机空间便于判断哪些物体可能被相机看到。例如，如果某个物体的相机空间包围盒完全位于 $z = 0$ 平面的后方（并且相机的视场角不超过 180°），那么该物体将不可见。

相比之下，许多光线追踪器（包括此前所有版本的 #raw("pbrt")）都在世界空间中进行渲染。相机实现生成光线时可以从相机空间出发，但随后会将这些光线变换到世界空间，后续所有的光线求交与着色计算都在世界空间中完成。这种方法的问题源于浮点数在靠近原点处比在远离原点处具有更高的精度。如果相机被放置在远离原点的位置，那么可能没有足够的精度来准确表示它所观察的那部分场景。

图 5.1 展示了在世界空间中进行渲染时的精度问题。在图 5.1(a) 中，场景按照原始场景描述中提供的相机和物体进行渲染，它们恰好位于世界空间中每个坐标 $± 10$ 的范围内。在图 5.1(b) 中，相机和场景都在每个维度上平移了 1,000,000 个单位。原则上，两幅图像应该完全相同，但第二个视点可用的精度要少得多，以至于浮点数的离散化在几何模型上清晰可见。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sportscar-original.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 原始])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sportscar-1m-world.svg", width: 100%)), align(center, text(size: 8pt)[(b) 平移后，世界空间])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sportscar-1m-cameraworld.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 平移后，相机-世界空间])),
)
  ],
  caption: [图 5.1：远离原点时浮点精度损失的影响。(a) 按原始描述，该场景位于距原点 10 个单位以内。在世界空间中渲染该场景得到了预期的图像。(b) 如果场景和相机都从原点平移 1,000,000 个单位，并且在世界空间中渲染该场景，那么用于表示场景的浮点精度会显著减少，从而产生这个糟糕的结果。(c) 如果在相机-世界空间中渲染平移后的场景，则可用的精度要多得多，几何细节得以保留。然而，由于相机位置的表示损失了精度，视点发生了轻微偏移。#emph[（模型由 Yasutoshi Mori 提供。）]],
  numbering: none,
  gap: 8pt,
)

在相机空间中渲染自然能为最靠近相机的物体提供最多的浮点精度。如果图 5.1 中的场景在相机空间中渲染，那么将相机和场景几何都平移 1,000,000 个单位不会产生任何影响——平移相互抵消。然而，在光线追踪中使用相机空间存在一个问题。场景在建模时通常会将主要特征与坐标轴对齐（例如，考虑一个建筑模型，其地板和天花板可能与 $y$ 平面对齐）。这类特征的轴对齐包围盒会在一个维度上退化，从而减小其表面积。第 7 章将介绍的 BVH 等加速结构对这类包围盒尤为有效。反过来，如果相机相对于场景发生了旋转，轴对齐包围盒对这类特征的包围效果就会变差，渲染性能也会受到影响：对于图 5.1 中的场景，渲染时间会增加 27%。

使用相机-世界空间进行渲染则能两全其美：相机位于原点，场景相应地被平移。但旋转并未应用于场景几何，从而为加速结构保留了良好的包围盒。使用相机-世界空间时，渲染时间不会增加，同时保持了更高的精度，如图 5.1(c) 所示。#raw("CameraTransform") 类通过处理在各种空间之间变换的细节，抽象出了渲染时使用哪个具体坐标系的选择。

```
<<CameraTransform Definition>>=
class CameraTransform {
  public:
    <<CameraTransform Public Methods>>
  private:
    <<CameraTransform Private Members>>
};
```

相机的实现必须使其 #raw("CameraTransform") 对系统的其他部分可用，因此我们将在 #raw("Camera") 接口中再添加一个方法。

```
<<Camera Interface>>+=
const CameraTransform &GetCameraTransform() const;
```

#raw("CameraTransform") 维护两个变换：一个从相机空间到渲染空间，另一个从渲染空间到世界空间。在 #raw("pbrt") 中，后一个变换不能被动画化；相机变换中的任何动画都保留在第一个变换中。这确保了移动的相机不会导致场景中的静态几何体变成动画，否则会损害性能。#footnote[移动的相机通常不会影响光线追踪的性能，因为使用移动相机只是导致追踪不同的相机光线。移动的几何体则需要更大的包围盒来包围物体的运动，这反过来会降低加速结构的有效性。因此，不应当让那些不需要运动的物体发生移动。]

```
<<CameraTransform Private Members>>=
AnimatedTransform renderFromCamera;
Transform worldFromRender;
```

#raw("CameraTransform") 构造函数接收场景描述中指定的从相机到世界的变换，并将其分解为前面描述的两个变换。默认的渲染空间是相机-世界空间，但可以通过命令行选项覆盖这一选择。

```
<<CameraTransform Method Definitions>>=
CameraTransform::CameraTransform(const AnimatedTransform &worldFromCamera) {
    switch (Options->renderingSpace) {
    case RenderingCoordinateSystem::Camera: {
        <<Compute worldFromRender for camera-space rendering>>
    } case RenderingCoordinateSystem::CameraWorld: {
        <<Compute worldFromRender for camera-world space rendering>>
    } case RenderingCoordinateSystem::World: {
        <<Compute worldFromRender for world-space rendering>>
    }
    }
    <<Compute renderFromCamera transformation>>
}
```

对于相机空间渲染，#raw("worldFromRender") 应使用从相机到世界的变换，而从相机到渲染的变换应使用恒等变换，因为这两个坐标系是等价的。然而，由于 #raw("worldFromRender") 不能被动画化，实现会在帧的中点处取从相机到世界的变换，然后将相机变换中任何动画的效果合并到 #raw("renderFromCamera") 中。

```
<<Compute worldFromRender for camera-space rendering>>=
Float tMid = (worldFromCamera.startTime + worldFromCamera.endTime) / 2;
worldFromRender = worldFromCamera.Interpolate(tMid);
break;
```

对于在相机-世界空间中渲染的默认情况，从渲染到世界的变换由平移到相机在帧中点处的位置给出。

```
<<Compute worldFromRender for camera-world space rendering>>=
Float tMid = (worldFromCamera.startTime + worldFromCamera.endTime) / 2;
Point3f pCamera = worldFromCamera(Point3f(0, 0, 0), tMid);
worldFromRender = Translate(Vector3f(pCamera));
break;
```

对于世界空间渲染，#raw("worldFromRender") 是恒等变换。

```
<<Compute worldFromRender for world-space rendering>>=
worldFromRender = Transform();
break;
```

一旦设置了 #raw("worldFromRender")，#raw("worldFromCamera") 中剩余的变换就会被提取出来并存储在 #raw("renderFromCamera") 中。

```
<<Compute renderFromCamera transformation>>=
Transform renderFromWorld = Inverse(worldFromRender);
Transform rfc[2] = { renderFromWorld * worldFromCamera.startTransform,
                     renderFromWorld * worldFromCamera.endTransform };
renderFromCamera = AnimatedTransform(rfc[0], worldFromCamera.startTime,
                                     rfc[1], worldFromCamera.endTime);
```

#raw("CameraTransform") 类提供了多种名为 #raw("RenderFromCamera()")、#raw("CameraFromRender()") 和 #raw("RenderFromWorld()") 的重载方法，用于在其管理的各坐标系之间变换点、向量、法线和光线。其他方法则直接返回相应的变换。它们的实现很直白，此处不再列出。

=== 5.1.2 CameraBase 类

本章中所有相机的实现都共享一些公共功能，我们已将其提取到一个单独的类 #raw("CameraBase") 中，所有相机实现都继承自它。#footnote[#raw("pbrt") 的自定义动态分发方法有一个不便之处：接口类无法通过默认方法实现来提供这类功能。不过，像这里这样使用一个显式共享的基类来实现，工作量并不大。] #raw("CameraBase") 以及所有相机的实现都定义在文件 #raw("cameras.h") 和 #raw("cameras.cpp") 中。

```
<<CameraBase Definition>>=
class CameraBase {
  public:
    <<CameraBase Public Methods>>
  protected:
    <<CameraBase Protected Members>>
    <<CameraBase Protected Methods>>
};
```

#raw("CameraBase") 构造函数接收一系列适用于 #raw("pbrt") 所有相机的参数：

- 其中最重要的一个是将相机放置到场景中的变换，它由一个 #raw("CameraTransform") 表示，并存储在成员变量 #raw("cameraTransform") 中。

- 接下来是一对浮点值，给出相机快门打开和关闭的时间。

- 一个 #raw("Film") 实例存储最终图像并对胶片传感器建模。

- 最后一个参数是一个 #raw("Medium") 实例，表示相机所处的散射介质（如果有的话）（#raw("Medium") 将在 11.4 节中描述）。



一个小型结构将它们打包在一起，有助于缩短 #raw("Camera") 构造函数参数列表的长度。

```
<<CameraBaseParameters Definition>>=
struct CameraBaseParameters {
    CameraTransform cameraTransform;
    Float shutterOpen = 0, shutterClose = 1;
    Film film;
    Medium medium;
};
```

这里只给出构造函数的原型，因为它的实现只是将参数赋值给相应的成员变量而已。

```
<<CameraBase Protected Methods>>=
CameraBase(CameraBaseParameters p);
```

```
<<CameraBase Protected Members>>=
CameraTransform cameraTransform;
Float shutterOpen, shutterClose;
Film film;
Medium medium;
```

#raw("CameraBase") 可以直接实现 #raw("Camera") 接口所需的若干方法，从而省去了在继承自它的相机实现中重复实现这些方法的麻烦。

例如，访问器方法使 #raw("Film") 和 #raw("CameraTransform") 可供使用。

```
<<CameraBase Public Methods>>=
Film GetFilm() const { return film; }
const CameraTransform &GetCameraTransform() const {
    return cameraTransform;
}
```

#raw("SampleTime()") 方法通过使用采样值 #raw("u") 在快门打开和关闭时间之间进行线性插值来实现。

```
<<CameraBase Public Methods>>+=
Float SampleTime(Float u) const {
    return Lerp(u, shutterOpen, shutterClose);
}
```

#raw("CameraBase") 提供了一个 #raw("GenerateRayDifferential()") 方法，通过多次调用相机的 #raw("GenerateRay()") 方法来计算光线微分。一个需要注意的是，使用该方法的相机实现仍然必须自行实现一个 #raw("Camera") #raw("GenerateRayDifferential()") 方法，但随后要在自己的方法中调用这个方法。（注意，此方法的签名与那个方法不同。）相机将它们的 #raw("this") 指针作为 #raw("Camera") 参数传入，这使它能够调用相机的 #raw("GenerateRay()") 方法。之所以需要这层额外的复杂性，是因为我们没有为相机接口使用虚函数，这意味着 #raw("CameraBase") 类本身无法调用该方法，除非向它提供一个 #raw("Camera")。

```
<<CameraBase Method Definitions>>=
pstd::optional<CameraRayDifferential>
CameraBase::GenerateRayDifferential(Camera camera,
        CameraSample sample, SampledWavelengths &lambda) {
    <<Generate regular camera ray cr for ray differential>>
    <<Find camera ray after shifting one pixel in the
x






 direction>>
    <<Find camera ray after shifting one pixel in the
y






 direction>>
    <<Return approximate ray differential and weight>>
}
```

主光线通过第一次调用 #raw("GenerateRay()") 找到。如果对于给定样本不存在有效的光线，那么也不可能存在光线微分。

```
<<Generate regular camera ray cr for ray differential>>=
pstd::optional<CameraRay> cr = camera.GenerateRay(sample, lambda);
if (!cr) return {};
RayDifferential rd(cr->ray);
```

为了找到 $x$ 光线微分，会尝试两种方法：一种使用前向差分，另一种使用后向差分，二者都偏移一个像素的一小部分。必须同时尝试这两种方法，因为真实相机模型形成的图像边缘存在渐晕——有时主光线是有效的，但向某个方向偏移后会超出镜头系统形成的图像范围。在这种情况下，尝试另一个方向可能会成功生成光线。

```
<<Find camera ray after shifting one pixel in the x direction>>=
pstd::optional<CameraRay> rx;
for (Float eps : {.05f, -.05f}) {
    CameraSample sshift = sample;
    sshift.pFilm.x += eps;
    <<Try to generate ray with sshift and compute
x






 differential>>
}
```

如果能够生成辅助的 $x$ 光线，那么相应的像素宽度微分就通过差分进行初始化。

```
<<Try to generate ray with sshift and compute x differential>>=
if (rx = camera.GenerateRay(sshift, lambda); rx) {
    rd.rxOrigin = rd.o + (rx->ray.o - rd.o) / eps;
    rd.rxDirection = rd.d + (rx->ray.d - rd.d) / eps;
    break;
}
```

片段 \<\<在 $y$ 方向上移动一个像素后查找相机光线\>\> 的实现与此类似，这里不再给出。

如果为 $x$ 和 $y$ 都找到了有效光线，就可以继续将 #raw("hasDifferentials") 成员变量设置为 #raw("true")。否则，仍然可以追踪主光线，只是没有可用的微分。

```
<<Return approximate ray differential and weight>>=
rd.hasDifferentials = rx && ry;
return CameraRayDifferential{rd, cr->weight};
```

最后，为了方便其子类使用，#raw("CameraBase") 提供了多种使用 #raw("CameraTransform") 的变换方法。这里我们只给出 #raw("Ray") 方法；其他方法与之类似。

```
<<CameraBase Protected Methods>>+=
Ray RenderFromCamera(const Ray &r) const {
    return cameraTransform.RenderFromCamera(r);
}
```

== 5.2 投影相机模型

3D 计算机图形学中的一个基本问题是#emph[3D 观察问题：]如何将 3D 场景投影到 2D 图像上以便显示。大多数经典方法都可以用一个 $4 × 4$ 投影变换矩阵来表示。因此，我们将介绍一个投影矩阵相机类 #raw("ProjectiveCamera")，然后基于它定义两种相机模型。第一种实现正交投影，另一种实现透视投影——这两种都是经典且广泛使用的投影。

```
<<ProjectiveCamera Definition>>=
class ProjectiveCamera : public CameraBase {
  public:
    <<ProjectiveCamera Public Methods>>
  protected:
    <<ProjectiveCamera Protected Members>>
};
```

正交投影和透视投影都需要指定两个垂直于观察方向的平面：#emph[近]平面和#emph[远]平面。当使用光栅化进行渲染时，不在这两个平面之间的物体会被剔除，不会出现在最终图像中。（剔除近平面之前的物体尤其重要，这既是为了避免深度 0 处出现奇点，也是因为否则投影矩阵会将相机后方的点映射为看似位于相机前方。）在光线追踪器中，投影矩阵纯粹用于确定从相机出发的光线，这些问题并不适用；因此在这种情境下，不必太仔细地设置这两个平面的深度。

另外还有三个坐标系（汇总于图 5.2）有助于定义和讨论投影相机：

- #emph[屏幕空间：]屏幕空间定义在胶片平面上。相机将相机空间中的物体投影到胶片平面上；位于#emph[屏幕窗口]内的部分会出现在生成的图像中。近平面上的点被映射为深度 $z$ 值 0，远平面上的点被映射为 1。注意，尽管它被称为“屏幕”空间，但它仍然是一个 3D 坐标系，因为 $z$ 值是有意义的。

- #emph[归一化设备坐标（NDC）空间：]这是实际渲染图像所使用的坐标系。在 $x$ 和 $y$ 中，该空间的范围是从 $(0 , 0)$ 到 $(1 , 1)$，其中 $(0 , 0)$ 是图像的左上角。深度值与屏幕空间中的相同，并且可以通过线性变换从屏幕空间转换到 NDC 空间。

- #emph[光栅空间：]它与 NDC 空间几乎相同，不同之处在于 $x$ 和 $y$ 坐标的范围是从 $(0 , 0)$ 到图像在 $x$ 和 $y$ 方向上的像素分辨率。



投影相机使用 $4 × 4$ 矩阵在所有这些空间之间进行变换。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f02.svg", width: 345.5pt)
  ],
  caption: [图 5.2：为了简化 #raw("Camera") 的实现，通常会使用若干与相机相关的坐标空间。相机类保存了它们之间的变换。渲染空间中的场景物体由相机观察；相机位于相机空间的原点，并沿 $+ z$ 轴指向。位于近平面和远平面之间的物体被投影到相机空间中 $z = upright("near")$ 处的胶片平面上。胶片平面在光栅空间中位于 $z = 0$，其中 $x$ 和 $y$ 的范围是从 $(0 , 0)$ 到图像的像素分辨率。归一化设备坐标（NDC）空间对光栅空间进行归一化，使 $x$ 和 $y$ 的范围为 $(0 , 0)$ 到 $(1 , 1)$。],
  numbering: none,
  gap: 8pt,
)

除了 #raw("CameraBase") 类所需的参数之外，#raw("ProjectiveCamera") 还需要投影变换矩阵、图像在屏幕空间中的范围，以及与相机对焦距离和镜头光圈大小相关的其他参数。如果镜头光圈不是无限小的针孔，那么图像的某些部分可能会变得模糊，就像真实镜头系统中失焦物体所呈现的那样。本节稍后将讨论这种效果的模拟。

```
<<ProjectiveCamera Public Methods>>=
ProjectiveCamera(CameraBaseParameters baseParameters,
        const Transform &screenFromCamera, Bounds2f screenWindow,
        Float lensRadius, Float focalDistance)
    : CameraBase(baseParameters), screenFromCamera(screenFromCamera),
      lensRadius(lensRadius), focalDistance(focalDistance) {
    <<Compute projective camera transformations>>
}
```

#raw("ProjectiveCamera") 的实现会将投影变换传递给这里所示的基类构造函数。该变换给出了从相机空间到屏幕空间的投影；由此，构造函数可以轻松计算出从光栅空间一直到相机空间的其他变换。

```
<<Compute projective camera transformations>>=
<<Compute projective camera screen transformations>>
cameraFromRaster = Inverse(screenFromCamera) * screenFromRaster;
```

```
<<ProjectiveCamera Protected Members>>=
Transform screenFromCamera, cameraFromRaster;
```

构造函数中唯一需要计算的非平凡变换是从屏幕空间到光栅空间的投影。它通过两个步骤计算，即组合从 NDC 空间到光栅空间的变换，以及从屏幕空间到 NDC 空间的变换。这里的一个重要细节是，最终变换会将 $y$ 坐标反转；这是必要的，因为在屏幕坐标中，$y$ 值增大会使位置在图像中向上移动，而在光栅坐标中则会使位置向下移动。

```
<<Compute projective camera screen transformations>>=
Transform NDCFromScreen =
    Scale(1 / (screenWindow.pMax.x - screenWindow.pMin.x),
          1 / (screenWindow.pMax.y - screenWindow.pMin.y), 1) *
    Translate(Vector3f(-screenWindow.pMin.x, -screenWindow.pMax.y, 0));
Transform rasterFromNDC =
    Scale(film.FullResolution().x, -film.FullResolution().y, 1);
rasterFromScreen = rasterFromNDC * NDCFromScreen;
screenFromRaster = Inverse(rasterFromScreen);
```

```
<<ProjectiveCamera Protected Members>>+=
Transform rasterFromScreen, screenFromRaster;
```

=== 5.2.1 正交相机

正交相机基于正交投影变换。正交变换取场景中的一个矩形区域，并将其投影到定义该区域的盒体的正面。它不会产生#emph[透视缩短]的效果——即物体离得越远，在图像平面上就变得越小——但它会保持平行线相互平行，并保留物体之间的相对距离。图 5.3 展示了该矩形体积如何定义场景的可见区域。

```
<<OrthographicCamera Definition>>=
class OrthographicCamera : public ProjectiveCamera {
  public:
    <<OrthographicCamera Public Methods>>
  private:
    <<OrthographicCamera Private Members>>
};
```

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f03.svg", width: 126.4pt)
  ],
  caption: [图 5.3：正交视景体是相机空间中一个轴对齐的盒体，其定义使得位于该区域内的物体被投影到盒体的 $z = upright("near")$ 面上。],
  numbering: none,
  gap: 8pt,
)

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__kroken-ortho.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 正交])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__kroken-perspective.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 透视])),
)
  ],
  caption: [图 5.4：使用不同相机模型渲染的 #emph[Kroken] 场景。两幅图像从同一视点渲染，分别使用 (a) 正交相机和 (b) 透视相机。由于缺乏透视缩短效果，正交视图看起来深度感较弱，尽管它确实保留了平行线，这有时是一个有用的特性。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

图 5.4 比较了使用正交投影进行渲染与使用下一节定义的透视投影进行渲染的结果。

正交相机构造函数使用 #raw("Orthographic()") 函数生成正交变换矩阵，该函数稍后定义。

```
<<OrthographicCamera Public Methods>>=
OrthographicCamera(CameraBaseParameters baseParameters,
                   Bounds2f screenWindow, Float lensRadius, Float focalDist)
    : ProjectiveCamera(baseParameters, Orthographic(0, 1), screenWindow,
                       lensRadius, focalDist) {
    <<Compute differential changes in origin for orthographic camera rays>>
    <<Compute minimum differentials for orthographic camera>>
}
```

正交观察变换保持 $x$ 和 $y$ 坐标不变，但将近平面处的 $z$ 值映射为 0，将远平面处的 $z$ 值映射为 1。为此，场景首先沿 $z$ 轴平移，使近平面与 $z = 0$ 对齐；然后在 $z$ 方向缩放场景，使远平面映射到 $z = 1$。这两个变换的组合即为整体变换。对于像 #raw("pbrt") 这样的光线追踪器，我们希望近平面位于 0 处，使光线从穿过相机位置的平面出发；远平面的位置则无关紧要。

```
<<Transform Function Definitions>>+=
Transform Orthographic(Float zNear, Float zFar) {
    return Scale(1, 1, 1 / (zFar - zNear)) *
           Translate(Vector3f(0, 0, -zNear));
}
```

由于正交投影非常简单，因此很容易在 #raw("GenerateRayDifferential()") 方法中直接计算 $x$ 和 $y$ 方向的微分光线。微分光线的方向与主光线相同（正交相机生成的所有光线都是如此），且所有光线原点的偏移量也相同。因此，这里的构造函数预先计算了胶片平面上沿 $x$ 和 $y$ 方向移动一个像素时，光线原点在相机空间坐标中的偏移量。

```
<<Compute differential changes in origin for orthographic camera rays>>=
dxCamera = cameraFromRaster(Vector3f(1, 0, 0));
dyCamera = cameraFromRaster(Vector3f(0, 1, 0));
```

```
<<OrthographicCamera Private Members>>=
Vector3f dxCamera, dyCamera;
```

现在我们来过一遍将光栅空间中的采样点转换为相机光线的代码。该过程总结于图 5.5 中。首先，将光栅空间的采样位置变换为相机空间中的一个点，得到位于近平面上的一个点，它就是相机光线的原点。由于相机空间的观察方向沿 $z$ 轴向下，因此相机空间的光线方向为 $(0 , 0 , 1)$。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f05.svg", width: 297.6pt)
  ],
  caption: [图 5.5：使用正交相机创建光线时，胶片平面上的光栅空间位置被变换到相机空间，得到近平面上的光线原点。光线在相机空间中的方向为 $(0 , 0 , 1)$，即沿 $z$ 轴向下。],
  numbering: none,
  gap: 8pt,
)

如果镜头光圈不是针孔，则会修改光线的原点和方向以模拟散焦模糊。最后，光线在返回之前被变换到渲染空间。

```
<<OrthographicCamera Method Definitions>>=
pstd::optional<CameraRay> OrthographicCamera::GenerateRay(
        CameraSample sample, SampledWavelengths &lambda) const {
    <<Compute raster and camera sample positions>>
Ray ray(pCamera, Vector3f(0, 0, 1), SampleTime(sample.time), medium);
    <<Modify ray for depth of field>>
    return CameraRay{RenderFromCamera(ray)};
}
```

设置好所有变换矩阵后，将光栅空间的采样点变换到相机空间就很容易了。

```
<<Compute raster and camera sample positions>>=
Point3f pFilm = Point3f(sample.pFilm.x, sample.pFilm.y, 0);
Point3f pCamera = cameraFromRaster(pFilm);
```

#raw("GenerateRayDifferential()") 的实现执行相同的计算来生成主相机光线。微分光线原点使用 #raw("OrthographicCamera") 构造函数中计算的偏移量求得，然后将完整的光线微分变换到渲染空间。

```
<<OrthographicCamera Method Definitions>>+=
pstd::optional<CameraRayDifferential>
OrthographicCamera::GenerateRayDifferential(CameraSample sample,
        SampledWavelengths &lambda) const {
    <<Compute main orthographic viewing ray>>
    <<Compute ray differentials for OrthographicCamera>>
    ray.hasDifferentials = true;
    return CameraRayDifferential{RenderFromCamera(ray)};
}
```

```
<<Compute ray differentials for OrthographicCamera>>=
if (lensRadius > 0) {
    <<Compute OrthographicCamera ray differentials accounting for lens>>
} else {
    ray.rxOrigin = ray.o + dxCamera;
    ray.ryOrigin = ray.o + dyCamera;
    ray.rxDirection = ray.ryDirection = ray.d;
}
```

=== 5.2.2 透视相机

透视投影与正交投影类似，都是将一个空间体积投影到 2D 胶片平面上。但它包含了透视缩短效果：距离较远的物体投影后比距离较近的同样大小的物体更小。与正交投影不同，透视投影不保持距离或角度，平行线也不再保持平行。透视投影与人眼或相机镜头生成 3D 世界图像的方式相当接近。

```
<<PerspectiveCamera Definition>>=
class PerspectiveCamera : public ProjectiveCamera {
  public:
    <<PerspectiveCamera Public Methods>>
  private:
    <<PerspectiveCamera Private Members>>
};
```

```
<<PerspectiveCamera Public Methods>>=
PerspectiveCamera(CameraBaseParameters baseParameters, Float fov,
                  Bounds2f screenWindow, Float lensRadius, Float focalDist)
    : ProjectiveCamera(baseParameters, Perspective(fov, 1e-2f, 1000.f),
                       screenWindow, lensRadius, focalDist) {
    <<Compute differential changes in origin for perspective camera rays>>
    <<Compute cosTotalWidth for perspective camera>>
    <<Compute image plane area at
z equals 1










 for PerspectiveCamera>>
    <<Compute minimum differentials for PerspectiveCamera>>
}
```

透视投影描述了对场景的透视观察。场景中的点被投影到一个垂直于 $z$ 轴的观察平面上。#raw("Perspective()") 函数计算这一变换；它接受一个以 #raw("fov") 为单位的视场角，以及到近 $z$ 平面和远 $z$ 平面的距离（图 5.6）。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f06.svg", width: 157.5pt)
  ],
  caption: [图 5.6：透视变换矩阵将相机空间中的点投影到近平面上。投影点的 $x'$ 和 $y'$ 坐标等于未投影的 $x$ 和 $y$ 坐标除以 $z$ 坐标。这里描绘了这一操作，投影的效果用箭头表示。投影后的 $z'$ 坐标经过计算，使近平面上的点映射为 $z' = 0$，远平面上的点映射为 $z' = 1$。],
  numbering: none,
  gap: 8pt,
)

```
<<Transform Function Definitions>>+=
Transform Perspective(Float fov, Float n, Float f) {
    <<Perform projective divide for perspective projection>>
    <<Scale canonical perspective view to specified field of view>>
}
```

这个变换最容易分两步来理解：

+ 相机空间中的点 $upright(p)$ 被投影到观察平面上。通过简单的代数推导可知，观察平面上投影点的 $x'$ 和 $y'$ 坐标可以通过将 $x$ 和 $y$ 除以该点的 $z$ 坐标值来计算。投影后的 $z$ 深度经过重新映射，使近平面处的 $z$ 值为 0，远平面处的 $z$ 值为 1。我们想要执行的计算是


  #align(center)[$ mat(delim: #none, align: #left, x', = x / z; y', = y / z; z', = frac(f (z - n), z (f - n)) .) $]


  所有这些计算都可以编码在一个 $4 × 4$ 矩阵中，然后应用于齐次坐标：


  #align(center)[$ mat(delim: "[", 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, frac(f, f - n), - frac(f n, f - n); 0, 0, 1, 0) $]


  ```
  <<Perform projective divide for perspective projection>>=
  SquareMatrix<4> persp(1, 0,           0,              0,
                        0, 1,           0,              0,
                        0, 0, f / (f - n), -f*n / (f - n),
                        0, 0,           1,              0);
  ```

+ 用户指定的角视场（#raw("fov")）通过缩放投影平面上的 $(x , y)$ 值来处理，使视场内的点投影到观察平面上 $[-1 , 1]$ 之间的坐标。对于正方形图像，$x$ 和 $y$ 在屏幕空间中都位于 $[-1 , 1]$ 之间。否则，图像较窄的方向映射到 $[-1 , 1]$，而较宽的方向映射到按比例更大的屏幕空间值范围。回忆一下，正切等于直角三角形对边与邻边之比。这里邻边长度为 1，因此对边长度为 $tan (mono("fov") / 2)$。用该长度的倒数进行缩放，即可将视场映射到范围 $[-1 , 1]$。


  ```
  <<Scale canonical perspective view to specified field of view>>=
  Float invTanAng = 1 / std::tan(Radians(fov) / 2);
  return Scale(invTanAng, invTanAng, 1) * Transform(persp);
  ```



与 #raw("OrthographicCamera") 一样，#raw("PerspectiveCamera") 的构造函数会计算其生成的光线随像素移动而变化的信息。在这种情况下，光线原点不变，光线微分仅在方向上不同。这里我们计算相机空间中近透视平面上的位置相对于像素位置移动的变化量。

```
<<Compute differential changes in origin for perspective camera rays>>=
dxCamera = cameraFromRaster(Point3f(1, 0, 0)) -
           cameraFromRaster(Point3f(0, 0, 0));
dyCamera = cameraFromRaster(Point3f(0, 1, 0)) -
           cameraFromRaster(Point3f(0, 0, 0));
```

```
<<PerspectiveCamera Private Members>>=
Vector3f dxCamera, dyCamera;
```

透视相机视场最大角度的余弦有时会很有用。特别是，可以通过与观察方向的点积并与该值比较，快速剔除视场外的点。该余弦可以通过计算相机观察向量与指向图像某个角的向量之间的角度来求得（见图 5.7）。这里需要对该角做一个小调整，以考虑以每个像素为中心的滤波函数的宽度，该滤波函数用于根据图像采样点的位置对其进行加权（该主题将在 8.8 节讨论）。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f07.svg", width: 153.8pt)
  ],
  caption: [图 5.7：计算透视相机最大视角的余弦。包围 #raw("PerspectiveCamera") 观察方向的圆锥体可以这样求得：以相机的观察方向作为中心轴，并计算该轴与指向图像某个角的向量之间的角度 $theta$ 的余弦。在相机空间中，这可以简化为该向量归一化后的 $z$ 分量。],
  numbering: none,
  gap: 8pt,
)

```
<<Compute cosTotalWidth for perspective camera>>=
Point2f radius = Point2f(film.GetFilter().Radius());
Point3f pCorner(-radius.x, -radius.y, 0.f);
Vector3f wCornerCamera = Normalize(Vector3f(cameraFromRaster(pCorner)));
cosTotalWidth = wCornerCamera.z;
```

```
<<PerspectiveCamera Private Members>>+=
Float cosTotalWidth;
```

采用透视投影时，相机空间中的光线都从原点 $(0 , 0 , 0)$ 发出。光线的方向由从原点指向近平面上点 #raw("pCamera") 的向量给出，该点对应于给定 #raw("CameraSample") 的 #raw("pFilm") 位置。换言之，光线的向量方向在各个分量上都等于该点的位置，因此无需进行一次毫无意义的减法来计算方向，我们只需直接根据点 #raw("pCamera") 初始化方向即可。

```
<<PerspectiveCamera Method Definitions>>=
pstd::optional<CameraRay> PerspectiveCamera::GenerateRay(
        CameraSample sample, SampledWavelengths &lambda) const {
    <<Compute raster and camera sample positions>>
Ray ray(Point3f(0, 0, 0), Normalize(Vector3f(pCamera)),
            SampleTime(sample.time), medium);
    <<Modify ray for depth of field>>
    return CameraRay{RenderFromCamera(ray)};
}
```

#raw("GenerateRayDifferential()") 方法遵循 #raw("GenerateRay()") 的实现，只增加了下面这段用于计算微分光线的代码。

```
<<Compute offset rays for PerspectiveCamera ray differentials>>=
if (lensRadius > 0) {
    <<Compute PerspectiveCamera ray differentials accounting for lens>>
} else {
    ray.rxOrigin = ray.ryOrigin = ray.o;
    ray.rxDirection = Normalize(Vector3f(pCamera) + dxCamera);
    ray.ryDirection = Normalize(Vector3f(pCamera) + dyCamera);
}
```

=== 5.2.3 薄透镜模型与景深

理想针孔相机只允许通过单个点的光线到达胶片，这在物理上无法实现；尽管可以制造光圈极小、接近这种行为的相机，但小光圈会让到达胶片传感器的光量相对较少。使用小光圈时，需要较长的曝光时间才能捕获足够多的光子，从而准确记录图像，而这又可能导致场景中的物体在相机快门开启期间发生运动并产生模糊。

真实相机具有透镜系统，可将光线通过有限大小的光圈聚焦到胶片平面上。相机设计者（以及使用可调光圈相机的摄影师）面临一种权衡：光圈越大，到达胶片的光越多，所需曝光时间也越短。然而，透镜只能对单一平面（#emph[焦平面]）进行聚焦，场景中的物体离该平面越远，成像就越模糊。光圈越大，这种效应越明显。

#raw("RealisticCamera")（仅包含在本书的在线版中）相当准确地模拟了真实相机中的透镜系统。对于目前介绍过的简单相机模型，我们可以采用光学中的经典近似——#emph[薄透镜近似]，在传统的计算机图形学投影模型中模拟有限光圈的影响。薄透镜近似将光学系统建模为一块具有球面轮廓的单个透镜，其厚度相对于透镜的曲率半径很小。

在薄透镜近似下，与光轴平行并穿过透镜的入射光线会聚焦在透镜后方的一点，该点称为#emph[焦点]。焦点位于透镜后方的距离 $f$ 就是透镜的#emph[焦距]。如果将胶片平面放置在透镜后方等于焦距的位置，那么无限远处的物体将在胶片上成像为单个点，因此处于聚焦状态。

图 5.8 展示了基本设置。这里我们遵循常见的透镜坐标系惯例，使透镜垂直于 $z$ 轴，透镜位于 $z = 0$，场景沿 $-z$ 方向分布。（注意，这与我们用于相机空间的坐标系不同，在相机空间中，观察方向为 $+ z$。）透镜场景一侧的距离用不带撇的变量 $z$ 表示，透镜胶片一侧的距离（正的 $z$）用带撇的变量 $z'$ 表示。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f08.svg", width: 191.1pt)
  ],
  caption: [图 5.8：一块位于 $z$ 轴上 $z = 0$ 处的薄透镜。与光轴平行并穿过薄透镜的入射光线（虚线）都会通过点 $upright(p)$，即焦点。透镜与焦点之间的距离 $f$ 是透镜的焦距。],
  numbering: none,
  gap: 8pt,
)

对于场景中距离焦距为 $f$ 的薄透镜深度为 $z$ 的点，#emph[高斯透镜方程]给出了物体到透镜的距离与透镜到该点所成像之间的距离之间的关系：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ frac(1, z') - frac(1, z) = frac(1, f) . $, text(size: 8.5pt)[( 5.1 )])

注意，对于 $z = -∞$，有 $z' = f$，这与预期一致。

我们可以利用高斯透镜方程求出透镜与胶片之间的距离，使聚焦平面位于某个 $z$ 处，这个距离称为#emph[对焦距离]（图 5.9）：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ z' = frac(f z, f + z) . $, text(size: 8.5pt)[( 5.2 )])

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f09.svg", width: 185.3pt)
  ],
  caption: [图 5.9：若要将薄透镜聚焦到场景中深度为 $z$ 的位置，可以使用方程 (5.2) 计算透镜胶片一侧的距离 $z'$，使位于 $z$ 的点聚焦到该处。调焦通过调整透镜与胶片平面之间的距离来完成。],
  numbering: none,
  gap: 8pt,
)

不在聚焦平面上的点会在胶片平面上成像为一个圆盘，而不是单个点。这个圆盘的边界称为#emph[弥散圆]。弥散圆的大小受光线所通过光圈的直径、对焦距离以及物体与透镜之间距离的影响。虽然弥散圆只在单一深度处半径为零，但附近一定范围内的深度具有足够小的弥散圆，因此看起来仍处于聚焦状态。（只要弥散圆小于像素间距，一个点实际上就会显得处于聚焦状态。）看起来处于聚焦状态的深度范围称为#emph[景深]。

图 5.10 在 #emph[Watercolor] 场景中展示了这种效果。随着透镜光圈增大，一个点离聚焦平面越远，模糊程度就越高。注意，由于聚焦平面设置在中央笔筒所在的深度，它在所有图像中始终保持清晰。图 5.11 展示了利用景深渲染风景场景的效果。注意这种效果如何将观者的视线引向图像中央清晰对焦的草地。

#figure(
  [
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__watercolor-dof-0.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 无散焦])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__watercolor-dof-1.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 小光圈])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__watercolor-dof-2.8.jpg", width: 100%)), align(center, text(size: 8pt)[(c) 大光圈])),
)
  ],
  caption: [图 5.10：(a) 场景在无散焦模糊的情况下渲染；(b) 相对较小的镜头光圈带来较大的景深，因此失焦区域只有轻微模糊；(c) 非常大的光圈使失焦区域产生更大的弥散圆，从而在胶片平面上形成更明显的模糊。#emph[（场景由 Angelo Ferretti 提供。）]],
  numbering: none,
  gap: 8pt,
)

#figure(
  [

  ],
  caption: [图 5.11：景深为风景场景的这一部分带来了更强的纵深感和尺度感。#emph[（场景由 Laubwerk 提供。）]],
  numbering: none,
  gap: 8pt,
)

高斯透镜方程还可以用来计算弥散圆的大小；给定一块焦距为 $f$、对焦距离为 $z_(upright(f))$ 的透镜，胶片平面位于 $z'_(upright(f))$。对于深度为 $z$ 的另一个点，高斯透镜方程给出透镜将该点聚焦到的距离 $z'$。这个点位于胶片平面的前方或后方；图 5.12(a) 展示的是它位于胶片平面后方的情况。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f12.svg", width: 423.8pt)
  ],
  caption: [图 5.12：(a) 如果焦距为 $f$ 的薄透镜聚焦在某个深度 $z_(upright(f))$，那么由高斯透镜方程可知，透镜到聚焦平面的距离为 $z'_(upright(f))$。场景中深度为 $z ≠ z_(upright(f))$ 的点会在胶片平面上成像为一个圆；这里 $z$ 聚焦于胶片平面后方的 $z'$。(b) 为计算弥散圆的直径，我们可以利用相似三角形：$d_(upright(l))$（透镜直径）与 $z'$ 之比，必须等于 $d_(upright(c))$（弥散圆直径）与 $z' - z'_(upright(f))$ 之比。],
  numbering: none,
  gap: 8pt,
)

弥散圆的直径由 $z'$ 与透镜之间的锥体和胶片平面的交线给出。如果我们知道透镜的直径 $d_(upright(l))$，就可以利用相似三角形求出弥散圆的直径 $d_(upright(c))$（图 5.12(b)）：

#align(center)[$ frac(d_(upright(l)), z') = frac(d_(upright(c)), abs(z' - z'_(upright(f)))) . $]

求解 $d_(upright(c))$，得到

#align(center)[$ d_(upright(c)) = abs(frac(d_(upright(l)) (z' - z'_(upright(f))), z')) . $]

应用高斯透镜方程以场景深度来表示结果，可以求得

#align(center)[$ d_(upright(c)) = abs(frac(d_(upright(l)) f (z - z_(upright(f))), z (f + z_(upright(f))))) . $]

注意，弥散圆的直径与透镜直径成正比。透镜直径通常用透镜的 #emph[f 值]（f-number）$n$ 来表示，它将直径表示为焦距的比例，即 $d_(upright(l)) = f / n$。

图 5.13 展示了焦距为 50 毫米、光圈为 25 毫米、对焦于 $z_(upright(f)) = 1 upright(m)$ 的透镜对应的该函数曲线。注意，模糊在焦平面两侧关于深度是不对称的，且对于位于对焦平面之前的物体，其增长速度远快于位于其后的物体。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f13.svg", width: 212.0pt)
  ],
  caption: [图 5.13：焦距为 50 毫米、光圈为 25 毫米、对焦于 1 米的透镜的弥散圆直径随深度的变化曲线。],
  numbering: none,
  gap: 8pt,
)

在光线追踪器中对薄透镜建模非常简单直接：只需在透镜上选取一个点，并找到从透镜上该点出发的合适光线，使得位于对焦平面上的物体在胶片上清晰成像（图 5.14）。因此，投影相机需要两个额外的景深参数：一个设置透镜光圈的大小，另一个设置对焦距离。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f14.svg", width: 166.7pt)
  ],
  caption: [图 5.14：(a) 对于针孔相机模型，胶片平面上的每个点（实心圆）都对应一条相机光线，即穿过针孔透镜单一点（空心圆）的光线。(b) 对于具有有限光圈的相机模型，我们为每条光线在圆盘形透镜上采样一个点（实心圆）。然后计算穿过透镜中心（对应针孔模型）的光线与其与对焦平面交点之间的光线（实线）。我们知道，无论透镜采样位置如何，对焦平面上的所有物体都必须清晰成像。因此，与透镜位置采样对应的光线（虚线）由从透镜采样点出发、穿过对焦平面上所计算交点的光线给出。],
  numbering: none,
  gap: 8pt,
)

```
<<ProjectiveCamera Protected Members>>+=
Float lensRadius, focalDistance;
```

为了充分采样透镜以获得平滑的失焦模糊，通常需要为每个图像像素追踪许多条光线。图 5.15 展示了图 5.11 的风景场景，但每像素只有四个采样（图 5.11 每像素有 2048 个采样）。

#figure(
  [

  ],
  caption: [图 5.15：带景深且每像素只有四个采样的风景场景：景深采样不足，图像呈现颗粒状。#emph[（场景由 Laubwerk 提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<Modify ray for depth of field>>=
if (lensRadius > 0) {
    <<Sample point on lens>>
    <<Compute point on plane of focus>>
    <<Update ray for effect of lens>>
}
```

#raw("SampleUniformDiskConcentric()") 函数定义于 A.5.1 节，它接收 $[0 , 1)^(2)$ 中的一个 $(u , v)$ 采样位置，并将其映射到以原点 $(0 , 0)$ 为中心的二维单位圆盘上。为了将其转换为透镜上的一个点，这些坐标会按透镜半径进行缩放。#raw("CameraSample") 类在 #raw("pLens") 成员变量中提供了 $(u , v)$ 透镜采样参数。

```
<<Sample point on lens>>=
Point2f pLens = lensRadius * SampleUniformDiskConcentric(sample.pLens);
```

光线的起点就是透镜上的这个点。现在需要确定新光线的合适方向。我们知道，#emph[所有]从给定图像采样点出发、穿过透镜的光线都必须汇聚到对焦平面上的同一点。此外，我们知道穿过透镜中心的光线方向不变，因此求出合适的汇聚点只需将针孔模型的未扰动光线与对焦平面求交，然后将新光线的方向设为从透镜上的点指向该交点的向量。

对于这个简单模型，对焦平面垂直于 $z$ 轴，且光线从原点出发，因此穿过透镜中心的光线与对焦平面的求交非常简单。交点的 $t$ 值由下式给出

#align(center)[$ t = frac(f o c a l D i s t a n c e, bold(d)_(z)) . $]

```
<<Compute point on plane of focus>>=
Float ft = focalDistance / ray.d.z;
Point3f pFocus = ray(ft);
```

现在可以初始化光线了。起点设为透镜上的采样点，方向设为使光线穿过对焦平面上的点 #raw("pFocus")。

```
<<Update ray for effect of lens>>=
ray.o = Point3f(pLens.x, pLens.y, 0);
ray.d = Normalize(pFocus - ray.o);
```

为了计算薄透镜下的光线微分，片段 \<\<Update ray for effect of lens\>\> 中所用的方法被应用于在胶片平面上沿 $x$ 和 $y$ 方向偏移一个像素的光线。实现这一功能的片段 \<\<Compute #raw("OrthographicCamera") ray differentials accounting for lens\>\> 和 \<\<Compute #raw("PerspectiveCamera") ray differentials accounting for lens\>\> 在此不再列出。

== 5.3 球面相机

与扫描线或基于光栅化的渲染方法相比，光线追踪的一个优势是可以轻松采用不寻常的图像投影。在将图像采样位置映射为光线方向方面，我们拥有极大的自由度，因为渲染算法并不依赖于诸如场景中的直线总是投影为图像中的直线之类的性质。

在本节中，我们将描述一种相机模型，它围绕场景中的一个点向所有方向追踪光线，从而给出从该点可见的一切景物的视图。#raw("SphericalCamera") 支持第 3.8 节中的两种球面参数化方式，将图像中的点映射为相应的方向。图 5.16 展示了该相机配合 #emph[San Miguel] 模型的效果。

```
<<SphericalCamera Definition>>=
class SphericalCamera : public CameraBase {
  public:
    <<SphericalCamera::Mapping Definition>>
    <<SphericalCamera Public Methods>>
  private:
    <<SphericalCamera Private Members>>
};
```

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sanmiguel-equirectangular.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 等距柱状映射])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sanmiguel-equalarea.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 等面积映射])),
)
  ],
  caption: [图 5.16：使用 #raw("SphericalCamera") 渲染的 #emph[San Miguel] 场景，该相机从相机位置向所有方向追踪光线。(a) 使用等距柱状映射渲染。(b) 使用等面积映射渲染。#emph[（场景由 Guillermo M. Leal Llaguno 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("SphericalCamera") 并非派生自 #raw("ProjectiveCamera")，因为它所使用的投影是非线性的，无法由单个 $4 × 4$ 矩阵来表示。

```
<<SphericalCamera Public Methods>>=
SphericalCamera(CameraBaseParameters baseParameters, Mapping mapping)
    : CameraBase(baseParameters), mapping(mapping) {
    <<Compute minimum differentials for SphericalCamera>>
}
```

#raw("SphericalCamera") 支持的第一种映射是第 3.8.3 节中定义的等距柱状映射。在这里的实现中，$theta$ 值从图像顶部的 0 变化到图像底部的 $pi$，$phi.alt$ 值从 0 变化到 $2 pi$，从图像左侧移动到右侧。

等距柱状映射易于计算，并且具有球面上等纬度和等经度线在图像中保持直线的优点。然而，它既不保持面积，也不保持球面上曲线之间的角度（即它不是 #emph[保角的]）。这些问题在图 5.16(a) 中图像的顶部和底部尤为明显。

因此，#raw("SphericalCamera") 还支持第 3.8.3 节中的等面积映射。使用这种映射时，球面上任何有限的方向立体角都会映射到图像中相同的面积，无论它位于球面的何处。（该映射也被第 12.5.2 节所述的 #raw("ImageInfiniteLight") 使用，因此使用此相机渲染的图像可以用作光源。）等面积映射与 #raw("SphericalCamera") 配合使用的效果如图 5.16(b) 所示。

一个枚举类型用于反映应使用哪种映射。

```
<<SphericalCamera::Mapping Definition>>=
enum Mapping { EquiRectangular, EqualArea };
```

```
<<SphericalCamera Private Members>>=
Mapping mapping;
```

#raw("GenerateRay()") 方法的主要任务是应用所请求的映射，其余部分则遵循前面 #raw("GenerateRay()") 方法的做法。

```
<<SphericalCamera Method Definitions>>=
pstd::optional<CameraRay> SphericalCamera::GenerateRay(
        CameraSample sample, SampledWavelengths &lambda) const {
    <<Compute spherical camera ray direction>>
Ray ray(Point3f(0, 0, 0), dir, SampleTime(sample.time), medium);
    return CameraRay{RenderFromCamera(ray)};
}
```

使用这两种映射时，将光栅空间中的采样位置除以图像的总分辨率，即可得到 NDC 空间中的 $(u , v)$ 坐标。随后，在应用映射之后，交换 $y$ 和 $z$ 坐标，这是因为两种映射都将 $z$ 定义为“向上”方向，而在相机空间中 $y$ 才是“向上”方向。

```
<<Compute spherical camera ray direction>>=
Point2f uv(sample.pfilm.x / film.FullResolution().x,
           sample.pfilm.y / film.FullResolution().y);
Vector3f dir;
if (mapping == EquiRectangular) {
    <<Compute ray direction using equirectangular mapping>>
} else {
    <<Compute ray direction using equal-area mapping>>
}
pstd::swap(dir.y, dir.z);
```

对于等距柱状映射，将 $(u , v)$ 坐标缩放到 $(theta , phi.alt)$ 范围，并使用球坐标公式计算光线方向。

```
<<Compute ray direction using equirectangular mapping>>=
Float theta = Pi * uv[1], phi = 2 * Pi * uv[0];
dir = SphericalDirection(std::sin(theta), std::cos(theta), phi);
```

由于像素采样滤波器函数的作用，#raw("CameraSample") 的 $(u , v)$ 值可能会略微超出 $[0 , 1]^(2)$ 范围。调用 #raw("WrapEqualAreaSquare()") 处理边界条件后，再由 #raw("EqualAreaSquareToSphere()") 执行实际映射。

```
<<Compute ray direction using equal-area mapping>>=
uv = WrapEqualAreaSquare(uv);
dir = EqualAreaSquareToSphere(uv);
```

== 5.4 胶片与成像

在相机的投影或镜头系统将场景成像到胶片上之后，还需要对胶片如何测量光线进行建模，以生成渲染器输出的最终图像。本节首先概述胶片上光测量相关的辐射度量学，然后讨论如何将光谱能量转换为三刺激值颜色（通常为 RGB）。由此引出 #raw("PixelSensor") 类，它不仅对这一过程建模，还对相机通常执行的进一步处理建模。接下来，在讨论如何将胶片上的图像样本累积到最终图像的像素中之后，我们将介绍 #raw("Film") 接口及其两个实现，它们将这一模型付诸实践。

=== 5.4.1 相机测量方程

既然模拟了真实成像过程，就有必要更严谨地定义胶片或相机传感器所进行测量的辐射度量学。从镜头后端射向胶片的光线携带着来自场景的辐射亮度。因此，从胶片平面上的一点来看，存在一组辐射亮度的入射方向。离开镜头的辐射亮度分布会受到该胶片点所见的散焦模糊程度的影响——图 5.17 展示了从胶片上两个点看到的镜头辐射亮度图像。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__exit-pupil-a.jpg", width: 100%))), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__exit-pupil-b.jpg", width: 100%))),
)
  ],
  caption: [图 5.17：从胶片平面上的两个点看到的镜头上的场景图像。两幅图均来自对 #emph[San Miguel] 场景的渲染。(a) 从场景处于清晰对焦状态的一点观察；入射辐射亮度在其面积上几乎保持不变。(b) 从离焦区域中的一个像素观察，可以看到场景局部的一幅小图像，其辐射亮度可能变化得很快。],
  numbering: none,
  gap: 8pt,
)

给定入射辐射亮度函数后，就可以定义胶片平面上一点处的辐照度。若从以辐射亮度表示的辐照度定义式，即式 (4.7) 出发，就可以利用式 (4.9) 将对立体角的积分转换为对面积的积分；在这里，该面积是切于镜头后组镜片的平面上的面积 $A_(upright(e))$。由此可得胶片平面上一点 $upright(p)$ 处的辐照度：

#align(center)[$ E (upright(p)) = integral_(A_(upright(e))) L_(upright(i)) (upright(p) , upright(p)') frac(abs(cos theta cos theta'), ‖ upright(p)' - upright(p) ‖^(2)) upright(d) A_(upright(e)) . $]

图 5.18 展示了这一情况的几何关系。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f18.svg", width: 144.7pt)
  ],
  caption: [图 5.18：辐照度测量方程 (5.3) 的几何设置。当辐射亮度从切于镜头后组镜片的平面上的点 $upright(p)'$ 传播到胶片平面上的点 $upright(p)$ 时，可以对其进行测量。$z$ 是胶片平面到后组镜片切平面的轴向距离，而 $theta$ 是从 $upright(p)'$ 指向 $upright(p)$ 的向量与光轴之间的夹角。],
  numbering: none,
  gap: 8pt,
)

由于胶片平面与镜头平面平行，$theta = theta'$。此外，还可以利用这一事实：$upright(p)$ 与 $upright(p)'$ 之间的距离，等于胶片平面到镜头的轴向距离（这里记为 $z$）除以 $cos theta$。综合这些关系，可得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ E (upright(p)) = frac(1, z^(2)) integral_(A_(upright(e))) L_(upright(i)) (upright(p) , upright(p)') abs(cos^(4) theta) upright(d) A_(upright(e)) . $, text(size: 8.5pt)[( 5.3 )])

对于胶片范围相对于距离 $z$ 较大的相机，$cos^(4) theta$ 项会显著降低入射辐照度——这一因子也会造成暗角。大多数现代数码相机使用预设的校正因子来修正这一效应，从而增大传感器边缘附近的像素值。

对胶片上一点处的辐照度在快门开启时间内积分，可得到#emph[辐射曝光量]，即单位面积能量的辐射度量，$upright(J) / upright(m)^(2)$。

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ H (upright(p)) = frac(1, z^(2)) integral_(t_(0))^(t_(1)) integral_(A_(upright(e))) L_(upright(i)) (upright(p) , upright(p)' , t') abs(cos^(4) theta) upright(d) A_(upright(e)) upright(d) t' . $, text(size: 8.5pt)[( 5.4 )])

（辐射曝光量也称为#emph[注量]。）在一点处测量辐射曝光量体现了这样一点：胶片平面接收到的能量多少，部分取决于相机快门开启的时间长短。

照相胶片（或数码相机中的 CCD 或 CMOS 传感器）在一小块区域上测量辐射能。#footnote[2022 年代手机中数码相机像素的典型尺寸为每边 1.8 微米。] 采用式 (5.4)，并进一步对传感器像素面积 $A_(upright(p))$ 积分，可得

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ J = frac(1, z^(2)) integral_(A_(upright(p))) integral_(t_(0))^(t_(1)) integral_(A_(upright(e))) L_(upright(i)) (upright(p) , upright(p)' , t') abs(cos^(4) theta) upright(d) A_(upright(e)) upright(d) t' upright(d) A_(upright(p)) , $, text(size: 8.5pt)[( 5.5 )])

到达像素的焦耳数；这称为#emph[相机测量方程]。

尽管这些因素适用于本章介绍的所有相机模型，但它们仅包含在 #raw("RealisticCamera") 的实现中。原因完全出于实用考虑：大多数渲染器都不对这一效应建模，因此在较简单的相机模型中省略它，可以更容易地将 #raw("pbrt") 渲染的图像与其他系统渲染的图像进行比较。

=== 5.4.2 对传感器响应建模

传统胶片基于一种化学过程：卤化银晶体受光后会产生溴化银。卤化银主要对蓝光敏感，但可以使用多层晶体来捕获彩色图像，这些晶体层之间夹有彩色滤光片，并配有使卤化银对其他波长响应更强的染料。

现代数码相机使用 CCD 或 CMOS 传感器，其中每个像素通过将光子转化为电荷，实际上是在统计它所接收的光子数。人们已经开发出多种捕获彩色图像的方法，但其中最常见的是在每个像素上方放置彩色滤光片，使每个像素只统计通过滤光片的光子，从而测量红、绿或蓝中的一种颜色。每个像素通常还配有一个#emph[微透镜]，以增加到达传感器的光量。

对于胶片和数字传感器，都可以使用光谱响应曲线对像素处的颜色测量建模，这些曲线表征彩色滤光片或胶片的化学响应随波长的变化。这些函数的定义使得，例如，给定入射光谱分布 $s (lambda)$，像素的红色分量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r = integral s (lambda) overline(r) (lambda) upright(d) lambda . $, text(size: 8.5pt)[( 5.6 )])

数字传感器的像素通常排列成#emph[马赛克]阵列；由于人类视觉系统对绿色更敏感，绿色像素的数量分别是红色和蓝色像素的两倍。像素马赛克的一个影响是，必须使用#emph[去马赛克]算法将这些传感器像素转换为图像像素，使红、绿、蓝三个颜色分量位于同一位置。直接取由四个马赛克像素组成的像素组并原样使用其颜色值，效果并不好，因为组成该像素组的各个传感器像素位于略有不同的位置。

数字传感器的设计面临诸多挑战，其中大多数源于像素尺寸过小，而这是高分辨率图像需求带来的结果。在镜头和曝光时间给定的情况下，像素越小，接收到的光子就越少，因而越难准确测量光线。像素阵列会受到多种噪声的影响，其中#emph[散粒噪声]通常最为显著。它源于光子的离散性：所计数的光子数量会随机波动，而捕获的光子越少，这种波动的影响就越大。散粒噪声可以用泊松分布建模。

每个像素都必须接收足够多的光，才能引发必要的化学反应，或计数足够多的光子以获取准确的图像。在式 (5.5) 中，我们看到像素捕获的能量取决于入射辐射亮度、像素面积、出瞳面积和曝光时间。对于给定的相机设计，像素面积是固定的，因此增大镜头孔径面积和延长曝光时间虽然能提供更多光线，却都可能带来不希望出现的副作用。较大的孔径会减小景深，可能导致不希望出现的散焦模糊。较长的曝光时间也可能因场景中的物体运动或快门开启期间相机运动而造成模糊。因此，传感器和胶片还提供了#emph[ISO 设置]这一额外控制手段。

对于实体胶片，ISO 表示其对光的响应能力（ISO 值越高，记录图像所需的光越少）。在数码相机中，ISO 控制#emph[增益]，即从传感器读取像素值时施加的缩放系数。对于实体相机，增大增益会加剧噪声，因为初始像素测量值中的噪声会被放大。由于 #raw("pbrt") 不模拟从实体传感器读数中存在的噪声，因此可以任意设置 ISO 值来获得所需的曝光。

在 #raw("pbrt") 的传感器模型中，我们既不模拟马赛克化，也不模拟噪声，也不模拟其他效应，例如溢出效应，即某个像素受到足够强的光照后会“溢出”，并开始增大相邻像素的测量值。我们也不模拟从传感器读出图像的过程：许多相机采用#emph[卷帘快门]，依次读出各条扫描线。对于包含快速运动物体的场景，这可能产生令人意外的结果。本章末尾的练习建议以多种方式修改 #raw("pbrt")，以探索这些效应。

#raw("PixelSensor") 类实现了 #raw("pbrt") 的半理想化像素颜色测量模型。它定义在文件 #raw("film.h") 和 #raw("film.cpp") 中。#footnote[其最初实现由 Anders Langlands 和 Luca Fascione 完成，基于 Weta Digital 的 #emph[PhysLight] 系统中的传感器模型，该系统用于 Weta 的 #emph[Manuka] 渲染器。]

```
<<PixelSensor Definition>>=
class PixelSensor {
  public:
    <<PixelSensor Public Methods>>
    <<PixelSensor Public Members>>
  private:
    <<PixelSensor Private Methods>>
    <<PixelSensor Private Members>>
};
```

#raw("PixelSensor") 对传感器像素工作过程的三个组成部分进行了建模：

+ #emph[曝光控制：]这些是用户可设置的参数，用于控制图像的明暗程度。

+ #emph[RGB 响应：]#raw("PixelSensor") 使用基于实体相机传感器测量数据的光谱响应曲线，来模拟将光谱辐射亮度转换为三刺激值颜色的过程。

+ #emph[白平衡：]相机通常会处理所捕获的图像，包括根据照明颜色调整初始 RGB 值，以模拟人类视觉系统中的色适应。因此，捕获的图像在视觉上会类似于人类观察者记忆中拍照时所见到的景象。



#raw("pbrt") 包含一个真实的相机模型，以及基于投影矩阵的理想化模型。由于针孔相机的孔径面积为无穷小，我们在实现 #raw("PixelSensor") 时做了一些务实的取舍，使针孔模型渲染出的图像不至于全黑。我们将孔径大小的影响交由 #raw("Camera") 负责建模。理想化模型完全不考虑这一影响，而 #raw("RealisticCamera") 则在 \<\<Compute weighting for #raw("RealisticCamera") ray\>\> 片段中对其进行建模。随后，#raw("PixelSensor") 只考虑快门时间和 ISO 设置。这两个因素被合并为一个称为#emph[成像比]的量。

#raw("PixelSensor") 构造函数以传感器的 RGB 匹配函数——$overline(r)$、$overline(g)$ 和 $overline(b)$——以及成像比作为参数。它还接收用户为最终输出 RGB 值指定的色彩空间，以及一个照明体的光谱，该照明体规定场景中应将哪种颜色视为白色；二者共同使系统能够先将光谱能量转换为传感器测得的 RGB，再转换为输出色彩空间中的 RGB。

图 5.19 展示了模拟相机响应所带来的影响，对比了使用 XYZ 匹配函数计算初始像素颜色来渲染场景，与使用实际相机传感器的匹配函数进行渲染的结果。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__zero-day-sensor-cie1931.jpg", width: 100%)), align(center, text(size: 8pt)[(a) CIE 1931])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__zero-day-sensor-canon_eos_5d.jpg", width: 100%)), align(center, text(size: 8pt)[(b) Canon EOS 5D])),
)
  ],
  caption: [图 5.19：准确模拟相机传感器响应的影响。(a) 使用 #raw("PixelSensor") 的 XYZ 匹配函数渲染的场景。(b) 使用 Canon EOS 5D 相机的实测传感器响应曲线渲染的场景。注意，色调略偏冷——橙色较少，蓝色较多。#emph[（场景由 Beeple 提供。）]],
  numbering: none,
  gap: 8pt,
)

```
<<PixelSensor Public Methods>>=
PixelSensor(Spectrum r, Spectrum g, Spectrum b,
       const RGBColorSpace *outputColorSpace, Spectrum sensorIllum,
       Float imagingRatio, Allocator alloc)
    : r_bar(r, alloc), g_bar(g, alloc), b_bar(b, alloc),
      imagingRatio(imagingRatio) {
    <<Compute XYZ from camera RGB matrix>>
}
```

```
<<PixelSensor Private Members>>=
DenselySampledSpectrum r_bar, g_bar, b_bar;
Float imagingRatio;
```

传感器像素记录光线所用的 RGB 色彩空间，通常不同于用户为最终图像指定的 RGB 色彩空间。前者通常特定于某台相机，由其像素彩色滤光片的物理性质决定；后者通常是设备无关的色彩空间，例如 sRGB，或第 4.6.3 节介绍的其他色彩空间之一。因此，#raw("PixelSensor") 构造函数会计算一个 $3 × 3$ 矩阵，用于将其 RGB 空间转换为 XYZ。得到 XYZ 后，就很容易转换为特定的输出色彩空间。

该矩阵通过求解一个优化问题得到。优化从二十多个光谱分布开始，它们表示标准色卡中各种颜色色块的反射率。构造函数会计算这些色块在相机照明体下、相机色彩空间中的 RGB 颜色，以及它们在输出色彩空间的照明体下的 XYZ 颜色。如果分别用列向量表示这些颜色，那么就可以考虑求解如下 $3 × 3$ 矩阵 $bold(M)$ 的问题：

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ bold(M) mat(delim: "[", r_(1), r_(2), , r_(n); g_(1), g_(2), ⋯, g_(n); b_(1), b_(2), , b_(n)) ≈ mat(delim: "[", x_(1), x_(2), , x_(n); y_(1), y_(2), ⋯, y_(n); z_(1), z_(2), , z_(n)) . $, text(size: 8.5pt)[( 5.7 )])

只要反射率样本多于三个，这就是一个超定问题，可以用线性最小二乘法求解。

```
<<Compute XYZ from camera RGB matrix>>=
<<Compute rgbCamera values for training swatches>>
<<Compute xyzOutput values for training swatches>>
<<Initialize XYZFromSensorRGB using linear least squares>>
```

给定传感器的照明体，计算每个反射率样本的 RGB 系数由 #raw("ProjectReflectance()") 方法负责。

```
<<Compute rgbCamera values for training swatches>>=
Float rgbCamera[nSwatchReflectances][3];
for (int i = 0; i < nSwatchReflectances; ++i) {
    RGB rgb = ProjectReflectance<RGB>(swatchReflectances[i], sensorIllum,
                                      &r_bar, &g_bar, &b_bar);
    for (int c = 0; c < 3; ++c)
        rgbCamera[i][c] = rgb[c];
}
```

为了获得良好的结果，用于这一优化问题的光谱应当包含种类丰富且具有代表性的现实世界光谱。#raw("pbrt") 中使用的光谱基于对标准色卡的测量。#footnote[这些反射率测量数据由 Danny Pascale 提供，并经许可使用。]

```
<<PixelSensor Private Members>>+=
static constexpr int nSwatchReflectances = 24;
static Spectrum swatchReflectances[nSwatchReflectances];
```

#raw("ProjectReflectance()") 工具方法接收一个反射率的光谱分布和一个光源的光谱分布，以及三色刺激色彩空间的三个光谱匹配函数 $overline(b)_(i)$。它返回由下式给出的三元颜色系数 $c_(i)$：

#align(center)[$ c_(i) = integral r (lambda) L (lambda) overline(b)_(i) (lambda) upright(d) lambda , $]

其中 $r$ 是光谱反射率函数，$L$ 是光源的光谱分布，$overline(b)_(i)$ 是一个光谱匹配函数。假设第二个匹配函数 $overline(b)_(2)$ 大致对应于亮度或至少对应于绿色——即能引起人类视觉系统最大响应的颜色——返回的颜色三元组会按 $integral L (lambda) overline(b)_(2) (lambda) upright(d) lambda$ 进行归一化。这样，线性最小二乘拟合至少能大致根据视觉重要性对每个 RGB/XYZ 数据对进行加权。

#raw("ProjectReflectance()") 工具函数以色彩空间三元组类型作为模板参数，因此能够根据需要返回 #raw("RGB") 或 #raw("XYZ") 类型的值。其实现与 #raw("Spectrum::InnerProduct()") 的总体形式相同，在以 1 nm 间隔的波长上计算黎曼和，故此处不再列出。

```
<<PixelSensor Private Methods>>=
template <typename Triplet>
static Triplet ProjectReflectance(Spectrum r, Spectrum illum,
                                  Spectrum b1, Spectrum b2, Spectrum b3);
```

在输出色彩空间中计算 XYZ 系数的代码片段 \<\<Compute #raw("xyzOutput") values for training swatches\>\> 与 RGB 的版本大体相似，区别在于它使用输出光源和 XYZ 光谱匹配函数，并初始化 #raw("xyzOutput") 数组。因此这里也不再列出。

给定这两个颜色系数矩阵后，调用 #raw("LinearLeastSquares()") 函数即可求解式 (5.7) 中的优化问题。

```
<<Initialize XYZFromSensorRGB using linear least squares>>=
pstd::optional<SquareMatrix<3>> m =
    LinearLeastSquares(rgbCamera, xyzOutput, nSwatchReflectances);
if (!m) ErrorExit("Sensor XYZ from RGB matrix could not be solved.");
XYZFromSensorRGB = *m;
```

由于 RGB 和 XYZ 颜色是使用各自色彩空间的光源计算的，矩阵 $bold(M)$ 同时也执行了白平衡。

```
<<PixelSensor Public Members>>=
SquareMatrix<3> XYZFromSensorRGB;
```

#raw("PixelSensor") 的第二个构造函数使用 XYZ 匹配函数作为像素传感器的光谱响应曲线。若场景描述文件中未指定特定的相机传感器，则默认采用此方式。注意在这种用法下，成员变量 #raw("r_bar")、#raw("g_bar") 和 #raw("b_bar") 的命名并不准确，因为它们实际上是 $X$、$Y$ 和 $Z$。

```
<<PixelSensor Public Methods>>+=
PixelSensor(const RGBColorSpace *outputColorSpace, Spectrum sensorIllum,
       Float imagingRatio, Allocator alloc)
    : r_bar(&Spectra::X(), alloc), g_bar(&Spectra::Y(), alloc),
      b_bar(&Spectra::Z(), alloc), imagingRatio(imagingRatio) {
    <<Compute white balancing matrix for XYZ PixelSensor>>
}
```

默认情况下，#raw("PixelSensor") 转换为 XYZ 系数时不执行白平衡；该任务留给后处理完成。不过，如果用户指定了色温，白平衡则由 #raw("XYZFromSensorRGB") 矩阵处理。（否则它是单位矩阵。）计算该矩阵的 #raw("WhiteBalance()") 函数稍后将予以介绍；它接收两个色彩空间白点的色度坐标，并返回一个把前者映射到后者的矩阵。

```
<<Compute white balancing matrix for XYZ PixelSensor>>=
if (sensorIllum) {
     Point2f sourceWhite = SpectrumToXYZ(sensorIllum).xy();
     Point2f targetWhite = outputColorSpace->w;
     XYZFromSensorRGB = WhiteBalance(sourceWhite, targetWhite);
}
```

#raw("PixelSensor") 提供的主要功能是 #raw("ToSensorRGB()") 方法，它将 #raw("SampledSpectrum") 中的点采样光谱分布 $L (lambda_(i))$ 转换为传感器色彩空间中的 RGB 系数。它通过对传感器响应积分（式 (5.6)）进行蒙特卡洛求值来实现，得到的估计量形如

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r ≈ frac(1, n) sum_(i)^(n) frac(L (lambda_(i)) overline(r) (lambda_(i)), p (lambda_(i))) , $, text(size: 8.5pt)[( 5.8 )])

其中 $n$ 等于 #raw("NSpectrumSamples")。相应的概率密度函数值可从 #raw("SampledWavelengths") 获得，对波长求和以及除以 $n$ 的操作则通过 #raw("SampledSpectrum::Average()") 处理。这些系数再乘以成像比例，即完成转换。

```
<<PixelSensor Public Methods>>+=
RGB ToSensorRGB(SampledSpectrum L,
                const SampledWavelengths &lambda) const {
    L = SafeDiv(L, lambda.PDF());
    return imagingRatio *
        RGB((r_bar.Sample(lambda) * L).Average(),
            (g_bar.Sample(lambda) * L).Average(),
            (b_bar.Sample(lambda) * L).Average());
}
```

==== 色适应与白平衡

人类视觉系统的一个显著特性是：即使在不同光照条件下，物体的颜色通常看起来仍然相同；这一效应称为#emph[色适应]（chromatic adaptation）。相机也执行类似的功能，使照片能够捕捉到拍摄者记忆中所看到的颜色；在这一语境下，该过程称为#emph[白平衡]（white balancing）。

#raw("pbrt") 提供了一个 #raw("WhiteBalance()") 函数，实现了一种称为 #emph[von Kries 变换]的白平衡算法。它接收两个色度坐标：一个是光照的色度，另一个是白色的色度。（回顾 4.6.3 节中关于为什么白色通常不是恒定光谱、而是被定义为人类感知为白色的颜色的讨论。）它返回一个 $3 × 3$ 矩阵，对 XYZ 颜色执行相应的白平衡操作。

```
<<White Balance Definitions>>=
SquareMatrix<3> WhiteBalance(Point2f srcWhite, Point2f targetWhite) {
    <<Find LMS coefficients for source and target white>>
    <<Return white balancing matrix for source and target white>>
}
```

基于 von Kries 变换的白平衡是在 #emph[LMS] 色彩空间中进行的；LMS 是一种色彩空间，其中三个匹配函数的响应度被设定为与人眼中三种视锥细胞相匹配。在 LMS 空间中执行白平衡，我们可以模拟调节人眼中各类视锥细胞贡献的效果，这被认为是人类实现色适应的方式。在计算出与给定色度坐标对应的归一化 XYZ 颜色之后，即可使用 #raw("LMSFromXYZ") 矩阵将 XYZ 变换到 LMS。

```
<<Find LMS coefficients for source and target white>>=
XYZ srcXYZ = XYZ::FromxyY(srcWhite), dstXYZ = XYZ::FromxyY(targetWhite);
auto srcLMS = LMSFromXYZ * srcXYZ, dstLMS = LMSFromXYZ * dstXYZ;
```

用于在 LMS 与 XYZ 之间转换的 $3 × 3$ 矩阵以常量的形式提供。

```
<<Color Space Constants>>=
extern const SquareMatrix<3> LMSFromXYZ, XYZFromLMS;
```

给定 LMS 空间中的一个颜色，白平衡通过除以场景光源的颜色、再乘以目标光源的颜色来完成，后者可以用一个对角矩阵表示。作用于 XYZ 颜色的完整白平衡矩阵可由此直接得出。

```
<<Return white balancing matrix for source and target white>>=
SquareMatrix<3> LMScorrect = SquareMatrix<3>::Diag(
    dstLMS[0] / srcLMS[0], dstLMS[1] / srcLMS[1], dstLMS[2] / srcLMS[2]);
return XYZFromLMS * LMScorrect * LMSFromXYZ;
```

图 5.20 展示了一幅使用偏黄色光源渲染的图像，以及使用该光源色度进行白平衡后的图像。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__staircase-orig.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 黄色光源场景])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__staircase-wb.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 白平衡后的图像])),
)
  ],
  caption: [图 5.20：白平衡的效果。(a) 使用与白炽灯泡光谱分布相近的黄色光源渲染的场景图像。(b) 使用 3000 K 色温进行白平衡后的图像。由于色适应，该图像比 (a) 更接近人类观察者观看此场景时的感知。#emph[（场景由 Blend Swap 的 Wig42 提供，经 Benedikt Bitterli 转载。）]],
  numbering: none,
  gap: 8pt,
)

==== 传感器响应的采样

由于 #raw("PixelSensor") 所使用的传感器响应函数描述了传感器对辐射亮度随波长的依赖响应，因此在对光线携带的光波长进行采样时，至少应近似地考虑它们的变化。最起码，绝不应选择所有响应函数均为零的波长，因为该波长对最终图像没有任何贡献。更一般地说，根据传感器响应函数进行重要性采样是可取的，因为它有可能降低式 (5.8) 估计中的误差。

然而，选择用于采样的分布颇具挑战性，因为目标是使人类感知到的误差最小化，而非严格最小化数值误差。图 5.21(a) 展示了 CIE $Y$ 匹配函数以及 $X$、$Y$ 和 $Z$ 匹配函数之和的曲线，两者都可以使用。实践中，仅按 $Y$ 采样会产生过多的色彩噪声，而按三个匹配函数之和采样则会把过多样本分配给 400 nm 到 500 nm 之间在视觉上相对不重要的波长。

一个能够平衡这些考量、并且对可见光波长采样效果良好的参数化概率密度函数为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ p_(upright(v)) (lambda) = (integral_(lambda_(upright("min")))^(lambda_(upright("max"))) f (lambda) upright(d) lambda)^(-1) f (lambda) , $, text(size: 8.5pt)[( 5.9 )])

其中

#align(center)[$ f (lambda) = frac(1, cosh^(2) (A (lambda - B))) , $]

$A = 0.0072 upright(n) upright(m)^(-1)$，且 $B = 538 upright("nm")$。图 5.21(b) 展示了 $p_(upright(v)) (lambda)$ 的曲线。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f21.svg", width: 393.4pt)
  ],
  caption: [图 5.21：(a) 对应于 CIE $Y$ 匹配函数以及 $X$、$Y$ 和 $Z$ 匹配函数之和的归一化 PDF 曲线。(b) 式 (5.9) 中参数化分布 $p_(upright(v)) (lambda)$ 的曲线。],
  numbering: none,
  gap: 8pt,
)

我们的实现对从 $360 upright("nm")$ 到 $830 upright("nm")$ 的波长范围进行采样。将 $f$ 转换为概率密度函数的归一化常数是预先计算好的。

```
<<Sampling Inline Functions>>+=
Float VisibleWavelengthsPDF(Float lambda) {
    if (lambda < 360 || lambda > 830)
        return 0;
    return 0.0039398042f / Sqr(std::cosh(0.0072f * (lambda - 538)));
}
```

该概率密度函数可以用逆变换法采样；其结果实现在 #raw("SampleVisibleWavelengths()") 中。

```
<<Sampling Inline Functions>>+=
Float SampleVisibleWavelengths(Float u) {
    return 538 - 138.888889f * std::atanh(0.85691062f - 1.82750197f * u);
}
```

现在我们可以在 #raw("SampledWavelengths") 类中实现另一种采样方法 #raw("SampleVisible()")，它使用了这一技术。

```
<<SampledWavelengths Public Methods>>+=
static SampledWavelengths SampleVisible(Float u) {
    SampledWavelengths swl;
    for (int i = 0; i < NSpectrumSamples; ++i) {
        <<Compute up for
i






th wavelength sample>>
        swl.lambda[i] = SampleVisibleWavelengths(up);
        swl.pdf[i] = VisibleWavelengthsPDF(swl.lambda[i]);
    }
    return swl;
}
```

与 #raw("SampledWavelengths::SampleUniform()") 类似，#raw("SampleVisible()") 使用单个随机样本生成所有波长样本。它采用了一种略有不同的方法：在采样每个波长之前，先在 $[0 , 1)$ 样本空间中均匀步进。

```
<<Compute up for i th wavelength sample>>=
Float up = u + Float(i) / NSpectrumSamples;
if (up > 1)
    up -= 1;
```

用这种分布代替均匀分布进行采样是值得的。图 5.22 展示了同一场景的两幅图像，一幅使用均匀波长样本渲染，另一幅使用 #raw("SampleVisible()") 渲染。颜色噪声大幅减少，而运行时间仅增加 1%。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__lte-orb-wavelength-uniform.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 均匀采样])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__lte-orb-wavelength-visible.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 重要性采样])),
)
  ],
  caption: [图 5.22：(a) 场景以每像素 4 个样本渲染，每个样本含 4 个波长样本，在可见范围内均匀采样。(b) 以相同的采样率渲染，但改用 #raw("SampledWavelengths::SampleVisible()") 对波长进行采样。这幅图像的颜色噪声明显更少，而额外计算的开销可以忽略不计。#emph[（模型由 Yasutoshi Mori 提供。）]],
  numbering: none,
  gap: 8pt,
)

=== 5.4.3 图像样本的滤波

#raw("Film") 实现的主要职责是聚合每个像素处的多个光谱样本，以计算该像素的最终值。在物理相机中，每个像素对一个小面积上的光进行积分。其响应在该面积上可能存在取决于传感器物理设计的空间变化。在第 8 章中，我们将从信号处理的角度考察这一操作，并会看到图像函数的采样位置以及这些样本的加权方式会显著影响最终图像的质量。

在讨论这些细节之前，我们暂且假设使用某个滤波函数 $f$ 来定义每个图像像素周围传感器响应的空间变化。这些滤波函数迅速趋于零，体现了像素只对胶片上靠近它的光作出响应这一事实。它们还编码了像素响应中任何进一步的空间变化。采用这种方法，如果我们有一个图像函数 $r (x , y)$ 给出胶片上任意位置处的红色（例如，用传感器响应函数 $overline(r) (lambda)$ 通过式 (5.6) 测得），那么位置 $(x , y)$ 处滤波后的红色值 $r_(upright(f))$ 由下式给出

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(upright(f)) (x , y) = integral f (x - x' , y - y') r (x' , y') upright(d) x' upright(d) y' , $, text(size: 8.5pt)[( 5.10 )])

其中假设滤波函数 $f$ 的积分等于 1。

与往常一样，我们将使用图像函数的点样本来估计这个积分。估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(upright(f)) (x , y) ≈ frac(1, n) sum_(i)^(n) frac(f (x - x_(i) , y - y_(i)) r (x_(i) , y_(i)), p (x_(i) , y_(i))) . $, text(size: 8.5pt)[( 5.11 )])

图形学中已有两种方法用于对被积函数采样。第一种方法在 #raw("pbrt") 的前三个版本中都被使用过，即对图像均匀采样。此时每个图像样本可能对多个像素的最终值有贡献，具体取决于所用滤波函数的范围。这种方法给出的估计量为

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(upright(f)) (x , y) ≈ frac(A, n) sum_(i)^(n) f (x - x_(i) , y - y_(i)) r (x_(i) , y_(i)) , $, text(size: 8.5pt)[( 5.12 )])

其中 $A$ 是胶片面积。图 5.23 展示了这种方法；它显示了位于 $(x , y)$ 处的一个像素，其像素滤波器在 $x$ 方向上的范围为 #raw("radius.x")，在 $y$ 方向上的范围为 #raw("radius.y")。位于滤波器范围所围成的盒子内 $(x_(i) , y_(i))$ 处的所有样本都可能对该像素的值有贡献，具体取决于滤波函数在 $f (x - x_(i) , y - y_(i))$ 处的值。

#figure(
  [
#image("/figures/Cameras_and_Film__pha05f23.svg", width: 144.3pt)
  ],
  caption: [图 5.23：2D 图像滤波。为了计算位于 $(x , y)$ 处、以实心圆标记的像素的滤波值，需要考虑 $(x , y)$ 周围范围为 #raw("radius.x") 和 #raw("radius.y") 的盒子内的所有图像样本。每个图像样本 $(x_(i) , y_(i))$（以空心圆表示）都由 2D 滤波函数 $f (x - x_(i) , y - y_(i))$ 加权。所有样本的加权平均值即为该像素的最终值。],
  numbering: none,
  gap: 8pt,
)

虽然式 (5.12) 给出了像素值的无偏估计，但滤波函数的变化会导致估计的方差。考虑图像函数为常数 $r$ 的情形：此时我们期望得到的图像像素都恰好等于 $r$。然而，滤波值之和 $f (x - x_(i) , y - y_(i))$ 一般并不等于 1：它只是在期望意义上等于 1。因此，即使在这种简单的情形下，图像也会包含噪声。如果改用另一种估计量

#align(center)[$ r_(upright(f)) (x , y) ≈ frac(sum_(i) f (x - x_(i) , y - y_(i)) r (x_(i) , y_(i)), sum_(i) f (x - x_(i) , y - y_(i))) $]

则可以消除该方差，代价是引入少量偏差。（这就是#emph[加权重要性采样]蒙特卡洛估计量。）在实践中，这种权衡是值得的。

式 (5.10) 也可以在每个像素处独立地进行估计。这正是本版本的 #raw("pbrt") 所采用的方法。在这种情况下，值得使用基于滤波函数的分布对胶片上的点进行采样。这种方法被称为#emph[滤波重要性采样]。采用该方法，滤波器的空间变化完全通过像素样本位置的分布来体现，而不是根据滤波器的值对每个样本的贡献进行缩放。

若 $p ∝ f$，则这两个因子在式 (5.11) 中相互抵消，剩下的就是按比例常数缩放的 $r (x_(i) , y_(i))$ 样本值的平均值。然而，这里我们必须处理（在渲染中少见的）积分可能为负的情形：正如我们将在第 8 章看到的，部分为负的滤波函数可能比非负的滤波函数给出更好的结果。此时我们有 $p ∝ abs(f)$，于是得到

#align(center)[$ r_(upright(f)) (x , y) ≈ (integral abs(f (x' , y')) upright(d) x' upright(d) y') (frac(1, n) sum_(i)^(n) upright("sign") (f (x - x_(i) , y - y_(i))) r (x_(i) , y_(i))) , $]

其中 $upright("sign") (x)$ 在 $x > 0$ 时为 1，在它为 0 时为 0，否则为 $-1$。然而，这个估计量存在与式 (5.12) 相同的问题：即使函数 $r$ 为常数，估计值仍会有方差，其大小取决于 $upright("sign")$ 次函数求值中有多少得到 1、有多少得到 $-1$。

因此，本版本的 #raw("pbrt") 继续使用加权重要性采样估计量，按如下方式计算像素值

#grid(columns: (1fr, 4.5em), align: (center + horizon, right + horizon), $ r_(upright(f)) (x , y) ≈ frac(sum_(i) w (x - x_(i) , y - y_(i)) r (x_(i) , y_(i)), sum_(i) w (x - x_(i) , y - y_(i))) $, text(size: 8.5pt)[( 5.13 )])

其中 $w (x , y) = f (x , y) / p (x , y)$。

这两种方法中的第一种有一个优点：每个图像样本可以对多个像素的最终滤波值作出贡献。这有利于渲染效率，因为计算某个图像样本辐照亮度所涉及的全部计算都可以用来提高多个像素的精度。然而，使用为其他像素生成的样本并不总是有益的：第 8 章中实现的一些样本生成算法会精心布置样本的位置，以确保对单个像素采样域的良好覆盖。如果混入来自其他像素的样本，某个像素的完整样本集可能不再具有同样的结构，进而可能增大误差。由于不在像素之间共享样本，滤波重要性采样不存在这个问题。

滤波器重要性采样还有其他优势。它使并行渲染更容易：如果渲染器采用不同线程处理不同像素的方式进行并行化，就绝不会出现多个线程需要同时修改同一个像素值的情况。最后一个优势是，如果由于被积函数采样不充分而出现方差尖峰，导致某些样本比其他样本亮得多，那么这些样本只会对单个像素产生贡献，而不会扩散到多个像素。修复由此产生的单像素伪影，要比修复一整片受此类样本影响的相邻像素更容易。

=== 5.4.4 胶片接口

有了传感器响应和像素样本滤波的基础，我们就可以介绍#raw("Film")接口。它定义在文件#raw("base/film.h")中。

```
<<Film Definition>>=
class Film : public TaggedPointer<RGBFilm, GBufferFilm, SpectralFilm> {
  public:
    <<Film Interface>>
};
```

#raw("SpectralFilm")（这里不作介绍）用于记录指定波长范围内的光谱图像，该范围被离散为若干互不重叠的区间。有关#raw("SpectralFilm")用法的更多信息，请参阅#raw("pbrt")文件格式的文档。

可以通过两种方式向胶片提供样本。第一种是由#raw("Sampler")在胶片上选择点，再由#raw("Integrator")估计这些点处的辐射亮度。这些样本通过#raw("AddSample()")方法提供给#raw("Film")，该方法接受以下参数：

- 样本的像素坐标，#raw("pFilm")。

- 样本的光谱辐射亮度，#raw("L")。

- 样本的波长，#raw("lambda")。

- 一个可选的#raw("VisibleSurface")，用于描述沿该样本的相机光线遇到的第一个可见点处的几何信息。

- 用于计算式 (5.13) 的样本权重，由#raw("Filter::Sample()")返回。



#raw("Film")的实现可以假定，不会有多个线程以相同的#raw("pFilm")位置并发调用#raw("AddSample()")（但应假定多个线程会以不同的位置并发调用它）。因此，除非要修改某些并非某个像素独有的数据，否则在该方法的实现中无需考虑互斥。

```
<<Film Interface>>=
void AddSample(Point2i pFilm, SampledSpectrum L,
    const SampledWavelengths &lambda,
    const VisibleSurface *visibleSurface, Float weight);
```

#raw("Film")接口还包含一个方法，用于返回所有可能生成的样本的包围盒。请注意，在像素滤波器的覆盖范围大于一个像素的常见情况下，这与图像像素的包围盒不同。

```
<<Film Interface>>+=
Bounds2f SampleBounds() const;
```

#raw("VisibleSurface")保存了表面上某一点的各种信息。

```
<<VisibleSurface Definition>>=
class VisibleSurface {
public:
    <<VisibleSurface Public Methods>>
    <<VisibleSurface Public Members>>
};
```

除了点、法线、着色法线和时间之外，#raw("VisibleSurface")还存储每个像素处深度的偏导数$∂ z / ∂ x$和$∂ z / ∂ y$，其中$x$和$y$位于光栅空间，而$z$位于相机空间。这些值在图像降噪算法中很有用，因为它们可以用于检验相邻像素中的表面是否共面。表面反照率是在均匀照明下表面所反射光的光谱分布；在降噪之前，这一量有助于将纹理与照明分离开来。

```
<<VisibleSurface Public Members>>=
Point3f p;
Normal3f n, ns;
Point2f uv;
Float time = 0;
Vector3f dpdx, dpdy;
SampledSpectrum albedo;
```

这里不列出#raw("VisibleSurface")的构造函数，因为它的主要作用是把#raw("SurfaceInteraction")中的适当值复制到其成员变量中。

```
<<VisibleSurface Public Methods>>=
VisibleSurface(const SurfaceInteraction &si, SampledSpectrum albedo,
               const SampledWavelengths &lambda);
```

#raw("set")成员变量表示是否已初始化#raw("VisibleSurface")。

```
<<VisibleSurface Public Members>>+=
bool set = false;
```

```
<<VisibleSurface Public Methods>>+=
operator bool() const { return set; }
```

#raw("Film")的实现可以通过#raw("UsesVisibleSurface()")表明它们是否使用传递给其#raw("AddSample()")方法的#raw("VisibleSurface *")。提供这一信息后，如果不会使用#raw("VisibleSurface")，积分器就可以省去初始化它的开销。

```
<<Film Interface>>+=
bool UsesVisibleSurface() const;
```

从光源开始采样路径的光传输算法（例如双向路径）需要能够将贡献“溅射”到任意像素。最终像素值不再是对各个溅射贡献求加权平均，而是直接将它们相加。一般来说，某个像素周围的溅射越多，该像素就越亮。#raw("AddSplat()")将所提供的值溅射到图像中的给定位置。

与#raw("AddSample()")不同，多个线程可能并发调用此方法，并最终更新同一个像素。因此，#raw("Film")在实现此方法时必须采用某种形式的互斥机制，或者使用原子操作。

```
<<Film Interface>>+=
void AddSplat(Point2f p, SampledSpectrum v,
              const SampledWavelengths &lambda);
```

#raw("Film")的实现还必须提供一个#raw("SampleWavelengths()")方法，用于从胶片传感器有响应的波长范围内采样（例如使用#raw("SampledWavelengths::SampleVisible()")）。

```
<<Film Interface>>+=
SampledWavelengths SampleWavelengths(Float u) const;
```

此外，它们还必须提供若干方法，给出图像的范围以及传感器对角线的长度，长度以米为单位。

```
<<Film Interface>>+=
Point2i FullResolution() const;
Bounds2i PixelBounds() const;
Float Diagonal() const;
```

调用#raw("Film::WriteImage()")方法会指示胶片执行生成最终图像并将其存入文件所需的处理。除了相机变换之外，该方法还接受一个缩放因子，该因子会应用于提供给#raw("AddSplat()")方法的样本。

```
<<Film Interface>>+=
void WriteImage(ImageMetadata metadata, Float splatScale = 1);
```

#raw("ToOutputRGB()")方法使调用者能够针对给定的光谱辐射亮度样本，求出应用#raw("PixelSensor")的模型、进行白平衡并转换到输出色彩空间后所得到的输出 RGB 值。（在线版中包含的#raw("SPPMIntegrator")会使用该方法；由于其自身的要求，它会自行维护最终图像，而不使用#raw("Film")的实现。）

```
<<Film Interface>>+=
RGB ToOutputRGB(SampledSpectrum L, const SampledWavelengths &lambda) const;
```

调用者还可以请求返回整幅图像，或获取单个像素的 RGB 值。后一种方法用于在渲染过程中显示尚未完成的图像。

```
<<Film Interface>>+=
Image GetImage(ImageMetadata *metadata, Float splatScale = 1);
RGB GetPixelRGB(Point2i p, Float splatScale = 1) const;
```

最后，#raw("Film")的实现还必须提供对若干其他值的访问，以供系统的其他部分使用。

```
<<Film Interface>>+=
Filter GetFilter() const;
const PixelSensor *GetPixelSensor() const;
std::string GetFilename() const;
```

=== 5.4.5 胶片的通用功能

正如我们为#raw("Camera")的实现编写了#raw("CameraBase")一样，我们还编写了一个#raw("FilmBase")类，供#raw("Film")的实现继承。它汇集了常用的成员变量，并能够提供#raw("Film")接口所要求的若干方法。

```
<<FilmBase Definition>>=
class FilmBase {
  public:
    <<FilmBase Public Methods>>
  protected:
    <<FilmBase Protected Members>>
};
```

#raw("FilmBase")的构造函数接受多个值：图像以像素计的总分辨率；一个可用于指定完整图像某个子集的包围盒；一个滤波函数；一个#raw("PixelSensor")；胶片物理区域对角线的长度；以及输出图像的文件名。为缩短后续构造函数的参数列表，这些值都被封装在一个小型结构中。

```
<<FilmBaseParameters Definition>>=
struct FilmBaseParameters {
    Point2i fullResolution;
    Bounds2i pixelBounds;
    Filter filter;
    Float diagonal;
    const PixelSensor *sensor;
    std::string filename;
};
```

随后，#raw("FilmBase")的构造函数只需从参数结构中复制各项值，并将胶片对角线长度从毫米（场景描述文件中指定的单位）转换为米，米是#raw("pbrt")中用于度量距离的单位。

```
<<FilmBase Public Methods>>=
FilmBase(FilmBaseParameters p)
    : fullResolution(p.fullResolution), pixelBounds(p.pixelBounds),
      filter(p.filter), diagonal(p.diagonal * .001f), sensor(p.sensor),
      filename(p.filename) {
}
```

```
<<FilmBase Protected Members>>=
Point2i fullResolution;
Bounds2i pixelBounds;
Filter filter;
Float diagonal;
const PixelSensor *sensor;
std::string filename;
```

有了这些值，就可以直接实现#raw("Film")接口所要求的许多方法。

```
<<FilmBase Public Methods>>+=
Point2i FullResolution() const { return fullResolution; }
Bounds2i PixelBounds() const { return pixelBounds; }
Float Diagonal() const { return diagonal; }
Filter GetFilter() const { return filter; }
const PixelSensor *GetPixelSensor() const { return sensor; }
std::string GetFilename() const { return filename; }
```

#raw("SampleWavelengths()")的实现按照式 (5.9) 中的分布进行采样。

```
<<FilmBase Public Methods>>+=
SampledWavelengths SampleWavelengths(Float u) const {
    return SampledWavelengths::SampleVisible(u);
}
```

在已知#raw("Filter")的情况下，#raw("Film::SampleBounds()")方法也很容易实现。计算样本边界时，既要按滤波器半径向外扩展，也要考虑#raw("pbrt")所采用的像素坐标约定带来的半像素偏移；第 8.1.4 节对此有更详细的说明。

```
<<FilmBase Method Definitions>>=
Bounds2f FilmBase::SampleBounds() const {
    Vector2f radius = filter.Radius();
    return Bounds2f(pixelBounds.pMin - radius + Vector2f(0.5f, 0.5f),
                    pixelBounds.pMax + radius - Vector2f(0.5f, 0.5f));
}
```

=== 5.4.6 RGBFilm

#raw("RGBFilm") 记录以 RGB 颜色表示的图像。

```
<<RGBFilm Definition>>=
class RGBFilm : public FilmBase {
  public:
    <<RGBFilm Public Methods>>
  private:
    <<RGBFilm::Pixel Definition>>
    <<RGBFilm Private Members>>
};
```

除了传递给 #raw("FilmBase") 的那些参数之外，#raw("RGBFilm") 还接受一个用于输出图像的色彩空间、一个允许指定 RGB 颜色分量最大值的参数，以及一个控制输出图像中浮点精度的参数。

```
<<RGBFilm Method Definitions>>=
RGBFilm::RGBFilm(FilmBaseParameters p, const RGBColorSpace *colorSpace,
                 Float maxComponentValue, bool writeFP16, Allocator alloc)
    : FilmBase(p), pixels(p.pixelBounds, alloc), colorSpace(colorSpace),
      maxComponentValue(maxComponentValue), writeFP16(writeFP16) {
    filterIntegral = filter.Integral();
    <<Compute outputRGBFromSensorRGB matrix>>
}
```

滤波器函数的积分对于归一化通过 #raw("AddSplat()") 提供的样本所使用的滤波器值很有用，因此它被缓存在一个成员变量中。

```
<<RGBFilm Private Members>>=
const RGBColorSpace *colorSpace;
Float maxComponentValue;
bool writeFP16;
Float filterIntegral;
```

最终图像的色彩空间由用户指定的 #raw("RGBColorSpace") 给出，它很可能与传感器的 RGB 色彩空间不同。因此构造函数会计算一个 $3 × 3$ 矩阵，用于将传感器 RGB 值变换到输出色彩空间。

```
<<Compute outputRGBFromSensorRGB matrix>>=
outputRGBFromSensorRGB = colorSpace->RGBFromXYZ *
    sensor->XYZFromSensorRGB;
```

```
<<RGBFilm Private Members>>+=
SquareMatrix<3> outputRGBFromSensorRGB;
```

给定（可能经过裁剪的）图像的像素分辨率，构造函数会分配一个由 #raw("Pixel") 结构组成的二维数组，每个像素对应一个。像素贡献的加权累加和用 #raw("rgbSum") 成员变量中的 RGB 颜色表示。#raw("weightSum") 保存该像素各样本贡献的滤波器权重值之和。它们分别对应于式 (5.13) 中的分子和分母。最后，#raw("rgbSplat") 保存样本 splat 的（未加权的）累加和。

所有这些量都使用双精度浮点数。单精度的 #raw("float") 几乎总是足够的，但当用于以高样本数渲染的参考图像时，其精度可能不足以准确存储相应的累加和。虽然这种误差很少在视觉上明显可见，但它会给用于评估蒙特卡洛采样算法误差的参考图像带来问题。

图 5.24 展示了这个问题的一个例子。我们使用每个像素 400 万个样本渲染了一幅测试场景的参考图像，#raw("RGBFilm") 像素值分别使用 32 位和 64 位浮点数。然后我们绘制了均方误差（MSE）随样本数变化的曲线。对于无偏的蒙特卡洛估计量，MSE 与所取样本数的关系为 $O (1 / n)$ $n$；在对数-对数坐标图上，它应该是一条斜率为 $-1$ 的直线。然而，我们可以看到，对于使用 32 位浮点参考图像的 $n > 1000$，MSE 的下降似乎趋于平缓——更多的样本似乎并不能降低误差。而使用 64 位浮点数时，曲线保持了预期的走势。

#figure(
  [
#image("/figures/Cameras_and_Film__float-vs-double-reference.svg", width: 369.8pt)
  ],
  caption: [图 5.24：均方误差随样本数的变化。使用无偏蒙特卡洛估计量渲染场景时，我们期望 MSE 与样本数 $n$ 的关系为 $O (1 / n)$。在对数-对数坐标图上，这一速率对应于一条斜率为 $-1$ 的直线。对于这里考虑的测试场景，可以看到，若参考图像使用 32 位的 #raw("float")，在大约 1,000 个样本之后，报告的误差就会不准确地停止下降。],
  numbering: none,
  gap: 8pt,
)

```
<<RGBFilm::Pixel Definition>>=
struct Pixel {
    double rgbSum[3] = {0., 0., 0.};
    double weightSum = 0.;
    AtomicDouble rgbSplat[3];
};
```

```
<<RGBFilm Private Members>>+=
Array2D<Pixel> pixels;
```

#raw("RGBFilm") 不使用传递给 #raw("AddSample()") 的 #raw("VisibleSurface *")。

```
<<RGBFilm Public Methods>>=
bool UsesVisibleSurface() const { return false; }
```

#raw("AddSample()") 在更新点 #raw("pFilm") 对应的 #raw("Pixel") 之前，会先将光谱辐射亮度转换为传感器 RGB。

```
<<RGBFilm Public Methods>>+=
void AddSample(Point2i pFilm, SampledSpectrum L,
       const SampledWavelengths &lambda,
       const VisibleSurface *, Float weight) {
    <<Convert sample radiance to PixelSensor RGB>>
    <<Optionally clamp sensor RGB value>>
    <<Update pixel values with filtered sample contribution>>
}
```

辐射亮度值首先由传感器转换为 RGB。

```
<<Convert sample radiance to PixelSensor RGB>>=
RGB rgb = sensor->ToSensorRGB(L, lambda);
```

使用蒙特卡洛积分渲染的图像，在所使用的采样分布与被积函数匹配不佳的像素处，可能出现明亮的噪声尖峰：此时在蒙特卡洛估计量中计算 $f (x) / p (x)$ 时，$f (x)$ 非常大而 $p (x)$ 非常小。（这类像素俗称“萤火虫”。）要为该像素得到准确的估计，可能需要许多额外的样本。

一种广泛使用的减轻萤火虫影响的技术是将所有样本贡献钳制到某个最大值。这样做会引入误差：能量丢失，图像不再是真实图像的无偏估计。然而，当渲染图像的美观性比其数学正确性更重要时，这可以是一种有用的补救手段。图 5.25 展示了其使用的一个例子。

#figure(
  [
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8pt,
  row-gutter: 8pt,
  align: bottom,
  stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sportscar-noclamp.jpg", width: 100%)), align(center, text(size: 8pt)[(a) 正常渲染])), stack(dir: ttb, spacing: 4pt, align(center, image("/figures/Cameras_and_Film__sportscar-clamp.jpg", width: 100%)), align(center, text(size: 8pt)[(b) 使用钳制])),
)
  ],
  caption: [图 5.25：某些像素具有高方差的图像。该场景由于难以采样的光传输路径偶尔会与太阳相交，导致像素出现方差尖峰。(a) 正常渲染的图像。(b) 使用钳制渲染的图像，其中像素样本的 RGB 值被钳制为不超过 10。钳制后的图像看起来好得多，但代价是损失了一些能量。#emph[（模型由 Yasutoshi Mori 提供。）]],
  numbering: none,
  gap: 8pt,
)

#raw("RGBFilm") 的 #raw("maxComponentValue") 参数可以设置为一个用于钳制的阈值。其默认值为无穷大，即不执行钳制。

```
<<Optionally clamp sensor RGB value>>=
Float m = std::max({rgb.r, rgb.g, rgb.b});
if (m > maxComponentValue)
    rgb *= maxComponentValue / m;
```

给定可能经过钳制的 RGB 值，即可通过将其贡献累加到式 (5.13) 的分子和分母的运行和中来更新其所在的像素。

```
<<Update pixel values with filtered sample contribution>>=
Pixel &pixel = pixels[pFilm];
for (int c = 0; c < 3; ++c)
    pixel.rgbSum[c] += weight * rgb[c];
pixel.weightSum += weight;
```

#raw("AddSplat()") 方法首先复用 #raw("AddSample()") 的前两个片段，将提供的辐射亮度 #raw("L") 转换为 RGB 值。

```
<<RGBFilm Method Definitions>>+=
void RGBFilm::AddSplat(Point2f p, SampledSpectrum L,
                       const SampledWavelengths &lambda) {
    <<Convert sample radiance to PixelSensor RGB>>
    <<Optionally clamp sensor RGB value>>
    <<Compute bounds of affected pixels for splat, splatBounds>>
    for (Point2i pi : splatBounds) {
        <<Evaluate filter at pi and add splat contribution>>
    }
}
```

由于 splat 的贡献并非来自像素样本，而是场景中被投影到胶片平面上的点，因此有必要考虑它们对多个像素的贡献，因为每个像素的重建滤波器通常会延伸到包含来自邻近像素的贡献。

首先，利用滤波器的半径求出可能受影响的像素的包围盒。参见 8.1.4 节，其中解释了在 #raw("pbrt") 中对像素进行索引的约定，尤其是这里在像素坐标上加上 $(0.5 , 0.5)$ 的原因。

```
<<Compute bounds of affected pixels for splat, splatBounds>>=
Point2f pDiscrete = p + Vector2f(0.5, 0.5);
Vector2f radius = filter.Radius();
Bounds2i splatBounds(Point2i(Floor(pDiscrete - radius)),
                     Point2i(Floor(pDiscrete + radius)) + Vector2i(1, 1));
splatBounds = Intersect(splatBounds, pixelBounds);
```

如果滤波器权重非零，则累加 splat 的加权贡献。与 #raw("AddSample()") 不同，这里不维护滤波器权重之和；归一化稍后按照式 (5.10) 使用滤波器的积分来处理。

```
<<Evaluate filter at pi and add splat contribution>>=
Float wt = filter.Evaluate(Point2f(p - pi - Vector2f(0.5, 0.5)));
if (wt != 0) {
    Pixel &pixel = pixels[pi];
    for (int i = 0; i < 3; ++i)
        pixel.rgbSplat[i].Add(wt * rgb[i]);
}
```

#raw("GetPixelRGB()") 返回给定像素在 #raw("RGBFilm") 输出色彩空间中的最终 #raw("RGB") 值。

```
<<RGBFilm Public Methods>>+=
RGB GetPixelRGB(Point2i p, Float splatScale = 1) const {
    const Pixel &pixel = pixels[p];
    RGB rgb(pixel.rgbSum[0], pixel.rgbSum[1], pixel.rgbSum[2]);
    <<Normalize rgb with weight sum>>
    <<Add splat value at pixel>>
    <<Convert rgb to output RGB color space>>
    return rgb;
}
```

首先，通过式 (5.13) 由 #raw("AddSample()") 提供的值计算出最终的像素贡献。

```
<<Normalize rgb with weight sum>>=
Float weightSum = pixel.weightSum;
if (weightSum != 0)
    rgb /= weightSum;
```

然后可以应用式 (5.10) 来并入任何 splat 值。

```
<<Add splat value at pixel>>=
for (int c = 0; c < 3; ++c)
    rgb[c] += splatScale * pixel.rgbSplat[c] / filterIntegral;
```

最后，颜色转换矩阵将该 RGB 值变换到输出色彩空间。

```
<<Convert rgb to output RGB color space>>=
rgb = outputRGBFromSensorRGB * rgb;
```

#raw("ToOutputRGB()") 的实现首先使用传感器计算传感器 RGB，然后转换到输出色彩空间。

```
<<RGBFilm Public Methods>>+=
RGB ToOutputRGB(SampledSpectrum L, const SampledWavelengths &lambda) const {
    RGB sensorRGB = sensor->ToSensorRGB(L, lambda);
    return outputRGBFromSensorRGB * sensorRGB;
}
```

我们不会在书中收录直白的 #raw("RGBFilm") #raw("WriteImage()") 或 #raw("GetImage()") 方法的实现。前者在调用 #raw("Image::Write()") 之前先调用 #raw("GetImage()")，后者使用 #raw("GetPixelRGB()") 获取每个像素的值来填充图像。

=== 5.4.7 GBufferFilm

#raw("GBufferFilm") 不仅存储每个像素的 RGB，还存储第一个可见交点处几何信息的附加数据。这些附加信息对多种应用都很有用，从图像去噪算法到为机器学习应用提供训练数据。

```
<<GBufferFilm Definition>>=
class GBufferFilm : public FilmBase {
  public:
    <<GBufferFilm Public Methods>>
  private:
    <<GBufferFilm::Pixel Definition>>
    <<GBufferFilm Private Members>>
};
```

除了其 #raw("Pixel") 结构之外，我们不会收录 #raw("GBufferFilm") 的任何实现。该结构在 #raw("RGBFilm") 所用结构的基础上增加了存储几何信息的附加字段。它还使用 #raw("VarianceEstimator") 类（定义于 B.2.11 节）存储每个像素处红、绿、蓝颜色值的方差估计。实现的其余部分是对 #raw("RGBFilm") 的直接推广，同时更新这些附加的值。

```
<<GBufferFilm::Pixel Definition>>=
struct Pixel {
    double rgbSum[3] = {0., 0., 0.};
    double weightSum = 0., gBufferWeightSum = 0.;
    AtomicDouble rgbSplat[3];
    Point3f pSum;
    Float dzdxSum = 0, dzdySum = 0;
    Normal3f nSum, nsSum;
    Point2f uvSum;
    double rgbAlbedoSum[3] = {0., 0., 0.};
    VarianceEstimator<Float> rgbVariance[3];
};
```

== 延伸阅读

在开创性的 #emph[Sketchpad] 系统中，Sutherland（1963）首次将投影矩阵用于计算机图形学。Akenine-Möller 等人（2018）对正交投影矩阵和透视投影矩阵进行了推导，表述尤为出色。其他优秀的投影参考资料包括 Rogers 和 Adams 的 #emph[Mathematical Elements for Computer Graphics]（1990），以及 Eberly 关于游戏引擎设计的著作（2001）。关于使用非针孔孔径相机所能进行的各类辐射亮度测量，参见 Adams 和 Levoy（2007）的广泛分析。

Greene 和 Heckbert（1986）采用了一种不同寻常的投影方法，为 OMNIMAX® 影院生成图像。

Potmesil 和 Chakravarty（1981、1982、1983）率先开展了计算机图形学中景深和运动模糊的研究。Cook 及其合作者基于薄透镜模型为这些效果建立了更精确的模型；第 5.2.3 节中的景深计算采用的就是这种方法（Cook 等人，1984；Cook，1986）。Gribel 和 Akenine-Möller（2017）描述了另一种运动模糊方法，他们通过解析计算光线与三角形求交的时间范围，消除了时间维度上的随机采样。

Kolb、Mitchell 和 Hanrahan（1995）展示了如何用光线追踪模拟复杂的相机镜头系统，从而对真实相机的成像效果建模；#raw("RealisticCamera") 正是基于他们的方法。Steinert 等人（2011）改进了该模拟的若干细节，纳入了与波长相关的效应，并同时考虑了衍射和眩光。Joo 等人（2016）扩展了这一方法，使其能够处理非球面镜头，并对孔径光阑处的衍射建模；这种衍射在实际中会使弥散圆边缘略微变亮。关于光学和镜头系统的出色入门介绍，参见 Hecht（2002）和 Smith（2007）的著作。

Hullin 等人（2012）使用多项式对镜头对穿过其中的光线所产生的影响进行建模；他们能够根据单个镜头的多项式近似，构造出近似整个镜头系统的多项式。这种方法节省了让光线穿过镜头进行追踪的计算开销，不过对于复杂场景而言，这项开销相对于其余渲染计算通常可以忽略不计。Hanika 和 Dachsbacher（2014）提高了这种方法的精度，并展示了如何将其与双向路径追踪相结合。Schrade 等人（2016）使用稀疏的高阶多项式近似广角镜头，取得了良好的效果。

==== 胶片与成像

第 5.4.2 节介绍的胶片传感器模型以及 #raw("PixelSensor") 类的实现均来自 Langlands 和 Fascione（2020）描述的 #emph[PhysLight] 系统。另见 Chen 等人（2009），他们描述了一个相当完整的数码相机模拟的实现，其中包括模数转换以及这一过程所固有的测量像素值噪声。

第 8.8 节所述的滤波器重要性采样由 Ernst 等人（2006）在一篇论文中提出。Shirley 的博士学位论文（1990）也提出了这一技术。

Perlin（1985a）以及 Saito 和 Takahashi（1990）提出了在像素中存储可见表面属性附加信息的想法，后者还创造了 #emph[G-Buffer] 一词。Shade 等人（1998）将其推广为存储每条相机光线沿途所有表面的信息，并把这种表示应用于视图插值，利用原本被遮挡的表面来处理遮挡解除。

Celarek 等人（2019）开发了通过同时计算 MSE 的期望和方差来评估采样方案的技术，并描述了在像素和频率两个维度上评估渲染图像误差的方法。

近似 XYZ 匹配曲线的采样技术归功于 Radziszewski 等人（2009）。

#raw("SpectralFilm") 使用了 Fichet 等人（2021）提出的 OpenEXR 格式光谱图像表示。

如第 5.4.2 节所述，人类视觉系统通常会排除照明颜色的影响，从而独立于照明颜色感知表面颜色。人们已经开发出多种处理照片的白平衡方法，以消除光源颜色带来的色调；相关综述参见 Gijsenij 等人（2011）。对照片进行白平衡可能很有挑战性，因为白平衡算法唯一可用的信息就是最终的像素值。在渲染器中，这个问题更容易解决，因为光源信息可以直接获取；Wilkie 和 Weidlich（2009）开发了一种在渲染器中执行精确白平衡的高效方法。

==== 降噪

人们已经开发出多种去除渲染图像中蒙特卡洛噪声的方法。这里我们将讨论那些基于样本值自身统计特性的方法。在第 8 章的“延伸阅读”一节中，我们将讨论通过推导滤波器来考虑生成图像所依据的光传输方程的方法。Zwicker 等人的报告（2015）全面涵盖了截至 2015 年的这两类降噪方法。因此，这里我们将重点介绍一些奠基性工作以及较新的进展。

Lee 和 Redner（1990）建议为此使用阿尔法截尾均值滤波器；它会丢弃样本值低端和高端的若干样本。中值滤波器是它的一种特殊情况，其中除一个样本外，其余样本全部被丢弃。Jensen 和 Christensen（1995）发现，根据像素值所代表的照明类型将其贡献分离出来可能很有效；低频间接光照可以采用不同于高频直接光照的滤波方式，从而降低最终图像中的噪声。他们基于这一观察开发了一种有效的滤波技术。

McCool（1999）利用每个像素处的深度、表面法线和颜色来确定如何将像素值与其相邻像素混合，以便在滤波后的图像中更好地保留边缘。Keller 及其合作者引入了#emph[不连续性缓冲区]（Keller，1998；Wald 等人，2002）。除了将间接光照等缓慢变化的量与表面反射率等变化较快的量分开滤波之外，不连续性缓冲区还使用表面法线等几何量来确定滤波范围。

Dammertz 等人（2010）提出了一种基于边缘感知图像滤波的去噪算法，该算法以分层方式应用，从而能够以良好的性能使用非常宽的滤波核。Schied 等人（2017）改进了这一方法，他们利用每个像素处的方差估计来设定滤波宽度，并引入了时间复用，在实时光线追踪器中使用上一帧的滤波结果。Bitterli 等人（2016）在统一框架下分析了多种已有的去噪技术，并推导出一种基于像素值一阶回归的新方法。Boughida 和 Boubekeur（2017）描述了一种基于像素内所有样本统计信息的贝叶斯方法，Vicini 等人（2019a）则考虑了对“深度”图像去噪的问题，其中每个像素可能包含多个颜色值，每个颜色值对应不同的深度。

一些滤波技术只关注当蒙特卡洛估计量中的采样概率与被积函数匹配不佳、对某个样本而言过小时所产生的离群像素。（如前所述，由此产生的像素有时被称为“萤火虫”，以呼应它们明亮而短暂的特点。）Rushmeier 和 Ward（1994）提出了一种解决该问题的早期技术，其做法是检测离群像素并将其能量扩散到邻近像素，以保持对真实图像的无偏估计。DeCoro 等人（2010）建议存储所有像素样本值，然后在滤波之前剔除离群值以计算最终像素值。Zirr 等人（2018）提出了一种改进方法，利用每个像素处样本值的分布来检测离群样本并对其重新加权。值得注意的是，他们的方法无需存储所有单个样本，而是可以根据样本的量级将其划分到少量图像缓冲区之一来实现。最近，Buisine 等人（2021）提出使用均值的中位数滤波器，它能有效去除离群值，但收敛速度比均值慢。因此，他们会根据样本值的特性在均值与均值的中位数之间动态选择。

与图像处理和图像理解的许多其他领域一样，基于机器学习的技术最近也被应用于渲染图像的去噪。这项工作始于 Kalantari 等人（2015），他们使用规模相对较小的神经网络来确定传统去噪滤波器的参数。随后很快出现了基于深度学习和卷积神经网络的方法：Bako 等人（2017）、Chaitanya 等人（2017）和 Vogels 等人（2018）开发了基于 u-net 架构（Ronneberger 等人 2015）的自编码器。Xu 等人（2019）将对抗网络应用于改进此类去噪器的训练。Gharbi 等人（2019）表明，用神经网络对单个样本进行滤波，其效果远好于对样本已被平均的像素进行采样。Munkberg 和 Hasselgren（2020）描述了一种可减少该方法所需内存和计算量的架构。

=== 参考文献

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Adams, A., and M. Levoy. 2007. General linear cameras with finite aperture. In #emph[Rendering Techniques] (#emph[Proceedings of the 2007 Eurographics Symposium on Rendering]), 121–26.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Akenine-Möller, T., E. Haines, N. Hoffman, A. Peesce, M. Iwanicki, and S. Hillaire. 2018. #emph[Real-Time Rendering] (4th ed.). Boca Raton, FL: CRC Press.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bako, S., T. Vogels, B. McWilliams, M. Meyer, J. Novák, A. Harvill, P. Sen, T. DeRose, and F. Rousselle. 2017. Kernel-predicting convolutional networks for denoising Monte Carlo renderings. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 97:1–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Bitterli, B., F. Rousselle, B. Moon, J. A. Iglesias-Guitián, D. Adler, K. Mitchell, W. Jarosz, and J. Novák. 2016. Nonlinearly weighted first-order regression for denoising Monte Carlo renderings. #emph[Computer Graphics Forum] #emph[35] (4), 107–17.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Boughida, M., and T. Boubekeur. 2017. Bayesian collaborative denoising for Monte Carlo rendering. #emph[Computer Graphics Forum] #emph[36] (4), 137–53.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Buisine, J., S. Delepoulle, and C. Renaud. 2021. Firefly removal in Monte Carlo rendering with adaptive Median of meaNs. #emph[Proceedings of the Eurographics Symposium on Rendering], 121–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Celarek, A., W. Jakob, M. Wimmer, and J. Lehtinen. 2019. Quantifying the error of light transport algorithms. #emph[Computer Graphics Forum] #emph[38] (4), 111–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chaitanya, C. R. A., A. S. Kaplanyan, C. Schied, M. Salvi, A. Lefohn, D. Nowrouzezahrai, and T. Aila. 2017. Interactive reconstruction of Monte Carlo image sequences using a recurrent denoising autoencoder. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[36] (4), 98:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Chen, J., K. Venkataraman, D. Bakin, B. Rodricks, R. Gravelle, P. Rao, and Y. Ni. 2009. Digital camera imaging system simulation. #emph[IEEE Transactions on Electron Devices] #emph[56] (11), 2496–505.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L. 1986. Stochastic sampling in computer graphics. #emph[ACM Transactions on Graphics] #emph[5] (1), 51–72.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Cook, R. L., T. Porter, and L. Carpenter. 1984. Distributed ray tracing. #emph[Computer Graphics (SIGGRAPH ’84 Proceedings)] #emph[18], 137–45.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Dammertz, H., D. Sewtz, J. Hanika, and H. P. A. Lensch. 2010. Edge-avoiding À-Trous wavelet transform for fast global illumination filtering. #emph[Proceedings of High Performance Graphics (HPG ’10)], 67–75.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[DeCoro, C., T. Weyrich, and S. Rusinkiewicz. 2010. Density-based outlier rejection in Monte Carlo rendering. #emph[Computer Graphics Forum (Proceedings of Pacific Graphics)] #emph[29] (7), 2119–25.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Eberly, D. H. 2001. #emph[3D Game Engine Design: A Practical Approach to Real-Time Computer Graphics]. San Francisco: Morgan Kaufmann.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ernst, M., M. Stamminger, and G. Greiner. 2006. Filter importance sampling. #emph[IEEE Symposium on Interactive Ray Tracing], 125–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Fichet, A., R. Pacanowski, and A. Wilkie. 2021. An OpenEXR layout for spectral images. #emph[Journal of Computer Graphics Techniques] #emph[10] (3), 1–18.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gharbi, M., T.-M. Li, M. Aittala, J. Lehtinen, and F. Durand. 2019. Sample-based Monte Carlo denoising using a kernel-splatting network. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[38] (4), 125:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gijsenij, A., T. Gevers, and J. van de Weijer. 2011. Computational color constancy: Survey and experiments. #emph[IEEE Transactions on Image Processing] #emph[20] (9), 2475–89.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Glassner, A. 1999. An open and shut case. #emph[IEEE Computer Graphics and Applications 19] (3), 82–92.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gortler, S. J., R. Grzeszczuk, R. Szeliski, and M. F. Cohen. 1996. The lumigraph. #emph[Proceedings of SIGGRAPH ’96], Computer Graphics Proceedings, Annual Conference Series, 43–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Greene, N., and P. S. Heckbert. 1986. Creating raster Omnimax images from multiple perspective views using the elliptical weighted average filter. #emph[IEEE Computer Graphics and Applications] #emph[6] (6), 21–27.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Gribel, C. J., and T. Akenine-Möller. 2017. Time-continuous quasi-Monte Carlo ray tracing. #emph[Computer Graphics Forum] #emph[36] (6), 354–67.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hanika, J., and C. Dachsbacher. 2014. Efficient Monte Carlo rendering with realistic lenses. #emph[Computer Graphics Forum (Proceedings of Eurographics 2014)] #emph[33] (2), 323–32.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hasinoff, S. W., and K. N. Kutulakos. 2011. Light-efficient photography. #emph[IEEE Transactions on Pattern Analysis and Machine Intelligence] #emph[33] (11), 2203–14.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hecht, E. 2002. #emph[Optics]. Reading, Massachusetts: Addison-Wesley.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Hullin, M. B., J. Hanika, and W. Heidrich. 2012. Polynomial optics: A construction kit for efficient ray-tracing of lens systems. #emph[Computer Graphics Forum (Proceedings of the 2012 Eurographics Symposium on Rendering)] #emph[31] (4), 1375–83.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jacobs, D. E., J. Baek, and M. Levoy. 2012. Focal stack compositing for depth of field control. #emph[Stanford Computer Graphics Laboratory Technical Report], CSTR 2012-1.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Jensen, H. W., and N. Christensen. 1995. Optimizing path tracing using noise reduction filters. In #emph[Proceedings of WSCG], 134–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Joo, H., S. Kwon, S. Lee, E. Eisemann, and S. Lee. 2016. Efficient ray tracing through aspheric lenses and imperfect Bokeh synthesis. #emph[Computer Graphics Forum] #emph[35] (4), 99–105.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kalantari, N. K., S. Bako, and P. Sen. 2015. A machine learning approach for filtering Monte Carlo noise. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH 2015)] #emph[34] (4), 122:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Keller, A. 1998. Quasi-Monte Carlo methods for photorealistic image synthesis. Ph.D. thesis, Shaker Verlag Aachen.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kensler, A. 2021. Tilt-shift rendering using a thin lens model. In Marrs, A., P. Shirley, and I. Wald (eds.), #emph[Ray Tracing Gems II], 499–513. Berkeley: Apress.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Kolb, C., D. Mitchell, and P. Hanrahan. 1995. A realistic camera model for computer graphics. #emph[SIGGRAPH ’95 Conference Proceedings], Annual Conference Series, 317–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Langlands, A., and L. Fascione. 2020. PhysLight: An end-to-end pipeline for scene-referred lighting. #emph[SIGGRAPH 2020 Talks] #emph[19], 191–2.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Lee, M., and R. Redner. 1990. A note on the use of nonlinear filtering in computer graphics. #emph[IEEE Computer Graphics and Applications] #emph[10] (3), 23–29.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Levoy, M., and P. M. Hanrahan. 1996. Light field rendering. In #emph[Proceedings of SIGGRAPH ’96], Computer Graphics Proceedings, Annual Conference Series, 31–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[McCool, M. D. 1999. Anisotropic diffusion for Monte Carlo noise reduction. #emph[ACM Transactions on Graphics] #emph[18] (2), 171–94.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Munkberg, J., and J. Hasselgren. 2020. Neural denoising with layer embeddings. #emph[Computer Graphics Forum] #emph[39] (4), 1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ng, R., M. Levoy, M. Brédif., G. Duval, M. Horowitz, and P. Hanrahan. 2005. Light field photography with a hand-held plenoptic camera. #emph[Stanford University Computer Science Technical Report], CSTR 2005-02.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Perlin, K. 1985a. An image synthesizer. In #emph[Computer Graphics (SIGGRAPH ’85 Proceedings)], Volume 19, 287–96.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Potmesil, M., and I. Chakravarty. 1981. A lens and aperture camera model for synthetic image generation. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’81)], Volume 15, 297–305.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Potmesil, M., and I. Chakravarty. 1982. Synthetic image generation with a lens and aperture camera model. #emph[ACM Transactions on Graphics] #emph[1] (2), 85–108.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Potmesil, M., and I. Chakravarty. 1983. Modeling motion blur in computer-generated images. In #emph[Computer Graphics (Proceedings of SIGGRAPH 83)], Volume 17, 389–99.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Radziszewski, M., K. Boryczko, and W. Alda. 2009. An improved technique for full spectral rendering. #emph[Journal of WSCG] #emph[17] (1-3), 9–16.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rogers, D. F., and J. A. Adams. 1990. #emph[Mathematical Elements for Computer Graphics]. New York: McGraw-Hill.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Ronneberger, O., P. Fischer, and T. Brox. 2015. U-Net: Convolutional networks for biomedical image segmentation. #emph[Medical Image Computing and Computer-Assisted Intervention] #emph[9351], 234–41.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Rushmeier, H. E., and G. J. Ward. 1994. Energy preserving non-linear filters. #emph[Proceedings of SIGGRAPH 1994], 131–38.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Saito, T., and T. Takahashi. 1990. Comprehensible rendering of 3-D shapes. In #emph[Computer Graphics (Proceedings of SIGGRAPH ’90)], Volume 24, 197–206.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schied, S., A. Kaplanyan, C. Wyman, A. Patney, C. R. Alla Chaitanya, J. Burgess, S. Liu, C. Dachsbacher, A. Lefohn, and M. Salvi. 2017. Spatiotemporal variance-guided filtering: Real-time reconstruction for path-traced global illumination. In #emph[Proceedings of High Performance Graphics (HPG ’17)], 2:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Schrade, E., J. Hanika, and C. Dachsbacher. 2016. Sparse high-degree polynomials for wide-angle lenses. #emph[Computer Graphics Forum] #emph[35] (4), 89–97.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shade, J., S. J. Gortler, L. W. He, and R. Szeliski. 1998. Layered depth images. In #emph[Proceedings of SIGGRAPH 98], Computer Graphics Proceedings, Annual Conference Series, 231–42.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Shirley, P. 1990. Physically based lighting calculations for computer graphics. Ph.D. thesis, Department of Computer Science, University of Illinois, Urbana–Champaign.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Smith, W. 2007. #emph[Modern Optical Engineering] (4th ed.). New York: McGraw-Hill Professional.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Steinert, B., H. Dammertz., J. Hanika, and H. P. A. Lensch. General spectral camera lens simulation. 2011. #emph[Computer Graphics Forum] #emph[30] (6), 1643–54.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Stephenson, I. 2007. Improving motion blur: Shutter efficiency and temporal sampling. #emph[Journal of Graphics Tools] #emph[12] (1), 9–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Sutherland, I. E. 1963. Sketchpad—A man–machine graphical communication system. In #emph[Proceedings of the Spring Joint Computer Conference (AFIPS)], 328–46.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vicini, D., D. Adler, J. Novák, F. Rousselle, and B. Burley. 2019a. Denoising deep Monte Carlo renderings. #emph[Computer Graphics Forum] #emph[38] (1).]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Vogels, T., F. Rousselle, B. McWilliams, G. Röthlin, A. Harvill, D. Adler, M. Meyer, and J. Novák. 2018. Denoising with kernel prediction and asymmetric loss functions. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH)] #emph[37] (4), 124:1–15.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wald, I., T. Kollig, C. Benthin, A. Keller, and P. Slusallek. 2002. Interactive global illumination using fast ray tracing. In #emph[Rendering Techniques 2002: 13th Eurographics Workshop on Rendering], 15–24.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Wilkie, A., and A. Weidlich. 2009. A robust illumination estimate for chromatic adaptation in rendered images. #emph[Computer Graphics Forum (Proceedings of the 2009 Eurographics Symposium on Rendering)] #emph[28] (4), 1101–9.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Xu, B., J. Zhang, R. Wang, K. Xu, Y.-L. Yang, C. Li, and R. Tang. 2019. Adversarial Monte Carlo denoising with conditioned auxiliary feature. #emph[ACM Transactions on Graphics (Proceedings of SIGGRAPH Asia)] #emph[38] (6), 224:1–12.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zirr, T., J. Hanika, and C. Dachsbacher. 2018. Reweighting firefly samples for improved finite-sample Monte Carlo estimates. #emph[Computer Graphics Forum] #emph[37] (6), 410–21.]]

#v(0.25em)

#par(first-line-indent: 0pt, justify: false)[#text(size: 9pt)[Zwicker, M., W. Jarosz, J. Lehtinen, B. Moon, R. Ramamoorthi, F. Rousselle, P. Sen, C. Soler, and S.-E. Yoon. 2015. Recent advances in adaptive sampling and reconstruction for Monte Carlo rendering. #emph[Computer Graphics Forum (Proceedings of Eurographics 2015)] #emph[34] (2), 667–81.]]

#v(0.25em)

== 习题

+ 某些类型的相机通过在胶片上滑动一个矩形狭缝来曝光胶片。当物体沿与曝光狭缝不同的方向运动时，这会产生有趣的效果（Glassner 1999；Stephenson 2007）。此外，大多数数码相机会在几毫秒的时间内逐条扫描线连续读出像素值，这会导致 #emph[卷帘快门] 伪影，其视觉特征与之类似。请修改本章一个或多个相机实现中时间样本的生成方式，以模拟此类效果。渲染包含运动物体的图像，清晰地展示考虑这一问题所产生的效果。

+ 编写一个应用程序，加载由 #raw("SphericalCamera") 渲染的图像，并使用纹理映射将其应用到一个以视点为中心的球体上，从而可以交互式地查看这些图像。用户应能自由改变观察方向。如果在球体上生成纹理坐标时使用了正确的纹理映射函数，那么该应用程序生成的图像看起来就像观察者位于渲染时相机在场景中的位置一样，从而使用户能够交互式地环顾场景。

+ #emph[焦点堆栈渲染：]焦点堆栈是同一固定场景的一系列图像，其中相机对每幅图像聚焦于不同的距离。Hasinoff 和 Kutulakos（2011）以及 Jacobs 等人（2012）介绍了焦点堆栈的多种应用，包括自由形式的景深，即用户可以指定任意处于对焦状态的深度，实现传统光学无法达到的效果。用 #raw("pbrt") 渲染焦点堆栈，并编写一个交互式工具来利用它们控制聚焦效果。

+ #emph[光场相机：]Ng 等人（2005）讨论了一种相机的物理设计及其应用，这种相机在胶片上捕捉出瞳的小图像，而不是像传统相机那样在每个像素处对整个出瞳的辐射亮度取平均。这样的相机捕捉的是 #emph[光场] 的一种表示——即到达相机传感器的随空间和方向变化的辐射亮度分布。通过捕捉光场，可以实现许多有趣的操作，包括在照片拍摄之后重新对焦。请阅读 Ng 等人的论文，并在 #raw("pbrt") 中实现一个 #raw("Camera") 来捕捉场景的光场。编写一个工具，让用户能够交互式地对这些光场重新对焦。

+ 本章中的 #raw("Camera") 将胶片放置在光轴的中心且与光轴垂直。虽然这是实际相机最常见的配置，但通过调整胶片相对于镜头系统的位置，可以实现一些有趣的效果。例如，在当前实现中，对焦平面始终与光轴垂直；如果将胶片平面（或镜头系统）倾斜，使胶片不再垂直于光轴，那么对焦平面也就不再垂直于光轴。（这在风景摄影中很有用，例如，将 对焦平面与地面平面对齐，即使使用较大的光圈也能获得更大的景深。）另外，还可以平移胶片平面，使其不再以光轴为中心；例如，这种平移可用于使对焦平面与一个非常高的物体保持对齐。请修改 #raw("PerspectiveCamera") 以支持上述一种或两种调整，并渲染图像展示结果。（你会发现 Kensler（2021）的那一章很有用。）

+ 在 #raw("RGBFilm") 和 #raw("GBufferFilm") 中，用于抑制离群采样值的截断方法是一种过于简单粗暴的解决方案，可能导致图像损失大量能量。（例如，考虑太阳直接可见的像素——沿这些像素中的光线测得的辐射亮度可能极高，但这并不会造成尖峰像素，因此不应被截断。）请针对这一问题实现一种更有原则的解决方案，例如 Zirr 等人（2018）提出的技术。使用你的实现以及 #raw("pbrt") 当前的方法渲染图像，并比较结果。

+ 研究相机传感器中的噪声来源及其数学模型，以便对其进行模拟。然后，修改 #raw("PixelSensor") 类以模拟噪声的影响。除了取决于到达每个像素的光子数量的散粒噪声之外，你可能还需要模拟读出噪声和暗噪声等与光子数量无关的因素。渲染带有噪声的图像，并展示随着曝光时间变化，不同类型噪声所产生的影响。

+ 由于这些方法基于不满足结合律的浮点数加法，本章实现的 #raw("AddSplat()") 方法无法达到 #raw("pbrt") 生成确定性输出的目标：如果不同线程在多次运行 #raw("pbrt") 时以不同顺序将 splat 添加到同一个像素，最终图像就可能有所不同。另一种实现方案是为每个线程的 splat 分配一个单独的缓冲区，然后在渲染结束时对这些缓冲区求和。这种方案具有确定性，但内存开销与线程数成正比。请实现这种方案，或者提出另一种方法来解决该问题，并将其实现到 #raw("pbrt") 中。测量你的方案在内存和性能方面的额外开销，同时测量当前实现产生非确定性结果的频率。当前实现是否仍然合理？

+ 基于图像的渲染是一组技术的统称，这些技术利用场景的一幅或多幅图像，从不同于原始视点的位置合成新图像。其中一种方法是光场渲染，它使用从一组密集分布的位置采集的图像，如 Levoy 和 Hanrahan（1996）以及 Gortler 等人（1996）所述。阅读这两篇关于光场的论文，并修改 #raw("pbrt")，使其能够直接生成场景的光场，而无须针对每个相机位置多次运行渲染器。为此，很可能需要编写专门的 #raw("Camera")、#raw("Sampler") 和 #raw("Film")。此外，还要编写一个交互式光场查看器，用于加载由你的实现生成的光场，并生成场景的新视图。


