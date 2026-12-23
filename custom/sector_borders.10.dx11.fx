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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer VTConstants
{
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
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale;
float4 g_sectorParams < int exposed = 1; string xName = "Near size (meters)"; string yName = "Far size (meters)"; string zName = "Length (meters)"; string wName = "Height (meters)"; >;
float4 g_tintColor < int exposed = 1; string name = "Tint color"; string control = "ColorPicker"; >;
float g_colorMultiplier < int exposed = 1; string name = "Color multiplier"; >;
float4 g_alphaParams < int exposed = 1; string xName = "Max alpha"; string yName = "Distance fade power"; string zName = "Root fade hard (m)"; string wName = "Root fade soft (m)"; >;
float4 g_borderParams < int exposed = 1; string xName = "Border height (m)"; string yName = "Far plane border height (m)"; >;
float4 g_borderColor < int exposed = 1; string name = "Border line color"; string control = "ColorPicker"; >;
float4 g_verticalLineParams < int exposed = 1; string xName = "Left line width (m)"; string yName = "Right line width (m)"; >;
float4 g_centerLineColor < int exposed = 1; string name = "Center/stripe line color"; string control = "ColorPicker"; >;
float4 g_farPlaneUV < int exposed = 1; string xyName = "UV scale (tiles per meter)"; string zwName = "Scroll speed (UV/s)"; string groupName = "Sector.Far Plane"; >;
float4 g_borderNoiseUV < int exposed = 1; string xyName = "Layer 1 UV scale"; string zwName = "Layer 1 scroll speed"; string groupName = "Sector.Border"; >;
float4 g_borderNoiseUV2 < int exposed = 1; string xyName = "Layer 2 UV scale"; string zwName = "Layer 2 scroll speed"; string groupName = "Sector.Border"; >;
float4 g_borderTextureColor < int exposed = 1; string name = "Border texture tint"; string control = "ColorPicker"; string groupName = "Sector.Border"; >;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];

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
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture2D g_farPlaneTex < int exposed = 1; string name = "Far plane texture"; string groupName = "Sector.Far Plane"; >;
Texture2D g_borderNoiseTex < int exposed = 1; string name = "Border texture"; string groupName = "Sector.Border"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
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

sampler g_lastFrameAvgLumMapSampler = sampler_state
{
    Texture = g_lastFrameAvgLumMap;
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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float texcoord3 : TEXCOORD3;
    float3 texcoord2 : TEXCOORD2;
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
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;
    v4.x = asfloat(input.sv_vertexid0);

    r0.x = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx.xy, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx.xy).xxxx)).x;
    r0.x = asuint((asfloat((asfloat(r0.xxxx) < (1e-06f).xxxx) ? 0xffffffffu : 0u))).x;
    r0.xy = asuint((asuint(asfloat(r0.xxxx)) != 0u ? float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xzxx : float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx)).xy;
    r0.z = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).z;
    r0.z = asuint((max(asfloat(r0.zzzz), (1e-12f).xxxx))).z;
    r0.z = asuint((rsqrt(asfloat(r0.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_655 = asfloat(r0.zzzz) * asfloat(r0.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_655)).xy;
    r0.z = asuint(((-asfloat(r0.xxxx)))).z;
    precise float4 fxo_shader_fxo_precise_817 = float4(g_sectorParams.x, g_sectorParams.y, g_sectorParams.z, g_sectorParams.w).xyxx + float4(0.01f, 0.01f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_817)).xy;
    precise float4 fxo_shader_fxo_precise_1012 = (-asfloat(r1.xxxx)) + asfloat(r1.yyyy);
    r0.w = asuint((fxo_shader_fxo_precise_1012)).w;
    precise float4 fxo_shader_fxo_precise_1133 = mad(v0.zzzz, asfloat(r0.wwww), asfloat(r1.xxxx));
    r0.w = asuint((fxo_shader_fxo_precise_1133)).w;
    precise float4 fxo_shader_fxo_precise_1264 = asfloat(r0.wwww) * v0.xxxx;
    r1.x = asuint((fxo_shader_fxo_precise_1264)).x;
    precise float4 fxo_shader_fxo_precise_1373 = v0.zzzz * float4(g_sectorParams.x, g_sectorParams.y, g_sectorParams.z, g_sectorParams.w).zzzz;
    r1.z = asuint((fxo_shader_fxo_precise_1373)).z;
    r2.z = asuint((dot(asfloat(r1.zxzz).xy, asfloat(r0.yzyy).xy).xxxx)).z;
    r2.x = asuint((dot(asfloat(r1.zxzz).xy, asfloat(r0.xyxx).xy).xxxx)).x;
    o3.xz = (asfloat(r1.xxzx)).xz;
    precise float4 fxo_shader_fxo_precise_1734 = v0.yyyy + (-0.5f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_1734)).x;
    precise float4 fxo_shader_fxo_precise_1837 = asfloat(r0.xxxx) * float4(g_sectorParams.x, g_sectorParams.y, g_sectorParams.z, g_sectorParams.w).wwww;
    r2.y = asuint((fxo_shader_fxo_precise_1837)).y;
    precise float4 fxo_shader_fxo_precise_2022 = asfloat(r2.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_2022)).xyz;
    o3.y = (asfloat(r2.yyyy)).y;
    precise float4 fxo_shader_fxo_precise_2232 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_2232)).xyzw;
    precise float4 fxo_shader_fxo_precise_2435 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2435)).xyzw;
    precise float4 fxo_shader_fxo_precise_2660 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_2660)).xyzw;
    o1.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_shader_fxo_precise_2922 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_2922).xyzw;
    o2.xy = (v2.xyxx).xy;
    o2.z = (v0.zzzz).z;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    output.texcoord3 = o2.z;
    output.texcoord2 = o3.xyz;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;
    v2.z = input.texcoord3;
    v3.xyz = input.texcoord2;

    r0.x = asuint((asfloat(((0.99999f).xxxx < v2.zzzz) ? 0xffffffffu : 0u))).x;
    r0.yz = asuint((max(v1.xxzx, float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxyx))).yz;
    r0.yz = asuint((min(asfloat(r0.yyzy), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzwz))).yz;
    precise float4 fxo_shader_fxo_precise_372 = asfloat(r0.yyzy) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxyx);
    r0.yz = asuint((fxo_shader_fxo_precise_372)).yz;
    precise float4 fxo_shader_fxo_precise_580 = asfloat(r0.yzyy) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_580)).xy;
    r1.xy = asuint((floor(asfloat(r1.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_831 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw;
    r1.zw = asuint((fxo_shader_fxo_precise_831)).zw;
    precise float4 fxo_shader_fxo_precise_1042 = asfloat(r1.zzzw) + float4(0.0f, 0.0f, -1.0f, -1.0f);
    r1.zw = asuint((fxo_shader_fxo_precise_1042)).zw;
    r1.xy = asuint((max(asfloat(r1.xyxx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
    r1.xy = asuint((min(asfloat(r1.zwzz), asfloat(r1.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_1317 = mad(asfloat(r0.yyzy), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxyx, (-asfloat(r1.xxyx)));
    r0.yz = asuint((fxo_shader_fxo_precise_1317)).yz;
    precise float4 fxo_shader_fxo_precise_1545 = asfloat(r1.xyxx) + float4(0.5f, 0.5f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_1545)).xy;
    precise float4 fxo_shader_fxo_precise_1679 = asfloat(r1.xyxx) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz;
    r1.xy = asuint((fxo_shader_fxo_precise_1679)).xy;
    r0.w = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yzwx)).w;
    precise float4 fxo_shader_fxo_precise_1994 = asfloat(r0.wwww) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
    r1.x = asuint((fxo_shader_fxo_precise_1994)).x;
    r1.y = asuint((floor(asfloat(r1.xxxx)))).y;
    precise float4 fxo_shader_fxo_precise_2243 = asfloat(r1.yyyy) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz;
    r1.z = asuint((fxo_shader_fxo_precise_2243)).z;
    precise float4 fxo_shader_fxo_precise_2444 = asfloat(r0.wwww) + (-asfloat(r1.zzzz));
    r0.w = asuint((fxo_shader_fxo_precise_2444)).w;
    r1.x = asuint((floor(asfloat(r0.wwww)))).x;
    precise float4 fxo_shader_fxo_precise_2613 = mad(asfloat(r1.xxxy), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
    r1.zw = asuint((fxo_shader_fxo_precise_2613)).zw;
    precise float4 fxo_shader_fxo_precise_2913 = asfloat(r1.xyzw) + float4(1.0f, 1.0f, 0.5f, 0.5f);
    r1.xyzw = asuint((fxo_shader_fxo_precise_2913)).xyzw;
    precise float4 fxo_shader_fxo_precise_3051 = asfloat(r1.zzzw) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy;
    r1.zw = asuint((fxo_shader_fxo_precise_3051)).zw;
    precise float4 fxo_shader_fxo_precise_3250 = mad(asfloat(r1.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
    r1.xy = asuint((fxo_shader_fxo_precise_3250)).xy;
    precise float4 fxo_shader_fxo_precise_3553 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_3553)).xy;
    precise float4 fxo_shader_fxo_precise_3687 = mad(asfloat(r1.xyxx), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(r1.zwzz)));
    r1.xy = asuint((fxo_shader_fxo_precise_3687)).xy;
    precise float4 fxo_shader_fxo_precise_3911 = mad(asfloat(r0.yyzy), asfloat(r1.xxyx), asfloat(r1.zzwz));
    r0.yz = asuint((fxo_shader_fxo_precise_3911)).yz;
    r0.y = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(r0.yzyy).xy, 0.0f, (0.0f).xxxx.x)).yxzw)).y;
    r0.z = asuint((asuint(asfloat(r0.xxxx)) != 0u ? float4(g_borderParams.x, g_borderParams.y, g_borderParams.z, g_borderParams.w).yyyy : float4(g_borderParams.x, g_borderParams.y, g_borderParams.z, g_borderParams.w).xxxx)).z;
    precise float4 fxo_shader_fxo_precise_4389 = (-asfloat(r0.yyyy)) + v1.yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_4389)).y;
    precise float4 fxo_shader_fxo_precise_4501 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_4501)).y;
    precise float4 fxo_shader_fxo_precise_4629 = asfloat(r0.yyyy) + (-1.0f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_4629)).y;
    precise float4 fxo_shader_fxo_precise_4742 = mad(asfloat(r0.yyyy), (2.0f).xxxx, (3.0f).xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_4742)).z;
    precise float4 fxo_shader_fxo_precise_4872 = asfloat(r0.yyyy) * asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_4872)).y;
    precise float4 fxo_shader_fxo_precise_4990 = asfloat(r0.yyyy) * asfloat(r0.zzzz);
    r0.y = asuint((fxo_shader_fxo_precise_4990)).y;
    r0.z = asuint((dot(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx.xy, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xzxx.xy).xxxx)).z;
    r0.z = asuint((asfloat((asfloat(r0.zzzz) < (1e-06f).xxxx) ? 0xffffffffu : 0u))).z;
    r0.zw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxz : float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxz)).zw;
    r1.x = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r0.zwzz).xy).xxxx)).x;
    r1.x = asuint((max(asfloat(r1.xxxx), (1e-12f).xxxx))).x;
    r1.x = asuint((rsqrt(asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_5765 = asfloat(r0.zwzz) * asfloat(r1.xxxx);
    r1.xy = asuint((fxo_shader_fxo_precise_5765)).xy;
    precise float4 fxo_shader_fxo_precise_5885 = v1.xxxz + (-float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xxxz);
    r0.zw = asuint((fxo_shader_fxo_precise_5885)).zw;
    r1.z = asuint(((-asfloat(r1.xxxx)))).z;
    r1.x = asuint((dot(asfloat(r0.zwzz).xy, asfloat(r1.yzyy).xy).xxxx)).x;
    r1.y = asuint((v1.yyyy)).y;
    precise float4 fxo_shader_fxo_precise_6205 = float4(g_farPlaneUV.x, g_farPlaneUV.y, g_farPlaneUV.z, g_farPlaneUV.w).zzzw * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r0.zw = asuint((fxo_shader_fxo_precise_6205)).zw;
    precise float4 fxo_shader_fxo_precise_6419 = mad(asfloat(r1.xxxy), float4(g_farPlaneUV.x, g_farPlaneUV.y, g_farPlaneUV.z, g_farPlaneUV.w).xxxy, asfloat(r0.zzzw));
    r0.zw = asuint((fxo_shader_fxo_precise_6419)).zw;
    r1.xyzw = asuint((g_farPlaneTex.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_6733 = float4(g_borderNoiseUV.x, g_borderNoiseUV.y, g_borderNoiseUV.z, g_borderNoiseUV.w).zzzw * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r0.zw = asuint((fxo_shader_fxo_precise_6733)).zw;
    precise float4 fxo_shader_fxo_precise_6959 = mad(v3.zzzy, float4(g_borderNoiseUV.x, g_borderNoiseUV.y, g_borderNoiseUV.z, g_borderNoiseUV.w).xxxy, asfloat(r0.zzzw));
    r0.zw = asuint((fxo_shader_fxo_precise_6959)).zw;
    precise float4 fxo_shader_fxo_precise_7163 = float4(g_borderNoiseUV2.x, g_borderNoiseUV2.y, g_borderNoiseUV2.z, g_borderNoiseUV2.w).zwzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
    r2.xy = asuint((fxo_shader_fxo_precise_7163)).xy;
    precise float4 fxo_shader_fxo_precise_7393 = mad(v3.zyzz, float4(g_borderNoiseUV2.x, g_borderNoiseUV2.y, g_borderNoiseUV2.z, g_borderNoiseUV2.w).xyxx, asfloat(r2.xyxx));
    r2.xy = asuint((fxo_shader_fxo_precise_7393)).xy;
    r0.z = asuint((g_borderNoiseTex.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.zwzz).xy).yzxw)).z;
    r0.w = asuint((g_borderNoiseTex.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r2.xyxx).xy).yzwx)).w;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        precise float4 fxo_shader_fxo_precise_7867 = asfloat(r1.xyzw) * float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_7867)).xyzw;
        r3.xy = asuint((max(float4(g_verticalLineParams.x, g_verticalLineParams.y, g_verticalLineParams.z, g_verticalLineParams.w).xyxx, float4(0.0f, 0.0f, 0.0f, 0.0f)))).xy;
        precise float4 fxo_shader_fxo_precise_8229 = mad(float4(g_sectorParams.x, g_sectorParams.y, g_sectorParams.z, g_sectorParams.w).yyyy, (0.5f).xxxx, v3.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_8229)).x;
        precise float4 fxo_shader_fxo_precise_8430 = mad(float4(g_sectorParams.x, g_sectorParams.y, g_sectorParams.z, g_sectorParams.w).yyyy, (0.5f).xxxx, (-v3.xxxx));
        r3.z = asuint((fxo_shader_fxo_precise_8430)).z;
        r3.w = asuint((ddx_coarse(v3.xxxx))).w;
        r4.x = asuint((ddy_coarse(v3.xxxx))).x;
        precise float4 fxo_shader_fxo_precise_8730 = abs(asfloat(r3.wwww)) + abs(asfloat(r4.xxxx));
        r3.w = asuint((fxo_shader_fxo_precise_8730)).w;
        r3.w = asuint((max(asfloat(r3.wwww), (1e-04f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_8929 = (-asfloat(r3.xxxx)) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_8929)).x;
        precise float4 fxo_shader_fxo_precise_9058 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.wwww);
        r3.x = asuint((fxo_shader_fxo_precise_9058)).x;
        precise float4 fxo_shader_fxo_precise_9198 = saturate(asfloat(r0.xxxx) * asfloat(r3.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_9198)).x;
        precise float4 fxo_shader_fxo_precise_9334 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_9334)).w;
        precise float4 fxo_shader_fxo_precise_9472 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_9472)).x;
        precise float4 fxo_shader_fxo_precise_9598 = mad((-asfloat(r3.wwww)), asfloat(r0.xxxx), (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_9598)).x;
        precise float4 fxo_shader_fxo_precise_9744 = (-asfloat(r3.yyyy)) + asfloat(r3.zzzz);
        r3.y = asuint((fxo_shader_fxo_precise_9744)).y;
        precise float4 fxo_shader_fxo_precise_9873 = saturate(asfloat(r3.xxxx) * asfloat(r3.yyyy));
        r3.x = asuint((fxo_shader_fxo_precise_9873)).x;
        precise float4 fxo_shader_fxo_precise_10009 = mad(asfloat(r3.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_10009)).y;
        precise float4 fxo_shader_fxo_precise_10149 = asfloat(r3.xxxx) * asfloat(r3.xxxx);
        r3.x = asuint((fxo_shader_fxo_precise_10149)).x;
        precise float4 fxo_shader_fxo_precise_10277 = mad((-asfloat(r3.yyyy)), asfloat(r3.xxxx), asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_10277)).x;
        precise float4 fxo_shader_fxo_precise_10430 = saturate(asfloat(r0.xxxx) + (1.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_10430)).x;
        precise float4 fxo_shader_fxo_precise_10563 = asfloat(r0.xxxx) * float4(g_borderColor.x, g_borderColor.y, g_borderColor.z, g_borderColor.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_10563)).x;
        precise float4 fxo_shader_fxo_precise_10754 = mad((-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzw), asfloat(r1.xyzw), float4(g_borderColor.x, g_borderColor.y, g_borderColor.z, g_borderColor.w).xyzw);
        r1.xyzw = asuint((fxo_shader_fxo_precise_10754)).xyzw;
        precise float4 fxo_shader_fxo_precise_11031 = mad(asfloat(r0.xxxx), asfloat(r1.xyzw), asfloat(r2.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_11031)).xyzw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_11204 = asfloat(r0.wwww) + asfloat(r0.zzzz);
        r0.x = asuint((fxo_shader_fxo_precise_11204)).x;
        precise float4 fxo_shader_fxo_precise_11332 = saturate(asfloat(r0.xxxx) * (0.5f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_11332)).x;
        precise float4 fxo_shader_fxo_precise_11465 = (-float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx) + float4(g_borderTextureColor.x, g_borderTextureColor.y, g_borderTextureColor.z, g_borderTextureColor.w).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_11465)).xyz;
        precise float4 fxo_shader_fxo_precise_11746 = mad(asfloat(r0.xxxx), asfloat(r2.xyzx), float4(g_tintColor.x, g_tintColor.y, g_tintColor.z, g_tintColor.w).xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_11746)).xyz;
        precise float4 fxo_shader_fxo_precise_11955 = asfloat(r0.xxxx) * float4(g_borderTextureColor.x, g_borderTextureColor.y, g_borderTextureColor.z, g_borderTextureColor.w).wwww;
        r1.w = asuint((fxo_shader_fxo_precise_11955)).w;
    }
    r0.xz = asuint((max(float4(g_alphaParams.x, g_alphaParams.y, g_alphaParams.z, g_alphaParams.w).zzwz, float4(0.0f, 0.0f, 1e-04f, 0.0f)))).xz;
    precise float4 fxo_shader_fxo_precise_12323 = (-asfloat(r0.xxxx)) + v3.zzzz;
    r0.x = asuint((fxo_shader_fxo_precise_12323)).x;
    precise float4 fxo_shader_fxo_precise_12437 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
    r0.z = asuint((fxo_shader_fxo_precise_12437)).z;
    precise float4 fxo_shader_fxo_precise_12571 = saturate(asfloat(r0.zzzz) * asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_12571)).x;
    precise float4 fxo_shader_fxo_precise_12701 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (3.0f).xxxx);
    r0.z = asuint((fxo_shader_fxo_precise_12701)).z;
    precise float4 fxo_shader_fxo_precise_12833 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_12833)).x;
    precise float4 fxo_shader_fxo_precise_12953 = asfloat(r0.xxxx) * asfloat(r0.zzzz);
    r0.x = asuint((fxo_shader_fxo_precise_12953)).x;
    precise float4 fxo_shader_fxo_precise_13073 = asfloat(r1.xyzx) * float4(g_colorMultiplier, 0.0f, 0.0f, 0.0f).xxxx;
    r1.xyz = asuint((fxo_shader_fxo_precise_13073)).xyz;
    r0.z = asuint((tex2D(g_lastFrameAvgLumMapSampler, float4(0.0f, 0.0f, 0.0f, 0.0f).xy).yzxw)).z;
    r0.z = asuint((max(asfloat(r0.zzzz), (0.02f).xxxx))).z;
    r0.z = asuint((min(asfloat(r0.zzzz), (50.0f).xxxx))).z;
    precise float4 fxo_shader_fxo_precise_13446 = asfloat(r0.zzzz) * asfloat(r1.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_13446).xyz;
    precise float4 fxo_shader_fxo_precise_13562 = asfloat(r0.yyyy) * asfloat(r1.wwww);
    r0.y = asuint((fxo_shader_fxo_precise_13562)).y;
    precise float4 fxo_shader_fxo_precise_13682 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
    o0.w = (fxo_shader_fxo_precise_13682).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

