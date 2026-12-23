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
uint g_triangleOffsets[5];
float4 g_toneMappingParams;
float4x4 g_viewProjMatrix;
float4x4 g_worldMatrix;
float4 g_maskSettings < string xName = "Fadeoff"; string yName = "MaxAlpha"; string zName = "NoiseIntensityMultiplier"; string wName = "MaskAspectRatioRes"; >;
float g_maskRadius;
float4 g_colors[3];
float4 g_HEShellInfo;
float4 g_shellPiercingInfo;
float4 g_shotOrigin;
float4 g_clientMarkerUVs;
float4 g_shotDirection;
float g_shellCaliber;
float g_normalizationAngle;
float g_ricochetAngleCos;
float g_shellJetLossPPByDist;
bool g_shellMayRicochet;
bool g_shellCheckCaliberForRicochet;
float4x4 g_partModelInv[4];
float4x4 g_partModel[4];
int g_currentPartID;
float4 g_maskDimensions;
float4 g_customTextureParams < string xName = "Tiling Factor"; string yName = "Scaled zoom factor"; string zName = "Screen ratio"; >;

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
selection int g_toneMappingFilter = 0 : [0, 1, 2];
selection bool g_useCustomPattern = false : [true, false];
selection bool g_useModernHE = false : [true, false];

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
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_allBvhs;
struct fxo_structured_element_52 { uint words[13]; };
StructuredBuffer<fxo_structured_element_52> g_allTriangles;
Texture2D g_avgLumMap;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_tankMatInfos;
StructuredBuffer g_hitPointSRV;
StructuredBuffer<fxo_structured_element_16> g_localizedShotPosSRV;
Texture2D g_armorMaskSRV;
Texture2D g_armorDepthSRV;
Texture2D g_customPattern;
RWStructuredBuffer<fxo_structured_element_16> g_hitPointUAV;
RWStructuredBuffer<fxo_structured_element_16> g_localizedShotPosUAV;
RWTexture2D g_armorMaskUAV;

SamplerState SS_FILTER_POINT_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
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
sampler g_avgLumMapSampler = sampler_state
{
    Texture = g_avgLumMap;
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

sampler g_customPatternSampler = sampler_state
{
    Texture = g_customPattern;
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

sampler g_noiseMapSampler = sampler_state
{
    Texture = g_noiseMap;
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
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_POSITION0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    int sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VERTEXID0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    static const float4 fxo_icb_10[4] =
    {
        asfloat(uint4(3204448256u, 3204448256u, 0u, 0u)),
        asfloat(uint4(1056964608u, 3204448256u, 0u, 0u)),
        asfloat(uint4(3204448256u, 1056964608u, 0u, 0u)),
        asfloat(uint4(1056964608u, 1056964608u, 0u, 0u))
    };

    v0.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((asfloat(min(asuint(v0.xxxx), asuint((asfloat(3u)).xxxx))))).x;
    precise float4 fxo_shader_fxo_precise_74 = float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx / float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww;
    r1.x = asuint((fxo_shader_fxo_precise_74)).x;
    r1.y = asuint((float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_350 = asfloat(r1.xyxx) * fxo_icb_10[asuint((asfloat(r0.xxxx)).x)].xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_350)).xy;
    precise float4 fxo_shader_fxo_precise_497 = saturate(mad(asfloat(r0.xyxx), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xyxx));
    r0.xy = asuint((fxo_shader_fxo_precise_497)).xy;
    precise float4 fxo_shader_fxo_precise_736 = mad(asfloat(r0.xyxx), float4(2.0f, -2.0f, 0.0f, 0.0f), float4(-1.0f, 1.0f, 0.0f, 0.0f));
    o0.xy = (fxo_shader_fxo_precise_736).xy;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o0.zw = (float4(0.0f, 0.0f, 1.0f, 1.0f)).zw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int fxo_selection0, uniform bool fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == 1 || fxo_selection0 == 2) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_0)).x;
            precise float4 fxo_shader_fxo_precise_258 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_258)).x;
            precise float4 fxo_shader_fxo_precise_384 = v1.xxyx + (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_384)).yz;
            r1.xz = asuint((float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww)).xz;
            r1.yw = asuint((float4(0.0f, 1.0f, 0.0f, 2.0f))).yw;
            precise float4 fxo_shader_fxo_precise_738 = asfloat(r0.yyzy) * asfloat(r1.xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_738)).yz;
            r0.y = asuint((dot(asfloat(r0.yzyy).xy, asfloat(r0.yzyy).xy).xxxx)).y;
            r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_978 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_978)).y;
            precise float4 fxo_shader_fxo_precise_1213 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
            r0.x = asuint((fxo_shader_fxo_precise_1213)).x;
            precise float4 fxo_shader_fxo_precise_1341 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_1341)).y;
            precise float4 fxo_shader_fxo_precise_1469 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1469)).x;
            precise float4 fxo_shader_fxo_precise_1587 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.z = asuint((fxo_shader_fxo_precise_1587)).z;
            precise float4 fxo_shader_fxo_precise_1705 = mad((-asfloat(r0.yyyy)), asfloat(r0.xxxx), (1.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1705)).x;
            precise float4 fxo_shader_fxo_precise_1843 = v1.xxxy * float4(0.0f, 2.0f, 0.0f, 1.0f);
            r0.yw = asuint((fxo_shader_fxo_precise_1843)).yw;
            precise float4 fxo_shader_fxo_precise_1968 = asfloat(r1.zzzw) * asfloat(r0.yyyw);
            r0.yw = asuint((fxo_shader_fxo_precise_1968)).yw;
            r0.y = asuint((tex2D(g_noiseMapSampler, asfloat(r0.ywyy).xy).xyzw)).y;
            precise float4 fxo_shader_fxo_precise_2163 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-asfloat(r0.zzzz)));
            r0.y = asuint((fxo_shader_fxo_precise_2163)).y;
            precise float4 fxo_shader_fxo_precise_2306 = saturate(mad(asfloat(r0.yyyy), float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).zzzz, (1.0f).xxxx));
            r0.y = asuint((fxo_shader_fxo_precise_2306)).y;
            precise float4 fxo_shader_fxo_precise_2518 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2518)).x;
            r1.xyzw = asuint((g_armorMaskSRV.GatherRed(SS_FILTER_POINT_shared, v1.xyxx.xy).xyzw)).xyzw;
            r2.xyzw = asuint((asfloat((asuint(asfloat(r1.zzww)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r2.xyzw = asuint((float4(r2.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3058 = asfloat(r2.zxyw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_3058)).xyzw;
            r3.yz = asuint((asfloat(r2.xxwx))).yz;
            r4.xyzw = (r1.xyzw & uint4(255u, 255u, 255u, 255u)).xyzw;
            r4.xyzw = asuint((float4(r4.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3347 = asfloat(r4.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r4.xyzw = asuint((fxo_shader_fxo_precise_3347)).xyzw;
            r3.x = asuint((asfloat(r4.wwww))).x;
            r5.xyzw = (r1.xyzw >> (uint4(24u, 24u, 24u, 24u) & 31u)).xyzw;
            r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xxyy)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r1.xyzw = asuint((float4(r1.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3919 = asfloat(r1.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_3919)).xyzw;
            r5.xyzw = asuint((float4(r5.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_4103 = asfloat(r5.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r5.xyzw = asuint((fxo_shader_fxo_precise_4103)).xyzw;
            r3.w = asuint((asfloat(r5.wwww))).w;
            r2.x = asuint((asfloat(r4.zzzz))).x;
            r2.w = asuint((asfloat(r5.zzzz))).w;
            precise float4 fxo_shader_fxo_precise_4364 = (-asfloat(r2.xyzw)) + asfloat(r3.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4364)).xyzw;
            precise float4 fxo_shader_fxo_precise_4491 = v1.xxyx * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_4491)).yz;
            r0.yz = asuint((frac(asfloat(r0.yyzy)))).yz;
            precise float4 fxo_shader_fxo_precise_4726 = mad(asfloat(r0.yyyy), asfloat(r3.xyzw), asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_4726)).xyzw;
            r3.x = asuint((asfloat(r4.yyyy))).x;
            r3.yz = asuint((asfloat(r1.zzwz))).yz;
            r4.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.w = asuint((asfloat(r5.yyyy))).w;
            r4.w = asuint((asfloat(r5.xxxx))).w;
        }
    }
    else {
        if (fxo_selection0 == 0) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = v1.xxxx * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww;
            r0.x = asuint((fxo_shader_fxo_precise_0)).x;
            r0.y = asuint((v1.yyyy)).y;
            precise float4 fxo_shader_fxo_precise_202 = asfloat(r0.xyxx) + asfloat(r0.xyxx);
            r0.xy = asuint((fxo_shader_fxo_precise_202)).xy;
            r0.x = asuint((tex2D(g_noiseMapSampler, asfloat(r0.xyxx).xy).yxzw)).x;
            precise float4 fxo_shader_fxo_precise_395 = v1.xxyx + (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_395)).yz;
            r1.x = asuint((float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww)).x;
            r1.y = asuint(((1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_729 = asfloat(r0.yyzy) * asfloat(r1.xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_729)).yz;
            r0.y = asuint((dot(asfloat(r0.yzyy).xy, asfloat(r0.yzyy).xy).xxxx)).y;
            r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_969 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_969)).y;
            precise float4 fxo_shader_fxo_precise_1204 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_1204)).z;
            precise float4 fxo_shader_fxo_precise_1468 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
            r0.z = asuint((fxo_shader_fxo_precise_1468)).z;
            precise float4 fxo_shader_fxo_precise_1596 = saturate(asfloat(r0.zzzz) * asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_1596)).y;
            precise float4 fxo_shader_fxo_precise_1724 = mad(asfloat(r0.yyyy), (-2.0f).xxxx, (3.0f).xxxx);
            r0.z = asuint((fxo_shader_fxo_precise_1724)).z;
            precise float4 fxo_shader_fxo_precise_1852 = asfloat(r0.yyyy) * asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_1852)).y;
            precise float4 fxo_shader_fxo_precise_1970 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
            r0.w = asuint((fxo_shader_fxo_precise_1970)).w;
            precise float4 fxo_shader_fxo_precise_2088 = mad((-asfloat(r0.zzzz)), asfloat(r0.yyyy), (1.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2088)).y;
            precise float4 fxo_shader_fxo_precise_2225 = mad(asfloat(r0.xxxx), asfloat(r0.wwww), (-asfloat(r0.wwww)));
            r0.x = asuint((fxo_shader_fxo_precise_2225)).x;
            precise float4 fxo_shader_fxo_precise_2368 = saturate(mad(asfloat(r0.xxxx), float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).zzzz, (1.0f).xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_2368)).x;
            precise float4 fxo_shader_fxo_precise_2579 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_2579)).x;
            r1.xyzw = asuint((g_armorMaskSRV.GatherRed(SS_FILTER_POINT_shared, v1.xyxx.xy).xyzw)).xyzw;
            r2.xyzw = asuint((asfloat((asuint(asfloat(r1.zzww)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r2.xyzw = asuint((float4(r2.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3117 = asfloat(r2.zxyw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_3117)).xyzw;
            r3.yz = asuint((asfloat(r2.xxwx))).yz;
            r4.xyzw = (r1.xyzw & uint4(255u, 255u, 255u, 255u)).xyzw;
            r4.xyzw = asuint((float4(r4.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3406 = asfloat(r4.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r4.xyzw = asuint((fxo_shader_fxo_precise_3406)).xyzw;
            r3.x = asuint((asfloat(r4.wwww))).x;
            r5.xyzw = (r1.xyzw >> (uint4(24u, 24u, 24u, 24u) & 31u)).xyzw;
            r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xxyy)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r1.xyzw = asuint((float4(r1.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3978 = asfloat(r1.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_3978)).xyzw;
            r5.xyzw = asuint((float4(r5.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_4162 = asfloat(r5.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r5.xyzw = asuint((fxo_shader_fxo_precise_4162)).xyzw;
            r3.w = asuint((asfloat(r5.wwww))).w;
            r2.x = asuint((asfloat(r4.zzzz))).x;
            r2.w = asuint((asfloat(r5.zzzz))).w;
            precise float4 fxo_shader_fxo_precise_4423 = (-asfloat(r2.xyzw)) + asfloat(r3.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4423)).xyzw;
            precise float4 fxo_shader_fxo_precise_4550 = v1.xxyx * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_4550)).yz;
            r0.yz = asuint((frac(asfloat(r0.yyzy)))).yz;
            precise float4 fxo_shader_fxo_precise_4785 = mad(asfloat(r0.yyyy), asfloat(r3.xyzw), asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_4785)).xyzw;
            r3.x = asuint((asfloat(r4.yyyy))).x;
            r3.yz = asuint((asfloat(r1.zzwz))).yz;
            r4.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.w = asuint((asfloat(r5.yyyy))).w;
            r4.w = asuint((asfloat(r5.xxxx))).w;
        }
        else {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_0)).x;
            precise float4 fxo_shader_fxo_precise_258 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_258)).x;
            precise float4 fxo_shader_fxo_precise_384 = v1.xxyx + (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_384)).yz;
            r1.xz = asuint((float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww)).xz;
            r1.yw = asuint((float4(0.0f, 1.0f, 0.0f, 2.0f))).yw;
            precise float4 fxo_shader_fxo_precise_738 = asfloat(r0.yyzy) * asfloat(r1.xxyx);
            r0.yz = asuint((fxo_shader_fxo_precise_738)).yz;
            r0.y = asuint((dot(asfloat(r0.yzyy).xy, asfloat(r0.yzyy).xy).xxxx)).y;
            r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_978 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.yyyy));
            r0.y = asuint((fxo_shader_fxo_precise_978)).y;
            precise float4 fxo_shader_fxo_precise_1213 = saturate(asfloat(r0.xxxx) * asfloat(r0.yyyy));
            r0.x = asuint((fxo_shader_fxo_precise_1213)).x;
            precise float4 fxo_shader_fxo_precise_1341 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_1341)).y;
            precise float4 fxo_shader_fxo_precise_1469 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1469)).x;
            precise float4 fxo_shader_fxo_precise_1587 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.z = asuint((fxo_shader_fxo_precise_1587)).z;
            precise float4 fxo_shader_fxo_precise_1705 = mad((-asfloat(r0.yyyy)), asfloat(r0.xxxx), (1.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1705)).x;
            precise float4 fxo_shader_fxo_precise_1843 = v1.xxxy * float4(0.0f, 2.0f, 0.0f, 1.0f);
            r0.yw = asuint((fxo_shader_fxo_precise_1843)).yw;
            precise float4 fxo_shader_fxo_precise_1968 = asfloat(r1.zzzw) * asfloat(r0.yyyw);
            r0.yw = asuint((fxo_shader_fxo_precise_1968)).yw;
            r0.y = asuint((tex2D(g_noiseMapSampler, asfloat(r0.ywyy).xy).xyzw)).y;
            precise float4 fxo_shader_fxo_precise_2163 = mad(asfloat(r0.yyyy), asfloat(r0.zzzz), (-asfloat(r0.zzzz)));
            r0.y = asuint((fxo_shader_fxo_precise_2163)).y;
            precise float4 fxo_shader_fxo_precise_2306 = saturate(mad(asfloat(r0.yyyy), float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).zzzz, (1.0f).xxxx));
            r0.y = asuint((fxo_shader_fxo_precise_2306)).y;
            precise float4 fxo_shader_fxo_precise_2518 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_2518)).x;
            r1.xyzw = asuint((g_armorMaskSRV.GatherRed(SS_FILTER_POINT_shared, v1.xyxx.xy).xyzw)).xyzw;
            r2.xyzw = asuint((asfloat((asuint(asfloat(r1.zzww)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r2.xyzw = asuint((float4(r2.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3058 = asfloat(r2.zxyw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_3058)).xyzw;
            r3.yz = asuint((asfloat(r2.xxwx))).yz;
            r4.xyzw = (r1.xyzw & uint4(255u, 255u, 255u, 255u)).xyzw;
            r4.xyzw = asuint((float4(r4.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3347 = asfloat(r4.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r4.xyzw = asuint((fxo_shader_fxo_precise_3347)).xyzw;
            r3.x = asuint((asfloat(r4.wwww))).x;
            r5.xyzw = (r1.xyzw >> (uint4(24u, 24u, 24u, 24u) & 31u)).xyzw;
            r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xxyy)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r1.xyzw = asuint((float4(r1.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_3919 = asfloat(r1.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_3919)).xyzw;
            r5.xyzw = asuint((float4(r5.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_4103 = asfloat(r5.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r5.xyzw = asuint((fxo_shader_fxo_precise_4103)).xyzw;
            r3.w = asuint((asfloat(r5.wwww))).w;
            r2.x = asuint((asfloat(r4.zzzz))).x;
            r2.w = asuint((asfloat(r5.zzzz))).w;
            precise float4 fxo_shader_fxo_precise_4364 = (-asfloat(r2.xyzw)) + asfloat(r3.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4364)).xyzw;
            precise float4 fxo_shader_fxo_precise_4491 = v1.xxyx * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_4491)).yz;
            r0.yz = asuint((frac(asfloat(r0.yyzy)))).yz;
            precise float4 fxo_shader_fxo_precise_4726 = mad(asfloat(r0.yyyy), asfloat(r3.xyzw), asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_4726)).xyzw;
            r3.x = asuint((asfloat(r4.yyyy))).x;
            r3.yz = asuint((asfloat(r1.zzwz))).yz;
            r4.yz = asuint((asfloat(r1.xxyx))).yz;
            r3.w = asuint((asfloat(r5.yyyy))).w;
            r4.w = asuint((asfloat(r5.xxxx))).w;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xyzw = asuint((g_armorMaskSRV.GatherRed(SS_FILTER_POINT_shared, v1.xyxx.xy).xyzw)).xyzw;
            r1.xyzw = asuint((asfloat((asuint(asfloat(r0.zzww)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r1.xyzw = asuint((float4(r1.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_410 = asfloat(r1.zxyw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_410)).xyzw;
            r2.yz = asuint((asfloat(r1.xxwx))).yz;
            r3.xyzw = (r0.xyzw & uint4(255u, 255u, 255u, 255u)).xyzw;
            r3.xyzw = asuint((float4(r3.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_695 = asfloat(r3.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_695)).xyzw;
            r2.x = asuint((asfloat(r3.wwww))).x;
            r4.xyzw = (r0.xyzw >> (uint4(24u, 24u, 24u, 24u) & 31u)).xyzw;
            r0.xyzw = asuint((asfloat((asuint(asfloat(r0.xxyy)) >> (asuint(float4(asfloat(8u), asfloat(16u), asfloat(8u), asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), asfloat(8u), asfloat(8u))), 32u) != 0u)))))).xyzw;
            r0.xyzw = asuint((float4(r0.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_1265 = asfloat(r0.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r0.xyzw = asuint((fxo_shader_fxo_precise_1265)).xyzw;
            r4.xyzw = asuint((float4(r4.xyzw))).xyzw;
            precise float4 fxo_shader_fxo_precise_1449 = asfloat(r4.xyzw) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f);
            r4.xyzw = asuint((fxo_shader_fxo_precise_1449)).xyzw;
            r2.w = asuint((asfloat(r4.wwww))).w;
            r1.x = asuint((asfloat(r3.zzzz))).x;
            r1.w = asuint((asfloat(r4.zzzz))).w;
            precise float4 fxo_shader_fxo_precise_1710 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1710)).xyzw;
            precise float4 fxo_shader_fxo_precise_1837 = v1.xxxy * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxxy;
            r4.zw = asuint((fxo_shader_fxo_precise_1837)).zw;
            r4.zw = asuint((frac(asfloat(r4.zzzw)))).zw;
            precise float4 fxo_shader_fxo_precise_2072 = mad(asfloat(r4.zzzz), asfloat(r2.xyzw), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_2072)).xyzw;
            r2.x = asuint((asfloat(r3.yyyy))).x;
            r2.yz = asuint((asfloat(r0.zzwz))).yz;
            r3.yz = asuint((asfloat(r0.xxyx))).yz;
            r2.w = asuint((asfloat(r4.yyyy))).w;
            r3.w = asuint((asfloat(r4.xxxx))).w;
            precise float4 fxo_shader_fxo_precise_2427 = asfloat(r2.xyzw) + (-asfloat(r3.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2427)).xyzw;
            precise float4 fxo_shader_fxo_precise_2554 = mad(asfloat(r4.zzzz), asfloat(r0.xyzw), asfloat(r3.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2554)).xyzw;
            precise float4 fxo_shader_fxo_precise_2700 = (-asfloat(r0.xyzw)) + asfloat(r1.xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_2700)).xyzw;
            precise float4 fxo_shader_fxo_precise_2827 = mad(asfloat(r4.wwww), asfloat(r1.xyzw), asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2827)).xyzw;
            precise float4 fxo_shader_fxo_precise_2973 = v1.xxxx * float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w).zzzz;
            r1.x = asuint((fxo_shader_fxo_precise_2973)).x;
            r1.yw = asuint((v1.yyyy)).yw;
            precise float4 fxo_shader_fxo_precise_3211 = asfloat(r1.xyxx) * float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w).xxxx;
            r1.xy = asuint((fxo_shader_fxo_precise_3211)).xy;
            r1.x = asuint((tex2Dlod(g_customPatternSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_3538 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_3538)).w;
            r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_3707 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).zzzz;
            r0.xyz = asuint((fxo_shader_fxo_precise_3707)).xyz;
            r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
            r0.xyz = asuint((min(asfloat(r0.xyzx), float4(0.7f, 0.7f, 0.7f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_4041 = asfloat(r0.xyzx) / float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).xxxx;
            r0.xyz = asuint((fxo_shader_fxo_precise_4041)).xyz;
            precise float4 fxo_shader_fxo_precise_4250 = asfloat(r0.xyzx) + float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).wwww;
            r0.xyz = asuint((fxo_shader_fxo_precise_4250)).xyz;
            r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_4510 = float4(-1.0f, -1.0f, -1.0f, 0.0f) / asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_4510)).xyz;
            precise float4 fxo_shader_fxo_precise_4646 = asfloat(r0.xyzx) + (-float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).zzzz);
            r0.xyz = asuint((fxo_shader_fxo_precise_4646)).xyz;
            precise float4 fxo_shader_fxo_precise_4858 = asfloat(r0.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_4858)).xyz;
            precise float4 fxo_shader_fxo_precise_4994 = v1.xxxx * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww;
            r1.z = asuint((fxo_shader_fxo_precise_4994)).z;
            precise float4 fxo_shader_fxo_precise_5170 = asfloat(r1.zwzz) + asfloat(r1.zwzz);
            r1.xy = asuint((fxo_shader_fxo_precise_5170)).xy;
            r1.x = asuint((tex2D(g_noiseMapSampler, asfloat(r1.xyxx).xy).yxzw)).x;
            precise float4 fxo_shader_fxo_precise_5365 = v1.xxyx + (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xxyx);
            r1.yz = asuint((fxo_shader_fxo_precise_5365)).yz;
            r2.x = asuint((float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww)).x;
            r2.y = asuint(((1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_5702 = asfloat(r1.yyzy) * asfloat(r2.xxyx);
            r1.yz = asuint((fxo_shader_fxo_precise_5702)).yz;
            r1.y = asuint((dot(asfloat(r1.yzyy).xy, asfloat(r1.yzyy).xy).xxxx)).y;
            r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_5944 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r1.yyyy));
            r1.y = asuint((fxo_shader_fxo_precise_5944)).y;
            precise float4 fxo_shader_fxo_precise_6181 = mad((-float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).xxxx), float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx, float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_6181)).z;
            precise float4 fxo_shader_fxo_precise_6445 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_6445)).z;
            precise float4 fxo_shader_fxo_precise_6577 = saturate(asfloat(r1.zzzz) * asfloat(r1.yyyy));
            r1.y = asuint((fxo_shader_fxo_precise_6577)).y;
            precise float4 fxo_shader_fxo_precise_6705 = mad(asfloat(r1.yyyy), (-2.0f).xxxx, (3.0f).xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_6705)).z;
            precise float4 fxo_shader_fxo_precise_6835 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_6835)).y;
            precise float4 fxo_shader_fxo_precise_6953 = asfloat(r1.yyyy) * asfloat(r1.zzzz);
            r1.w = asuint((fxo_shader_fxo_precise_6953)).w;
            precise float4 fxo_shader_fxo_precise_7071 = mad((-asfloat(r1.zzzz)), asfloat(r1.yyyy), (1.0f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_7071)).y;
            precise float4 fxo_shader_fxo_precise_7209 = mad(asfloat(r1.xxxx), asfloat(r1.wwww), (-asfloat(r1.wwww)));
            r1.x = asuint((fxo_shader_fxo_precise_7209)).x;
            precise float4 fxo_shader_fxo_precise_7352 = saturate(mad(asfloat(r1.xxxx), float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).zzzz, (1.0f).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_7352)).x;
            precise float4 fxo_shader_fxo_precise_7564 = asfloat(r1.xxxx) * asfloat(r1.yyyy);
            r1.x = asuint((fxo_shader_fxo_precise_7564)).x;
            precise float4 fxo_shader_fxo_precise_7682 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            o0.w = (fxo_shader_fxo_precise_7682).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5081 = asfloat(r3.xyzw) + (-asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5081)).xyzw;
            precise float4 fxo_shader_fxo_precise_5208 = mad(asfloat(r0.yyyy), asfloat(r1.xyzw), asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5208)).xyzw;
            precise float4 fxo_shader_fxo_precise_5354 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_5354)).xyzw;
            precise float4 fxo_shader_fxo_precise_5481 = mad(asfloat(r0.zzzz), asfloat(r2.xyzw), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5481)).xyzw;
            precise float4 fxo_shader_fxo_precise_5627 = v1.xxxx * float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w).zzzz;
            r2.x = asuint((fxo_shader_fxo_precise_5627)).x;
            r2.y = asuint((v1.yyyy)).y;
            precise float4 fxo_shader_fxo_precise_5863 = asfloat(r2.xxyx) * float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w).xxxx;
            r0.yz = asuint((fxo_shader_fxo_precise_5863)).yz;
            r0.y = asuint((tex2Dlod(g_customPatternSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).y;
            precise float4 fxo_shader_fxo_precise_6190 = asfloat(r0.yyyy) * asfloat(r1.wwww);
            r0.y = asuint((fxo_shader_fxo_precise_6190)).y;
            r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_6359 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_6359)).xyz;
            r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
            r1.xyz = asuint((min(asfloat(r1.xyzx), float4(0.7f, 0.7f, 0.7f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_6693 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            o0.w = (fxo_shader_fxo_precise_6693).w;
            precise float4 fxo_shader_fxo_precise_6803 = mad((-asfloat(r1.xyzx)), float4(2.43f, 2.43f, 2.43f, 0.0f), float4(2.51f, 2.51f, 2.51f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_6803)).xyz;
            precise float4 fxo_shader_fxo_precise_6978 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_6978)).xyz;
            precise float4 fxo_shader_fxo_precise_7100 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(1e-04f, 1e-04f, 1e-04f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_7100)).xyz;
            precise float4 fxo_shader_fxo_precise_7272 = mad((-asfloat(r1.xyzx)), float4(0.59f, 0.59f, 0.59f, 0.0f), float4(0.03f, 0.03f, 0.03f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_7272)).xyz;
            precise float4 fxo_shader_fxo_precise_7447 = asfloat(r2.xyzx) * float4(-0.56f, -0.56f, -0.56f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_7447)).xyz;
            precise float4 fxo_shader_fxo_precise_7583 = mad(asfloat(r1.xyzx), asfloat(r1.xyzx), (-asfloat(r2.xyzx)));
            r2.xyz = asuint((fxo_shader_fxo_precise_7583)).xyz;
            r2.xyz = asuint((sqrt(asfloat(r2.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_7781 = (-asfloat(r1.xyzx)) + asfloat(r2.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_7781)).xyz;
            precise float4 fxo_shader_fxo_precise_7906 = asfloat(r1.xyzx) / asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7906)).xyz;
        }
    }
    else {
        if (fxo_selection0 == 0) {
            precise float4 fxo_shader_fxo_precise_5140 = asfloat(r3.xyzw) + (-asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5140)).xyzw;
            precise float4 fxo_shader_fxo_precise_5267 = mad(asfloat(r0.yyyy), asfloat(r1.xyzw), asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5267)).xyzw;
            precise float4 fxo_shader_fxo_precise_5413 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_5413)).xyzw;
            precise float4 fxo_shader_fxo_precise_5540 = mad(asfloat(r0.zzzz), asfloat(r2.xyzw), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5540)).xyzw;
            precise float4 fxo_shader_fxo_precise_5686 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            o0.w = (fxo_shader_fxo_precise_5686).w;
            r0.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_5847 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).zzzz;
            r0.xyz = asuint((fxo_shader_fxo_precise_5847)).xyz;
            r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
            r0.xyz = asuint((min(asfloat(r0.xyzx), float4(0.7f, 0.7f, 0.7f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_6181 = asfloat(r0.xyzx) / float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).xxxx;
            r0.xyz = asuint((fxo_shader_fxo_precise_6181)).xyz;
            precise float4 fxo_shader_fxo_precise_6390 = asfloat(r0.xyzx) + float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).wwww;
            r0.xyz = asuint((fxo_shader_fxo_precise_6390)).xyz;
            r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_6650 = float4(-1.0f, -1.0f, -1.0f, 0.0f) / asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_6650)).xyz;
            precise float4 fxo_shader_fxo_precise_6786 = asfloat(r0.xyzx) + (-float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).zzzz);
            r0.xyz = asuint((fxo_shader_fxo_precise_6786)).xyz;
            precise float4 fxo_shader_fxo_precise_6998 = asfloat(r0.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
            r0.xyz = asuint((fxo_shader_fxo_precise_6998)).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_5081 = asfloat(r3.xyzw) + (-asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5081)).xyzw;
            precise float4 fxo_shader_fxo_precise_5208 = mad(asfloat(r0.yyyy), asfloat(r1.xyzw), asfloat(r4.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5208)).xyzw;
            precise float4 fxo_shader_fxo_precise_5354 = (-asfloat(r1.xyzw)) + asfloat(r2.xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_5354)).xyzw;
            precise float4 fxo_shader_fxo_precise_5481 = mad(asfloat(r0.zzzz), asfloat(r2.xyzw), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_5481)).xyzw;
            precise float4 fxo_shader_fxo_precise_5627 = asfloat(r0.xxxx) * asfloat(r1.wwww);
            o0.w = (fxo_shader_fxo_precise_5627).w;
            r0.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_5788 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).zzzz;
            r0.xyz = asuint((fxo_shader_fxo_precise_5788)).xyz;
            r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
            r0.xyz = asuint((min(asfloat(r0.xyzx), float4(0.7f, 0.7f, 0.7f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_6122 = mad((-asfloat(r0.xyzx)), float4(2.43f, 2.43f, 2.43f, 0.0f), float4(2.51f, 2.51f, 2.51f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_6122)).xyz;
            precise float4 fxo_shader_fxo_precise_6297 = asfloat(r0.xyzx) * asfloat(r1.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_6297)).xyz;
            precise float4 fxo_shader_fxo_precise_6419 = mad(asfloat(r1.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(1e-04f, 1e-04f, 1e-04f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_6419)).xyz;
            precise float4 fxo_shader_fxo_precise_6591 = mad((-asfloat(r0.xyzx)), float4(0.59f, 0.59f, 0.59f, 0.0f), float4(0.03f, 0.03f, 0.03f, 0.0f));
            r0.xyz = asuint((fxo_shader_fxo_precise_6591)).xyz;
            precise float4 fxo_shader_fxo_precise_6766 = asfloat(r2.xyzx) * float4(-0.56f, -0.56f, -0.56f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_6766)).xyz;
            precise float4 fxo_shader_fxo_precise_6902 = mad(asfloat(r0.xyzx), asfloat(r0.xyzx), (-asfloat(r2.xyzx)));
            r2.xyz = asuint((fxo_shader_fxo_precise_6902)).xyz;
            r2.xyz = asuint((sqrt(asfloat(r2.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_7100 = (-asfloat(r0.xyzx)) + asfloat(r2.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7100)).xyz;
            precise float4 fxo_shader_fxo_precise_7225 = asfloat(r0.xyzx) / asfloat(r1.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7225)).xyz;
        }
    }
    r0.w = asuint((tex2D(g_avgLumMapSampler, float4(0.0f, 0.0f, 0.0f, 0.0f).xy).yzwx)).w;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == 0) {
            precise float4 fxo_shader_fxo_precise_7882 = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).zzzz + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_7882)).x;
            precise float4 fxo_shader_fxo_precise_8082 = asfloat(r0.wwww) / asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_8082)).w;
            precise float4 fxo_shader_fxo_precise_8200 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_8200).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8118 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_8118)).xyz;
            o0.xyz = (max(asfloat(r0.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
    }
    else {
        if (fxo_selection0 == 0) {
            precise float4 fxo_shader_fxo_precise_7224 = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w).zzzz + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_7224)).x;
            precise float4 fxo_shader_fxo_precise_7424 = asfloat(r0.wwww) / asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_7424)).w;
            precise float4 fxo_shader_fxo_precise_7542 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            o0.xyz = (fxo_shader_fxo_precise_7542).xyz;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7437 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7437)).xyz;
            o0.xyz = (max(asfloat(r0.xyzx), float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

[numthreads(4, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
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
    float4 x0[10];
    float4 x1[32];
    float4 fxo_shader_fxo_cb_0[62];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_shader_fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_shader_fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_shader_fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_shader_fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_shader_fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_shader_fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_shader_fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_shader_fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_shader_fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_shader_fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_shader_fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_shader_fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_shader_fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 3.40282e+38f)).x;
    g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 3.40282e+38f)).y;
    g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 3.40282e+38f)).z;
    g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 3.40282e+38f)).w;
    r0.x = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) << ((2u).xxxx & 31u)).x;
    precise float4 fxo_shader_fxo_precise_695 = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).yyyy * fxo_shader_fxo_cb_0[(28 + asuint((asfloat(r0.xxxx)).x))].xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_695)).yzw;
    precise float4 fxo_shader_fxo_precise_909 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xxxx, fxo_shader_fxo_cb_0[(27 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_909)).yzw;
    precise float4 fxo_shader_fxo_precise_1145 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).zzzz, fxo_shader_fxo_cb_0[(29 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_1145)).yzw;
    precise float4 fxo_shader_fxo_precise_1383 = mad(float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).wwww, fxo_shader_fxo_cb_0[(30 + asuint((asfloat(r0.xxxx)).x))].xyzx, asfloat(r0.yzwy));
    r1.xyz = asuint((fxo_shader_fxo_precise_1383)).xyz;
    precise float4 fxo_shader_fxo_precise_1621 = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).yyyy * fxo_shader_fxo_cb_0[(28 + asuint((asfloat(r0.xxxx)).x))].xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_1621)).yzw;
    precise float4 fxo_shader_fxo_precise_1849 = mad(float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).xxxx, fxo_shader_fxo_cb_0[(27 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_1849)).yzw;
    precise float4 fxo_shader_fxo_precise_2099 = mad(float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w).zzzz, fxo_shader_fxo_cb_0[(29 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_2099)).yzw;
    r2.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r0.yzwy).xyz).xxxx)).x;
    r2.x = asuint((rsqrt(asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_2474 = asfloat(r0.yyzw) * asfloat(r2.xxxx);
    r0.yzw = asuint((fxo_shader_fxo_precise_2474)).yzw;
    r1.w = asuint(((1.0f).xxxx)).w;
    g_localizedShotPosUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r1.xyzw)).x;
    g_localizedShotPosUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r1.xyzw)).y;
    g_localizedShotPosUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r1.xyzw)).z;
    g_localizedShotPosUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r1.xyzw)).w;
    x0[0].y = ((3.40282e+38f).xxxx).y;
    x0[1].y = ((3.40282e+38f).xxxx).y;
    x0[2].y = ((3.40282e+38f).xxxx).y;
    x0[3].y = ((3.40282e+38f).xxxx).y;
    x0[4].y = ((3.40282e+38f).xxxx).y;
    x0[5].y = ((3.40282e+38f).xxxx).y;
    x0[6].y = ((3.40282e+38f).xxxx).y;
    x0[7].y = ((3.40282e+38f).xxxx).y;
    x0[8].y = ((3.40282e+38f).xxxx).y;
    x0[9].y = ((3.40282e+38f).xxxx).y;
    r1.w = asuint((asfloat(uint4(dispatchThreadID, 0u)).xxxx)).w;
    r2.x = (asuint((-fxo_shader_fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx)) + asuint(fxo_shader_fxo_cb_0[(2 + asuint((asfloat(r1.wwww)).x))].xxxx)).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        r2.yzw = asuint(((1.0f / asfloat(r0.yyzw)))).yzw;
        r3.x = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).x;
        r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_3980 = asfloat(r2.yyzw) * asfloat(r3.xxxx);
        r2.yzw = asuint((fxo_shader_fxo_precise_3980)).yzw;
        r3.x = (asuint(fxo_shader_fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx) << ((1u).xxxx & 31u)).x;
        r2.x = (r2.xxxx + r3.xxxx).x;
        r2.x = (r2.xxxx + (4294967295u).xxxx).x;
        x1[0].x = (asfloat(r3.xxxx)).x;
        r4.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_shader_fxo_precise_5083 = (-asfloat(r1.xxyz)) + asfloat(r4.xxyz);
        r3.yzw = asuint((fxo_shader_fxo_precise_5083)).yzw;
        precise float4 fxo_shader_fxo_precise_5216 = asfloat(r2.yyzw) * asfloat(r3.yyzw);
        r3.yzw = asuint((fxo_shader_fxo_precise_5216)).yzw;
        precise float4 fxo_shader_fxo_precise_5346 = (-asfloat(r1.xyzx)) + asfloat(r5.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_5346)).xyz;
        precise float4 fxo_shader_fxo_precise_5479 = asfloat(r2.yzwy) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_5479)).xyz;
        r5.xyz = asuint((min(asfloat(r3.yzwy), asfloat(r4.xyzx)))).xyz;
        r5.x = asuint((max(asfloat(r5.yyyy), asfloat(r5.xxxx)))).x;
        r5.x = asuint((max(asfloat(r5.zzzz), asfloat(r5.xxxx)))).x;
        r3.yzw = asuint((max(asfloat(r3.yyzw), asfloat(r4.xxyz)))).yzw;
        r3.y = asuint((min(asfloat(r3.zzzz), asfloat(r3.yyyy)))).y;
        r3.y = asuint((min(asfloat(r3.wwww), asfloat(r3.yyyy)))).y;
        r3.z = asuint((asfloat(((0.0f).xxxx < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).z;
        r3.y = asuint((asfloat((asfloat(r3.yyyy) >= asfloat(r5.xxxx)) ? 0xffffffffu : 0u))).y;
        r3.y = (r3.yyyy & r3.zzzz).y;
        if (asuint((asfloat(r3.yyyy)).x) != 0u) {
            r3.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) >= asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r3.yyyy)).x) != 0u) {
                r3.y = (r4.wwww + asuint(fxo_shader_fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx)).y;
                r6.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
                r4.z = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.yyyy)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u])))).z;
                r5.z = asuint((asfloat(r6.wwww))).z;
                r5.xy = asuint((asfloat(r7.xyxx))).xy;
                precise float4 fxo_shader_fxo_precise_7868 = (-asfloat(r6.yyzx)) + asfloat(r5.xxyz);
                r3.yzw = asuint((fxo_shader_fxo_precise_7868)).yzw;
                r4.xy = asuint((asfloat(r7.zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_8072 = (-asfloat(r6.xyzx)) + asfloat(r4.xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_8072)).xyz;
                precise float4 fxo_shader_fxo_precise_8221 = asfloat(r0.wyzw) * asfloat(r4.yzxy);
                r5.xyz = asuint((fxo_shader_fxo_precise_8221)).xyz;
                precise float4 fxo_shader_fxo_precise_8367 = mad(asfloat(r0.zwyz), asfloat(r4.zxyz), (-asfloat(r5.xyzx)));
                r5.xyz = asuint((fxo_shader_fxo_precise_8367)).xyz;
                r6.w = asuint((dot(asfloat(r3.wyzw).xyz, asfloat(r5.xyzx).xyz).xxxx)).w;
                r7.x = asuint((asfloat((abs(asfloat(r6.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).x;
                r6.w = asuint(((1.0f / asfloat(r6.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_8792 = asfloat(r1.zxyz) + (-asfloat(r6.zxyz));
                r6.xyz = asuint((fxo_shader_fxo_precise_8792)).xyz;
                r5.x = asuint((dot(asfloat(r6.yzxy).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_9030 = asfloat(r6.wwww) * asfloat(r5.xxxx);
                r5.y = asuint((fxo_shader_fxo_precise_9030)).y;
                r5.z = asuint((asfloat((asfloat(r5.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                r5.y = asuint((asfloat(((1.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).y;
                r5.y = asuint((asfloat(asuint(asfloat(r5.yyyy)) | asuint(asfloat(r5.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_9463 = asfloat(r3.yyzw) * asfloat(r6.xxyz);
                r7.yzw = asuint((fxo_shader_fxo_precise_9463)).yzw;
                precise float4 fxo_shader_fxo_precise_9609 = mad(asfloat(r6.zzxy), asfloat(r3.zzwy), (-asfloat(r7.yyzw)));
                r3.yzw = asuint((fxo_shader_fxo_precise_9609)).yzw;
                r5.z = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r3.yzwy).xyz).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_9869 = asfloat(r6.wwww) * asfloat(r5.zzzz);
                r5.z = asuint((fxo_shader_fxo_precise_9869)).z;
                r6.x = asuint((asfloat((asfloat(r5.zzzz) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).x;
                precise float4 fxo_shader_fxo_precise_10108 = mad(asfloat(r5.xxxx), asfloat(r6.wwww), asfloat(r5.zzzz));
                r5.x = asuint((fxo_shader_fxo_precise_10108)).x;
                r5.x = asuint((asfloat(((1.0f).xxxx < asfloat(r5.xxxx)) ? 0xffffffffu : 0u))).x;
                r5.x = asuint((asfloat(asuint(asfloat(r5.xxxx)) | asuint(asfloat(r6.xxxx))))).x;
                r3.y = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).y;
                precise float4 fxo_shader_fxo_precise_10557 = asfloat(r6.wwww) * asfloat(r3.yyyy);
                r4.x = asuint((fxo_shader_fxo_precise_10557)).x;
                r4.y = asuint((asfloat(((1e-05f).xxxx < asfloat(r4.xxxx)) ? 0xffffffffu : 0u))).y;
                r3.y = asuint((asfloat(asuint(asfloat(r5.yyyy)) | asuint(asfloat(r5.xxxx))))).y;
                r3.yz = asuint((asuint(asfloat(r3.yyyy)) != 0u ? float4(0.0f, 3.40282e+38f, 0.0f, 0.0f) : asfloat(r4.xxyx))).yz;
                r3.yz = asuint((asuint(asfloat(r7.xxxx)) != 0u ? asfloat(r3.yyzy) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r3.y = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.yyyy) : (3.40282e+38f).xxxx)).y;
                x0[0].y = (asfloat(r3.yyyy)).y;
                r3.y = (r3.zzzz & (1u).xxxx).y;
                r3.z = asuint(((0.0f).xxxx)).z;
            }
            else {
                r3.w = (r3.xxxx + r4.wwww).w;
                x1[0].x = (asfloat(r3.wwww)).x;
                r3.w = (r3.xxxx + r5.wwww).w;
                x1[1].x = (asfloat(r3.wwww)).x;
                r3.yz = asuint((float4(0.0f, 0.0f, asfloat(2u), 0.0f))).yz;
            }
        }
        else {
            r3.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
        }
        r3.w = asuint((asfloat(r3.yyyy))).w;
        r4.x = asuint((asfloat(r3.zzzz))).x;
        while (true) {
            r4.y = asuint((asfloat((asuint((0.0f).xxxx) >= asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r4.yyyy)).x) != 0u) {
                break;
            }
            r4.y = (r4.xxxx + (4294967295u).xxxx).y;
            r4.z = asuint((x1[asuint((asfloat(r4.yyyy)).x)].xxxx)).z;
            r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_shader_fxo_precise_12976 = (-asfloat(r1.xyzx)) + asfloat(r5.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_12976)).xyz;
            precise float4 fxo_shader_fxo_precise_13119 = asfloat(r2.yzwy) * asfloat(r5.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_13119)).xyz;
            precise float4 fxo_shader_fxo_precise_13259 = (-asfloat(r1.xyzx)) + asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_13259)).xyz;
            precise float4 fxo_shader_fxo_precise_13402 = asfloat(r2.yzwy) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_13402)).xyz;
            r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
            r4.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
            r4.w = asuint((max(asfloat(r7.zzzz), asfloat(r4.wwww)))).w;
            r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
            r5.x = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).x;
            r5.x = asuint((min(asfloat(r5.zzzz), asfloat(r5.xxxx)))).x;
            r5.y = asuint((asfloat(((0.0f).xxxx < asfloat(r5.xxxx)) ? 0xffffffffu : 0u))).y;
            r4.w = asuint((asfloat((asfloat(r5.xxxx) >= asfloat(r4.wwww)) ? 0xffffffffu : 0u))).w;
            r4.w = (r4.wwww & r5.yyyy).w;
            if (asuint((asfloat(r4.wwww)).x) != 0u) {
                r4.z = asuint((asfloat((asuint(asfloat(r4.zzzz)) >= asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                if (asuint((asfloat(r4.zzzz)).x) != 0u) {
                    r4.z = (r5.wwww + asuint(fxo_shader_fxo_cb_0[(1 + asuint((asfloat(r1.wwww)).x))].xxxx)).z;
                    r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
                    r5.z = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r4.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u])))).z;
                    r6.z = asuint((asfloat(r7.wwww))).z;
                    r6.xy = asuint((asfloat(r8.xyxx))).xy;
                    precise float4 fxo_shader_fxo_precise_15873 = (-asfloat(r7.yzxy)) + asfloat(r6.xyzx);
                    r6.xyz = asuint((fxo_shader_fxo_precise_15873)).xyz;
                    r5.xy = asuint((asfloat(r8.zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_16091 = (-asfloat(r7.xyzx)) + asfloat(r5.xyzx);
                    r5.xyz = asuint((fxo_shader_fxo_precise_16091)).xyz;
                    precise float4 fxo_shader_fxo_precise_16250 = asfloat(r0.wyzw) * asfloat(r5.yzxy);
                    r8.xyz = asuint((fxo_shader_fxo_precise_16250)).xyz;
                    precise float4 fxo_shader_fxo_precise_16406 = mad(asfloat(r0.zwyz), asfloat(r5.zxyz), (-asfloat(r8.xyzx)));
                    r8.xyz = asuint((fxo_shader_fxo_precise_16406)).xyz;
                    r4.z = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).z;
                    r4.w = asuint((asfloat((abs(asfloat(r4.zzzz)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                    r4.z = asuint(((1.0f / asfloat(r4.zzzz)))).z;
                    precise float4 fxo_shader_fxo_precise_16853 = asfloat(r1.zxyz) + (-asfloat(r7.zxyz));
                    r7.xyz = asuint((fxo_shader_fxo_precise_16853)).xyz;
                    r7.w = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                    precise float4 fxo_shader_fxo_precise_17105 = asfloat(r4.zzzz) * asfloat(r7.wwww);
                    r8.x = asuint((fxo_shader_fxo_precise_17105)).x;
                    r8.y = asuint((asfloat((asfloat(r8.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                    r8.x = asuint((asfloat(((1.0f).xxxx < asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
                    r8.x = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r8.yyyy))))).x;
                    precise float4 fxo_shader_fxo_precise_17560 = asfloat(r6.xxyz) * asfloat(r7.xxyz);
                    r8.yzw = asuint((fxo_shader_fxo_precise_17560)).yzw;
                    precise float4 fxo_shader_fxo_precise_17716 = mad(asfloat(r7.zxyz), asfloat(r6.yzxy), (-asfloat(r8.yzwy)));
                    r6.xyz = asuint((fxo_shader_fxo_precise_17716)).xyz;
                    r7.x = asuint((dot(asfloat(r0.yzwy).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_17990 = asfloat(r4.zzzz) * asfloat(r7.xxxx);
                    r7.x = asuint((fxo_shader_fxo_precise_17990)).x;
                    r7.y = asuint((asfloat((asfloat(r7.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_shader_fxo_precise_18243 = mad(asfloat(r7.wwww), asfloat(r4.zzzz), asfloat(r7.xxxx));
                    r7.x = asuint((fxo_shader_fxo_precise_18243)).x;
                    r7.x = asuint((asfloat(((1.0f).xxxx < asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).x;
                    r7.x = asuint((asfloat(asuint(asfloat(r7.xxxx)) | asuint(asfloat(r7.yyyy))))).x;
                    r5.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_18712 = asfloat(r4.zzzz) * asfloat(r5.xxxx);
                    r5.x = asuint((fxo_shader_fxo_precise_18712)).x;
                    r5.y = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.xxxx)) ? 0xffffffffu : 0u))).y;
                    r4.z = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r7.xxxx))))).z;
                    r5.xy = asuint((asuint(asfloat(r4.zzzz)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.xyxx))).xy;
                    r4.zw = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r5.xxxy) : float4(0.0f, 0.0f, 3.40282e+38f, 0.0f))).zw;
                    if (asuint((asfloat(r4.wwww)).x) != 0u) {
                        r4.w = (r3.wwww + (1u).xxxx).w;
                        x0[asuint((asfloat(r3.wwww)).x)].y = (asfloat(r4.zzzz)).y;
                        r4.z = asuint((asfloat((asint(asfloat(r4.wwww)) == asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).z;
                        if (asuint((asfloat(r4.zzzz)).x) != 0u) {
                            r3.w = asuint(((asfloat(10u)).xxxx)).w;
                            break;
                        }
                        r3.w = asuint((asfloat(r4.wwww))).w;
                    }
                    r4.x = asuint((asfloat(r4.yyyy))).x;
                }
                else {
                    r4.z = asuint((asfloat((asuint(asfloat(r4.yyyy)) < asuint((asfloat(31u)).xxxx)) ? 0xffffffffu : 0u))).z;
                    if (asuint((asfloat(r4.zzzz)).x) != 0u) {
                        r4.z = (r3.xxxx + r5.wwww).z;
                        x1[asuint((asfloat(r4.yyyy)).x)].x = (asfloat(r4.zzzz)).x;
                        r4.z = (r4.xxxx + (1u).xxxx).z;
                        r4.w = (r3.xxxx + r6.wwww).w;
                        x1[asuint((asfloat(r4.xxxx)).x)].x = (asfloat(r4.wwww)).x;
                        r4.x = asuint((asfloat(r4.zzzz))).x;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r4.x = asuint((asfloat(r4.yyyy))).x;
            }
        }
    }
    else {
        r3.w = asuint(((0.0f).xxxx)).w;
    }
    if (asuint((asfloat(r3.wwww)).x) != 0u) {
        r1.w = asuint((x0[0].yyyy)).w;
        r2.x = asuint((x0[1].yyyy)).x;
        r2.y = asuint((x0[2].yyyy)).y;
        r2.z = asuint((x0[3].yyyy)).z;
        r2.w = asuint((x0[4].yyyy)).w;
        r3.x = asuint((x0[5].yyyy)).x;
        r3.y = asuint((x0[6].yyyy)).y;
        r3.z = asuint((x0[7].yyyy)).z;
        r3.w = asuint((x0[8].yyyy)).w;
        r4.x = asuint((x0[9].yyyy)).x;
        r4.y = asuint((asfloat((asfloat(r3.wwww) < asfloat(r1.wwww)) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r3.wwww) : asfloat(r1.wwww))).w;
        r3.w = asuint((asfloat((asfloat(r4.xxxx) < asfloat(r2.xxxx)) ? 0xffffffffu : 0u))).w;
        r2.x = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r4.xxxx) : asfloat(r2.xxxx))).x;
        r3.w = asuint((asfloat((asfloat(r3.zzzz) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
        r2.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.zzzz) : asfloat(r2.yyyy))).y;
        r3.z = asuint((asfloat((asfloat(r3.xxxx) < asfloat(r2.zzzz)) ? 0xffffffffu : 0u))).z;
        r2.z = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.zzzz))).z;
        r3.x = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r2.wwww)) ? 0xffffffffu : 0u))).x;
        r2.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.yyyy) : asfloat(r2.wwww))).w;
        r3.x = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r1.wwww)) ? 0xffffffffu : 0u))).x;
        r1.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.wwww))).w;
        r2.y = asuint((asfloat((asfloat(r2.wwww) < asfloat(r2.xxxx)) ? 0xffffffffu : 0u))).y;
        r2.x = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.wwww) : asfloat(r2.xxxx))).x;
        r2.y = asuint((asfloat((asfloat(r2.zzzz) < asfloat(r1.wwww)) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.wwww))).w;
        r2.y = asuint((asfloat((asfloat(r2.xxxx) < asfloat(r1.wwww)) ? 0xffffffffu : 0u))).y;
        r2.w = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.wwww))).w;
        precise float4 fxo_shader_fxo_precise_23023 = mad(asfloat(r0.yyzw), asfloat(r2.wwww), asfloat(r1.xxyz));
        r0.yzw = asuint((fxo_shader_fxo_precise_23023)).yzw;
        precise float4 fxo_shader_fxo_precise_23177 = asfloat(r0.zzzz) * fxo_shader_fxo_cb_0[(44 + asuint((asfloat(r0.xxxx)).x))].xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_23177)).xyz;
        precise float4 fxo_shader_fxo_precise_23344 = mad(asfloat(r0.yyyy), fxo_shader_fxo_cb_0[(43 + asuint((asfloat(r0.xxxx)).x))].xyzx, asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_23344)).xyz;
        precise float4 fxo_shader_fxo_precise_23533 = mad(asfloat(r0.wwww), fxo_shader_fxo_cb_0[(45 + asuint((asfloat(r0.xxxx)).x))].xxyz, asfloat(r1.xxyz));
        r0.yzw = asuint((fxo_shader_fxo_precise_23533)).yzw;
        precise float4 fxo_shader_fxo_precise_23722 = asfloat(r0.yzwy) + fxo_shader_fxo_cb_0[(46 + asuint((asfloat(r0.xxxx)).x))].xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_23722)).xyz;
        g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r2.xyzw)).x;
        g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r2.xyzw)).y;
        g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r2.xyzw)).z;
        g_hitPointUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r2.xyzw)).w;
    }
    if (dispatchThreadID.x != 0u) {
        return;
    }
    r0.xyzw = asuint((asfloat(uint4(g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r1.xyzw = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r2.x = asuint((asfloat((asfloat(r1.wwww) < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
    r1.w = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u])))).w;
    r0.xyzw = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r0.xyzw))).xyzw;
    r1.xyzw = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r2.x = asuint((asfloat((asfloat(r1.wwww) < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
    r1.w = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(2u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u])))).w;
    r0.xyzw = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r0.xyzw))).xyzw;
    r1.xyzw = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r2.x = asuint((asfloat((asfloat(r1.wwww) < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
    r1.w = asuint((asfloat(uint4(g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_hitPointUAV[asuint((asfloat(3u)).xxxx).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u])))).w;
    r0.xyzw = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r0.xyzw))).xyzw;
    g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r0.xyzw)).x;
    g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r0.xyzw)).y;
    g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r0.xyzw)).z;
    g_hitPointUAV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r0.xyzw)).w;
    precise float4 fxo_shader_fxo_precise_28097 = asfloat(r0.xyzx) + (-float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_28097)).xyz;
    r0.w = asuint(((0.0f).xxxx)).w;
    g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r0.xyzw)).x;
    g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r0.xyzw)).y;
    g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r0.xyzw)).z;
    g_hitPointUAV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r0.xyzw)).w;
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0)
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
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    float4 x0[50];
    float4 x1[10];
    float4 x2[32];
    float4 x3[10];
    float4 x4[32];
    float4 x5[10];
    float4 x6[32];
    float4 x7[10];
    float4 x8[32];
    float4 x9[4];
    float4 fxo_shader_fxo_cb_0[62];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_shader_fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_shader_fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_shader_fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_shader_fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_shader_fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_shader_fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_shader_fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_shader_fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_shader_fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_shader_fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_shader_fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_shader_fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_shader_fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    r0.x = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).yyyy) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(31u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(31u)).xxxx), 32u) != 0u))) << (asuint((asfloat(1u)).xxxx) & 31u))) | ((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) << (asuint((asfloat(1u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(31u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(31u)).xxxx), 32u) != 0u))) << (asuint((asfloat(1u)).xxxx) & 31u)))))).x;
    r1.x = asuint((float4(r0.xxxx))).x;
    r1.y = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).yyyy)))).y;
    r1.zw = asuint((asfloat((asfloat(r1.xxxy) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxxy) ? 0xffffffffu : 0u))).zw;
    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
    if (asuint((asfloat(r1.zzzz)).x) != 0u) {
        return;
    }
    r0.y = asuint((asfloat(uint4(dispatchThreadID, 0u)).yyyy)).y;
    r1.z = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(r0.xyyy)).xy]))).yzxw)).z;
    r1.w = (r1.zzzz & (255u).xxxx).w;
    r1.w = asuint((float4(r1.wwww))).w;
    precise float4 fxo_shader_fxo_precise_1170 = asfloat(r1.wwww) * (0.003921569f).xxxx;
    r2.x = asuint((fxo_shader_fxo_precise_1170)).x;
    r3.xy = asuint((asfloat((asuint(asfloat(r1.zzzz)) >> (asuint(float4(asfloat(8u), asfloat(16u), 0.0f, 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(8u), asfloat(8u), 0.0f, 0.0f)), 32u) != 0u)))))).xy;
    r3.xy = asuint((float4(r3.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_1589 = asfloat(r3.xxyx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.0f);
    r2.yz = asuint((fxo_shader_fxo_precise_1589)).yz;
    r1.z = (r1.zzzz >> ((24u).xxxx & 31u)).z;
    r1.z = asuint((float4(r1.zzzz))).z;
    r1.w = asuint((asfloat((asfloat(r1.zzzz) < (0.0025499999f).xxxx) ? 0xffffffffu : 0u))).w;
    r2.xyz = asuint((asfloat((float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r2.xyzx)) ? 0xffffffffu : 0u))).xyz;
    r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
    r2.x = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.xxxx))))).x;
    r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.xxxx))))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        return;
    }
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.z = asuint((g_armorDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).yzxw)).z;
    precise float4 fxo_shader_fxo_precise_2461 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.w = asuint((fxo_shader_fxo_precise_2461)).w;
    precise float4 fxo_shader_fxo_precise_2716 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_2716)).z;
    precise float4 fxo_shader_fxo_precise_2923 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_2923)).z;
    precise float4 fxo_shader_fxo_precise_3108 = mad(asfloat(r1.xyxx), float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz, (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
    r1.xy = asuint((fxo_shader_fxo_precise_3108)).xy;
    precise float4 fxo_shader_fxo_precise_3383 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_3383)).z;
    precise float4 fxo_shader_fxo_precise_3515 = asfloat(r1.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_3515)).xyzw;
    precise float4 fxo_shader_fxo_precise_3762 = mad(asfloat(r1.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_3762)).xyzw;
    precise float4 fxo_shader_fxo_precise_4031 = mad(asfloat(r0.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_4031)).xyzw;
    precise float4 fxo_shader_fxo_precise_4300 = asfloat(r2.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_4300)).xyzw;
    precise float4 fxo_shader_fxo_precise_4547 = asfloat(r2.xyxz) / asfloat(r2.wwww);
    r1.xyw = asuint((fxo_shader_fxo_precise_4547)).xyw;
    precise float4 fxo_shader_fxo_precise_4669 = asfloat(r1.xyxw) + (-float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xyxz);
    r1.xyw = asuint((fxo_shader_fxo_precise_4669)).xyw;
    r0.z = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_4978 = asfloat(r0.zzzz) * asfloat(r1.xyxw);
    r1.xyw = asuint((fxo_shader_fxo_precise_4978)).xyw;
    x0[40].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[41].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[42].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[43].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[44].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[45].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[46].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[47].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[48].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x0[49].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x1[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    r0.z = (asuint((-float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)).z;
    if (asuint((asfloat(r0.zzzz)).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_6403 = asfloat(r1.yyyy) * float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_6403)).xyz;
        precise float4 fxo_shader_fxo_precise_6628 = mad(asfloat(r1.xxxx), float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_6628)).xyz;
        precise float4 fxo_shader_fxo_precise_6875 = mad(asfloat(r1.wwww), float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_6875)).xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((0.0f).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_7662 = asfloat(r0.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_7662)).xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r0.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_7983 = asfloat(r0.wwww) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_7983)).xyz;
        r0.w = (asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.z = (r0.zzzz + r0.wwww).z;
        r0.z = (r0.zzzz + (4294967295u).xxxx).z;
        x2[0].x = (asfloat(r0.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_shader_fxo_precise_9104 = (-asfloat(r3.xyzx)) + asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_9104)).xyz;
        precise float4 fxo_shader_fxo_precise_9237 = asfloat(r4.xyzx) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_9237)).xyz;
        precise float4 fxo_shader_fxo_precise_9367 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_9367)).xyz;
        precise float4 fxo_shader_fxo_precise_9500 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_9500)).xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r2.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r2.w = asuint((max(asfloat(r7.zzzz), asfloat(r2.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r3.w = asuint((min(asfloat(r5.zzzz), asfloat(r3.wwww)))).w;
        r4.w = asuint((asfloat(((0.0f).xxxx < asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
        r2.w = asuint((asfloat((asfloat(r3.wwww) >= asfloat(r2.wwww)) ? 0xffffffffu : 0u))).w;
        r2.w = (r2.wwww & r4.wwww).w;
        if (asuint((asfloat(r2.wwww)).x) != 0u) {
            r2.w = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                r2.w = (r5.wwww + asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                r2.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                r5.z = asuint((asfloat(r7.wwww))).z;
                r5.xy = asuint((asfloat(r8.zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_12317 = (-asfloat(r7.yzxy)) + asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_12317)).xyz;
                r8.z = asuint((asfloat(r9.xxxx))).z;
                precise float4 fxo_shader_fxo_precise_12521 = (-asfloat(r7.xyzx)) + asfloat(r8.xyzx);
                r6.xyz = asuint((fxo_shader_fxo_precise_12521)).xyz;
                precise float4 fxo_shader_fxo_precise_12672 = asfloat(r2.zxyz) * asfloat(r6.yzxy);
                r8.xyz = asuint((fxo_shader_fxo_precise_12672)).xyz;
                precise float4 fxo_shader_fxo_precise_12820 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                r8.xyz = asuint((fxo_shader_fxo_precise_12820)).xyz;
                r3.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r4.w = asuint((asfloat((abs(asfloat(r3.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                r3.w = asuint(((1.0f / asfloat(r3.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_13248 = asfloat(r3.zxyz) + (-asfloat(r7.zxyz));
                r7.xyz = asuint((fxo_shader_fxo_precise_13248)).xyz;
                r7.w = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                precise float4 fxo_shader_fxo_precise_13488 = asfloat(r3.wwww) * asfloat(r7.wwww);
                r8.x = asuint((fxo_shader_fxo_precise_13488)).x;
                r8.y = asuint((asfloat((asfloat(r8.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                r8.x = asuint((asfloat(((1.0f).xxxx < asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
                r8.x = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r8.yyyy))))).x;
                precise float4 fxo_shader_fxo_precise_13925 = asfloat(r5.xxyz) * asfloat(r7.xxyz);
                r8.yzw = asuint((fxo_shader_fxo_precise_13925)).yzw;
                precise float4 fxo_shader_fxo_precise_14073 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r8.yzwy)));
                r5.xyz = asuint((fxo_shader_fxo_precise_14073)).xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_14335 = asfloat(r3.wwww) * asfloat(r7.xxxx);
                r7.x = asuint((fxo_shader_fxo_precise_14335)).x;
                r7.y = asuint((asfloat((asfloat(r7.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_shader_fxo_precise_14577 = mad(asfloat(r7.wwww), asfloat(r3.wwww), asfloat(r7.xxxx));
                r7.x = asuint((fxo_shader_fxo_precise_14577)).x;
                r7.x = asuint((asfloat(((1.0f).xxxx < asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).x;
                r7.x = asuint((asfloat(asuint(asfloat(r7.xxxx)) | asuint(asfloat(r7.yyyy))))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_15027 = asfloat(r3.wwww) * asfloat(r5.xxxx);
                r5.y = asuint((fxo_shader_fxo_precise_15027)).y;
                r5.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
                r3.w = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r7.xxxx))))).w;
                r5.xy = asuint((asuint(asfloat(r3.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r3.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r3.wwww)))).w;
                r2.w = asuint((float4(asint(r2.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_15825 = asfloat(r2.wwww) + (0.5f).xxxx;
                r7.x = asuint((fxo_shader_fxo_precise_15825)).x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x1[0].xyz = (asfloat(r5.xyzx)).xyz;
                r2.w = (r7.zzzz & (1u).xxxx).w;
                r3.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r4.w = (r0.wwww + r5.wwww).w;
                x2[0].x = (asfloat(r4.wwww)).x;
                r4.w = (r0.wwww + r6.wwww).w;
                x2[1].x = (asfloat(r4.wwww)).x;
                r2.w = asuint(((0.0f).xxxx)).w;
                r3.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r2.w = asuint(((0.0f).xxxx)).w;
            r3.w = asuint(((0.0f).xxxx)).w;
        }
        r4.w = asuint((asfloat(r2.wwww))).w;
        r5.x = asuint((asfloat(r3.wwww))).x;
        while (true) {
            r5.y = asuint((asfloat((asuint((0.0f).xxxx) >= asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r5.yyyy)).x) != 0u) {
                break;
            }
            r5.y = (r5.xxxx + (4294967295u).xxxx).y;
            r5.z = asuint((x2[asuint((asfloat(r5.yyyy)).x)].xxxx)).z;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_shader_fxo_precise_17899 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_17899)).xyz;
            precise float4 fxo_shader_fxo_precise_18042 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_18042)).xyz;
            precise float4 fxo_shader_fxo_precise_18182 = (-asfloat(r3.xyzx)) + asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_18182)).xyz;
            precise float4 fxo_shader_fxo_precise_18325 = asfloat(r4.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_18325)).xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r5.w = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).w;
            r5.w = asuint((max(asfloat(r8.zzzz), asfloat(r5.wwww)))).w;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat(((0.0f).xxxx < asfloat(r6.xxxx)) ? 0xffffffffu : 0u))).y;
            r5.w = asuint((asfloat((asfloat(r6.xxxx) >= asfloat(r5.wwww)) ? 0xffffffffu : 0u))).w;
            r5.w = (r5.wwww & r6.yyyy).w;
            if (asuint((asfloat(r5.wwww)).x) != 0u) {
                r5.z = asuint((asfloat((asuint(asfloat(r5.zzzz)) >= asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).z;
                if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                    r5.z = (r6.wwww + asuint(float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f).xxxx)).z;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = asuint((asfloat(r8.wwww))).z;
                    r6.xy = asuint((asfloat(r9.zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_20826 = (-asfloat(r8.yzxy)) + asfloat(r6.xyzx);
                    r6.xyz = asuint((fxo_shader_fxo_precise_20826)).xyz;
                    r9.z = asuint((asfloat(r10.xxxx))).z;
                    precise float4 fxo_shader_fxo_precise_21043 = (-asfloat(r8.xyzx)) + asfloat(r9.xyzx);
                    r7.xyz = asuint((fxo_shader_fxo_precise_21043)).xyz;
                    precise float4 fxo_shader_fxo_precise_21202 = asfloat(r2.zxyz) * asfloat(r7.yzxy);
                    r9.xyz = asuint((fxo_shader_fxo_precise_21202)).xyz;
                    precise float4 fxo_shader_fxo_precise_21358 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    r9.xyz = asuint((fxo_shader_fxo_precise_21358)).xyz;
                    r5.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r8.w = asuint((asfloat((abs(asfloat(r5.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                    r5.w = asuint(((1.0f / asfloat(r5.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_21806 = asfloat(r3.zxyz) + (-asfloat(r8.zxyz));
                    r8.xyz = asuint((fxo_shader_fxo_precise_21806)).xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_22058 = asfloat(r5.wwww) * asfloat(r9.xxxx);
                    r9.y = asuint((fxo_shader_fxo_precise_22058)).y;
                    r9.z = asuint((asfloat((asfloat(r9.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat(((1.0f).xxxx < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).y;
                    r9.y = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r9.zzzz))))).y;
                    precise float4 fxo_shader_fxo_precise_22515 = asfloat(r6.xyzx) * asfloat(r8.xyzx);
                    r11.xyz = asuint((fxo_shader_fxo_precise_22515)).xyz;
                    precise float4 fxo_shader_fxo_precise_22672 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    r6.xyz = asuint((fxo_shader_fxo_precise_22672)).xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_22947 = asfloat(r5.wwww) * asfloat(r8.xxxx);
                    r8.x = asuint((fxo_shader_fxo_precise_22947)).x;
                    r8.y = asuint((asfloat((asfloat(r8.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_shader_fxo_precise_23201 = mad(asfloat(r9.xxxx), asfloat(r5.wwww), asfloat(r8.xxxx));
                    r8.x = asuint((fxo_shader_fxo_precise_23201)).x;
                    r8.x = asuint((asfloat(((1.0f).xxxx < asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
                    r8.x = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r8.yyyy))))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_23671 = asfloat(r5.wwww) * asfloat(r6.xxxx);
                    r6.y = asuint((fxo_shader_fxo_precise_23671)).y;
                    r6.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
                    r5.w = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r8.xxxx))))).w;
                    r6.xy = asuint((asuint(asfloat(r5.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r8.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                        r5.z = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).z;
                        r5.w = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                        r8.w = asuint((abs(asfloat(r5.wwww)))).w;
                        r5.w = (r4.wwww + (1u).xxxx).w;
                        r5.z = asuint((float4(asint(r5.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_25043 = asfloat(r5.zzzz) + (0.5f).xxxx;
                        r8.x = asuint((fxo_shader_fxo_precise_25043)).x;
                        x1[asuint((asfloat(r4.wwww)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.z = asuint((asfloat((asint(asfloat(r5.wwww)) == asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).z;
                        if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                            r4.w = asuint(((asfloat(10u)).xxxx)).w;
                            break;
                        }
                        r4.w = asuint((asfloat(r5.wwww))).w;
                    }
                    r5.x = asuint((asfloat(r5.yyyy))).x;
                }
                else {
                    r5.z = asuint((asfloat((asuint(asfloat(r5.yyyy)) < asuint((asfloat(31u)).xxxx)) ? 0xffffffffu : 0u))).z;
                    if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                        r5.z = (r0.wwww + r6.wwww).z;
                        x2[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r5.zzzz)).x;
                        r5.z = (r5.xxxx + (1u).xxxx).z;
                        r5.w = (r0.wwww + r7.wwww).w;
                        x2[asuint((asfloat(r5.xxxx)).x)].x = (asfloat(r5.wwww)).x;
                        r5.x = asuint((asfloat(r5.zzzz))).x;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.x = asuint((asfloat(r5.yyyy))).x;
            }
        }
    }
    else {
        r4.w = asuint(((0.0f).xxxx)).w;
    }
    r2.xyz = asuint((x1[0].xyzx)).xyz;
    r3.xyz = asuint((x1[1].xyzx)).xyz;
    r4.xyz = asuint((x1[2].xyzx)).xyz;
    r5.xyz = asuint((x1[3].xyzx)).xyz;
    r6.xyz = asuint((x1[4].xyzx)).xyz;
    r7.xyz = asuint((x1[5].xyzx)).xyz;
    r8.xyz = asuint((x1[6].xyzx)).xyz;
    r9.xyz = asuint((x1[7].xyzx)).xyz;
    r10.xyz = asuint((x1[8].xyzx)).xyz;
    r11.xyz = asuint((x1[9].xyzx)).xyz;
    r0.z = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1840 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r2.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_1840 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_1840)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_1840)).xyz;
    r0.z = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1858 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_1858 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r11.xyzx) : asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_1858)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_1858)).xyz;
    r0.z = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1876 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_1876 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_1876)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_1876)).xyz;
    r0.z = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1894 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_1894 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_1894)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_1894)).xyz;
    r0.z = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1912 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_1912 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_1912)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_1912)).xyz;
    r0.z = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1930 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_1930 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_1930)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_1930)).xyz;
    r0.z = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1948 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r11.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_1948 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r11.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_1948)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_1948)).xyz;
    r0.z = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1966 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_1966 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r2.xyzx) : asfloat(r5.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_1966)).xyz;
    r5.xyz = asuint((fxo_shader_fxo_swap_second_1966)).xyz;
    r0.z = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_1984 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_1984 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_1984)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_1984)).xyz;
    r0.z = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2002 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_2002 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r10.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_2002)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_2002)).xyz;
    r0.z = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2020 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_2020 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_2020)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_2020)).xyz;
    r0.z = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2038 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_2038 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r5.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_2038)).xyz;
    r5.xyz = asuint((fxo_shader_fxo_swap_second_2038)).xyz;
    r0.z = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2056 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_2056 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r6.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_2056)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_2056)).xyz;
    r0.z = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2074 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_2074 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r11.xyzx) : asfloat(r10.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_2074)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_2074)).xyz;
    r0.z = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2092 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_2092 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r7.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_2092)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_2092)).xyz;
    r0.z = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2110 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r2.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_2110 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_2110)).xyz;
    r3.xyz = asuint((fxo_shader_fxo_swap_second_2110)).xyz;
    r0.z = asuint((asfloat((asfloat(r5.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2128 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r5.xyzx);
    float4 fxo_shader_fxo_swap_second_2128 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r10.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_2128)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_2128)).xyz;
    r0.z = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2146 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_2146 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_2146)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_2146)).xyz;
    r0.z = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2164 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_2164 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r8.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_2164)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_2164)).xyz;
    r0.z = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2182 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_2182 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_2182)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_2182)).xyz;
    r0.z = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2200 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_2200 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_2200)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_2200)).xyz;
    r0.z = asuint((asfloat((asfloat(r5.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2218 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.xyzx);
    float4 fxo_shader_fxo_swap_second_2218 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r7.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_2218)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_2218)).xyz;
    r0.z = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2236 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_2236 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_2236)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_2236)).xyz;
    r0.z = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2254 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_2254 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_2254)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_2254)).xyz;
    r0.z = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2272 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r9.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_2272 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_2272)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_2272)).xyz;
    r0.z = asuint((asfloat((asfloat(r5.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2290 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r5.xyzx);
    float4 fxo_shader_fxo_swap_second_2290 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r8.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_2290)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_2290)).xyz;
    r0.z = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2308 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_2308 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_2308)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_2308)).xyz;
    r0.z = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2326 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r7.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_2326 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r8.xyzx) : asfloat(r7.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_2326)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_2326)).xyz;
    r0.z = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
    float4 fxo_shader_fxo_swap_first_2344 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r5.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_2344 = (asuint(asfloat(r0.zzzz)) != 0u) ? asfloat(r6.xyzx) : asfloat(r5.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_2344)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_2344)).xyz;
    x0[0].xyz = (asfloat(r11.xyzx)).xyz;
    x0[1].xyz = (asfloat(r10.xyzx)).xyz;
    x0[2].xyz = (asfloat(r9.xyzx)).xyz;
    x0[3].xyz = (asfloat(r8.xyzx)).xyz;
    x0[4].xyz = (asfloat(r7.xyzx)).xyz;
    x0[5].xyz = (asfloat(r6.xyzx)).xyz;
    x0[6].xyz = (asfloat(r5.xyzx)).xyz;
    x0[7].xyz = (asfloat(r4.xyzx)).xyz;
    x0[8].xyz = (asfloat(r3.xyzx)).xyz;
    x0[9].xyz = (asfloat(r2.xyzx)).xyz;
    r0.z = asuint((asfloat((asint((0.0f).xxxx) < asint(asfloat(r4.wwww))) ? 0xffffffffu : 0u))).z;
    x3[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x3[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    r0.w = (asuint((-float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_40014 = asfloat(r1.yyyy) * float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_40014)).xyz;
        precise float4 fxo_shader_fxo_precise_40241 = mad(asfloat(r1.xxxx), float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_40241)).xyz;
        precise float4 fxo_shader_fxo_precise_40490 = mad(asfloat(r1.wwww), float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_40490)).xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((asfloat(1u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_41279 = asfloat(r2.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_41279)).xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_41602 = asfloat(r2.wwww) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_41602)).xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (r0.wwww + r2.wwww).w;
        r0.w = (r0.wwww + (4294967295u).xxxx).w;
        x4[0].x = (asfloat(r2.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_shader_fxo_precise_42725 = (-asfloat(r3.xyzx)) + asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_42725)).xyz;
        precise float4 fxo_shader_fxo_precise_42860 = asfloat(r4.xyzx) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_42860)).xyz;
        precise float4 fxo_shader_fxo_precise_42992 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_42992)).xyz;
        precise float4 fxo_shader_fxo_precise_43127 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_43127)).xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r3.w = asuint((max(asfloat(r7.zzzz), asfloat(r3.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r4.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r4.w = asuint((min(asfloat(r5.zzzz), asfloat(r4.wwww)))).w;
        r5.x = asuint((asfloat(((0.0f).xxxx < asfloat(r4.wwww)) ? 0xffffffffu : 0u))).x;
        r3.w = asuint((asfloat((asfloat(r4.wwww) >= asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
        r3.w = (r3.wwww & r5.xxxx).w;
        if (asuint((asfloat(r3.wwww)).x) != 0u) {
            r3.w = asuint((asfloat((asuint(asfloat(r2.wwww)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r3.wwww)).x) != 0u) {
                r3.w = (r5.wwww + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                r5.z = asuint((asfloat(r7.wwww))).z;
                r5.xy = asuint((asfloat(r8.zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_45946 = (-asfloat(r7.yzxy)) + asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_45946)).xyz;
                r8.z = asuint((asfloat(r9.xxxx))).z;
                precise float4 fxo_shader_fxo_precise_46150 = (-asfloat(r7.xyzx)) + asfloat(r8.xyzx);
                r6.xyz = asuint((fxo_shader_fxo_precise_46150)).xyz;
                precise float4 fxo_shader_fxo_precise_46301 = asfloat(r2.zxyz) * asfloat(r6.yzxy);
                r8.xyz = asuint((fxo_shader_fxo_precise_46301)).xyz;
                precise float4 fxo_shader_fxo_precise_46449 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                r8.xyz = asuint((fxo_shader_fxo_precise_46449)).xyz;
                r4.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat((abs(asfloat(r4.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                r4.w = asuint(((1.0f / asfloat(r4.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_46877 = asfloat(r3.zxyz) + (-asfloat(r7.zxyz));
                r7.xyz = asuint((fxo_shader_fxo_precise_46877)).xyz;
                r8.x = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_47117 = asfloat(r4.wwww) * asfloat(r8.xxxx);
                r8.y = asuint((fxo_shader_fxo_precise_47117)).y;
                r8.z = asuint((asfloat((asfloat(r8.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                r8.y = asuint((asfloat(((1.0f).xxxx < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).y;
                r8.y = asuint((asfloat(asuint(asfloat(r8.yyyy)) | asuint(asfloat(r8.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_47554 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
                r10.xyz = asuint((fxo_shader_fxo_precise_47554)).xyz;
                precise float4 fxo_shader_fxo_precise_47703 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r10.xyzx)));
                r5.xyz = asuint((fxo_shader_fxo_precise_47703)).xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_47966 = asfloat(r4.wwww) * asfloat(r7.xxxx);
                r7.x = asuint((fxo_shader_fxo_precise_47966)).x;
                r7.y = asuint((asfloat((asfloat(r7.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_shader_fxo_precise_48208 = mad(asfloat(r8.xxxx), asfloat(r4.wwww), asfloat(r7.xxxx));
                r7.x = asuint((fxo_shader_fxo_precise_48208)).x;
                r7.x = asuint((asfloat(((1.0f).xxxx < asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).x;
                r7.x = asuint((asfloat(asuint(asfloat(r7.xxxx)) | asuint(asfloat(r7.yyyy))))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_48658 = asfloat(r4.wwww) * asfloat(r5.xxxx);
                r5.y = asuint((fxo_shader_fxo_precise_48658)).y;
                r5.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
                r4.w = asuint((asfloat(asuint(asfloat(r8.yyyy)) | asuint(asfloat(r7.xxxx))))).w;
                r5.xy = asuint((asuint(asfloat(r4.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r4.wwww)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_49456 = asfloat(r3.wwww) + (0.5f).xxxx;
                r7.x = asuint((fxo_shader_fxo_precise_49456)).x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x3[0].xyz = (asfloat(r5.xyzx)).xyz;
                r3.w = (r7.zzzz & (1u).xxxx).w;
                r4.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r5.x = (r2.wwww + r5.wwww).x;
                x4[0].x = (asfloat(r5.xxxx)).x;
                r5.x = (r2.wwww + r6.wwww).x;
                x4[1].x = (asfloat(r5.xxxx)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.w = asuint(((0.0f).xxxx)).w;
        }
        r5.x = asuint((asfloat(r3.wwww))).x;
        r5.y = asuint((asfloat(r4.wwww))).y;
        while (true) {
            r5.z = asuint((asfloat((asuint((0.0f).xxxx) >= asuint(asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                break;
            }
            r5.z = (r5.yyyy + (4294967295u).xxxx).z;
            r5.w = asuint((x4[asuint((asfloat(r5.zzzz)).x)].xxxx)).w;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_shader_fxo_precise_51530 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_51530)).xyz;
            precise float4 fxo_shader_fxo_precise_51673 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_51673)).xyz;
            precise float4 fxo_shader_fxo_precise_51813 = (-asfloat(r3.xyzx)) + asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_51813)).xyz;
            precise float4 fxo_shader_fxo_precise_51956 = asfloat(r4.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_51956)).xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r8.x = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).x;
            r8.x = asuint((max(asfloat(r8.zzzz), asfloat(r8.xxxx)))).x;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat(((0.0f).xxxx < asfloat(r6.xxxx)) ? 0xffffffffu : 0u))).y;
            r6.x = asuint((asfloat((asfloat(r6.xxxx) >= asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
            r6.x = (r6.xxxx & r6.yyyy).x;
            if (asuint((asfloat(r6.xxxx)).x) != 0u) {
                r5.w = asuint((asfloat((asuint(asfloat(r5.wwww)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
                if (asuint((asfloat(r5.wwww)).x) != 0u) {
                    r5.w = (r6.wwww + asuint(float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = asuint((asfloat(r8.wwww))).z;
                    r6.xy = asuint((asfloat(r9.zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_54457 = (-asfloat(r8.yzxy)) + asfloat(r6.xyzx);
                    r6.xyz = asuint((fxo_shader_fxo_precise_54457)).xyz;
                    r9.z = asuint((asfloat(r10.xxxx))).z;
                    precise float4 fxo_shader_fxo_precise_54674 = (-asfloat(r8.xyzx)) + asfloat(r9.xyzx);
                    r7.xyz = asuint((fxo_shader_fxo_precise_54674)).xyz;
                    precise float4 fxo_shader_fxo_precise_54833 = asfloat(r2.zxyz) * asfloat(r7.yzxy);
                    r9.xyz = asuint((fxo_shader_fxo_precise_54833)).xyz;
                    precise float4 fxo_shader_fxo_precise_54989 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    r9.xyz = asuint((fxo_shader_fxo_precise_54989)).xyz;
                    r8.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r9.w = asuint((asfloat((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_55437 = asfloat(r3.zxyz) + (-asfloat(r8.zxyz));
                    r8.xyz = asuint((fxo_shader_fxo_precise_55437)).xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_55689 = asfloat(r8.wwww) * asfloat(r9.xxxx);
                    r9.y = asuint((fxo_shader_fxo_precise_55689)).y;
                    r9.z = asuint((asfloat((asfloat(r9.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat(((1.0f).xxxx < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).y;
                    r9.y = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r9.zzzz))))).y;
                    precise float4 fxo_shader_fxo_precise_56146 = asfloat(r6.xyzx) * asfloat(r8.xyzx);
                    r11.xyz = asuint((fxo_shader_fxo_precise_56146)).xyz;
                    precise float4 fxo_shader_fxo_precise_56303 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    r6.xyz = asuint((fxo_shader_fxo_precise_56303)).xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_56578 = asfloat(r8.wwww) * asfloat(r8.xxxx);
                    r8.x = asuint((fxo_shader_fxo_precise_56578)).x;
                    r8.y = asuint((asfloat((asfloat(r8.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_shader_fxo_precise_56832 = mad(asfloat(r9.xxxx), asfloat(r8.wwww), asfloat(r8.xxxx));
                    r8.x = asuint((fxo_shader_fxo_precise_56832)).x;
                    r8.x = asuint((asfloat(((1.0f).xxxx < asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
                    r8.x = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r8.yyyy))))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_57302 = asfloat(r8.wwww) * asfloat(r6.xxxx);
                    r6.y = asuint((fxo_shader_fxo_precise_57302)).y;
                    r6.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
                    r6.x = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r8.xxxx))))).x;
                    r6.xy = asuint((asuint(asfloat(r6.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                        r5.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                        r6.x = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).x;
                        r8.w = asuint((abs(asfloat(r6.xxxx)))).w;
                        r6.x = (r5.xxxx + (1u).xxxx).x;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_58674 = asfloat(r5.wwww) + (0.5f).xxxx;
                        r8.x = asuint((fxo_shader_fxo_precise_58674)).x;
                        x3[asuint((asfloat(r5.xxxx)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.w = asuint((asfloat((asint(asfloat(r6.xxxx)) == asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r5.wwww)).x) != 0u) {
                            r5.x = asuint(((asfloat(10u)).xxxx)).x;
                            break;
                        }
                        r5.x = asuint((asfloat(r6.xxxx))).x;
                    }
                    r5.y = asuint((asfloat(r5.zzzz))).y;
                }
                else {
                    r5.w = asuint((asfloat((asuint(asfloat(r5.zzzz)) < asuint((asfloat(31u)).xxxx)) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r5.wwww)).x) != 0u) {
                        r5.w = (r2.wwww + r6.wwww).w;
                        x4[asuint((asfloat(r5.zzzz)).x)].x = (asfloat(r5.wwww)).x;
                        r5.w = (r5.yyyy + (1u).xxxx).w;
                        r6.x = (r2.wwww + r7.wwww).x;
                        x4[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r6.xxxx)).x;
                        r5.y = asuint((asfloat(r5.wwww))).y;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.y = asuint((asfloat(r5.zzzz))).y;
            }
        }
    }
    else {
        r5.x = asuint(((0.0f).xxxx)).x;
    }
    r2.xyz = asuint((x3[0].xyzx)).xyz;
    r3.xyz = asuint((x3[1].xyzx)).xyz;
    r4.xyz = asuint((x3[2].xyzx)).xyz;
    r5.yzw = asuint((x3[3].xxyz)).yzw;
    r6.xyz = asuint((x3[4].xyzx)).xyz;
    r7.xyz = asuint((x3[5].xyzx)).xyz;
    r8.xyz = asuint((x3[6].xyzx)).xyz;
    r9.xyz = asuint((x3[7].xyzx)).xyz;
    r10.xyz = asuint((x3[8].xyzx)).xyz;
    r11.xyz = asuint((x3[9].xyzx)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3792 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_3792 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_3792)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_3792)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3810 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_3810 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_3810)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_3810)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3828 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_3828 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_3828)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_3828)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r5.zzzz)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3846 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.yzwy) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_3846 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.yzwy);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_3846)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_3846)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3864 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_3864 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_3864)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_3864)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3882 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_3882 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_3882)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_3882)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3900 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_3900 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r11.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_3900)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_3900)).xyz;
    r0.w = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3918 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_3918 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r7.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_3918)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_3918)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3936 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_3936 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_3936)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_3936)).xyz;
    r0.w = asuint((asfloat((asfloat(r12.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3954 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r12.xyzx);
    float4 fxo_shader_fxo_swap_second_3954 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r10.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_3954)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_3954)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3972 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_3972 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_3972)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_3972)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_3990 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_3990 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r7.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_3990)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_3990)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4008 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_4008 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r6.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_4008)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_4008)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r12.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4026 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_4026 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r12.xyzx);
    r11.xyz = asuint((fxo_shader_fxo_swap_first_4026)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_4026)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4044 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_4044 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r10.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_4044)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_4044)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4062 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_4062 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_4062)).xyz;
    r3.xyz = asuint((fxo_shader_fxo_swap_second_4062)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4080 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_4080 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r11.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_4080)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_4080)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4098 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_4098 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_4098)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_4098)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4116 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_4116 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r8.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_4116)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_4116)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4134 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_4134 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_4134)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_4134)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4152 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_4152 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r11.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_4152)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_4152)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4170 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_4170 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_4170)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_4170)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4188 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_4188 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_4188)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_4188)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4206 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_4206 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_4206)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_4206)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4224 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_4224 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_4224)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_4224)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4242 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_4242 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r8.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_4242)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_4242)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4260 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_4260 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_4260)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_4260)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4278 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_4278 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_4278)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_4278)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_4296 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_4296 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r7.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_4296)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_4296)).xyz;
    x0[10].xyz = (asfloat(r12.xyzx)).xyz;
    x0[11].xyz = (asfloat(r11.xyzx)).xyz;
    x0[12].xyz = (asfloat(r10.xyzx)).xyz;
    x0[13].xyz = (asfloat(r9.xyzx)).xyz;
    x0[14].xyz = (asfloat(r8.xyzx)).xyz;
    x0[15].xyz = (asfloat(r7.xyzx)).xyz;
    x0[16].xyz = (asfloat(r6.xyzx)).xyz;
    x0[17].xyz = (asfloat(r4.xyzx)).xyz;
    x0[18].xyz = (asfloat(r3.xyzx)).xyz;
    x0[19].xyz = (asfloat(r2.xyzx)).xyz;
    r0.w = asuint((asfloat((asint((0.0f).xxxx) < asint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
    x5[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x5[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    r0.w = (asuint((-float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_73762 = asfloat(r1.yyyy) * float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_73762)).xyz;
        precise float4 fxo_shader_fxo_precise_73989 = mad(asfloat(r1.xxxx), float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_73989)).xyz;
        precise float4 fxo_shader_fxo_precise_74238 = mad(asfloat(r1.wwww), float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_74238)).xyz;
        r3.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((asfloat(2u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_75027 = asfloat(r2.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_75027)).xyz;
        r4.xyz = asuint(((1.0f / asfloat(r2.xyzx)))).xyz;
        r2.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_75350 = asfloat(r2.wwww) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_75350)).xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (r0.wwww + r2.wwww).w;
        r0.w = (r0.wwww + (4294967295u).xxxx).w;
        x6[0].x = (asfloat(r2.wwww)).x;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_shader_fxo_precise_76473 = (-asfloat(r3.xyzx)) + asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_76473)).xyz;
        precise float4 fxo_shader_fxo_precise_76608 = asfloat(r4.xyzx) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_76608)).xyz;
        precise float4 fxo_shader_fxo_precise_76740 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_76740)).xyz;
        precise float4 fxo_shader_fxo_precise_76875 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_76875)).xyz;
        r7.xyz = asuint((min(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).w;
        r3.w = asuint((max(asfloat(r7.zzzz), asfloat(r3.wwww)))).w;
        r5.xyz = asuint((max(asfloat(r5.xyzx), asfloat(r6.xyzx)))).xyz;
        r4.w = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx)))).w;
        r4.w = asuint((min(asfloat(r5.zzzz), asfloat(r4.wwww)))).w;
        r5.x = asuint((asfloat(((0.0f).xxxx < asfloat(r4.wwww)) ? 0xffffffffu : 0u))).x;
        r3.w = asuint((asfloat((asfloat(r4.wwww) >= asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
        r3.w = (r3.wwww & r5.xxxx).w;
        if (asuint((asfloat(r3.wwww)).x) != 0u) {
            r3.w = asuint((asfloat((asuint(asfloat(r2.wwww)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r3.wwww)).x) != 0u) {
                r3.w = (r5.wwww + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                r5.z = asuint((asfloat(r7.wwww))).z;
                r5.xy = asuint((asfloat(r8.zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_79694 = (-asfloat(r7.yzxy)) + asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_79694)).xyz;
                r8.z = asuint((asfloat(r9.xxxx))).z;
                precise float4 fxo_shader_fxo_precise_79898 = (-asfloat(r7.xyzx)) + asfloat(r8.xyzx);
                r6.xyz = asuint((fxo_shader_fxo_precise_79898)).xyz;
                precise float4 fxo_shader_fxo_precise_80049 = asfloat(r2.zxyz) * asfloat(r6.yzxy);
                r8.xyz = asuint((fxo_shader_fxo_precise_80049)).xyz;
                precise float4 fxo_shader_fxo_precise_80197 = mad(asfloat(r2.yzxy), asfloat(r6.zxyz), (-asfloat(r8.xyzx)));
                r8.xyz = asuint((fxo_shader_fxo_precise_80197)).xyz;
                r4.w = asuint((dot(asfloat(r5.zxyz).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat((abs(asfloat(r4.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                r4.w = asuint(((1.0f / asfloat(r4.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_80625 = asfloat(r3.zxyz) + (-asfloat(r7.zxyz));
                r7.xyz = asuint((fxo_shader_fxo_precise_80625)).xyz;
                r8.x = asuint((dot(asfloat(r7.yzxy).xyz, asfloat(r8.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_80865 = asfloat(r4.wwww) * asfloat(r8.xxxx);
                r8.y = asuint((fxo_shader_fxo_precise_80865)).y;
                r8.z = asuint((asfloat((asfloat(r8.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                r8.y = asuint((asfloat(((1.0f).xxxx < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).y;
                r8.y = asuint((asfloat(asuint(asfloat(r8.yyyy)) | asuint(asfloat(r8.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_81302 = asfloat(r5.xyzx) * asfloat(r7.xyzx);
                r10.xyz = asuint((fxo_shader_fxo_precise_81302)).xyz;
                precise float4 fxo_shader_fxo_precise_81451 = mad(asfloat(r7.zxyz), asfloat(r5.yzxy), (-asfloat(r10.xyzx)));
                r5.xyz = asuint((fxo_shader_fxo_precise_81451)).xyz;
                r7.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_81714 = asfloat(r4.wwww) * asfloat(r7.xxxx);
                r7.x = asuint((fxo_shader_fxo_precise_81714)).x;
                r7.y = asuint((asfloat((asfloat(r7.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_shader_fxo_precise_81956 = mad(asfloat(r8.xxxx), asfloat(r4.wwww), asfloat(r7.xxxx));
                r7.x = asuint((fxo_shader_fxo_precise_81956)).x;
                r7.x = asuint((asfloat(((1.0f).xxxx < asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).x;
                r7.x = asuint((asfloat(asuint(asfloat(r7.xxxx)) | asuint(asfloat(r7.yyyy))))).x;
                r5.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_82406 = asfloat(r4.wwww) * asfloat(r5.xxxx);
                r5.y = asuint((fxo_shader_fxo_precise_82406)).y;
                r5.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
                r4.w = asuint((asfloat(asuint(asfloat(r8.yyyy)) | asuint(asfloat(r7.xxxx))))).w;
                r5.xy = asuint((asuint(asfloat(r4.wwww)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r5.yzyy))).xy;
                r7.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r5.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.w = asuint((dot(asfloat(r9.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).w;
                r7.w = asuint((abs(asfloat(r4.wwww)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_83204 = asfloat(r3.wwww) + (0.5f).xxxx;
                r7.x = asuint((fxo_shader_fxo_precise_83204)).x;
                r5.xyz = asuint((asuint(asfloat(r7.zzzz)) != 0u ? asfloat(r7.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x5[0].xyz = (asfloat(r5.xyzx)).xyz;
                r3.w = (r7.zzzz & (1u).xxxx).w;
                r4.w = asuint(((0.0f).xxxx)).w;
            }
            else {
                r5.x = (r2.wwww + r5.wwww).x;
                x6[0].x = (asfloat(r5.xxxx)).x;
                r5.x = (r2.wwww + r6.wwww).x;
                x6[1].x = (asfloat(r5.xxxx)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.w = asuint(((asfloat(2u)).xxxx)).w;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.w = asuint(((0.0f).xxxx)).w;
        }
        r5.x = asuint((asfloat(r3.wwww))).x;
        r5.y = asuint((asfloat(r4.wwww))).y;
        while (true) {
            r5.z = asuint((asfloat((asuint((0.0f).xxxx) >= asuint(asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                break;
            }
            r5.z = (r5.yyyy + (4294967295u).xxxx).z;
            r5.w = asuint((x6[asuint((asfloat(r5.zzzz)).x)].xxxx)).w;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_shader_fxo_precise_85278 = (-asfloat(r3.xyzx)) + asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_85278)).xyz;
            precise float4 fxo_shader_fxo_precise_85421 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_85421)).xyz;
            precise float4 fxo_shader_fxo_precise_85561 = (-asfloat(r3.xyzx)) + asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_85561)).xyz;
            precise float4 fxo_shader_fxo_precise_85704 = asfloat(r4.xyzx) * asfloat(r7.xyzx);
            r7.xyz = asuint((fxo_shader_fxo_precise_85704)).xyz;
            r8.xyz = asuint((min(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r8.x = asuint((max(asfloat(r8.yyyy), asfloat(r8.xxxx)))).x;
            r8.x = asuint((max(asfloat(r8.zzzz), asfloat(r8.xxxx)))).x;
            r6.xyz = asuint((max(asfloat(r6.xyzx), asfloat(r7.xyzx)))).xyz;
            r6.x = asuint((min(asfloat(r6.yyyy), asfloat(r6.xxxx)))).x;
            r6.x = asuint((min(asfloat(r6.zzzz), asfloat(r6.xxxx)))).x;
            r6.y = asuint((asfloat(((0.0f).xxxx < asfloat(r6.xxxx)) ? 0xffffffffu : 0u))).y;
            r6.x = asuint((asfloat((asfloat(r6.xxxx) >= asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
            r6.x = (r6.xxxx & r6.yyyy).x;
            if (asuint((asfloat(r6.xxxx)).x) != 0u) {
                r5.w = asuint((asfloat((asuint(asfloat(r5.wwww)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
                if (asuint((asfloat(r5.wwww)).x) != 0u) {
                    r5.w = (r6.wwww + asuint(float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = asuint((asfloat(r8.wwww))).z;
                    r6.xy = asuint((asfloat(r9.zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_88205 = (-asfloat(r8.yzxy)) + asfloat(r6.xyzx);
                    r6.xyz = asuint((fxo_shader_fxo_precise_88205)).xyz;
                    r9.z = asuint((asfloat(r10.xxxx))).z;
                    precise float4 fxo_shader_fxo_precise_88422 = (-asfloat(r8.xyzx)) + asfloat(r9.xyzx);
                    r7.xyz = asuint((fxo_shader_fxo_precise_88422)).xyz;
                    precise float4 fxo_shader_fxo_precise_88581 = asfloat(r2.zxyz) * asfloat(r7.yzxy);
                    r9.xyz = asuint((fxo_shader_fxo_precise_88581)).xyz;
                    precise float4 fxo_shader_fxo_precise_88737 = mad(asfloat(r2.yzxy), asfloat(r7.zxyz), (-asfloat(r9.xyzx)));
                    r9.xyz = asuint((fxo_shader_fxo_precise_88737)).xyz;
                    r8.w = asuint((dot(asfloat(r6.zxyz).xyz, asfloat(r9.xyzx).xyz).xxxx)).w;
                    r9.w = asuint((asfloat((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_89185 = asfloat(r3.zxyz) + (-asfloat(r8.zxyz));
                    r8.xyz = asuint((fxo_shader_fxo_precise_89185)).xyz;
                    r9.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r9.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_89437 = asfloat(r8.wwww) * asfloat(r9.xxxx);
                    r9.y = asuint((fxo_shader_fxo_precise_89437)).y;
                    r9.z = asuint((asfloat((asfloat(r9.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                    r9.y = asuint((asfloat(((1.0f).xxxx < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).y;
                    r9.y = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r9.zzzz))))).y;
                    precise float4 fxo_shader_fxo_precise_89894 = asfloat(r6.xyzx) * asfloat(r8.xyzx);
                    r11.xyz = asuint((fxo_shader_fxo_precise_89894)).xyz;
                    precise float4 fxo_shader_fxo_precise_90051 = mad(asfloat(r8.zxyz), asfloat(r6.yzxy), (-asfloat(r11.xyzx)));
                    r6.xyz = asuint((fxo_shader_fxo_precise_90051)).xyz;
                    r8.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_90326 = asfloat(r8.wwww) * asfloat(r8.xxxx);
                    r8.x = asuint((fxo_shader_fxo_precise_90326)).x;
                    r8.y = asuint((asfloat((asfloat(r8.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                    precise float4 fxo_shader_fxo_precise_90580 = mad(asfloat(r9.xxxx), asfloat(r8.wwww), asfloat(r8.xxxx));
                    r8.x = asuint((fxo_shader_fxo_precise_90580)).x;
                    r8.x = asuint((asfloat(((1.0f).xxxx < asfloat(r8.xxxx)) ? 0xffffffffu : 0u))).x;
                    r8.x = asuint((asfloat(asuint(asfloat(r8.xxxx)) | asuint(asfloat(r8.yyyy))))).x;
                    r6.x = asuint((dot(asfloat(r7.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_91050 = asfloat(r8.wwww) * asfloat(r6.xxxx);
                    r6.y = asuint((fxo_shader_fxo_precise_91050)).y;
                    r6.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).z;
                    r6.x = asuint((asfloat(asuint(asfloat(r9.yyyy)) | asuint(asfloat(r8.xxxx))))).x;
                    r6.xy = asuint((asuint(asfloat(r6.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r6.yzyy))).xy;
                    r8.yz = asuint((asuint(asfloat(r9.wwww)) != 0u ? asfloat(r6.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                        r5.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                        r6.x = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r2.xyzx)).xyz).xxxx)).x;
                        r8.w = asuint((abs(asfloat(r6.xxxx)))).w;
                        r6.x = (r5.xxxx + (1u).xxxx).x;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_shader_fxo_precise_92422 = asfloat(r5.wwww) + (0.5f).xxxx;
                        r8.x = asuint((fxo_shader_fxo_precise_92422)).x;
                        x5[asuint((asfloat(r5.xxxx)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.w = asuint((asfloat((asint(asfloat(r6.xxxx)) == asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).w;
                        if (asuint((asfloat(r5.wwww)).x) != 0u) {
                            r5.x = asuint(((asfloat(10u)).xxxx)).x;
                            break;
                        }
                        r5.x = asuint((asfloat(r6.xxxx))).x;
                    }
                    r5.y = asuint((asfloat(r5.zzzz))).y;
                }
                else {
                    r5.w = asuint((asfloat((asuint(asfloat(r5.zzzz)) < asuint((asfloat(31u)).xxxx)) ? 0xffffffffu : 0u))).w;
                    if (asuint((asfloat(r5.wwww)).x) != 0u) {
                        r5.w = (r2.wwww + r6.wwww).w;
                        x6[asuint((asfloat(r5.zzzz)).x)].x = (asfloat(r5.wwww)).x;
                        r5.w = (r5.yyyy + (1u).xxxx).w;
                        r6.x = (r2.wwww + r7.wwww).x;
                        x6[asuint((asfloat(r5.yyyy)).x)].x = (asfloat(r6.xxxx)).x;
                        r5.y = asuint((asfloat(r5.wwww))).y;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r5.y = asuint((asfloat(r5.zzzz))).y;
            }
        }
    }
    else {
        r5.x = asuint(((0.0f).xxxx)).x;
    }
    r2.xyz = asuint((x5[0].xyzx)).xyz;
    r3.xyz = asuint((x5[1].xyzx)).xyz;
    r4.xyz = asuint((x5[2].xyzx)).xyz;
    r5.yzw = asuint((x5[3].xxyz)).yzw;
    r6.xyz = asuint((x5[4].xyzx)).xyz;
    r7.xyz = asuint((x5[5].xyzx)).xyz;
    r8.xyz = asuint((x5[6].xyzx)).xyz;
    r9.xyz = asuint((x5[7].xyzx)).xyz;
    r10.xyz = asuint((x5[8].xyzx)).xyz;
    r11.xyz = asuint((x5[9].xyzx)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5751 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_5751 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_5751)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_5751)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5769 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_5769 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_5769)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_5769)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5787 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_5787 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r4.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_5787)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_5787)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r5.zzzz)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5805 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.yzwy) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_5805 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.yzwy);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_5805)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_5805)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5823 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_5823 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_5823)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_5823)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5841 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_5841 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_5841)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_5841)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5859 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_5859 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r11.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_5859)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_5859)).xyz;
    r0.w = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5877 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_5877 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r7.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_5877)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_5877)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5895 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_5895 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_5895)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_5895)).xyz;
    r0.w = asuint((asfloat((asfloat(r12.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5913 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r12.xyzx);
    float4 fxo_shader_fxo_swap_second_5913 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r10.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_5913)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_5913)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5931 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_5931 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_5931)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_5931)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5949 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_5949 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r7.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_5949)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_5949)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5967 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_5967 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r6.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_5967)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_5967)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r12.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_5985 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_5985 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r12.xyzx);
    r11.xyz = asuint((fxo_shader_fxo_swap_first_5985)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_5985)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6003 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_6003 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r10.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_6003)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_6003)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6021 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_6021 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_6021)).xyz;
    r3.xyz = asuint((fxo_shader_fxo_swap_second_6021)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6039 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_6039 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r11.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_6039)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_6039)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6057 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_6057 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_6057)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_6057)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6075 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_6075 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r8.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_6075)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_6075)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6093 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_6093 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_6093)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_6093)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6111 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_6111 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r11.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_6111)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_6111)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6129 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_6129 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r9.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_6129)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_6129)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6147 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_6147 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r8.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_6147)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_6147)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6165 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_6165 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r4.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_6165)).xyz;
    r4.xyz = asuint((fxo_shader_fxo_swap_second_6165)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6183 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_6183 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_6183)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_6183)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6201 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_6201 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r8.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_6201)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_6201)).xyz;
    r0.w = asuint((asfloat((asfloat(r4.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6219 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xyzx);
    float4 fxo_shader_fxo_swap_second_6219 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xyzx) : asfloat(r6.xyzx);
    r4.xyz = asuint((fxo_shader_fxo_swap_first_6219)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_6219)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6237 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_6237 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_6237)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_6237)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_6255 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_6255 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r7.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_6255)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_6255)).xyz;
    x0[20].xyz = (asfloat(r12.xyzx)).xyz;
    x0[21].xyz = (asfloat(r11.xyzx)).xyz;
    x0[22].xyz = (asfloat(r10.xyzx)).xyz;
    x0[23].xyz = (asfloat(r9.xyzx)).xyz;
    x0[24].xyz = (asfloat(r8.xyzx)).xyz;
    x0[25].xyz = (asfloat(r7.xyzx)).xyz;
    x0[26].xyz = (asfloat(r6.xyzx)).xyz;
    x0[27].xyz = (asfloat(r4.xyzx)).xyz;
    x0[28].xyz = (asfloat(r3.xyzx)).xyz;
    x0[29].xyz = (asfloat(r2.xyzx)).xyz;
    r0.w = asuint((asfloat((asint((0.0f).xxxx) < asint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
    x7[0].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[1].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[2].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[3].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[4].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[5].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[6].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[7].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[8].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    x7[9].xyz = (float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f)).xyz;
    r0.w = (asuint((-float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)) + asuint(float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f).xxxx)).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_107510 = asfloat(r1.yyyy) * float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_107510)).xyz;
        precise float4 fxo_shader_fxo_precise_107739 = mad(asfloat(r1.xxxx), float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]).xyzx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_107739)).xyz;
        precise float4 fxo_shader_fxo_precise_107990 = mad(asfloat(r1.wwww), float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_107990)).xyw;
        r2.xyz = asuint((asfloat(uint4(g_localizedShotPosSRV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_localizedShotPosSRV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_localizedShotPosSRV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_localizedShotPosSRV[asuint((asfloat(3u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r2.w = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r1.xywx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_108781 = asfloat(r1.xyxw) * asfloat(r2.wwww);
        r1.xyw = asuint((fxo_shader_fxo_precise_108781)).xyw;
        r3.xyz = asuint(((1.0f / asfloat(r1.xywx)))).xyz;
        r2.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_109106 = asfloat(r2.wwww) * asfloat(r3.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_109106)).xyz;
        r2.w = (asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx) << ((1u).xxxx & 31u)).w;
        r0.w = (r0.wwww + r2.wwww).w;
        r0.w = (r0.wwww + (4294967295u).xxxx).w;
        x8[0].x = (asfloat(r2.wwww)).x;
        r4.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
        precise float4 fxo_shader_fxo_precise_110231 = (-asfloat(r2.xyzx)) + asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_110231)).xyz;
        precise float4 fxo_shader_fxo_precise_110368 = asfloat(r3.xyzx) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_110368)).xyz;
        precise float4 fxo_shader_fxo_precise_110502 = (-asfloat(r2.xyzx)) + asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_110502)).xyz;
        precise float4 fxo_shader_fxo_precise_110639 = asfloat(r3.xyzx) * asfloat(r5.xyzx);
        r5.xyz = asuint((fxo_shader_fxo_precise_110639)).xyz;
        r6.xyz = asuint((min(asfloat(r4.xyzx), asfloat(r5.xyzx)))).xyz;
        r3.w = asuint((max(asfloat(r6.yyyy), asfloat(r6.xxxx)))).w;
        r3.w = asuint((max(asfloat(r6.zzzz), asfloat(r3.wwww)))).w;
        r4.xyz = asuint((max(asfloat(r4.xyzx), asfloat(r5.xyzx)))).xyz;
        r4.x = asuint((min(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
        r4.x = asuint((min(asfloat(r4.zzzz), asfloat(r4.xxxx)))).x;
        r4.y = asuint((asfloat(((0.0f).xxxx < asfloat(r4.xxxx)) ? 0xffffffffu : 0u))).y;
        r3.w = asuint((asfloat((asfloat(r4.xxxx) >= asfloat(r3.wwww)) ? 0xffffffffu : 0u))).w;
        r3.w = (r3.wwww & r4.yyyy).w;
        if (asuint((asfloat(r3.wwww)).x) != 0u) {
            r3.w = asuint((asfloat((asuint(asfloat(r2.wwww)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r3.wwww)).x) != 0u) {
                r3.w = (r4.wwww + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)).w;
                r6.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                r7.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                r3.w = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r3.wwww)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).w;
                r4.z = asuint((asfloat(r6.wwww))).z;
                r4.xy = asuint((asfloat(r7.zwzz))).xy;
                precise float4 fxo_shader_fxo_precise_113460 = (-asfloat(r6.yzxy)) + asfloat(r4.xyzx);
                r4.xyz = asuint((fxo_shader_fxo_precise_113460)).xyz;
                r7.z = asuint((asfloat(r8.xxxx))).z;
                precise float4 fxo_shader_fxo_precise_113666 = (-asfloat(r6.xyzx)) + asfloat(r7.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_113666)).xyz;
                precise float4 fxo_shader_fxo_precise_113819 = asfloat(r1.wxyw) * asfloat(r5.yzxy);
                r7.xyz = asuint((fxo_shader_fxo_precise_113819)).xyz;
                precise float4 fxo_shader_fxo_precise_113969 = mad(asfloat(r1.ywxy), asfloat(r5.zxyz), (-asfloat(r7.xyzx)));
                r7.xyz = asuint((fxo_shader_fxo_precise_113969)).xyz;
                r6.w = asuint((dot(asfloat(r4.zxyz).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                r7.w = asuint((asfloat((abs(asfloat(r6.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
                r6.w = asuint(((1.0f / asfloat(r6.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_114399 = asfloat(r2.zxyz) + (-asfloat(r6.zxyz));
                r6.xyz = asuint((fxo_shader_fxo_precise_114399)).xyz;
                r7.x = asuint((dot(asfloat(r6.yzxy).xyz, asfloat(r7.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_114641 = asfloat(r6.wwww) * asfloat(r7.xxxx);
                r7.y = asuint((fxo_shader_fxo_precise_114641)).y;
                r7.z = asuint((asfloat((asfloat(r7.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                r7.y = asuint((asfloat(((1.0f).xxxx < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).y;
                r7.y = asuint((asfloat(asuint(asfloat(r7.yyyy)) | asuint(asfloat(r7.zzzz))))).y;
                precise float4 fxo_shader_fxo_precise_115080 = asfloat(r4.xyzx) * asfloat(r6.xyzx);
                r9.xyz = asuint((fxo_shader_fxo_precise_115080)).xyz;
                precise float4 fxo_shader_fxo_precise_115230 = mad(asfloat(r6.zxyz), asfloat(r4.yzxy), (-asfloat(r9.xyzx)));
                r4.xyz = asuint((fxo_shader_fxo_precise_115230)).xyz;
                r6.x = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_115494 = asfloat(r6.wwww) * asfloat(r6.xxxx);
                r6.x = asuint((fxo_shader_fxo_precise_115494)).x;
                r6.y = asuint((asfloat((asfloat(r6.xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
                precise float4 fxo_shader_fxo_precise_115738 = mad(asfloat(r7.xxxx), asfloat(r6.wwww), asfloat(r6.xxxx));
                r6.x = asuint((fxo_shader_fxo_precise_115738)).x;
                r6.x = asuint((asfloat(((1.0f).xxxx < asfloat(r6.xxxx)) ? 0xffffffffu : 0u))).x;
                r6.x = asuint((asfloat(asuint(asfloat(r6.xxxx)) | asuint(asfloat(r6.yyyy))))).x;
                r4.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).x;
                precise float4 fxo_shader_fxo_precise_116190 = asfloat(r6.wwww) * asfloat(r4.xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_116190)).y;
                r4.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).z;
                r4.x = asuint((asfloat(asuint(asfloat(r7.yyyy)) | asuint(asfloat(r6.xxxx))))).x;
                r4.xy = asuint((asuint(asfloat(r4.xxxx)) != 0u ? float4(3.40282e+38f, 0.0f, 0.0f, 0.0f) : asfloat(r4.yzyy))).xy;
                r6.yz = asuint((asuint(asfloat(r7.wwww)) != 0u ? asfloat(r4.xxyx) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                r4.x = asuint((dot(asfloat(r8.yzwy).xyz, (-asfloat(r1.xywx)).xyz).xxxx)).x;
                r6.w = asuint((abs(asfloat(r4.xxxx)))).w;
                r3.w = asuint((float4(asint(r3.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_116990 = asfloat(r3.wwww) + (0.5f).xxxx;
                r6.x = asuint((fxo_shader_fxo_precise_116990)).x;
                r4.xyz = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r6.xywx) : float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, 0.0f))).xyz;
                x7[0].xyz = (asfloat(r4.xyzx)).xyz;
                r3.w = (r6.zzzz & (1u).xxxx).w;
                r4.x = asuint(((0.0f).xxxx)).x;
            }
            else {
                r4.y = (r2.wwww + r4.wwww).y;
                x8[0].x = (asfloat(r4.yyyy)).x;
                r4.y = (r2.wwww + r5.wwww).y;
                x8[1].x = (asfloat(r4.yyyy)).x;
                r3.w = asuint(((0.0f).xxxx)).w;
                r4.x = asuint(((asfloat(2u)).xxxx)).x;
            }
        }
        else {
            r3.w = asuint(((0.0f).xxxx)).w;
            r4.x = asuint(((0.0f).xxxx)).x;
        }
        r4.y = asuint((asfloat(r3.wwww))).y;
        r4.z = asuint((asfloat(r4.xxxx))).z;
        while (true) {
            r4.w = asuint((asfloat((asuint((0.0f).xxxx) >= asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r4.wwww)).x) != 0u) {
                break;
            }
            r4.w = (r4.zzzz + (4294967295u).xxxx).w;
            r5.x = asuint((x8[asuint((asfloat(r4.wwww)).x)].xxxx)).x;
            r6.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.xyzw = asuint((asfloat(uint4(g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allBvhs[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u])))).xyzw;
            precise float4 fxo_shader_fxo_precise_119066 = (-asfloat(r2.xxyz)) + asfloat(r6.xxyz);
            r5.yzw = asuint((fxo_shader_fxo_precise_119066)).yzw;
            precise float4 fxo_shader_fxo_precise_119211 = asfloat(r3.xxyz) * asfloat(r5.yyzw);
            r5.yzw = asuint((fxo_shader_fxo_precise_119211)).yzw;
            precise float4 fxo_shader_fxo_precise_119353 = (-asfloat(r2.xyzx)) + asfloat(r7.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_119353)).xyz;
            precise float4 fxo_shader_fxo_precise_119498 = asfloat(r3.xyzx) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_119498)).xyz;
            r7.xyz = asuint((min(asfloat(r5.yzwy), asfloat(r6.xyzx)))).xyz;
            r7.x = asuint((max(asfloat(r7.yyyy), asfloat(r7.xxxx)))).x;
            r7.x = asuint((max(asfloat(r7.zzzz), asfloat(r7.xxxx)))).x;
            r5.yzw = asuint((max(asfloat(r5.yyzw), asfloat(r6.xxyz)))).yzw;
            r5.y = asuint((min(asfloat(r5.zzzz), asfloat(r5.yyyy)))).y;
            r5.y = asuint((min(asfloat(r5.wwww), asfloat(r5.yyyy)))).y;
            r5.z = asuint((asfloat(((0.0f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
            r5.y = asuint((asfloat((asfloat(r5.yyyy) >= asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).y;
            r5.y = (r5.yyyy & r5.zzzz).y;
            if (asuint((asfloat(r5.yyyy)).x) != 0u) {
                r5.x = asuint((asfloat((asuint(asfloat(r5.xxxx)) >= asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r5.xxxx)).x) != 0u) {
                    r5.x = (r6.wwww + asuint(float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f).xxxx)).x;
                    r8.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
                    r9.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
                    r10.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
                    r6.z = asuint((asfloat(r8.wwww))).z;
                    r6.xy = asuint((asfloat(r9.zwzz))).xy;
                    precise float4 fxo_shader_fxo_precise_122001 = (-asfloat(r8.yyzx)) + asfloat(r6.xxyz);
                    r5.yzw = asuint((fxo_shader_fxo_precise_122001)).yzw;
                    r9.z = asuint((asfloat(r10.xxxx))).z;
                    precise float4 fxo_shader_fxo_precise_122220 = (-asfloat(r8.xyzx)) + asfloat(r9.xyzx);
                    r6.xyz = asuint((fxo_shader_fxo_precise_122220)).xyz;
                    precise float4 fxo_shader_fxo_precise_122381 = asfloat(r1.wxyw) * asfloat(r6.yzxy);
                    r7.xyz = asuint((fxo_shader_fxo_precise_122381)).xyz;
                    precise float4 fxo_shader_fxo_precise_122539 = mad(asfloat(r1.ywxy), asfloat(r6.zxyz), (-asfloat(r7.xyzx)));
                    r7.xyz = asuint((fxo_shader_fxo_precise_122539)).xyz;
                    r8.w = asuint((dot(asfloat(r5.wyzw).xyz, asfloat(r7.xyzx).xyz).xxxx)).w;
                    r9.x = asuint((asfloat((abs(asfloat(r8.wwww)) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).x;
                    r8.w = asuint(((1.0f / asfloat(r8.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_122989 = asfloat(r2.zxyz) + (-asfloat(r8.zxyz));
                    r8.xyz = asuint((fxo_shader_fxo_precise_122989)).xyz;
                    r7.x = asuint((dot(asfloat(r8.yzxy).xyz, asfloat(r7.xyzx).xyz).xxxx)).x;
                    precise float4 fxo_shader_fxo_precise_123243 = asfloat(r8.wwww) * asfloat(r7.xxxx);
                    r7.y = asuint((fxo_shader_fxo_precise_123243)).y;
                    r7.z = asuint((asfloat((asfloat(r7.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
                    r7.y = asuint((asfloat(((1.0f).xxxx < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).y;
                    r7.y = asuint((asfloat(asuint(asfloat(r7.yyyy)) | asuint(asfloat(r7.zzzz))))).y;
                    precise float4 fxo_shader_fxo_precise_123702 = asfloat(r5.yyzw) * asfloat(r8.xxyz);
                    r9.yzw = asuint((fxo_shader_fxo_precise_123702)).yzw;
                    precise float4 fxo_shader_fxo_precise_123860 = mad(asfloat(r8.zzxy), asfloat(r5.zzwy), (-asfloat(r9.yyzw)));
                    r5.yzw = asuint((fxo_shader_fxo_precise_123860)).yzw;
                    r7.z = asuint((dot(asfloat(r1.xywx).xyz, asfloat(r5.yzwy).xyz).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_124136 = asfloat(r8.wwww) * asfloat(r7.zzzz);
                    r7.z = asuint((fxo_shader_fxo_precise_124136)).z;
                    r8.x = asuint((asfloat((asfloat(r7.zzzz) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).x;
                    precise float4 fxo_shader_fxo_precise_124392 = mad(asfloat(r7.xxxx), asfloat(r8.wwww), asfloat(r7.zzzz));
                    r7.x = asuint((fxo_shader_fxo_precise_124392)).x;
                    r7.x = asuint((asfloat(((1.0f).xxxx < asfloat(r7.xxxx)) ? 0xffffffffu : 0u))).x;
                    r7.x = asuint((asfloat(asuint(asfloat(r7.xxxx)) | asuint(asfloat(r8.xxxx))))).x;
                    r5.y = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r5.yzwy).xyz).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_124864 = asfloat(r8.wwww) * asfloat(r5.yyyy);
                    r5.y = asuint((fxo_shader_fxo_precise_124864)).y;
                    r5.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).z;
                    r5.w = asuint((asfloat(asuint(asfloat(r7.yyyy)) | asuint(asfloat(r7.xxxx))))).w;
                    r5.yz = asuint((asuint(asfloat(r5.wwww)) != 0u ? float4(0.0f, 3.40282e+38f, 0.0f, 0.0f) : asfloat(r5.yyzy))).yz;
                    r8.yz = asuint((asuint(asfloat(r9.xxxx)) != 0u ? asfloat(r5.yyzy) : float4(0.0f, 3.40282e+38f, 0.0f, 0.0f))).yz;
                    if (asuint((asfloat(r8.zzzz)).x) != 0u) {
                        r5.x = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r5.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).x;
                        r5.y = asuint((dot(asfloat(r10.yzwy).xyz, (-asfloat(r1.xywx)).xyz).xxxx)).y;
                        r8.w = asuint((abs(asfloat(r5.yyyy)))).w;
                        r5.y = (r4.yyyy + (1u).xxxx).y;
                        r5.x = asuint((float4(asint(r5.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_126238 = asfloat(r5.xxxx) + (0.5f).xxxx;
                        r8.x = asuint((fxo_shader_fxo_precise_126238)).x;
                        x7[asuint((asfloat(r4.yyyy)).x)].xyz = (asfloat(r8.xywx)).xyz;
                        r5.x = asuint((asfloat((asint(asfloat(r5.yyyy)) == asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).x;
                        if (asuint((asfloat(r5.xxxx)).x) != 0u) {
                            r4.y = asuint(((asfloat(10u)).xxxx)).y;
                            break;
                        }
                        r4.y = asuint((asfloat(r5.yyyy))).y;
                    }
                    r4.z = asuint((asfloat(r4.wwww))).z;
                }
                else {
                    r5.x = asuint((asfloat((asuint(asfloat(r4.wwww)) < asuint((asfloat(31u)).xxxx)) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r5.xxxx)).x) != 0u) {
                        r5.x = (r2.wwww + r6.wwww).x;
                        x8[asuint((asfloat(r4.wwww)).x)].x = (asfloat(r5.xxxx)).x;
                        r5.x = (r4.zzzz + (1u).xxxx).x;
                        r5.y = (r2.wwww + r7.wwww).y;
                        x8[asuint((asfloat(r4.zzzz)).x)].x = (asfloat(r5.yyyy)).x;
                        r4.z = asuint((asfloat(r5.xxxx))).z;
                    }
                    else {
                        break;
                    }
                }
            }
            else {
                r4.z = asuint((asfloat(r4.wwww))).z;
            }
        }
    }
    else {
        r4.y = asuint(((0.0f).xxxx)).y;
    }
    r1.xyw = asuint((x7[0].xyxz)).xyw;
    r2.xyz = asuint((x7[1].xyzx)).xyz;
    r3.xyz = asuint((x7[2].xyzx)).xyz;
    r4.xzw = asuint((x7[3].xxyz)).xzw;
    r5.xyz = asuint((x7[4].xyzx)).xyz;
    r6.xyz = asuint((x7[5].xyzx)).xyz;
    r7.xyz = asuint((x7[6].xyzx)).xyz;
    r8.xyz = asuint((x7[7].xyzx)).xyz;
    r9.xyz = asuint((x7[8].xyzx)).xyz;
    r10.xyz = asuint((x7[9].xyzx)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7710 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r1.xywx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_7710 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r1.xywx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_7710)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_7710)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r2.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7728 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_7728 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_7728)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_7728)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7746 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_7746 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_7746)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_7746)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r4.zzzz)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7764 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r4.xzwx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_7764 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r4.xzwx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_7764)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_7764)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7782 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_7782 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_7782)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_7782)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7800 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_7800 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r11.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_7800)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_7800)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7818 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_7818 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r10.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_7818)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_7818)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7836 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_7836 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r6.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_7836)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_7836)).xyz;
    r0.w = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7854 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_7854 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r3.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_7854)).xyz;
    r3.xyz = asuint((fxo_shader_fxo_swap_second_7854)).xyz;
    r0.w = asuint((asfloat((asfloat(r12.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7872 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r12.xyzx);
    float4 fxo_shader_fxo_swap_second_7872 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r11.xyzx);
    r11.xyz = asuint((fxo_shader_fxo_swap_first_7872)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_7872)).xyz;
    r0.w = asuint((asfloat((asfloat(r7.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7890 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r7.xyzx);
    float4 fxo_shader_fxo_swap_second_7890 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r8.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_7890)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_7890)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7908 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_7908 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r9.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_7908)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_7908)).xyz;
    r0.w = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7926 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_7926 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r5.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_7926)).xyz;
    r5.xyz = asuint((fxo_shader_fxo_swap_second_7926)).xyz;
    r0.w = asuint((asfloat((asfloat(r10.yyyy) < asfloat(r12.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7944 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r12.xyzx) : asfloat(r10.xyzx);
    float4 fxo_shader_fxo_swap_second_7944 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r12.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_7944)).xyz;
    r12.xyz = asuint((fxo_shader_fxo_swap_second_7944)).xyz;
    r0.w = asuint((asfloat((asfloat(r5.yyyy) < asfloat(r11.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7962 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r5.xyzx);
    float4 fxo_shader_fxo_swap_second_7962 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r11.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_7962)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_7962)).xyz;
    r0.w = asuint((asfloat((asfloat(r2.yyyy) < asfloat(r6.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7980 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r2.xyzx);
    float4 fxo_shader_fxo_swap_second_7980 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r2.xyzx) : asfloat(r6.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_swap_first_7980)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_7980)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_7998 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_7998 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_7998)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_7998)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8016 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_8016 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r8.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_8016)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_8016)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8034 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_8034 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r7.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_8034)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_8034)).xyz;
    r0.w = asuint((asfloat((asfloat(r3.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8052 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r3.xyzx);
    float4 fxo_shader_fxo_swap_second_8052 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r5.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_8052)).xyz;
    r5.xyz = asuint((fxo_shader_fxo_swap_second_8052)).xyz;
    r0.w = asuint((asfloat((asfloat(r11.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8070 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r11.xyzx);
    float4 fxo_shader_fxo_swap_second_8070 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r11.xyzx) : asfloat(r10.xyzx);
    r10.xyz = asuint((fxo_shader_fxo_swap_first_8070)).xyz;
    r11.xyz = asuint((fxo_shader_fxo_swap_second_8070)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r8.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8088 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_8088 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_8088)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_8088)).xyz;
    r0.w = asuint((asfloat((asfloat(r5.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8106 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r5.xyzx);
    float4 fxo_shader_fxo_swap_second_8106 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r7.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_8106)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_8106)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8124 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r3.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_8124 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r3.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_swap_first_8124)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_8124)).xyz;
    r0.w = asuint((asfloat((asfloat(r9.yyyy) < asfloat(r10.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8142 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r10.xyzx) : asfloat(r9.xyzx);
    float4 fxo_shader_fxo_swap_second_8142 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r10.xyzx);
    r9.xyz = asuint((fxo_shader_fxo_swap_first_8142)).xyz;
    r10.xyz = asuint((fxo_shader_fxo_swap_second_8142)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8160 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_8160 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r7.xyzx);
    r7.xyz = asuint((fxo_shader_fxo_swap_first_8160)).xyz;
    r8.xyz = asuint((fxo_shader_fxo_swap_second_8160)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8178 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r5.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_8178 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r5.xyzx);
    r5.xyz = asuint((fxo_shader_fxo_swap_first_8178)).xyz;
    r6.xyz = asuint((fxo_shader_fxo_swap_second_8178)).xyz;
    r0.w = asuint((asfloat((asfloat(r8.yyyy) < asfloat(r9.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8196 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r9.xyzx) : asfloat(r8.xyzx);
    float4 fxo_shader_fxo_swap_second_8196 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r8.xyzx) : asfloat(r9.xyzx);
    r8.xyz = asuint((fxo_shader_fxo_swap_first_8196)).xyz;
    r9.xyz = asuint((fxo_shader_fxo_swap_second_8196)).xyz;
    r0.w = asuint((asfloat((asfloat(r6.yyyy) < asfloat(r7.yyyy)) ? 0xffffffffu : 0u))).w;
    float4 fxo_shader_fxo_swap_first_8214 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r7.xyzx) : asfloat(r6.xyzx);
    float4 fxo_shader_fxo_swap_second_8214 = (asuint(asfloat(r0.wwww)) != 0u) ? asfloat(r6.xyzx) : asfloat(r7.xyzx);
    r6.xyz = asuint((fxo_shader_fxo_swap_first_8214)).xyz;
    r7.xyz = asuint((fxo_shader_fxo_swap_second_8214)).xyz;
    x0[30].xyz = (asfloat(r12.xyzx)).xyz;
    x0[31].xyz = (asfloat(r11.xyzx)).xyz;
    x0[32].xyz = (asfloat(r10.xyzx)).xyz;
    x0[33].xyz = (asfloat(r9.xyzx)).xyz;
    x0[34].xyz = (asfloat(r8.xyzx)).xyz;
    x0[35].xyz = (asfloat(r7.xyzx)).xyz;
    x0[36].xyz = (asfloat(r6.xyzx)).xyz;
    x0[37].xyz = (asfloat(r5.xyzx)).xyz;
    x0[38].xyz = (asfloat(r3.xyzx)).xyz;
    x0[39].xyz = (asfloat(r2.xyzx)).xyz;
    r0.w = asuint((asfloat((asint((0.0f).xxxx) < asint(asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).w;
    r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
    if (asuint((asfloat(r0.zzzz)).x) == 0u) {
        g_armorMaskUAV[asuint(asfloat(r0.xyyy)).xy] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        return;
    }
    precise float4 fxo_shader_fxo_precise_140697 = asfloat(r1.zzzz) * (0.003921569f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_140697)).z;
    x9[0].x = ((0.0f).xxxx).x;
    x9[1].x = ((0.0f).xxxx).x;
    x9[2].x = ((0.0f).xxxx).x;
    x9[3].x = ((0.0f).xxxx).x;
    r0.w = asuint(((0.0f).xxxx)).w;
    while (true) {
        r1.x = asuint((asfloat((asint(asfloat(r0.wwww)) >= asint((asfloat(10u)).xxxx)) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r1.xxxx)).x) != 0u) {
            break;
        }
        r1.xyzw = asuint((float4(3.40282e+38f, 3.40282e+38f, 3.40282e+38f, asfloat(4294967295u)))).xyzw;
        r2.x = asuint(((0.0f).xxxx)).x;
        while (true) {
            r2.y = asuint((asfloat((asint(asfloat(r2.xxxx)) >= asint((asfloat(4u)).xxxx)) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r2.yyyy)).x) != 0u) {
                break;
            }
            r2.y = asuint((x9[asuint((asfloat(r2.xxxx)).x)].xxxx)).y;
            r2.y = (r2.xxxx * (10u).xxxx + r2.yyyy).y;
            r2.yzw = asuint((x0[asuint((asfloat(r2.yyyy)).x)].xxyz)).yzw;
            r3.x = asuint((asfloat((asfloat(r2.zzzz) < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).x;
            r1.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r1.xyzx))).xyz;
            r1.w = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.wwww))).w;
            r2.x = (r2.xxxx + (1u).xxxx).x;
        }
        r2.x = asuint((asfloat((asint((asfloat(4294967295u)).xxxx) < asint(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r2.xxxx)).x) != 0u) {
            x0[(40 + asuint((asfloat(r0.wwww)).x))].xyz = (asfloat(r1.xyzx)).xyz;
            r2.x = asuint((x9[asuint((asfloat(r1.wwww)).x)].xxxx)).x;
            r2.x = (r2.xxxx + (1u).xxxx).x;
            x9[asuint((asfloat(r1.wwww)).x)].x = (asfloat(r2.xxxx)).x;
        }
        else {
            break;
        }
        r0.w = (r0.wwww + (1u).xxxx).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_142594 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_142594)).x;
        r1.y = asuint((asfloat((abs(float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).xxxx) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
        r1.z = asuint((asfloat(((0.0f).xxxx >= float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).yyyy) ? 0xffffffffu : 0u))).z;
        r1.w = asuint(((0.0f).xxxx)).w;
        r2.x = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx)).x;
        r2.yz = asuint((float4(0.0f, asfloat(4294967295u), 0.0f, 0.0f))).yz;
    }
    else {
        r1.x = asuint((x0[40].yyyy)).x;
        r1.y = asuint((asfloat((asint(float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
        precise float4 fxo_shader_fxo_precise_142850 = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx * (1.4f).xxxx;
        r1.z = asuint((fxo_shader_fxo_precise_142850)).z;
        precise float4 fxo_shader_fxo_precise_143045 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_143045)).w;
        r2.xy = asuint((asfloat((float4(1e-05f, 0.0f, 0.0f, 0.0f) < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).ywyy) ? 0xffffffffu : 0u))).xy;
        r2.z = asuint((float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx)).z;
        r2.w = asuint(((0.0f).xxxx)).w;
        r3.z = asuint((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx)).z;
        r3.xyw = asuint((float4(0.0f, 0.0f, 0.0f, asfloat(4294967295u)))).xyw;
        r4.x = asuint(((0.0f).xxxx)).x;
    }
    while (true) {
        if (fxo_selection0 == true) {
            r2.w = asuint((asfloat((asint(asfloat(r2.zzzz)) >= asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                break;
            }
            r2.w = asuint((x0[(40 + asuint((asfloat(r2.zzzz)).x))].xxxx)).w;
            r2.w = asuint((asfloat(uint4(asfloat(r2.wwww))))).w;
            r3.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.w = asuint((asfloat((asint(asfloat(r2.yyyy)) == asint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                r2.w = (r2.zzzz + (1u).xxxx).w;
                r2.z = asuint((asfloat(r2.wwww))).z;
                continue;
            }
            r2.w = (r3.wwww & (1u).xxxx).w;
            r4.x = asuint((x0[(40 + asuint((asfloat(r2.zzzz)).x))].zzzz)).x;
            r4.x = asuint((max(asfloat(r4.xxxx), (1e-05f).xxxx))).x;
            r4.x = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r4.xxxx) : (1.0f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_144643 = asfloat(r3.yyyy) / asfloat(r4.xxxx);
            r4.x = asuint((fxo_shader_fxo_precise_144643)).x;
            r2.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r4.xxxx) : asfloat(r3.yyyy))).w;
            precise float4 fxo_shader_fxo_precise_144870 = (-asfloat(r2.xxxx)) + asfloat(r2.wwww);
            r3.y = asuint((fxo_shader_fxo_precise_144870)).y;
            precise float4 fxo_shader_fxo_precise_145003 = mad(asfloat(r3.yyyy), asfloat(r1.xxxx), (1.0f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_145003)).y;
            precise float4 fxo_shader_fxo_precise_145151 = asfloat(r3.yyyy) * (100.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_145151)).y;
            r3.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r3.zzzz)) ? 0xffffffffu : 0u))).z;
            if (asuint((asfloat(r3.zzzz)).x) != 0u) {
                r3.z = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).z;
                r1.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? (asfloat(2u)).xxxx : (asfloat(1u)).xxxx)).w;
                break;
            }
            precise float4 fxo_shader_fxo_precise_145725 = asfloat(r2.wwww) * float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_145725)).w;
            precise float4 fxo_shader_fxo_precise_145918 = mad((-asfloat(r2.wwww)), (3.0f).xxxx, asfloat(r2.xxxx));
            r2.x = asuint((fxo_shader_fxo_precise_145918)).x;
            r2.w = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).zzzz < asfloat(r3.yyyy)) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r2.wwww))))).w;
            r2.w = asuint((asfloat(asuint(asfloat(r1.zzzz)) | asuint(asfloat(r2.wwww))))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                r1.w = asuint(((0.0f).xxxx)).w;
                break;
            }
            r2.w = (r3.wwww & (4u).xxxx).w;
            r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.yyyy))).y;
            r2.z = (r2.zzzz + (1u).xxxx).z;
            r1.w = asuint(((0.0f).xxxx)).w;
        }
        else {
            r4.y = asuint((asfloat((asint(asfloat(r4.xxxx)) < asint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
            r4.z = asuint((asfloat((asfloat(r3.zzzz) >= (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
            r4.y = (r4.zzzz & r4.yyyy).y;
            if (asuint((asfloat(r4.yyyy)).x) == 0u) {
                break;
            }
            r4.y = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].xxxx)).y;
            r4.y = asuint((asfloat(uint4(asfloat(r4.yyyy))))).y;
            r5.xyzw = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_tankMatInfos[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_tankMatInfos[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r4.y = asuint((asfloat((asint(asfloat(r3.wwww)) == asint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r4.yyyy)).x) != 0u) {
                r4.y = (r4.xxxx + (1u).xxxx).y;
                r4.x = asuint((asfloat(r4.yyyy))).x;
                continue;
            }
            r4.yzw = (r5.wwww & uint4(0u, 1u, 2u, 8u)).yzw;
            r6.x = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].zzzz)).x;
            r6.x = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r6.xxxx) : (1.0f).xxxx)).x;
            r4.z = asuint((asfloat((asint(asfloat(r4.zzzz)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r6.y = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r4.z = (r4.zzzz & r6.yyyy).z;
            r6.y = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).y;
            r4.z = (r4.zzzz & r6.yyyy).z;
            r6.z = asuint((asfloat((float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).zzzz >= asfloat(r6.xxxx)) ? 0xffffffffu : 0u))).z;
            r4.w = asuint((asfloat((asint(asfloat(r4.wwww)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r4.w = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r4.wwww))))).w;
            precise float4 fxo_shader_fxo_precise_145998 = asfloat(r5.yyyy) * (3.0f).xxxx;
            r6.w = asuint((fxo_shader_fxo_precise_145998)).w;
            r6.w = asuint((asfloat((asfloat(r6.wwww) >= float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx) ? 0xffffffffu : 0u))).w;
            r4.w = asuint((asfloat(asuint(asfloat(r4.wwww)) | asuint(asfloat(r6.wwww))))).w;
            r4.w = (r4.wwww & r6.zzzz).w;
            r4.z = (r4.wwww & r4.zzzz).z;
            r4.w = asuint((asfloat(~asuint(asfloat(r3.xxxx))))).w;
            r4.z = (r4.wwww & r4.zzzz).z;
            if (asuint((asfloat(r4.zzzz)).x) != 0u) {
                break;
            }
            r4.z = asuint((x0[(40 + asuint((asfloat(r4.xxxx)).x))].yyyy)).z;
            precise float4 fxo_shader_fxo_precise_146714 = (-asfloat(r1.xxxx)) + asfloat(r4.zzzz);
            r4.z = asuint((fxo_shader_fxo_precise_146714)).z;
            precise float4 fxo_shader_fxo_precise_146847 = asfloat(r4.zzzz) + (0.1f).xxxx;
            r4.z = asuint((fxo_shader_fxo_precise_146847)).z;
            precise float4 fxo_shader_fxo_precise_146973 = (-asfloat(r3.yyyy)) + asfloat(r4.zzzz);
            r4.w = asuint((fxo_shader_fxo_precise_146973)).w;
            r6.z = asuint((asfloat(((0.0f).xxxx < asfloat(r4.wwww)) ? 0xffffffffu : 0u))).z;
            r6.z = (r3.xxxx & r6.zzzz).z;
            precise float4 fxo_shader_fxo_precise_147234 = mad((-asfloat(r4.wwww)), float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).wwww, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_147234)).w;
            r4.w = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r4.wwww) : (1.0f).xxxx)).w;
            r6.z = asuint((asfloat((asfloat(r6.xxxx) < (1.0f).xxxx) ? 0xffffffffu : 0u))).z;
            r6.z = (r2.xxxx & r6.zzzz).z;
            r6.w = (r5.wwww & (16u).xxxx).w;
            r6.w = asuint((asfloat((asint(asfloat(r6.wwww)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r6.y = (r6.yyyy & r6.wwww).y;
            precise float4 fxo_shader_fxo_precise_147867 = asfloat(r5.yyyy) + asfloat(r5.yyyy);
            r6.w = asuint((fxo_shader_fxo_precise_147867)).w;
            r7.x = asuint((asfloat((asfloat(r6.wwww) < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx) ? 0xffffffffu : 0u))).x;
            r6.y = (r6.yyyy & r7.xxxx).y;
            precise float4 fxo_shader_fxo_precise_148206 = asfloat(r1.zzzz) / asfloat(r6.wwww);
            r6.w = asuint((fxo_shader_fxo_precise_148206)).w;
            r6.y = asuint((asuint(asfloat(r6.yyyy)) != 0u ? asfloat(r6.wwww) : (1.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_148429 = asfloat(r6.yyyy) * float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).yyyy;
            r6.y = asuint((fxo_shader_fxo_precise_148429)).y;
            precise float4 fxo_shader_fxo_precise_148636 = (-asfloat(r6.xxxx)) + (1.0f).xxxx;
            r6.w = asuint((fxo_shader_fxo_precise_148636)).w;
            r6.w = asuint((sqrt(asfloat(r6.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_148816 = mad(asfloat(r6.xxxx), (-0.0187293f).xxxx, (0.074261f).xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_148816)).x;
            precise float4 fxo_shader_fxo_precise_148960 = mad(asfloat(r7.xxxx), asfloat(r6.xxxx), (-0.2121144f).xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_148960)).x;
            precise float4 fxo_shader_fxo_precise_149108 = mad(asfloat(r7.xxxx), asfloat(r6.xxxx), (1.5707288f).xxxx);
            r7.x = asuint((fxo_shader_fxo_precise_149108)).x;
            precise float4 fxo_shader_fxo_precise_149256 = mad(asfloat(r7.xxxx), asfloat(r6.wwww), (-asfloat(r6.yyyy)));
            r6.y = asuint((fxo_shader_fxo_precise_149256)).y;
            r6.y = asuint((min(asfloat(r6.yyyy), (1.5707963f).xxxx))).y;
            r6.w = asuint((asfloat((asfloat(r6.yyyy) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).w;
            r6.y = asuint((cos(asfloat(r6.yyyy)))).y;
            r6.y = asuint((asuint(asfloat(r6.wwww)) != 0u ? (1.0f).xxxx : asfloat(r6.yyyy))).y;
            r6.x = asuint((asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r6.yyyy) : asfloat(r6.xxxx))).x;
            r6.x = asuint((max(asfloat(r6.xxxx), (1e-05f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_149869 = asfloat(r5.yyyy) / asfloat(r6.xxxx);
            r6.x = asuint((fxo_shader_fxo_precise_149869)).x;
            r4.y = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r6.xxxx) : asfloat(r5.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_150096 = mad(asfloat(r3.zzzz), asfloat(r4.wwww), (-asfloat(r4.yyyy)));
            r6.x = asuint((fxo_shader_fxo_precise_150096)).x;
            r5.z = asuint((asfloat(((1e-05f).xxxx < asfloat(r5.zzzz)) ? 0xffffffffu : 0u))).z;
            if (asuint((asfloat(r5.zzzz)).x) != 0u) {
                precise float4 fxo_shader_fxo_precise_150391 = mad((-asfloat(r3.zzzz)), asfloat(r4.wwww), asfloat(r4.yyyy));
                r4.y = asuint((fxo_shader_fxo_precise_150391)).y;
                precise float4 fxo_shader_fxo_precise_150554 = mad(asfloat(r4.yyyy), asfloat(r1.wwww), (1.0f).xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_150554)).y;
                precise float4 fxo_shader_fxo_precise_150710 = asfloat(r4.yyyy) * (100.0f).xxxx;
                r4.y = asuint((fxo_shader_fxo_precise_150710)).y;
                r4.w = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy < asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).w;
                r5.z = asuint((asfloat((asfloat(r4.yyyy) < float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).zzzz) ? 0xffffffffu : 0u))).z;
                r4.w = (r4.wwww & r5.zzzz).w;
                r4.y = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r4.yyyy)) ? 0xffffffffu : 0u))).y;
                r4.y = (r4.yyyy & (2u).xxxx).y;
                r2.w = asuint((asuint(asfloat(r4.wwww)) != 0u ? (asfloat(1u)).xxxx : asfloat(r4.yyyy))).w;
                break;
            }
            r4.y = (r5.wwww & (4u).xxxx).y;
            r3.w = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r5.xxxx) : asfloat(r3.wwww))).w;
            precise float4 fxo_shader_fxo_precise_151749 = mad(asfloat(r5.yyyy), (0.001f).xxxx, asfloat(r4.zzzz));
            r4.y = asuint((fxo_shader_fxo_precise_151749)).y;
            r3.y = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r4.yyyy) : asfloat(r3.yyyy))).y;
            r3.x = asuint((asfloat(r2.yyyy))).x;
            r3.z = asuint((asfloat(r6.xxxx))).z;
            r4.x = (r4.xxxx + (1u).xxxx).x;
            r2.w = asuint(((0.0f).xxxx)).w;
        }
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_146776 = saturate(asfloat(r0.zzzz) * fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r1.wwww)).x))].wwww);
        r0.z = asuint((fxo_shader_fxo_precise_146776)).z;
        r1.xyz = asuint((saturate(fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r1.wwww)).x))].xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_147033 = mad(asfloat(r1.xyzx), float4(255.0f, 255.0f, 255.0f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_147033)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_152171 = saturate(asfloat(r0.zzzz) * fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r2.wwww)).x))].wwww);
        r0.z = asuint((fxo_shader_fxo_precise_152171)).z;
        r1.xyz = asuint((saturate(fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r2.wwww)).x))].xyzx))).xyz;
        precise float4 fxo_shader_fxo_precise_152428 = mad(asfloat(r1.xyzx), float4(255.0f, 255.0f, 255.0f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_152428)).xyz;
    }
    r1.xyz = asuint((floor(asfloat(r1.xyzx)))).xyz;
    r1.xyz = asuint((asfloat(uint4(asfloat(r1.xyzx))))).xyz;
    r0.w = (r1.yyyy * (256u).xxxx + r1.xxxx).w;
    r0.w = (r1.zzzz * (65536u).xxxx + r0.wwww).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_147428 = mad(asfloat(r0.zzzz), (255.0f).xxxx, (0.5f).xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_147428)).z;
    }
    else {
        precise float4 fxo_shader_fxo_precise_152823 = mad(asfloat(r0.zzzz), (255.0f).xxxx, (0.5f).xxxx);
        r0.z = asuint((fxo_shader_fxo_precise_152823)).z;
    }
    r0.z = asuint((floor(asfloat(r0.zzzz)))).z;
    r0.z = asuint((asfloat(uint4(asfloat(r0.zzzz))))).z;
    r0.z = (r0.zzzz * (16777216u).xxxx + r0.wwww).z;
    g_armorMaskUAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r0.zzzz);
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    r0.xy = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx)))).xy;
    r0.zw = asuint((asfloat((asfloat(r0.xxxy) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xxxy) ? 0xffffffffu : 0u))).zw;
    r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
    if (asuint((asfloat(r0.zzzz)).x) != 0u) {
        return;
    }
    r0.z = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(uint4(dispatchThreadID, 0u)).xyyy).xy]))).yzxw)).z;
    precise float4 fxo_shader_fxo_precise_529 = asfloat(r0.xyxx) * float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz;
    r1.xy = asuint((fxo_shader_fxo_precise_529)).xy;
    r1.xy = asuint((saturate(asfloat(r1.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_775 = asfloat(r1.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_775)).xy;
    r2.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
    r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.w = asuint((g_armorDepthSRV.Load(asint(asfloat(r2.xyzw)).xyz).yzwx)).w;
    precise float4 fxo_shader_fxo_precise_1148 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r1.z = asuint((fxo_shader_fxo_precise_1148)).z;
    precise float4 fxo_shader_fxo_precise_1403 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_1403)).w;
    precise float4 fxo_shader_fxo_precise_1610 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_1610)).w;
    r1.z = asuint((g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).yzxw)).z;
    precise float4 fxo_shader_fxo_precise_1928 = asfloat(r0.wwww) + (-abs(asfloat(r1.zzzz)));
    r0.w = asuint((fxo_shader_fxo_precise_1928)).w;
    r0.w = asuint((asfloat((abs(asfloat(r0.wwww)) >= (0.001f).xxxx) ? 0xffffffffu : 0u))).w;
    precise float4 fxo_shader_fxo_precise_2144 = (-abs(asfloat(r1.zzzz))) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_2144)).z;
    r1.z = asuint((asfloat((abs(asfloat(r1.zzzz)) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.zzzz))))).w;
    r1.x = asuint((g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy, (0.0f).xxxx.x).wxyz)).x;
    precise float4 fxo_shader_fxo_precise_2570 = asfloat(r1.xxxx) * (255.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_2570)).x;
    r1.x = asuint((ceil(asfloat(r1.xxxx)))).x;
    r1.y = asuint((asfloat((asfloat(r1.xxxx) >= (128.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_2815 = asfloat(r1.xxxx) + (-128.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_2815)).z;
    r1.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.xxxx))).x;
    r1.y = asuint((asfloat((asfloat(r1.xxxx) >= (64.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_3107 = asfloat(r1.xxxx) + (-64.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_3107)).z;
    r1.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.xxxx))).x;
    r1.y = asuint((asfloat((asfloat(r1.xxxx) >= (32.0f).xxxx) ? 0xffffffffu : 0u))).y;
    precise float4 fxo_shader_fxo_precise_3399 = asfloat(r1.xxxx) + (-32.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_3399)).z;
    r1.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.xxxx))).x;
    r1.y = asuint((asfloat(int4(asfloat(r1.xxxx))))).y;
    r1.z = asuint((asfloat(asuint(asfloat(r1.yyyy)) ^ asuint((asfloat(8u)).xxxx)))).z;
    r1.y = asuint((asfloat(asuint(max(asint(asfloat(r1.yyyy)), asint((-asfloat(r1.yyyy)))))))).y;
    r1.y = (r1.yyyy >> ((3u).xxxx & 31u)).y;
    r1.w = asuint((asfloat(0u - asuint(asfloat(r1.yyyy))))).w;
    r1.z = (r1.zzzz & (2147483648u).xxxx).z;
    r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.yyyy))).y;
    r1.y = asuint((float4(asint(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_4132 = mad((-asfloat(r1.yyyy)), (8.0f).xxxx, asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_4132)).x;
    r1.x = asuint((asfloat(int4(asfloat(r1.xxxx))))).x;
    r1.x = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint((asfloat(5u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.xxxx))))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        return;
    }
    precise float4 fxo_shader_fxo_precise_4683 = mad(float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).zwzz, asfloat(r0.xyxx), (-float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w).xyxx));
    r0.xy = asuint((fxo_shader_fxo_precise_4683)).xy;
    precise float4 fxo_shader_fxo_precise_4982 = asfloat(r0.xxxx) * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).wwww;
    r0.x = asuint((fxo_shader_fxo_precise_4982)).x;
    r0.x = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
    r0.x = asuint((asfloat((float4(g_maskRadius, 0.0f, 0.0f, 0.0f).xxxx < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        return;
    }
    r0.x = (r0.zzzz & (255u).xxxx).x;
    r0.x = asuint((float4(r0.xxxx))).x;
    r0.yw = asuint((asfloat((asuint(asfloat(r0.zzzz)) >> (asuint(float4(0.0f, asfloat(8u), 0.0f, asfloat(16u))) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), 0.0f, asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), 0.0f, asfloat(8u))), 32u) != 0u)))))).yw;
    r0.yw = asuint((float4(r0.yyyw))).yw;
    precise float4 fxo_shader_fxo_precise_5974 = asfloat(r0.xywx) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f);
    r1.xyz = asuint((fxo_shader_fxo_precise_5974)).xyz;
    r0.z = (r0.zzzz >> ((24u).xxxx & 31u)).z;
    r0.z = asuint((float4(r0.zzzz))).z;
    precise float4 fxo_shader_fxo_precise_6196 = asfloat(r0.zzzz) * (0.003921569f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_6196)).z;
    r1.xyz = asuint((asfloat((float4(1e-04f, 1e-04f, 1e-04f, 0.0f) < asfloat(r1.xyzx)) ? 0xffffffffu : 0u))).xyz;
    r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
    r1.x = asuint((asfloat(asuint(asfloat(r1.zzzz)) | asuint(asfloat(r1.xxxx))))).x;
    precise float4 fxo_shader_fxo_precise_6587 = asfloat(r0.zzzz) * float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).yyyy;
    r0.z = asuint((fxo_shader_fxo_precise_6587)).z;
    r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w).yyyy)).z;
    r1.x = asuint((asfloat((asfloat(r0.zzzz) < (1e-04f).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_7017 = asfloat(r0.xyxw) + float4(0.5f, 0.5f, 0.0f, 0.5f);
    r0.xyw = asuint((fxo_shader_fxo_precise_7017)).xyw;
    r0.xyw = asuint((floor(asfloat(r0.xyxw)))).xyw;
    r0.xyw = asuint((asfloat(uint4(asfloat(r0.xyxw))))).xyw;
    r0.x = (r0.yyyy * (256u).xxxx + r0.xxxx).x;
    r0.x = (r0.wwww * (65536u).xxxx + r0.xxxx).x;
    r0.z = asuint((saturate(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_7415 = mad(asfloat(r0.zzzz), (255.0f).xxxx, (0.5f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_7415)).y;
    r0.y = asuint((floor(asfloat(r0.yyyy)))).y;
    r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
    r0.x = (r0.yyyy * (16777216u).xxxx + r0.xxxx).x;
    r0.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(r0.xxxx))).x;
    g_armorMaskUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
    return;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyz = input.position0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    precise float4 fxo_shader_fxo_precise_188 = mad(v0.xxxx, float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_188)).xyzw;
    precise float4 fxo_shader_fxo_precise_402 = mad(v0.zzzz, float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_402)).xyzw;
    precise float4 fxo_shader_fxo_precise_616 = asfloat(r0.xyzw) + float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_616)).xyzw;
    precise float4 fxo_shader_fxo_precise_817 = asfloat(r0.yyyy) * float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_817)).xyzw;
    precise float4 fxo_shader_fxo_precise_1030 = mad(asfloat(r0.xxxx), float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1030)).xyzw;
    precise float4 fxo_shader_fxo_precise_1267 = mad(asfloat(r0.zzzz), float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1267)).xyzw;
    precise float4 fxo_shader_fxo_precise_1504 = mad(asfloat(r0.wwww), float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]).xyzw, asfloat(r1.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_1504).xyzw;
    output.sv_position0 = o0.xyzw;
    return output;
}

void fxo_entry6()
{

    return;
}

[numthreads(8, 8, 1)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) * (2u).xxxx + (1u).xxxx).x;
    r0.y = (asuint(asfloat(uint4(dispatchThreadID, 0u)).yyyy) & (1u).xxxx).y;
    r0.x = (asuint((-asfloat(r0.yyyy))) + r0.xxxx).x;
    r1.x = asuint((float4(r0.xxxx))).x;
    r1.y = asuint((float4(asuint(asfloat(uint4(dispatchThreadID, 0u)).yyyy)))).y;
    r1.xy = asuint((asfloat((asfloat(r1.xyxx) >= float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xyxx) ? 0xffffffffu : 0u))).xy;
    r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        return;
    }
    r0.yzw = asuint((asfloat(uint4(dispatchThreadID, 0u)).yyyy)).yzw;
    r1.xyzw = (r0.xwww + uint4(0u, 1u, 1u, 1u)).xyzw;
    precise float4 fxo_shader_fxo_precise_789 = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w).xyyy + float4(-1.0f, -1.0f, -1.0f, -1.0f);
    r2.xyzw = asuint((fxo_shader_fxo_precise_789)).xyzw;
    r2.xyzw = asuint((asfloat(int4(asfloat(r2.xyzw))))).xyzw;
    r1.xyzw = asuint((asfloat(asuint(min(asint(asfloat(r1.xyzw)), asint(asfloat(r2.xyzw))))))).xyzw;
    r1.x = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(r1.xyzw)).xy]))).xyzw)).x;
    r1.y = (r1.xxxx & (255u).xxxx).y;
    r1.y = asuint((float4(r1.yyyy))).y;
    precise float4 fxo_shader_fxo_precise_1336 = asfloat(r1.yyyy) * (0.003921569f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_1336)).x;
    r1.yz = asuint((asfloat((asuint(asfloat(r1.xxxx)) >> (asuint(float4(0.0f, asfloat(8u), asfloat(16u), 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u)))))).yz;
    r1.yz = asuint((float4(r1.yyzy))).yz;
    r1.x = (r1.xxxx >> ((24u).xxxx & 31u)).x;
    r1.x = asuint((float4(r1.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_1843 = asfloat(r1.yyzx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f);
    r3.yzw = asuint((fxo_shader_fxo_precise_1843)).yzw;
    r1.xy = (r0.xwxx + uint4(0u, 4294967295u, 0u, 0u)).xy;
    r1.z = asuint((asfloat(asuint(max(asint(asfloat(r1.yyyy)), asint((0.0f).xxxx)))))).z;
    r1.xyzw = asuint((asfloat(asuint(min(asint(asfloat(r2.xwww)), asint(asfloat(r1.xzzz))))))).xyzw;
    r1.x = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(r1.xyzw)).xy]))).xyzw)).x;
    r1.y = (r1.xxxx & (255u).xxxx).y;
    r1.y = asuint((float4(r1.yyyy))).y;
    precise float4 fxo_shader_fxo_precise_2406 = asfloat(r1.yyyy) * (0.003921569f).xxxx;
    r4.x = asuint((fxo_shader_fxo_precise_2406)).x;
    r1.yz = asuint((asfloat((asuint(asfloat(r1.xxxx)) >> (asuint(float4(0.0f, asfloat(8u), asfloat(16u), 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u)))))).yz;
    r1.yz = asuint((float4(r1.yyzy))).yz;
    r1.x = (r1.xxxx >> ((24u).xxxx & 31u)).x;
    r1.x = asuint((float4(r1.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_2923 = asfloat(r1.yyzx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f);
    r4.yzw = asuint((fxo_shader_fxo_precise_2923)).yzw;
    precise float4 fxo_shader_fxo_precise_3059 = asfloat(r3.xyzw) + asfloat(r4.xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_3059)).xyzw;
    r3.xyzw = (r0.xwww + uint4(1u, 0u, 0u, 0u)).xyzw;
    r3.xyzw = asuint((asfloat(asuint(min(asint(asfloat(r2.xyzw)), asint(asfloat(r3.xyzw))))))).xyzw;
    r3.x = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(r3.xyzw)).xy]))).xyzw)).x;
    r3.y = (r3.xxxx & (255u).xxxx).y;
    r3.y = asuint((float4(r3.yyyy))).y;
    precise float4 fxo_shader_fxo_precise_3515 = asfloat(r3.yyyy) * (0.003921569f).xxxx;
    r4.x = asuint((fxo_shader_fxo_precise_3515)).x;
    r3.yz = asuint((asfloat((asuint(asfloat(r3.xxxx)) >> (asuint(float4(0.0f, asfloat(8u), asfloat(16u), 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u)))))).yz;
    r3.yz = asuint((float4(r3.yyzy))).yz;
    r3.x = (r3.xxxx >> ((24u).xxxx & 31u)).x;
    r3.x = asuint((float4(r3.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_4032 = asfloat(r3.yyzx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f);
    r4.yzw = asuint((fxo_shader_fxo_precise_4032)).yzw;
    precise float4 fxo_shader_fxo_precise_4168 = asfloat(r1.xyzw) + asfloat(r4.xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_4168)).xyzw;
    r3.yz = (r0.xxwx + uint4(0u, 4294967295u, 0u, 0u)).yz;
    r3.x = asuint((asfloat(asuint(max(asint(asfloat(r3.yyyy)), asint((0.0f).xxxx)))))).x;
    r2.xyzw = asuint((asfloat(asuint(min(asint(asfloat(r2.xyzw)), asint(asfloat(r3.xzzz))))))).xyzw;
    r2.x = asuint((((float4)asfloat(asuint(g_armorMaskUAV[asint(asfloat(r2.xyzw)).xy]))).xyzw)).x;
    r2.y = (r2.xxxx & (255u).xxxx).y;
    r2.y = asuint((float4(r2.yyyy))).y;
    precise float4 fxo_shader_fxo_precise_4719 = asfloat(r2.yyyy) * (0.003921569f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_4719)).x;
    r2.yz = asuint((asfloat((asuint(asfloat(r2.xxxx)) >> (asuint(float4(0.0f, asfloat(8u), asfloat(16u), 0.0f)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(0.0f, asfloat(8u), asfloat(8u), 0.0f)), 32u) != 0u)))))).yz;
    r2.yz = asuint((float4(r2.yyzy))).yz;
    r2.x = (r2.xxxx >> ((24u).xxxx & 31u)).x;
    r2.x = asuint((float4(r2.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_5236 = asfloat(r2.yyzx) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f);
    r3.yzw = asuint((fxo_shader_fxo_precise_5236)).yzw;
    precise float4 fxo_shader_fxo_precise_5372 = asfloat(r1.xyzw) + asfloat(r3.xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_5372)).xyzw;
    precise float4 fxo_shader_fxo_precise_5496 = mad(asfloat(r1.xyzw), float4(63.75f, 63.75f, 63.75f, 63.75f), float4(0.5f, 0.5f, 0.5f, 0.5f));
    r1.xyzw = asuint((fxo_shader_fxo_precise_5496)).xyzw;
    r1.xyzw = asuint((floor(asfloat(r1.xyzw)))).xyzw;
    r1.xyzw = asuint((asfloat(uint4(asfloat(r1.xyzw))))).xyzw;
    r1.x = (r1.yyyy * (256u).xxxx + r1.xxxx).x;
    r1.x = (r1.zzzz * (65536u).xxxx + r1.xxxx).x;
    r1.x = (r1.wwww * (16777216u).xxxx + r1.xxxx).x;
    g_armorMaskUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xxxx);
    return;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT input)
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
    float4 fxo_shader_fxo_cb_0[62];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_shader_fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_shader_fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_shader_fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_shader_fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_shader_fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_shader_fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_shader_fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_shader_fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_shader_fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_shader_fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_shader_fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_shader_fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_shader_fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    v0.x = asfloat(input.sv_vertexid0);

    const uint4 fxo_shader_fxo_dividend_31 = asuint(v0.xxxx);
    const uint4 fxo_shader_fxo_divisor_31 = asuint((asfloat(3u)).xxxx);
    const uint4 fxo_shader_fxo_safe_divisor_31 = max(fxo_shader_fxo_divisor_31, 1u);
    r0.x = (fxo_shader_fxo_divisor_31 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_31 / fxo_shader_fxo_safe_divisor_31).x;
    r1.x = (fxo_shader_fxo_divisor_31 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_31 % fxo_shader_fxo_safe_divisor_31).x;
    r0.yz = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint(float4(0.0f, asfloat(1u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).yz;
    r0.yz = (r0.yyzy & uint4(0u, 1065353216u, 1065353216u, 0u)).yz;
    r0.w = asuint((float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f).xxxx)).w;
    r0.x = (r0.xxxx + asuint(fxo_shader_fxo_cb_0[(1 + asuint((asfloat(r0.wwww)).x))].xxxx)).x;
    r0.w = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (1.0f).xxxx)).w;
    r1.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r2.x = asuint((asfloat(r1.wwww))).x;
    r3.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u])))).xyzw;
    r2.yz = asuint((asfloat(r3.zzwz))).yz;
    precise float4 fxo_shader_fxo_precise_1644 = asfloat(r0.yyyy) * asfloat(r2.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_1644)).xyz;
    precise float4 fxo_shader_fxo_precise_1766 = mad(asfloat(r0.wwww), asfloat(r1.xyzx), asfloat(r2.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1766)).xyz;
    r2.xyzw = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r0.x = asuint((asfloat(uint4(g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_allTriangles[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).x;
    r3.z = asuint((asfloat(r2.xxxx))).z;
    precise float4 fxo_shader_fxo_precise_2719 = mad(asfloat(r0.zzzz), asfloat(r3.xxyz), asfloat(r1.xxyz));
    r0.yzw = asuint((fxo_shader_fxo_precise_2719)).yzw;
    precise float4 fxo_shader_fxo_precise_2863 = asfloat(r0.zzzz) * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_2863)).xyzw;
    precise float4 fxo_shader_fxo_precise_3066 = mad(asfloat(r0.yyyy), float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_3066)).xyzw;
    precise float4 fxo_shader_fxo_precise_3291 = mad(asfloat(r0.wwww), float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_3291)).xyzw;
    precise float4 fxo_shader_fxo_precise_3516 = asfloat(r1.xyzw) + float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_3516)).xyzw;
    precise float4 fxo_shader_fxo_precise_3719 = asfloat(r1.yyyy) * float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]).xyzw;
    r3.xyzw = asuint((fxo_shader_fxo_precise_3719)).xyzw;
    precise float4 fxo_shader_fxo_precise_3934 = mad(asfloat(r1.xxxx), float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]).xyzw, asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_3934)).xyzw;
    precise float4 fxo_shader_fxo_precise_4171 = mad(asfloat(r1.zzzz), float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]).xyzw, asfloat(r3.xyzw));
    r3.xyzw = asuint((fxo_shader_fxo_precise_4171)).xyzw;
    precise float4 fxo_shader_fxo_precise_4408 = mad(asfloat(r1.wwww), float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]).xyzw, asfloat(r3.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_4408).xyzw;
    o1.xyzw = (asfloat(r1.xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_4676 = asfloat(r2.zzzz) * float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]).xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_4676)).yzw;
    precise float4 fxo_shader_fxo_precise_4877 = mad(asfloat(r2.yyyy), float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]).xxyz, asfloat(r0.yyzw));
    r0.yzw = asuint((fxo_shader_fxo_precise_4877)).yzw;
    precise float4 fxo_shader_fxo_precise_5100 = mad(asfloat(r2.wwww), float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]).xyzx, asfloat(r0.yzwy));
    o2.xyz = (fxo_shader_fxo_precise_5100).xyz;
    r0.y = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.xxxx)).x].words[(asuint((asfloat(8u)).xxxx).x >> 2u) + 0u])))).y;
    r0.x = asuint((float4(asint(r0.xxxx)))).x;
    r0.y = asuint((asfloat(((1e-04f).xxxx < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
    o2.w = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.xxxx) : (-1.0f).xxxx).w;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry9(VS_OUTPUT_2 input, uniform bool fxo_selection0)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    float4 fxo_shader_fxo_cb_0[62];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(asfloat(g_triangleOffsets[0]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[2] = float4(asfloat(g_triangleOffsets[1]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[3] = float4(asfloat(g_triangleOffsets[2]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[4] = float4(asfloat(g_triangleOffsets[3]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[5] = float4(asfloat(g_triangleOffsets[4]), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[6] = float4(g_toneMappingParams.x, g_toneMappingParams.y, g_toneMappingParams.z, g_toneMappingParams.w);
    fxo_shader_fxo_cb_0[7] = float4(g_viewProjMatrix[0][0], g_viewProjMatrix[0][1], g_viewProjMatrix[0][2], g_viewProjMatrix[0][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_viewProjMatrix[1][0], g_viewProjMatrix[1][1], g_viewProjMatrix[1][2], g_viewProjMatrix[1][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_viewProjMatrix[2][0], g_viewProjMatrix[2][1], g_viewProjMatrix[2][2], g_viewProjMatrix[2][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_viewProjMatrix[3][0], g_viewProjMatrix[3][1], g_viewProjMatrix[3][2], g_viewProjMatrix[3][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_worldMatrix[0][0], g_worldMatrix[0][1], g_worldMatrix[0][2], g_worldMatrix[0][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_worldMatrix[1][0], g_worldMatrix[1][1], g_worldMatrix[1][2], g_worldMatrix[1][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_worldMatrix[2][0], g_worldMatrix[2][1], g_worldMatrix[2][2], g_worldMatrix[2][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_worldMatrix[3][0], g_worldMatrix[3][1], g_worldMatrix[3][2], g_worldMatrix[3][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_maskSettings.x, g_maskSettings.y, g_maskSettings.z, g_maskSettings.w);
    fxo_shader_fxo_cb_0[16] = float4(g_maskRadius, 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[17] = float4(g_colors[0].x, g_colors[0].y, g_colors[0].z, g_colors[0].w);
    fxo_shader_fxo_cb_0[18] = float4(g_colors[1].x, g_colors[1].y, g_colors[1].z, g_colors[1].w);
    fxo_shader_fxo_cb_0[19] = float4(g_colors[2].x, g_colors[2].y, g_colors[2].z, g_colors[2].w);
    fxo_shader_fxo_cb_0[20] = float4(g_HEShellInfo.x, g_HEShellInfo.y, g_HEShellInfo.z, g_HEShellInfo.w);
    fxo_shader_fxo_cb_0[21] = float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w);
    fxo_shader_fxo_cb_0[22] = float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w);
    fxo_shader_fxo_cb_0[23] = float4(g_clientMarkerUVs.x, g_clientMarkerUVs.y, g_clientMarkerUVs.z, g_clientMarkerUVs.w);
    fxo_shader_fxo_cb_0[24] = float4(g_shotDirection.x, g_shotDirection.y, g_shotDirection.z, g_shotDirection.w);
    fxo_shader_fxo_cb_0[25] = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist);
    fxo_shader_fxo_cb_0[26] = float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[27] = float4(g_partModelInv[0][0][0], g_partModelInv[0][0][1], g_partModelInv[0][0][2], g_partModelInv[0][0][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_partModelInv[0][1][0], g_partModelInv[0][1][1], g_partModelInv[0][1][2], g_partModelInv[0][1][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_partModelInv[0][2][0], g_partModelInv[0][2][1], g_partModelInv[0][2][2], g_partModelInv[0][2][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_partModelInv[0][3][0], g_partModelInv[0][3][1], g_partModelInv[0][3][2], g_partModelInv[0][3][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_partModelInv[1][0][0], g_partModelInv[1][0][1], g_partModelInv[1][0][2], g_partModelInv[1][0][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_partModelInv[1][1][0], g_partModelInv[1][1][1], g_partModelInv[1][1][2], g_partModelInv[1][1][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_partModelInv[1][2][0], g_partModelInv[1][2][1], g_partModelInv[1][2][2], g_partModelInv[1][2][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_partModelInv[1][3][0], g_partModelInv[1][3][1], g_partModelInv[1][3][2], g_partModelInv[1][3][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_partModelInv[2][0][0], g_partModelInv[2][0][1], g_partModelInv[2][0][2], g_partModelInv[2][0][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_partModelInv[2][1][0], g_partModelInv[2][1][1], g_partModelInv[2][1][2], g_partModelInv[2][1][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_partModelInv[2][2][0], g_partModelInv[2][2][1], g_partModelInv[2][2][2], g_partModelInv[2][2][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_partModelInv[2][3][0], g_partModelInv[2][3][1], g_partModelInv[2][3][2], g_partModelInv[2][3][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_partModelInv[3][0][0], g_partModelInv[3][0][1], g_partModelInv[3][0][2], g_partModelInv[3][0][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_partModelInv[3][1][0], g_partModelInv[3][1][1], g_partModelInv[3][1][2], g_partModelInv[3][1][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_partModelInv[3][2][0], g_partModelInv[3][2][1], g_partModelInv[3][2][2], g_partModelInv[3][2][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_partModelInv[3][3][0], g_partModelInv[3][3][1], g_partModelInv[3][3][2], g_partModelInv[3][3][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_partModel[0][0][0], g_partModel[0][0][1], g_partModel[0][0][2], g_partModel[0][0][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_partModel[0][1][0], g_partModel[0][1][1], g_partModel[0][1][2], g_partModel[0][1][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_partModel[0][2][0], g_partModel[0][2][1], g_partModel[0][2][2], g_partModel[0][2][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_partModel[0][3][0], g_partModel[0][3][1], g_partModel[0][3][2], g_partModel[0][3][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_partModel[1][0][0], g_partModel[1][0][1], g_partModel[1][0][2], g_partModel[1][0][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_partModel[1][1][0], g_partModel[1][1][1], g_partModel[1][1][2], g_partModel[1][1][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_partModel[1][2][0], g_partModel[1][2][1], g_partModel[1][2][2], g_partModel[1][2][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_partModel[1][3][0], g_partModel[1][3][1], g_partModel[1][3][2], g_partModel[1][3][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_partModel[2][0][0], g_partModel[2][0][1], g_partModel[2][0][2], g_partModel[2][0][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_partModel[2][1][0], g_partModel[2][1][1], g_partModel[2][1][2], g_partModel[2][1][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_partModel[2][2][0], g_partModel[2][2][1], g_partModel[2][2][2], g_partModel[2][2][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_partModel[2][3][0], g_partModel[2][3][1], g_partModel[2][3][2], g_partModel[2][3][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_partModel[3][0][0], g_partModel[3][0][1], g_partModel[3][0][2], g_partModel[3][0][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_partModel[3][1][0], g_partModel[3][1][1], g_partModel[3][1][2], g_partModel[3][1][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_partModel[3][2][0], g_partModel[3][2][1], g_partModel[3][2][2], g_partModel[3][2][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_partModel[3][3][0], g_partModel[3][3][1], g_partModel[3][3][2], g_partModel[3][3][3]);
    fxo_shader_fxo_cb_0[59] = float4(asfloat(g_currentPartID), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[60] = float4(g_maskDimensions.x, g_maskDimensions.y, g_maskDimensions.z, g_maskDimensions.w);
    fxo_shader_fxo_cb_0[61] = float4(g_customTextureParams.x, g_customTextureParams.y, g_customTextureParams.z, g_customTextureParams.w);

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xyzw = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = (-v1.xyzx) + float4(g_shotOrigin.x, g_shotOrigin.y, g_shotOrigin.z, g_shotOrigin.w).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_294 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_294)).xyz;
    r0.x = asuint((dot(v2.xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    if (fxo_selection0 == true) {
        r0.x = asuint((max(abs(asfloat(r0.xxxx)), (1e-05f).xxxx))).x;
        r0.y = asuint((asfloat(int4(v2.wwww)))).y;
        r1.x = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u])))).x;
        r2.x = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.yyyy)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u])))).x;
        r0.y = (r2.xxxx & (1u).xxxx).y;
        precise float4 fxo_shader_fxo_precise_1386 = asfloat(r1.xxxx) / asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1386)).x;
        r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.xxxx) : asfloat(r1.xxxx))).x;
        precise float4 fxo_shader_fxo_precise_1597 = asfloat(r0.xxxx) + (-float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1597)).x;
        precise float4 fxo_shader_fxo_precise_1805 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_1805)).y;
        precise float4 fxo_shader_fxo_precise_2020 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_2020)).x;
        precise float4 fxo_shader_fxo_precise_2154 = asfloat(r0.xxxx) * (100.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_2154)).x;
        r0.x = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
        r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? (asfloat(2u)).xxxx : (asfloat(1u)).xxxx)).x;
        r0.xyzw = asuint((saturate(fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r0.xxxx)).x))].xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_2618 = mad(asfloat(r0.xyzw), float4(255.0f, 255.0f, 255.0f, 255.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r0.xyzw = asuint((fxo_shader_fxo_precise_2618)).xyzw;
        r0.xyzw = asuint((floor(asfloat(r0.xyzw)))).xyzw;
        r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
        r0.y = (r0.yyyy << ((8u).xxxx & 31u)).y;
        r0.x = (r0.yyyy + r0.xxxx).x;
        r0.y = (r0.zzzz << ((16u).xxxx & 31u)).y;
        r0.z = (r0.wwww << ((24u).xxxx & 31u)).z;
        r0.x = (r0.yyyy + r0.xxxx).x;
        r0.x = (r0.zzzz + r0.xxxx).x;
        precise float4 fxo_shader_fxo_precise_3148 = (-v2.wwww) + (-1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_3148)).y;
    }
    else {
        precise float4 fxo_shader_fxo_precise_482 = (-v2.wwww) + (-1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_482)).y;
    }
    r0.y = asuint((asfloat((abs(asfloat(r0.yyyy)) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).y;
    if (fxo_selection0 == false) {
        r0.z = asuint((asfloat(int4(v2.wwww)))).z;
        r1.x = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u])))).x;
        r2.x = asuint((asfloat(uint4(g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u], g_tankMatInfos[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(12u)).xxxx).x >> 2u) + 0u])))).x;
        r1.yzw = (r2.xxxx & uint4(0u, 1u, 2u, 8u)).yzw;
        r0.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? abs(asfloat(r0.xxxx)) : (1.0f).xxxx)).x;
        r0.z = asuint((asfloat((asint(asfloat(r1.zzzz)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
        r0.w = asuint((asfloat((asint(float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r0.z = (r0.wwww & r0.zzzz).z;
        r0.w = asuint((asfloat(((1e-05f).xxxx < asfloat(r1.xxxx)) ? 0xffffffffu : 0u))).w;
        r0.z = (r0.wwww & r0.zzzz).z;
        r1.z = asuint((asfloat((float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).zzzz >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).z;
        r1.w = asuint((asfloat((asint(asfloat(r1.wwww)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
        r2.y = asuint((asfloat((asint(float4(asfloat((g_shellMayRicochet) ? 0xffffffffu : 0u), asfloat((g_shellCheckCaliberForRicochet) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
        precise float4 fxo_shader_fxo_precise_2663 = asfloat(r1.xxxx) * (3.0f).xxxx;
        r2.y = asuint((fxo_shader_fxo_precise_2663)).y;
        r2.y = asuint((asfloat((asfloat(r2.yyyy) >= float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx) ? 0xffffffffu : 0u))).y;
        r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
        r1.z = (r1.wwww & r1.zzzz).z;
        r0.z = (r0.zzzz & r1.zzzz).z;
        if (asuint((asfloat(r0.zzzz)).x) == 0u) {
            r0.z = asuint((asfloat(((1e-05f).xxxx < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).yyyy) ? 0xffffffffu : 0u))).z;
            r1.z = asuint((asfloat((asfloat(r0.xxxx) < (1.0f).xxxx) ? 0xffffffffu : 0u))).z;
            r0.z = (r0.zzzz & r1.zzzz).z;
            r1.z = (r2.xxxx & (16u).xxxx).z;
            r1.z = asuint((asfloat((asint(asfloat(r1.zzzz)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
            r0.w = (r0.wwww & r1.zzzz).w;
            precise float4 fxo_shader_fxo_precise_3619 = asfloat(r1.xxxx) + asfloat(r1.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_3619)).z;
            r1.w = asuint((asfloat((asfloat(r1.zzzz) < float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx) ? 0xffffffffu : 0u))).w;
            r0.w = (r0.wwww & r1.wwww).w;
            precise float4 fxo_shader_fxo_precise_3954 = float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).xxxx * (1.4f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_3954)).w;
            precise float4 fxo_shader_fxo_precise_4152 = asfloat(r1.wwww) / asfloat(r1.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_4152)).z;
            precise float4 fxo_shader_fxo_precise_4278 = asfloat(r1.zzzz) * float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).yyyy;
            r1.z = asuint((fxo_shader_fxo_precise_4278)).z;
            r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.zzzz) : float4(g_shellCaliber, g_normalizationAngle, g_ricochetAngleCos, g_shellJetLossPPByDist).yyyy)).w;
            precise float4 fxo_shader_fxo_precise_4655 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_4655)).z;
            r1.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_4830 = mad(asfloat(r0.xxxx), (-0.0187293f).xxxx, (0.074261f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_4830)).w;
            precise float4 fxo_shader_fxo_precise_4968 = mad(asfloat(r1.wwww), asfloat(r0.xxxx), (-0.2121144f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_4968)).w;
            precise float4 fxo_shader_fxo_precise_5111 = mad(asfloat(r1.wwww), asfloat(r0.xxxx), (1.5707288f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_5111)).w;
            precise float4 fxo_shader_fxo_precise_5254 = mad(asfloat(r1.wwww), asfloat(r1.zzzz), (-asfloat(r0.wwww)));
            r0.w = asuint((fxo_shader_fxo_precise_5254)).w;
            r0.w = asuint((min(asfloat(r0.wwww), (1.5707963f).xxxx))).w;
            r1.z = asuint((asfloat((asfloat(r0.wwww) < (1e-05f).xxxx) ? 0xffffffffu : 0u))).z;
            r0.w = asuint((cos(asfloat(r0.wwww)))).w;
            r0.w = asuint((asuint(asfloat(r1.zzzz)) != 0u ? (1.0f).xxxx : asfloat(r0.wwww))).w;
            r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.wwww) : asfloat(r0.xxxx))).x;
            r0.x = asuint((max(asfloat(r0.xxxx), (1e-05f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_5859 = asfloat(r1.xxxx) / asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_5859)).x;
            r0.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.xxxx) : asfloat(r1.xxxx))).x;
            precise float4 fxo_shader_fxo_precise_6082 = asfloat(r0.xxxx) + (-float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_6082)).x;
            precise float4 fxo_shader_fxo_precise_6298 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_6298)).z;
            precise float4 fxo_shader_fxo_precise_6525 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (1.0f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_6525)).x;
            precise float4 fxo_shader_fxo_precise_6668 = asfloat(r0.xxxx) * (100.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_6668)).x;
            r0.z = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy < asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).z;
            r0.w = asuint((asfloat((asfloat(r0.xxxx) < float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).zzzz) ? 0xffffffffu : 0u))).w;
            r0.z = (r0.wwww & r0.zzzz).z;
            r0.z = (r0.zzzz & (1u).xxxx).z;
            r0.x = asuint((asfloat((float4(g_shellPiercingInfo.x, g_shellPiercingInfo.y, g_shellPiercingInfo.z, g_shellPiercingInfo.w).yyyy >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? (asfloat(2u)).xxxx : asfloat(r0.zzzz))).x;
        }
        else {
            r0.x = asuint(((0.0f).xxxx)).x;
        }
        r1.xyzw = asuint((saturate(fxo_shader_fxo_cb_0[(17 + asuint((asfloat(r0.xxxx)).x))].xyzw))).xyzw;
        precise float4 fxo_shader_fxo_precise_7658 = mad(asfloat(r1.xyzw), float4(255.0f, 255.0f, 255.0f, 255.0f), float4(0.5f, 0.5f, 0.5f, 0.5f));
        r1.xyzw = asuint((fxo_shader_fxo_precise_7658)).xyzw;
        r1.xyzw = asuint((floor(asfloat(r1.xyzw)))).xyzw;
        r1.xyzw = asuint((asfloat(uint4(asfloat(r1.xyzw))))).xyzw;
        r0.x = (r1.yyyy << ((8u).xxxx & 31u)).x;
        r0.z = (r1.zzzz << ((16u).xxxx & 31u)).z;
        r0.w = (r1.wwww << ((24u).xxxx & 31u)).w;
        r0.x = (r0.xxxx + r1.xxxx).x;
        r0.x = (r0.zzzz + r0.xxxx).x;
        r0.x = (r0.wwww + r0.xxxx).x;
    }
    o0.x = (asuint(asfloat(r0.yyyy)) != 0u ? (0.0f).xxxx : asfloat(r0.xxxx)).x;
    output.sv_target0 = asint(o0.x);
    return output;
}

technique ApplyPenetrationMask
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_toneMappingFilter, g_useCustomPattern);
    }
}

technique CalculateHitPoint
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique CastRays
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
        ComputeShader = compile cs_5_0 fxo_entry3(g_useModernHE);
    }
}

technique DiscardPixels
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
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique DrawVisual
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
            DepthFunc = ((g_reverseDepthEnable) ? LEQUAL : GEQUAL);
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
        VertexShader = compile vs_5 fxo_entry5();
        PixelShader = compile ps_5 fxo_entry6();
    }
}

technique InterpolatePixels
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
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

technique SimplePenMask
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
            DepthFunc = ((g_reverseDepthEnable) ? LEQUAL : GEQUAL);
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
        VertexShader = compile vs_5 fxo_entry8();
        PixelShader = compile ps_4_0 fxo_entry9(g_useModernHE);
    }
}

