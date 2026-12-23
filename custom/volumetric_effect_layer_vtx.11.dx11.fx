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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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
float4 g_cloudsShadowParams;
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
bool g_enableVisTunnel < int exposed = 0; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO;
MeshParticleInstance g_meshParticlesInstancingStream[16];
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; string groupName = "Volumetric Settings.Diffuse Map"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string control = "ColorPicker"; string groupName = "Volumetric Settings.Lighting"; >;
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string control = "ColorPicker"; string alphaMode = "None"; string groupName = "Volumetric Settings.Alpha Freshnel"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
float Fire_UV_speed_X < int exposed = 1; string name = "Fire UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_UV_speed_Y < int exposed = 1; string name = "Fire UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_X < int exposed = 1; string name = "Fire Distortion X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Fire_distortion_Y < int exposed = 1; string name = "Fire Distortion Y"; string groupName = "Volumetric Settings.Fire Map"; >;
float fireAlphaTrim < int exposed = 1; string name = "Fire Alpha Trim"; string groupName = "Volumetric Settings.Fire Map"; >;
float fireMult < int exposed = 1; string name = "Fire Brightness Mult"; string groupName = "Volumetric Settings.Fire Map"; >;
float Mask_UV_speed_X < int exposed = 1; string name = "Mask UV Speed X"; string groupName = "Volumetric Settings.Fire Map"; >;
float Mask_UV_speed_Y < int exposed = 1; string name = "Mask UV Speed Y"; string groupName = "Volumetric Settings.Fire Map"; >;
bool g_enableEnvMultiplier < int exposed = 1; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Use Alpha Freshnel"; string groupName = "Volumetric Settings"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D fireMap < int exposed = 1; string name = "Fire Map"; string groupName = "Volumetric Settings.Fire Map"; >;
Texture2D fireMaskMap < int exposed = 1; string name = "Fire Mask Map"; string groupName = "Volumetric Settings.Fire Map"; >;

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler fireSampler = sampler_state
{
    Texture = fireMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler fireMaskSampler = sampler_state
{
    Texture = fireMaskMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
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
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r3 = 0u;
            uint4 r4 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
            precise float4 fxo_shader_fxo_precise_927 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_927)).xyzw;
            precise float4 fxo_shader_fxo_precise_1150 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1150)).xyzw;
            precise float4 fxo_shader_fxo_precise_1375 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1375)).xyzw;
            precise float4 fxo_shader_fxo_precise_1578 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1578).z;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o6.x = (asfloat(r1.wwww)).x;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_2161 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_2161)).xyz;
            precise float4 fxo_shader_fxo_precise_2325 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_2325)).xyz;
            precise float4 fxo_shader_fxo_precise_2502 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_2502)).xyw;
            precise float4 fxo_shader_fxo_precise_2701 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_2701)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3025 = asfloat(r0.wwww) * asfloat(r1.xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_3025)).yzw;
            precise float4 fxo_shader_fxo_precise_3147 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_3147)).xyz;
            r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3452 = asfloat(r0.wwww) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3452)).xyz;
            r0.w = asuint((dot(asfloat(r2.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3651 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3651)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3818 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3818)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_4082 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_4082)).xyz;
            precise float4 fxo_shader_fxo_precise_4261 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r2.w = asuint((fxo_shader_fxo_precise_4261)).w;
            precise float4 fxo_shader_fxo_precise_4488 = mad(asfloat(r0.wwww), asfloat(r2.xyzw), v2.xyzw);
            r2.xyzw = asuint((fxo_shader_fxo_precise_4488)).xyzw;
            precise float4 fxo_shader_fxo_precise_4625 = (-asfloat(r2.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_4625)).w;
            precise float4 fxo_shader_fxo_precise_4857 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
            r3.xy = asuint((fxo_shader_fxo_precise_4857)).xy;
            precise float4 fxo_shader_fxo_precise_5097 = abs(asfloat(r0.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yyyz;
            r3.zw = asuint((fxo_shader_fxo_precise_5097)).zw;
            precise float4 fxo_shader_fxo_precise_5287 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r4.xy = asuint((fxo_shader_fxo_precise_5287)).xy;
            precise float4 fxo_shader_fxo_precise_5566 = mad(asfloat(r3.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
            o1.xy = (fxo_shader_fxo_precise_5566).xy;
            o1.zw = ((-asfloat(r3.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_5751 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_5751).xy;
            precise float4 fxo_shader_fxo_precise_6026 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_6026).zw;
            precise float4 fxo_shader_fxo_precise_6278 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r3.x = asuint((fxo_shader_fxo_precise_6278)).x;
            precise float4 fxo_shader_fxo_precise_6502 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_6502)).y;
            precise float4 fxo_shader_fxo_precise_6733 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o3.xy = (fxo_shader_fxo_precise_6733).xy;
            o3.zw = ((-asfloat(r3.zzzw))).zw;
            r1.x = asuint(((1.0f).xxxx)).x;
            r3.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r3.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r3.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r3.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7403 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_7403)).xyz;
            precise float4 fxo_shader_fxo_precise_7600 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_7600)).xyz;
            precise float4 fxo_shader_fxo_precise_7902 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_7902)).xyz;
            precise float4 fxo_shader_fxo_precise_8079 = asfloat(r1.xyzx) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_8079)).xyz;
            precise float4 fxo_shader_fxo_precise_8201 = asfloat(r2.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            o4.xyzw = (fxo_shader_fxo_precise_8201).xyzw;
            precise float4 fxo_shader_fxo_precise_8368 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_8368)).xyzw;
            precise float4 fxo_shader_fxo_precise_8590 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_8590)).xyzw;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
            precise float4 fxo_shader_fxo_precise_927 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_927)).xyzw;
            precise float4 fxo_shader_fxo_precise_1150 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1150)).xyzw;
            precise float4 fxo_shader_fxo_precise_1375 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1375)).xyzw;
            precise float4 fxo_shader_fxo_precise_1578 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1578).z;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o6.x = (asfloat(r1.wwww)).x;
            precise float4 fxo_shader_fxo_precise_1872 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r1.xy = asuint((fxo_shader_fxo_precise_1872)).xy;
            precise float4 fxo_shader_fxo_precise_2151 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_2151)).w;
            precise float4 fxo_shader_fxo_precise_2374 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_2374)).zw;
            precise float4 fxo_shader_fxo_precise_2614 = abs(asfloat(r0.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r2.xy = asuint((fxo_shader_fxo_precise_2614)).xy;
            precise float4 fxo_shader_fxo_precise_2804 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
            o1.xy = (fxo_shader_fxo_precise_2804).xy;
            o1.zw = ((-asfloat(r1.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_2986 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_2986).xy;
            precise float4 fxo_shader_fxo_precise_3261 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_3261).zw;
            precise float4 fxo_shader_fxo_precise_3513 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3513)).x;
            precise float4 fxo_shader_fxo_precise_3737 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_3737)).y;
            precise float4 fxo_shader_fxo_precise_3968 = mad(asfloat(r2.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
            o3.xy = (fxo_shader_fxo_precise_3968).xy;
            o3.zw = ((-asfloat(r2.xxxy))).zw;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_4439 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_4439)).xyz;
            precise float4 fxo_shader_fxo_precise_4609 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_4609)).xyz;
            precise float4 fxo_shader_fxo_precise_4786 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_4786)).xyw;
            precise float4 fxo_shader_fxo_precise_4985 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_4985)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_5309 = asfloat(r0.wwww) * asfloat(r1.xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_5309)).yzw;
            r1.x = asuint(((1.0f).xxxx)).x;
            r2.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r2.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r2.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r2.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_5915 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_5915)).xyz;
            precise float4 fxo_shader_fxo_precise_6112 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6112)).xyz;
            precise float4 fxo_shader_fxo_precise_6414 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_6414)).xyz;
            precise float4 fxo_shader_fxo_precise_6591 = asfloat(r1.xyzx) * v2.xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_6591)).xyz;
            r1.w = asuint((v2.wwww)).w;
            precise float4 fxo_shader_fxo_precise_6736 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            o4.xyzw = (fxo_shader_fxo_precise_6736).xyzw;
            precise float4 fxo_shader_fxo_precise_6903 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_6903)).xyzw;
            precise float4 fxo_shader_fxo_precise_7125 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_7125)).xyzw;
        }
    }
    else {
        if (fxo_selection0 == true) {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
            precise float4 fxo_shader_fxo_precise_927 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_927)).xyzw;
            precise float4 fxo_shader_fxo_precise_1150 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1150)).xyzw;
            precise float4 fxo_shader_fxo_precise_1375 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1375)).xyzw;
            precise float4 fxo_shader_fxo_precise_1578 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1578).z;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o6.x = (asfloat(r1.wwww)).x;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_2161 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_2161)).xyz;
            precise float4 fxo_shader_fxo_precise_2325 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_2325)).xyz;
            precise float4 fxo_shader_fxo_precise_2502 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_2502)).xyw;
            precise float4 fxo_shader_fxo_precise_2701 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_2701)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3025 = asfloat(r0.wwww) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_3025)).xyz;
            precise float4 fxo_shader_fxo_precise_3147 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_3147)).xyz;
            r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3452 = asfloat(r0.wwww) * asfloat(r2.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_3452)).xyz;
            r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3651 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3651)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3818 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3818)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_4082 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_4082)).xyz;
            precise float4 fxo_shader_fxo_precise_4261 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r1.w = asuint((fxo_shader_fxo_precise_4261)).w;
            precise float4 fxo_shader_fxo_precise_4488 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4488)).xyzw;
            precise float4 fxo_shader_fxo_precise_4625 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_4625)).w;
            precise float4 fxo_shader_fxo_precise_4857 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            o4.xyzw = (fxo_shader_fxo_precise_4857).xyzw;
            precise float4 fxo_shader_fxo_precise_5024 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zwzz;
            r1.xy = asuint((fxo_shader_fxo_precise_5024)).xy;
            precise float4 fxo_shader_fxo_precise_5264 = abs(asfloat(r0.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yyyz;
            r1.zw = asuint((fxo_shader_fxo_precise_5264)).zw;
            precise float4 fxo_shader_fxo_precise_5454 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r2.xy = asuint((fxo_shader_fxo_precise_5454)).xy;
            precise float4 fxo_shader_fxo_precise_5733 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
            o1.xy = (fxo_shader_fxo_precise_5733).xy;
            o1.zw = ((-asfloat(r1.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_5918 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_5918).xy;
            precise float4 fxo_shader_fxo_precise_6193 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_6193).zw;
            precise float4 fxo_shader_fxo_precise_6445 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_6445)).x;
            precise float4 fxo_shader_fxo_precise_6669 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_6669)).y;
            precise float4 fxo_shader_fxo_precise_6900 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
            o3.xy = (fxo_shader_fxo_precise_6900).xy;
            o3.zw = ((-asfloat(r1.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_7086 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_7086)).xyzw;
            precise float4 fxo_shader_fxo_precise_7308 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_7308)).xyzw;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;
            v4.xy = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = mad(v0.wwww, float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
            precise float4 fxo_shader_fxo_precise_927 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_927)).xyzw;
            precise float4 fxo_shader_fxo_precise_1150 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1150)).xyzw;
            precise float4 fxo_shader_fxo_precise_1375 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1375)).xyzw;
            precise float4 fxo_shader_fxo_precise_1578 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1578).z;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o6.x = (asfloat(r1.wwww)).x;
            precise float4 fxo_shader_fxo_precise_1872 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r1.xy = asuint((fxo_shader_fxo_precise_1872)).xy;
            precise float4 fxo_shader_fxo_precise_2151 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_2151)).w;
            precise float4 fxo_shader_fxo_precise_2374 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r1.zw = asuint((fxo_shader_fxo_precise_2374)).zw;
            precise float4 fxo_shader_fxo_precise_2614 = abs(asfloat(r0.wwww)) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).yzyy;
            r2.xy = asuint((fxo_shader_fxo_precise_2614)).xy;
            precise float4 fxo_shader_fxo_precise_2804 = mad(asfloat(r1.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
            o1.xy = (fxo_shader_fxo_precise_2804).xy;
            o1.zw = ((-asfloat(r1.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_2986 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_2986).xy;
            precise float4 fxo_shader_fxo_precise_3261 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyz, v4.xxxy);
            o2.zw = (fxo_shader_fxo_precise_3261).zw;
            precise float4 fxo_shader_fxo_precise_3513 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).wwww, v3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_3513)).x;
            precise float4 fxo_shader_fxo_precise_3737 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).xxxx, v3.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_3737)).y;
            precise float4 fxo_shader_fxo_precise_3968 = mad(asfloat(r2.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r1.xyxx));
            o3.xy = (fxo_shader_fxo_precise_3968).xy;
            o3.zw = ((-asfloat(r2.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_4150 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            o4.xyzw = (fxo_shader_fxo_precise_4150).xyzw;
            precise float4 fxo_shader_fxo_precise_4308 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4308)).xyzw;
            precise float4 fxo_shader_fxo_precise_4530 = saturate(asfloat(r1.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4530)).xyzw;
        }
    }
    r1.xy = asuint((max(asfloat(r1.ywyy), asfloat(r1.xzxx)))).xy;
    r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_8949 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_8949)).x;
            precise float4 fxo_shader_fxo_precise_9230 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_9230)).xyz;
            precise float4 fxo_shader_fxo_precise_9410 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.x = asuint((fxo_shader_fxo_precise_9410)).x;
            precise float4 fxo_shader_fxo_precise_9681 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_9681)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7484 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_7484)).x;
            precise float4 fxo_shader_fxo_precise_7765 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7765)).xyz;
            precise float4 fxo_shader_fxo_precise_7945 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.x = asuint((fxo_shader_fxo_precise_7945)).x;
            precise float4 fxo_shader_fxo_precise_8216 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_8216)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7667 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_7667)).x;
            precise float4 fxo_shader_fxo_precise_7948 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_7948)).xyz;
            precise float4 fxo_shader_fxo_precise_8128 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.x = asuint((fxo_shader_fxo_precise_8128)).x;
            precise float4 fxo_shader_fxo_precise_8399 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_8399)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_4889 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_4889)).x;
            precise float4 fxo_shader_fxo_precise_5169 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_5169)).xyz;
            precise float4 fxo_shader_fxo_precise_5349 = saturate(asfloat(r1.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.x = asuint((fxo_shader_fxo_precise_5349)).x;
            precise float4 fxo_shader_fxo_precise_5620 = asfloat(r0.wwww) * asfloat(r1.xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_5620)).w;
        }
    }
    r1.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).x;
    r0.w = (r0.wwww & r1.xxxx).w;
    r1.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.yyyy) : (0.001f).xxxx)).x;
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10308 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r0.y = asuint((fxo_shader_fxo_precise_10308)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8843 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r0.y = asuint((fxo_shader_fxo_precise_8843)).y;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9026 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r0.y = asuint((fxo_shader_fxo_precise_9026)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6246 = asfloat(r1.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r0.y = asuint((fxo_shader_fxo_precise_6246)).y;
        }
    }
    r0.z = asuint((exp2((-asfloat(r0.yyyy))))).z;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10657 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_10657)).z;
            precise float4 fxo_shader_fxo_precise_10775 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_10775)).z;
            precise float4 fxo_shader_fxo_precise_10966 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_10966)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_9190 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_9190)).z;
            precise float4 fxo_shader_fxo_precise_9306 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_9306)).z;
            precise float4 fxo_shader_fxo_precise_9495 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_9495)).y;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9373 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_9373)).z;
            precise float4 fxo_shader_fxo_precise_9489 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_9489)).z;
            precise float4 fxo_shader_fxo_precise_9678 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_9678)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6593 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_6593)).z;
            precise float4 fxo_shader_fxo_precise_6709 = asfloat(r0.zzzz) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r0.z = asuint((fxo_shader_fxo_precise_6709)).z;
            precise float4 fxo_shader_fxo_precise_6898 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
            r0.y = asuint((fxo_shader_fxo_precise_6898)).y;
        }
    }
    r0.z = asuint((rsqrt(asfloat(r0.xxxx)))).z;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11134 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r0.x = asuint((fxo_shader_fxo_precise_11134)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_9661 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r0.x = asuint((fxo_shader_fxo_precise_9661)).x;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_9844 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r0.x = asuint((fxo_shader_fxo_precise_9844)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7064 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r0.x = asuint((fxo_shader_fxo_precise_7064)).x;
        }
    }
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11517 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_11517)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10042 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_10042)).x;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10225 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_10225)).x;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7445 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
            r0.x = asuint((fxo_shader_fxo_precise_7445)).x;
        }
    }
    r0.x = asuint((exp2((-asfloat(r0.xxxx))))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_11746 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_11746)).x;
            precise float4 fxo_shader_fxo_precise_11864 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_11864)).y;
            precise float4 fxo_shader_fxo_precise_11982 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_11982)).x;
            precise float4 fxo_shader_fxo_precise_12124 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
            r0.yzw = asuint((fxo_shader_fxo_precise_12124)).yzw;
            precise float4 fxo_shader_fxo_precise_12363 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_12363)).w;
            precise float4 fxo_shader_fxo_precise_12646 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_12646)).xyz;
            precise float4 fxo_shader_fxo_precise_12913 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_12913)).xyz;
            precise float4 fxo_shader_fxo_precise_13265 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r0.w = asuint((fxo_shader_fxo_precise_13265)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_10271 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_10271)).x;
            precise float4 fxo_shader_fxo_precise_10389 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_10389)).y;
            precise float4 fxo_shader_fxo_precise_10507 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_10507)).x;
            precise float4 fxo_shader_fxo_precise_10649 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
            r0.yzw = asuint((fxo_shader_fxo_precise_10649)).yzw;
            precise float4 fxo_shader_fxo_precise_10888 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_10888)).w;
            precise float4 fxo_shader_fxo_precise_11171 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_11171)).xyz;
            precise float4 fxo_shader_fxo_precise_11438 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_11438)).xyz;
            precise float4 fxo_shader_fxo_precise_11790 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r0.w = asuint((fxo_shader_fxo_precise_11790)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_10454 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_10454)).x;
            precise float4 fxo_shader_fxo_precise_10572 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_10572)).y;
            precise float4 fxo_shader_fxo_precise_10690 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_10690)).x;
            precise float4 fxo_shader_fxo_precise_10832 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
            r0.yzw = asuint((fxo_shader_fxo_precise_10832)).yzw;
            precise float4 fxo_shader_fxo_precise_11071 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_11071)).w;
            precise float4 fxo_shader_fxo_precise_11354 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_11354)).xyz;
            precise float4 fxo_shader_fxo_precise_11621 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_11621)).xyz;
            precise float4 fxo_shader_fxo_precise_11973 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r0.w = asuint((fxo_shader_fxo_precise_11973)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_7672 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.x = asuint((fxo_shader_fxo_precise_7672)).x;
            precise float4 fxo_shader_fxo_precise_7788 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_7788)).y;
            precise float4 fxo_shader_fxo_precise_7904 = mad(asfloat(r0.wwww), asfloat(r0.yyyy), asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_7904)).x;
            precise float4 fxo_shader_fxo_precise_8044 = asfloat(r0.xxxx) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xxyz;
            r0.yzw = asuint((fxo_shader_fxo_precise_8044)).yzw;
            precise float4 fxo_shader_fxo_precise_8281 = mad((-asfloat(r0.xxxx)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_8281)).w;
            precise float4 fxo_shader_fxo_precise_8562 = asfloat(r0.yzwy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r1.xyz = asuint((fxo_shader_fxo_precise_8562)).xyz;
            precise float4 fxo_shader_fxo_precise_8827 = mad(asfloat(r1.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r0.xyz = asuint((fxo_shader_fxo_precise_8827)).xyz;
            precise float4 fxo_shader_fxo_precise_9177 = asfloat(r1.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r0.w = asuint((fxo_shader_fxo_precise_9177)).w;
        }
    }
    r2.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    o5.xyzw = (asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.xyzw) : asfloat(r1.xyzw)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord5 = o2.zw;
    output.texcoord6 = o3.xyzw;
    output.texcoord2 = o4.xyzw;
    output.texcoord3 = o5.xyzw;
    output.texcoord4 = o6.x;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;
    v2.zw = input.texcoord5;
    v3.xyzw = input.texcoord6;
    v4.xyzw = input.texcoord2;
    v5.xyzw = input.texcoord3;
    v6.x = input.texcoord4;

    r0.xyzw = asuint((tex2D(distortionSampler, v2.xyxx.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_72 = mad(asfloat(r0.xxxy), v3.zzzw, v3.xxxy);
    r0.zw = asuint((fxo_shader_fxo_precise_72)).zw;
    precise float4 fxo_shader_fxo_precise_192 = mad(asfloat(r0.xyxx), v1.zwzz, v1.xyxx);
    r0.xy = asuint((fxo_shader_fxo_precise_192)).xy;
    r1.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r0.xyzw = asuint((tex2D(fireSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
    r0.xyz = asuint((log2(asfloat(r0.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_518 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_518)).xyz;
    r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
    r2.xyzw = asuint((tex2D(fireMaskSampler, v2.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_838 = asfloat(r0.wwww) + asfloat(r2.wwww);
    r0.w = asuint((fxo_shader_fxo_precise_838)).w;
    precise float4 fxo_shader_fxo_precise_954 = asfloat(r0.wwww) + (-1.0f).xxxx;
    r0.w = asuint((fxo_shader_fxo_precise_954)).w;
    precise float4 fxo_shader_fxo_precise_1064 = saturate(asfloat(r0.wwww) * float4(Fire_UV_speed_Y, Fire_distortion_X, Fire_distortion_Y, fireAlphaTrim).wwww);
    r0.w = asuint((fxo_shader_fxo_precise_1064)).w;
    precise float4 fxo_shader_fxo_precise_1257 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1257)).xyz;
    precise float4 fxo_shader_fxo_precise_1379 = asfloat(r2.xyzx) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1379)).xyz;
    precise float4 fxo_shader_fxo_precise_1501 = asfloat(r0.xyzx) * float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).xxxx;
    r0.xyz = asuint((fxo_shader_fxo_precise_1501)).xyz;
    r1.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_1766 = asfloat(r1.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
    r1.xyz = asuint((fxo_shader_fxo_precise_1766)).xyz;
    r1.xyz = asuint((exp2(asfloat(r1.xyzx)))).xyz;
    precise float4 fxo_shader_fxo_precise_2018 = mad(v4.xyzx, asfloat(r1.xyzx), asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_2018)).xyz;
    r0.w = asuint((asuint(float4(fireMult, Mask_UV_speed_X, Mask_UV_speed_Y, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
    precise float4 fxo_shader_fxo_precise_2419 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2419)).xyz;
    precise float4 fxo_shader_fxo_precise_2541 = mad(asfloat(r0.xyzx), v5.wwww, v5.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_2541).xyz;
    precise float4 fxo_shader_fxo_precise_2659 = v6.xxxx + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_2659)).x;
    precise float4 fxo_shader_fxo_precise_2829 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, Fire_UV_speed_X).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_2829)).y;
    precise float4 fxo_shader_fxo_precise_3066 = saturate(asfloat(r0.xxxx) / asfloat(r0.yyyy));
    r0.x = asuint((fxo_shader_fxo_precise_3066)).x;
    precise float4 fxo_shader_fxo_precise_3194 = saturate(asfloat(r0.xxxx) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_3194)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_3421 = mad(v4.wwww, asfloat(r0.xxxx), asfloat(r1.wwww));
        r0.x = asuint((fxo_shader_fxo_precise_3421)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_3421 = asfloat(r0.xxxx) * v4.wwww;
        r0.x = asuint((fxo_shader_fxo_precise_3421)).x;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_3552 = asfloat(r0.xxxx) + (-1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_3552)).x;
        precise float4 fxo_shader_fxo_precise_3664 = saturate(asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        o0.w = (fxo_shader_fxo_precise_3664).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_3530 = saturate(asfloat(r1.wwww) * asfloat(r0.xxxx));
        o0.w = (fxo_shader_fxo_precise_3530).w;
    }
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
            SrcBlend = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_COLOR : ((srcBlend == 4) ? INV_SRC_COLOR : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_COLOR : ((srcBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            DestBlend = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_COLOR : ((destBlend == 4) ? INV_SRC_COLOR : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_COLOR : ((destBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            BlendOp = ADD;
            SrcBlendAlpha = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_ALPHA : ((srcBlend == 4) ? INV_SRC_ALPHA : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_ALPHA : ((srcBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            DestBlendAlpha = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_ALPHA : ((destBlend == 4) ? INV_SRC_ALPHA : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_ALPHA : ((destBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting);
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

