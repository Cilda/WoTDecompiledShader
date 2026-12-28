// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
};

struct WindParamsPack
{
    float4 p0;
    float4 p1;
};

struct SunLight
{
    float4 m_color;
    float4 m_ambient;
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
    float4 g_TAAParams2 : TAAParams2;
};

shared ubuffer PerScreen
{
    float4 g_screen : Screen;
};

shared ubuffer PerView
{
    float4x4 g_viewMat : View;
    float4x4 g_invViewMat : InvView;
    float4x4 g_projMat : Projection;
    float4x4 g_viewProjMat : ViewProjection;
    float4x4 g_invViewProjMat : InvViewProjection;
    float4x4 g_lastViewProjMat : LastViewProjection;
    float4x4 g_jitteredViewProjMat : JitteredViewProjection;
    float4x4 g_jitteredProjMat : JitteredProjection;
    float4x4 g_environmentMat : EnvironmentTransform;
    float4x4 g_cameraDirsWS : CameraDirsWS;
    float4x4 g_cameraDirsVS : CameraDirsVS;
    float4x4 g_asmDistantIndexTexMat : AsmDistantIndexTexMat;
    float4x4 g_asmIndexTexMat : AsmIndexTexMat;
    float4x4 g_asmInvDistantIndexTexMat : AsmInvDistantIndexTexMat;
    float4x4 g_asmInvIndexTexMat : AsmInvIndexTexMat;
    float4x4 g_worldReconstructionMat : WorldReconstructionMat;
    float4 g_fogParamsView : FogParamsView;
    float4 g_cameraPos : CameraPos;
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
uint fresnelPower < bool exposed = true; string name = "Fresnel power"; string groupName = "Shading Settings.Alpha Fresnel"; string control = "Slider"; float4 range = {0, 5, 1, 2}; > = 1;
float4 phase_UV_Speed_Scale < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Animation Map.
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной.
Если включено Use Time текстура анимируеться в шэйдере.
Если нет то UV Speed задает смещение текстуры. "; string zwName = "UV Scale"; string zwDesc = "Масштабирование Animation Map.
Изменяет масштаб Animation Map, для более крупного или мелкого рисунка текстуры.
Используются 2 значения для масштабирования по каждой оси. Вертикальной и горизонтальной.
1.0 - Масштаб как у Diffuse map.
Больше 1.0 - Текстура сжимается.
Меньше 1.0 - Текстура растягивается."; string groupName = "Shading Settings.Distortion Map.Distortion Animation.Animation map"; > = float4(0.0, 0.0, 1.0, 1.0);
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Distortion Map.
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной.
Если включенно Use Time текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и анимируеться в сиквенции. "; string zwName = "Distortion Amount"; string zwDesc = "Сила воздействия Distortion Map.
Текстура Distortion Map искажает UV координаты.
И как следствие смещает пиксели в соответствии с направлением из текстуры Distortion Map,
и дистанцией заданной в этом параметре.
Дистанция в UV координатах.
Используются 2 значения искажений по каждой оси. Вертикальной и горизонтальной. "; string xyzwGroupName = "Shading Settings.Distortion Map"; >;
float4 distortion_UV_Scale < bool exposed = true; string xyName = "UV Scale"; string xyDesc = "Скорость смещения Distortion Map.
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной.
Если включенно Use Time текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и анимируеться в сиквенции. "; string xyzwGroupName = "Shading Settings.Distortion Map"; > = float4(1.0, 1.0, 0.0, 0.0);
float distortionAmount < bool exposed = true; string name = "Effect amount"; string desc = "Сила воздействия эффекта дисторшена. Нужен для анимации эффекта в сиквенесе."; string groupName = "Shading Settings"; > = 1.0;
float distortionNormalAmount < bool exposed = true; string name = "Model Normal amount"; string desc = "Сила воздействия нормали модели"; string groupName = "Shading Settings.Other"; > = 0.1;
float4 distortionFrames < bool exposed = true; string xyName = "Offset Frames"; string xyDesc = "Смещение в UV для второго кадра.
Для анимации блендинга используется 2 кадра.
Для 2го кадра мы смещаем UV координаты модели на эти значения.
Используются 2 значения для смещения по каждой оси. Вертикальной и горизонтальной."; string zwName = "Distance Frames"; string zwDesc = "Смещение UV по времени.
Блендинг идет циклами, в каждом цикле происходит бленд 2х кадров.
Для каждого следующего цикла, мы смещаем UV координаты пар кадров на это значение.
Используются 2 значения для смещения по каждой оси. Вертикальной и горизонтальной."; string groupName = "Shading Settings.Distortion Map.Distortion Animation"; > = float4(0.1, 0.2, 0.5, 0.5);
float distortionFrequency < bool exposed = true; string name = "Frequency"; string desc = "Частота блендинга кадров.
Кадры в секунду"; string groupName = "Shading Settings.Distortion Map.Distortion Animation"; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool doubleSided < bool exposed = true; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < bool exposed = true; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 5 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int destBlend < bool exposed = true; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 6 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool alphaFresnelEnable < bool exposed = true; string name = "Enable"; string groupName = "Shading Settings.Alpha Fresnel"; > = false : [true, false];
selection bool g_useTime < bool exposed = true; string name = "Use Time"; string desc = "Включает / выключает анимацию скролинга в шэйдере для:
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
Если включенно Use Time, текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и его можно анимировать в сиквенции."; string groupName = "Shading Settings.Other"; > = true : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D rampFresnelMap < bool exposed = true; string name = "Fresnel Map"; string desc = "Текстура градиента.
Цвет пикселя семплируеться из Fresnel Map,
с изменение угла между нормалью полигона и направлением камеры.
Текстура прямоугольная ~128 x 4
В HDR формате, сохраняеться из Photoshop как(32 32 32 32f ARGB 128 bbp floating point)
Крайне левое положение на текстуре - полигон виден в торец(угол 90 градусов).
Крайне правое положение - полигон виден фронтально(угол 0 градусов)."; string groupName = "Shading Settings.Alpha Fresnel"; >;
Texture2D phaseMap < bool exposed = true; string name = "Animation Map"; string desc = "Текстура рандомизации анимации блендинга кадров.
Задает смещение по фазе анимации в зависимости от интенсивности G канала.
Используется только G канал.
Лучше всего использовать DXT1.
Если назначить текстуру залитую одним цветом, кадры будут равномерно блендиться.
Эта текстура позволяет разбить равномерный бленд кадров
и получить не однородную анимацию."; string groupName = "Shading Settings.Distortion Map.Distortion Animation.Animation map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string groupName = "Shading Settings.Distortion Map"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler rampFresnelMapSampler = sampler_state
{
    Texture = rampFresnelMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 position1 : POSITION1;
    float texcoord3 : TEXCOORD3;
    float4 texcoord2 : TEXCOORD2;
    float texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseTime)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float3 sum = g_cameraPos.xyz - transformed;
    float2 value;

    if (UseTime)
    {
        value = distortion_UV_Speed_Amount.xy * g_time.x;
    }
    else
    {
        value = distortion_UV_Speed_Amount.xy;
    }

    float2 value1;

    if (UseTime)
    {
        value1 = phase_UV_Speed_Scale.xy * g_time.x;
    }
    else
    {
        value1 = phase_UV_Speed_Scale.xy;
    }

    float value2 = float(input.normal0 >> 8u & 255u);
    float value3 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    float3 transformed1 = mul(direction, (float3x3)g_viewMat);
    float sum1 = 1.0 - abs(dot(normalize(sum), direction));

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0 * distortion_UV_Scale.xy + value * distortion_UV_Scale.xy,
        input.texcoord0 * phase_UV_Speed_Scale.zw + value1 * phase_UV_Speed_Scale.zw);
    output.position1 = pow(sum1, float(fresnelPower)) * normalize(float3(transformed1.xz, -transformed1.y)).xzy;
    output.texcoord3 = 1.0 - sum1;
    output.texcoord2 = input.color0;
    output.texcoord4 = 1.0 / g_lodCameraPos.w + 1.0 / length(sum);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaFresnelEnable)
{
    PS_OUTPUT output;
    float sum = phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.zw).y - 0.5;
    float sum1 = g_time.x * distortionFrequency + sum * 2.0;
    float2 sum2 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy - distortionFrames.xy
        * floor(sum1) + distortionFrames.zw).xy - 0.5;
    float value = sin(sum1 * 6.283185 - 1.5707963);
    float2 sum3 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy - distortionFrames.xy
        * floor(sum1 - 0.5)).xy - 0.5;
    float3 product = input.position1 * input.texcoord2.w * distortionNormalAmount;
    float2 sum4 = product.xy + input.texcoord2.w * distortion_UV_Speed_Amount.zw
        * lerp(sum3 * 2.0, sum2 * 2.0, (value + 1.0) * 0.5);
    float sum5 = product.z + 0.0;
    float sum6 = input.texcoord2.w * distortionNormalAmount * 1.0 + 0.0;

    if (AlphaFresnelEnable)
    {
        float4 rampFresnelMapSample = tex2D(rampFresnelMapSampler, float2(input.texcoord3, 0.5));

        sum4 *= rampFresnelMapSample.w;
        sum5 *= rampFresnelMapSample.w;
        sum6 *= rampFresnelMapSample.w;
    }

    output.sv_target0 = float4(sum4 * input.texcoord4 * distortionAmount, sum5 * input.texcoord4 * distortionAmount,
        sum6 * input.texcoord4 * distortionAmount);

    return output;
}

technique ColorShimmer < int renderType = 0; int channelType = 4; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(alphaFresnelEnable);
    }
}

