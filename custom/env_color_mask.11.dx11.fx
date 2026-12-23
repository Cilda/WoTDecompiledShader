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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_baseRadius < int exposed = 1; string name = "Model Radius"; float4 range = {0.01, 100, 0.1, 2}; >;
float g_fadeMinMultiplier < int exposed = 1; string name = "Fade Start Multiplier"; float4 range = {-10, 0.99, 0.01, 2}; >;
float4 g_maskColor < int exposed = 1; string name = "Mask Color"; string control = "ColorPicker"; >;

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
selection int g_textureMode < int exposed = 1; string name = "Texture Usage Mode"; string control = "ComboBox"; string values = "('None',0);
('Alpha Mask', 1);
('Texture Mask', 2); "; > = 0 : [0, 1, 2];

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
Texture2D g_maskTexture < int exposed = 1; string name = "Mask Map"; >;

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

sampler g_maskTextureSampler = sampler_state
{
    Texture = g_maskTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.x = asfloat(input.binormal0);
    v3.x = asfloat(input.tangent0);
    v4.xy = input.texcoord0;
    v5.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
    precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r1.x = asuint((rsqrt(asfloat(r0.wwww)))).x;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_710 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
    r0.xyz = asuint((fxo_shader_fxo_precise_710)).xyz;
    precise float4 fxo_shader_fxo_precise_830 = mad(asfloat(r0.xyzx), asfloat(r0.wwww), float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_830)).xyz;
    precise float4 fxo_shader_fxo_precise_1027 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1027)).xyzw;
    precise float4 fxo_shader_fxo_precise_1230 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1230)).xyzw;
    precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_1455)).xyzw;
    precise float4 fxo_shader_fxo_precise_1680 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1680).xyzw;
    r0.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz).xxxx)).x;
    o1.x = (sqrt(asfloat(r0.xxxx))).x;
    r0.x = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz).xxxx)).x;
    o1.y = (sqrt(asfloat(r0.xxxx))).y;
    r0.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz).xxxx)).x;
    o1.z = (sqrt(asfloat(r0.xxxx))).z;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    precise float4 fxo_shader_fxo_precise_148 = asfloat(r0.xxxy) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxxy;
    r0.zw = asuint((fxo_shader_fxo_precise_148)).zw;
    r1.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_441 = float4(1.0f, 1.0f, 1.0f, 1.0f) / abs(asfloat(r1.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_441)).x;
    precise float4 fxo_shader_fxo_precise_572 = asfloat(r0.zzwz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx);
    r0.yz = asuint((fxo_shader_fxo_precise_572)).yz;
    precise float4 fxo_shader_fxo_precise_748 = asfloat(r0.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_748)).xyzw;
    precise float4 fxo_shader_fxo_precise_993 = mad(asfloat(r0.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_993)).xyzw;
    precise float4 fxo_shader_fxo_precise_1260 = mad(asfloat(r0.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_1260)).xyzw;
    precise float4 fxo_shader_fxo_precise_1529 = asfloat(r0.xyzw) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_1529)).xyzw;
    precise float4 fxo_shader_fxo_precise_1776 = asfloat(r0.xyzx) / asfloat(r0.wwww);
    r0.xyz = asuint((fxo_shader_fxo_precise_1776)).xyz;
    precise float4 fxo_shader_fxo_precise_1898 = asfloat(r0.xyzx) + (-float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1898)).xyz;
    r1.x = asuint((dot(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r1.y = asuint((dot(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).y;
    r1.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_2474 = v1.xyzx * v1.xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_2474)).xyz;
    precise float4 fxo_shader_fxo_precise_2578 = asfloat(r0.xyzx) * float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_2578)).xyz;
    precise float4 fxo_shader_fxo_precise_2742 = asfloat(r1.xyzx) / asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2742)).xyz;
    if (fxo_selection0 == 0) {
        r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_2941 = asfloat(r0.xxxx) + (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_2941)).x;
        precise float4 fxo_shader_fxo_precise_3104 = (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy) + (1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_3104)).y;
        precise float4 fxo_shader_fxo_precise_3261 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_3261)).y;
        precise float4 fxo_shader_fxo_precise_3389 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_3389)).x;
        precise float4 fxo_shader_fxo_precise_3517 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_3517)).y;
        precise float4 fxo_shader_fxo_precise_3647 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_3647)).x;
        precise float4 fxo_shader_fxo_precise_3765 = mad((-asfloat(r0.yyyy)), asfloat(r0.xxxx), (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_3765)).x;
        precise float4 fxo_shader_fxo_precise_3903 = asfloat(r0.xxxx) * float4(g_maskColor.x, g_maskColor.y, g_maskColor.z, g_maskColor.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_3903)).x;
    }
    else if (fxo_selection0 == 1) {
        precise float4 fxo_shader_fxo_precise_2864 = mad((-asfloat(r0.yyyy)), asfloat(r0.yyyy), (1.0f).xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_2864)).w;
        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_3048 = asfloat(r0.xzxx) / asfloat(r0.wwww);
        r1.xy = asuint((fxo_shader_fxo_precise_3048)).xy;
        r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_3245 = asfloat(r0.xxxx) + (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_3245)).x;
        precise float4 fxo_shader_fxo_precise_3408 = mad(asfloat(r1.xxyx), float4(0.0f, 0.5f, -0.5f, 0.0f), float4(0.0f, 0.5f, 0.5f, 0.0f));
        r0.yz = asuint((fxo_shader_fxo_precise_3408)).yz;
        r1.xyzw = asuint((tex2D(g_maskTextureSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_3658 = (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy) + (1.0f).xxxx;
        r0.y = asuint((fxo_shader_fxo_precise_3658)).y;
        precise float4 fxo_shader_fxo_precise_3816 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_3816)).y;
        precise float4 fxo_shader_fxo_precise_3948 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_3948)).x;
        precise float4 fxo_shader_fxo_precise_4076 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_4076)).y;
        precise float4 fxo_shader_fxo_precise_4206 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4206)).x;
        precise float4 fxo_shader_fxo_precise_4324 = mad((-asfloat(r0.yyyy)), asfloat(r0.xxxx), (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4324)).x;
        precise float4 fxo_shader_fxo_precise_4462 = asfloat(r1.xxxx) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4462)).x;
        precise float4 fxo_shader_fxo_precise_4580 = asfloat(r0.xxxx) * float4(g_maskColor.x, g_maskColor.y, g_maskColor.z, g_maskColor.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_4580)).x;
    }
    else {
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_2941 = asfloat(r0.wwww) + (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_2941)).w;
        precise float4 fxo_shader_fxo_precise_3104 = (-float4(g_baseRadius, g_fadeMinMultiplier, 0.0f, 0.0f).yyyy) + (1.0f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_3104)).x;
        precise float4 fxo_shader_fxo_precise_3261 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_3261)).x;
        precise float4 fxo_shader_fxo_precise_3389 = saturate(asfloat(r0.wwww) * asfloat(r1.xxxx));
        r0.w = asuint((fxo_shader_fxo_precise_3389)).w;
        precise float4 fxo_shader_fxo_precise_3517 = mad(asfloat(r0.wwww), (-2.0f).xxxx, (3.0f).xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_3517)).x;
        precise float4 fxo_shader_fxo_precise_3647 = asfloat(r0.wwww) * asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_3647)).w;
        precise float4 fxo_shader_fxo_precise_3765 = mad((-asfloat(r1.xxxx)), asfloat(r0.wwww), (1.0f).xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_3765)).w;
        precise float4 fxo_shader_fxo_precise_3903 = mad((-asfloat(r0.yyyy)), asfloat(r0.yyyy), (1.0f).xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_3903)).y;
        r0.y = asuint((sqrt(asfloat(r0.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_4088 = asfloat(r0.xzxx) / asfloat(r0.yyyy);
        r0.xy = asuint((fxo_shader_fxo_precise_4088)).xy;
        precise float4 fxo_shader_fxo_precise_4208 = mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
        r0.xy = asuint((fxo_shader_fxo_precise_4208)).xy;
        r1.xyzw = asuint((tex2D(g_maskTextureSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_4462 = asfloat(r0.wwww) * asfloat(r1.wwww);
        r0.x = asuint((fxo_shader_fxo_precise_4462)).x;
        o2.xyz = (asfloat(r1.xyzx)).xyz;
        precise float4 fxo_shader_fxo_precise_4617 = asfloat(r0.xxxx) * float4(g_maskColor.x, g_maskColor.y, g_maskColor.z, g_maskColor.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_4617)).x;
    }
    o0.w = (asfloat(r0.xxxx)).w;
    o2.w = (asfloat(r0.xxxx)).w;
    o0.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    o1.xyzw = (float4(0.5f, 0.5f, 0.5f, 0.0f)).xyzw;
    if (fxo_selection0 == 0 || fxo_selection0 == 1) {
        o2.xyz = (float4(g_maskColor.x, g_maskColor.y, g_maskColor.z, g_maskColor.w).xyzx).xyz;
    }
    o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    output.sv_target1 = o1.xyzw;
    output.sv_target2 = o2.xyzw;
    output.sv_target3 = o3.xyzw;
    output.sv_target4 = o4.xyzw;
    return output;
}

technique PreLight < int renderType = 0; int channelType = 3; int skinned = 0; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_textureMode);
    }
}

