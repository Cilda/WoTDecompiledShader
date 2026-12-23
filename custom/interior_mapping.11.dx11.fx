// Decompiled by fxopack.

struct fxo_geometry_input_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; };
struct fxo_geometry_output_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; };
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
float4 g_selfIllumDeferredMultipliers < int exposed = 1; string xName = "Albedo Self-Illum Multiplier D"; string yName = "Plates Self-Illum Multiplier D"; string zName = "Dirt Self-Illum Multiplier D"; string xyzDesc = "Self Illumination Multipliers for Deferred Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Deferred"; float4 xyzRange = {-1, 50, 0.1, 2}; >;
float4 g_selfIllumForwardMultipliers < int exposed = 1; string xName = "Albedo Self-Illum Multiplier F"; string yName = "Plates Self-Illum Multiplier F"; string zName = "Dirt Self-Illum Multiplier F"; string xyzDesc = "Self Illumination Multipliers for Forward Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Forward"; float4 xyzRange = {-1, 10, 0.01, 2}; >;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
selection bool g_enablePlatesSelfIlluminationMap < int exposed = 1; string name = "Enable Plates Self Illumination Map"; string desc = "Enable Additional Plates Self Illumination Map"; string groupName = "Texturing.Self Illumination.Plates"; > = false : [true, false];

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
Texture2D g_albedoMap < int exposed = 1; string groupName = "Texturing"; string name = "Albedo Map"; >;
Texture2D g_platesMap < int exposed = 1; string groupName = "Texturing"; string name = "Plates Albedo Map"; >;
Texture2D g_dirtMap < int exposed = 1; string groupName = "Texturing"; string name = "Dirt Albedo Map"; >;
Texture2D g_platesSelfIlluminationMap < int exposed = 1; string groupName = "Texturing.Self Illumination.Plates"; string name = "Plates Self Illumination Map"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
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
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    float4 o9 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.x = asfloat(input.binormal0);
    v3.x = asfloat(input.tangent0);
    v4.xy = input.texcoord0;
    v5.xy = input.texcoord1;
    v6.xyzw = input.color0;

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
    r1.xyzw = asuint((fxo_shader_fxo_precise_1455)).xyzw;
    precise float4 fxo_shader_fxo_precise_1680 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_1680)).xyzw;
    o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    o6.w = (asfloat(r1.wwww)).w;
    o1.xy = (v4.xyxx).xy;
    o1.zw = (v5.xxxy).zw;
    o2.xy = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xy;
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_2341 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_2341)).xyz;
    precise float4 fxo_shader_fxo_precise_2507 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_2507)).xyz;
    precise float4 fxo_shader_fxo_precise_2684 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_2684)).xyw;
    precise float4 fxo_shader_fxo_precise_2883 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_2883)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_3207 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o3.xyz = (fxo_shader_fxo_precise_3207).xyz;
    r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_3610 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3610)).xyz;
    precise float4 fxo_shader_fxo_precise_3782 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_3782)).xyz;
    precise float4 fxo_shader_fxo_precise_3959 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_3959)).xyw;
    precise float4 fxo_shader_fxo_precise_4158 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_4158)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_4482 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o4.xyz = (fxo_shader_fxo_precise_4482).xyz;
    r1.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r0.wwww))).x;
    precise float4 fxo_shader_fxo_precise_4885 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_4885)).xyz;
    precise float4 fxo_shader_fxo_precise_5057 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
    r2.xyz = asuint((fxo_shader_fxo_precise_5057)).xyz;
    precise float4 fxo_shader_fxo_precise_5234 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
    r1.xyw = asuint((fxo_shader_fxo_precise_5234)).xyw;
    precise float4 fxo_shader_fxo_precise_5433 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
    r1.xyz = asuint((fxo_shader_fxo_precise_5433)).xyz;
    r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_5757 = asfloat(r0.wwww) * asfloat(r1.xyzx);
    o5.xyz = (fxo_shader_fxo_precise_5757).xyz;
    o6.xyz = (asfloat(r0.xyzx)).xyz;
    o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o8.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    precise float4 fxo_shader_fxo_precise_6014 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_6014)).xyzw;
    precise float4 fxo_shader_fxo_precise_6236 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
    r1.xyzw = asuint((fxo_shader_fxo_precise_6236)).xyzw;
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_6595 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
    r1.x = asuint((fxo_shader_fxo_precise_6595)).x;
    precise float4 fxo_shader_fxo_precise_6876 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_6876)).xyz;
    precise float4 fxo_shader_fxo_precise_7056 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
    r1.x = asuint((fxo_shader_fxo_precise_7056)).x;
    precise float4 fxo_shader_fxo_precise_7327 = asfloat(r0.wwww) * asfloat(r1.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_7327)).w;
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.yyyy) : (0.001f).xxxx)).x;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_7954 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_7954)).y;
    r0.z = asuint((exp2((-asfloat(r0.yyyy))))).z;
    precise float4 fxo_shader_fxo_precise_8301 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_8301)).z;
    precise float4 fxo_shader_fxo_precise_8417 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
    r0.z = asuint((fxo_shader_fxo_precise_8417)).z;
    precise float4 fxo_shader_fxo_precise_8606 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_8606)).y;
    r0.z = asuint((rsqrt(asfloat(r0.xxxx)))).z;
    precise float4 fxo_shader_fxo_precise_8772 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
    r0.x = asuint((fxo_shader_fxo_precise_8772)).x;
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_9153 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_9153)).x;
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_9380 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_9380)).x;
    precise float4 fxo_shader_fxo_precise_9496 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_9496)).y;
    precise float4 fxo_shader_fxo_precise_9612 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_9612)).x;
    precise float4 fxo_shader_fxo_precise_9752 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
    r0.yzw = asuint((fxo_shader_fxo_precise_9752)).yzw;
    precise float4 fxo_shader_fxo_precise_9989 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
    r1.w = asuint((fxo_shader_fxo_precise_9989)).w;
    precise float4 fxo_shader_fxo_precise_10270 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
    r1.xyz = asuint((fxo_shader_fxo_precise_10270)).xyz;
    precise float4 fxo_shader_fxo_precise_10537 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_10537)).xyz;
    precise float4 fxo_shader_fxo_precise_10889 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_10889)).w;
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o9.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o1.zw;
    output.texcoord2 = o2.xy;
    output.texcoord3 = o3.xyz;
    output.texcoord4 = o4.xyz;
    output.texcoord5 = o5.xyz;
    output.texcoord6 = o6.xyzw;
    output.texcoord7 = o7.xyzw;
    output.texcoord8 = o8.xyzw;
    output.texcoord9 = o9.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform int fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 v7 = 0;
    float4 v8 = 0;
    float4 v9 = 0;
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
    v3.xyz = input.texcoord3;
    v4.xyz = input.texcoord4;
    v5.xyz = input.texcoord5;
    v6.xyzw = input.texcoord6;
    v7.xyzw = input.texcoord7;
    v8.xyzw = input.texcoord8;
    v9.xyzw = input.texcoord9;

    precise float4 fxo_shader_fxo_precise_0 = v6.xyzx + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_290 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
    r0.w = asuint((dot(v5.xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r1.x = asuint((dot(v5.xyzx.xyz, (-asfloat(r0.xyzx)).xyz).xxxx)).x;
    r1.x = asuint((asfloat((asfloat(r1.xxxx) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
    r1.x = (r1.xxxx & (1065353216u).xxxx).x;
    precise float4 fxo_shader_fxo_precise_679 = (-v8.zxwy) + v8.wyzx;
    r2.xyzw = asuint((fxo_shader_fxo_precise_679)).xyzw;
    precise float4 fxo_shader_fxo_precise_786 = mad(asfloat(r1.xxxx), asfloat(r2.zzzz), v8.wwww);
    r1.x = asuint((fxo_shader_fxo_precise_786)).x;
    precise float4 fxo_shader_fxo_precise_915 = mad(v5.xyzx, asfloat(r1.xxxx), v7.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_915)).xyz;
    precise float4 fxo_shader_fxo_precise_1039 = asfloat(r1.xyzx) + (-v6.xyzx);
    r1.xyz = asuint((fxo_shader_fxo_precise_1039)).xyz;
    r1.x = asuint((dot(asfloat(r1.xyzx).xyz, v5.xyzx.xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_1223 = asfloat(r1.xxxx) / asfloat(r0.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_1223)).w;
    r0.w = asuint((min(asfloat(r0.wwww), (3.40282e+38f).xxxx))).w;
    r1.x = asuint((dot(v4.xyzx.xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    r1.y = asuint((dot(v4.xyzx.xyz, (-asfloat(r0.xyzx)).xyz).xxxx)).y;
    r1.y = asuint((asfloat((asfloat(r1.yyyy) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
    r1.y = (r1.yyyy & (1065353216u).xxxx).y;
    precise float4 fxo_shader_fxo_precise_1668 = mad(asfloat(r1.yyyy), asfloat(r2.wwww), v8.yyyy);
    r1.y = asuint((fxo_shader_fxo_precise_1668)).y;
    precise float4 fxo_shader_fxo_precise_1799 = mad(v4.xxyz, asfloat(r1.yyyy), v7.xxyz);
    r1.yzw = asuint((fxo_shader_fxo_precise_1799)).yzw;
    precise float4 fxo_shader_fxo_precise_1925 = asfloat(r1.yyzw) + (-v6.xxyz);
    r1.yzw = asuint((fxo_shader_fxo_precise_1925)).yzw;
    r1.y = asuint((dot(asfloat(r1.yzwy).xyz, v4.xyzx.xyz).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_2109 = asfloat(r1.yyyy) / asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2109)).x;
    r0.w = asuint((min(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
    r1.x = asuint((dot((-v3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2362 = mad((-v7.wwww), (2.0f).xxxx, (1.0f).xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_2362)).y;
    precise float4 fxo_shader_fxo_precise_2484 = (3.0f).xxxx / asfloat(r1.yyyy);
    r1.z = asuint((fxo_shader_fxo_precise_2484)).z;
    precise float4 fxo_shader_fxo_precise_2596 = asfloat(r1.zzzz) + (-3.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_2596)).z;
    precise float4 fxo_shader_fxo_precise_2708 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
    r1.z = asuint((fxo_shader_fxo_precise_2708)).z;
    precise float4 fxo_shader_fxo_precise_2826 = mad((-v3.xyzx), asfloat(r1.zzzz), v7.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_2826)).xyz;
    precise float4 fxo_shader_fxo_precise_2955 = asfloat(r3.xyzx) + (-v6.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_2955)).xyz;
    r1.w = asuint((dot(asfloat(r3.xyzx).xyz, (-v3.xyzx).xyz).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_3142 = asfloat(r1.wwww) / asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_3142)).x;
    r0.w = asuint((min(asfloat(r0.wwww), asfloat(r1.xxxx)))).w;
    precise float4 fxo_shader_fxo_precise_3324 = v6.xyzx + (-v7.xyzx);
    r3.xyz = asuint((fxo_shader_fxo_precise_3324)).xyz;
    precise float4 fxo_shader_fxo_precise_3431 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r3.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_3431)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, v4.xyzx.xyz).xxxx)).w;
    r1.x = asuint((asfloat((asfloat(r0.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
    precise float4 fxo_shader_fxo_precise_3728 = asfloat(r0.wwww) + (-v8.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_3728)).w;
    r1.x = (r1.xxxx & (1065353216u).xxxx).x;
    r1.w = asuint((dot(asfloat(r0.xyzx).xyz, v3.xyzx.xyz).xxxx)).w;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, v5.xyzx.xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_4021 = mad(asfloat(r2.xxxx), (3.0f).xxxx, (-asfloat(r1.wwww)));
    r0.y = asuint((fxo_shader_fxo_precise_4021)).y;
    precise float4 fxo_shader_fxo_precise_4158 = asfloat(r1.wwww) / asfloat(r1.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_4158)).z;
    r0.z = asuint((asfloat(((-asfloat(r0.zzzz)) >= (0.9999f).xxxx) ? 0xffffffffu : 0u))).z;
    precise float4 fxo_shader_fxo_precise_4364 = asfloat(r2.xxxx) * (3.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_4364)).z;
    precise float4 fxo_shader_fxo_precise_4477 = asfloat(r1.zzzz) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_4477)).y;
    precise float4 fxo_shader_fxo_precise_4595 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_4595)).y;
    precise float4 fxo_shader_fxo_precise_4711 = mad((-asfloat(r0.yyyy)), (0.5f).xxxx, (1.0f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_4711)).y;
    precise float4 fxo_shader_fxo_precise_4844 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
    r1.z = asuint((fxo_shader_fxo_precise_4844)).z;
    precise float4 fxo_shader_fxo_precise_4960 = asfloat(r0.yyyy) + (-asfloat(r1.zzzz));
    r1.w = asuint((fxo_shader_fxo_precise_4960)).w;
    precise float4 fxo_shader_fxo_precise_5081 = mad(asfloat(r1.xxxx), asfloat(r1.wwww), asfloat(r1.zzzz));
    r3.x = asuint((fxo_shader_fxo_precise_5081)).x;
    precise float4 fxo_shader_fxo_precise_5221 = asfloat(r0.wwww) / asfloat(r2.yyyy);
    r1.x = asuint((fxo_shader_fxo_precise_5221)).x;
    precise float4 fxo_shader_fxo_precise_5339 = asfloat(r0.wwww) * asfloat(r1.yyyy);
    r0.w = asuint((fxo_shader_fxo_precise_5339)).w;
    precise float4 fxo_shader_fxo_precise_5457 = asfloat(r0.wwww) / asfloat(r2.yyyy);
    r0.w = asuint((fxo_shader_fxo_precise_5457)).w;
    precise float4 fxo_shader_fxo_precise_5575 = asfloat(r0.wwww) + v7.wwww;
    r4.x = asuint((fxo_shader_fxo_precise_5575)).x;
    precise float4 fxo_shader_fxo_precise_5684 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), v7.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_5684)).w;
    precise float4 fxo_shader_fxo_precise_5815 = (-asfloat(r1.xxxx)) + asfloat(r0.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_5815)).w;
    precise float4 fxo_shader_fxo_precise_5936 = asfloat(r1.zzzz) / v7.wwww;
    r1.w = asuint((fxo_shader_fxo_precise_5936)).w;
    precise float4 fxo_shader_fxo_precise_6045 = (-asfloat(r0.yyyy)) + asfloat(r1.zzzz);
    r1.z = asuint((fxo_shader_fxo_precise_6045)).z;
    precise float4 fxo_shader_fxo_precise_6166 = mad(asfloat(r1.wwww), asfloat(r0.wwww), asfloat(r1.xxxx));
    r5.x = asuint((fxo_shader_fxo_precise_6166)).x;
    r0.w = asuint((asfloat((asfloat(r0.xxxx) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
    r0.zw = (r0.zzzw & uint4(0u, 0u, 1065353216u, 1065353216u)).zw;
    precise float4 fxo_shader_fxo_precise_6460 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r0.yyyy));
    r5.y = asuint((fxo_shader_fxo_precise_6460)).y;
    precise float4 fxo_shader_fxo_precise_6600 = asfloat(r0.xxxx) + (-v8.zzzz);
    r0.y = asuint((fxo_shader_fxo_precise_6600)).y;
    precise float4 fxo_shader_fxo_precise_6712 = asfloat(r0.yyyy) / asfloat(r2.xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_6712)).w;
    precise float4 fxo_shader_fxo_precise_6830 = asfloat(r0.yyyy) * asfloat(r1.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_6830)).y;
    precise float4 fxo_shader_fxo_precise_6948 = asfloat(r0.yyyy) / asfloat(r2.xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_6948)).y;
    precise float4 fxo_shader_fxo_precise_7066 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_7066)).w;
    precise float4 fxo_shader_fxo_precise_7182 = mad(asfloat(r0.wwww), asfloat(r1.yyyy), v7.wwww);
    r1.x = asuint((fxo_shader_fxo_precise_7182)).x;
    precise float4 fxo_shader_fxo_precise_7313 = (-asfloat(r0.wwww)) + asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_7313)).x;
    precise float4 fxo_shader_fxo_precise_7434 = mad(asfloat(r1.wwww), asfloat(r1.xxxx), asfloat(r0.wwww));
    r3.y = asuint((fxo_shader_fxo_precise_7434)).y;
    precise float4 fxo_shader_fxo_precise_7574 = (-asfloat(r3.xyxx)) + asfloat(r5.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_7574)).xy;
    precise float4 fxo_shader_fxo_precise_7697 = v8.wwwz + float4(0.0f, 0.0f, -1e-04f, 1e-04f);
    r1.zw = asuint((fxo_shader_fxo_precise_7697)).zw;
    r0.w = asuint((asfloat((asfloat(r0.xxxx) >= asfloat(r1.zzzz)) ? 0xffffffffu : 0u))).w;
    r0.x = asuint((asfloat((asfloat(r1.wwww) >= asfloat(r0.xxxx)) ? 0xffffffffu : 0u))).x;
    r0.xw = (r0.xxxw & uint4(1065353216u, 0u, 0u, 1065353216u)).xw;
    precise float4 fxo_shader_fxo_precise_8072 = asfloat(r0.xxxx) + asfloat(r0.wwww);
    r0.x = asuint((fxo_shader_fxo_precise_8072)).x;
    precise float4 fxo_shader_fxo_precise_8190 = mad(asfloat(r0.xxxx), asfloat(r1.xxxy), asfloat(r3.xxxy));
    r0.xw = asuint((fxo_shader_fxo_precise_8190)).xw;
    precise float4 fxo_shader_fxo_precise_8332 = (-v7.wwww) + (1.0f).xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_8332)).x;
    precise float4 fxo_shader_fxo_precise_8439 = (-asfloat(r0.yyyy)) + asfloat(r1.xxxx);
    r4.y = asuint((fxo_shader_fxo_precise_8439)).y;
    precise float4 fxo_shader_fxo_precise_8560 = (-asfloat(r0.xwxx)) + asfloat(r4.xyxx);
    r1.xy = asuint((fxo_shader_fxo_precise_8560)).xy;
    precise float4 fxo_shader_fxo_precise_8683 = mad(asfloat(r0.zzzz), asfloat(r1.xyxx), asfloat(r0.xwxx));
    r0.xy = asuint((fxo_shader_fxo_precise_8683)).xy;
    precise float4 fxo_shader_fxo_precise_8825 = (-v1.xxxy) + v1.zzzw;
    r0.zw = asuint((fxo_shader_fxo_precise_8825)).zw;
    precise float4 fxo_shader_fxo_precise_8930 = mad(asfloat(r0.xyxx), asfloat(r0.zwzz), v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_8930)).xy;
    r0.xyzw = asuint((g_albedoMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        r1.xyzw = asuint((g_dirtMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, v2.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_9274 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r2.x = asuint((fxo_shader_fxo_precise_9274)).x;
        r3.xyzw = asuint((g_platesMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, v2.xyxx.xy).xyzw)).xyzw;
    }
    else {
        r1.xyzw = asuint((g_platesMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, v2.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_9276 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r2.x = asuint((fxo_shader_fxo_precise_9276)).x;
        r3.xyzw = asuint((g_dirtMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, v2.xyxx.xy).xyzw)).xyzw;
    }
    precise float4 fxo_shader_fxo_precise_9492 = (-asfloat(r3.wwww)) + (1.0f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_9492)).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_9608 = asfloat(r2.xxxx) * asfloat(r2.yyyy);
        r2.y = asuint((fxo_shader_fxo_precise_9608)).y;
        precise float4 fxo_shader_fxo_precise_9726 = mad(asfloat(r2.xxxx), (0.65999997f).xxxx, (0.04f).xxxx);
        r2.x = asuint((fxo_shader_fxo_precise_9726)).x;
        precise float4 fxo_shader_fxo_precise_9856 = asfloat(r2.xxxx) * float4(g_specularParams.x, g_specularParams.y, g_specularParams.z, g_specularParams.w).xxxx;
        r2.x = asuint((fxo_shader_fxo_precise_9856)).x;
        precise float4 fxo_shader_fxo_precise_10049 = asfloat(r0.wwww) * asfloat(r2.yyyy);
        r0.w = asuint((fxo_shader_fxo_precise_10049)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_9608 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
        r2.x = asuint((fxo_shader_fxo_precise_9608)).x;
        precise float4 fxo_shader_fxo_precise_9726 = mad(asfloat(r2.yyyy), (0.65999997f).xxxx, (0.04f).xxxx);
        r2.y = asuint((fxo_shader_fxo_precise_9726)).y;
        precise float4 fxo_shader_fxo_precise_9856 = asfloat(r2.yyyy) * float4(g_specularParams.x, g_specularParams.y, g_specularParams.z, g_specularParams.w).xxxx;
        r2.y = asuint((fxo_shader_fxo_precise_9856)).y;
        precise float4 fxo_shader_fxo_precise_10049 = asfloat(r0.wwww) * asfloat(r2.xxxx);
        r0.w = asuint((fxo_shader_fxo_precise_10049)).w;
    }
    precise float4 fxo_shader_fxo_precise_10169 = asfloat(r0.wwww) * (6.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_10169)).w;
    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
    precise float4 fxo_shader_fxo_precise_10331 = asfloat(r0.wwww) + (-1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_10331)).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_10446 = asfloat(r2.yyyy) * asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_10446)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_10446 = asfloat(r2.xxxx) * asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_10446)).w;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_10566 = float4(g_selfIllumForwardMultipliers.x, g_selfIllumForwardMultipliers.y, g_selfIllumForwardMultipliers.z, g_selfIllumForwardMultipliers.w).xxyx + float4(0.0f, 1.0f, 1.0f, 0.0f);
        r2.yz = asuint((fxo_shader_fxo_precise_10566)).yz;
        precise float4 fxo_shader_fxo_precise_10829 = asfloat(r0.wwww) * asfloat(r2.yyyy);
        r2.w = asuint((fxo_shader_fxo_precise_10829)).w;
        precise float4 fxo_shader_fxo_precise_10949 = mad((-asfloat(r0.wwww)), asfloat(r2.yyyy), float4(g_selfIllumForwardMultipliers.x, g_selfIllumForwardMultipliers.y, g_selfIllumForwardMultipliers.z, g_selfIllumForwardMultipliers.w).zzzz);
        r0.w = asuint((fxo_shader_fxo_precise_10949)).w;
        precise float4 fxo_shader_fxo_precise_11221 = mad(asfloat(r1.wwww), asfloat(r0.wwww), asfloat(r2.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_11221)).w;
        r4.xyzw = asuint((g_platesSelfIlluminationMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, v2.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_11481 = asfloat(r3.wwww) * asfloat(r4.xxxx);
        r2.y = asuint((fxo_shader_fxo_precise_11481)).y;
        precise float4 fxo_shader_fxo_precise_11601 = asfloat(r2.yyyy) * (6.0f).xxxx;
        r2.y = asuint((fxo_shader_fxo_precise_11601)).y;
        r2.y = asuint((exp2(asfloat(r2.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_11763 = asfloat(r2.yyyy) + (-1.0f).xxxx;
        r2.y = asuint((fxo_shader_fxo_precise_11763)).y;
        precise float4 fxo_shader_fxo_precise_11878 = asfloat(r3.wwww) * asfloat(r2.yyyy);
        r2.y = asuint((fxo_shader_fxo_precise_11878)).y;
        precise float4 fxo_shader_fxo_precise_11998 = mad(asfloat(r2.yyyy), asfloat(r2.zzzz), (-asfloat(r0.wwww)));
        r2.y = asuint((fxo_shader_fxo_precise_11998)).y;
        precise float4 fxo_shader_fxo_precise_12143 = mad(asfloat(r3.wwww), asfloat(r2.yyyy), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_12143)).w;
        precise float4 fxo_shader_fxo_precise_12285 = (-asfloat(r0.xxyz)) + asfloat(r3.xxyz);
        r2.yzw = asuint((fxo_shader_fxo_precise_12285)).yzw;
        precise float4 fxo_shader_fxo_precise_12412 = mad(asfloat(r3.wwww), asfloat(r2.yzwy), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_12412)).xyz;
        precise float4 fxo_shader_fxo_precise_12558 = (-asfloat(r0.xyzx)) + asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_12558)).xyz;
        precise float4 fxo_shader_fxo_precise_12685 = mad(asfloat(r1.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_12685)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_10566 = float4(g_selfIllumForwardMultipliers.x, g_selfIllumForwardMultipliers.y, g_selfIllumForwardMultipliers.z, g_selfIllumForwardMultipliers.w).xxxx + (1.0f).xxxx;
        r2.x = asuint((fxo_shader_fxo_precise_10566)).x;
        precise float4 fxo_shader_fxo_precise_10808 = asfloat(r0.wwww) * asfloat(r2.xxxx);
        r2.z = asuint((fxo_shader_fxo_precise_10808)).z;
        precise float4 fxo_shader_fxo_precise_10928 = mad((-asfloat(r0.wwww)), asfloat(r2.xxxx), float4(g_selfIllumForwardMultipliers.x, g_selfIllumForwardMultipliers.y, g_selfIllumForwardMultipliers.z, g_selfIllumForwardMultipliers.w).zzzz);
        r0.w = asuint((fxo_shader_fxo_precise_10928)).w;
        precise float4 fxo_shader_fxo_precise_11200 = mad(asfloat(r3.wwww), asfloat(r0.wwww), asfloat(r2.zzzz));
        r0.w = asuint((fxo_shader_fxo_precise_11200)).w;
        precise float4 fxo_shader_fxo_precise_11342 = (-asfloat(r0.wwww)) + float4(g_selfIllumForwardMultipliers.x, g_selfIllumForwardMultipliers.y, g_selfIllumForwardMultipliers.z, g_selfIllumForwardMultipliers.w).yyyy;
        r2.x = asuint((fxo_shader_fxo_precise_11342)).x;
        precise float4 fxo_shader_fxo_precise_11592 = mad(asfloat(r1.wwww), asfloat(r2.xxxx), asfloat(r0.wwww));
        r0.w = asuint((fxo_shader_fxo_precise_11592)).w;
        precise float4 fxo_shader_fxo_precise_11734 = (-asfloat(r0.xyzx)) + asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_11734)).xyz;
        precise float4 fxo_shader_fxo_precise_11861 = mad(asfloat(r1.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_11861)).xyz;
        precise float4 fxo_shader_fxo_precise_12007 = (-asfloat(r0.xyzx)) + asfloat(r3.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_12007)).xyz;
        precise float4 fxo_shader_fxo_precise_12134 = mad(asfloat(r3.wwww), asfloat(r1.xyzx), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_12134)).xyz;
    }
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_12882 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_12882)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_12331 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_12331)).xyz;
    }
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_13136 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_13136)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_12585 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_12585)).xyz;
    }
    r1.xyz = asuint((min(asfloat(r1.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f)))).xyz;
    r0.w = asuint((dot(v3.xyzx.xyz, v3.xyzx.xyz).xxxx)).w;
    r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_13449 = asfloat(r0.wwww) * v3.yyzx;
        r3.yzw = asuint((fxo_shader_fxo_precise_13449)).yzw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_12898 = asfloat(r0.wwww) * v3.yyzx;
        r3.yzw = asuint((fxo_shader_fxo_precise_12898)).yzw;
    }
    r0.w = asuint((dot((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).yzxy).xyz, asfloat(r3.yzwy).xyz).xxxx)).w;
    r1.w = asuint((saturate(asfloat(r0.wwww)))).w;
    r0.w = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).w;
    r0.w = (r0.wwww & (1065353216u).xxxx).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_13886 = mad(asfloat(r0.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_13886)).xyz;
        precise float4 fxo_shader_fxo_precise_14032 = (-v6.xxyz) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz;
        r2.yzw = asuint((fxo_shader_fxo_precise_14032)).yzw;
        r1.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_13335 = mad(asfloat(r0.xyzx), asfloat(r1.wwww), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_13335)).xyz;
        precise float4 fxo_shader_fxo_precise_13481 = (-v6.xxyz) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz;
        r2.xzw = asuint((fxo_shader_fxo_precise_13481)).xzw;
        r1.w = asuint((dot(asfloat(r2.xzwx).xyz, asfloat(r2.xzwx).xyz).xxxx)).w;
    }
    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_14330 = mad(asfloat(r2.yyzw), asfloat(r1.wwww), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xxyz));
        r2.yzw = asuint((fxo_shader_fxo_precise_14330)).yzw;
        r1.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_13779 = mad(asfloat(r2.xxzw), asfloat(r1.wwww), (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xxyz));
        r2.xzw = asuint((fxo_shader_fxo_precise_13779)).xzw;
        r1.w = asuint((dot(asfloat(r2.xzwx).xyz, asfloat(r2.xzwx).xyz).xxxx)).w;
    }
    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_14665 = asfloat(r1.wwww) * asfloat(r2.yyzw);
        r2.yzw = asuint((fxo_shader_fxo_precise_14665)).yzw;
        r1.w = asuint((saturate(dot(asfloat(r3.wyzw).xyz, asfloat(r2.yzwy).xyz).xxxx))).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_14114 = asfloat(r1.wwww) * asfloat(r2.xxzw);
        r2.xzw = asuint((fxo_shader_fxo_precise_14114)).xzw;
        r1.w = asuint((saturate(dot(asfloat(r3.wyzw).xyz, asfloat(r2.xzwx).xyz).xxxx))).w;
    }
    r1.w = asuint((log2(asfloat(r1.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_14923 = asfloat(r1.wwww) * float4(g_specularParams.x, g_specularParams.y, g_specularParams.z, g_specularParams.w).yyyy;
        r1.w = asuint((fxo_shader_fxo_precise_14923)).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_14372 = asfloat(r1.wwww) * float4(g_specularParams.x, g_specularParams.y, g_specularParams.z, g_specularParams.w).yyyy;
        r1.w = asuint((fxo_shader_fxo_precise_14372)).w;
    }
    r1.w = asuint((exp2(asfloat(r1.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_15165 = asfloat(r0.wwww) * asfloat(r1.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_15165)).w;
        precise float4 fxo_shader_fxo_precise_15285 = mad(asfloat(r2.xxxx), asfloat(r0.wwww), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_15285)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_14614 = asfloat(r0.wwww) * asfloat(r1.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_14614)).w;
        precise float4 fxo_shader_fxo_precise_14734 = mad(asfloat(r2.yyyy), asfloat(r0.wwww), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_14734)).xyz;
    }
    r3.x = asuint(((1.0f).xxxx)).x;
    r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).x;
    r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).y;
    r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r3.xyzw).xyzw).xxxx)).z;
    r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_15915 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_15915)).xyz;
        precise float4 fxo_shader_fxo_precise_16039 = mad(asfloat(r1.xyzx), float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_16039)).xyz;
        precise float4 fxo_shader_fxo_precise_16268 = mad(asfloat(r0.xyzx), v9.wwww, v9.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_16268).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_15364 = asfloat(r0.xyzx) * asfloat(r2.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_15364)).xyz;
        precise float4 fxo_shader_fxo_precise_15488 = mad(asfloat(r1.xyzx), float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_15488)).xyz;
        precise float4 fxo_shader_fxo_precise_15717 = mad(asfloat(r0.xyzx), v9.wwww, v9.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_15717).xyz;
    }
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

[maxvertexcount(3)]
void fxo_entry2(triangle fxo_geometry_input_1 vertices[3], inout TriangleStream<fxo_geometry_output_1> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 v7[3];
    float4 v8[3];
    float4 v9[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    float4 o9 = 0;
    fxo_geometry_output_1 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v1[0].zw = vertices[0].field2;
    v1[1].zw = vertices[1].field2;
    v1[2].zw = vertices[2].field2;
    v2[0].xy = vertices[0].field3;
    v2[1].xy = vertices[1].field3;
    v2[2].xy = vertices[2].field3;
    v3[0].xyz = vertices[0].field4;
    v3[1].xyz = vertices[1].field4;
    v3[2].xyz = vertices[2].field4;
    v4[0].xyz = vertices[0].field5;
    v4[1].xyz = vertices[1].field5;
    v4[2].xyz = vertices[2].field5;
    v5[0].xyz = vertices[0].field6;
    v5[1].xyz = vertices[1].field6;
    v5[2].xyz = vertices[2].field6;
    v6[0].xyzw = vertices[0].field7;
    v6[1].xyzw = vertices[1].field7;
    v6[2].xyzw = vertices[2].field7;
    v7[0].xyzw = vertices[0].field8;
    v7[1].xyzw = vertices[1].field8;
    v7[2].xyzw = vertices[2].field8;
    v8[0].xyzw = vertices[0].field9;
    v8[1].xyzw = vertices[1].field9;
    v8[2].xyzw = vertices[2].field9;
    v9[0].xyzw = vertices[0].field10;
    v9[1].xyzw = vertices[1].field10;
    v9[2].xyzw = vertices[2].field10;

    o0.xyzw = (v0[0].xyzw).xyzw;
    r0.xyzw = asuint((min(v1[1].zwxy, v1[0].zwxy))).xyzw;
    r0.xyzw = asuint((min(asfloat(r0.xyzw), v1[2].zwxy))).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    r1.xyzw = asuint((max(v1[1].zwxy, v1[0].zwxy))).xyzw;
    r1.xyzw = asuint((max(asfloat(r1.xyzw), v1[2].zwxy))).xyzw;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[0].xyxx).xy;
    o3.xyz = (v3[0].xyzx).xyz;
    o4.xyz = (v4[0].xyzx).xyz;
    o5.xyz = (v5[0].xyzx).xyz;
    o6.xyzw = (v6[0].xyzw).xyzw;
    precise float4 fxo_shader_fxo_precise_502 = (-v1[2].xyxx) + v1[1].xyxx;
    r2.xy = asuint((fxo_shader_fxo_precise_502)).xy;
    r2.xy = asuint((asfloat((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(r2.xyxx))) ? 0xffffffffu : 0u))).xy;
    r2.x = (r2.yyyy & r2.xxxx).x;
    r2.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f) : float4(0.0f, asfloat(1u), asfloat(2u), 0.0f))).xyz;
    precise float4 fxo_shader_fxo_precise_871 = (-v1[2].xyxx) + v1[0].xyxx;
    r3.xy = asuint((fxo_shader_fxo_precise_871)).xy;
    r3.xy = asuint((asfloat((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(r3.xyxx))) ? 0xffffffffu : 0u))).xy;
    r2.w = (r3.yyyy & r3.xxxx).w;
    r2.xyz = asuint((asuint(asfloat(r2.wwww)) != 0u ? float4(0.0f, asfloat(2u), asfloat(1u), 0.0f) : asfloat(r2.xyzx))).xyz;
    precise float4 fxo_shader_fxo_precise_1236 = v6[asuint((asfloat(r2.yyyy)).x)].xyzx + v6[asuint((asfloat(r2.xxxx)).x)].xyzx;
    r3.xyz = asuint((fxo_shader_fxo_precise_1236)).xyz;
    precise float4 fxo_shader_fxo_precise_1400 = asfloat(r3.xyzx) * float4(0.5f, 0.5f, 0.5f, 0.0f);
    r3.xyz = asuint((fxo_shader_fxo_precise_1400)).xyz;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    precise float4 fxo_shader_fxo_precise_1573 = (-v1[asuint((asfloat(r2.zzzz)).x)].wwww) + v1[asuint((asfloat(r2.xxxx)).x)].wwww;
    r2.w = asuint((fxo_shader_fxo_precise_1573)).w;
    precise float4 fxo_shader_fxo_precise_1736 = (-v1[asuint((asfloat(r2.zzzz)).x)].wwww) + v1[asuint((asfloat(r2.yyyy)).x)].wwww;
    r2.z = asuint((fxo_shader_fxo_precise_1736)).z;
    precise float4 fxo_shader_fxo_precise_1899 = (-v6[asuint((asfloat(r2.yyyy)).x)].xyzx) + v6[asuint((asfloat(r2.xxxx)).x)].xyzx;
    r4.xyz = asuint((fxo_shader_fxo_precise_1899)).xyz;
    r2.x = asuint((min(abs(asfloat(r2.zzzz)), abs(asfloat(r2.wwww))))).x;
    precise float4 fxo_shader_fxo_precise_2140 = (-asfloat(r0.xyzw)) + asfloat(r1.xyzw);
    r5.xyzw = asuint((fxo_shader_fxo_precise_2140)).xyzw;
    precise float4 fxo_shader_fxo_precise_2267 = asfloat(r2.xxxx) / asfloat(r5.yyyy);
    r2.x = asuint((fxo_shader_fxo_precise_2267)).x;
    o7.w = (asfloat(r2.xxxx)).w;
    r2.y = asuint((dot(v4[0].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
    r2.z = asuint((dot(v5[0].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
    r4.xyzw = asuint((abs(asfloat(r2.yyzz)))).xyzw;
    precise float4 fxo_shader_fxo_precise_2612 = asfloat(r5.xxyy) * asfloat(r4.xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_2612)).xyzw;
    precise float4 fxo_shader_fxo_precise_2736 = asfloat(r4.xyzw) / asfloat(r5.zzww);
    r4.xyzw = asuint((fxo_shader_fxo_precise_2736)).xyzw;
    precise float4 fxo_shader_fxo_precise_2860 = asfloat(r0.zzww) + asfloat(r1.zzww);
    r6.xyzw = asuint((fxo_shader_fxo_precise_2860)).xyzw;
    precise float4 fxo_shader_fxo_precise_2984 = mad(asfloat(r6.xyzw), float4(0.5f, 0.5f, 0.5f, 0.5f), (-asfloat(r0.xxyy)));
    r6.xyzw = asuint((fxo_shader_fxo_precise_2984)).xyzw;
    precise float4 fxo_shader_fxo_precise_3147 = asfloat(r6.xyzw) / asfloat(r5.xxyy);
    r5.xyzw = asuint((fxo_shader_fxo_precise_3147)).xyzw;
    precise float4 fxo_shader_fxo_precise_3271 = mad(asfloat(r5.xyzw), float4(-1.0f, -1.0f, 1.0f, 1.0f), float4(0.0f, 1.0f, -1.0f, 0.0f));
    r5.xyzw = asuint((fxo_shader_fxo_precise_3271)).xyzw;
    precise float4 fxo_shader_fxo_precise_3445 = asfloat(r4.xyzw) * asfloat(r5.xyzw);
    r4.xyzw = asuint((fxo_shader_fxo_precise_3445)).xyzw;
    o8.xyzw = (asfloat(r4.xyzw)).xyzw;
    o9.xyzw = (v9[0].xyzw).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[1].xyzw).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[1].xyxx).xy;
    o3.xyz = (v3[1].xyzx).xyz;
    o4.xyz = (v4[1].xyzx).xyz;
    o5.xyz = (v5[1].xyzx).xyz;
    o6.xyzw = (v6[1].xyzw).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r2.xxxx)).w;
    o8.xyzw = (asfloat(r4.xyzw)).xyzw;
    o9.xyzw = (v9[1].xyzw).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[2].xyzw).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[2].xyxx).xy;
    o3.xyz = (v3[2].xyzx).xyz;
    o4.xyz = (v4[2].xyzx).xyz;
    o5.xyz = (v5[2].xyzx).xyz;
    o6.xyzw = (v6[2].xyzw).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r2.xxxx)).w;
    o8.xyzw = (asfloat(r4.xyzw)).xyzw;
    o9.xyzw = (v9[2].xyzw).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();
    return;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 1; >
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
            DepthAccess = READ;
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_enablePlatesSelfIlluminationMap, g_shGridQuality);
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

