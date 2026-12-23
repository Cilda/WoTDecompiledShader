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
float parallax < int exposed = 1; string name = "Vertical Parallax"; string desc = "How much the cloud layer moves up and down with the camera"; float4 range = {0, 0.1, 0.01, 3}; >;
int occlusionAlphaRef : EnvironmentOcclusionAlphaRef;
float2 windScale;
bool isBWSkyBox;
float4x4 g_world : World;
float g_yBias < int exposed = 1; string name = "Height texture scaling"; string desc = "Height texture scaling because of cutting skybox textures at the bottom"; float4 range = {0.1, 2, 0.001, 3}; >;
float g_xBias < int exposed = 1; string name = "Skybox rotation"; string desc = "Skybox rotation. The same as the geometry at -0.25(-90 degrees)."; float4 range = {-1, 1, 0.001, 3}; >;
float g_frequency < int exposed = 1; string name = "Frequency"; float4 range = {0, 1, 0.0001, 4}; >;
float g_speed < int exposed = 1; string name = "Speed"; float4 range = {0, 3, 0.001, 3}; >;
float g_horizon < int exposed = 1; string name = "Animation Height"; float4 range = {0, 0.5, 0.001, 3}; >;
float g_direction < int exposed = 1; string name = "Direction"; float4 range = {0, 360, 0.001, 3}; >;
float g_flip < int exposed = 1; string name = "Flip second layer"; >;
float g_horizontalFlip < int exposed = 1; string name = "Flip u-coordinate"; >;
float g_secondLDir < int exposed = 1; string name = "Second Layer Rotation"; float4 range = {0, 360, 0.001, 3}; >;
float g_hdrExposure < int exposed = 1; string name = "HDR Exposure"; string desc = "Color multiplier for LDR2HDR conversion"; >;
float3 g_hdrBlackPoint < int exposed = 1; string name = "HDR Black Point"; string desc = "Black point for LDR2HDR conversion remap"; >;
float3 g_hdrWhitePoint < int exposed = 1; string name = "HDR White Point"; string desc = "White point for LDR2HDR conversion remap"; >;
float g_hdrFogElevation < int exposed = 1; string name = "HDR Fog Elevation"; string desc = "Fog offset for simplified deferred"; >;
float g_hdrValueLimit < int exposed = 1; string name = "HDR color limit"; string desc = "Upper limit of HDR color value"; >;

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
selection bool g_skyAnimationEnable : SkyAnimationEnable = false : [true, false];
selection bool g_orthoCameraEnable : OrthoCameraEnable = false : [true, false];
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
selection bool g_occlusionTest : EnvironmentOcclusionTest = false : [true, false];
selection bool g_enableAnimatedSkybox < int exposed = 1; string name = "Enable Skybox Animation"; > = false : [true, false];
selection bool g_hdrInvReinhard < int exposed = 1; string name = "HDR Inverted Renhard"; string desc = "Use inverted reinhardt for LDR2HDR conversion"; > = false : [true, false];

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
Texture2D diffuseMap < int exposed = 1; string name = "Cloud Map"; string desc = "The texture map for the cloud layer.  Alpha represents cloud density."; string groupName = "Textures Maps"; >;
Texture2D LDR2HDRMap < int exposed = 1; string name = "LDR2HDR conversion map"; string desc = "RGB cube for convesion LDR sky boxes to HDR."; >;
Texture2D g_maskMap;

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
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
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

    precise float4 fxo_shader_fxo_precise_0 = mad((-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy), float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz, v0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_0)).y;
    r0.xz = asuint((v0.xxzx)).xz;
    precise float4 fxo_shader_fxo_precise_290 = asfloat(r0.xyzx) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
    precise float4 fxo_shader_fxo_precise_461 = asfloat(r0.xyzx) * float4(0.04f, 0.04f, 0.04f, 0.0f);
    r0.xyz = asuint((fxo_shader_fxo_precise_461)).xyz;
    precise float4 fxo_shader_fxo_precise_591 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_591)).xyzw;
    precise float4 fxo_shader_fxo_precise_768 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_768)).xyzw;
    precise float4 fxo_shader_fxo_precise_967 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzw, asfloat(r1.xyzw));
    r0.xyzw = asuint((fxo_shader_fxo_precise_967)).xyzw;
    precise float4 fxo_shader_fxo_precise_1166 = asfloat(r0.xyzw) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_1166)).xyzw;
    precise float4 fxo_shader_fxo_precise_1345 = asfloat(r0.yyyy) * float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]).xywx;
    r1.xyz = asuint((fxo_shader_fxo_precise_1345)).xyz;
    precise float4 fxo_shader_fxo_precise_1558 = mad(asfloat(r0.xxxx), float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]).xywx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1558)).xyz;
    precise float4 fxo_shader_fxo_precise_1793 = mad(asfloat(r0.zzzz), float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]).xywx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1793)).xyz;
    precise float4 fxo_shader_fxo_precise_2028 = mad(asfloat(r0.wwww), float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]).xyxw, asfloat(r1.xyxz));
    o0.xyw = (fxo_shader_fxo_precise_2028).xyw;
    precise float4 fxo_shader_fxo_precise_2255 = asfloat(r0.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    o1.xyz = (fxo_shader_fxo_precise_2255).xyz;
    o0.z = ((0.0f).xxxx).z;
    r0.x = asuint((dot(v0.xyzx.xyz, v0.xyzx.xyz).xxxx)).x;
    r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_2558 = asfloat(r0.xxxx) * v0.yyyy;
    o1.w = (fxo_shader_fxo_precise_2558).w;
    o2.xy = (v2.xyxx).xy;
    o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o5.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.xyzw;
    output.texcoord6 = o7.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3)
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
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    if (fxo_selection2 == false) {
        if (fxo_selection1 == true) {
            uint4 r2 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xy = input.texcoord1;
            v3.xyzw = input.texcoord2;
            v4.xyzw = input.texcoord3;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord6;

            precise float4 fxo_shader_fxo_precise_0 = v1.xyzx + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_290 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
            r0.x = asuint((saturate(dot(asfloat(r0.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
            r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_805 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_805)).x;
            r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_968 = mad(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx, asfloat(r0.xxxx), float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_968)).xyz;
            r1.xyzw = asuint((tex2D(diffuseSampler, v2.xyxx.xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1433 = asfloat(r1.xyzx) + (-float4(g_hdrBlackPoint.x, g_hdrBlackPoint.y, g_hdrBlackPoint.z, 0.0f).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_1433)).xyz;
            precise float4 fxo_shader_fxo_precise_1616 = (-float4(g_hdrBlackPoint.x, g_hdrBlackPoint.y, g_hdrBlackPoint.z, 0.0f).xyzx) + float4(g_hdrWhitePoint.x, g_hdrWhitePoint.y, g_hdrWhitePoint.z, g_hdrFogElevation).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_1616)).xyz;
            r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_1948 = saturate(asfloat(r1.xyzx) / asfloat(r2.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1948)).xyz;
            r1.xyz = asuint((sqrt(asfloat(r1.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_2131 = (-asfloat(r1.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f);
            r2.xyz = asuint((fxo_shader_fxo_precise_2131)).xyz;
            r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_2347 = asfloat(r1.xyzx) / asfloat(r2.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_2347)).xyz;
        }
        else {
            uint4 r2 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xy = input.texcoord1;
            v3.xyzw = input.texcoord2;
            v4.xyzw = input.texcoord3;
            v5.xyzw = input.texcoord4;
            v6.xyzw = input.texcoord5;
            v7.xyzw = input.texcoord6;

            precise float4 fxo_shader_fxo_precise_0 = v1.xyzx + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_290 = asfloat(r0.wwww) * asfloat(r0.xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
            r0.x = asuint((saturate(dot(asfloat(r0.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r0.x = asuint((log2(asfloat(r0.xxxx)))).x;
            r0.y = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_805 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_805)).x;
            r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_968 = mad(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx, asfloat(r0.xxxx), float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_968)).xyz;
            r1.xyzw = asuint((tex2D(diffuseSampler, v2.xyxx.xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1433 = asfloat(r1.xyzx) + (-float4(g_hdrBlackPoint.x, g_hdrBlackPoint.y, g_hdrBlackPoint.z, 0.0f).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_1433)).xyz;
            precise float4 fxo_shader_fxo_precise_1616 = (-float4(g_hdrBlackPoint.x, g_hdrBlackPoint.y, g_hdrBlackPoint.z, 0.0f).xyzx) + float4(g_hdrWhitePoint.x, g_hdrWhitePoint.y, g_hdrWhitePoint.z, g_hdrFogElevation).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_1616)).xyz;
            r2.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_1948 = saturate(asfloat(r1.xyzx) / asfloat(r2.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1948)).xyz;
        }
    }
    if (fxo_selection2 == true) {

        v0.xyzw = input.sv_position0;
        v1.xyzw = input.texcoord0;
        v2.xy = input.texcoord1;
        v3.xyzw = input.texcoord2;
        v4.xyzw = input.texcoord3;
        v5.xyzw = input.texcoord4;
        v6.xyzw = input.texcoord5;
        v7.xyzw = input.texcoord6;

        r0.x = asuint((float4(asint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).wwww))))).x;
        r1.xyzw = asuint((tex2D(diffuseSampler, v2.xyxx.xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_206 = mad((-asfloat(r0.xxxx)), (0.003921569f).xxxx, asfloat(r1.wwww));
        r0.x = asuint((fxo_shader_fxo_precise_206)).x;
        o0.xyzw = (asfloat(r1.xyzw)).xyzw;
        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
            discard;
        }
    }
    else {
        if (fxo_selection1 == true) {
            r1.xyz = asuint((min(asfloat(r1.xyzx), float4(g_hdrValueLimit, 0.0f, 0.0f, 0.0f).xxxx))).xyz;
            precise float4 fxo_shader_fxo_precise_2567 = mad((-asfloat(r1.xyzx)), float4(g_secondLDir, g_hdrExposure, 0.0f, 0.0f).yyyy, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_2567)).xyz;
            precise float4 fxo_shader_fxo_precise_2750 = asfloat(r1.xyzx) * float4(g_secondLDir, g_hdrExposure, 0.0f, 0.0f).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_2750)).xyz;
            precise float4 fxo_shader_fxo_precise_2908 = v1.wwww + (-float4(g_hdrWhitePoint.x, g_hdrWhitePoint.y, g_hdrWhitePoint.z, g_hdrFogElevation).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_2908)).w;
            precise float4 fxo_shader_fxo_precise_3091 = (-asfloat(r0.wwww)) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3091)).w;
            precise float4 fxo_shader_fxo_precise_3355 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_3355)).w;
            precise float4 fxo_shader_fxo_precise_3626 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_3626)).w;
            precise float4 fxo_shader_fxo_precise_3744 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r0.w = asuint((fxo_shader_fxo_precise_3744)).w;
            precise float4 fxo_shader_fxo_precise_4005 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_4005)).xyz;
            precise float4 fxo_shader_fxo_precise_4149 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_4149)).xyz;
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
            o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
            o0.w = ((1.0f).xxxx).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2080 = mad((-asfloat(r1.xyzx)), float4(g_secondLDir, g_hdrExposure, 0.0f, 0.0f).yyyy, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_2080)).xyz;
            precise float4 fxo_shader_fxo_precise_2263 = asfloat(r1.xyzx) * float4(g_secondLDir, g_hdrExposure, 0.0f, 0.0f).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_2263)).xyz;
            precise float4 fxo_shader_fxo_precise_2421 = v1.wwww + (-float4(g_hdrWhitePoint.x, g_hdrWhitePoint.y, g_hdrWhitePoint.z, g_hdrFogElevation).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_2421)).w;
            precise float4 fxo_shader_fxo_precise_2604 = (-asfloat(r0.wwww)) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_2604)).w;
            precise float4 fxo_shader_fxo_precise_2868 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r0.w = asuint((fxo_shader_fxo_precise_2868)).w;
            precise float4 fxo_shader_fxo_precise_3139 = asfloat(r0.wwww) * asfloat(r0.wwww);
            r0.w = asuint((fxo_shader_fxo_precise_3139)).w;
            precise float4 fxo_shader_fxo_precise_3257 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r0.w = asuint((fxo_shader_fxo_precise_3257)).w;
            precise float4 fxo_shader_fxo_precise_3518 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_3518)).xyz;
            precise float4 fxo_shader_fxo_precise_3662 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_3662)).xyz;
            r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
            o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
            o0.w = ((1.0f).xxxx).w;
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique Color < int renderType = 0; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            DepthAccess = ((g_occlusionTest) ? NONE : READ);
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((g_orthoCameraEnable) ? CCW : NONE);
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
        VertexShader = compile vs_4_0 fxo_entry0(g_enableAnimatedSkybox, g_skyAnimationEnable);
        PixelShader = compile ps_4_0 fxo_entry1(g_enableAnimatedSkybox, g_hdrInvReinhard, g_occlusionTest, g_skyAnimationEnable);
    }
}

