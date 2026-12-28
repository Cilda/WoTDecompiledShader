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
bool g_gpuVfxAccessPong;
float4 g_frustumPlanesMain[6];
uint g_myVfxID;
float g_timeMult;
float g_emitterLifetimeNormalized;
float4 g_nearFarPlane;
float4x4 g_worldMatrix;
float4x4 g_invWorldMatrix;
float2 g_minMaxLifetime;
float g_lodFactor;
uint g_maxParticleCount;
float g_modelRadius;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_colorRTDRRParams;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;
float4 g_primaryAtlasUVRect;
uint g_baseContoursOffset;
float3 g_tintColor < bool exposed = true; string name = "Tint color"; string groupName = "Vfx Params"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 g_tintColorRandomization < bool exposed = true; string name = "Tint color randomization"; string groupName = "Vfx Params"; >;
bool g_enableFadeInOutTint < bool exposed = true; string groupName = "Vfx Params"; string name = "Enable different tint on life start/end"; >;
float2 g_fadeInOutTintTransitions < bool exposed = true; string name = "Tint transitions"; string groupName = "Vfx Params"; float4 Range = {0, 1, 0.01, 2}; > = float2(0.1, 0.9);
float3 g_fadeInTint < bool exposed = true; string name = "Tint on life start"; string control = "ColorPicker"; string groupName = "Vfx Params"; float4 Range = {0, 1000, 0.01, 2}; > = float3(1.0, 1.0, 1.0);
float3 g_fadeOutTint < bool exposed = true; string name = "Tint on life end"; string control = "ColorPicker"; string groupName = "Vfx Params"; float4 Range = {0, 1000, 0.01, 2}; > = float3(1.0, 1.0, 1.0);
float4 g_lightingParams < bool exposed = true; string groupName = "Vfx Params.Lighting"; string xName = "Diffuse Multiplier"; string yName = "Indirect Light Multiplier"; string zName = "Scattered Light Multiplier"; string wName = "Constant Scattered Light"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 g_lightingParamsMisc < bool exposed = true; string groupName = "Vfx Params.Lighting"; string xName = "Normal Generation Offset"; string yName = "Self Illum"; string zName = "Blending Opacity"; string wName = "Soft Factor"; > = float4(1.0, 0.0, 0.0, 0.0);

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
selection bool g_useEmitterMatrix = false : [true, false];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];

struct GPUParticleData
{
    float3 position;
    uint vfxHashID;
    float3 velocity;
    float linearAge;
    uint size2DPacked;
    uint rotationPacked;
    uint bouncesNum;
    uint reserved[5];
};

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
StructuredBuffer<GPUParticleData> g_gpuVfxParticlesSRV;
Buffer<uint4> g_gpuVfxPerVfxCountersSRV;
Buffer<uint4> g_particlesIndirectionPerVfxSRV;
Texture2D g_timelines;
Texture2D g_depthTex;
Texture2D g_normalMapBuffer;
Buffer g_gpuVfxMeshInstancingBuffer;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Buffer g_particlesContours;
Texture2D g_primaryParticleAtlas;
Texture2D g_lightmapsParticleAtlas;
Texture2D g_primaryTextureAtlas;
RWBuffer g_gpuVfxGlobalCountersUAV;
RWBuffer g_gpuVfxDeadIndirectionUAV;
RWStructuredBuffer g_gpuVfxParticlesUAV;
RWBuffer g_gpuVfxParticlesIndirectionUAV;
RWBuffer g_indirectionCommandDrawMeshUAV;
RWBuffer g_meshTransformInstancesUAV;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_primaryTextureAtlasSampler = sampler_state
{
    Texture = g_primaryTextureAtlas;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_tracer) ? -16.0 : (g_offscreenMode == 1) ? -1.0 : 0.0;
    };
};

sampler g_timelinesSampler = sampler_state
{
    Texture = g_timelines;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    uint texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseEmitterMatrix)
{
    VS_OUTPUT output;
    uint4 particlesIndirectionPerVfxSRVSample = g_particlesIndirectionPerVfxSRV.Load(int(g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID + 128u)).x + input.sv_instanceid0));
    float3 position = g_gpuVfxParticlesSRV[particlesIndirectionPerVfxSRVSample.x].position;
    uint vfxHashID = g_gpuVfxParticlesSRV[particlesIndirectionPerVfxSRVSample.x].vfxHashID;
    uint size2DPacked = g_gpuVfxParticlesSRV[particlesIndirectionPerVfxSRVSample.x].size2DPacked;
    float value = f16tof32(size2DPacked & 65535u);
    float value1 = f16tof32(g_gpuVfxParticlesSRV[particlesIndirectionPerVfxSRVSample.x].rotationPacked & 65535u);
    float value2 = f16tof32(size2DPacked >> 16u);
    float4 particlesContoursSample = g_particlesContours.Load(int(input.sv_vertexid0 + g_baseContoursOffset));
    float2 sum = particlesContoursSample.xy * 2.0 - 1.0;
    float value3 = sin(value1);
    float value4 = cos(value1);
    float product = value * sum.x * 0.5;
    float product1 = value2 * sum.y * 0.5;
    uint value6 = 0x19660du * vfxHashID + 0x3c6ef35fu;
    float value9 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    uint value10 = (value6 >> 16u ^ (value6 ^ 61u)) * 9u;
    uint value11 = (value10 >> 4u ^ value10) * 0x27d4eb2du;

    output.texcoord1 = g_primaryAtlasUVRect.zw * (particlesContoursSample.xy * float2(1.0, -1.0) + float2(0.0, 1.0))
        + g_primaryAtlasUVRect.xy;
    output.texcoord2 = float2(g_gpuVfxParticlesSRV[particlesIndirectionPerVfxSRVSample.x].linearAge, float(vfxHashID));
    output.texcoord5 = value11 >> 15u ^ value11;

    float3 value5;

    if (UseEmitterMatrix)
    {
        float4 transformed = mul(float4(position, 1.0), g_worldMatrix);
        float4 ratio = transformed / transformed.w;

        position = ratio.xyz;
        value5 = ratio.w * g_viewMat[3].xyz + mul(ratio.xyz, (float3x3)g_viewMat);
    }
    else
    {
        value5 = mul(float4(position, 1.0), g_viewMat).xyz;
    }

    float4 transformed1 = mul(float4(float3(value5.x + dot(float2(value4, -value3), float2(product, product1)),
        value5.y + dot(float2(value3, value4), float2(product, product1)), value5.z + 0.0), 1.0), g_projMat);
    float3 sum1 = transformed1.w * g_invViewProjMat[3].xyz + mul(transformed1.xyz, (float3x3)g_invViewProjMat);
    float4 factor = saturate((sum1.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value7 = max(factor.yw, factor.xz);
    float value8 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum1.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value7.y, value7.x) : 0.0;
    float3 sum2 = sum1 - g_fogParams.m_centerPosition.xyz;
    float product2 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float dotProduct = dot(sum2, sum2);
    float product3 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum2), -g_sunLight.m_dir));
    float sum3 = 1.0 - min(exp2(-(max(product3 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1)), 1.0);
    float blended = lerp(1.0
        - min(exp2(-(max(product3 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0, value8);

    output.sv_position0 = transformed1;
    output.texcoord0 = float4(sum1, transformed1.w);
    output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended + lerp(sum3, 1.0, value8)
        * (pow(factor1, value9) * g_fogParams.m_scatterColorSunExp.xyz)) * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord4 = normalize(sum1
        - (g_cameraDir * (length(float2(value, value2)) * g_lightingParamsMisc.x) + position));

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int ParticleDebugMode)
{
    PS_OUTPUT output;
    bool condition = 0.0 < g_asmParams.x;
    float value;

    if (condition)
    {
        float3 transformed = mul(float4(input.texcoord0.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        float2 sum = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
            + asmDistantIndexTextureSample.xy;
        float sum1 = transformed.z + asmDistantIndexTextureSample.z;
        float4 sum2 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum.xyxy;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2.xy, sum1);
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2.zw, sum1);

        value = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
            * float2(0.0, 0.6) + sum, sum1) + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
    }
    else
    {
        value = 0.0;
    }

    float4 primaryTextureAtlasSample = tex2D(g_primaryTextureAtlasSampler, input.texcoord1);
    float4 timelinesSample = tex2Dlod(g_timelinesSampler,
        float4(float2(g_lodFactor * 0.12402344 + 0.8754883, 0.5), 0.0, 0.0));
    float product = timelinesSample.x * primaryTextureAtlasSample.w;

    if (product < 0.006)
    {
        discard;
    }

    float sum3 = 1.0 - input.texcoord2.x;
    float product1 = g_lightingParams.y * g_PSLightMult.m_PsIndirLightMultDeferred;
    float3 product2 = (condition ? value : 1.0) * (g_lightingParams.xzw * g_PSLightMult.m_PsDirLightMultDeferred);
    uint value1 = 0x19660du * input.texcoord5 + 0x3c6ef35fu;
    uint value2 = (value1 >> 16u ^ (value1 ^ 61u)) * 9u;
    uint value3 = (value2 >> 4u ^ value2) * 0x27d4eb2du;
    uint value4 = value3 >> 15u ^ value3;
    uint value5 = 0x19660du * value4 + 0x3c6ef35fu;
    uint value6 = (value5 >> 16u ^ (value5 ^ 61u)) * 9u;
    uint value7 = (value6 >> 4u ^ value6) * 0x27d4eb2du;
    uint value8 = value7 >> 15u ^ value7;
    uint value9 = 0x19660du * value8 + 0x3c6ef35fu;
    uint value10 = (value9 >> 16u ^ (value9 ^ 61u)) * 9u;
    uint value11 = (value10 >> 4u ^ value10) * 0x27d4eb2du;
    float sum4 = g_tintColorRandomization.x * (float(value4) * 2.3283064e-10) + g_tintColor.x;
    float sum5 = g_tintColorRandomization.y * (float(value8) * 2.3283064e-10) + g_tintColor.y;
    float sum6 = g_tintColorRandomization.z * (float(value11 >> 15u ^ value11) * 2.3283064e-10) + g_tintColor.z;
    float sum7 = 1.0 - saturate(sum3 / g_fadeInOutTintTransitions.x);
    float sum8 = sum3 - g_fadeInOutTintTransitions.y;
    float3 product3 = primaryTextureAtlasSample.xyz
        * (g_enableFadeInOutTint
        ? lerp(lerp(float3(sum4, sum5, sum6), g_fadeInTint, sum7), g_fadeOutTint,
        saturate(sum8 / (1.0 - g_fadeInOutTintTransitions.y))) : float3(sum4, sum5, sum6));
    float3 product4 = product3 * product3;
    float dotProduct = dot(input.texcoord4, -g_sunLight.m_dir);
    float product5 = dotProduct * -1.0;
    float3 product6 = (saturate(dotProduct) * product2.x
        + (product2.y * (1.0 - pow(saturate(product5), 0.0001)) + product2.z))
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float product7 = g_lightingParamsMisc.y * g_PSLightMult.m_PsIllumMultDeferred;
    float product8 = product4.y
        * (product7 + (product6.y + product1 * max(dot(g_sh9[1], float4(1.0, input.texcoord4.yzx)), 0.0001)));
    float product9 = product4.z
        * (product7 + (product6.z + product1 * max(dot(g_sh9[2], float4(1.0, input.texcoord4.yzx)), 0.0001)));
    float sum9 = (1.0 - primaryTextureAtlasSample.w * timelinesSample.x) * g_lightingParamsMisc.w + input.texcoord0.w;
    float sum10 = g_lightingParamsMisc.w * 2.0;
    float2 product10 = input.sv_position0.xy * g_screen.zw;
    float product11 = saturate(rcp(sum10)
        * (tex2Dlod(g_hierarchicalZMapSampler, float4(product10, 0.0, 0.0)).x * g_farNearPlane.x - sum9)) * product;
    float product12 = product4.x
        * (product7 + (product6.x + product1 * max(dot(g_sh9[0], float4(1.0, input.texcoord4.yzx)), 0.0001)))
        * product11;
    float3 product13 = product11 * input.texcoord3.xyz;

    output.sv_target0 = float4(product12 * input.texcoord3.w + product13.x, product8 * product11 * input.texcoord3.w
        + product13.y, product9 * product11 * input.texcoord3.w + product13.z,
        saturate(product11 * g_lightingParamsMisc.z));
    output.sv_target1 = product11;

    return output;
}

technique SemiTransparentRender
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_useEmitterMatrix);
        PixelShader = compile ps_5 fxo_entry1(g_particleDebugMode);
    }
}

