// Decompiled by fxopack.

struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
};

struct VFogParams
{
    float fogStart;
    float fogDistance;
    uint fogTextureDepth;
    uint fogEnabled;
    float curveCConst;
    float curvePConst;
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
    float4 m_ambientTint;
    float3 m_dir;
};

struct VisibilityTunnelParams
{
    float workingDistance;
    float screenSpaceFactor;
    float nearConeRadius;
    float farConeRadius;
    float opacityPower;
    float maxAspectRatio;
    float minimumFade;
    int enabled;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct SimplifiedDeferredParams
{
    float terrainBakedShadowFactor;
    float bakedAOToShadowsMult;
    float bakedAOPower;
    float vegetationMetallicMult;
    float transmissionMult;
    float simplifiedRenderer;
    float waterReflectionAttenuation;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 lightmaskParams;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
    float4 lightmaskParams;
};

shared ubuffer PerFrame
{
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    bool g_decalsBufferEnable : DecalsBufferEnable;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    float4 g_localFogForwardParams : LocalFogForwardParams;
    float4 g_localFogForwardEnable : LocalFogForwardEnable;
    FogParams g_fogParams : FogParams;
    VFogParams g_volumetricFogParams : VolumetricFogParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMMipsNumber : PMREMMipsNumber;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    float4 g_particlesParams : ParticlesParams;
    float g_maxDetailDistance : MaxDetailDistance;
    VisibilityTunnelParams g_visTunnelParticlesParams : VisibilityTunnelParticlesParams;
    VisibilityTunnelParams g_visTunnelObjectsParams : VisibilityTunnelObjectsParams;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterShadingParams : ClusterShadingParams;
    SimplifiedDeferredParams g_simplifiedDeferredParams : SimplifiedDeferredParams;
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
    float4 g_lastCameraPos : LastCameraPos;
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
int g_blendMode;
float g_backBufferWidth;
float g_backBufferHeight;
float g_billboardDepth;
float g_billboardThickness;
float4 g_gfViewRect;
float4 g_spriteRect;
float4x4 g_transform;
float4x4 g_prevOffsetMatrix;
float4x4 g_offsetMatrix;
float4 g_spriteUVScaleOffset;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D g_deviceDepthMap;
Texture2D g_spriteStatic;
Texture2D g_backBufferStatic;
Texture2D g_maskStatic;
RWTexture2D g_blendBuffer;
RWTexture2D g_mask;

SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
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
sampler g_backBufferStaticSampler = sampler_state
{
    Texture = g_backBufferStatic;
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

sampler g_deviceDepthMapSampler = sampler_state
{
    Texture = g_deviceDepthMap;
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

sampler g_spriteStaticSampler_1 = sampler_state
{
    Texture = g_spriteStatic;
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

sampler g_spriteStaticSampler = sampler_state
{
    Texture = g_spriteStatic;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float2 texcoord3 : TEXCOORD3;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    static const float4 fxo_icb_3[6] =
    {
        asfloat(uint4(0u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 0u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((asfloat((asint(v0.xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
    r1.w = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_235 = float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).zwzz + float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_235)).xy;
    r1.z = asuint(((1.0f).xxxx)).z;
    r0.yzw = asuint((asuint(v0.xxxx) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r1.wwyz))).yzw;
    precise float4 fxo_shader_fxo_precise_604 = mad(asfloat(r0.xxxx), asfloat(r1.xyzx), asfloat(r0.yzwy));
    r0.xyz = asuint((fxo_shader_fxo_precise_604)).xyz;
    r2.xy = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xyxx)).xy;
    r2.z = asuint(((1.0f).xxxx)).z;
    r3.xyzw = asuint((asfloat((asint(v0.xxxx) == asint(float4(asfloat(2u), asfloat(3u), asfloat(4u), asfloat(5u)))) ? 0xffffffffu : 0u))).xyzw;
    r3.xyzw = (r3.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
    precise float4 fxo_shader_fxo_precise_1086 = mad(asfloat(r3.xxxx), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1086)).xyz;
    precise float4 fxo_shader_fxo_precise_1230 = mad(asfloat(r3.yyyy), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1230)).xyz;
    precise float4 fxo_shader_fxo_precise_1374 = mad(asfloat(r3.zzzz), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1374)).xyz;
    r1.y = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).yyyy)).y;
    precise float4 fxo_shader_fxo_precise_1618 = mad(asfloat(r3.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1618)).xyz;
    r1.x = asuint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww)).x;
    r1.y = asuint((float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx)).y;
    r2.x = asuint(((0.5f).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2017 = (2.0f).xxxx / float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_2017)).y;
    precise float4 fxo_shader_fxo_precise_2191 = asfloat(r1.xyxx) * asfloat(r2.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_2191)).xy;
    r2.x = asuint(((-asfloat(r2.yyyy)))).x;
    precise float4 fxo_shader_fxo_precise_2355 = asfloat(r1.yyyy) * (0.5f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_2355)).y;
    o0.y = (dot(asfloat(r0.yzyy).xy, asfloat(r2.xyxx).xy).xxxx).y;
    precise float4 fxo_shader_fxo_precise_2535 = (2.0f).xxxx / float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww;
    r2.x = asuint((fxo_shader_fxo_precise_2535)).x;
    precise float4 fxo_shader_fxo_precise_2724 = (-asfloat(r1.xxxx)) * asfloat(r2.xxxx);
    r2.y = asuint((fxo_shader_fxo_precise_2724)).y;
    o0.x = (dot(asfloat(r0.xzxx).xy, asfloat(r2.xyxx).xy).xxxx).x;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    r0.x = asuint((v0.xxxx)).x;
    o1.xy = (fxo_icb_3[asuint((asfloat(r0.xxxx)).x)].xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xyzw = asuint((tex2Dlod(g_spriteStaticSampler_1, float4(v1.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    o0.xyzw = (saturate(asfloat(r0.xyzw))).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[74];
    fxo_shader_fxo_cb_1[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_1[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_1[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_1[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_1[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_1[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_1[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_1[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_1[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_1[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_1[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_71)).xyz;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzx) * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_358)).xyz;
    precise float4 fxo_shader_fxo_precise_533 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_533)).xyz;
    precise float4 fxo_shader_fxo_precise_822 = mad(asfloat(r1.xyzx), float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_822)).xyz;
    r0.w = asuint((asfloat(uint4(v0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_1067 = (-asfloat(r0.xyzx)) + fxo_shader_fxo_cb_1[(36 + asuint((asfloat(r0.wwww)).x))].xyzx;
    o1.xyz = (fxo_shader_fxo_precise_1067).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    o0.xyzw = (tex2D(g_backBufferStaticSampler, v2.xyxx.xy).xyzw).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    static const float4 fxo_icb_0[6] =
    {
        asfloat(uint4(0u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 0u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((asfloat((asint(v0.xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
    r1.w = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_235 = float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).zwzz + float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_235)).xy;
    r1.z = asuint(((1.0f).xxxx)).z;
    r0.yzw = asuint((asuint(v0.xxxx) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r1.wwyz))).yzw;
    precise float4 fxo_shader_fxo_precise_604 = mad(asfloat(r0.xxxx), asfloat(r1.xyzx), asfloat(r0.yzwy));
    r0.xyz = asuint((fxo_shader_fxo_precise_604)).xyz;
    r2.xy = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyxx)).xy;
    r2.z = asuint(((1.0f).xxxx)).z;
    r3.xyzw = asuint((asfloat((asint(v0.xxxx) == asint(float4(asfloat(2u), asfloat(3u), asfloat(4u), asfloat(5u)))) ? 0xffffffffu : 0u))).xyzw;
    r3.xyzw = (r3.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
    precise float4 fxo_shader_fxo_precise_1086 = mad(asfloat(r3.xxxx), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1086)).xyz;
    precise float4 fxo_shader_fxo_precise_1230 = mad(asfloat(r3.yyyy), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1230)).xyz;
    precise float4 fxo_shader_fxo_precise_1374 = mad(asfloat(r3.zzzz), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1374)).xyz;
    r1.y = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).yyyy)).y;
    precise float4 fxo_shader_fxo_precise_1618 = mad(asfloat(r3.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1618)).xyz;
    r1.x = asuint(((-float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).zzzz))).x;
    r1.y = asuint(((-float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).zzzz))).y;
    r1.z = asuint(((-float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).zzzz))).z;
    o0.z = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).z;
    r1.x = asuint((float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).wwww)).x;
    r1.y = asuint((float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).wwww)).y;
    r1.z = asuint((float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).wwww)).z;
    o0.w = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).w;
    r1.z = asuint(((0.5f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_2617 = float4(2.0f, 2.0f, 0.0f, 0.0f) / float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).zwzz;
    r1.xy = asuint((fxo_shader_fxo_precise_2617)).xy;
    precise float4 fxo_shader_fxo_precise_2810 = asfloat(r1.zyzz) * float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).zwzz;
    r2.xy = asuint((fxo_shader_fxo_precise_2810)).xy;
    precise float4 fxo_shader_fxo_precise_2989 = asfloat(r1.xxxx) * (-asfloat(r2.xxxx));
    r1.w = asuint((fxo_shader_fxo_precise_2989)).w;
    precise float4 fxo_shader_fxo_precise_3110 = asfloat(r2.yyyy) * (0.5f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_3110)).y;
    r3.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).x;
    r3.y = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).y;
    r3.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).z;
    r2.x = asuint(((-asfloat(r1.yyyy)))).x;
    o0.x = (dot(asfloat(r0.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx).x;
    r1.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).x;
    r1.y = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).y;
    r1.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).z;
    o0.y = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).y;
    r1.yw = asuint((float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).wwww)).yw;
    r2.x = asuint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww)).x;
    r2.y = asuint((float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_4614 = (2.0f).xxxx / float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_4614)).y;
    r3.xz = asuint((float4(0.5f, 0.0f, 1.0f, 0.0f))).xz;
    precise float4 fxo_shader_fxo_precise_4845 = asfloat(r2.xyxx) * asfloat(r3.xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_4845)).xy;
    r3.x = asuint(((-asfloat(r3.yyyy)))).x;
    precise float4 fxo_shader_fxo_precise_5009 = (2.0f).xxxx / float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww;
    r4.x = asuint((fxo_shader_fxo_precise_5009)).x;
    precise float4 fxo_shader_fxo_precise_5198 = (-asfloat(r2.xxxx)) * asfloat(r4.xxxx);
    r4.y = asuint((fxo_shader_fxo_precise_5198)).y;
    precise float4 fxo_shader_fxo_precise_5319 = asfloat(r2.yyyy) * (0.5f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_5319)).y;
    r3.w = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xxxx)).w;
    r1.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r2.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).x;
    r5.x = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r6.x = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r5.yw = asuint((float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).wwww)).yw;
    r2.y = asuint((dot(asfloat(r5.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).y;
    r6.yw = asuint((float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).wwww)).yw;
    r2.z = asuint((dot(asfloat(r6.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).z;
    r2.z = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
    r1.x = asuint(((1.0f).xxxx)).x;
    r1.y = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).yyyy)).y;
    r1.z = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r4.x = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).x;
    r5.z = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r6.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r4.z = asuint((dot(asfloat(r6.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).z;
    r4.y = asuint((dot(asfloat(r5.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).y;
    r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_7376 = asfloat(r2.zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_7376)).xy;
    precise float4 fxo_shader_fxo_precise_7510 = asfloat(r2.zzzw) + float4(g_offsetMatrix[3][0], g_offsetMatrix[3][1], g_offsetMatrix[3][2], g_offsetMatrix[3][3]).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_7510)).zw;
    precise float4 fxo_shader_fxo_precise_7713 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_7713)).xy;
    precise float4 fxo_shader_fxo_precise_7847 = mad(asfloat(r0.xxxy), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    o1.zw = (fxo_shader_fxo_precise_7847).zw;
    r0.x = asuint((v0.xxxx)).x;
    o1.xy = (fxo_icb_0[asuint((asfloat(r0.xxxx)).x)].xyxx).xy;
    precise float4 fxo_shader_fxo_precise_8104 = asfloat(r0.zwzz) + float4(g_prevOffsetMatrix[3][0], g_prevOffsetMatrix[3][1], g_prevOffsetMatrix[3][2], g_prevOffsetMatrix[3][3]).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_8104)).xy;
    precise float4 fxo_shader_fxo_precise_8323 = asfloat(r0.xyzw) + float4(1.0f, 1.0f, 1.0f, 1.0f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_8323)).xyzw;
    precise float4 fxo_shader_fxo_precise_8461 = asfloat(r0.xyzw) * float4(0.5f, 0.5f, 0.5f, 0.5f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_8461)).xyzw;
    precise float4 fxo_shader_fxo_precise_8599 = mad(asfloat(r0.zwzz), float4(1.0f, -1.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f));
    o2.xy = (fxo_shader_fxo_precise_8599).xy;
    precise float4 fxo_shader_fxo_precise_8761 = mad(asfloat(r0.xxxy), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    o2.zw = (fxo_shader_fxo_precise_8761).zw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o1.zw;
    output.texcoord2 = o2.xy;
    output.texcoord3 = o2.zw;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v1.zw = input.texcoord1;
    v2.xy = input.texcoord2;
    v2.zw = input.texcoord3;

    r0.xyzw = asuint((g_backBufferStatic.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, v1.zwzz.xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r0.xyz = asuint((saturate(asfloat(r0.xyzx)))).xyz;
    r1.xyzw = asuint((g_spriteStatic.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, v1.xyxx.xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r1.xyz = asuint((saturate(asfloat(r1.xyzx)))).xyz;
    switch (asint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).zzzz).x)) {
        case 0:
        break;
        case 1:
        precise float4 fxo_shader_fxo_precise_534 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_534)).xyz;
        break;
        case 2:
        precise float4 fxo_shader_fxo_precise_693 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_693)).xyz;
        precise float4 fxo_shader_fxo_precise_834 = (-asfloat(r1.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r3.xyz = asuint((fxo_shader_fxo_precise_834)).xyz;
        precise float4 fxo_shader_fxo_precise_975 = mad((-asfloat(r2.xyzx)), asfloat(r3.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_975)).xyz;
        break;
        case 3:
        r2.xyz = asuint((asfloat((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r0.xyzx)) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_shader_fxo_precise_1285 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r3.xyz = asuint((fxo_shader_fxo_precise_1285)).xyz;
        precise float4 fxo_shader_fxo_precise_1432 = asfloat(r3.xyzx) + asfloat(r3.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_1432)).xyz;
        precise float4 fxo_shader_fxo_precise_1562 = (-asfloat(r1.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r4.xyz = asuint((fxo_shader_fxo_precise_1562)).xyz;
        precise float4 fxo_shader_fxo_precise_1709 = mad((-asfloat(r3.xyzx)), asfloat(r4.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r3.xyz = asuint((fxo_shader_fxo_precise_1709)).xyz;
        precise float4 fxo_shader_fxo_precise_1878 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_1878)).xyz;
        precise float4 fxo_shader_fxo_precise_2008 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_2008)).xyz;
        r1.xyz = asuint((asuint(asfloat(r2.xyzx)) != 0u ? asfloat(r3.xyzx) : asfloat(r4.xyzx))).xyz;
        break;
        case 4:
        r1.xyz = asuint((min(asfloat(r0.xyzx), asfloat(r1.xyzx)))).xyz;
        break;
        case 5:
        r1.xyz = asuint((max(asfloat(r0.xyzx), asfloat(r1.xyzx)))).xyz;
        break;
        case 6:
        precise float4 fxo_shader_fxo_precise_2476 = (-asfloat(r1.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_2476)).xyz;
        precise float4 fxo_shader_fxo_precise_2623 = asfloat(r0.xyzx) / asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_2623)).xyz;
        r1.xyz = asuint((min(asfloat(r2.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f)))).xyz;
        break;
        case 7:
        precise float4 fxo_shader_fxo_precise_2870 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_2870)).xyz;
        precise float4 fxo_shader_fxo_precise_3017 = asfloat(r2.xyzx) / asfloat(r1.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_3017)).xyz;
        precise float4 fxo_shader_fxo_precise_3147 = (-asfloat(r2.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_3147)).xyz;
        r1.xyz = asuint((max(asfloat(r2.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xyz;
        break;
        case 8:
        r2.xyz = asuint((asfloat((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r1.xyzx)) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_shader_fxo_precise_3523 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r3.xyz = asuint((fxo_shader_fxo_precise_3523)).xyz;
        precise float4 fxo_shader_fxo_precise_3670 = asfloat(r1.xyzx) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
        r4.xyz = asuint((fxo_shader_fxo_precise_3670)).xyz;
        precise float4 fxo_shader_fxo_precise_3814 = mad((-asfloat(r4.xyzx)), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r4.xyz = asuint((fxo_shader_fxo_precise_3814)).xyz;
        precise float4 fxo_shader_fxo_precise_3997 = mad((-asfloat(r3.xyzx)), asfloat(r4.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r3.xyz = asuint((fxo_shader_fxo_precise_3997)).xyz;
        precise float4 fxo_shader_fxo_precise_4166 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_4166)).xyz;
        precise float4 fxo_shader_fxo_precise_4296 = asfloat(r4.xyzx) + asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_4296)).xyz;
        r1.xyz = asuint((asuint(asfloat(r2.xyzx)) != 0u ? asfloat(r3.xyzx) : asfloat(r4.xyzx))).xyz;
        break;
        case 9:
        precise float4 fxo_shader_fxo_precise_4558 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r2.xyz = asuint((fxo_shader_fxo_precise_4558)).xyz;
        precise float4 fxo_shader_fxo_precise_4705 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_4705)).xyz;
        precise float4 fxo_shader_fxo_precise_4835 = (-asfloat(r1.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r4.xyz = asuint((fxo_shader_fxo_precise_4835)).xyz;
        precise float4 fxo_shader_fxo_precise_4982 = mad((-asfloat(r2.xyzx)), asfloat(r4.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r2.xyz = asuint((fxo_shader_fxo_precise_4982)).xyz;
        precise float4 fxo_shader_fxo_precise_5151 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_5151)).xyz;
        precise float4 fxo_shader_fxo_precise_5281 = mad(asfloat(r3.xyzx), asfloat(r1.xyzx), asfloat(r2.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5281)).xyz;
        break;
        case 10:
        precise float4 fxo_shader_fxo_precise_5465 = asfloat(r0.xyzx) + (-asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5465)).xyz;
        r1.xyz = asuint((abs(asfloat(r1.xyzx)))).xyz;
        break;
        case 11:
        precise float4 fxo_shader_fxo_precise_5684 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_5684)).xyz;
        precise float4 fxo_shader_fxo_precise_5814 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_5814)).xyz;
        precise float4 fxo_shader_fxo_precise_5944 = mad((-asfloat(r3.xyzx)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r2.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5944)).xyz;
        break;
        case 12:
        r0.w = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).w;
        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r0.xxxx)))).w;
        r1.w = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).w;
        r1.w = asuint((min(asfloat(r0.xxxx), asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_6417 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r2.z = asuint((fxo_shader_fxo_precise_6417)).z;
        r3.xy = asuint((asfloat((asfloat(r1.yzyy) >= asfloat(r1.xxxx)) ? 0xffffffffu : 0u))).xy;
        r0.w = (r3.yyyy & r3.xxxx).w;
        if (asuint((asfloat(r0.wwww)).x) != 0u) {
            r0.w = asuint((asfloat((asfloat(r1.zzzz) >= asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).w;
            r3.zw = asuint((asfloat((asfloat(r1.xxxx) < asfloat(r1.zzzy)) ? 0xffffffffu : 0u))).zw;
            precise float4 fxo_shader_fxo_precise_6930 = (-asfloat(r1.xxxx)) + asfloat(r1.zyzz);
            r4.xy = asuint((fxo_shader_fxo_precise_6930)).xy;
            precise float4 fxo_shader_fxo_precise_7069 = asfloat(r2.zzzz) * asfloat(r4.yyyx);
            r4.zw = asuint((fxo_shader_fxo_precise_7069)).zw;
            precise float4 fxo_shader_fxo_precise_7205 = asfloat(r4.zwzz) / asfloat(r4.xyxx);
            r2.xy = asuint((fxo_shader_fxo_precise_7205)).xy;
            r4.yz = (r2.xxzx & r3.zzzz).yz;
            r5.yz = (r2.zzyz & r3.wwww).yz;
            r4.x = asuint(((0.0f).xxxx)).x;
            r5.x = asuint(((0.0f).xxxx)).x;
            r4.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzx) : asfloat(r5.xyzx))).xyz;
        }
        else {
            r3.zw = asuint((asfloat((asfloat(r1.xxxz) >= asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).zw;
            r0.w = (r3.wwww & r3.zzzz).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                r3.zw = asuint((asfloat((asfloat(r1.yyyy) < asfloat(r1.zzzx)) ? 0xffffffffu : 0u))).zw;
                precise float4 fxo_shader_fxo_precise_7948 = (-asfloat(r1.yyyy)) + asfloat(r1.zxzz);
                r5.xy = asuint((fxo_shader_fxo_precise_7948)).xy;
                precise float4 fxo_shader_fxo_precise_8095 = asfloat(r2.zzzz) * asfloat(r5.yyyx);
                r5.zw = asuint((fxo_shader_fxo_precise_8095)).zw;
                precise float4 fxo_shader_fxo_precise_8239 = asfloat(r5.zwzz) / asfloat(r5.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_8239)).xy;
                r5.xy = (r2.xzxx & r3.zzzz).xy;
                r3.zw = (r2.zzzy & r3.wwww).zw;
                r4.xz = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r5.xxyx) : asfloat(r3.zzwz))).xz;
                r4.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r3.yz = asuint((asfloat((asfloat(r1.zzzz) < asfloat(r1.yyxy)) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_shader_fxo_precise_8771 = (-asfloat(r1.zzzz)) + asfloat(r1.yxyy);
                r5.xy = asuint((fxo_shader_fxo_precise_8771)).xy;
                precise float4 fxo_shader_fxo_precise_8918 = asfloat(r2.zzzz) * asfloat(r5.yyyx);
                r5.zw = asuint((fxo_shader_fxo_precise_8918)).zw;
                precise float4 fxo_shader_fxo_precise_9062 = asfloat(r5.zwzz) / asfloat(r5.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_9062)).xy;
                r2.xyzw = (r2.xzzy & r3.yyzz).xyzw;
                r4.xy = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.xyxx) : asfloat(r2.zwzz))).xy;
                r4.z = asuint(((0.0f).xxxx)).z;
            }
        }
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((dot(asfloat(r4.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_9629 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_9629)).w;
        precise float4 fxo_shader_fxo_precise_9758 = asfloat(r0.wwww) + asfloat(r4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9758)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((min(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.xxxx)))).w;
        r2.w = asuint((max(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r2.w = asuint((max(asfloat(r2.wwww), asfloat(r2.xxxx)))).w;
        r3.x = asuint((asfloat((asfloat(r1.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_10349 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r1.w = asuint((fxo_shader_fxo_precise_10349)).w;
        precise float4 fxo_shader_fxo_precise_10480 = asfloat(r0.wwww) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_10480)).w;
        precise float4 fxo_shader_fxo_precise_10608 = (-asfloat(r0.wwww)) + asfloat(r2.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_10608)).yzw;
        precise float4 fxo_shader_fxo_precise_10743 = mad(asfloat(r1.wwww), asfloat(r3.yyzw), asfloat(r0.wwww));
        r3.yzw = asuint((fxo_shader_fxo_precise_10743)).yzw;
        r2.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yzwy) : asfloat(r2.xyzx))).xyz;
        r1.w = asuint((asfloat(((1.0f).xxxx < asfloat(r2.wwww)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_11088 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_11088)).x;
        precise float4 fxo_shader_fxo_precise_11215 = (-asfloat(r0.wwww)) + asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_11215)).w;
        precise float4 fxo_shader_fxo_precise_11346 = asfloat(r3.xxxx) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_11346)).w;
        precise float4 fxo_shader_fxo_precise_11474 = (-asfloat(r0.wwww)) + asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_11474)).xyz;
        precise float4 fxo_shader_fxo_precise_11609 = mad(asfloat(r2.wwww), asfloat(r3.xyzx), asfloat(r0.wwww));
        r3.xyz = asuint((fxo_shader_fxo_precise_11609)).xyz;
        r1.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xyzx) : asfloat(r2.xyzx))).xyz;
        break;
        case 13:
        r0.w = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).w;
        r0.w = asuint((max(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
        r1.w = asuint((min(asfloat(r1.zzzz), asfloat(r1.yyyy)))).w;
        r1.w = asuint((min(asfloat(r1.wwww), asfloat(r1.xxxx)))).w;
        precise float4 fxo_shader_fxo_precise_12168 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r2.z = asuint((fxo_shader_fxo_precise_12168)).z;
        r3.xy = asuint((asfloat((asfloat(r0.yzyy) >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).xy;
        r0.w = (r3.yyyy & r3.xxxx).w;
        if (asuint((asfloat(r0.wwww)).x) != 0u) {
            r0.w = asuint((asfloat((asfloat(r0.zzzz) >= asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).w;
            r3.zw = asuint((asfloat((asfloat(r0.xxxx) < asfloat(r0.zzzy)) ? 0xffffffffu : 0u))).zw;
            precise float4 fxo_shader_fxo_precise_12683 = (-asfloat(r0.xxxx)) + asfloat(r0.zyzz);
            r4.xy = asuint((fxo_shader_fxo_precise_12683)).xy;
            precise float4 fxo_shader_fxo_precise_12824 = asfloat(r2.zzzz) * asfloat(r4.yyyx);
            r4.zw = asuint((fxo_shader_fxo_precise_12824)).zw;
            precise float4 fxo_shader_fxo_precise_12962 = asfloat(r4.zwzz) / asfloat(r4.xyxx);
            r2.xy = asuint((fxo_shader_fxo_precise_12962)).xy;
            r4.yz = (r2.xxzx & r3.zzzz).yz;
            r5.yz = (r2.zzyz & r3.wwww).yz;
            r4.x = asuint(((0.0f).xxxx)).x;
            r5.x = asuint(((0.0f).xxxx)).x;
            r4.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r4.xyzx) : asfloat(r5.xyzx))).xyz;
        }
        else {
            r3.zw = asuint((asfloat((asfloat(r0.xxxz) >= asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).zw;
            r0.w = (r3.wwww & r3.zzzz).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                r3.zw = asuint((asfloat((asfloat(r0.yyyy) < asfloat(r0.zzzx)) ? 0xffffffffu : 0u))).zw;
                precise float4 fxo_shader_fxo_precise_13709 = (-asfloat(r0.yyyy)) + asfloat(r0.zxzz);
                r5.xy = asuint((fxo_shader_fxo_precise_13709)).xy;
                precise float4 fxo_shader_fxo_precise_13858 = asfloat(r2.zzzz) * asfloat(r5.yyyx);
                r5.zw = asuint((fxo_shader_fxo_precise_13858)).zw;
                precise float4 fxo_shader_fxo_precise_14004 = asfloat(r5.zwzz) / asfloat(r5.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_14004)).xy;
                r5.xy = (r2.xzxx & r3.zzzz).xy;
                r3.zw = (r2.zzzy & r3.wwww).zw;
                r4.xz = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r5.xxyx) : asfloat(r3.zzwz))).xz;
                r4.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r3.yz = asuint((asfloat((asfloat(r0.zzzz) < asfloat(r0.yyxy)) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_shader_fxo_precise_14539 = (-asfloat(r0.zzzz)) + asfloat(r0.yxyy);
                r5.xy = asuint((fxo_shader_fxo_precise_14539)).xy;
                precise float4 fxo_shader_fxo_precise_14688 = asfloat(r2.zzzz) * asfloat(r5.yyyx);
                r5.zw = asuint((fxo_shader_fxo_precise_14688)).zw;
                precise float4 fxo_shader_fxo_precise_14834 = asfloat(r5.zwzz) / asfloat(r5.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_14834)).xy;
                r2.xyzw = (r2.xzzy & r3.yyzz).xyzw;
                r4.xy = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.xyxx) : asfloat(r2.zwzz))).xy;
                r4.z = asuint(((0.0f).xxxx)).z;
            }
        }
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((dot(asfloat(r4.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_15410 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_15410)).w;
        precise float4 fxo_shader_fxo_precise_15541 = asfloat(r0.wwww) + asfloat(r4.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_15541)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((min(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.xxxx)))).w;
        r2.w = asuint((max(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r2.w = asuint((max(asfloat(r2.wwww), asfloat(r2.xxxx)))).w;
        r3.x = asuint((asfloat((asfloat(r1.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_16134 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r1.w = asuint((fxo_shader_fxo_precise_16134)).w;
        precise float4 fxo_shader_fxo_precise_16265 = asfloat(r0.wwww) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_16265)).w;
        precise float4 fxo_shader_fxo_precise_16393 = (-asfloat(r0.wwww)) + asfloat(r2.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_16393)).yzw;
        precise float4 fxo_shader_fxo_precise_16528 = mad(asfloat(r1.wwww), asfloat(r3.yyzw), asfloat(r0.wwww));
        r3.yzw = asuint((fxo_shader_fxo_precise_16528)).yzw;
        r2.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yzwy) : asfloat(r2.xyzx))).xyz;
        r1.w = asuint((asfloat(((1.0f).xxxx < asfloat(r2.wwww)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_16873 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_16873)).x;
        precise float4 fxo_shader_fxo_precise_17000 = (-asfloat(r0.wwww)) + asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_17000)).w;
        precise float4 fxo_shader_fxo_precise_17131 = asfloat(r3.xxxx) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_17131)).w;
        precise float4 fxo_shader_fxo_precise_17259 = (-asfloat(r0.wwww)) + asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_17259)).xyz;
        precise float4 fxo_shader_fxo_precise_17394 = mad(asfloat(r2.wwww), asfloat(r3.xyzx), asfloat(r0.wwww));
        r3.xyz = asuint((fxo_shader_fxo_precise_17394)).xyz;
        r1.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xyzx) : asfloat(r2.xyzx))).xyz;
        break;
        case 14:
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((dot(asfloat(r1.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_17879 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_17879)).w;
        precise float4 fxo_shader_fxo_precise_18010 = asfloat(r0.wwww) + asfloat(r1.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_18010)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((min(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.xxxx)))).w;
        r2.w = asuint((max(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r2.w = asuint((max(asfloat(r2.wwww), asfloat(r2.xxxx)))).w;
        r3.x = asuint((asfloat((asfloat(r1.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_18603 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r1.w = asuint((fxo_shader_fxo_precise_18603)).w;
        precise float4 fxo_shader_fxo_precise_18734 = asfloat(r0.wwww) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_18734)).w;
        precise float4 fxo_shader_fxo_precise_18862 = (-asfloat(r0.wwww)) + asfloat(r2.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_18862)).yzw;
        precise float4 fxo_shader_fxo_precise_18997 = mad(asfloat(r1.wwww), asfloat(r3.yyzw), asfloat(r0.wwww));
        r3.yzw = asuint((fxo_shader_fxo_precise_18997)).yzw;
        r2.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yzwy) : asfloat(r2.xyzx))).xyz;
        r1.w = asuint((asfloat(((1.0f).xxxx < asfloat(r2.wwww)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_19342 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_19342)).x;
        precise float4 fxo_shader_fxo_precise_19469 = (-asfloat(r0.wwww)) + asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_19469)).w;
        precise float4 fxo_shader_fxo_precise_19600 = asfloat(r3.xxxx) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_19600)).w;
        precise float4 fxo_shader_fxo_precise_19728 = (-asfloat(r0.wwww)) + asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_19728)).xyz;
        precise float4 fxo_shader_fxo_precise_19863 = mad(asfloat(r2.wwww), asfloat(r3.xyzx), asfloat(r0.wwww));
        r3.xyz = asuint((fxo_shader_fxo_precise_19863)).xyz;
        r1.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xyzx) : asfloat(r2.xyzx))).xyz;
        break;
        case 15:
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_20348 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_20348)).w;
        precise float4 fxo_shader_fxo_precise_20479 = asfloat(r0.wwww) + asfloat(r0.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_20479)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r1.w = asuint((min(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r1.w = asuint((min(asfloat(r1.wwww), asfloat(r2.xxxx)))).w;
        r2.w = asuint((max(asfloat(r2.zzzz), asfloat(r2.yyyy)))).w;
        r2.w = asuint((max(asfloat(r2.wwww), asfloat(r2.xxxx)))).w;
        r3.x = asuint((asfloat((asfloat(r1.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_21072 = asfloat(r0.wwww) + (-asfloat(r1.wwww));
        r1.w = asuint((fxo_shader_fxo_precise_21072)).w;
        precise float4 fxo_shader_fxo_precise_21203 = asfloat(r0.wwww) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_21203)).w;
        precise float4 fxo_shader_fxo_precise_21331 = (-asfloat(r0.wwww)) + asfloat(r2.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_21331)).yzw;
        precise float4 fxo_shader_fxo_precise_21466 = mad(asfloat(r1.wwww), asfloat(r3.yyzw), asfloat(r0.wwww));
        r3.yzw = asuint((fxo_shader_fxo_precise_21466)).yzw;
        r2.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yzwy) : asfloat(r2.xyzx))).xyz;
        r1.w = asuint((asfloat(((1.0f).xxxx < asfloat(r2.wwww)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_21811 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_21811)).x;
        precise float4 fxo_shader_fxo_precise_21938 = (-asfloat(r0.wwww)) + asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_21938)).w;
        precise float4 fxo_shader_fxo_precise_22069 = asfloat(r3.xxxx) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_22069)).w;
        precise float4 fxo_shader_fxo_precise_22197 = (-asfloat(r0.wwww)) + asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_22197)).xyz;
        precise float4 fxo_shader_fxo_precise_22332 = mad(asfloat(r2.wwww), asfloat(r3.xyzx), asfloat(r0.wwww));
        r3.xyz = asuint((fxo_shader_fxo_precise_22332)).xyz;
        r1.xyz = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xyzx) : asfloat(r2.xyzx))).xyz;
        break;
        case 16:
        precise float4 fxo_shader_fxo_precise_22619 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_22619)).xyz;
        break;
        default:
        break;
    }
    o0.xyz = (asfloat(r1.xyzx)).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    r0.xy = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_84 = asfloat(r0.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_84)).xy;
    precise float4 fxo_shader_fxo_precise_210 = asfloat(r0.xyxx) / float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_210)).xy;
    precise float4 fxo_shader_fxo_precise_387 = mad(asfloat(r0.xyxx), float4(g_spriteUVScaleOffset.x, g_spriteUVScaleOffset.y, g_spriteUVScaleOffset.z, g_spriteUVScaleOffset.w).xyxx, float4(g_spriteUVScaleOffset.x, g_spriteUVScaleOffset.y, g_spriteUVScaleOffset.z, g_spriteUVScaleOffset.w).zwzz);
    r0.xy = asuint((fxo_shader_fxo_precise_387)).xy;
    precise float4 fxo_shader_fxo_precise_717 = float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xyyy + float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyyy;
    r1.xyzw = asuint((fxo_shader_fxo_precise_717)).xyzw;
    r1.xyzw = asuint((asfloat(int4(asfloat(r1.xyzw))))).xyzw;
    const uint4 fxo_shader_fxo_dispatch_offset_77 = r1;
    r1.xyzw = (r1.xyzw + asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy)).xyzw;
    r0.z = asuint((((float4)asfloat(asuint(g_blendBuffer[asint(asfloat(r1.xwww)).xy]))).yzxw)).z;
    r0.w = (r0.zzzz >> ((24u).xxxx & 31u)).w;
    r0.w = asuint((float4(r0.wwww))).w;
    precise float4 fxo_shader_fxo_precise_1331 = asfloat(r0.wwww) * (0.003921569f).xxxx;
    r2.x = asuint((fxo_shader_fxo_precise_1331)).x;
    r3.xy = asuint((asfloat((asuint(asfloat(r0.zzzz)) >> (asuint(float4(asfloat(8u), asfloat(16u), 0.0f, 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u) != 0u)))))).xy;
    r3.yz = asuint((float4(r3.xxyx))).yz;
    r0.z = (r0.zzzz & (255u).xxxx).z;
    r3.x = asuint((float4(r0.zzzz))).x;
    precise float4 fxo_shader_fxo_precise_1830 = asfloat(r3.zzyx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f);
    r2.yzw = asuint((fxo_shader_fxo_precise_1830)).yzw;
    r0.xyzw = asuint((tex2Dlod(g_spriteStaticSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.xyzw = asuint((saturate(asfloat(r0.xyzw)))).xyzw;
    r3.w = asuint((max(asfloat(r0.wwww), (1e-06f).xxxx))).w;
    precise float4 fxo_shader_fxo_precise_2199 = asfloat(r0.xyzx) / asfloat(r3.wwww);
    r0.xyz = asuint((fxo_shader_fxo_precise_2199)).xyz;
    r4.yzw = asuint((min(asfloat(r0.zzyx), float4(0.0f, 1.0f, 1.0f, 1.0f)))).yzw;
    switch (asint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).zzzz).x)) {
        case 0:
        break;
        case 1:
        precise float4 fxo_shader_fxo_precise_2569 = asfloat(r2.yyzw) * asfloat(r4.yyzw);
        r4.yzw = asuint((fxo_shader_fxo_precise_2569)).yzw;
        break;
        case 2:
        precise float4 fxo_shader_fxo_precise_2730 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r0.xyz = asuint((fxo_shader_fxo_precise_2730)).xyz;
        precise float4 fxo_shader_fxo_precise_2913 = (-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r5.xyz = asuint((fxo_shader_fxo_precise_2913)).xyz;
        precise float4 fxo_shader_fxo_precise_3060 = mad((-asfloat(r0.zzyx)), asfloat(r5.zzyx), float4(0.0f, 1.0f, 1.0f, 1.0f));
        r4.yzw = asuint((fxo_shader_fxo_precise_3060)).yzw;
        break;
        case 3:
        r0.xyz = asuint((asfloat((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r2.wzyw)) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_shader_fxo_precise_3372 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r5.xyz = asuint((fxo_shader_fxo_precise_3372)).xyz;
        precise float4 fxo_shader_fxo_precise_3555 = asfloat(r5.xyzx) + asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_3555)).xyz;
        precise float4 fxo_shader_fxo_precise_3685 = (-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r6.xyz = asuint((fxo_shader_fxo_precise_3685)).xyz;
        precise float4 fxo_shader_fxo_precise_3832 = mad((-asfloat(r5.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r5.xyz = asuint((fxo_shader_fxo_precise_3832)).xyz;
        precise float4 fxo_shader_fxo_precise_4001 = asfloat(r3.xyzx) * asfloat(r4.wzyw);
        r6.xyz = asuint((fxo_shader_fxo_precise_4001)).xyz;
        precise float4 fxo_shader_fxo_precise_4131 = asfloat(r6.xyzx) * float4(0.007843138f, 0.007843138f, 0.007843138f, 0.0f);
        r6.xyz = asuint((fxo_shader_fxo_precise_4131)).xyz;
        r4.yzw = asuint((asuint(asfloat(r0.zzyx)) != 0u ? asfloat(r5.zzyx) : asfloat(r6.zzyx))).yzw;
        break;
        case 4:
        r4.yzw = asuint((min(asfloat(r2.yyzw), asfloat(r4.yyzw)))).yzw;
        break;
        case 5:
        r4.yzw = asuint((max(asfloat(r2.yyzw), asfloat(r4.yyzw)))).yzw;
        break;
        case 6:
        precise float4 fxo_shader_fxo_precise_4613 = (-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r0.xyz = asuint((fxo_shader_fxo_precise_4613)).xyz;
        precise float4 fxo_shader_fxo_precise_4760 = asfloat(r2.wzyw) / asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_4760)).xyz;
        r4.yzw = asuint((min(asfloat(r0.zzyx), float4(0.0f, 1.0f, 1.0f, 1.0f)))).yzw;
        break;
        case 7:
        precise float4 fxo_shader_fxo_precise_5007 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r0.xyz = asuint((fxo_shader_fxo_precise_5007)).xyz;
        precise float4 fxo_shader_fxo_precise_5190 = asfloat(r0.xyzx) / asfloat(r4.wzyw);
        r0.xyz = asuint((fxo_shader_fxo_precise_5190)).xyz;
        precise float4 fxo_shader_fxo_precise_5320 = (-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r0.xyz = asuint((fxo_shader_fxo_precise_5320)).xyz;
        r4.yzw = asuint((max(asfloat(r0.zzyx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).yzw;
        break;
        case 8:
        r0.xyz = asuint((asfloat((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r4.wzyw)) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_shader_fxo_precise_5696 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r5.xyz = asuint((fxo_shader_fxo_precise_5696)).xyz;
        precise float4 fxo_shader_fxo_precise_5879 = asfloat(r4.wzyw) + float4(-0.5f, -0.5f, -0.5f, 0.0f);
        r6.xyz = asuint((fxo_shader_fxo_precise_5879)).xyz;
        precise float4 fxo_shader_fxo_precise_6026 = mad((-asfloat(r6.xyzx)), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r6.xyz = asuint((fxo_shader_fxo_precise_6026)).xyz;
        precise float4 fxo_shader_fxo_precise_6217 = mad((-asfloat(r5.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r5.xyz = asuint((fxo_shader_fxo_precise_6217)).xyz;
        precise float4 fxo_shader_fxo_precise_6390 = asfloat(r2.wzyw) * asfloat(r4.wzyw);
        r6.xyz = asuint((fxo_shader_fxo_precise_6390)).xyz;
        precise float4 fxo_shader_fxo_precise_6520 = asfloat(r6.xyzx) + asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_6520)).xyz;
        r4.yzw = asuint((asuint(asfloat(r0.zzyx)) != 0u ? asfloat(r5.zzyx) : asfloat(r6.zzyx))).yzw;
        break;
        case 9:
        precise float4 fxo_shader_fxo_precise_6782 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r0.xyz = asuint((fxo_shader_fxo_precise_6782)).xyz;
        precise float4 fxo_shader_fxo_precise_6973 = asfloat(r2.wzyw) * asfloat(r0.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_6973)).xyz;
        precise float4 fxo_shader_fxo_precise_7103 = (-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
        r6.xyz = asuint((fxo_shader_fxo_precise_7103)).xyz;
        precise float4 fxo_shader_fxo_precise_7254 = mad((-asfloat(r0.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        r0.xyz = asuint((fxo_shader_fxo_precise_7254)).xyz;
        precise float4 fxo_shader_fxo_precise_7427 = asfloat(r0.xyzx) * asfloat(r2.wzyw);
        r0.xyz = asuint((fxo_shader_fxo_precise_7427)).xyz;
        precise float4 fxo_shader_fxo_precise_7557 = mad(asfloat(r5.zzyx), asfloat(r4.yyzw), asfloat(r0.zzyx));
        r4.yzw = asuint((fxo_shader_fxo_precise_7557)).yzw;
        break;
        case 10:
        precise float4 fxo_shader_fxo_precise_7741 = mad(asfloat(r3.zzyx), float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f), (-asfloat(r4.yyzw)));
        r4.yzw = asuint((fxo_shader_fxo_precise_7741)).yzw;
        r4.yzw = asuint((abs(asfloat(r4.yyzw)))).yzw;
        break;
        case 11:
        precise float4 fxo_shader_fxo_precise_8000 = mad(asfloat(r3.xyzx), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), asfloat(r4.wzyw));
        r0.xyz = asuint((fxo_shader_fxo_precise_8000)).xyz;
        precise float4 fxo_shader_fxo_precise_8170 = asfloat(r3.xyzx) * asfloat(r4.wzyw);
        r5.xyz = asuint((fxo_shader_fxo_precise_8170)).xyz;
        precise float4 fxo_shader_fxo_precise_8300 = mad((-asfloat(r5.zzyx)), float4(0.0f, 0.007843138f, 0.007843138f, 0.007843138f), asfloat(r0.zzyx));
        r4.yzw = asuint((fxo_shader_fxo_precise_8300)).yzw;
        break;
        case 12:
        r0.x = asuint((max(asfloat(r2.yyyy), asfloat(r2.zzzz)))).x;
        r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r2.wwww)))).x;
        r0.y = asuint((min(asfloat(r2.yyyy), asfloat(r2.zzzz)))).y;
        r0.y = asuint((min(asfloat(r0.yyyy), asfloat(r2.wwww)))).y;
        precise float4 fxo_shader_fxo_precise_8777 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_8777)).z;
        r5.xy = asuint((asfloat((asfloat(r4.zyzz) >= asfloat(r4.wwww)) ? 0xffffffffu : 0u))).xy;
        r3.w = (r5.yyyy & r5.xxxx).w;
        if (asuint((asfloat(r3.wwww)).x) != 0u) {
            r3.w = asuint((asfloat((asfloat(r4.yyyy) >= asfloat(r4.zzzz)) ? 0xffffffffu : 0u))).w;
            r5.zw = asuint((asfloat((asfloat(r4.wwww) < asfloat(r4.yyyz)) ? 0xffffffffu : 0u))).zw;
            precise float4 fxo_shader_fxo_precise_9290 = (-asfloat(r4.wwww)) + asfloat(r4.yzyy);
            r6.xy = asuint((fxo_shader_fxo_precise_9290)).xy;
            precise float4 fxo_shader_fxo_precise_9429 = asfloat(r0.zzzz) * asfloat(r6.yyyx);
            r6.zw = asuint((fxo_shader_fxo_precise_9429)).zw;
            precise float4 fxo_shader_fxo_precise_9565 = asfloat(r6.zwzz) / asfloat(r6.xyxx);
            r0.xy = asuint((fxo_shader_fxo_precise_9565)).xy;
            r6.yz = (r0.xxzx & r5.zzzz).yz;
            r7.yz = (r0.zzyz & r5.wwww).yz;
            r6.x = asuint(((0.0f).xxxx)).x;
            r7.x = asuint(((0.0f).xxxx)).x;
            r6.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r6.xyzx) : asfloat(r7.xyzx))).xyz;
        }
        else {
            r5.zw = asuint((asfloat((asfloat(r4.wwwy) >= asfloat(r4.zzzz)) ? 0xffffffffu : 0u))).zw;
            r3.w = (r5.wwww & r5.zzzz).w;
            if (asuint((asfloat(r3.wwww)).x) != 0u) {
                r5.zw = asuint((asfloat((asfloat(r4.zzzz) < asfloat(r4.yyyw)) ? 0xffffffffu : 0u))).zw;
                precise float4 fxo_shader_fxo_precise_10310 = (-asfloat(r4.zzzz)) + asfloat(r4.ywyy);
                r7.xy = asuint((fxo_shader_fxo_precise_10310)).xy;
                precise float4 fxo_shader_fxo_precise_10459 = asfloat(r0.zzzz) * asfloat(r7.yyyx);
                r7.zw = asuint((fxo_shader_fxo_precise_10459)).zw;
                precise float4 fxo_shader_fxo_precise_10605 = asfloat(r7.zwzz) / asfloat(r7.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_10605)).xy;
                r7.xy = (r0.xzxx & r5.zzzz).xy;
                r5.zw = (r0.zzzy & r5.wwww).zw;
                r6.xz = asuint((asuint(asfloat(r5.yyyy)) != 0u ? asfloat(r7.xxyx) : asfloat(r5.zzwz))).xz;
                r6.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r5.yz = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r4.zzwz)) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_shader_fxo_precise_11140 = (-asfloat(r4.yyyy)) + asfloat(r4.zwzz);
                r7.xy = asuint((fxo_shader_fxo_precise_11140)).xy;
                precise float4 fxo_shader_fxo_precise_11289 = asfloat(r0.zzzz) * asfloat(r7.yyyx);
                r7.zw = asuint((fxo_shader_fxo_precise_11289)).zw;
                precise float4 fxo_shader_fxo_precise_11435 = asfloat(r7.zwzz) / asfloat(r7.xyxx);
                r0.xy = asuint((fxo_shader_fxo_precise_11435)).xy;
                r7.xyzw = (r0.xzzy & r5.yyzz).xyzw;
                r6.xy = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r7.xyxx) : asfloat(r7.zwzz))).xy;
                r6.z = asuint(((0.0f).xxxx)).z;
            }
        }
        precise float4 fxo_shader_fxo_precise_11813 = asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f);
        r0.xy = asuint((fxo_shader_fxo_precise_11813)).xy;
        precise float4 fxo_shader_fxo_precise_11961 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_11961)).x;
        precise float4 fxo_shader_fxo_precise_12089 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_12089)).x;
        r0.y = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_12334 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_12334)).x;
        precise float4 fxo_shader_fxo_precise_12465 = asfloat(r0.xxxx) + asfloat(r6.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_12465)).xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat((asfloat(r5.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_13058 = asfloat(r3.wwww) + (-asfloat(r5.xxxx));
        r5.x = asuint((fxo_shader_fxo_precise_13058)).x;
        precise float4 fxo_shader_fxo_precise_13189 = asfloat(r3.wwww) / asfloat(r5.xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_13189)).x;
        precise float4 fxo_shader_fxo_precise_13317 = asfloat(r0.xyzx) + (-asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_13317)).xyz;
        precise float4 fxo_shader_fxo_precise_13452 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_13452)).xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat(((1.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_13797 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
        r5.z = asuint((fxo_shader_fxo_precise_13797)).z;
        precise float4 fxo_shader_fxo_precise_13924 = (-asfloat(r3.wwww)) + asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_13924)).y;
        precise float4 fxo_shader_fxo_precise_14055 = asfloat(r5.zzzz) / asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_14055)).y;
        precise float4 fxo_shader_fxo_precise_14183 = (-asfloat(r3.wwww)) + asfloat(r0.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_14183)).xyz;
        precise float4 fxo_shader_fxo_precise_14318 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        r5.yzw = asuint((fxo_shader_fxo_precise_14318)).yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 13:
        r0.x = asuint((max(asfloat(r4.yyyy), asfloat(r4.zzzz)))).x;
        r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r4.wwww)))).x;
        r0.y = asuint((min(asfloat(r4.yyyy), asfloat(r4.zzzz)))).y;
        r0.y = asuint((min(asfloat(r0.yyyy), asfloat(r4.wwww)))).y;
        precise float4 fxo_shader_fxo_precise_14877 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_14877)).x;
        r0.xy = asuint((asfloat((asfloat(r2.zyzz) >= asfloat(r2.wwww)) ? 0xffffffffu : 0u))).xy;
        r0.z = (r0.yyyy & r0.xxxx).z;
        if (asuint((asfloat(r0.zzzz)).x) != 0u) {
            r0.z = asuint((asfloat((asfloat(r2.yyyy) >= asfloat(r2.zzzz)) ? 0xffffffffu : 0u))).z;
            r6.xy = asuint((asfloat((asfloat(r2.wwww) < asfloat(r2.yzyy)) ? 0xffffffffu : 0u))).xy;
            precise float4 fxo_shader_fxo_precise_15392 = mad(asfloat(r3.zzzy), float4(0.0f, 0.0f, 0.003921569f, 0.003921569f), (-asfloat(r2.wwww)));
            r6.zw = asuint((fxo_shader_fxo_precise_15392)).zw;
            precise float4 fxo_shader_fxo_precise_15573 = asfloat(r5.xxxx) * asfloat(r6.wzww);
            r7.xy = asuint((fxo_shader_fxo_precise_15573)).xy;
            precise float4 fxo_shader_fxo_precise_15711 = asfloat(r7.xxxy) / asfloat(r6.zzzw);
            r5.zw = asuint((fxo_shader_fxo_precise_15711)).zw;
            r7.yz = (r5.zzxz & r6.xxxx).yz;
            r6.yz = (r5.xxwx & r6.yyyy).yz;
            r7.x = asuint(((0.0f).xxxx)).x;
            r6.x = asuint(((0.0f).xxxx)).x;
            r6.xyz = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r7.xyzx) : asfloat(r6.xyzx))).xyz;
        }
        else {
            r7.xy = asuint((asfloat((asfloat(r2.wyww) >= asfloat(r2.zzzz)) ? 0xffffffffu : 0u))).xy;
            r0.z = (r7.yyyy & r7.xxxx).z;
            if (asuint((asfloat(r0.zzzz)).x) != 0u) {
                r7.xy = asuint((asfloat((asfloat(r2.zzzz) < asfloat(r2.ywyy)) ? 0xffffffffu : 0u))).xy;
                precise float4 fxo_shader_fxo_precise_16458 = mad(asfloat(r3.xxxz), float4(0.0f, 0.0f, 0.003921569f, 0.003921569f), (-asfloat(r2.zzzz)));
                r7.zw = asuint((fxo_shader_fxo_precise_16458)).zw;
                precise float4 fxo_shader_fxo_precise_16647 = asfloat(r5.xxxx) * asfloat(r7.zwzz);
                r8.xy = asuint((fxo_shader_fxo_precise_16647)).xy;
                precise float4 fxo_shader_fxo_precise_16793 = asfloat(r8.xxyx) / asfloat(r7.wwzw);
                r5.yz = asuint((fxo_shader_fxo_precise_16793)).yz;
                r7.xw = (r5.yyyx & r7.xxxx).xw;
                r7.yz = (r5.xxzx & r7.yyyy).yz;
                r6.xz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r7.xxwx) : asfloat(r7.yyzy))).xz;
                r6.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r0.yz = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r2.zzwz)) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_shader_fxo_precise_17328 = mad(asfloat(r3.xyxx), float4(0.003921569f, 0.003921569f, 0.0f, 0.0f), (-asfloat(r2.yyyy)));
                r7.xy = asuint((fxo_shader_fxo_precise_17328)).xy;
                precise float4 fxo_shader_fxo_precise_17517 = asfloat(r5.xxxx) * asfloat(r7.xxxy);
                r7.zw = asuint((fxo_shader_fxo_precise_17517)).zw;
                precise float4 fxo_shader_fxo_precise_17663 = asfloat(r7.wwzw) / asfloat(r7.xxyx);
                r5.yz = asuint((fxo_shader_fxo_precise_17663)).yz;
                r5.xyzw = (r0.yyzz & r5.zxxy).xyzw;
                r6.xy = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r5.xyxx) : asfloat(r5.zwzz))).xy;
                r6.z = asuint(((0.0f).xxxx)).z;
            }
        }
        precise float4 fxo_shader_fxo_precise_18041 = asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f);
        r0.xy = asuint((fxo_shader_fxo_precise_18041)).xy;
        precise float4 fxo_shader_fxo_precise_18189 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_18189)).x;
        precise float4 fxo_shader_fxo_precise_18317 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_18317)).x;
        r0.y = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_18562 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_18562)).x;
        precise float4 fxo_shader_fxo_precise_18693 = asfloat(r0.xxxx) + asfloat(r6.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_18693)).xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat((asfloat(r5.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_19286 = asfloat(r3.wwww) + (-asfloat(r5.xxxx));
        r5.x = asuint((fxo_shader_fxo_precise_19286)).x;
        precise float4 fxo_shader_fxo_precise_19417 = asfloat(r3.wwww) / asfloat(r5.xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_19417)).x;
        precise float4 fxo_shader_fxo_precise_19545 = asfloat(r0.xyzx) + (-asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_19545)).xyz;
        precise float4 fxo_shader_fxo_precise_19680 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_19680)).xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat(((1.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_20025 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
        r5.z = asuint((fxo_shader_fxo_precise_20025)).z;
        precise float4 fxo_shader_fxo_precise_20152 = (-asfloat(r3.wwww)) + asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_20152)).y;
        precise float4 fxo_shader_fxo_precise_20283 = asfloat(r5.zzzz) / asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_20283)).y;
        precise float4 fxo_shader_fxo_precise_20411 = (-asfloat(r3.wwww)) + asfloat(r0.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_20411)).xyz;
        precise float4 fxo_shader_fxo_precise_20546 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        r5.yzw = asuint((fxo_shader_fxo_precise_20546)).yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 14:
        precise float4 fxo_shader_fxo_precise_20833 = asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f);
        r0.xy = asuint((fxo_shader_fxo_precise_20833)).xy;
        precise float4 fxo_shader_fxo_precise_20981 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_20981)).x;
        precise float4 fxo_shader_fxo_precise_21109 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_21109)).x;
        r0.y = asuint((dot(asfloat(r4.wzyw).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_21354 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_21354)).x;
        precise float4 fxo_shader_fxo_precise_21485 = asfloat(r0.xxxx) + asfloat(r4.wzyw);
        r0.xyz = asuint((fxo_shader_fxo_precise_21485)).xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat((asfloat(r5.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_22078 = asfloat(r3.wwww) + (-asfloat(r5.xxxx));
        r5.x = asuint((fxo_shader_fxo_precise_22078)).x;
        precise float4 fxo_shader_fxo_precise_22209 = asfloat(r3.wwww) / asfloat(r5.xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_22209)).x;
        precise float4 fxo_shader_fxo_precise_22337 = asfloat(r0.xyzx) + (-asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_22337)).xyz;
        precise float4 fxo_shader_fxo_precise_22472 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_22472)).xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat(((1.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_22817 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
        r5.z = asuint((fxo_shader_fxo_precise_22817)).z;
        precise float4 fxo_shader_fxo_precise_22944 = (-asfloat(r3.wwww)) + asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_22944)).y;
        precise float4 fxo_shader_fxo_precise_23075 = asfloat(r5.zzzz) / asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_23075)).y;
        precise float4 fxo_shader_fxo_precise_23203 = (-asfloat(r3.wwww)) + asfloat(r0.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_23203)).xyz;
        precise float4 fxo_shader_fxo_precise_23338 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        r5.yzw = asuint((fxo_shader_fxo_precise_23338)).yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 15:
        r0.x = asuint((dot(asfloat(r4.wzyw).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_23724 = asfloat(r3.xxyx) * float4(0.0f, 0.0011764707f, 0.0023137254f, 0.0f);
        r0.yz = asuint((fxo_shader_fxo_precise_23724)).yz;
        precise float4 fxo_shader_fxo_precise_23872 = asfloat(r0.zzzz) + asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_23872)).y;
        precise float4 fxo_shader_fxo_precise_24000 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.yyyy));
        r0.y = asuint((fxo_shader_fxo_precise_24000)).y;
        precise float4 fxo_shader_fxo_precise_24146 = (-asfloat(r0.yyyy)) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_24146)).x;
        precise float4 fxo_shader_fxo_precise_24277 = mad(asfloat(r3.xyzx), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), asfloat(r0.xxxx));
        r0.xyz = asuint((fxo_shader_fxo_precise_24277)).xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat((asfloat(r5.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_shader_fxo_precise_24910 = asfloat(r3.wwww) + (-asfloat(r5.xxxx));
        r5.x = asuint((fxo_shader_fxo_precise_24910)).x;
        precise float4 fxo_shader_fxo_precise_25041 = asfloat(r3.wwww) / asfloat(r5.xxxx);
        r5.x = asuint((fxo_shader_fxo_precise_25041)).x;
        precise float4 fxo_shader_fxo_precise_25169 = asfloat(r0.xyzx) + (-asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_25169)).xyz;
        precise float4 fxo_shader_fxo_precise_25304 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        r6.xyz = asuint((fxo_shader_fxo_precise_25304)).xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat(((1.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_25649 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
        r5.z = asuint((fxo_shader_fxo_precise_25649)).z;
        precise float4 fxo_shader_fxo_precise_25776 = (-asfloat(r3.wwww)) + asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_25776)).y;
        precise float4 fxo_shader_fxo_precise_25907 = asfloat(r5.zzzz) / asfloat(r5.yyyy);
        r5.y = asuint((fxo_shader_fxo_precise_25907)).y;
        precise float4 fxo_shader_fxo_precise_26035 = (-asfloat(r3.wwww)) + asfloat(r0.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_26035)).xyz;
        precise float4 fxo_shader_fxo_precise_26170 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        r5.yzw = asuint((fxo_shader_fxo_precise_26170)).yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 16:
        precise float4 fxo_shader_fxo_precise_26457 = mad(asfloat(r3.zzyx), float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f), asfloat(r4.yyzw));
        r4.yzw = asuint((fxo_shader_fxo_precise_26457)).yzw;
        break;
        default:
        break;
    }
    r4.x = asuint(((1.0f).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_26719 = asfloat(r2.xxxx) * asfloat(r2.xyzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_26719)).xyzw;
    precise float4 fxo_shader_fxo_precise_26845 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_26845)).x;
    precise float4 fxo_shader_fxo_precise_26964 = asfloat(r0.xxxx) * asfloat(r3.xyzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_26964)).xyzw;
    precise float4 fxo_shader_fxo_precise_27090 = mad(asfloat(r0.wwww), asfloat(r4.xyzw), asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_27090)).xyzw;
    r0.x = asuint((ceil(asfloat(r0.wwww)))).x;
    r0.y = asuint((asfloat(((0.0f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        g_mask[uint2((dispatchThreadID.x + fxo_shader_fxo_dispatch_offset_77.x), (dispatchThreadID.y + fxo_shader_fxo_dispatch_offset_77.w))] = float4(1.0f, 1.0f, 1.0f, 1.0f);
    }
    precise float4 fxo_shader_fxo_precise_27583 = mad(asfloat(r2.xyzw), (-asfloat(r0.xxxx)), asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_27583)).xyzw;
    precise float4 fxo_shader_fxo_precise_27734 = mad(asfloat(r3.xyzw), asfloat(r0.xxxx), asfloat(r2.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_27734)).xyzw;
    precise float4 fxo_shader_fxo_precise_27882 = asfloat(r0.xyzw) * float4(255.0f, 255.0f, 255.0f, 255.0f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_27882)).xyzw;
    r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
    r0.yz = asuint((asfloat((asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u))) | ((asuint(asfloat(r0.yyzy)) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u))) << (asuint(float4(0.0f, asfloat(16u), asfloat(8u), 0.0f)) & 31u)))))).yz;
    r0.x = asuint((asfloat((asuint(asfloat(r0.yyyy)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u))) | ((asuint(asfloat(r0.xxxx)) << (asuint((asfloat(24u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(24u)).xxxx) & 31u)))))).x;
    r0.x = (r0.xxxx + r0.zzzz).x;
    r0.x = asuint((asfloat((asuint(asfloat(r0.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(r0.wwww)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).x;
    g_blendBuffer[uint2((dispatchThreadID.x + fxo_shader_fxo_dispatch_offset_77.x), (dispatchThreadID.y + fxo_shader_fxo_dispatch_offset_77.y))] = asfloat(r0.xxxx);
    return;
}

VS_OUTPUT fxo_entry7(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    static const float4 fxo_icb_8[6] =
    {
        asfloat(uint4(0u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 0u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    r0.xyzw = asuint((asfloat((asint(v0.xxxx) == asint(float4(asfloat(2u), asfloat(3u), asfloat(4u), asfloat(5u)))) ? 0xffffffffu : 0u))).xyzw;
    r0.xyzw = (r0.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
    r1.x = asuint((asfloat((asint(v0.xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.x = (r1.xxxx & (1065353216u).xxxx).x;
    r2.w = asuint(((1.0f).xxxx)).w;
    r2.x = asuint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww)).x;
    precise float4 fxo_shader_fxo_precise_489 = asfloat(r2.xxxx) * (0.6666666f).xxxx;
    r2.z = asuint((fxo_shader_fxo_precise_489)).z;
    r2.y = asuint((float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx)).y;
    r1.yzw = asuint((asuint(v0.xxxx) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r2.zzyw))).yzw;
    precise float4 fxo_shader_fxo_precise_800 = mad(asfloat(r1.xxxx), asfloat(r2.xywx), asfloat(r1.yzwy));
    r1.xyz = asuint((fxo_shader_fxo_precise_800)).xyz;
    precise float4 fxo_shader_fxo_precise_942 = asfloat(r2.xywx) * float4(0.6666666f, 0.6666666f, 1.0f, 0.0f);
    r3.xyz = asuint((fxo_shader_fxo_precise_942)).xyz;
    precise float4 fxo_shader_fxo_precise_1076 = mad(asfloat(r0.xxxx), asfloat(r3.xyzx), asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1076)).xyz;
    precise float4 fxo_shader_fxo_precise_1220 = mad(asfloat(r0.yyyy), asfloat(r3.xyzx), asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1220)).xyz;
    precise float4 fxo_shader_fxo_precise_1364 = mad(asfloat(r0.zzzz), asfloat(r2.xywx), asfloat(r1.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1364)).xyz;
    precise float4 fxo_shader_fxo_precise_1508 = asfloat(r2.xywx) * float4(1.0f, 0.6666666f, 1.0f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_1508)).xyz;
    precise float4 fxo_shader_fxo_precise_1644 = mad(asfloat(r0.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1644)).xyz;
    precise float4 fxo_shader_fxo_precise_1788 = (2.0f).xxxx / float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_1788)).y;
    r3.x = asuint(((-asfloat(r1.yyyy)))).x;
    r1.x = asuint(((0.5f).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2042 = asfloat(r1.xyxx) * asfloat(r2.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_2042)).xy;
    precise float4 fxo_shader_fxo_precise_2162 = asfloat(r1.yyyy) * (0.5f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_2162)).y;
    o0.y = (dot(asfloat(r0.yzyy).xy, asfloat(r3.xyxx).xy).xxxx).y;
    precise float4 fxo_shader_fxo_precise_2342 = (2.0f).xxxx / float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww;
    r2.x = asuint((fxo_shader_fxo_precise_2342)).x;
    precise float4 fxo_shader_fxo_precise_2531 = (-asfloat(r1.xxxx)) * asfloat(r2.xxxx);
    r2.y = asuint((fxo_shader_fxo_precise_2531)).y;
    o0.x = (dot(asfloat(r0.xzxx).xy, asfloat(r2.xyxx).xy).xxxx).x;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    r0.x = asuint((v0.xxxx)).x;
    o1.xy = (fxo_icb_8[asuint((asfloat(r0.xxxx)).x)].xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xyzw = asuint((tex2Dlod(g_spriteStaticSampler_1, float4(v1.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    o0.xyz = (saturate(asfloat(r0.xyzx))).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_2 fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    static const float4 fxo_icb_10[6] =
    {
        asfloat(uint4(0u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(1065353216u, 1065353216u, 0u, 0u)),
        asfloat(uint4(1065353216u, 0u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((asfloat((asint(v0.xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.x = (r0.xxxx & (1065353216u).xxxx).x;
    r1.w = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_235 = float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).zwzz + float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_235)).xy;
    r1.z = asuint(((1.0f).xxxx)).z;
    r0.yzw = asuint((asuint(v0.xxxx) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r1.wwyz))).yzw;
    precise float4 fxo_shader_fxo_precise_604 = mad(asfloat(r0.xxxx), asfloat(r1.xyzx), asfloat(r0.yzwy));
    r0.xyz = asuint((fxo_shader_fxo_precise_604)).xyz;
    r2.xy = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyxx)).xy;
    r2.z = asuint(((1.0f).xxxx)).z;
    r3.xyzw = asuint((asfloat((asint(v0.xxxx) == asint(float4(asfloat(2u), asfloat(3u), asfloat(4u), asfloat(5u)))) ? 0xffffffffu : 0u))).xyzw;
    r3.xyzw = (r3.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
    precise float4 fxo_shader_fxo_precise_1086 = mad(asfloat(r3.xxxx), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1086)).xyz;
    precise float4 fxo_shader_fxo_precise_1230 = mad(asfloat(r3.yyyy), asfloat(r2.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1230)).xyz;
    precise float4 fxo_shader_fxo_precise_1374 = mad(asfloat(r3.zzzz), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1374)).xyz;
    r1.y = asuint((float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).yyyy)).y;
    precise float4 fxo_shader_fxo_precise_1618 = mad(asfloat(r3.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_1618)).xyz;
    r1.x = asuint(((-float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).zzzz))).x;
    r1.y = asuint(((-float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).zzzz))).y;
    r1.z = asuint(((-float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).zzzz))).z;
    o0.z = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).z;
    r1.x = asuint((float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).wwww)).x;
    r1.y = asuint((float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).wwww)).y;
    r1.z = asuint((float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).wwww)).z;
    o0.w = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).w;
    r1.z = asuint(((0.5f).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_2617 = float4(2.0f, 2.0f, 0.0f, 0.0f) / float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).zwzz;
    r1.xy = asuint((fxo_shader_fxo_precise_2617)).xy;
    precise float4 fxo_shader_fxo_precise_2810 = asfloat(r1.zyzz) * float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).zwzz;
    r2.xy = asuint((fxo_shader_fxo_precise_2810)).xy;
    precise float4 fxo_shader_fxo_precise_2989 = asfloat(r1.xxxx) * (-asfloat(r2.xxxx));
    r1.w = asuint((fxo_shader_fxo_precise_2989)).w;
    precise float4 fxo_shader_fxo_precise_3110 = asfloat(r2.yyyy) * (0.5f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_3110)).y;
    r3.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).x;
    r3.y = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).y;
    r3.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).xwxx.xy, asfloat(r1.xwxx).xy).xxxx)).z;
    r2.x = asuint(((-asfloat(r1.yyyy)))).x;
    o0.x = (dot(asfloat(r0.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx).x;
    r1.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).x;
    r1.y = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).y;
    r1.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).ywyy.xy, asfloat(r2.xyxx).xy).xxxx)).z;
    o0.y = (dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx).y;
    r1.yw = asuint((float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).wwww)).yw;
    r2.x = asuint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww)).x;
    r2.y = asuint((float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_4614 = (2.0f).xxxx / float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_4614)).y;
    r3.xz = asuint((float4(0.5f, 0.0f, 1.0f, 0.0f))).xz;
    precise float4 fxo_shader_fxo_precise_4845 = asfloat(r2.xyxx) * asfloat(r3.xyxx);
    r2.xy = asuint((fxo_shader_fxo_precise_4845)).xy;
    r3.x = asuint(((-asfloat(r3.yyyy)))).x;
    precise float4 fxo_shader_fxo_precise_5009 = (2.0f).xxxx / float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).wwww;
    r4.x = asuint((fxo_shader_fxo_precise_5009)).x;
    precise float4 fxo_shader_fxo_precise_5198 = (-asfloat(r2.xxxx)) * asfloat(r4.xxxx);
    r4.y = asuint((fxo_shader_fxo_precise_5198)).y;
    precise float4 fxo_shader_fxo_precise_5319 = asfloat(r2.yyyy) * (0.5f).xxxx;
    r3.y = asuint((fxo_shader_fxo_precise_5319)).y;
    r3.w = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xxxx)).w;
    r1.x = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r2.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).x;
    r5.x = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r6.x = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).xwxx.xy, asfloat(r3.zwzz).xy).xxxx)).x;
    r5.yw = asuint((float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).wwww)).yw;
    r2.y = asuint((dot(asfloat(r5.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).y;
    r6.yw = asuint((float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).wwww)).yw;
    r2.z = asuint((dot(asfloat(r6.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).z;
    r2.z = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
    r1.x = asuint(((1.0f).xxxx)).x;
    r1.y = asuint((float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).yyyy)).y;
    r1.z = asuint((dot(float4(g_transform[0][0], g_transform[0][1], g_transform[0][2], g_transform[0][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r4.x = asuint((dot(asfloat(r1.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).x;
    r5.z = asuint((dot(float4(g_transform[1][0], g_transform[1][1], g_transform[1][2], g_transform[1][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r6.z = asuint((dot(float4(g_transform[3][0], g_transform[3][1], g_transform[3][2], g_transform[3][3]).ywyy.xy, asfloat(r1.xyxx).xy).xxxx)).z;
    r4.z = asuint((dot(asfloat(r6.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).z;
    r4.y = asuint((dot(asfloat(r5.zwzz).xy, asfloat(r3.xyxx).xy).xxxx)).y;
    r2.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_7376 = asfloat(r2.zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_7376)).xy;
    precise float4 fxo_shader_fxo_precise_7510 = asfloat(r2.zzzw) + float4(g_offsetMatrix[3][0], g_offsetMatrix[3][1], g_offsetMatrix[3][2], g_offsetMatrix[3][3]).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_7510)).zw;
    precise float4 fxo_shader_fxo_precise_7713 = asfloat(r0.xyxx) * float4(0.5f, 0.5f, 0.0f, 0.0f);
    r0.xy = asuint((fxo_shader_fxo_precise_7713)).xy;
    precise float4 fxo_shader_fxo_precise_7847 = mad(asfloat(r0.xxxy), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    o1.zw = (fxo_shader_fxo_precise_7847).zw;
    r0.x = asuint((v0.xxxx)).x;
    o1.xy = (fxo_icb_10[asuint((asfloat(r0.xxxx)).x)].xyxx).xy;
    precise float4 fxo_shader_fxo_precise_8105 = asfloat(r0.zwzz) + float4(g_prevOffsetMatrix[3][0], g_prevOffsetMatrix[3][1], g_prevOffsetMatrix[3][2], g_prevOffsetMatrix[3][3]).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_8105)).xy;
    precise float4 fxo_shader_fxo_precise_8324 = asfloat(r0.xyzw) + float4(1.0f, 1.0f, 1.0f, 1.0f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_8324)).xyzw;
    precise float4 fxo_shader_fxo_precise_8462 = asfloat(r0.xyzw) * float4(0.5f, 0.5f, 0.5f, 0.5f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_8462)).xyzw;
    precise float4 fxo_shader_fxo_precise_8600 = mad(asfloat(r0.zwzz), float4(1.0f, -1.0f, 0.0f, 0.0f), float4(0.0f, 1.0f, 0.0f, 0.0f));
    o2.xy = (fxo_shader_fxo_precise_8600).xy;
    precise float4 fxo_shader_fxo_precise_8762 = mad(asfloat(r0.xxxy), float4(0.0f, 0.0f, 1.0f, -1.0f), float4(0.0f, 0.0f, 0.0f, 1.0f));
    o2.zw = (fxo_shader_fxo_precise_8762).zw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o1.zw;
    output.texcoord2 = o2.xy;
    output.texcoord3 = o2.zw;
    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v1.zw = input.texcoord1;
    v2.xy = input.texcoord2;
    v2.zw = input.texcoord3;

    r0.x = asuint((tex2Dlod(g_deviceDepthMapSampler, float4(v2.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
    precise float4 fxo_shader_fxo_precise_103 = float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).yyyy + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_103)).y;
    precise float4 fxo_shader_fxo_precise_347 = asfloat(r0.yyyy) + float4(g_backBufferHeight, g_billboardDepth, g_billboardThickness, 0.0f).zzzz;
    r0.z = asuint((fxo_shader_fxo_precise_347)).z;
    precise float4 fxo_shader_fxo_precise_524 = asfloat(r0.zzzz) + (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_524)).w;
    precise float4 fxo_shader_fxo_precise_710 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_710)).x;
    precise float4 fxo_shader_fxo_precise_963 = asfloat(r0.zzzz) * asfloat(r1.xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_963)).z;
    precise float4 fxo_shader_fxo_precise_1079 = asfloat(r0.yyyy) * asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_1079)).x;
    precise float4 fxo_shader_fxo_precise_1197 = asfloat(r0.yyyy) + (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1197)).y;
    precise float4 fxo_shader_fxo_precise_1385 = asfloat(r0.yyyw) * (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
    r0.yw = asuint((fxo_shader_fxo_precise_1385)).yw;
    r1.x = asuint(((1.0f / asfloat(r1.xxxx)))).x;
    r0.z = asuint(((1.0f / asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_1675 = asfloat(r0.zzzz) * asfloat(r0.wwww);
    r1.y = asuint((fxo_shader_fxo_precise_1675)).y;
    r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r1.yyyy)))).x;
    precise float4 fxo_shader_fxo_precise_1857 = mad((-asfloat(r0.yyyy)), asfloat(r1.xxxx), asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_1857)).x;
    precise float4 fxo_shader_fxo_precise_2000 = asfloat(r0.yyyy) * asfloat(r1.xxxx);
    r1.z = asuint((fxo_shader_fxo_precise_2000)).z;
    precise float4 fxo_shader_fxo_precise_2118 = mad(asfloat(r0.wwww), asfloat(r0.zzzz), (-asfloat(r1.zzzz)));
    r0.z = asuint((fxo_shader_fxo_precise_2118)).z;
    precise float4 fxo_shader_fxo_precise_2261 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_2261)).z;
    precise float4 fxo_shader_fxo_precise_2389 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_2389)).x;
    precise float4 fxo_shader_fxo_precise_2517 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_2517)).w;
    precise float4 fxo_shader_fxo_precise_2645 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_2645)).x;
    precise float4 fxo_shader_fxo_precise_2763 = asfloat(r0.xxxx) * asfloat(r0.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_2763)).x;
    r0.w = asuint((tex2Dlod(g_deviceDepthMapSampler, float4(v2.zwzz.xy, 0.0f, (0.0f).xxxx.x)).yzwx)).w;
    r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3048 = mad((-asfloat(r0.yyyy)), asfloat(r1.xxxx), asfloat(r0.wwww));
    r0.y = asuint((fxo_shader_fxo_precise_3048)).y;
    precise float4 fxo_shader_fxo_precise_3191 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
    r0.y = asuint((fxo_shader_fxo_precise_3191)).y;
    precise float4 fxo_shader_fxo_precise_3319 = mad(asfloat(r0.yyyy), (-2.0f).xxxx, (3.0f).xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_3319)).z;
    precise float4 fxo_shader_fxo_precise_3447 = asfloat(r0.yyyy) * asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_3447)).y;
    precise float4 fxo_shader_fxo_precise_3565 = mad(asfloat(r0.zzzz), asfloat(r0.yyyy), (-asfloat(r0.xxxx)));
    r0.y = asuint((fxo_shader_fxo_precise_3565)).y;
    precise float4 fxo_shader_fxo_precise_3708 = mad(asfloat(r0.yyyy), (0.5f).xxxx, asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_3708)).x;
    r1.xyzw = asuint((tex2Dlod(g_spriteStaticSampler_1, float4(v1.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r1.xyzw = asuint((saturate(asfloat(r1.xyzw)))).xyzw;
    precise float4 fxo_shader_fxo_precise_4010 = asfloat(r0.xxxx) * asfloat(r1.wwww);
    o0.w = (fxo_shader_fxo_precise_4010).w;
    o0.xyz = (asfloat(r1.xyzx)).xyz;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xyzw = asuint((g_spriteStatic.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, v1.xyxx.xy, (0.0f).xxxx.x).xyzw)).xyzw;
    r0.xyzw = asuint((saturate(asfloat(r0.xyzw)))).xyzw;
    r1.xyzw = asuint((g_maskStatic.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, v1.xyxx.xy, (0.0f).xxxx.x).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_307 = asfloat(r0.xyzw) * asfloat(r1.wwww);
    o0.xyzw = (fxo_shader_fxo_precise_307).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique AlphaBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique AlphaBlendFullScreen
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique Blend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique BlendCompute
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique Debug
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

technique DepthBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry9();
        PixelShader = compile ps_5 fxo_entry10();
    }
}

technique MaskedAlphaBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

