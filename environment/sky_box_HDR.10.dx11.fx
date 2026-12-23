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
float g_toneMapExposureForward < int exposed = 1; string name = "Tone map exposure forward"; float4 range = {0, 100, 0.001, 3}; >;
float g_toneMapBurnValueForward < int exposed = 1; string name = "Tone map burn value forward"; float4 range = {0, 100, 0.001, 3}; >;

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
selection bool g_useUncompressedSkybox < int exposed = 1; string name = "Use Uncompressed Skybox"; > = false : [true, false];
selection bool g_enableAnimatedSkybox < int exposed = 1; string name = "Enable Skybox Animation"; > = false : [true, false];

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

sampler g_maskMapSmlSampler = sampler_state
{
    Texture = g_maskMap;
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
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r7 = 0u;
            uint4 r8 = 0u;
            uint4 r9 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xy = input.texcoord0;
            v3.xyzw = input.color0;

            r0.x = asuint((dot(v0.xyzx.xyz, v0.xyzx.xyz).xxxx)).x;
            r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_107 = asfloat(r0.xxxx) * v0.yyyy;
            r0.w = asuint((fxo_shader_fxo_precise_107)).w;
            precise float4 fxo_shader_fxo_precise_214 = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz * float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy;
            r1.x = asuint((fxo_shader_fxo_precise_214)).x;
            precise float4 fxo_shader_fxo_precise_458 = mad((-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy), float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz, v0.yyyy);
            r2.y = asuint((fxo_shader_fxo_precise_458)).y;
            r2.xz = asuint((v0.xxzx)).xz;
            precise float4 fxo_shader_fxo_precise_752 = asfloat(r2.xxyz) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r1.yzw = asuint((fxo_shader_fxo_precise_752)).yzw;
            precise float4 fxo_shader_fxo_precise_923 = asfloat(r1.yyzw) * float4(0.0f, 0.04f, 0.04f, 0.04f);
            r1.yzw = asuint((fxo_shader_fxo_precise_923)).yzw;
            precise float4 fxo_shader_fxo_precise_1053 = asfloat(r1.zzzz) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1053)).xyzw;
            precise float4 fxo_shader_fxo_precise_1232 = mad(asfloat(r1.yyyy), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_1232)).xyzw;
            precise float4 fxo_shader_fxo_precise_1433 = mad(asfloat(r1.wwww), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_1433)).xyzw;
            precise float4 fxo_shader_fxo_precise_1634 = asfloat(r2.xyzw) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1634)).xyzw;
            r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
            r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_1938 = asfloat(r2.xyzx) * asfloat(r3.xxxx);
            r4.xyz = asuint((fxo_shader_fxo_precise_1938)).xyz;
            precise float4 fxo_shader_fxo_precise_2060 = asfloat(r2.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_2060)).xyz;
            precise float4 fxo_shader_fxo_precise_2237 = asfloat(r2.yyyy) * float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]).xxyw;
            r3.yzw = asuint((fxo_shader_fxo_precise_2237)).yzw;
            precise float4 fxo_shader_fxo_precise_2450 = mad(asfloat(r2.xxxx), float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]).xxyw, asfloat(r3.yyzw));
            r3.yzw = asuint((fxo_shader_fxo_precise_2450)).yzw;
            precise float4 fxo_shader_fxo_precise_2685 = mad(asfloat(r2.zzzz), float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]).xxyw, asfloat(r3.yyzw));
            r3.yzw = asuint((fxo_shader_fxo_precise_2685)).yzw;
            precise float4 fxo_shader_fxo_precise_2920 = mad(asfloat(r2.wwww), float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]).xxyw, asfloat(r3.yyzw));
            r2.xzw = asuint((fxo_shader_fxo_precise_2920)).xzw;
            r3.y = asuint((dot(asfloat(r4.xyzx).xyz, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz).xxxx)).y;
            r3.y = asuint((asfloat((asfloat(r3.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
            if (asuint((asfloat(r3.yyyy)).x) != 0u) {
                o0.xyw = (asfloat(r2.xzxw)).xyw;
                o0.z = ((0.0f).xxxx).z;
                o1.xyzw = (asfloat(r0.xyzw)).xyzw;
                o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o5.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o2.xy = (v2.xyxx).xy;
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
            r3.y = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy).xxxx)).y;
            r5.x = asuint((rsqrt(asfloat(r3.yyyy)))).x;
            r3.yw = asuint((float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xxxz)).yw;
            r3.z = asuint(((0.0f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_4417 = asfloat(r5.xxxx) * asfloat(r3.yyzw);
            r5.yzw = asuint((fxo_shader_fxo_precise_4417)).yzw;
            precise float4 fxo_shader_fxo_precise_4539 = asfloat(r5.wwyx) * float4(0.0f, 1.0f, 0.0f, 0.0f);
            r3.yzw = asuint((fxo_shader_fxo_precise_4539)).yzw;
            precise float4 fxo_shader_fxo_precise_4675 = mad(asfloat(r5.xxwy), float4(0.0f, 0.0f, 0.0f, 1.0f), (-asfloat(r3.yyzw)));
            r3.yzw = asuint((fxo_shader_fxo_precise_4675)).yzw;
            precise float4 fxo_shader_fxo_precise_4836 = float4(g_horizon, g_direction, g_flip, g_horizontalFlip).yyyy * (0.017453294f).xxxx;
            r5.x = asuint((fxo_shader_fxo_precise_4836)).x;
            precise float4 fxo_shader_fxo_precise_4994 = (-abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) + (1.0f).xxxx;
            r6.x = asuint((fxo_shader_fxo_precise_4994)).x;
            r6.x = asuint((sqrt(asfloat(r6.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_5217 = mad(abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.0187293f).xxxx, (0.074261f).xxxx);
            r6.y = asuint((fxo_shader_fxo_precise_5217)).y;
            precise float4 fxo_shader_fxo_precise_5407 = mad(asfloat(r6.yyyy), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.2121144f).xxxx);
            r6.y = asuint((fxo_shader_fxo_precise_5407)).y;
            precise float4 fxo_shader_fxo_precise_5602 = mad(asfloat(r6.yyyy), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (1.5707288f).xxxx);
            r6.y = asuint((fxo_shader_fxo_precise_5602)).y;
            precise float4 fxo_shader_fxo_precise_5797 = asfloat(r6.xxxx) * asfloat(r6.yyyy);
            r6.z = asuint((fxo_shader_fxo_precise_5797)).z;
            precise float4 fxo_shader_fxo_precise_5915 = mad(asfloat(r6.zzzz), (-2.0f).xxxx, (3.1415927f).xxxx);
            r6.z = asuint((fxo_shader_fxo_precise_5915)).z;
            r6.w = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz < (-float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) ? 0xffffffffu : 0u))).w;
            r6.z = (r6.wwww & r6.zzzz).z;
            precise float4 fxo_shader_fxo_precise_6282 = mad(asfloat(r6.yyyy), asfloat(r6.xxxx), asfloat(r6.zzzz));
            r6.x = asuint((fxo_shader_fxo_precise_6282)).x;
            precise float4 fxo_shader_fxo_precise_6422 = asfloat(r6.xxxx) * (0.15915494f).xxxx;
            r6.y = asuint((fxo_shader_fxo_precise_6422)).y;
            r6.z = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxx < (0.0f).xxxx) ? 0xffffffffu : 0u))).z;
            precise float4 fxo_shader_fxo_precise_6675 = mad((-asfloat(r6.xxxx)), (0.15915494f).xxxx, (1.0f).xxxx);
            r6.x = asuint((fxo_shader_fxo_precise_6675)).x;
            o6.x = (asuint(asfloat(r6.zzzz)) != 0u ? asfloat(r6.xxxx) : asfloat(r6.yyyy)).x;
            r1.y = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).y;
            r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_7017 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy / asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_7017)).y;
            r5.x = asuint((sin(asfloat(r5.xxxx)))).x;
            r6.x = asuint((cos(asfloat(r5.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_7282 = float4(g_yBias, g_xBias, g_frequency, g_speed).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7282)).z;
            precise float4 fxo_shader_fxo_precise_7470 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(g_yBias, g_xBias, g_frequency, g_speed).zzzz, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_7470)).w;
            r7.xy = asuint((frac(asfloat(r1.zwzz)))).xy;
            precise float4 fxo_shader_fxo_precise_7724 = asfloat(r7.yyyy) * (6.2831855f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_7724)).z;
            r1.z = asuint((cos(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_7883 = mad(asfloat(r1.zzzz), (-0.5f).xxxx, (0.5f).xxxx);
            o3.z = (fxo_shader_fxo_precise_7883).z;
            precise float4 fxo_shader_fxo_precise_8005 = mad(asfloat(r1.xxxx), (0.2f).xxxx, (1.0f).xxxx);
            r7.w = asuint((fxo_shader_fxo_precise_8005)).w;
            precise float4 fxo_shader_fxo_precise_8135 = saturate(mad(asfloat(r2.yyyy), asfloat(r3.xxxx), (-float4(g_horizon, g_direction, g_flip, g_horizontalFlip).xxxx)));
            r1.x = asuint((fxo_shader_fxo_precise_8135)).x;
            r1.z = asuint((log2(asfloat(r1.xxxx)))).z;
            precise float4 fxo_shader_fxo_precise_8380 = asfloat(r1.zzzz) * (0.125f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8380)).z;
            r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_8540 = asfloat(r1.xxxx) * (0.5f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_8540)).w;
            precise float4 fxo_shader_fxo_precise_8653 = mad(asfloat(r1.xxxx), asfloat(r1.zzzz), (-asfloat(r1.wwww)));
            r1.x = asuint((fxo_shader_fxo_precise_8653)).x;
            precise float4 fxo_shader_fxo_precise_8796 = asfloat(r1.xxxx) * float4(g_yBias, g_xBias, g_frequency, g_speed).wwww;
            r1.x = asuint((fxo_shader_fxo_precise_8796)).x;
            precise float4 fxo_shader_fxo_precise_8949 = asfloat(r1.xxxx) * (0.5f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8949)).z;
            precise float4 fxo_shader_fxo_precise_9062 = mad(asfloat(r1.xxxx), asfloat(r7.xxyx), (-asfloat(r1.zzzz)));
            r1.xz = asuint((fxo_shader_fxo_precise_9062)).xz;
            precise float4 fxo_shader_fxo_precise_9207 = mad(asfloat(r4.yyyy), asfloat(r7.wwww), (-asfloat(r1.yyyy)));
            r4.w = asuint((fxo_shader_fxo_precise_9207)).w;
            r6.yw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yw;
            r6.z = asuint((asfloat(r5.xxxx))).z;
            precise float4 fxo_shader_fxo_precise_9448 = mad(asfloat(r6.xwzx), asfloat(r1.xxxx), asfloat(r4.xwzx));
            r8.xyz = asuint((fxo_shader_fxo_precise_9448)).xyz;
            precise float4 fxo_shader_fxo_precise_9592 = asfloat(r8.yyyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
            r9.xyz = asuint((fxo_shader_fxo_precise_9592)).xyz;
            precise float4 fxo_shader_fxo_precise_9728 = mad(asfloat(r8.xxxx), asfloat(r5.yzyw), asfloat(r9.xyxz));
            r8.xyw = asuint((fxo_shader_fxo_precise_9728)).xyw;
            precise float4 fxo_shader_fxo_precise_9872 = mad(asfloat(r8.zzzz), (-asfloat(r3.yzwy)), asfloat(r8.xywx));
            r8.xyz = asuint((fxo_shader_fxo_precise_9872)).xyz;
            precise float4 fxo_shader_fxo_precise_10019 = mad(asfloat(r6.xxwz), asfloat(r1.zzzz), asfloat(r4.xxwz));
            r1.xzw = asuint((fxo_shader_fxo_precise_10019)).xzw;
            precise float4 fxo_shader_fxo_precise_10165 = asfloat(r1.zzzz) * float4(0.0f, 1.0f, 0.0f, 0.0f);
            r4.xyz = asuint((fxo_shader_fxo_precise_10165)).xyz;
            precise float4 fxo_shader_fxo_precise_10303 = mad(asfloat(r1.xxxx), asfloat(r5.yzwy), asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_10303)).xyz;
            precise float4 fxo_shader_fxo_precise_10449 = mad(asfloat(r1.wwww), (-asfloat(r3.yzwy)), asfloat(r4.xyzx));
            r3.xyz = asuint((fxo_shader_fxo_precise_10449)).xyz;
            r1.x = asuint((dot(asfloat(r8.xzxx).xy, asfloat(r8.xzxx).xy).xxxx)).x;
            r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10720 = asfloat(r1.xxxx) / asfloat(r8.yyyy);
            r4.y = asuint((fxo_shader_fxo_precise_10720)).y;
            r1.x = asuint((dot(asfloat(r3.xzxx).xy, asfloat(r3.xzxx).xy).xxxx)).x;
            r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10962 = asfloat(r1.xxxx) / asfloat(r3.yyyy);
            r4.w = asuint((fxo_shader_fxo_precise_10962)).w;
            r1.xz = asuint((min(abs(asfloat(r4.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
            r4.xz = asuint((max(abs(asfloat(r4.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
            precise float4 fxo_shader_fxo_precise_11252 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xxzx);
            r4.xz = asuint((fxo_shader_fxo_precise_11252)).xz;
            precise float4 fxo_shader_fxo_precise_11388 = asfloat(r1.xxzx) * asfloat(r4.xxzx);
            r1.xz = asuint((fxo_shader_fxo_precise_11388)).xz;
            precise float4 fxo_shader_fxo_precise_11510 = asfloat(r1.xxzx) * asfloat(r1.xxzx);
            r4.xz = asuint((fxo_shader_fxo_precise_11510)).xz;
            precise float4 fxo_shader_fxo_precise_11632 = mad(asfloat(r4.xxzx), float4(0.0208351f, 0.0f, 0.0208351f, 0.0f), float4(-0.085133f, 0.0f, -0.085133f, 0.0f));
            r5.xz = asuint((fxo_shader_fxo_precise_11632)).xz;
            precise float4 fxo_shader_fxo_precise_11804 = mad(asfloat(r4.xxzx), asfloat(r5.xxzx), float4(0.180141f, 0.0f, 0.180141f, 0.0f));
            r5.xz = asuint((fxo_shader_fxo_precise_11804)).xz;
            precise float4 fxo_shader_fxo_precise_11962 = mad(asfloat(r4.xxzx), asfloat(r5.xxzx), float4(-0.3302995f, 0.0f, -0.3302995f, 0.0f));
            r5.xz = asuint((fxo_shader_fxo_precise_11962)).xz;
            precise float4 fxo_shader_fxo_precise_12120 = mad(asfloat(r4.xxzx), asfloat(r5.xxzx), float4(0.999866f, 0.0f, 0.999866f, 0.0f));
            r4.xz = asuint((fxo_shader_fxo_precise_12120)).xz;
            precise float4 fxo_shader_fxo_precise_12278 = asfloat(r1.xxzx) * asfloat(r4.xxzx);
            r5.xz = asuint((fxo_shader_fxo_precise_12278)).xz;
            r9.xy = asuint((asfloat((float4(1.0f, 1.0f, 0.0f, 0.0f) < abs(asfloat(r4.ywyy))) ? 0xffffffffu : 0u))).xy;
            precise float4 fxo_shader_fxo_precise_12515 = mad(asfloat(r5.xxzx), float4(-2.0f, 0.0f, -2.0f, 0.0f), float4(1.5707964f, 0.0f, 1.5707964f, 0.0f));
            r5.xz = asuint((fxo_shader_fxo_precise_12515)).xz;
            r5.xz = (r9.xxyx & r5.xxzx).xz;
            precise float4 fxo_shader_fxo_precise_12731 = mad(asfloat(r1.xxzx), asfloat(r4.xxzx), asfloat(r5.xxzx));
            r1.xz = asuint((fxo_shader_fxo_precise_12731)).xz;
            r4.xy = asuint((min(asfloat(r4.ywyy), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            r4.xy = asuint((asfloat((asfloat(r4.xyxx) < (-asfloat(r4.xyxx))) ? 0xffffffffu : 0u))).xy;
            r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? (-asfloat(r1.xxzx)) : asfloat(r1.xxzx))).xz;
            precise float4 fxo_shader_fxo_precise_13152 = asfloat(r1.xxzx) * float4(0.3183099f, 0.0f, 0.3183099f, 0.0f);
            r1.xz = asuint((fxo_shader_fxo_precise_13152)).xz;
            r8.w = asuint((asfloat(r3.zzzz))).w;
            r3.w = asuint((asfloat(r8.xxxx))).w;
            r3.yz = asuint((min(abs(asfloat(r3.wwxw)), abs(asfloat(r8.zzwz))))).yz;
            r4.xy = asuint((((abs(asfloat(r3.wxww)) >= abs(asfloat(r8.zwzz)) || isnan(abs(asfloat(r8.zwzz)))) ? abs(asfloat(r3.wxww)) : abs(asfloat(r8.zwzz))))).xy;
            precise float4 fxo_shader_fxo_precise_13607 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xyxx);
            r4.xy = asuint((fxo_shader_fxo_precise_13607)).xy;
            precise float4 fxo_shader_fxo_precise_13747 = asfloat(r3.yyzy) * asfloat(r4.xxyx);
            r3.yz = asuint((fxo_shader_fxo_precise_13747)).yz;
            precise float4 fxo_shader_fxo_precise_13869 = asfloat(r3.yzyy) * asfloat(r3.yzyy);
            r4.xy = asuint((fxo_shader_fxo_precise_13869)).xy;
            precise float4 fxo_shader_fxo_precise_13991 = mad(asfloat(r4.xxxy), float4(0.0f, 0.0f, 0.0208351f, 0.0208351f), float4(0.0f, 0.0f, -0.085133f, -0.085133f));
            r4.zw = asuint((fxo_shader_fxo_precise_13991)).zw;
            precise float4 fxo_shader_fxo_precise_14171 = mad(asfloat(r4.xxxy), asfloat(r4.zzzw), float4(0.0f, 0.0f, 0.180141f, 0.180141f));
            r4.zw = asuint((fxo_shader_fxo_precise_14171)).zw;
            precise float4 fxo_shader_fxo_precise_14333 = mad(asfloat(r4.xxxy), asfloat(r4.zzzw), float4(0.0f, 0.0f, -0.3302995f, -0.3302995f));
            r4.zw = asuint((fxo_shader_fxo_precise_14333)).zw;
            precise float4 fxo_shader_fxo_precise_14495 = mad(asfloat(r4.xyxx), asfloat(r4.zwzz), float4(0.999866f, 0.999866f, 0.0f, 0.0f));
            r4.xy = asuint((fxo_shader_fxo_precise_14495)).xy;
            precise float4 fxo_shader_fxo_precise_14657 = asfloat(r3.yyyz) * asfloat(r4.xxxy);
            r4.zw = asuint((fxo_shader_fxo_precise_14657)).zw;
            r5.xz = asuint((asfloat((abs(asfloat(r3.wwxw)) < abs(asfloat(r8.zzwz))) ? 0xffffffffu : 0u))).xz;
            precise float4 fxo_shader_fxo_precise_14881 = mad(asfloat(r4.zzzw), float4(0.0f, 0.0f, -2.0f, -2.0f), float4(0.0f, 0.0f, 1.5707964f, 1.5707964f));
            r4.zw = asuint((fxo_shader_fxo_precise_14881)).zw;
            r4.zw = (r5.xxxz & r4.zzzw).zw;
            precise float4 fxo_shader_fxo_precise_15097 = mad(asfloat(r3.yyzy), asfloat(r4.xxyx), asfloat(r4.zzwz));
            r3.yz = asuint((fxo_shader_fxo_precise_15097)).yz;
            r4.xy = asuint((asfloat((asfloat(r3.wxww) < (-asfloat(r3.wxww))) ? 0xffffffffu : 0u))).xy;
            r4.xy = (r4.xyxx & uint4(3226013659u, 3226013659u, 0u, 0u)).xy;
            precise float4 fxo_shader_fxo_precise_15404 = asfloat(r3.yyzy) + asfloat(r4.xxyx);
            r3.yz = asuint((fxo_shader_fxo_precise_15404)).yz;
            r4.xy = asuint((min(asfloat(r3.wxww), asfloat(r8.zwzz)))).xy;
            r3.xw = asuint((max(asfloat(r3.wwwx), asfloat(r8.zzzw)))).xw;
            r4.xy = asuint((asfloat((asfloat(r4.xyxx) < (-asfloat(r4.xyxx))) ? 0xffffffffu : 0u))).xy;
            r3.xw = asuint((asfloat((asfloat(r3.xxxw) >= (-asfloat(r3.xxxw))) ? 0xffffffffu : 0u))).xw;
            r3.xw = (r3.xxxw & r4.xxxy).xw;
            r3.xy = asuint((asuint(asfloat(r3.xwxx)) != 0u ? (-asfloat(r3.yzyy)) : asfloat(r3.yzyy))).xy;
            precise float4 fxo_shader_fxo_precise_15983 = asfloat(r3.xyxx) + float4(3.1415925f, 3.1415925f, 0.0f, 0.0f);
            r3.xy = asuint((fxo_shader_fxo_precise_15983)).xy;
            precise float4 fxo_shader_fxo_precise_16123 = asfloat(r3.xyxx) * float4(0.15915494f, 0.15915494f, 0.0f, 0.0f);
            r3.xy = asuint((fxo_shader_fxo_precise_16123)).xy;
            o4.xz = (frac(asfloat(r3.xxyx))).xz;
            o4.yw = (frac(asfloat(r1.xxxz))).yw;
            r1.x = asuint((min(abs(asfloat(r5.yyyy)), abs(asfloat(r5.wwww))))).x;
            r1.z = asuint((((abs(asfloat(r5.yyyy)) >= abs(asfloat(r5.wwww)) || isnan(abs(asfloat(r5.wwww)))) ? abs(asfloat(r5.yyyy)) : abs(asfloat(r5.wwww))))).z;
            precise float4 fxo_shader_fxo_precise_16574 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_16574)).z;
            precise float4 fxo_shader_fxo_precise_16712 = asfloat(r1.zzzz) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_16712)).x;
            precise float4 fxo_shader_fxo_precise_16832 = asfloat(r1.xxxx) * asfloat(r1.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_16832)).z;
            precise float4 fxo_shader_fxo_precise_16952 = mad(asfloat(r1.zzzz), (0.0208351f).xxxx, (-0.085133f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_16952)).w;
            precise float4 fxo_shader_fxo_precise_17086 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (0.180141f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_17086)).w;
            precise float4 fxo_shader_fxo_precise_17224 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (-0.3302995f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_17224)).w;
            precise float4 fxo_shader_fxo_precise_17362 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), (0.999866f).xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_17362)).z;
            precise float4 fxo_shader_fxo_precise_17500 = asfloat(r1.zzzz) * asfloat(r1.xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_17500)).w;
            r2.y = asuint((asfloat((abs(asfloat(r5.yyyy)) < abs(asfloat(r5.wwww))) ? 0xffffffffu : 0u))).y;
            precise float4 fxo_shader_fxo_precise_17720 = mad(asfloat(r1.wwww), (-2.0f).xxxx, (1.5707964f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_17720)).w;
            r1.w = (r2.yyyy & r1.wwww).w;
            precise float4 fxo_shader_fxo_precise_17888 = mad(asfloat(r1.xxxx), asfloat(r1.zzzz), asfloat(r1.wwww));
            r1.x = asuint((fxo_shader_fxo_precise_17888)).x;
            r1.z = asuint((asfloat((asfloat(r5.yyyy) < (-asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).z;
            r1.z = (r1.zzzz & (3226013659u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_18168 = asfloat(r1.zzzz) + asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_18168)).x;
            r1.z = asuint((min(asfloat(r5.yyyy), asfloat(r5.wwww)))).z;
            r1.w = asuint((max(asfloat(r5.yyyy), asfloat(r5.wwww)))).w;
            r1.z = asuint((asfloat((asfloat(r1.zzzz) < (-asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
            r1.w = asuint((asfloat((asfloat(r1.wwww) >= (-asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;
            r1.z = (r1.wwww & r1.zzzz).z;
            r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r1.xxxx)) : asfloat(r1.xxxx))).x;
            precise float4 fxo_shader_fxo_precise_18733 = asfloat(r1.xxxx) * (-0.15915494f).xxxx;
            o5.z = (fxo_shader_fxo_precise_18733).z;
            o0.xyw = (asfloat(r2.xzxw)).xyw;
            o0.z = ((0.0f).xxxx).z;
            o1.xyzw = (asfloat(r0.xyzw)).xyzw;
            o3.xyw = (asfloat(r7.xyxw)).xyw;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            o5.xyw = (float4(1.0f, 1.0f, 0.0f, 0.0f)).xyw;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xy = input.texcoord0;
            v3.xyzw = input.color0;

            r0.x = asuint((dot(v0.xyzx.xyz, v0.xyzx.xyz).xxxx)).x;
            r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_107 = asfloat(r0.xxxx) * v0.yyyy;
            r0.w = asuint((fxo_shader_fxo_precise_107)).w;
            precise float4 fxo_shader_fxo_precise_214 = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz * float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy;
            r1.x = asuint((fxo_shader_fxo_precise_214)).x;
            precise float4 fxo_shader_fxo_precise_458 = mad((-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy), float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz, v0.yyyy);
            r2.y = asuint((fxo_shader_fxo_precise_458)).y;
            r2.xz = asuint((v0.xxzx)).xz;
            precise float4 fxo_shader_fxo_precise_752 = asfloat(r2.xxyz) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
            r1.yzw = asuint((fxo_shader_fxo_precise_752)).yzw;
            precise float4 fxo_shader_fxo_precise_923 = asfloat(r1.yyzw) * float4(0.0f, 0.04f, 0.04f, 0.04f);
            r1.yzw = asuint((fxo_shader_fxo_precise_923)).yzw;
            precise float4 fxo_shader_fxo_precise_1053 = asfloat(r1.zzzz) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1053)).xyzw;
            precise float4 fxo_shader_fxo_precise_1232 = mad(asfloat(r1.yyyy), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_1232)).xyzw;
            precise float4 fxo_shader_fxo_precise_1433 = mad(asfloat(r1.wwww), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_1433)).xyzw;
            precise float4 fxo_shader_fxo_precise_1634 = asfloat(r2.xyzw) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1634)).xyzw;
            r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
            r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_1938 = asfloat(r2.xyzx) * asfloat(r3.xxxx);
            r3.xyz = asuint((fxo_shader_fxo_precise_1938)).xyz;
            precise float4 fxo_shader_fxo_precise_2060 = asfloat(r2.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_2060)).xyz;
            precise float4 fxo_shader_fxo_precise_2237 = asfloat(r2.yyyy) * float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]).xywx;
            r4.xyz = asuint((fxo_shader_fxo_precise_2237)).xyz;
            precise float4 fxo_shader_fxo_precise_2450 = mad(asfloat(r2.xxxx), float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]).xywx, asfloat(r4.xyzx));
            r4.xyz = asuint((fxo_shader_fxo_precise_2450)).xyz;
            precise float4 fxo_shader_fxo_precise_2685 = mad(asfloat(r2.zzzz), float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]).xywx, asfloat(r4.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_2685)).xyz;
            precise float4 fxo_shader_fxo_precise_2920 = mad(asfloat(r2.wwww), float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]).xywx, asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_2920)).xyz;
            r2.w = asuint((dot(asfloat(r3.xyzx).xyz, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz).xxxx)).w;
            r2.w = asuint((asfloat((asfloat(r2.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r2.wwww)).x) != 0u) {
                o0.xyw = (asfloat(r2.xyxz)).xyw;
                o0.z = ((0.0f).xxxx).z;
                o1.xyzw = (asfloat(r0.xyzw)).xyzw;
                o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o5.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
                o2.xy = (v2.xyxx).xy;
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
            r2.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy).xxxx)).w;
            r4.x = asuint((rsqrt(asfloat(r2.wwww)))).x;
            r5.xy = asuint((float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx)).xy;
            precise float4 fxo_shader_fxo_precise_4381 = asfloat(r4.xxxx) * asfloat(r5.xxxy);
            r4.yw = asuint((fxo_shader_fxo_precise_4381)).yw;
            precise float4 fxo_shader_fxo_precise_4501 = asfloat(r4.wyxw) * float4(1.0f, 0.0f, 0.0f, 0.0f);
            r5.xyz = asuint((fxo_shader_fxo_precise_4501)).xyz;
            precise float4 fxo_shader_fxo_precise_4637 = mad(asfloat(r4.xwyx), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r5.xyzx)));
            r5.xyz = asuint((fxo_shader_fxo_precise_4637)).xyz;
            precise float4 fxo_shader_fxo_precise_4798 = (-abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) + (1.0f).xxxx;
            r2.w = asuint((fxo_shader_fxo_precise_4798)).w;
            r2.w = asuint((sqrt(asfloat(r2.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_5021 = mad(abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.0187293f).xxxx, (0.074261f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_5021)).w;
            precise float4 fxo_shader_fxo_precise_5211 = mad(asfloat(r3.wwww), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.2121144f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_5211)).w;
            precise float4 fxo_shader_fxo_precise_5406 = mad(asfloat(r3.wwww), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (1.5707288f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_5406)).w;
            precise float4 fxo_shader_fxo_precise_5601 = asfloat(r2.wwww) * asfloat(r3.wwww);
            r4.x = asuint((fxo_shader_fxo_precise_5601)).x;
            precise float4 fxo_shader_fxo_precise_5719 = mad(asfloat(r4.xxxx), (-2.0f).xxxx, (3.1415927f).xxxx);
            r4.x = asuint((fxo_shader_fxo_precise_5719)).x;
            r4.z = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz < (-float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) ? 0xffffffffu : 0u))).z;
            r4.x = (r4.zzzz & r4.xxxx).x;
            precise float4 fxo_shader_fxo_precise_6086 = mad(asfloat(r3.wwww), asfloat(r2.wwww), asfloat(r4.xxxx));
            r2.w = asuint((fxo_shader_fxo_precise_6086)).w;
            precise float4 fxo_shader_fxo_precise_6226 = asfloat(r2.wwww) * (0.15915494f).xxxx;
            r3.w = asuint((fxo_shader_fxo_precise_6226)).w;
            r4.x = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxx < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_6479 = mad((-asfloat(r2.wwww)), (0.15915494f).xxxx, (1.0f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_6479)).w;
            o6.x = (asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.wwww) : asfloat(r3.wwww)).x;
            r1.y = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).y;
            r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_6821 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy / asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_6821)).y;
            precise float4 fxo_shader_fxo_precise_6994 = mad(asfloat(r1.xxxx), (0.2f).xxxx, (1.0f).xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_6994)).x;
            precise float4 fxo_shader_fxo_precise_7124 = mad(asfloat(r3.yyyy), asfloat(r1.xxxx), (-asfloat(r1.yyyy)));
            r1.z = asuint((fxo_shader_fxo_precise_7124)).z;
            precise float4 fxo_shader_fxo_precise_7267 = asfloat(r3.xxxx) * asfloat(r4.yywy);
            r6.xz = asuint((fxo_shader_fxo_precise_7267)).xz;
            r6.y = asuint(((0.0f).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_7423 = mad(asfloat(r1.zzzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r6.xyxz));
            r3.xyw = asuint((fxo_shader_fxo_precise_7423)).xyw;
            precise float4 fxo_shader_fxo_precise_7581 = mad(asfloat(r3.zzzz), (-asfloat(r5.xyzx)), asfloat(r3.xywx));
            r3.xyz = asuint((fxo_shader_fxo_precise_7581)).xyz;
            r1.z = asuint((dot(asfloat(r3.xzxx).xy, asfloat(r3.xzxx).xy).xxxx)).z;
            r1.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_7850 = asfloat(r1.zzzz) / asfloat(r3.yyyy);
            r1.z = asuint((fxo_shader_fxo_precise_7850)).z;
            r1.w = asuint((min(abs(asfloat(r1.zzzz)), (1.0f).xxxx))).w;
            r2.w = asuint((max(abs(asfloat(r1.zzzz)), (1.0f).xxxx))).w;
            precise float4 fxo_shader_fxo_precise_8096 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_8096)).w;
            precise float4 fxo_shader_fxo_precise_8228 = asfloat(r1.wwww) * asfloat(r2.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_8228)).w;
            precise float4 fxo_shader_fxo_precise_8346 = asfloat(r1.wwww) * asfloat(r1.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_8346)).w;
            precise float4 fxo_shader_fxo_precise_8464 = mad(asfloat(r2.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_8464)).y;
            precise float4 fxo_shader_fxo_precise_8594 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.180141f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_8594)).y;
            precise float4 fxo_shader_fxo_precise_8729 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (-0.3302995f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_8729)).y;
            precise float4 fxo_shader_fxo_precise_8864 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.999866f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_8864)).w;
            precise float4 fxo_shader_fxo_precise_8999 = asfloat(r1.wwww) * asfloat(r2.wwww);
            r3.y = asuint((fxo_shader_fxo_precise_8999)).y;
            r3.w = asuint((asfloat(((1.0f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_9207 = mad(asfloat(r3.yyyy), (-2.0f).xxxx, (1.5707964f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_9207)).y;
            r3.y = (r3.wwww & r3.yyyy).y;
            precise float4 fxo_shader_fxo_precise_9371 = mad(asfloat(r1.wwww), asfloat(r2.wwww), asfloat(r3.yyyy));
            r1.w = asuint((fxo_shader_fxo_precise_9371)).w;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            r1.z = asuint((asfloat((asfloat(r1.zzzz) < (-asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
            r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r1.wwww)) : asfloat(r1.wwww))).z;
            r1.w = asuint((min(abs(asfloat(r3.xxxx)), abs(asfloat(r3.zzzz))))).w;
            r2.w = asuint((((abs(asfloat(r3.xxxx)) >= abs(asfloat(r3.zzzz)) || isnan(abs(asfloat(r3.zzzz)))) ? abs(asfloat(r3.xxxx)) : abs(asfloat(r3.zzzz))))).w;
            precise float4 fxo_shader_fxo_precise_9988 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_9988)).w;
            precise float4 fxo_shader_fxo_precise_10120 = asfloat(r1.wwww) * asfloat(r2.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_10120)).w;
            precise float4 fxo_shader_fxo_precise_10240 = asfloat(r1.wwww) * asfloat(r1.wwww);
            r2.w = asuint((fxo_shader_fxo_precise_10240)).w;
            precise float4 fxo_shader_fxo_precise_10360 = mad(asfloat(r2.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_10360)).y;
            precise float4 fxo_shader_fxo_precise_10492 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.180141f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_10492)).y;
            precise float4 fxo_shader_fxo_precise_10629 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (-0.3302995f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_10629)).y;
            precise float4 fxo_shader_fxo_precise_10766 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.999866f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_10766)).w;
            precise float4 fxo_shader_fxo_precise_10903 = asfloat(r1.wwww) * asfloat(r2.wwww);
            r3.y = asuint((fxo_shader_fxo_precise_10903)).y;
            r3.w = asuint((asfloat((abs(asfloat(r3.xxxx)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_11123 = mad(asfloat(r3.yyyy), (-2.0f).xxxx, (1.5707964f).xxxx);
            r3.y = asuint((fxo_shader_fxo_precise_11123)).y;
            r3.y = (r3.wwww & r3.yyyy).y;
            precise float4 fxo_shader_fxo_precise_11289 = mad(asfloat(r1.wwww), asfloat(r2.wwww), asfloat(r3.yyyy));
            r1.w = asuint((fxo_shader_fxo_precise_11289)).w;
            r2.w = asuint((asfloat((asfloat(r3.xxxx) < (-asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
            r2.w = (r2.wwww & (3226013659u).xxxx).w;
            precise float4 fxo_shader_fxo_precise_11569 = asfloat(r1.wwww) + asfloat(r2.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_11569)).w;
            r2.w = asuint((min(asfloat(r3.xxxx), asfloat(r3.zzzz)))).w;
            r3.x = asuint((max(asfloat(r3.xxxx), asfloat(r3.zzzz)))).x;
            r2.w = asuint((asfloat((asfloat(r2.wwww) < (-asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
            r3.x = asuint((asfloat((asfloat(r3.xxxx) >= (-asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
            r2.w = (r2.wwww & r3.xxxx).w;
            r1.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? (-asfloat(r1.wwww)) : asfloat(r1.wwww))).w;
            precise float4 fxo_shader_fxo_precise_12134 = asfloat(r1.wwww) + (3.1415925f).xxxx;
            r1.w = asuint((fxo_shader_fxo_precise_12134)).w;
            precise float4 fxo_shader_fxo_precise_12249 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 0.3183099f, 0.15915494f);
            r1.zw = asuint((fxo_shader_fxo_precise_12249)).zw;
            o4.xy = (frac(asfloat(r1.wzww))).xy;
            r1.z = asuint((min(abs(asfloat(r4.yyyy)), abs(asfloat(r4.wwww))))).z;
            r1.w = asuint((((abs(asfloat(r4.yyyy)) >= abs(asfloat(r4.wwww)) || isnan(abs(asfloat(r4.wwww)))) ? abs(asfloat(r4.yyyy)) : abs(asfloat(r4.wwww))))).w;
            precise float4 fxo_shader_fxo_precise_12655 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.wwww);
            r1.w = asuint((fxo_shader_fxo_precise_12655)).w;
            precise float4 fxo_shader_fxo_precise_12789 = asfloat(r1.wwww) * asfloat(r1.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_12789)).z;
            precise float4 fxo_shader_fxo_precise_12909 = asfloat(r1.zzzz) * asfloat(r1.zzzz);
            r1.w = asuint((fxo_shader_fxo_precise_12909)).w;
            precise float4 fxo_shader_fxo_precise_13029 = mad(asfloat(r1.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_13029)).w;
            precise float4 fxo_shader_fxo_precise_13161 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (0.180141f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_13161)).w;
            precise float4 fxo_shader_fxo_precise_13298 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (-0.3302995f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_13298)).w;
            precise float4 fxo_shader_fxo_precise_13435 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (0.999866f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_13435)).w;
            precise float4 fxo_shader_fxo_precise_13572 = asfloat(r1.wwww) * asfloat(r1.zzzz);
            r2.w = asuint((fxo_shader_fxo_precise_13572)).w;
            r3.x = asuint((asfloat((abs(asfloat(r4.yyyy)) < abs(asfloat(r4.wwww))) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_13792 = mad(asfloat(r2.wwww), (-2.0f).xxxx, (1.5707964f).xxxx);
            r2.w = asuint((fxo_shader_fxo_precise_13792)).w;
            r2.w = (r3.xxxx & r2.wwww).w;
            precise float4 fxo_shader_fxo_precise_13958 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), asfloat(r2.wwww));
            r1.z = asuint((fxo_shader_fxo_precise_13958)).z;
            r1.w = asuint((asfloat((asfloat(r4.yyyy) < (-asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).w;
            r1.w = (r1.wwww & (3226013659u).xxxx).w;
            precise float4 fxo_shader_fxo_precise_14238 = asfloat(r1.wwww) + asfloat(r1.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_14238)).z;
            r1.w = asuint((min(asfloat(r4.yyyy), asfloat(r4.wwww)))).w;
            r2.w = asuint((max(asfloat(r4.yyyy), asfloat(r4.wwww)))).w;
            r1.w = asuint((asfloat((asfloat(r1.wwww) < (-asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asfloat((asfloat(r2.wwww) >= (-asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
            r1.w = (r1.wwww & r2.wwww).w;
            r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? (-asfloat(r1.zzzz)) : asfloat(r1.zzzz))).z;
            precise float4 fxo_shader_fxo_precise_14803 = asfloat(r1.zzzz) * (-0.15915494f).xxxx;
            o5.z = (fxo_shader_fxo_precise_14803).z;
            o0.xyw = (asfloat(r2.xyxz)).xyw;
            o0.z = ((0.0f).xxxx).z;
            o1.xyzw = (asfloat(r0.xyzw)).xyzw;
            o3.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            o3.w = (asfloat(r1.xxxx)).w;
            o4.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
            o5.xyw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyw;
        }
    }
    else {

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.xy = input.texcoord0;
        v3.xyzw = input.color0;

        r0.x = asuint((dot(v0.xyzx.xyz, v0.xyzx.xyz).xxxx)).x;
        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_107 = asfloat(r0.xxxx) * v0.yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_107)).w;
        precise float4 fxo_shader_fxo_precise_214 = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz * float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy;
        r1.x = asuint((fxo_shader_fxo_precise_214)).x;
        precise float4 fxo_shader_fxo_precise_458 = mad((-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy), float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, parallax, asfloat(occlusionAlphaRef)).zzzz, v0.yyyy);
        r2.y = asuint((fxo_shader_fxo_precise_458)).y;
        r2.xz = asuint((v0.xxzx)).xz;
        precise float4 fxo_shader_fxo_precise_752 = asfloat(r2.xxyz) * float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx;
        r1.yzw = asuint((fxo_shader_fxo_precise_752)).yzw;
        precise float4 fxo_shader_fxo_precise_923 = asfloat(r1.yyzw) * float4(0.0f, 0.04f, 0.04f, 0.04f);
        r1.yzw = asuint((fxo_shader_fxo_precise_923)).yzw;
        precise float4 fxo_shader_fxo_precise_1053 = asfloat(r1.zzzz) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_1053)).xyzw;
        precise float4 fxo_shader_fxo_precise_1232 = mad(asfloat(r1.yyyy), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzw, asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_1232)).xyzw;
        precise float4 fxo_shader_fxo_precise_1433 = mad(asfloat(r1.wwww), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzw, asfloat(r2.xyzw));
        r2.xyzw = asuint((fxo_shader_fxo_precise_1433)).xyzw;
        precise float4 fxo_shader_fxo_precise_1634 = asfloat(r2.xyzw) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzw;
        r2.xyzw = asuint((fxo_shader_fxo_precise_1634)).xyzw;
        r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
        r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_1938 = asfloat(r2.xyzx) * asfloat(r3.xxxx);
        r3.xyz = asuint((fxo_shader_fxo_precise_1938)).xyz;
        precise float4 fxo_shader_fxo_precise_2060 = asfloat(r2.xyzx) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_2060)).xyz;
        precise float4 fxo_shader_fxo_precise_2237 = asfloat(r2.yyyy) * float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]).xywx;
        r4.xyz = asuint((fxo_shader_fxo_precise_2237)).xyz;
        precise float4 fxo_shader_fxo_precise_2450 = mad(asfloat(r2.xxxx), float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]).xywx, asfloat(r4.xyzx));
        r4.xyz = asuint((fxo_shader_fxo_precise_2450)).xyz;
        precise float4 fxo_shader_fxo_precise_2685 = mad(asfloat(r2.zzzz), float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]).xywx, asfloat(r4.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_2685)).xyz;
        precise float4 fxo_shader_fxo_precise_2920 = mad(asfloat(r2.wwww), float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]).xywx, asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_2920)).xyz;
        r2.w = asuint((dot(asfloat(r3.xyzx).xyz, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xyzx.xyz).xxxx)).w;
        r2.w = asuint((asfloat((asfloat(r2.wwww) < (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
        if (asuint((asfloat(r2.wwww)).x) != 0u) {
            o0.xyw = (asfloat(r2.xyxz)).xyw;
            o0.z = ((0.0f).xxxx).z;
            o1.xyzw = (asfloat(r0.xyzw)).xyzw;
            o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
            o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
            o5.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
            o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
            o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
            o2.xy = (v2.xyxx).xy;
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
        r2.w = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy).xxxx)).w;
        r4.x = asuint((rsqrt(asfloat(r2.wwww)))).x;
        r5.xy = asuint((float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx)).xy;
        precise float4 fxo_shader_fxo_precise_4381 = asfloat(r4.xxxx) * asfloat(r5.xxxy);
        r4.yw = asuint((fxo_shader_fxo_precise_4381)).yw;
        precise float4 fxo_shader_fxo_precise_4501 = asfloat(r4.wyxw) * float4(1.0f, 0.0f, 0.0f, 0.0f);
        r5.xyz = asuint((fxo_shader_fxo_precise_4501)).xyz;
        precise float4 fxo_shader_fxo_precise_4637 = mad(asfloat(r4.xwyx), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r5.xyzx)));
        r5.xyz = asuint((fxo_shader_fxo_precise_4637)).xyz;
        precise float4 fxo_shader_fxo_precise_4798 = (-abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) + (1.0f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_4798)).w;
        r2.w = asuint((sqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_5021 = mad(abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.0187293f).xxxx, (0.074261f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_5021)).w;
        precise float4 fxo_shader_fxo_precise_5211 = mad(asfloat(r3.wwww), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (-0.2121144f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_5211)).w;
        precise float4 fxo_shader_fxo_precise_5406 = mad(asfloat(r3.wwww), abs(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz), (1.5707288f).xxxx);
        r3.w = asuint((fxo_shader_fxo_precise_5406)).w;
        precise float4 fxo_shader_fxo_precise_5601 = asfloat(r2.wwww) * asfloat(r3.wwww);
        r4.x = asuint((fxo_shader_fxo_precise_5601)).x;
        precise float4 fxo_shader_fxo_precise_5719 = mad(asfloat(r4.xxxx), (-2.0f).xxxx, (3.1415927f).xxxx);
        r4.x = asuint((fxo_shader_fxo_precise_5719)).x;
        r4.z = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz < (-float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz)) ? 0xffffffffu : 0u))).z;
        r4.x = (r4.zzzz & r4.xxxx).x;
        precise float4 fxo_shader_fxo_precise_6086 = mad(asfloat(r3.wwww), asfloat(r2.wwww), asfloat(r4.xxxx));
        r2.w = asuint((fxo_shader_fxo_precise_6086)).w;
        precise float4 fxo_shader_fxo_precise_6226 = asfloat(r2.wwww) * (0.15915494f).xxxx;
        r3.w = asuint((fxo_shader_fxo_precise_6226)).w;
        r4.x = asuint((asfloat((float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxx < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_6479 = mad((-asfloat(r2.wwww)), (0.15915494f).xxxx, (1.0f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_6479)).w;
        o6.x = (asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.wwww) : asfloat(r3.wwww)).x;
        r1.y = asuint((dot(asfloat(r1.yzwy).xyz, asfloat(r1.yzwy).xyz).xxxx)).y;
        r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
        precise float4 fxo_shader_fxo_precise_6821 = float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).yyyy / asfloat(r1.yyyy);
        r1.y = asuint((fxo_shader_fxo_precise_6821)).y;
        precise float4 fxo_shader_fxo_precise_6994 = mad(asfloat(r1.xxxx), (0.2f).xxxx, (1.0f).xxxx);
        r1.x = asuint((fxo_shader_fxo_precise_6994)).x;
        precise float4 fxo_shader_fxo_precise_7124 = mad(asfloat(r3.yyyy), asfloat(r1.xxxx), (-asfloat(r1.yyyy)));
        r1.z = asuint((fxo_shader_fxo_precise_7124)).z;
        precise float4 fxo_shader_fxo_precise_7267 = asfloat(r3.xxxx) * asfloat(r4.yywy);
        r6.xz = asuint((fxo_shader_fxo_precise_7267)).xz;
        r6.y = asuint(((0.0f).xxxx)).y;
        precise float4 fxo_shader_fxo_precise_7423 = mad(asfloat(r1.zzzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r6.xyxz));
        r3.xyw = asuint((fxo_shader_fxo_precise_7423)).xyw;
        precise float4 fxo_shader_fxo_precise_7581 = mad(asfloat(r3.zzzz), (-asfloat(r5.xyzx)), asfloat(r3.xywx));
        r3.xyz = asuint((fxo_shader_fxo_precise_7581)).xyz;
        r1.z = asuint((dot(asfloat(r3.xzxx).xy, asfloat(r3.xzxx).xy).xxxx)).z;
        r1.z = asuint((sqrt(asfloat(r1.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_7850 = asfloat(r1.zzzz) / asfloat(r3.yyyy);
        r1.z = asuint((fxo_shader_fxo_precise_7850)).z;
        r1.w = asuint((min(abs(asfloat(r1.zzzz)), (1.0f).xxxx))).w;
        r2.w = asuint((max(abs(asfloat(r1.zzzz)), (1.0f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_8096 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_8096)).w;
        precise float4 fxo_shader_fxo_precise_8228 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_8228)).w;
        precise float4 fxo_shader_fxo_precise_8346 = asfloat(r1.wwww) * asfloat(r1.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_8346)).w;
        precise float4 fxo_shader_fxo_precise_8464 = mad(asfloat(r2.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_8464)).y;
        precise float4 fxo_shader_fxo_precise_8594 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.180141f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_8594)).y;
        precise float4 fxo_shader_fxo_precise_8729 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (-0.3302995f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_8729)).y;
        precise float4 fxo_shader_fxo_precise_8864 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.999866f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_8864)).w;
        precise float4 fxo_shader_fxo_precise_8999 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r3.y = asuint((fxo_shader_fxo_precise_8999)).y;
        r3.w = asuint((asfloat(((1.0f).xxxx < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_9207 = mad(asfloat(r3.yyyy), (-2.0f).xxxx, (1.5707964f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_9207)).y;
        r3.y = (r3.wwww & r3.yyyy).y;
        precise float4 fxo_shader_fxo_precise_9371 = mad(asfloat(r1.wwww), asfloat(r2.wwww), asfloat(r3.yyyy));
        r1.w = asuint((fxo_shader_fxo_precise_9371)).w;
        r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
        r1.z = asuint((asfloat((asfloat(r1.zzzz) < (-asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
        r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r1.wwww)) : asfloat(r1.wwww))).z;
        r1.w = asuint((min(abs(asfloat(r3.xxxx)), abs(asfloat(r3.zzzz))))).w;
        r2.w = asuint((((abs(asfloat(r3.xxxx)) >= abs(asfloat(r3.zzzz)) || isnan(abs(asfloat(r3.zzzz)))) ? abs(asfloat(r3.xxxx)) : abs(asfloat(r3.zzzz))))).w;
        precise float4 fxo_shader_fxo_precise_9988 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_9988)).w;
        precise float4 fxo_shader_fxo_precise_10120 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_10120)).w;
        precise float4 fxo_shader_fxo_precise_10240 = asfloat(r1.wwww) * asfloat(r1.wwww);
        r2.w = asuint((fxo_shader_fxo_precise_10240)).w;
        precise float4 fxo_shader_fxo_precise_10360 = mad(asfloat(r2.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_10360)).y;
        precise float4 fxo_shader_fxo_precise_10492 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.180141f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_10492)).y;
        precise float4 fxo_shader_fxo_precise_10629 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (-0.3302995f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_10629)).y;
        precise float4 fxo_shader_fxo_precise_10766 = mad(asfloat(r2.wwww), asfloat(r3.yyyy), (0.999866f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_10766)).w;
        precise float4 fxo_shader_fxo_precise_10903 = asfloat(r1.wwww) * asfloat(r2.wwww);
        r3.y = asuint((fxo_shader_fxo_precise_10903)).y;
        r3.w = asuint((asfloat((abs(asfloat(r3.xxxx)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_11123 = mad(asfloat(r3.yyyy), (-2.0f).xxxx, (1.5707964f).xxxx);
        r3.y = asuint((fxo_shader_fxo_precise_11123)).y;
        r3.y = (r3.wwww & r3.yyyy).y;
        precise float4 fxo_shader_fxo_precise_11289 = mad(asfloat(r1.wwww), asfloat(r2.wwww), asfloat(r3.yyyy));
        r1.w = asuint((fxo_shader_fxo_precise_11289)).w;
        r2.w = asuint((asfloat((asfloat(r3.xxxx) < (-asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
        r2.w = (r2.wwww & (3226013659u).xxxx).w;
        precise float4 fxo_shader_fxo_precise_11569 = asfloat(r1.wwww) + asfloat(r2.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_11569)).w;
        r2.w = asuint((min(asfloat(r3.xxxx), asfloat(r3.zzzz)))).w;
        r3.x = asuint((max(asfloat(r3.xxxx), asfloat(r3.zzzz)))).x;
        r2.w = asuint((asfloat((asfloat(r2.wwww) < (-asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
        r3.x = asuint((asfloat((asfloat(r3.xxxx) >= (-asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
        r2.w = (r2.wwww & r3.xxxx).w;
        r1.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? (-asfloat(r1.wwww)) : asfloat(r1.wwww))).w;
        precise float4 fxo_shader_fxo_precise_12134 = asfloat(r1.wwww) + (3.1415925f).xxxx;
        r1.w = asuint((fxo_shader_fxo_precise_12134)).w;
        precise float4 fxo_shader_fxo_precise_12249 = asfloat(r1.zzzw) * float4(0.0f, 0.0f, 0.3183099f, 0.15915494f);
        r1.zw = asuint((fxo_shader_fxo_precise_12249)).zw;
        o4.xy = (frac(asfloat(r1.wzww))).xy;
        r1.z = asuint((min(abs(asfloat(r4.yyyy)), abs(asfloat(r4.wwww))))).z;
        r1.w = asuint((((abs(asfloat(r4.yyyy)) >= abs(asfloat(r4.wwww)) || isnan(abs(asfloat(r4.wwww)))) ? abs(asfloat(r4.yyyy)) : abs(asfloat(r4.wwww))))).w;
        precise float4 fxo_shader_fxo_precise_12655 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_12655)).w;
        precise float4 fxo_shader_fxo_precise_12789 = asfloat(r1.wwww) * asfloat(r1.zzzz);
        r1.z = asuint((fxo_shader_fxo_precise_12789)).z;
        precise float4 fxo_shader_fxo_precise_12909 = asfloat(r1.zzzz) * asfloat(r1.zzzz);
        r1.w = asuint((fxo_shader_fxo_precise_12909)).w;
        precise float4 fxo_shader_fxo_precise_13029 = mad(asfloat(r1.wwww), (0.0208351f).xxxx, (-0.085133f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_13029)).w;
        precise float4 fxo_shader_fxo_precise_13161 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (0.180141f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_13161)).w;
        precise float4 fxo_shader_fxo_precise_13298 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (-0.3302995f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_13298)).w;
        precise float4 fxo_shader_fxo_precise_13435 = mad(asfloat(r1.wwww), asfloat(r2.wwww), (0.999866f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_13435)).w;
        precise float4 fxo_shader_fxo_precise_13572 = asfloat(r1.wwww) * asfloat(r1.zzzz);
        r2.w = asuint((fxo_shader_fxo_precise_13572)).w;
        r3.x = asuint((asfloat((abs(asfloat(r4.yyyy)) < abs(asfloat(r4.wwww))) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_13792 = mad(asfloat(r2.wwww), (-2.0f).xxxx, (1.5707964f).xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_13792)).w;
        r2.w = (r3.xxxx & r2.wwww).w;
        precise float4 fxo_shader_fxo_precise_13958 = mad(asfloat(r1.zzzz), asfloat(r1.wwww), asfloat(r2.wwww));
        r1.z = asuint((fxo_shader_fxo_precise_13958)).z;
        r1.w = asuint((asfloat((asfloat(r4.yyyy) < (-asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).w;
        r1.w = (r1.wwww & (3226013659u).xxxx).w;
        precise float4 fxo_shader_fxo_precise_14238 = asfloat(r1.wwww) + asfloat(r1.zzzz);
        r1.z = asuint((fxo_shader_fxo_precise_14238)).z;
        r1.w = asuint((min(asfloat(r4.yyyy), asfloat(r4.wwww)))).w;
        r2.w = asuint((max(asfloat(r4.yyyy), asfloat(r4.wwww)))).w;
        r1.w = asuint((asfloat((asfloat(r1.wwww) < (-asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;
        r2.w = asuint((asfloat((asfloat(r2.wwww) >= (-asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
        r1.w = (r1.wwww & r2.wwww).w;
        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? (-asfloat(r1.zzzz)) : asfloat(r1.zzzz))).z;
        precise float4 fxo_shader_fxo_precise_14803 = asfloat(r1.zzzz) * (-0.15915494f).xxxx;
        o5.z = (fxo_shader_fxo_precise_14803).z;
        o0.xyw = (asfloat(r2.xyxz)).xyw;
        o0.z = ((0.0f).xxxx).z;
        o1.xyzw = (asfloat(r0.xyzw)).xyzw;
        o3.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        o3.w = (asfloat(r1.xxxx)).w;
        o4.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
        o5.xyw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyw;
    }
    o6.zw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).zw;
    o6.y = (asfloat(r1.yyyy)).y;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            o7.xyzw = (asfloat(r6.xyzw)).xyzw;
        }
        else {
            o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        }
    }
    else {
        o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    }
    o2.xy = (v2.xyxx).xy;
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
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == false) {
                if (fxo_selection0 == true) {
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;
                    uint4 r5 = 0u;
                    uint4 r6 = 0u;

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
                    r1.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
                    r0.x = asuint((asfloat(((0.69f).xxxx < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        r0.x = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy).xxxx)).x;
                        r2.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        r3.yw = asuint((float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xxxz)).yw;
                        r3.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_895 = asfloat(r2.xxxx) * asfloat(r3.yyzw);
                        r2.yzw = asuint((fxo_shader_fxo_precise_895)).yzw;
                        precise float4 fxo_shader_fxo_precise_1023 = asfloat(r2.wyxw) * float4(1.0f, 0.0f, 0.0f, 0.0f);
                        r3.xyz = asuint((fxo_shader_fxo_precise_1023)).xyz;
                        precise float4 fxo_shader_fxo_precise_1163 = mad(asfloat(r2.xwyx), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r3.xyzx)));
                        r3.xyz = asuint((fxo_shader_fxo_precise_1163)).xyz;
                        precise float4 fxo_shader_fxo_precise_1328 = saturate(mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_horizon, g_direction, g_flip, g_horizontalFlip).xxxx)));
                        r0.x = asuint((fxo_shader_fxo_precise_1328)).x;
                        r0.z = asuint((log2(asfloat(r0.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_1585 = asfloat(r0.zzzz) * (0.125f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_1585)).z;
                        r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_1757 = asfloat(r0.xxxx) * (0.5f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1757)).x;
                        precise float4 fxo_shader_fxo_precise_1878 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-asfloat(r2.xxxx)));
                        r0.x = asuint((fxo_shader_fxo_precise_1878)).x;
                        precise float4 fxo_shader_fxo_precise_2029 = asfloat(r0.xxxx) * float4(g_yBias, g_xBias, g_frequency, g_speed).wwww;
                        r0.x = asuint((fxo_shader_fxo_precise_2029)).x;
                        precise float4 fxo_shader_fxo_precise_2190 = asfloat(r0.xxxx) * (0.5f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_2190)).z;
                        precise float4 fxo_shader_fxo_precise_2311 = mad(asfloat(r0.xxxx), v3.xxyx, (-asfloat(r0.zzzz)));
                        r0.xz = asuint((fxo_shader_fxo_precise_2311)).xz;
                        precise float4 fxo_shader_fxo_precise_2455 = mad(asfloat(r1.yyyy), v3.wwww, (-v6.yyyy));
                        r1.w = asuint((fxo_shader_fxo_precise_2455)).w;
                        precise float4 fxo_shader_fxo_precise_2588 = mad(v7.xyzx, asfloat(r0.xxxx), asfloat(r1.xwzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_2588)).xyz;
                        precise float4 fxo_shader_fxo_precise_2731 = asfloat(r4.yyyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
                        r5.xyz = asuint((fxo_shader_fxo_precise_2731)).xyz;
                        precise float4 fxo_shader_fxo_precise_2875 = mad(asfloat(r4.xxxx), asfloat(r2.yzyw), asfloat(r5.xyxz));
                        r4.xyw = asuint((fxo_shader_fxo_precise_2875)).xyw;
                        precise float4 fxo_shader_fxo_precise_3027 = mad(asfloat(r4.zzzz), (-asfloat(r3.xyzx)), asfloat(r4.xywx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_3027)).xyz;
                        precise float4 fxo_shader_fxo_precise_3182 = mad(v7.xyzx, asfloat(r0.zzzz), asfloat(r1.xwzx));
                        r5.xyz = asuint((fxo_shader_fxo_precise_3182)).xyz;
                        precise float4 fxo_shader_fxo_precise_3325 = asfloat(r5.yyyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
                        r6.xyz = asuint((fxo_shader_fxo_precise_3325)).xyz;
                        precise float4 fxo_shader_fxo_precise_3469 = mad(asfloat(r5.xxxx), asfloat(r2.yzwy), asfloat(r6.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_3469)).xyz;
                        precise float4 fxo_shader_fxo_precise_3621 = mad(asfloat(r5.zzzz), (-asfloat(r3.xyzx)), asfloat(r2.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_3621)).xyz;
                        r0.x = asuint((dot(asfloat(r4.xzxx).xy, asfloat(r4.xzxx).xy).xxxx)).x;
                        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3906 = asfloat(r0.xxxx) / asfloat(r4.yyyy);
                        r3.y = asuint((fxo_shader_fxo_precise_3906)).y;
                        r0.x = asuint((dot(asfloat(r2.xzxx).xy, asfloat(r2.xzxx).xy).xxxx)).x;
                        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_4162 = asfloat(r0.xxxx) / asfloat(r2.yyyy);
                        r3.w = asuint((fxo_shader_fxo_precise_4162)).w;
                        r0.xz = asuint((min(abs(asfloat(r3.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
                        r3.xz = asuint((max(abs(asfloat(r3.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
                        precise float4 fxo_shader_fxo_precise_4466 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.xxzx);
                        r3.xz = asuint((fxo_shader_fxo_precise_4466)).xz;
                        precise float4 fxo_shader_fxo_precise_4608 = asfloat(r0.xxzx) * asfloat(r3.xxzx);
                        r0.xz = asuint((fxo_shader_fxo_precise_4608)).xz;
                        precise float4 fxo_shader_fxo_precise_4736 = asfloat(r0.xxzx) * asfloat(r0.xxzx);
                        r3.xz = asuint((fxo_shader_fxo_precise_4736)).xz;
                        precise float4 fxo_shader_fxo_precise_4864 = mad(asfloat(r3.xzxx), float4(0.0208351f, 0.0208351f, 0.0f, 0.0f), float4(-0.085133f, -0.085133f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_4864)).xy;
                        precise float4 fxo_shader_fxo_precise_5042 = mad(asfloat(r3.xzxx), asfloat(r5.xyxx), float4(0.180141f, 0.180141f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5042)).xy;
                        precise float4 fxo_shader_fxo_precise_5206 = mad(asfloat(r3.xzxx), asfloat(r5.xyxx), float4(-0.3302995f, -0.3302995f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5206)).xy;
                        precise float4 fxo_shader_fxo_precise_5370 = mad(asfloat(r3.xxzx), asfloat(r5.xxyx), float4(0.999866f, 0.0f, 0.999866f, 0.0f));
                        r3.xz = asuint((fxo_shader_fxo_precise_5370)).xz;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r0.xzxx) * asfloat(r3.xzxx);
                        r5.xy = asuint((fxo_shader_fxo_precise_5534)).xy;
                        r5.zw = asuint((asfloat((float4(0.0f, 0.0f, 1.0f, 1.0f) < abs(asfloat(r3.yyyw))) ? 0xffffffffu : 0u))).zw;
                        precise float4 fxo_shader_fxo_precise_5777 = mad(asfloat(r5.xyxx), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(1.5707964f, 1.5707964f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5777)).xy;
                        r5.xy = (r5.zwzz & r5.xyxx).xy;
                        precise float4 fxo_shader_fxo_precise_5995 = mad(asfloat(r0.xxzx), asfloat(r3.xxzx), asfloat(r5.xxyx));
                        r0.xz = asuint((fxo_shader_fxo_precise_5995)).xz;
                        r3.xy = asuint((min(asfloat(r3.ywyy), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
                        r3.xy = asuint((asfloat((asfloat(r3.xyxx) < (-asfloat(r3.xyxx))) ? 0xffffffffu : 0u))).xy;
                        r0.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? (-asfloat(r0.xxzx)) : asfloat(r0.xxzx))).xz;
                        precise float4 fxo_shader_fxo_precise_6430 = asfloat(r0.xxzx) * float4(0.3183099f, 0.0f, 0.3183099f, 0.0f);
                        r0.xz = asuint((fxo_shader_fxo_precise_6430)).xz;
                        r4.w = asuint((asfloat(r2.zzzz))).w;
                        r2.w = asuint((asfloat(r4.xxxx))).w;
                        r2.yz = asuint((min(abs(asfloat(r2.wwxw)), abs(asfloat(r4.zzwz))))).yz;
                        r3.xy = asuint((((abs(asfloat(r2.wxww)) >= abs(asfloat(r4.zwzz)) || isnan(abs(asfloat(r4.zwzz)))) ? abs(asfloat(r2.wxww)) : abs(asfloat(r4.zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_6903 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.xyxx);
                        r3.xy = asuint((fxo_shader_fxo_precise_6903)).xy;
                        precise float4 fxo_shader_fxo_precise_7045 = asfloat(r2.yyzy) * asfloat(r3.xxyx);
                        r2.yz = asuint((fxo_shader_fxo_precise_7045)).yz;
                        precise float4 fxo_shader_fxo_precise_7173 = asfloat(r2.yzyy) * asfloat(r2.yzyy);
                        r3.xy = asuint((fxo_shader_fxo_precise_7173)).xy;
                        precise float4 fxo_shader_fxo_precise_7301 = mad(asfloat(r3.xxxy), float4(0.0f, 0.0f, 0.0208351f, 0.0208351f), float4(0.0f, 0.0f, -0.085133f, -0.085133f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7301)).zw;
                        precise float4 fxo_shader_fxo_precise_7479 = mad(asfloat(r3.xxxy), asfloat(r3.zzzw), float4(0.0f, 0.0f, 0.180141f, 0.180141f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7479)).zw;
                        precise float4 fxo_shader_fxo_precise_7643 = mad(asfloat(r3.xxxy), asfloat(r3.zzzw), float4(0.0f, 0.0f, -0.3302995f, -0.3302995f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7643)).zw;
                        precise float4 fxo_shader_fxo_precise_7807 = mad(asfloat(r3.xyxx), asfloat(r3.zwzz), float4(0.999866f, 0.999866f, 0.0f, 0.0f));
                        r3.xy = asuint((fxo_shader_fxo_precise_7807)).xy;
                        precise float4 fxo_shader_fxo_precise_7971 = asfloat(r2.yyyz) * asfloat(r3.xxxy);
                        r3.zw = asuint((fxo_shader_fxo_precise_7971)).zw;
                        r4.xy = asuint((asfloat((abs(asfloat(r2.wxww)) < abs(asfloat(r4.zwzz))) ? 0xffffffffu : 0u))).xy;
                        precise float4 fxo_shader_fxo_precise_8205 = mad(asfloat(r3.zzzw), float4(0.0f, 0.0f, -2.0f, -2.0f), float4(0.0f, 0.0f, 1.5707964f, 1.5707964f));
                        r3.zw = asuint((fxo_shader_fxo_precise_8205)).zw;
                        r3.zw = (r4.xxxy & r3.zzzw).zw;
                        precise float4 fxo_shader_fxo_precise_8428 = mad(asfloat(r2.yyzy), asfloat(r3.xxyx), asfloat(r3.zzwz));
                        r2.yz = asuint((fxo_shader_fxo_precise_8428)).yz;
                        r3.xy = asuint((asfloat((asfloat(r2.wxww) < (-asfloat(r2.wxww))) ? 0xffffffffu : 0u))).xy;
                        r3.xy = (r3.xyxx & uint4(3226013659u, 3226013659u, 0u, 0u)).xy;
                        precise float4 fxo_shader_fxo_precise_8749 = asfloat(r2.yyzy) + asfloat(r3.xxyx);
                        r2.yz = asuint((fxo_shader_fxo_precise_8749)).yz;
                        r3.xy = asuint((min(asfloat(r2.wxww), asfloat(r4.zwzz)))).xy;
                        r2.xw = asuint((max(asfloat(r2.wwwx), asfloat(r4.zzzw)))).xw;
                        r3.xy = asuint((asfloat((asfloat(r3.xyxx) < (-asfloat(r3.xyxx))) ? 0xffffffffu : 0u))).xy;
                        r2.xw = asuint((asfloat((asfloat(r2.xxxw) >= (-asfloat(r2.xxxw))) ? 0xffffffffu : 0u))).xw;
                        r2.xw = (r2.xxxw & r3.xxxy).xw;
                        r2.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? (-asfloat(r2.yzyy)) : asfloat(r2.yzyy))).xy;
                        precise float4 fxo_shader_fxo_precise_9358 = asfloat(r2.xyxx) + float4(3.1415925f, 3.1415925f, 0.0f, 0.0f);
                        r2.xy = asuint((fxo_shader_fxo_precise_9358)).xy;
                        precise float4 fxo_shader_fxo_precise_9504 = asfloat(r2.xyxx) * float4(0.15915494f, 0.15915494f, 0.0f, 0.0f);
                        r2.xy = asuint((fxo_shader_fxo_precise_9504)).xy;
                        r2.xz = asuint((frac(asfloat(r2.xxyx)))).xz;
                        r2.yw = asuint((frac(asfloat(r0.xxxz)))).yw;
                        precise float4 fxo_shader_fxo_precise_9756 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-0.69f).xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9756)).x;
                        precise float4 fxo_shader_fxo_precise_9900 = saturate(asfloat(r0.xxxx) * (100.0001f).xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9900)).x;
                        precise float4 fxo_shader_fxo_precise_10032 = asfloat(r2.xyzw) + (-v4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_10032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_10160 = mad(asfloat(r0.xxxx), asfloat(r2.xzyw), v4.xzyw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_10160)).xyzw;
                    }
                    else {
                        r0.xyzw = asuint((v4.xzyw)).xyzw;
                    }
                    precise float4 fxo_shader_fxo_precise_10372 = (-asfloat(r0.xyxx)) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_10372)).xy;
                    precise float4 fxo_shader_fxo_precise_10515 = asfloat(r0.xyxx) + (-v5.zzzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_10515)).xy;
                    r2.xyzw = asuint((frac(asfloat(r0.xzyw)))).xyzw;
                    r0.xz = asuint((float4(1.0f, 0.0f, 1.0f, 0.0f))).xz;
                    r0.yw = asuint((float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx)).yw;
                    precise float4 fxo_shader_fxo_precise_10823 = asfloat(r0.wwww) * asfloat(r2.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_10823)).w;
                    precise float4 fxo_shader_fxo_precise_10943 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                    r3.xz = asuint((fxo_shader_fxo_precise_10943)).xz;
                    r3.y = asuint(((0.0f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_11131 = mad(asfloat(r2.xyzx), asfloat(r0.xyzx), (-asfloat(r3.xyzx)));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11131)).xyz;
                    r2.yz = asuint((frac(asfloat(r0.xxyx)))).yz;
                    precise float4 fxo_shader_fxo_precise_11329 = float4(g_secondLDir, g_toneMapExposureForward, g_toneMapBurnValueForward, 0.0f).xxxx * (0.017453294f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_11329)).x;
                    precise float4 fxo_shader_fxo_precise_11513 = mad(asfloat(r0.zzzz), float4(g_horizon, g_direction, g_flip, g_horizontalFlip).zzzz, asfloat(r0.xxxx));
                    r0.x = asuint((fxo_shader_fxo_precise_11513)).x;
                    r0.x = asuint((frac(asfloat(r0.xxxx)))).x;
                    r3.z = asuint((frac(asfloat(r0.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_11794 = mad(asfloat(r2.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_11794)).y;
                    precise float4 fxo_shader_fxo_precise_11928 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.yyyy), asfloat(r2.yyyy));
                    r2.x = asuint((fxo_shader_fxo_precise_11928)).x;
                    precise float4 fxo_shader_fxo_precise_12115 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_12115)).y;
                    precise float4 fxo_shader_fxo_precise_12249 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.yyyy), asfloat(r0.xxxx));
                    r3.x = asuint((fxo_shader_fxo_precise_12249)).x;
                    r0.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r2.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    r3.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r3.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12658 = asfloat(r2.xzxx) * float4(27.0f, 10.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_12658)).xy;
                    r2.xyzw = asuint((tex2Dlod(g_maskMapSmlSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12914 = mad(v3.zzzz, (2.0f).xxxx, asfloat(r2.yyyy));
                    r0.w = asuint((fxo_shader_fxo_precise_12914)).w;
                    precise float4 fxo_shader_fxo_precise_13043 = saturate(asfloat(r0.wwww) + (-1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_13043)).w;
                    precise float4 fxo_shader_fxo_precise_13169 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
                    r1.w = asuint((fxo_shader_fxo_precise_13169)).w;
                    precise float4 fxo_shader_fxo_precise_13289 = (-asfloat(r0.wwww)) + v3.zzzz;
                    r2.x = asuint((fxo_shader_fxo_precise_13289)).x;
                    precise float4 fxo_shader_fxo_precise_13403 = mad(asfloat(r1.wwww), asfloat(r2.xxxx), asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_13403)).w;
                    precise float4 fxo_shader_fxo_precise_13545 = (-asfloat(r0.xyzx)) + asfloat(r3.xyzx);
                    r2.xyz = asuint((fxo_shader_fxo_precise_13545)).xyz;
                    precise float4 fxo_shader_fxo_precise_13672 = mad(asfloat(r0.wwww), asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_13672)).xyz;
                    precise float4 fxo_shader_fxo_precise_13818 = asfloat(r0.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                    r2.xyz = asuint((fxo_shader_fxo_precise_13818)).xyz;
                    r0.w = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).w;
                    r1.x = asuint((saturate(dot(asfloat(r1.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_14394 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_14394)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_14561 = mad(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx, asfloat(r0.wwww), float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_14561)).xyz;
                    precise float4 fxo_shader_fxo_precise_14961 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_14961)).w;
                    precise float4 fxo_shader_fxo_precise_15218 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_15218)).w;
                    precise float4 fxo_shader_fxo_precise_15491 = asfloat(r0.wwww) * asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_15491)).w;
                    precise float4 fxo_shader_fxo_precise_15611 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_15611)).w;
                    precise float4 fxo_shader_fxo_precise_15874 = mad((-asfloat(r0.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r1.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_15874)).xyz;
                    precise float4 fxo_shader_fxo_precise_16078 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r2.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_16078)).xyz;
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
                    precise float4 fxo_shader_fxo_precise_1364 = (-v4.xxxx) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_1364)).w;
                    precise float4 fxo_shader_fxo_precise_1470 = asfloat(r0.wwww) + (-v5.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_1470)).w;
                    r1.y = asuint((frac(asfloat(r0.wwww)))).y;
                    r0.w = asuint((frac(v4.yyyy))).w;
                    precise float4 fxo_shader_fxo_precise_1667 = asfloat(r0.wwww) * float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_1667)).z;
                    precise float4 fxo_shader_fxo_precise_1820 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_1820)).y;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_2002 = asfloat(r1.yzyy) + (-asfloat(r2.yzyy));
                    r1.xy = asuint((fxo_shader_fxo_precise_2002)).xy;
                }
            }
        }
        else {
            if (fxo_selection1 == false) {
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
                precise float4 fxo_shader_fxo_precise_1364 = (-v4.xxxx) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_1364)).w;
                precise float4 fxo_shader_fxo_precise_1470 = asfloat(r0.wwww) + (-v5.zzzz);
                r0.w = asuint((fxo_shader_fxo_precise_1470)).w;
                r1.y = asuint((frac(asfloat(r0.wwww)))).y;
                r0.w = asuint((frac(v4.yyyy))).w;
                precise float4 fxo_shader_fxo_precise_1667 = asfloat(r0.wwww) * float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_1667)).z;
                precise float4 fxo_shader_fxo_precise_1820 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                r2.y = asuint((fxo_shader_fxo_precise_1820)).y;
                r2.z = asuint(((0.0f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_2002 = asfloat(r1.yzyy) + (-asfloat(r2.yzyy));
                r1.xy = asuint((fxo_shader_fxo_precise_2002)).xy;
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == false) {
                if (fxo_selection0 == true) {
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;
                    uint4 r5 = 0u;
                    uint4 r6 = 0u;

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
                    r1.xyz = asuint((fxo_shader_fxo_precise_290)).xyz;
                    r0.x = asuint((asfloat(((0.69f).xxxx < asfloat(r1.yyyy)) ? 0xffffffffu : 0u))).x;
                    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                        r0.x = asuint((dot(float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy, float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xzxx.xy).xxxx)).x;
                        r2.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
                        r3.yw = asuint((float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f).xxxz)).yw;
                        r3.z = asuint(((0.0f).xxxx)).z;
                        precise float4 fxo_shader_fxo_precise_895 = asfloat(r2.xxxx) * asfloat(r3.yyzw);
                        r2.yzw = asuint((fxo_shader_fxo_precise_895)).yzw;
                        precise float4 fxo_shader_fxo_precise_1023 = asfloat(r2.wyxw) * float4(1.0f, 0.0f, 0.0f, 0.0f);
                        r3.xyz = asuint((fxo_shader_fxo_precise_1023)).xyz;
                        precise float4 fxo_shader_fxo_precise_1163 = mad(asfloat(r2.xwyx), float4(0.0f, 0.0f, 1.0f, 0.0f), (-asfloat(r3.xyzx)));
                        r3.xyz = asuint((fxo_shader_fxo_precise_1163)).xyz;
                        precise float4 fxo_shader_fxo_precise_1328 = saturate(mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-float4(g_horizon, g_direction, g_flip, g_horizontalFlip).xxxx)));
                        r0.x = asuint((fxo_shader_fxo_precise_1328)).x;
                        r0.z = asuint((log2(asfloat(r0.xxxx)))).z;
                        precise float4 fxo_shader_fxo_precise_1585 = asfloat(r0.zzzz) * (0.125f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_1585)).z;
                        r0.z = asuint((exp2(asfloat(r0.zzzz)))).z;
                        precise float4 fxo_shader_fxo_precise_1757 = asfloat(r0.xxxx) * (0.5f).xxxx;
                        r2.x = asuint((fxo_shader_fxo_precise_1757)).x;
                        precise float4 fxo_shader_fxo_precise_1878 = mad(asfloat(r0.xxxx), asfloat(r0.zzzz), (-asfloat(r2.xxxx)));
                        r0.x = asuint((fxo_shader_fxo_precise_1878)).x;
                        precise float4 fxo_shader_fxo_precise_2029 = asfloat(r0.xxxx) * float4(g_yBias, g_xBias, g_frequency, g_speed).wwww;
                        r0.x = asuint((fxo_shader_fxo_precise_2029)).x;
                        precise float4 fxo_shader_fxo_precise_2190 = asfloat(r0.xxxx) * (0.5f).xxxx;
                        r0.z = asuint((fxo_shader_fxo_precise_2190)).z;
                        precise float4 fxo_shader_fxo_precise_2311 = mad(asfloat(r0.xxxx), v3.xxyx, (-asfloat(r0.zzzz)));
                        r0.xz = asuint((fxo_shader_fxo_precise_2311)).xz;
                        precise float4 fxo_shader_fxo_precise_2455 = mad(asfloat(r1.yyyy), v3.wwww, (-v6.yyyy));
                        r1.w = asuint((fxo_shader_fxo_precise_2455)).w;
                        precise float4 fxo_shader_fxo_precise_2588 = mad(v7.xyzx, asfloat(r0.xxxx), asfloat(r1.xwzx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_2588)).xyz;
                        precise float4 fxo_shader_fxo_precise_2731 = asfloat(r4.yyyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
                        r5.xyz = asuint((fxo_shader_fxo_precise_2731)).xyz;
                        precise float4 fxo_shader_fxo_precise_2875 = mad(asfloat(r4.xxxx), asfloat(r2.yzyw), asfloat(r5.xyxz));
                        r4.xyw = asuint((fxo_shader_fxo_precise_2875)).xyw;
                        precise float4 fxo_shader_fxo_precise_3027 = mad(asfloat(r4.zzzz), (-asfloat(r3.xyzx)), asfloat(r4.xywx));
                        r4.xyz = asuint((fxo_shader_fxo_precise_3027)).xyz;
                        precise float4 fxo_shader_fxo_precise_3182 = mad(v7.xyzx, asfloat(r0.zzzz), asfloat(r1.xwzx));
                        r5.xyz = asuint((fxo_shader_fxo_precise_3182)).xyz;
                        precise float4 fxo_shader_fxo_precise_3325 = asfloat(r5.yyyy) * float4(0.0f, 1.0f, 0.0f, 0.0f);
                        r6.xyz = asuint((fxo_shader_fxo_precise_3325)).xyz;
                        precise float4 fxo_shader_fxo_precise_3469 = mad(asfloat(r5.xxxx), asfloat(r2.yzwy), asfloat(r6.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_3469)).xyz;
                        precise float4 fxo_shader_fxo_precise_3621 = mad(asfloat(r5.zzzz), (-asfloat(r3.xyzx)), asfloat(r2.xyzx));
                        r2.xyz = asuint((fxo_shader_fxo_precise_3621)).xyz;
                        r0.x = asuint((dot(asfloat(r4.xzxx).xy, asfloat(r4.xzxx).xy).xxxx)).x;
                        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_3906 = asfloat(r0.xxxx) / asfloat(r4.yyyy);
                        r3.y = asuint((fxo_shader_fxo_precise_3906)).y;
                        r0.x = asuint((dot(asfloat(r2.xzxx).xy, asfloat(r2.xzxx).xy).xxxx)).x;
                        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
                        precise float4 fxo_shader_fxo_precise_4162 = asfloat(r0.xxxx) / asfloat(r2.yyyy);
                        r3.w = asuint((fxo_shader_fxo_precise_4162)).w;
                        r0.xz = asuint((min(abs(asfloat(r3.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
                        r3.xz = asuint((max(abs(asfloat(r3.yywy)), float4(1.0f, 0.0f, 1.0f, 0.0f)))).xz;
                        precise float4 fxo_shader_fxo_precise_4466 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.xxzx);
                        r3.xz = asuint((fxo_shader_fxo_precise_4466)).xz;
                        precise float4 fxo_shader_fxo_precise_4608 = asfloat(r0.xxzx) * asfloat(r3.xxzx);
                        r0.xz = asuint((fxo_shader_fxo_precise_4608)).xz;
                        precise float4 fxo_shader_fxo_precise_4736 = asfloat(r0.xxzx) * asfloat(r0.xxzx);
                        r3.xz = asuint((fxo_shader_fxo_precise_4736)).xz;
                        precise float4 fxo_shader_fxo_precise_4864 = mad(asfloat(r3.xzxx), float4(0.0208351f, 0.0208351f, 0.0f, 0.0f), float4(-0.085133f, -0.085133f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_4864)).xy;
                        precise float4 fxo_shader_fxo_precise_5042 = mad(asfloat(r3.xzxx), asfloat(r5.xyxx), float4(0.180141f, 0.180141f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5042)).xy;
                        precise float4 fxo_shader_fxo_precise_5206 = mad(asfloat(r3.xzxx), asfloat(r5.xyxx), float4(-0.3302995f, -0.3302995f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5206)).xy;
                        precise float4 fxo_shader_fxo_precise_5370 = mad(asfloat(r3.xxzx), asfloat(r5.xxyx), float4(0.999866f, 0.0f, 0.999866f, 0.0f));
                        r3.xz = asuint((fxo_shader_fxo_precise_5370)).xz;
                        precise float4 fxo_shader_fxo_precise_5534 = asfloat(r0.xzxx) * asfloat(r3.xzxx);
                        r5.xy = asuint((fxo_shader_fxo_precise_5534)).xy;
                        r5.zw = asuint((asfloat((float4(0.0f, 0.0f, 1.0f, 1.0f) < abs(asfloat(r3.yyyw))) ? 0xffffffffu : 0u))).zw;
                        precise float4 fxo_shader_fxo_precise_5777 = mad(asfloat(r5.xyxx), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(1.5707964f, 1.5707964f, 0.0f, 0.0f));
                        r5.xy = asuint((fxo_shader_fxo_precise_5777)).xy;
                        r5.xy = (r5.zwzz & r5.xyxx).xy;
                        precise float4 fxo_shader_fxo_precise_5995 = mad(asfloat(r0.xxzx), asfloat(r3.xxzx), asfloat(r5.xxyx));
                        r0.xz = asuint((fxo_shader_fxo_precise_5995)).xz;
                        r3.xy = asuint((min(asfloat(r3.ywyy), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
                        r3.xy = asuint((asfloat((asfloat(r3.xyxx) < (-asfloat(r3.xyxx))) ? 0xffffffffu : 0u))).xy;
                        r0.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? (-asfloat(r0.xxzx)) : asfloat(r0.xxzx))).xz;
                        precise float4 fxo_shader_fxo_precise_6430 = asfloat(r0.xxzx) * float4(0.3183099f, 0.0f, 0.3183099f, 0.0f);
                        r0.xz = asuint((fxo_shader_fxo_precise_6430)).xz;
                        r4.w = asuint((asfloat(r2.zzzz))).w;
                        r2.w = asuint((asfloat(r4.xxxx))).w;
                        r2.yz = asuint((min(abs(asfloat(r2.wwxw)), abs(asfloat(r4.zzwz))))).yz;
                        r3.xy = asuint((((abs(asfloat(r2.wxww)) >= abs(asfloat(r4.zwzz)) || isnan(abs(asfloat(r4.zwzz)))) ? abs(asfloat(r2.wxww)) : abs(asfloat(r4.zwzz))))).xy;
                        precise float4 fxo_shader_fxo_precise_6903 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.xyxx);
                        r3.xy = asuint((fxo_shader_fxo_precise_6903)).xy;
                        precise float4 fxo_shader_fxo_precise_7045 = asfloat(r2.yyzy) * asfloat(r3.xxyx);
                        r2.yz = asuint((fxo_shader_fxo_precise_7045)).yz;
                        precise float4 fxo_shader_fxo_precise_7173 = asfloat(r2.yzyy) * asfloat(r2.yzyy);
                        r3.xy = asuint((fxo_shader_fxo_precise_7173)).xy;
                        precise float4 fxo_shader_fxo_precise_7301 = mad(asfloat(r3.xxxy), float4(0.0f, 0.0f, 0.0208351f, 0.0208351f), float4(0.0f, 0.0f, -0.085133f, -0.085133f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7301)).zw;
                        precise float4 fxo_shader_fxo_precise_7479 = mad(asfloat(r3.xxxy), asfloat(r3.zzzw), float4(0.0f, 0.0f, 0.180141f, 0.180141f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7479)).zw;
                        precise float4 fxo_shader_fxo_precise_7643 = mad(asfloat(r3.xxxy), asfloat(r3.zzzw), float4(0.0f, 0.0f, -0.3302995f, -0.3302995f));
                        r3.zw = asuint((fxo_shader_fxo_precise_7643)).zw;
                        precise float4 fxo_shader_fxo_precise_7807 = mad(asfloat(r3.xyxx), asfloat(r3.zwzz), float4(0.999866f, 0.999866f, 0.0f, 0.0f));
                        r3.xy = asuint((fxo_shader_fxo_precise_7807)).xy;
                        precise float4 fxo_shader_fxo_precise_7971 = asfloat(r2.yyyz) * asfloat(r3.xxxy);
                        r3.zw = asuint((fxo_shader_fxo_precise_7971)).zw;
                        r4.xy = asuint((asfloat((abs(asfloat(r2.wxww)) < abs(asfloat(r4.zwzz))) ? 0xffffffffu : 0u))).xy;
                        precise float4 fxo_shader_fxo_precise_8205 = mad(asfloat(r3.zzzw), float4(0.0f, 0.0f, -2.0f, -2.0f), float4(0.0f, 0.0f, 1.5707964f, 1.5707964f));
                        r3.zw = asuint((fxo_shader_fxo_precise_8205)).zw;
                        r3.zw = (r4.xxxy & r3.zzzw).zw;
                        precise float4 fxo_shader_fxo_precise_8428 = mad(asfloat(r2.yyzy), asfloat(r3.xxyx), asfloat(r3.zzwz));
                        r2.yz = asuint((fxo_shader_fxo_precise_8428)).yz;
                        r3.xy = asuint((asfloat((asfloat(r2.wxww) < (-asfloat(r2.wxww))) ? 0xffffffffu : 0u))).xy;
                        r3.xy = (r3.xyxx & uint4(3226013659u, 3226013659u, 0u, 0u)).xy;
                        precise float4 fxo_shader_fxo_precise_8749 = asfloat(r2.yyzy) + asfloat(r3.xxyx);
                        r2.yz = asuint((fxo_shader_fxo_precise_8749)).yz;
                        r3.xy = asuint((min(asfloat(r2.wxww), asfloat(r4.zwzz)))).xy;
                        r2.xw = asuint((max(asfloat(r2.wwwx), asfloat(r4.zzzw)))).xw;
                        r3.xy = asuint((asfloat((asfloat(r3.xyxx) < (-asfloat(r3.xyxx))) ? 0xffffffffu : 0u))).xy;
                        r2.xw = asuint((asfloat((asfloat(r2.xxxw) >= (-asfloat(r2.xxxw))) ? 0xffffffffu : 0u))).xw;
                        r2.xw = (r2.xxxw & r3.xxxy).xw;
                        r2.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? (-asfloat(r2.yzyy)) : asfloat(r2.yzyy))).xy;
                        precise float4 fxo_shader_fxo_precise_9358 = asfloat(r2.xyxx) + float4(3.1415925f, 3.1415925f, 0.0f, 0.0f);
                        r2.xy = asuint((fxo_shader_fxo_precise_9358)).xy;
                        precise float4 fxo_shader_fxo_precise_9504 = asfloat(r2.xyxx) * float4(0.15915494f, 0.15915494f, 0.0f, 0.0f);
                        r2.xy = asuint((fxo_shader_fxo_precise_9504)).xy;
                        r2.xz = asuint((frac(asfloat(r2.xxyx)))).xz;
                        r2.yw = asuint((frac(asfloat(r0.xxxz)))).yw;
                        precise float4 fxo_shader_fxo_precise_9756 = mad(asfloat(r0.yyyy), asfloat(r0.wwww), (-0.69f).xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9756)).x;
                        precise float4 fxo_shader_fxo_precise_9900 = saturate(asfloat(r0.xxxx) * (100.0001f).xxxx);
                        r0.x = asuint((fxo_shader_fxo_precise_9900)).x;
                        precise float4 fxo_shader_fxo_precise_10032 = asfloat(r2.xyzw) + (-v4.xyzw);
                        r2.xyzw = asuint((fxo_shader_fxo_precise_10032)).xyzw;
                        precise float4 fxo_shader_fxo_precise_10160 = mad(asfloat(r0.xxxx), asfloat(r2.xzyw), v4.xzyw);
                        r0.xyzw = asuint((fxo_shader_fxo_precise_10160)).xyzw;
                    }
                    else {
                        r0.xyzw = asuint((v4.xzyw)).xyzw;
                    }
                    precise float4 fxo_shader_fxo_precise_10372 = (-asfloat(r0.xyxx)) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                    r0.xy = asuint((fxo_shader_fxo_precise_10372)).xy;
                    precise float4 fxo_shader_fxo_precise_10515 = asfloat(r0.xyxx) + (-v5.zzzz);
                    r0.xy = asuint((fxo_shader_fxo_precise_10515)).xy;
                    r2.xyzw = asuint((frac(asfloat(r0.xzyw)))).xyzw;
                    r0.xz = asuint((float4(1.0f, 0.0f, 1.0f, 0.0f))).xz;
                    r0.yw = asuint((float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx)).yw;
                    precise float4 fxo_shader_fxo_precise_10823 = asfloat(r0.wwww) * asfloat(r2.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_10823)).w;
                    precise float4 fxo_shader_fxo_precise_10943 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                    r3.xz = asuint((fxo_shader_fxo_precise_10943)).xz;
                    r3.y = asuint(((0.0f).xxxx)).y;
                    precise float4 fxo_shader_fxo_precise_11131 = mad(asfloat(r2.xyzx), asfloat(r0.xyzx), (-asfloat(r3.xyzx)));
                    r0.xyz = asuint((fxo_shader_fxo_precise_11131)).xyz;
                    r2.yz = asuint((frac(asfloat(r0.xxyx)))).yz;
                    precise float4 fxo_shader_fxo_precise_11329 = float4(g_secondLDir, g_toneMapExposureForward, g_toneMapBurnValueForward, 0.0f).xxxx * (0.017453294f).xxxx;
                    r0.x = asuint((fxo_shader_fxo_precise_11329)).x;
                    precise float4 fxo_shader_fxo_precise_11513 = mad(asfloat(r0.zzzz), float4(g_horizon, g_direction, g_flip, g_horizontalFlip).zzzz, asfloat(r0.xxxx));
                    r0.x = asuint((fxo_shader_fxo_precise_11513)).x;
                    r0.x = asuint((frac(asfloat(r0.xxxx)))).x;
                    r3.z = asuint((frac(asfloat(r0.wwww)))).z;
                    precise float4 fxo_shader_fxo_precise_11794 = mad(asfloat(r2.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_11794)).y;
                    precise float4 fxo_shader_fxo_precise_11928 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.yyyy), asfloat(r2.yyyy));
                    r2.x = asuint((fxo_shader_fxo_precise_11928)).x;
                    precise float4 fxo_shader_fxo_precise_12115 = mad(asfloat(r0.xxxx), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.y = asuint((fxo_shader_fxo_precise_12115)).y;
                    precise float4 fxo_shader_fxo_precise_12249 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.yyyy), asfloat(r0.xxxx));
                    r3.x = asuint((fxo_shader_fxo_precise_12249)).x;
                    r0.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r2.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_12547 = asfloat(r0.wwww) * (9.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_12547)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_12710 = asfloat(r0.xyzx) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12710)).xyz;
                    precise float4 fxo_shader_fxo_precise_12834 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12834)).xyz;
                    precise float4 fxo_shader_fxo_precise_12958 = asfloat(r0.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                    r0.xyz = asuint((fxo_shader_fxo_precise_12958)).xyz;
                    r3.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r3.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_13211 = asfloat(r3.wwww) * (9.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_13211)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_13374 = asfloat(r3.xyzx) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_13374)).xyz;
                    precise float4 fxo_shader_fxo_precise_13498 = asfloat(r0.wwww) * asfloat(r3.xyzx);
                    r3.xyz = asuint((fxo_shader_fxo_precise_13498)).xyz;
                    precise float4 fxo_shader_fxo_precise_13622 = asfloat(r2.xzxx) * float4(27.0f, 10.0f, 0.0f, 0.0f);
                    r2.xy = asuint((fxo_shader_fxo_precise_13622)).xy;
                    r2.xyzw = asuint((tex2Dlod(g_maskMapSmlSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_13878 = mad(v3.zzzz, (2.0f).xxxx, asfloat(r2.yyyy));
                    r0.w = asuint((fxo_shader_fxo_precise_13878)).w;
                    precise float4 fxo_shader_fxo_precise_14007 = saturate(asfloat(r0.wwww) + (-1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_14007)).w;
                    precise float4 fxo_shader_fxo_precise_14133 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
                    r1.w = asuint((fxo_shader_fxo_precise_14133)).w;
                    precise float4 fxo_shader_fxo_precise_14253 = (-asfloat(r0.wwww)) + v3.zzzz;
                    r2.x = asuint((fxo_shader_fxo_precise_14253)).x;
                    precise float4 fxo_shader_fxo_precise_14367 = mad(asfloat(r1.wwww), asfloat(r2.xxxx), asfloat(r0.wwww));
                    r0.w = asuint((fxo_shader_fxo_precise_14367)).w;
                    precise float4 fxo_shader_fxo_precise_14509 = mad(asfloat(r3.xyzx), float4(0.125f, 0.125f, 0.125f, 0.0f), (-asfloat(r0.xyzx)));
                    r2.xyz = asuint((fxo_shader_fxo_precise_14509)).xyz;
                    precise float4 fxo_shader_fxo_precise_14676 = mad(asfloat(r0.wwww), asfloat(r2.xyzx), asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_14676)).xyz;
                    precise float4 fxo_shader_fxo_precise_14822 = asfloat(r0.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                    r2.xyz = asuint((fxo_shader_fxo_precise_14822)).xyz;
                    r0.w = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).w;
                    r1.x = asuint((saturate(dot(asfloat(r1.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
                    r1.x = asuint((log2(asfloat(r1.xxxx)))).x;
                    precise float4 fxo_shader_fxo_precise_15398 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_15398)).w;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_15565 = mad(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx, asfloat(r0.wwww), float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_15565)).xyz;
                    precise float4 fxo_shader_fxo_precise_15965 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_15965)).w;
                    precise float4 fxo_shader_fxo_precise_16222 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_16222)).w;
                    precise float4 fxo_shader_fxo_precise_16495 = asfloat(r0.wwww) * asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_16495)).w;
                    precise float4 fxo_shader_fxo_precise_16615 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_16615)).w;
                    precise float4 fxo_shader_fxo_precise_16878 = mad((-asfloat(r0.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r1.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_16878)).xyz;
                    precise float4 fxo_shader_fxo_precise_17082 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r2.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_17082)).xyz;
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
                    precise float4 fxo_shader_fxo_precise_1364 = (-v4.xxxx) + (1.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_1364)).w;
                    precise float4 fxo_shader_fxo_precise_1470 = asfloat(r0.wwww) + (-v5.zzzz);
                    r0.w = asuint((fxo_shader_fxo_precise_1470)).w;
                    r1.y = asuint((frac(asfloat(r0.wwww)))).y;
                    r0.w = asuint((frac(v4.yyyy))).w;
                    precise float4 fxo_shader_fxo_precise_1667 = asfloat(r0.wwww) * float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx;
                    r1.z = asuint((fxo_shader_fxo_precise_1667)).z;
                    precise float4 fxo_shader_fxo_precise_1820 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                    r2.y = asuint((fxo_shader_fxo_precise_1820)).y;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    precise float4 fxo_shader_fxo_precise_2002 = asfloat(r1.yzyy) + (-asfloat(r2.yzyy));
                    r1.xy = asuint((fxo_shader_fxo_precise_2002)).xy;
                }
            }
        }
        else {
            if (fxo_selection1 == false) {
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
                precise float4 fxo_shader_fxo_precise_1364 = (-v4.xxxx) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_1364)).w;
                precise float4 fxo_shader_fxo_precise_1470 = asfloat(r0.wwww) + (-v5.zzzz);
                r0.w = asuint((fxo_shader_fxo_precise_1470)).w;
                r1.y = asuint((frac(asfloat(r0.wwww)))).y;
                r0.w = asuint((frac(v4.yyyy))).w;
                precise float4 fxo_shader_fxo_precise_1667 = asfloat(r0.wwww) * float4(g_yBias, g_xBias, g_frequency, g_speed).xxxx;
                r1.z = asuint((fxo_shader_fxo_precise_1667)).z;
                precise float4 fxo_shader_fxo_precise_1820 = (-v6.xxxx) + float4(g_yBias, g_xBias, g_frequency, g_speed).yyyy;
                r2.y = asuint((fxo_shader_fxo_precise_1820)).y;
                r2.z = asuint(((0.0f).xxxx)).z;
                precise float4 fxo_shader_fxo_precise_2002 = asfloat(r1.yzyy) + (-asfloat(r2.yzyy));
                r1.xy = asuint((fxo_shader_fxo_precise_2002)).xy;
            }
        }
    }
    if (fxo_selection3 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {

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
                if (fxo_selection0 == true) {
                    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_16436 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_16436)).xyz;
                    o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                    o0.w = ((1.0f).xxxx).w;
                }
                else {
                    r1.yz = asuint((frac(asfloat(r1.xxyx)))).yz;
                    precise float4 fxo_shader_fxo_precise_2174 = mad(asfloat(r1.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_2174)).w;
                    precise float4 fxo_shader_fxo_precise_2302 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.wwww), asfloat(r1.yyyy));
                    r1.x = asuint((fxo_shader_fxo_precise_2302)).x;
                    r1.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r1.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2596 = mad((-asfloat(r1.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_2596)).xyz;
                    precise float4 fxo_shader_fxo_precise_2798 = asfloat(r1.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_2798)).xyz;
                    precise float4 fxo_shader_fxo_precise_2975 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_2975)).w;
                    precise float4 fxo_shader_fxo_precise_3230 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_3230)).w;
                    precise float4 fxo_shader_fxo_precise_3501 = asfloat(r0.wwww) * asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_3501)).w;
                    precise float4 fxo_shader_fxo_precise_3619 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_3619)).w;
                    precise float4 fxo_shader_fxo_precise_3880 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_3880)).xyz;
                    precise float4 fxo_shader_fxo_precise_4024 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_4024)).xyz;
                    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                    o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                    o0.w = ((1.0f).xxxx).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {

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
                r1.yz = asuint((frac(asfloat(r1.xxyx)))).yz;
                precise float4 fxo_shader_fxo_precise_2174 = mad(asfloat(r1.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_2174)).w;
                precise float4 fxo_shader_fxo_precise_2302 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.wwww), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_2302)).x;
                r1.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r1.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2596 = mad((-asfloat(r1.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_2596)).xyz;
                precise float4 fxo_shader_fxo_precise_2798 = asfloat(r1.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_2798)).xyz;
                precise float4 fxo_shader_fxo_precise_2975 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_2975)).w;
                precise float4 fxo_shader_fxo_precise_3230 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.w = asuint((fxo_shader_fxo_precise_3230)).w;
                precise float4 fxo_shader_fxo_precise_3501 = asfloat(r0.wwww) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_3501)).w;
                precise float4 fxo_shader_fxo_precise_3619 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_3619)).w;
                precise float4 fxo_shader_fxo_precise_3880 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_3880)).xyz;
                precise float4 fxo_shader_fxo_precise_4024 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4024)).xyz;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                o0.w = ((1.0f).xxxx).w;
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {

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
                r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                precise float4 fxo_shader_fxo_precise_494 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_494)).x;
                r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_651 = asfloat(r1.xxyz) * asfloat(r1.xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_651)).yzw;
                o0.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_804 = asfloat(r0.xxxx) * asfloat(r0.yzwy);
                r0.xyz = asuint((fxo_shader_fxo_precise_804)).xyz;
                precise float4 fxo_shader_fxo_precise_924 = asfloat(r0.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                o0.xyz = (fxo_shader_fxo_precise_924).xyz;
            }
            else {
                if (fxo_selection0 == true) {
                    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                    precise float4 fxo_shader_fxo_precise_17440 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_17440)).xyz;
                    o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                    o0.w = ((1.0f).xxxx).w;
                }
                else {
                    r1.yz = asuint((frac(asfloat(r1.xxyx)))).yz;
                    precise float4 fxo_shader_fxo_precise_2174 = mad(asfloat(r1.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                    r0.w = asuint((fxo_shader_fxo_precise_2174)).w;
                    precise float4 fxo_shader_fxo_precise_2302 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.wwww), asfloat(r1.yyyy));
                    r1.x = asuint((fxo_shader_fxo_precise_2302)).x;
                    r1.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r1.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                    precise float4 fxo_shader_fxo_precise_2596 = asfloat(r1.wwww) * (9.0f).xxxx;
                    r0.w = asuint((fxo_shader_fxo_precise_2596)).w;
                    precise float4 fxo_shader_fxo_precise_2708 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_2708)).xyz;
                    r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                    precise float4 fxo_shader_fxo_precise_2877 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_2877)).xyz;
                    precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                    r1.xyz = asuint((fxo_shader_fxo_precise_2999)).xyz;
                    precise float4 fxo_shader_fxo_precise_3132 = mad((-asfloat(r1.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r0.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_3132)).xyz;
                    precise float4 fxo_shader_fxo_precise_3334 = asfloat(r1.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                    r1.xyz = asuint((fxo_shader_fxo_precise_3334)).xyz;
                    precise float4 fxo_shader_fxo_precise_3511 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                    r0.w = asuint((fxo_shader_fxo_precise_3511)).w;
                    precise float4 fxo_shader_fxo_precise_3766 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_3766)).w;
                    precise float4 fxo_shader_fxo_precise_4037 = asfloat(r0.wwww) * asfloat(r0.wwww);
                    r0.w = asuint((fxo_shader_fxo_precise_4037)).w;
                    precise float4 fxo_shader_fxo_precise_4155 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                    r0.w = asuint((fxo_shader_fxo_precise_4155)).w;
                    precise float4 fxo_shader_fxo_precise_4416 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                    r0.xyz = asuint((fxo_shader_fxo_precise_4416)).xyz;
                    precise float4 fxo_shader_fxo_precise_4560 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                    r1.xyz = asuint((fxo_shader_fxo_precise_4560)).xyz;
                    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                    o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                    o0.w = ((1.0f).xxxx).w;
                }
            }
        }
        else {
            if (fxo_selection1 == true) {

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
                r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
                if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                    discard;
                }
                precise float4 fxo_shader_fxo_precise_494 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_494)).x;
                r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_651 = asfloat(r1.xxyz) * asfloat(r1.xxyz);
                r0.yzw = asuint((fxo_shader_fxo_precise_651)).yzw;
                o0.w = (asfloat(r1.wwww)).w;
                precise float4 fxo_shader_fxo_precise_804 = asfloat(r0.xxxx) * asfloat(r0.yzwy);
                r0.xyz = asuint((fxo_shader_fxo_precise_804)).xyz;
                precise float4 fxo_shader_fxo_precise_924 = asfloat(r0.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                o0.xyz = (fxo_shader_fxo_precise_924).xyz;
            }
            else {
                r1.yz = asuint((frac(asfloat(r1.xxyx)))).yz;
                precise float4 fxo_shader_fxo_precise_2174 = mad(asfloat(r1.yyyy), (-2.0f).xxxx, (1.0f).xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_2174)).w;
                precise float4 fxo_shader_fxo_precise_2302 = mad(float4(g_horizon, g_direction, g_flip, g_horizontalFlip).wwww, asfloat(r0.wwww), asfloat(r1.yyyy));
                r1.x = asuint((fxo_shader_fxo_precise_2302)).x;
                r1.xyzw = asuint((tex2Dlod(diffuseSampler, float4(asfloat(r1.xzxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_2596 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_2596)).w;
                precise float4 fxo_shader_fxo_precise_2708 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_2708)).xyz;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_2877 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_2877)).xyz;
                precise float4 fxo_shader_fxo_precise_2999 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_2999)).xyz;
                precise float4 fxo_shader_fxo_precise_3132 = mad((-asfloat(r1.xyzx)), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz, asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_3132)).xyz;
                precise float4 fxo_shader_fxo_precise_3334 = asfloat(r1.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).zzzz;
                r1.xyz = asuint((fxo_shader_fxo_precise_3334)).xyz;
                precise float4 fxo_shader_fxo_precise_3511 = (-v1.wwww) + float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_3511)).w;
                precise float4 fxo_shader_fxo_precise_3766 = saturate(asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
                r0.w = asuint((fxo_shader_fxo_precise_3766)).w;
                precise float4 fxo_shader_fxo_precise_4037 = asfloat(r0.wwww) * asfloat(r0.wwww);
                r0.w = asuint((fxo_shader_fxo_precise_4037)).w;
                precise float4 fxo_shader_fxo_precise_4155 = asfloat(r0.wwww) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_4155)).w;
                precise float4 fxo_shader_fxo_precise_4416 = mad(asfloat(r0.wwww), asfloat(r0.xyzx), asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_4416)).xyz;
                precise float4 fxo_shader_fxo_precise_4560 = mad(asfloat(r0.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_4560)).xyz;
                r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).w;
                o0.xyz = (asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xyzx) : asfloat(r0.xyzx)).xyz;
                o0.w = ((1.0f).xxxx).w;
            }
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
        PixelShader = compile ps_4_0 fxo_entry1(g_enableAnimatedSkybox, g_occlusionTest, g_skyAnimationEnable, g_useUncompressedSkybox);
    }
}

