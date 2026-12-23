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

struct LokiMeshInstance
{
    float4 mulColor;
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
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
int g_textureSlices;
LokiMeshInstance g_debugMeshInstancingStream[16];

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
selection bool g_useWireframe = false : [true, false];
selection bool g_zTestDisable = false : [true, false];
selection bool g_zWriteEnable = true : [true, false];
selection bool g_doubleSided = false : [true, false];
selection int g_blendMode = 0 : [0, 1, 2, 3, 4, 5, 6];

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
Texture2D colorTexture;
Texture3D colorTexture3D;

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
sampler colorTextureSampler = sampler_state
{
    Texture = colorTexture;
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
    float4 color0 : COLOR0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.position0;
    v1.xyzw = input.color0;
    v2.xy = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    precise float4 fxo_shader_fxo_precise_188 = mad(v0.xxxx, float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_188)).xyzw;
    precise float4 fxo_shader_fxo_precise_402 = mad(v0.zzzz, float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r0.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_402)).xyzw;
    precise float4 fxo_shader_fxo_precise_616 = mad(v0.wwww, float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw, asfloat(r0.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_616).xyzw;
    o1.xy = (v2.xyxx).xy;
    o2.xyzw = (v1.xyzw).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.color0 = o2.xyzw;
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

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;
    v2.xyzw = input.color0;

    r0.x = asuint((asfloat((asint((asfloat(1u)).xxxx) < asint(float4(asfloat(g_textureSlices), 0.0f, 0.0f, 0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.x = asuint((float4(asint(asuint(float4(asfloat(g_textureSlices), 0.0f, 0.0f, 0.0f).xxxx))))).x;
        precise float4 fxo_shader_fxo_precise_290 = asfloat(r0.xxxx) * v1.xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_290)).x;
        r0.x = asuint((frac(asfloat(r0.xxxx)))).x;
        r0.yz = asuint((v1.yyxy)).yz;
        r0.xyzw = asuint((colorTexture3D.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_616 = asfloat(r0.xyzw) * v2.xyzw;
        o0.xyzw = (fxo_shader_fxo_precise_616).xyzw;
        output.sv_target0 = o0.xyzw;
        return output;
    }
    else {
        r0.xyzw = asuint((tex2D(colorTextureSampler, v1.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_874 = asfloat(r0.xyzw) * v2.xyzw;
        o0.xyzw = (fxo_shader_fxo_precise_874).xyzw;
        output.sv_target0 = o0.xyzw;
        return output;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.position0;
    v1.xyzw = input.color0;
    v2.xy = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    precise float4 fxo_shader_fxo_precise_148 = mad(asfloat(r0.xyxx), float4(2.0f, -2.0f, 0.0f, 0.0f), float4(-1.0f, 1.0f, 0.0f, 0.0f));
    o0.xy = (fxo_shader_fxo_precise_148).xy;
    precise float4 fxo_shader_fxo_precise_300 = (-v0.zzzz) + (1.0f).xxxx;
    o0.z = (fxo_shader_fxo_precise_300).z;
    o0.w = ((1.0f).xxxx).w;
    o1.xy = (v2.xyxx).xy;
    o2.xyzw = (v1.xyzw).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.color0 = o2.xyzw;
    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    float4 fxo_shader_fxo_cb_0[90];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u));
    fxo_shader_fxo_cb_0[1] = float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]);
    fxo_shader_fxo_cb_0[2] = float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]);
    fxo_shader_fxo_cb_0[3] = float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]);
    fxo_shader_fxo_cb_0[4] = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]);
    fxo_shader_fxo_cb_0[5] = float4(g_prevWorld[0][0], g_prevWorld[0][1], g_prevWorld[0][2], g_prevWorld[0][3]);
    fxo_shader_fxo_cb_0[6] = float4(g_prevWorld[1][0], g_prevWorld[1][1], g_prevWorld[1][2], g_prevWorld[1][3]);
    fxo_shader_fxo_cb_0[7] = float4(g_prevWorld[2][0], g_prevWorld[2][1], g_prevWorld[2][2], g_prevWorld[2][3]);
    fxo_shader_fxo_cb_0[8] = float4(g_prevWorld[3][0], g_prevWorld[3][1], g_prevWorld[3][2], g_prevWorld[3][3]);
    fxo_shader_fxo_cb_0[9] = float4(g_instancingStream[0][0][0], g_instancingStream[0][0][1], g_instancingStream[0][0][2], g_instancingStream[0][0][3]);
    fxo_shader_fxo_cb_0[10] = float4(g_instancingStream[0][1][0], g_instancingStream[0][1][1], g_instancingStream[0][1][2], g_instancingStream[0][1][3]);
    fxo_shader_fxo_cb_0[11] = float4(g_instancingStream[0][2][0], g_instancingStream[0][2][1], g_instancingStream[0][2][2], g_instancingStream[0][2][3]);
    fxo_shader_fxo_cb_0[12] = float4(g_instancingStream[0][3][0], g_instancingStream[0][3][1], g_instancingStream[0][3][2], g_instancingStream[0][3][3]);
    fxo_shader_fxo_cb_0[13] = float4(g_instancingStream[1][0][0], g_instancingStream[1][0][1], g_instancingStream[1][0][2], g_instancingStream[1][0][3]);
    fxo_shader_fxo_cb_0[14] = float4(g_instancingStream[1][1][0], g_instancingStream[1][1][1], g_instancingStream[1][1][2], g_instancingStream[1][1][3]);
    fxo_shader_fxo_cb_0[15] = float4(g_instancingStream[1][2][0], g_instancingStream[1][2][1], g_instancingStream[1][2][2], g_instancingStream[1][2][3]);
    fxo_shader_fxo_cb_0[16] = float4(g_instancingStream[1][3][0], g_instancingStream[1][3][1], g_instancingStream[1][3][2], g_instancingStream[1][3][3]);
    fxo_shader_fxo_cb_0[17] = float4(g_instancingStream[2][0][0], g_instancingStream[2][0][1], g_instancingStream[2][0][2], g_instancingStream[2][0][3]);
    fxo_shader_fxo_cb_0[18] = float4(g_instancingStream[2][1][0], g_instancingStream[2][1][1], g_instancingStream[2][1][2], g_instancingStream[2][1][3]);
    fxo_shader_fxo_cb_0[19] = float4(g_instancingStream[2][2][0], g_instancingStream[2][2][1], g_instancingStream[2][2][2], g_instancingStream[2][2][3]);
    fxo_shader_fxo_cb_0[20] = float4(g_instancingStream[2][3][0], g_instancingStream[2][3][1], g_instancingStream[2][3][2], g_instancingStream[2][3][3]);
    fxo_shader_fxo_cb_0[21] = float4(g_instancingStream[3][0][0], g_instancingStream[3][0][1], g_instancingStream[3][0][2], g_instancingStream[3][0][3]);
    fxo_shader_fxo_cb_0[22] = float4(g_instancingStream[3][1][0], g_instancingStream[3][1][1], g_instancingStream[3][1][2], g_instancingStream[3][1][3]);
    fxo_shader_fxo_cb_0[23] = float4(g_instancingStream[3][2][0], g_instancingStream[3][2][1], g_instancingStream[3][2][2], g_instancingStream[3][2][3]);
    fxo_shader_fxo_cb_0[24] = float4(g_instancingStream[3][3][0], g_instancingStream[3][3][1], g_instancingStream[3][3][2], g_instancingStream[3][3][3]);
    fxo_shader_fxo_cb_0[25] = float4(g_instancingStream[4][0][0], g_instancingStream[4][0][1], g_instancingStream[4][0][2], g_instancingStream[4][0][3]);
    fxo_shader_fxo_cb_0[26] = float4(g_instancingStream[4][1][0], g_instancingStream[4][1][1], g_instancingStream[4][1][2], g_instancingStream[4][1][3]);
    fxo_shader_fxo_cb_0[27] = float4(g_instancingStream[4][2][0], g_instancingStream[4][2][1], g_instancingStream[4][2][2], g_instancingStream[4][2][3]);
    fxo_shader_fxo_cb_0[28] = float4(g_instancingStream[4][3][0], g_instancingStream[4][3][1], g_instancingStream[4][3][2], g_instancingStream[4][3][3]);
    fxo_shader_fxo_cb_0[29] = float4(g_instancingStream[5][0][0], g_instancingStream[5][0][1], g_instancingStream[5][0][2], g_instancingStream[5][0][3]);
    fxo_shader_fxo_cb_0[30] = float4(g_instancingStream[5][1][0], g_instancingStream[5][1][1], g_instancingStream[5][1][2], g_instancingStream[5][1][3]);
    fxo_shader_fxo_cb_0[31] = float4(g_instancingStream[5][2][0], g_instancingStream[5][2][1], g_instancingStream[5][2][2], g_instancingStream[5][2][3]);
    fxo_shader_fxo_cb_0[32] = float4(g_instancingStream[5][3][0], g_instancingStream[5][3][1], g_instancingStream[5][3][2], g_instancingStream[5][3][3]);
    fxo_shader_fxo_cb_0[33] = float4(g_instancingStream[6][0][0], g_instancingStream[6][0][1], g_instancingStream[6][0][2], g_instancingStream[6][0][3]);
    fxo_shader_fxo_cb_0[34] = float4(g_instancingStream[6][1][0], g_instancingStream[6][1][1], g_instancingStream[6][1][2], g_instancingStream[6][1][3]);
    fxo_shader_fxo_cb_0[35] = float4(g_instancingStream[6][2][0], g_instancingStream[6][2][1], g_instancingStream[6][2][2], g_instancingStream[6][2][3]);
    fxo_shader_fxo_cb_0[36] = float4(g_instancingStream[6][3][0], g_instancingStream[6][3][1], g_instancingStream[6][3][2], g_instancingStream[6][3][3]);
    fxo_shader_fxo_cb_0[37] = float4(g_instancingStream[7][0][0], g_instancingStream[7][0][1], g_instancingStream[7][0][2], g_instancingStream[7][0][3]);
    fxo_shader_fxo_cb_0[38] = float4(g_instancingStream[7][1][0], g_instancingStream[7][1][1], g_instancingStream[7][1][2], g_instancingStream[7][1][3]);
    fxo_shader_fxo_cb_0[39] = float4(g_instancingStream[7][2][0], g_instancingStream[7][2][1], g_instancingStream[7][2][2], g_instancingStream[7][2][3]);
    fxo_shader_fxo_cb_0[40] = float4(g_instancingStream[7][3][0], g_instancingStream[7][3][1], g_instancingStream[7][3][2], g_instancingStream[7][3][3]);
    fxo_shader_fxo_cb_0[41] = float4(g_instancingStream[8][0][0], g_instancingStream[8][0][1], g_instancingStream[8][0][2], g_instancingStream[8][0][3]);
    fxo_shader_fxo_cb_0[42] = float4(g_instancingStream[8][1][0], g_instancingStream[8][1][1], g_instancingStream[8][1][2], g_instancingStream[8][1][3]);
    fxo_shader_fxo_cb_0[43] = float4(g_instancingStream[8][2][0], g_instancingStream[8][2][1], g_instancingStream[8][2][2], g_instancingStream[8][2][3]);
    fxo_shader_fxo_cb_0[44] = float4(g_instancingStream[8][3][0], g_instancingStream[8][3][1], g_instancingStream[8][3][2], g_instancingStream[8][3][3]);
    fxo_shader_fxo_cb_0[45] = float4(g_instancingStream[9][0][0], g_instancingStream[9][0][1], g_instancingStream[9][0][2], g_instancingStream[9][0][3]);
    fxo_shader_fxo_cb_0[46] = float4(g_instancingStream[9][1][0], g_instancingStream[9][1][1], g_instancingStream[9][1][2], g_instancingStream[9][1][3]);
    fxo_shader_fxo_cb_0[47] = float4(g_instancingStream[9][2][0], g_instancingStream[9][2][1], g_instancingStream[9][2][2], g_instancingStream[9][2][3]);
    fxo_shader_fxo_cb_0[48] = float4(g_instancingStream[9][3][0], g_instancingStream[9][3][1], g_instancingStream[9][3][2], g_instancingStream[9][3][3]);
    fxo_shader_fxo_cb_0[49] = float4(g_instancingStream[10][0][0], g_instancingStream[10][0][1], g_instancingStream[10][0][2], g_instancingStream[10][0][3]);
    fxo_shader_fxo_cb_0[50] = float4(g_instancingStream[10][1][0], g_instancingStream[10][1][1], g_instancingStream[10][1][2], g_instancingStream[10][1][3]);
    fxo_shader_fxo_cb_0[51] = float4(g_instancingStream[10][2][0], g_instancingStream[10][2][1], g_instancingStream[10][2][2], g_instancingStream[10][2][3]);
    fxo_shader_fxo_cb_0[52] = float4(g_instancingStream[10][3][0], g_instancingStream[10][3][1], g_instancingStream[10][3][2], g_instancingStream[10][3][3]);
    fxo_shader_fxo_cb_0[53] = float4(g_instancingStream[11][0][0], g_instancingStream[11][0][1], g_instancingStream[11][0][2], g_instancingStream[11][0][3]);
    fxo_shader_fxo_cb_0[54] = float4(g_instancingStream[11][1][0], g_instancingStream[11][1][1], g_instancingStream[11][1][2], g_instancingStream[11][1][3]);
    fxo_shader_fxo_cb_0[55] = float4(g_instancingStream[11][2][0], g_instancingStream[11][2][1], g_instancingStream[11][2][2], g_instancingStream[11][2][3]);
    fxo_shader_fxo_cb_0[56] = float4(g_instancingStream[11][3][0], g_instancingStream[11][3][1], g_instancingStream[11][3][2], g_instancingStream[11][3][3]);
    fxo_shader_fxo_cb_0[57] = float4(g_instancingStream[12][0][0], g_instancingStream[12][0][1], g_instancingStream[12][0][2], g_instancingStream[12][0][3]);
    fxo_shader_fxo_cb_0[58] = float4(g_instancingStream[12][1][0], g_instancingStream[12][1][1], g_instancingStream[12][1][2], g_instancingStream[12][1][3]);
    fxo_shader_fxo_cb_0[59] = float4(g_instancingStream[12][2][0], g_instancingStream[12][2][1], g_instancingStream[12][2][2], g_instancingStream[12][2][3]);
    fxo_shader_fxo_cb_0[60] = float4(g_instancingStream[12][3][0], g_instancingStream[12][3][1], g_instancingStream[12][3][2], g_instancingStream[12][3][3]);
    fxo_shader_fxo_cb_0[61] = float4(g_instancingStream[13][0][0], g_instancingStream[13][0][1], g_instancingStream[13][0][2], g_instancingStream[13][0][3]);
    fxo_shader_fxo_cb_0[62] = float4(g_instancingStream[13][1][0], g_instancingStream[13][1][1], g_instancingStream[13][1][2], g_instancingStream[13][1][3]);
    fxo_shader_fxo_cb_0[63] = float4(g_instancingStream[13][2][0], g_instancingStream[13][2][1], g_instancingStream[13][2][2], g_instancingStream[13][2][3]);
    fxo_shader_fxo_cb_0[64] = float4(g_instancingStream[13][3][0], g_instancingStream[13][3][1], g_instancingStream[13][3][2], g_instancingStream[13][3][3]);
    fxo_shader_fxo_cb_0[65] = float4(g_instancingStream[14][0][0], g_instancingStream[14][0][1], g_instancingStream[14][0][2], g_instancingStream[14][0][3]);
    fxo_shader_fxo_cb_0[66] = float4(g_instancingStream[14][1][0], g_instancingStream[14][1][1], g_instancingStream[14][1][2], g_instancingStream[14][1][3]);
    fxo_shader_fxo_cb_0[67] = float4(g_instancingStream[14][2][0], g_instancingStream[14][2][1], g_instancingStream[14][2][2], g_instancingStream[14][2][3]);
    fxo_shader_fxo_cb_0[68] = float4(g_instancingStream[14][3][0], g_instancingStream[14][3][1], g_instancingStream[14][3][2], g_instancingStream[14][3][3]);
    fxo_shader_fxo_cb_0[69] = float4(g_instancingStream[15][0][0], g_instancingStream[15][0][1], g_instancingStream[15][0][2], g_instancingStream[15][0][3]);
    fxo_shader_fxo_cb_0[70] = float4(g_instancingStream[15][1][0], g_instancingStream[15][1][1], g_instancingStream[15][1][2], g_instancingStream[15][1][3]);
    fxo_shader_fxo_cb_0[71] = float4(g_instancingStream[15][2][0], g_instancingStream[15][2][1], g_instancingStream[15][2][2], g_instancingStream[15][2][3]);
    fxo_shader_fxo_cb_0[72] = float4(g_instancingStream[15][3][0], g_instancingStream[15][3][1], g_instancingStream[15][3][2], g_instancingStream[15][3][3]);
    fxo_shader_fxo_cb_0[73] = float4(asfloat(g_textureSlices), 0.0f, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[74] = float4(g_debugMeshInstancingStream[0].mulColor.x, g_debugMeshInstancingStream[0].mulColor.y, g_debugMeshInstancingStream[0].mulColor.z, g_debugMeshInstancingStream[0].mulColor.w);
    fxo_shader_fxo_cb_0[75] = float4(g_debugMeshInstancingStream[1].mulColor.x, g_debugMeshInstancingStream[1].mulColor.y, g_debugMeshInstancingStream[1].mulColor.z, g_debugMeshInstancingStream[1].mulColor.w);
    fxo_shader_fxo_cb_0[76] = float4(g_debugMeshInstancingStream[2].mulColor.x, g_debugMeshInstancingStream[2].mulColor.y, g_debugMeshInstancingStream[2].mulColor.z, g_debugMeshInstancingStream[2].mulColor.w);
    fxo_shader_fxo_cb_0[77] = float4(g_debugMeshInstancingStream[3].mulColor.x, g_debugMeshInstancingStream[3].mulColor.y, g_debugMeshInstancingStream[3].mulColor.z, g_debugMeshInstancingStream[3].mulColor.w);
    fxo_shader_fxo_cb_0[78] = float4(g_debugMeshInstancingStream[4].mulColor.x, g_debugMeshInstancingStream[4].mulColor.y, g_debugMeshInstancingStream[4].mulColor.z, g_debugMeshInstancingStream[4].mulColor.w);
    fxo_shader_fxo_cb_0[79] = float4(g_debugMeshInstancingStream[5].mulColor.x, g_debugMeshInstancingStream[5].mulColor.y, g_debugMeshInstancingStream[5].mulColor.z, g_debugMeshInstancingStream[5].mulColor.w);
    fxo_shader_fxo_cb_0[80] = float4(g_debugMeshInstancingStream[6].mulColor.x, g_debugMeshInstancingStream[6].mulColor.y, g_debugMeshInstancingStream[6].mulColor.z, g_debugMeshInstancingStream[6].mulColor.w);
    fxo_shader_fxo_cb_0[81] = float4(g_debugMeshInstancingStream[7].mulColor.x, g_debugMeshInstancingStream[7].mulColor.y, g_debugMeshInstancingStream[7].mulColor.z, g_debugMeshInstancingStream[7].mulColor.w);
    fxo_shader_fxo_cb_0[82] = float4(g_debugMeshInstancingStream[8].mulColor.x, g_debugMeshInstancingStream[8].mulColor.y, g_debugMeshInstancingStream[8].mulColor.z, g_debugMeshInstancingStream[8].mulColor.w);
    fxo_shader_fxo_cb_0[83] = float4(g_debugMeshInstancingStream[9].mulColor.x, g_debugMeshInstancingStream[9].mulColor.y, g_debugMeshInstancingStream[9].mulColor.z, g_debugMeshInstancingStream[9].mulColor.w);
    fxo_shader_fxo_cb_0[84] = float4(g_debugMeshInstancingStream[10].mulColor.x, g_debugMeshInstancingStream[10].mulColor.y, g_debugMeshInstancingStream[10].mulColor.z, g_debugMeshInstancingStream[10].mulColor.w);
    fxo_shader_fxo_cb_0[85] = float4(g_debugMeshInstancingStream[11].mulColor.x, g_debugMeshInstancingStream[11].mulColor.y, g_debugMeshInstancingStream[11].mulColor.z, g_debugMeshInstancingStream[11].mulColor.w);
    fxo_shader_fxo_cb_0[86] = float4(g_debugMeshInstancingStream[12].mulColor.x, g_debugMeshInstancingStream[12].mulColor.y, g_debugMeshInstancingStream[12].mulColor.z, g_debugMeshInstancingStream[12].mulColor.w);
    fxo_shader_fxo_cb_0[87] = float4(g_debugMeshInstancingStream[13].mulColor.x, g_debugMeshInstancingStream[13].mulColor.y, g_debugMeshInstancingStream[13].mulColor.z, g_debugMeshInstancingStream[13].mulColor.w);
    fxo_shader_fxo_cb_0[88] = float4(g_debugMeshInstancingStream[14].mulColor.x, g_debugMeshInstancingStream[14].mulColor.y, g_debugMeshInstancingStream[14].mulColor.z, g_debugMeshInstancingStream[14].mulColor.w);
    fxo_shader_fxo_cb_0[89] = float4(g_debugMeshInstancingStream[15].mulColor.x, g_debugMeshInstancingStream[15].mulColor.y, g_debugMeshInstancingStream[15].mulColor.z, g_debugMeshInstancingStream[15].mulColor.w);

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xyzw = input.color0;
    v3.xy = input.texcoord0;
    v4.x = input.texcoord4;

    r0.x = asuint((asfloat(uint4(v4.xxxx)))).x;
    r0.y = (r0.xxxx << ((2u).xxxx & 31u)).y;
    precise float4 fxo_shader_fxo_precise_93 = v2.xyzw * fxo_shader_fxo_cb_0[(74 + asuint((asfloat(r0.xxxx)).x))].xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_93)).xyzw;
    r0.x = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.yyyy)).x))].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_344 = asfloat(r0.xxxx) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
    r2.xyzw = asuint((fxo_shader_fxo_precise_344)).xyzw;
    r0.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.yyyy)).x))].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_649 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_649)).xyzw;
    r0.x = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.yyyy)).x))].xyzw.xyzw, v0.xyzw.xyzw).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_977 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
    r2.xyzw = asuint((fxo_shader_fxo_precise_977)).xyzw;
    r3.w = asuint(((1.0f).xxxx)).w;
    r3.xyz = asuint((fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].xyzx)).xyz;
    r0.x = asuint((dot(asfloat(r3.xyzw).xyzw, v0.xyzw.xyzw).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_1385 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw, asfloat(r2.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_1385).xyzw;
    o1.xy = (v3.xyxx).xy;
    r2.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r2.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r0.xz = (r2.yyzy & uint4(255u, 0u, 255u, 0u)).xz;
    r2.yz = asuint((float4(r0.xxzx))).yz;
    r0.x = (asuint(v1.xxxx) & (255u).xxxx).x;
    r2.x = asuint((float4(r0.xxxx))).x;
    precise float4 fxo_shader_fxo_precise_1917 = mad(asfloat(r2.xxyz), float4(0.007874016f, 0.0f, 0.007874016f, 0.007874016f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
    r0.xzw = asuint((fxo_shader_fxo_precise_1917)).xzw;
    r2.w = asuint((dot(fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].xyzx.xyz, asfloat(r0.xzwx).xyz).xxxx)).w;
    r2.x = asuint((dot(fxo_shader_fxo_cb_0[(9 + asuint((asfloat(r0.yyyy)).x))].xyzx.xyz, asfloat(r0.xzwx).xyz).xxxx)).x;
    r2.y = asuint((dot(fxo_shader_fxo_cb_0[(10 + asuint((asfloat(r0.yyyy)).x))].xyzx.xyz, asfloat(r0.xzwx).xyz).xxxx)).y;
    r2.z = asuint((dot(fxo_shader_fxo_cb_0[(11 + asuint((asfloat(r0.yyyy)).x))].xyzx.xyz, asfloat(r0.xzwx).xyz).xxxx)).z;
    r0.x = asuint((dot(asfloat(r2.xyzw).xyzw, asfloat(r2.xyzw).xyzw).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_2655 = asfloat(r0.xxxx) * asfloat(r2.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2655)).xyz;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.57735026f, 0.57735026f, 0.57735026f, 0.0f).xyz).xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2867 = asfloat(r0.xxxx) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_2867)).x;
    precise float4 fxo_shader_fxo_precise_2980 = asfloat(r0.xxxx) * (0.5f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_2980)).x;
    precise float4 fxo_shader_fxo_precise_3093 = mad(abs(asfloat(r0.xxxx)), (0.33333334f).xxxx, (0.6666667f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_3093)).x;
    precise float4 fxo_shader_fxo_precise_3228 = asfloat(r0.xxxx) * asfloat(r1.xyzw);
    o2.xyzw = (fxo_shader_fxo_precise_3228).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.color0 = o2.xyzw;
    return output;
}

technique standard
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = ((g_blendMode == 0) ? false : true);
            SrcBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ((g_blendMode == 5) ? ONE : SRC_ALPHA))))));
            DestBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : INV_SRC_ALPHA))))));
            BlendOp = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            SrcBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ONE)))));
            DestBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : ZERO))))));
            BlendOpAlpha = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            DepthAccess = ((g_zWriteEnable) ? READ_WRITE : READ);
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_zTestDisable) ? ALWAYS : ((g_reverseDepthEnable) ? GEQUAL : LEQUAL));
            CullMode = ((g_doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireframe) ? WIREFRAME : SOLID);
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

technique standard2D
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = ((g_blendMode == 0) ? false : true);
            SrcBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ((g_blendMode == 5) ? ONE : SRC_ALPHA))))));
            DestBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : INV_SRC_ALPHA))))));
            BlendOp = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            SrcBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ONE)))));
            DestBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : ZERO))))));
            BlendOpAlpha = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            DepthAccess = ((g_zWriteEnable) ? READ_WRITE : READ);
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_zTestDisable) ? ALWAYS : ((g_reverseDepthEnable) ? GEQUAL : LEQUAL));
            CullMode = ((g_doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireframe) ? WIREFRAME : SOLID);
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
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique standardInstanced
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = ((g_blendMode == 0) ? false : true);
            SrcBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ((g_blendMode == 5) ? ONE : SRC_ALPHA))))));
            DestBlend = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : INV_SRC_ALPHA))))));
            BlendOp = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            SrcBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? SRC_ALPHA : ((g_blendMode == 2) ? SRC_ALPHA : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? SRC_ALPHA : ONE)))));
            DestBlendAlpha = ((g_blendMode == 0) ? ONE : ((g_blendMode == 1) ? INV_SRC_ALPHA : ((g_blendMode == 2) ? ONE : ((g_blendMode == 3) ? ONE : ((g_blendMode == 4) ? ONE : ((g_blendMode == 5) ? ONE : ZERO))))));
            BlendOpAlpha = ((g_blendMode == 0) ? ADD : ((g_blendMode == 1) ? ADD : ((g_blendMode == 2) ? ADD : ((g_blendMode == 3) ? ADD : ((g_blendMode == 4) ? SUBTRACT : ((g_blendMode == 5) ? REV_SUBTRACT : ADD))))));
            DepthAccess = ((g_zWriteEnable) ? READ_WRITE : READ);
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_zTestDisable) ? ALWAYS : ((g_reverseDepthEnable) ? GEQUAL : LEQUAL));
            CullMode = ((g_doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireframe) ? WIREFRAME : SOLID);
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

