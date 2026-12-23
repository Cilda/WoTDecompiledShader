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
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
float4 g_startPos;
float4 g_endPos;
float g_step;
int g_numSteps;
float4 g_customParams[16];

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
Texture2D g_texture;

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

sampler textureSampler = sampler_state
{
    Texture = g_texture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float2 texcoord0 : TEXCOORD0;
    float texcoord2 : TEXCOORD2;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;
    v2.x = asfloat(input.sv_instanceid0);
    v3.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((asfloat((asuint((asfloat(1u)).xxxx) < asuint(v2.xxxx)) ? 0xffffffffu : 0u))).x;
    r0.yz = asuint((asfloat((asint(v3.xxxx) == asint(float4(0.0f, 0.0f, asfloat(3u), 0.0f))) ? 0xffffffffu : 0u))).yz;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.yyyy))))).y;
    r0.x = (r0.yyyy & r0.xxxx).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.xy = (asuint(v2.xxxx) + uint4(4294967295u, 4294967294u, 0u, 0u)).xy;
        r0.xy = asuint((float4(r0.xyxx))).xy;
        precise float4 fxo_shader_fxo_precise_490 = asfloat(r0.xyxx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r0.xy = asuint((fxo_shader_fxo_precise_490)).xy;
        r0.z = asuint((dot(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx.xyz, float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx.xyz).xxxx)).z;
        r0.z = asuint((sqrt(asfloat(r0.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_942 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
        r0.xy = asuint((fxo_shader_fxo_precise_942)).xy;
        precise float4 fxo_shader_fxo_precise_1068 = mad(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx, asfloat(r0.xxxx), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_1068)).xyz;
        precise float4 fxo_shader_fxo_precise_1350 = asfloat(r0.xxyx) * asfloat(r0.xxyx);
        r0.xz = asuint((fxo_shader_fxo_precise_1350)).xz;
        precise float4 fxo_shader_fxo_precise_1478 = asfloat(r0.xxxx) * float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_1478)).xyz;
        precise float4 fxo_shader_fxo_precise_1687 = mad(asfloat(r2.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_1687)).xyz;
        precise float4 fxo_shader_fxo_precise_1849 = mad(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyxz, asfloat(r0.yyyy), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).xyxz);
        r0.xyw = asuint((fxo_shader_fxo_precise_1849)).xyw;
        precise float4 fxo_shader_fxo_precise_2131 = asfloat(r0.zzzz) * float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_2131)).xyz;
        precise float4 fxo_shader_fxo_precise_2340 = mad(asfloat(r2.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r0.xywx));
        r0.xyz = asuint((fxo_shader_fxo_precise_2340)).xyz;
        precise float4 fxo_shader_fxo_precise_2505 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_2505)).xyz;
        precise float4 fxo_shader_fxo_precise_2635 = (-asfloat(r0.xyzx)) + asfloat(r1.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_2635)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_2901 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_2901)).xyz;
        precise float4 fxo_shader_fxo_precise_3031 = mad((-asfloat(r2.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_3031)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_3388 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_3388)).xyz;
        precise float4 fxo_shader_fxo_precise_3518 = asfloat(r0.yzxy) * asfloat(r1.zxyz);
        r3.xyz = asuint((fxo_shader_fxo_precise_3518)).xyz;
        precise float4 fxo_shader_fxo_precise_3648 = mad(asfloat(r1.yzxy), asfloat(r0.zxyz), (-asfloat(r3.xyzx)));
        r3.xyz = asuint((fxo_shader_fxo_precise_3648)).xyz;
        r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_3936 = asfloat(r0.wwww) * asfloat(r3.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_3936)).xyz;
        precise float4 fxo_shader_fxo_precise_4066 = asfloat(r0.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_4066)).xyz;
        precise float4 fxo_shader_fxo_precise_4232 = asfloat(r3.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r3.xyz = asuint((fxo_shader_fxo_precise_4232)).xyz;
        precise float4 fxo_shader_fxo_precise_4398 = asfloat(r1.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r1.xyz = asuint((fxo_shader_fxo_precise_4398)).xyz;
        precise float4 fxo_shader_fxo_precise_4564 = v0.xyzx * float4(-1.0f, 1.0f, 1.0f, 0.0f);
        r4.xyz = asuint((fxo_shader_fxo_precise_4564)).xyz;
        precise float4 fxo_shader_fxo_precise_4699 = asfloat(r3.xyzx) * asfloat(r4.yyyy);
        r3.xyz = asuint((fxo_shader_fxo_precise_4699)).xyz;
        precise float4 fxo_shader_fxo_precise_4829 = mad(asfloat(r4.xxxx), asfloat(r0.xyzx), asfloat(r3.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_4829)).xyz;
        precise float4 fxo_shader_fxo_precise_4981 = mad(asfloat(r4.zzzz), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_4981)).xyz;
        precise float4 fxo_shader_fxo_precise_5133 = mad(asfloat(r2.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_5133)).xyz;
        precise float4 fxo_shader_fxo_precise_5299 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_5299)).xyzw;
        precise float4 fxo_shader_fxo_precise_5510 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_5510)).xyzw;
        precise float4 fxo_shader_fxo_precise_5743 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        r0.xyzw = asuint((fxo_shader_fxo_precise_5743)).xyzw;
        precise float4 fxo_shader_fxo_precise_5976 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_5976)).xyzw;
    }
    else {
        r1.x = asuint((float4(asuint(v2.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_6256 = asfloat(r1.xxxx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_6256)).x;
        r1.y = asuint((dot(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx.xyz, float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx.xyz).xxxx)).y;
        r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_6708 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
        r1.x = asuint((fxo_shader_fxo_precise_6708)).x;
        precise float4 fxo_shader_fxo_precise_6834 = mad(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx, asfloat(r1.xxxx), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_6834)).xyz;
        precise float4 fxo_shader_fxo_precise_7116 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_7116)).x;
        precise float4 fxo_shader_fxo_precise_7242 = asfloat(r1.xxxx) * float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).xxyz;
        r1.xzw = asuint((fxo_shader_fxo_precise_7242)).xzw;
        precise float4 fxo_shader_fxo_precise_7451 = mad(asfloat(r1.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), asfloat(r2.xxyz));
        r1.xzw = asuint((fxo_shader_fxo_precise_7451)).xzw;
        r2.x = (asuint(v2.xxxx) + (4294967295u).xxxx).x;
        r2.x = asuint((float4(r2.xxxx))).x;
        precise float4 fxo_shader_fxo_precise_7718 = asfloat(r2.xxxx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r2.x = asuint((fxo_shader_fxo_precise_7718)).x;
        precise float4 fxo_shader_fxo_precise_7880 = asfloat(r2.xxxx) / asfloat(r1.yyyy);
        r1.y = asuint((fxo_shader_fxo_precise_7880)).y;
        precise float4 fxo_shader_fxo_precise_8006 = mad(float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).xyzx, asfloat(r1.yyyy), float4(g_startPos.x, g_startPos.y, g_startPos.z, g_startPos.w).xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_8006)).xyz;
        precise float4 fxo_shader_fxo_precise_8288 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
        r1.y = asuint((fxo_shader_fxo_precise_8288)).y;
        precise float4 fxo_shader_fxo_precise_8414 = asfloat(r1.yyyy) * float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).xyzx;
        r3.xyz = asuint((fxo_shader_fxo_precise_8414)).xyz;
        precise float4 fxo_shader_fxo_precise_8623 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_8623)).xyz;
        precise float4 fxo_shader_fxo_precise_8789 = asfloat(r1.xzwx) + asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_8789)).xyz;
        precise float4 fxo_shader_fxo_precise_8919 = asfloat(r1.xzwx) + (-asfloat(r2.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_8919)).xyz;
        r1.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_9185 = asfloat(r1.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_9185)).xyz;
        precise float4 fxo_shader_fxo_precise_9315 = mad((-asfloat(r3.xyzx)), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9315)).xyz;
        r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_9672 = asfloat(r1.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_9672)).xyz;
        precise float4 fxo_shader_fxo_precise_9802 = asfloat(r1.yzxy) * asfloat(r2.zxyz);
        r4.xyz = asuint((fxo_shader_fxo_precise_9802)).xyz;
        precise float4 fxo_shader_fxo_precise_9932 = mad(asfloat(r2.yzxy), asfloat(r1.zxyz), (-asfloat(r4.xyzx)));
        r4.xyz = asuint((fxo_shader_fxo_precise_9932)).xyz;
        r1.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).w;
        r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_10220 = asfloat(r1.wwww) * asfloat(r4.xyzx);
        r4.xyz = asuint((fxo_shader_fxo_precise_10220)).xyz;
        precise float4 fxo_shader_fxo_precise_10352 = asfloat(r1.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r1.xyz = asuint((fxo_shader_fxo_precise_10352)).xyz;
        precise float4 fxo_shader_fxo_precise_10520 = asfloat(r4.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r4.xyz = asuint((fxo_shader_fxo_precise_10520)).xyz;
        precise float4 fxo_shader_fxo_precise_10688 = asfloat(r2.xyzx) * float4(g_step, asfloat(g_numSteps), 0.0f, 0.0f).xxxx;
        r2.xyz = asuint((fxo_shader_fxo_precise_10688)).xyz;
        precise float4 fxo_shader_fxo_precise_10856 = asfloat(r4.xyzx) * v0.yyyy;
        r4.xyz = asuint((fxo_shader_fxo_precise_10856)).xyz;
        precise float4 fxo_shader_fxo_precise_10979 = mad(v0.xxxx, asfloat(r1.xyzx), asfloat(r4.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_10979)).xyz;
        precise float4 fxo_shader_fxo_precise_11124 = mad(v0.zzzz, asfloat(r2.xyzx), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_11124)).xyz;
        precise float4 fxo_shader_fxo_precise_11269 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_11269)).xyz;
        precise float4 fxo_shader_fxo_precise_11437 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_11437)).xyzw;
        precise float4 fxo_shader_fxo_precise_11650 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_11650)).xyzw;
        precise float4 fxo_shader_fxo_precise_11885 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_11885)).xyzw;
        precise float4 fxo_shader_fxo_precise_12120 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        r0.xyzw = asuint((fxo_shader_fxo_precise_12120)).xyzw;
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_12559 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_12559)).xyzw;
    precise float4 fxo_shader_fxo_precise_12783 = saturate(asfloat(r2.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r2.xyzw = asuint((fxo_shader_fxo_precise_12783)).xyzw;
    r1.yz = asuint((max(asfloat(r2.yywy), asfloat(r2.xxzx)))).yz;
    r1.y = asuint((max(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_13144 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.z = asuint((fxo_shader_fxo_precise_13144)).z;
    precise float4 fxo_shader_fxo_precise_13427 = saturate(asfloat(r1.zzzz) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.z = asuint((fxo_shader_fxo_precise_13427)).z;
    precise float4 fxo_shader_fxo_precise_13700 = asfloat(r1.zzzz) * asfloat(r1.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_13700)).y;
    r1.x = (r1.yyyy & r1.xxxx).x;
    r1.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_14052 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_14052)).xyz;
    r1.z = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).z;
    r1.w = asuint((rsqrt(asfloat(r1.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_14359 = asfloat(r1.wwww) * asfloat(r2.xxyz);
    r2.xzw = asuint((fxo_shader_fxo_precise_14359)).xzw;
    r3.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
    r2.y = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_14661 = asfloat(r2.yyyy) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r2.y = asuint((fxo_shader_fxo_precise_14661)).y;
    r3.x = asuint((exp2((-asfloat(r2.yyyy))))).x;
    precise float4 fxo_shader_fxo_precise_15010 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_15010)).x;
    precise float4 fxo_shader_fxo_precise_15128 = asfloat(r3.xxxx) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r3.x = asuint((fxo_shader_fxo_precise_15128)).x;
    precise float4 fxo_shader_fxo_precise_15319 = asfloat(r3.xxxx) / asfloat(r2.yyyy);
    r2.y = asuint((fxo_shader_fxo_precise_15319)).y;
    precise float4 fxo_shader_fxo_precise_15439 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r3.x = asuint((fxo_shader_fxo_precise_15439)).x;
    r3.x = asuint((max(asfloat(r3.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_15822 = asfloat(r2.yyyy) * asfloat(r3.xxxx);
    r3.x = asuint((fxo_shader_fxo_precise_15822)).x;
    r2.x = asuint((saturate(dot(asfloat(r2.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
    r2.x = asuint((log2(asfloat(r2.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_16140 = asfloat(r1.yyyy) * asfloat(r2.xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_16140)).y;
    r1.y = asuint((exp2(asfloat(r1.yyyy)))).y;
    precise float4 fxo_shader_fxo_precise_16307 = asfloat(r1.yyyy) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
    r2.xzw = asuint((fxo_shader_fxo_precise_16307)).xzw;
    precise float4 fxo_shader_fxo_precise_16570 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
    r1.y = asuint((fxo_shader_fxo_precise_16570)).y;
    r1.y = asuint((max(asfloat(r1.yyyy), (0.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_16917 = asfloat(r1.yyyy) * asfloat(r2.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_16917)).y;
    r1.y = asuint((exp2((-asfloat(r1.yyyy))))).y;
    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_17146 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_17146)).y;
    precise float4 fxo_shader_fxo_precise_17264 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_17264)).w;
    precise float4 fxo_shader_fxo_precise_17382 = mad(asfloat(r1.xxxx), asfloat(r1.wwww), asfloat(r1.yyyy));
    r1.y = asuint((fxo_shader_fxo_precise_17382)).y;
    precise float4 fxo_shader_fxo_precise_17524 = asfloat(r1.yyyy) * asfloat(r2.xzwx);
    r2.xyz = asuint((fxo_shader_fxo_precise_17524)).xyz;
    r1.y = asuint((exp2((-asfloat(r3.xxxx))))).y;
    r1.y = asuint((min(asfloat(r1.yyyy), (1.0f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_17757 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_17757)).y;
    precise float4 fxo_shader_fxo_precise_17875 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
    r1.w = asuint((fxo_shader_fxo_precise_17875)).w;
    precise float4 fxo_shader_fxo_precise_17993 = mad(asfloat(r1.xxxx), asfloat(r1.wwww), asfloat(r1.yyyy));
    r1.x = asuint((fxo_shader_fxo_precise_17993)).x;
    precise float4 fxo_shader_fxo_precise_18135 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r1.xxxx), asfloat(r2.xyzx));
    r2.xyz = asuint((fxo_shader_fxo_precise_18135)).xyz;
    precise float4 fxo_shader_fxo_precise_18396 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r2.xyz = asuint((fxo_shader_fxo_precise_18396)).xyz;
    precise float4 fxo_shader_fxo_precise_18663 = mad((-asfloat(r1.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r2.w = asuint((fxo_shader_fxo_precise_18663)).w;
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        r1.x = asuint((sqrt(asfloat(r1.zzzz)))).x;
        precise float4 fxo_shader_fxo_precise_19196 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
        r1.x = asuint((fxo_shader_fxo_precise_19196)).x;
        precise float4 fxo_shader_fxo_precise_19477 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xxyw;
        r1.yzw = asuint((fxo_shader_fxo_precise_19477)).yzw;
        precise float4 fxo_shader_fxo_precise_19720 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xxyw, asfloat(r1.yyzw));
        r1.yzw = asuint((fxo_shader_fxo_precise_19720)).yzw;
        precise float4 fxo_shader_fxo_precise_19985 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xxyw, asfloat(r1.yyzw));
        r1.yzw = asuint((fxo_shader_fxo_precise_19985)).yzw;
        precise float4 fxo_shader_fxo_precise_20250 = asfloat(r1.yyzw) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xxyw;
        r1.yzw = asuint((fxo_shader_fxo_precise_20250)).yzw;
        precise float4 fxo_shader_fxo_precise_20493 = asfloat(r1.yyzy) / asfloat(r1.wwww);
        r1.yz = asuint((fxo_shader_fxo_precise_20493)).yz;
        precise float4 fxo_shader_fxo_precise_20623 = saturate(mad(asfloat(r1.yzyy), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
        r3.xy = asuint((fxo_shader_fxo_precise_20623)).xy;
        r1.y = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).y;
        precise float4 fxo_shader_fxo_precise_21027 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_21027)).x;
        precise float4 fxo_shader_fxo_precise_21155 = asfloat(r1.xxxx) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_21155)).x;
        precise float4 fxo_shader_fxo_precise_21360 = asfloat(r1.xxxx) + (1.0f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_21360)).x;
        r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_21534 = asfloat(r1.xxxx) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
        r1.x = asuint((fxo_shader_fxo_precise_21534)).x;
        precise float4 fxo_shader_fxo_precise_21739 = asfloat(r1.xxxx) * (1.0000002f).xxxx;
        r1.x = asuint((fxo_shader_fxo_precise_21739)).x;
        precise float4 fxo_shader_fxo_precise_21862 = saturate(asfloat(r1.xxxx) / asfloat(r1.yyyy));
        r3.z = asuint((fxo_shader_fxo_precise_21862)).z;
        r1.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_22150 = mad(asfloat(r2.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_22150)).xyz;
        precise float4 fxo_shader_fxo_precise_22304 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_22304)).w;
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_22646 = mad(asfloat(r2.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_22646)).xyz;
    precise float4 fxo_shader_fxo_precise_22998 = asfloat(r2.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r3.w = asuint((fxo_shader_fxo_precise_22998)).w;
    o2.xyzw = (asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r2.xyzw)).xyzw;
    o0.xyzw = (asfloat(r0.xyzw)).xyzw;
    o1.xy = (v1.xyxx).xy;
    o1.z = (asfloat(r0.wwww)).z;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord2 = o1.z;
    output.texcoord1 = o2.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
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
    v1.z = input.texcoord2;
    v2.xyzw = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_268 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v1.zzzz));
    r0.x = asuint((fxo_shader_fxo_precise_268)).x;
    r0.y = asuint((max(float4(g_customParams[2].x, g_customParams[2].y, g_customParams[2].z, g_customParams[2].w).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_609 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_609)).y;
    precise float4 fxo_shader_fxo_precise_735 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_735)).x;
    r1.xyzw = asuint((tex2D(textureSampler, v1.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_930 = asfloat(r0.xxxx) * asfloat(r1.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_930)).x;
    precise float4 fxo_shader_fxo_precise_1046 = asfloat(r1.xxyz) * float4(g_customParams[1].x, g_customParams[1].y, g_customParams[1].z, g_customParams[1].w).wwww;
    r0.yzw = asuint((fxo_shader_fxo_precise_1046)).yzw;
    precise float4 fxo_shader_fxo_precise_1247 = mad(asfloat(r0.yzwy), v2.wwww, v2.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_1247).xyz;
    precise float4 fxo_shader_fxo_precise_1365 = asfloat(r0.xxxx) * float4(g_customParams[0].x, g_customParams[0].y, g_customParams[0].z, g_customParams[0].w).wwww;
    o0.w = (fxo_shader_fxo_precise_1365).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique Main
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ZERO;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

