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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
float g_depthMipSkip;
float4 g_texSourceDRRParams;
float4 g_texObjKindDRRParams;
float4 g_depthTextureDRRParams;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection int g_anisotropy = 1 : [1, 2, 4, 8, 16];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isRenderingVirtualTexture = false : [true, false];
selection bool g_cameraIsInsideDecal = false : [true, false];
selection bool g_useStencil = true : [true, false];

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
Texture2D g_map1;
Texture2D g_map2;
Texture2D g_map3;
Texture2D g_map4;
Texture2D g_texSource;
Texture2D g_texObjKind;
Texture2D g_depthTexture;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_bitwiseLUTMapSmlSampler = sampler_state
{
    Texture = g_bitwiseLUTMap;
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

sampler g_depthSampler = sampler_state
{
    Texture = g_depthTexture;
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

sampler g_atlasMap1SmlSampler = sampler_state
{
    Texture = g_map1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint normal0 : NORMAL0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int4 value1 = value + int4(1, 2, 3, 4);
    int value2 = (0.0 < instancingStreamSample.w ? 1 : 0) + (instancingStreamSample.w < 0.0 ? -1 : 0);
    float3 product = instancingStreamSample.xyz
        * (float(value2) * sqrt(1.0 - min(dot(instancingStreamSample.xyz, instancingStreamSample.xyz), 1.0)));
    float product1 = instancingStreamSample.x * instancingStreamSample.z;
    float sum = product1 + product.y;
    float sum1 = sum * 2.0;
    float2 product2 = instancingStreamSample.xy * instancingStreamSample.yz;
    float2 sum2 = product2 - product.zx;
    float2 sum3 = sum2 * 2.0;
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
    float product4 = sum1 * instancingStreamSample1.x;
    float product6 = sum3.x * instancingStreamSample1.x;
    float2 sum5 = product2 + product.zx;
    float sum6 = product1 - product.y;
    float sum7 = sum6 * 2.0;
    float2 sum8 = sum5 * 2.0;
    float product8 = instancingStreamSample1.y * sum3.y;
    float3 product3 = instancingStreamSample.xyz * instancingStreamSample.xyz;
    float2 sum4 = 1.0 - (instancingStreamSample.xy * instancingStreamSample.xy + product3.z) * 2.0;
    float product5 = sum4.y * instancingStreamSample1.x;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float2 product7 = instancingStreamSample1.yz * sum8;
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float ratio = 1.0 / instancingStreamSample1.z;
    float2 ratio1 = 2.0 / instancingStreamSample1.xy;
    float2 product9 = sum4 * ratio1.yx;
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.w);
    float4 value3 = floor(instancingStreamSample3);
    float2 blended = lerp(value3.zw * 0.003921569, value3.xy * 0.003921569, input.texcoord0.y);
    float2 product10 = ratio1 * sum3;

    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product5, product7.x, instancingStreamSample1.z * sum7, instancingStreamSample2.x)),
        dot(float4(input.position0, 1.0),
        float4(product6, instancingStreamSample1.y * sum4.x, product7.y, instancingStreamSample2.y)),
        dot(float4(input.position0, 1.0),
        float4(product4, product8, instancingStreamSample1.z * sum9, instancingStreamSample2.z))), 1.0), g_viewProjMat);
    output.texcoord0 = float4(product9.y, sum8.x * ratio1.y, ratio * sum7, instancingStreamSample2.w);
    output.texcoord1 = float4(product10.x, product9.x, ratio * sum8.y, instancingStreamSample1.w);
    output.texcoord2 = float4(sum1 * ratio1.x, product10.y, ratio * sum9,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(instancingStreamSample.w)));
    output.texcoord3 = float4(ratio1.x * -dot(float3(sum4.y, sum3.x, sum1), instancingStreamSample2.xyz), ratio1.y
        * -dot(float3(sum8.x, sum4.x, sum3.y), instancingStreamSample2.xyz),
        dot(float2(-dot(float3(sum7, sum8.y, sum9), instancingStreamSample2.xyz), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_instancingStream.Load(value1.z);
    output.texcoord5 = (instancingStreamSample3 - value3) * 2.004008;
    output.texcoord6 = float4(0.0, 0.0, instancingStreamSample1.xy);
    output.texcoord7 = float4(sum4.y, sum3.x, sum1, 1.0);
    output.texcoord8 = float4(-sum7, -sum8.y, -sum9, 0.0);
    output.texcoord9 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture)
{
    PS_OUTPUT output;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 sum8 = input.texcoord4.zw + input.texcoord4.xy;
    float product7 = frac(input.texcoord2.w) * 1.001001;

    output.sv_target1 = 0.0;

    float value14;
    float2 product5;
    float3 ratio, ratio1;

    if (!IsRenderingVirtualTexture)
    {
        float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float value = trunc(g_depthMipSkip);
        float4 transformed = mul(float4(float3(sum.xy, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x), 1.0),
            g_worldReconstructionMat);

        ratio = transformed.xyz / transformed.w;

        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        float4 transformed1 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x), 1.0),
            g_worldReconstructionMat);

        ratio1 = transformed1.xyz / transformed1.w;

        float4 transformed3 = mul(float4(float3(sum.zw, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x), 1.0),
            g_worldReconstructionMat);
        float3 ratio3 = transformed3.xyz / transformed3.w;

        product5 = (ratio3.x * input.texcoord0.xy
            + (ratio3.y * input.texcoord1.xy + (ratio3.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5);

        float value12 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value13 = value12 >= 64.0 ? value12 - 64.0 : value12;

        value14 = value13 >= 32.0 ? value13 - 32.0 : value13;
    }
    else
    {
        float4 transformed2 = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);

        ratio1 = transformed2.xyz / transformed2.w;
        ratio = ratio1;
    }

    float2 sum1 = ratio1.x * input.texcoord0.xz
        + (ratio1.y * input.texcoord1.xz + (ratio1.z * input.texcoord2.xz + input.texcoord3.xz));
    float sum2 = sum1.x * 0.5 + 0.5;
    float product2 = (ratio.x * input.texcoord0.y
        + (ratio.y * input.texcoord1.y + (ratio.z * input.texcoord2.y + input.texcoord3.y))) * -0.5;
    float value2;

    if (IsRenderingVirtualTexture)
    {
        value2 = product2;
    }
    else
    {
        value2 = (ratio1.x * input.texcoord0.y
            + (ratio1.y * input.texcoord1.y + (ratio1.z * input.texcoord2.y + input.texcoord3.y))) * -0.5;
    }

    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum2);
    float sum3 = 1.0 - blended.x - blended.y;
    float ratio2 = (value2 + 0.5 - blended.x) / sum3;
    float product3 = sum2 * input.texcoord0.w;
    float product4 = ratio2 * input.texcoord1.w;
    float sum4 = sum2 * input.texcoord4.z + input.texcoord4.x;
    float sum5 = ratio2 * input.texcoord4.w + input.texcoord4.y;
    float value7 = max(sum4, input.texcoord4.x);
    float value8 = max(sum5, input.texcoord4.y);
    float value9;

    if (IsRenderingVirtualTexture)
    {
        value9 = min(sum8.x, value7);
    }
    else
    {
        value9 = min(value7, sum8.x);
    }

    float value10;

    if (IsRenderingVirtualTexture)
    {
        value10 = min(sum8.y, value8);
    }
    else
    {
        value10 = min(value8, sum8.y);
    }

    float sum9 = value9 - sum4;
    float sum10 = value10 - sum5;
    float value11 = ratio2 - ratio2 * ratio2 < 0.0 ? 0.0 : 1.0;
    float value15;

    if (IsRenderingVirtualTexture)
    {
        value15 = 0.14285715;
    }
    else
    {
        value15 = (value14 - float(int(value14) / 8) * 8.0) * 0.14285715;
    }

    float4 bitwiseLUTMapSample = tex2Dlod(g_bitwiseLUTMapSmlSampler,
        float4(float2(floor(input.texcoord2.w) * 0.003921569, value15), 0.0, 0.0));
    float sum6, value3, sum7;

    if (IsRenderingVirtualTexture)
    {
        sum6 = product3 * input.texcoord4.z + input.texcoord4.x;
        sum7 = product4 * input.texcoord4.w + input.texcoord4.y;
        value3 = ddx(sum6);
    }
    else
    {
        value3 = input.texcoord0.w
            * (((ratio.x * input.texcoord0.x
            + (ratio.y * input.texcoord1.x + (ratio.z * input.texcoord2.x + input.texcoord3.x))) * 0.5 + 0.5 - sum2)
            * abs(input.texcoord6.x));
    }

    float value4;

    if (IsRenderingVirtualTexture)
    {
        value4 = ddx(sum7);
    }
    else
    {
        value4 = input.texcoord1.w * (((product2 - blended.x + 0.5) / sum3 - ratio2) * abs(input.texcoord6.y));
    }

    float value5;

    if (IsRenderingVirtualTexture)
    {
        value5 = ddy(sum6);
    }
    else
    {
        value5 = input.texcoord0.w * ((product5.x + 0.5 - sum2) * abs(input.texcoord6.x));
    }

    float value6;

    if (IsRenderingVirtualTexture)
    {
        value6 = ddy(sum7);
    }
    else
    {
        value6 = input.texcoord1.w * (((product5.y - blended.x + 0.5) / sum3 - ratio2) * abs(input.texcoord6.y));
    }

    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler,
        float2(frac(product3) * input.texcoord4.z + input.texcoord4.x, frac(product4) * input.texcoord4.w
        + input.texcoord4.y), float2(value3, value4), float2(value5, value6));
    float product6 = saturate(sum1.y * 2.0) * map1Sample.w;

    output.sv_target0 = float4(map1Sample.xyz, product7
        * (value11 * ((dot(float2(sum9, sum10), float2(sum9, sum10)) != 0.0 ? 0.0 : 1.0) * product6))
        * bitwiseLUTMapSample.x);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int value1 = (0.0 < instancingStreamSample.w ? 1 : 0) + (instancingStreamSample.w < 0.0 ? -1 : 0);
    float3 product = float(value1) * sqrt(1.0 - min(dot(instancingStreamSample.xyz, instancingStreamSample.xyz), 1.0))
        * instancingStreamSample.xyz;
    float product1 = instancingStreamSample.x * instancingStreamSample.z;
    float sum = product1 + product.y;
    float sum1 = sum * 2.0;
    float2 product2 = instancingStreamSample.xy * instancingStreamSample.yz;
    float2 sum2 = product2 - product.zx;
    float2 sum3 = sum2 * 2.0;
    int4 value2 = value + int4(1, 2, 3, 4);
    int3 value3 = value + int3(5, 6, 7);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.y);
    float product4 = sum1 * instancingStreamSample1.x;
    float product6 = sum3.x * instancingStreamSample1.x;
    float sum5 = product1 - product.y;
    float2 sum6 = product2 + product.zx;
    float2 sum7 = sum6 * 2.0;
    float sum8 = sum5 * 2.0;
    float3 product3 = instancingStreamSample.xyz * instancingStreamSample.xyz;
    float2 sum4 = 1.0 - (instancingStreamSample.xy * instancingStreamSample.xy + product3.z) * 2.0;
    float product5 = sum4.y * instancingStreamSample1.x;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float product8 = instancingStreamSample1.z * sum9;
    float2 product7 = instancingStreamSample1.yz * sum7;
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.x);
    float ratio = 1.0 / instancingStreamSample1.z;
    float2 ratio1 = 2.0 / instancingStreamSample1.xy;
    float2 product9 = ratio1 * sum4.yx;
    float2 product10 = ratio1 * sum3;
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.w);
    float4 value4 = floor(instancingStreamSample3);
    float2 blended = lerp(value4.zw * 0.003921569, value4.xy * 0.003921569, input.texcoord0.y);
    float4 instancingStreamSample4 = g_instancingStream.Load(value3.x);
    float4 instancingStreamSample5 = g_instancingStream.Load(value3.z);

    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product5, product7.x, instancingStreamSample1.z * sum8, instancingStreamSample2.x)),
        dot(float4(input.position0, 1.0),
        float4(product6, instancingStreamSample1.y * sum4.x, product7.y, instancingStreamSample2.y)),
        dot(float4(input.position0, 1.0),
        float4(product4, instancingStreamSample1.y * sum3.y, product8, instancingStreamSample2.z))), 1.0),
        g_viewProjMat);
    output.texcoord0 = float4(product9.x, ratio1.y * sum7.x, sum8 * ratio, instancingStreamSample2.w);
    output.texcoord1 = float4(product10.x, product9.y, ratio * sum7.y, instancingStreamSample1.w);
    output.texcoord2 = float4(ratio1.x * sum1, product10.y, sum9 * ratio,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(instancingStreamSample.w)));
    output.texcoord3 = float4(ratio1.x * -dot(float3(sum4.y, sum3.x, sum1), instancingStreamSample2.xyz), ratio1.y
        * -dot(float3(sum7.x, sum4.x, sum3.y), instancingStreamSample2.xyz),
        dot(float2(-dot(float3(sum8, sum7.y, sum9), instancingStreamSample2.xyz), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_instancingStream.Load(value2.z);
    output.texcoord5 = (instancingStreamSample3 - value4) * 2.004008;
    output.texcoord6 = float4(instancingStreamSample4.zw * instancingStreamSample4.xy, instancingStreamSample1.xy);
    output.texcoord7 = float4(0.0, 0.0, 0.0, 1.0);
    output.texcoord8 = 0.0;
    output.texcoord9 = float4(g_instancingStream.Load(value3.y).yx, saturate(instancingStreamSample5.zw) * 0.999
        + floor(instancingStreamSample5.xy * 999.0));

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture)
{
    PS_OUTPUT output;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 value3 = frac(input.texcoord9.zw);
    float product4 = -value3.y * 1.001001;
    float sum3 = product4 + 1.0;
    float2 value4 = floor(input.texcoord9.zw);
    float2 product5 = value3 * 1.001001;
    float product6 = value4.x * 0.001001001;
    float2 value6 = float2((0.0 < input.texcoord6.xy ? 1 : 0) + (input.texcoord6.xy < 0.0 ? -1 : 0));
    float2 sum4 = 0.5 - value6 * 0.5;
    float product7 = frac(input.texcoord2.w) * 1.001001;

    output.sv_target1 = 0.0;

    float value14;
    float3 ratio, value2, ratio1;
    float4 transformed1;

    if (!IsRenderingVirtualTexture)
    {
        float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float value = trunc(g_depthMipSkip);
        float4 transformed = mul(float4(float3(sum.xy, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x), 1.0),
            g_worldReconstructionMat);

        ratio = transformed.xyz / transformed.w;

        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);

        transformed1 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x), 1.0),
            g_worldReconstructionMat);

        float4 transformed3 = mul(float4(float3(sum.zw, 1.0
            / g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x), 1.0),
            g_worldReconstructionMat);

        ratio1 = transformed3.xyz / transformed3.w;

        float value12 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value13 = value12 >= 64.0 ? value12 - 64.0 : value12;

        value14 = value13 >= 32.0 ? value13 - 32.0 : value13;
    }
    else
    {
        float4 transformed2 = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);

        value2 = transformed2.xyz / transformed2.w;
    }

    if (!IsRenderingVirtualTexture)
    {
        value2 = transformed1.xyz / transformed1.w;
    }

    float3 sum1 = value2.x * input.texcoord0.xyz
        + (value2.y * input.texcoord1.xyz + (value2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum2 = sum1.xy * float2(0.5, -0.5) + 0.5;
    float factor = saturate(sum1.z * 2.0);
    float value5 = product5.y >= sum2.y ? lerp(product6, value3.x * 1.001001, sum2.y / product5.y)
        : lerp(product5.x, value4.y * 0.001001001, (product4 + sum2.y) / sum3);
    float sum5 = value6.x * (sum2.x * input.texcoord0.w + input.texcoord9.x) + sum4.x;
    float sum6 = value6.y * (sum2.y * input.texcoord1.w + input.texcoord9.y) + sum4.y;
    float2 sum9 = sum2 * input.texcoord4.zw + input.texcoord4.xy;
    float2 sum10 = min(max(sum9, input.texcoord4.xy), input.texcoord4.zw + input.texcoord4.xy) - sum9;
    float value11 = dot(sum10, sum10) != 0.0 ? 0.0 : 1.0;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum2.x);
    float ratio2 = (sum2.y - blended.x) / (1.0 - blended.x - blended.y);
    bool condition = ratio2 - ratio2 * ratio2 < 0.0;
    float value15;

    if (IsRenderingVirtualTexture)
    {
        value15 = 0.14285715;
    }
    else
    {
        value15 = (value14 - float(int(value14) / 8) * 8.0) * 0.14285715;
    }

    float4 bitwiseLUTMapSample = tex2Dlod(g_bitwiseLUTMapSmlSampler,
        float4(float2(floor(input.texcoord2.w) * 0.003921569, value15), 0.0, 0.0));
    float sum8, value7, sum7;
    float2 product2, product3;

    if (!IsRenderingVirtualTexture)
    {
        product2 = ((ratio.x * input.texcoord0.xy
            + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5)
            + 0.5 - sum2) * abs(input.texcoord6.xy);
        product3 = ((ratio1.x * input.texcoord0.xy
            + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5) + 0.5 - sum2) * abs(input.texcoord6.xy);
    }
    else
    {
        sum7 = sum5 * input.texcoord4.z + input.texcoord4.x;
        sum8 = sum6 * input.texcoord4.w + input.texcoord4.y;
        value7 = ddx(sum7);
    }

    float value8;

    if (!IsRenderingVirtualTexture)
    {
        value7 = input.texcoord0.w * product2.x;
    }
    else
    {
        value8 = ddx(sum8);
    }

    float value9;

    if (!IsRenderingVirtualTexture)
    {
        value8 = input.texcoord1.w * product2.y;
    }
    else
    {
        value9 = ddy(sum7);
    }

    float value10;

    if (!IsRenderingVirtualTexture)
    {
        value9 = input.texcoord0.w * product3.x;
    }
    else
    {
        value10 = ddy(sum8);
    }

    if (!IsRenderingVirtualTexture)
    {
        value10 = input.texcoord1.w * product3.y;
    }

    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler,
        float2(frac(sum5) * input.texcoord4.z + input.texcoord4.x, frac(sum6) * input.texcoord4.w + input.texcoord4.y),
        float2(value7, value8), float2(value9, value10));

    output.sv_target0 = float4(map1Sample.xyz, product7
        * ((condition ? 0.0 : 1.0) * (value11 * (factor * (value5 * map1Sample.w)))) * bitwiseLUTMapSample.x);

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 instancingStreamSample = g_instancingStream.Load(int(input.sv_instanceid0) * g_instancingParams.x
        + g_instancingParams.y + 3);

    output.sv_position0 = input.position0.w * g_viewProjMat[3] + mul(input.position0.xyz, (float3x4)g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, instancingStreamSample.zw * input.texcoord0);
    output.texcoord1 = instancingStreamSample;
    output.texcoord2 = input.color0.w;

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float2 sum = frac(input.texcoord0.xy) * input.texcoord1.zw + input.texcoord1.xy;
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, sum, ddx(input.texcoord0.zw), ddy(input.texcoord0.zw));
    float2 sum1 = min(input.texcoord1.zw + input.texcoord1.xy, max(sum, input.texcoord1.xy)) - sum;
    float product = (dot(sum1, sum1) != 0.0 ? 0.0 : input.texcoord2) * map1Sample.w;

    if (product < 0.001)
    {
        discard;
    }

    output.sv_target0 = float4(map1Sample.xyz, product);
    output.sv_target1 = 0.0;

    return output;
}

technique PBS
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSDisplacement
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSParallax
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSRoad
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(g_isRenderingVirtualTexture);
    }
}

technique RoadMesh
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

