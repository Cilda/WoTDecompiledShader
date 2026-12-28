// Decompiled by fxopack.

struct fxo_geometry_input_3 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float3 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; };
struct fxo_geometry_output_3 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float3 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; };
struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float spawnProgeression < bool exposed = true; string name = "Spawn progression"; string desc = "The output spawn progression"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float selfIllumination < bool exposed = true; string name = "Self Illumination"; string desc = "The self illumination factor for the material"; string groupName = "Material Settings.Shading"; float4 range = {0, 1000, 0.1, 1}; >;
float spawnContourThickness < bool exposed = true; string name = "Spawn contour thickness"; string desc = "The output spawn contourThickness"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 2}; > = 0.08;
float particleSizeMultiplier < bool exposed = true; string name = "Size multiplier"; string desc = "Size multiplier"; string groupName = "Material Settings.Shading.Particles"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float3 spawnContourColor < bool exposed = true; string name = "Spawn contour color (Deferred)"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 forwardSpawnContourColor < bool exposed = true; string name = "Spawn contour color (Forward)"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
bool useParticles < bool exposed = true; string name = "Use Particles"; string desc = "Turns on particles"; string groupName = "Material Settings.Shading.Particles"; >;
float particlesNear < bool exposed = true; string name = "Near distance"; string desc = "Near distance to fade"; string groupName = "Material Settings.Shading.Particles"; >;
float particlesFar < bool exposed = true; string name = "Far distance"; string desc = "Far distance to fade"; string groupName = "Material Settings.Shading.Particles"; > = 3.0;
bool useParticlesTexture < bool exposed = true; string name = "Use texture"; string desc = "Turns on texture for particles"; string groupName = "Material Settings.Shading.Particles"; >;
float3 initialParticlesColor < bool exposed = true; string name = "Initial particles color (Deferred)"; string groupName = "Material Settings.Shading.Particles"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 finalParticlesColor < bool exposed = true; string name = "Final particles color (Deferred)"; string groupName = "Material Settings.Shading.Particles"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 forwardInitialParticlesColor < bool exposed = true; string name = "Initial particles color (Forward)"; string groupName = "Material Settings.Shading.Particles"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 forwardFinalParticlesColor < bool exposed = true; string name = "Final particles color (Forward)"; string groupName = "Material Settings.Shading.Particles"; string control = "ColorPicker"; > = float3(1.0, 1.0, 1.0);
float3 particlesMaxLinearDistance < bool exposed = true; string name = "Max linear distance"; string groupName = "Material Settings.Shading.Particles"; > = float3(5.0, 5.0, 5.0);
float particlesColorTransitionDistance < bool exposed = true; string name = "Distance to start color transition"; string groupName = "Material Settings.Shading.Particles"; float4 range = {0, 100, 0.01, 2}; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool doubleSided < bool exposed = true; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < bool exposed = true; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < bool exposed = true; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D preSpawnTextureMap < bool exposed = true; string name = "Pre spawn texture"; string desc = "Pre spawn texture"; string groupName = "Texture Maps"; string fileFilter = "*.dds"; >;
Texture2D particlesTextureMap < bool exposed = true; string name = "Particles texture"; string desc = "Particles texture"; string groupName = "Texture Maps"; string fileFilter = "*.dds;*.png"; >;

sampler particlesSmlSampler = sampler_state
{
    Texture = particlesTextureMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler preSpawnSmlSampler = sampler_state
{
    Texture = preSpawnTextureMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = input.normal0 >> 8u & 255u;
    uint value1 = input.normal0 >> 16u & 255u;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, float(value) * 0.007874016 - 1.0,
        float(value1) * 0.007874016 - 1.0);
    output.texcoord2 = float4(spawnContourColor, 1.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    if (input.texcoord2.w - float(alphaReference) * 0.003921569 < 0.0)
    {
        discard;
    }

    float4 preSpawnTextureMapSample = tex2D(preSpawnSmlSampler, input.texcoord0);
    float product = (preSpawnTextureMapSample.z + (preSpawnTextureMapSample.y + preSpawnTextureMapSample.x))
        * 0.33333334;

    if (!(product < spawnContourThickness + spawnProgeression && product >= spawnProgeression))
    {
        discard;
    }

    output.sv_target0 = float4((selfIllumination + 1.0) * spawnContourColor, 1.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = input.normal0 >> 8u & 255u;
    uint value1 = input.normal0 >> 16u & 255u;

    output.sv_position0 = input.position0.w * g_world[3] + mul(input.position0.xyz, (float3x4)g_world);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, float(value) * 0.007874016 - 1.0,
        float(value1) * 0.007874016 - 1.0);
    output.texcoord2 = float4(spawnContourColor, 1.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 value;

    if (useParticlesTexture)
    {
        float4 particlesTextureMapSample = tex2D(particlesSmlSampler, input.texcoord0);

        if (particlesTextureMapSample.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }

        value = particlesTextureMapSample * input.texcoord2;
    }
    else
    {
        if (input.texcoord2.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }

        value = input.texcoord2;
    }

    output.sv_target0 = float4((selfIllumination + 1.0) * value.xyz, value.w);

    return output;
}


[maxvertexcount(24)]
void fxo_entry4(triangle fxo_geometry_input_3 vertices[3], inout TriangleStream<fxo_geometry_output_3> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_geometry_output_3 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v2[0].xyz = vertices[0].field2;
    v2[1].xyz = vertices[1].field2;
    v2[2].xyz = vertices[2].field2;
    v3[0].xyzw = vertices[0].field3;
    v3[1].xyzw = vertices[1].field3;
    v3[2].xyzw = vertices[2].field3;

    if (asuint((asuint(float4(forwardSpawnContourColor.x, forwardSpawnContourColor.y, forwardSpawnContourColor.z, asfloat((useParticles) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        precise float4 fxo_tmp_precise_s1 = (float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yyyy * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyxx);
        uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));

        r0.xy = fxo_tmp_ssa_s2.xy;

        precise float4 fxo_tmp_precise_s3 = mad(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxx, asfloat(r0.xyxx));
        uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));

        r0.xy = fxo_tmp_ssa_s4.xy;

        precise float4 fxo_tmp_precise_s5 = mad(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyxx, asfloat(r0.xyxx));
        uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));

        r0.xy = fxo_tmp_ssa_s6.xy;

        precise float4 fxo_tmp_precise_s7 = mad(float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).wwww, float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyxx, asfloat(r0.xyxx));
        uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));

        r0.xy = fxo_tmp_ssa_s8.xy;

        precise float4 fxo_tmp_precise_s9 = (float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yyyy * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyxx);
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));

        r1.xy = fxo_tmp_ssa_s10.xy;

        precise float4 fxo_tmp_precise_s11 = mad(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxx, asfloat(r1.xyxx));
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));

        r1.xy = fxo_tmp_ssa_s12.xy;

        precise float4 fxo_tmp_precise_s13 = mad(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyxx, asfloat(r1.xyxx));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));

        r1.xy = fxo_tmp_ssa_s14.xy;

        precise float4 fxo_tmp_precise_s15 = mad(float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).wwww, float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyxx, asfloat(r1.xyxx));
        uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));

        r1.xy = fxo_tmp_ssa_s16.xy;

        precise float4 fxo_tmp_precise_s17 = (float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yyyy * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyxx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));

        r2.xy = fxo_tmp_ssa_s18.xy;

        precise float4 fxo_tmp_precise_s19 = mad(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xxxx, float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxx, asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));

        r2.xy = fxo_tmp_ssa_s20.xy;

        precise float4 fxo_tmp_precise_s21 = mad(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).zzzz, float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyxx, asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));

        r2.xy = fxo_tmp_ssa_s22.xy;

        precise float4 fxo_tmp_precise_s23 = mad(float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).wwww, float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xyxx, asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));

        r2.xy = fxo_tmp_ssa_s24.xy;

        precise float4 fxo_tmp_precise_s25 = (float4(asfloat(alphaReference), spawnProgeression, selfIllumination, spawnContourThickness).wwww + float4(asfloat(alphaReference), spawnProgeression, selfIllumination, spawnContourThickness).yyyy);
        uint4 fxo_tmp_ssa_s26 = asuint((fxo_tmp_precise_s25));

        r2.z = fxo_tmp_ssa_s26.z;

        precise float4 fxo_tmp_precise_s27 = (float4(particleSizeMultiplier, spawnContourColor.x, spawnContourColor.y, spawnContourColor.z).xxxx * (0.004f).xxxx);
        uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));

        r2.w = fxo_tmp_ssa_s28.w;

        precise float4 fxo_tmp_precise_s29 = ((-float4(initialParticlesColor.x, initialParticlesColor.y, initialParticlesColor.z, 0.0f).xyzx) + float4(finalParticlesColor.x, finalParticlesColor.y, finalParticlesColor.z, 0.0f).xyzx);
        uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));

        r3.xyz = fxo_tmp_ssa_s30.xyz;
        r0.z = r1.xxxx.z;
        r0.w = r2.xxxx.w;
        r1.z = r0.yyyy.z;
        r1.w = r2.yyyy.w;

        precise float4 fxo_tmp_precise_s31 = (asfloat(r0.xzwx) + asfloat(r1.zywz));
        uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));

        r4.xyz = fxo_tmp_ssa_s32.xyz;

        precise float4 fxo_tmp_precise_s33 = (asfloat(r0.xzwx) + (-asfloat(r1.zywz)));
        uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));

        r0.xyz = fxo_tmp_ssa_s34.xyz;
        r0.w = asuint(((0.0f).xxxx)).w;

        while (true) {
            r1.x = asuint((asfloat(((asuint(r0.wwww) >= asuint((3u).xxxx))) ? 0xffffffffu : 0u))).x;

            if (asuint((r1.xxxx).x) != 0u) {
                break;
            }

            r1.xyzw = asuint((tex2Dlod(preSpawnSmlSampler, float4(v1[asuint((asfloat(r0.wwww)).x)].xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;

            precise float4 fxo_tmp_precise_s35 = (asfloat(r1.yyyy) + asfloat(r1.xxxx));
            uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));

            r1.x = fxo_tmp_ssa_s36.x;

            precise float4 fxo_tmp_precise_s37 = (asfloat(r1.zzzz) + asfloat(r1.xxxx));
            uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));

            r1.x = fxo_tmp_ssa_s38.x;

            precise float4 fxo_tmp_precise_s39 = (asfloat(r1.xxxx) * (0.33333334f).xxxx);
            uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));

            r1.y = fxo_tmp_ssa_s40.y;
            r1.z = asuint((asfloat(((asfloat(r1.yyyy) < float4(asfloat(alphaReference), spawnProgeression, selfIllumination, spawnContourThickness).yyyy)) ? 0xffffffffu : 0u))).z;
            r1.y = asuint((asfloat(((asfloat(r2.zzzz) < asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).y;
            r1.y = ((uint4)((asuint(r1.yyyy) | asuint(r1.zzzz)))).y;

            if (asuint((r1.yyyy).x) != 0u) {
                r1.y = (asint((r0.wwww + (1u).xxxx))).y;
                r0.w = r1.yyyy.w;
                continue;
            }

            precise float4 fxo_tmp_precise_s41 = mad(asfloat(r1.xxxx), (0.33333334f).xxxx, (-float4(asfloat(alphaReference), spawnProgeression, selfIllumination, spawnContourThickness).yyyy));
            uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));

            r1.x = fxo_tmp_ssa_s42.x;

            precise float4 fxo_tmp_precise_s43 = (asfloat(r1.xxxx) / float4(asfloat(alphaReference), spawnProgeression, selfIllumination, spawnContourThickness).wwww);
            uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));

            r1.x = fxo_tmp_ssa_s44.x;
            r1.y = asuint((dot(v0[asuint((asfloat(r0.wwww)).x)].xyxx.xy, float4(23.140692f, 2.6651442f, 0.0f, 0.0f).xy).xxxx)).y;
            r1.y = asuint((sin(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_371 = (asfloat(r1.yyyy) * (42345.68f).xxxx);
            uint4 fxo_ssa_371_0 = asuint((fxo_precise_371));

            r1.y = fxo_ssa_371_0.y;
            r1.y = asuint((frac(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_383 = (asfloat(r1.yyyy) + (-0.5f).xxxx);
            uint4 fxo_ssa_383_0 = asuint((fxo_precise_383));

            r1.y = fxo_ssa_383_0.y;

            precise float4 fxo_precise_390 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
            uint4 fxo_ssa_390_0 = asuint((fxo_precise_390));

            r1.y = fxo_ssa_390_0.y;

            precise float4 fxo_tmp_precise_s51 = (asfloat(r1.yyyy) * float4(particlesMaxLinearDistance.x, particlesMaxLinearDistance.y, particlesMaxLinearDistance.z, particlesColorTransitionDistance).xxxx);
            uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));

            r5.x = fxo_tmp_ssa_s52.x;
            r1.y = asuint((dot(v2[asuint((asfloat(r0.wwww)).x)].xyxx.xy, float4(23.140692f, 2.6651442f, 0.0f, 0.0f).xy).xxxx)).y;
            r1.y = asuint((sin(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_423 = (asfloat(r1.yyyy) * (42345.68f).xxxx);
            uint4 fxo_ssa_423_0 = asuint((fxo_precise_423));

            r1.y = fxo_ssa_423_0.y;
            r1.y = asuint((frac(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_435 = (asfloat(r1.yyyy) + (-0.5f).xxxx);
            uint4 fxo_ssa_435_0 = asuint((fxo_precise_435));

            r1.y = fxo_ssa_435_0.y;

            precise float4 fxo_precise_442 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
            uint4 fxo_ssa_442_0 = asuint((fxo_precise_442));

            r1.y = fxo_ssa_442_0.y;

            precise float4 fxo_tmp_precise_s53 = (asfloat(r1.yyyy) * float4(particlesMaxLinearDistance.x, particlesMaxLinearDistance.y, particlesMaxLinearDistance.z, particlesColorTransitionDistance).zzzz);
            uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));

            r5.z = fxo_tmp_ssa_s54.z;

            precise float4 fxo_tmp_precise_s55 = (v0[asuint((asfloat(r0.wwww)).x)].xxyx * v2[asuint((asfloat(r0.wwww)).x)].xxyx);
            uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));

            r1.yz = fxo_tmp_ssa_s56.yz;
            r1.y = asuint((dot(asfloat(r1.yzyy).xy, float4(23.140692f, 2.6651442f, 0.0f, 0.0f).xy).xxxx)).y;
            r1.y = asuint((sin(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_484 = (asfloat(r1.yyyy) * (42345.68f).xxxx);
            uint4 fxo_ssa_484_0 = asuint((fxo_precise_484));

            r1.y = fxo_ssa_484_0.y;
            r1.y = asuint((frac(asfloat(r1.yyyy)))).y;

            precise float4 fxo_precise_496 = (asfloat(r1.yyyy) + (-0.5f).xxxx);
            uint4 fxo_ssa_496_0 = asuint((fxo_precise_496));

            r1.y = fxo_ssa_496_0.y;

            precise float4 fxo_tmp_precise_s57 = (abs(asfloat(r1.yyyy)) * asfloat(r1.xxxx));
            uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));

            r1.x = fxo_tmp_ssa_s58.x;

            precise float4 fxo_tmp_precise_s59 = (asfloat(r1.xxxx) * float4(particlesMaxLinearDistance.x, particlesMaxLinearDistance.y, particlesMaxLinearDistance.z, particlesColorTransitionDistance).yyyy);
            uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));

            r5.y = fxo_tmp_ssa_s60.y;
            r1.x = asuint((dot(asfloat(r5.xyzx).xyz, asfloat(r5.xyzx).xyz).xxxx)).x;
            r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
            r1.y = asuint((asfloat(((asfloat(r1.xxxx) < float4(particlesNear, particlesFar, asfloat((useParticlesTexture) ? 0xffffffffu : 0u), 0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r1.z = asuint((asfloat(((float4(particlesNear, particlesFar, asfloat((useParticlesTexture) ? 0xffffffffu : 0u), 0.0f).yyyy < asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
            r1.y = ((uint4)((asuint(r1.zzzz) | asuint(r1.yyyy)))).y;

            if (asuint((r1.yyyy).x) != 0u) {
                r1.y = (asint((r0.wwww + (1u).xxxx))).y;
                r0.w = r1.yyyy.w;
                continue;
            }

            r1.y = asuint((asfloat(((asfloat(r1.xxxx) < float4(particlesMaxLinearDistance.x, particlesMaxLinearDistance.y, particlesMaxLinearDistance.z, particlesColorTransitionDistance).wwww)) ? 0xffffffffu : 0u))).y;

            precise float4 fxo_tmp_precise_s61 = (asfloat(r1.xxxx) / float4(particlesMaxLinearDistance.x, particlesMaxLinearDistance.y, particlesMaxLinearDistance.z, particlesColorTransitionDistance).wwww);
            uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));

            r1.x = fxo_tmp_ssa_s62.x;

            precise float4 fxo_tmp_precise_s63 = ((-asfloat(r1.xxxx)) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));

            r1.x = fxo_tmp_ssa_s64.x;
            r1.x = ((r1.xxxx & r1.yyyy)).x;

            precise float4 fxo_tmp_precise_s65 = mad(asfloat(r1.xxxx), asfloat(r3.xyzx), float4(initialParticlesColor.x, initialParticlesColor.y, initialParticlesColor.z, 0.0f).xyzx);
            uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));

            r1.xyz = fxo_tmp_ssa_s66.xyz;

            precise float4 fxo_tmp_precise_s67 = mad(asfloat(r4.xyzx), asfloat(r2.wwww), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));

            r6.xyz = fxo_tmp_ssa_s68.xyz;

            precise float4 fxo_precise_621 = (asfloat(r6.xyzx) + v0[asuint((asfloat(r0.wwww)).x)].xyzx);
            uint4 fxo_ssa_621_0 = asuint((fxo_precise_621));

            r6.xyz = fxo_ssa_621_0.xyz;

            precise float4 fxo_precise_630 = (asfloat(r6.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));

            r7.xyzw = asuint((fxo_precise_630)).xyzw;

            precise float4 fxo_precise_638 = mad(asfloat(r6.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r7));

            r7.xyzw = asuint((fxo_precise_638)).xyzw;

            precise float4 fxo_precise_648 = mad(asfloat(r6.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), asfloat(r7));

            r6.xyzw = asuint((fxo_precise_648)).xyzw;

            precise float4 fxo_precise_658 = mad(v0[asuint((asfloat(r0.wwww)).x)].wwww, float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]), asfloat(r6));

            r6.xyzw = asuint((fxo_precise_658)).xyzw;
            o0.xyzw = (asfloat(r6)).xyzw;
            o1.xy = (float4(1.0f, 0.0f, 0.0f, 0.0f)).xy;
            o2.xyz = (v2[asuint((asfloat(r0.wwww)).x)].xyzx).xyz;
            o3.xyz = (asfloat(r1.xyzx)).xyz;
            o3.w = ((1.0f).xxxx).w;
            stageVertex.field0 = o0.xyzw;
            stageVertex.field1 = o1.xy;
            stageVertex.field2 = o2.xyz;
            stageVertex.field3 = o3.xyzw;
            geometryStream.Append(stageVertex);

            precise float4 fxo_tmp_precise_s75 = mad(asfloat(r0.xyzx), asfloat(r2.wwww), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));

            r6.xyz = fxo_tmp_ssa_s76.xyz;

            precise float4 fxo_precise_710 = (asfloat(r6.xyzx) + v0[asuint((asfloat(r0.wwww)).x)].xyzx);
            uint4 fxo_ssa_710_0 = asuint((fxo_precise_710));

            r6.xyz = fxo_ssa_710_0.xyz;

            precise float4 fxo_precise_719 = (asfloat(r6.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));

            r7.xyzw = asuint((fxo_precise_719)).xyzw;

            precise float4 fxo_precise_727 = mad(asfloat(r6.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r7));

            r7.xyzw = asuint((fxo_precise_727)).xyzw;

            precise float4 fxo_precise_737 = mad(asfloat(r6.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), asfloat(r7));

            r6.xyzw = asuint((fxo_precise_737)).xyzw;

            precise float4 fxo_precise_747 = mad(v0[asuint((asfloat(r0.wwww)).x)].wwww, float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]), asfloat(r6));

            r6.xyzw = asuint((fxo_precise_747)).xyzw;
            o0.xyzw = (asfloat(r6)).xyzw;
            o1.xy = (float4(1.0f, 1.0f, 0.0f, 0.0f)).xy;
            o2.xyz = (v2[asuint((asfloat(r0.wwww)).x)].xyzx).xyz;
            o3.xyz = (asfloat(r1.xyzx)).xyz;
            o3.w = ((1.0f).xxxx).w;
            stageVertex.field0 = o0.xyzw;
            stageVertex.field1 = o1.xy;
            stageVertex.field2 = o2.xyz;
            stageVertex.field3 = o3.xyzw;
            geometryStream.Append(stageVertex);

            precise float4 fxo_tmp_precise_s77 = mad((-asfloat(r0.xyzx)), asfloat(r2.wwww), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));

            r6.xyz = fxo_tmp_ssa_s78.xyz;

            precise float4 fxo_precise_800 = (asfloat(r6.xyzx) + v0[asuint((asfloat(r0.wwww)).x)].xyzx);
            uint4 fxo_ssa_800_0 = asuint((fxo_precise_800));

            r6.xyz = fxo_ssa_800_0.xyz;

            precise float4 fxo_precise_809 = (asfloat(r6.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));

            r7.xyzw = asuint((fxo_precise_809)).xyzw;

            precise float4 fxo_precise_817 = mad(asfloat(r6.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r7));

            r7.xyzw = asuint((fxo_precise_817)).xyzw;

            precise float4 fxo_precise_827 = mad(asfloat(r6.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), asfloat(r7));

            r6.xyzw = asuint((fxo_precise_827)).xyzw;

            precise float4 fxo_precise_837 = mad(v0[asuint((asfloat(r0.wwww)).x)].wwww, float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]), asfloat(r6));

            r6.xyzw = asuint((fxo_precise_837)).xyzw;
            o0.xyzw = (asfloat(r6)).xyzw;
            o1.xy = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xy;
            o2.xyz = (v2[asuint((asfloat(r0.wwww)).x)].xyzx).xyz;
            o3.xyz = (asfloat(r1.xyzx)).xyz;
            o3.w = ((1.0f).xxxx).w;
            stageVertex.field0 = o0.xyzw;
            stageVertex.field1 = o1.xy;
            stageVertex.field2 = o2.xyz;
            stageVertex.field3 = o3.xyzw;
            geometryStream.Append(stageVertex);

            precise float4 fxo_tmp_precise_s79 = mad((-asfloat(r4.xyzx)), asfloat(r2.wwww), asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));

            r5.xyz = fxo_tmp_ssa_s80.xyz;

            precise float4 fxo_tmp_precise_s81 = (asfloat(r5.xyzx) + v0[asuint((asfloat(r0.wwww)).x)].xyzx);
            uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));

            r5.xyz = fxo_tmp_ssa_s82.xyz;

            precise float4 fxo_tmp_precise_s83 = (asfloat(r5.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));

            r6.xyzw = asuint((fxo_tmp_precise_s83)).xyzw;

            precise float4 fxo_tmp_precise_s84 = mad(asfloat(r5.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r6));

            r6.xyzw = asuint((fxo_tmp_precise_s84)).xyzw;

            precise float4 fxo_tmp_precise_s85 = mad(asfloat(r5.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), asfloat(r6));

            r5.xyzw = asuint((fxo_tmp_precise_s85)).xyzw;

            precise float4 fxo_tmp_precise_s86 = mad(v0[asuint((asfloat(r0.wwww)).x)].wwww, float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]), asfloat(r5));

            r5.xyzw = asuint((fxo_tmp_precise_s86)).xyzw;
            o0.xyzw = (asfloat(r5)).xyzw;
            o1.xy = (float4(0.0f, 1.0f, 0.0f, 0.0f)).xy;
            o2.xyz = (v2[asuint((asfloat(r0.wwww)).x)].xyzx).xyz;
            o3.xyz = (asfloat(r1.xyzx)).xyz;
            o3.w = ((1.0f).xxxx).w;
            stageVertex.field0 = o0.xyzw;
            stageVertex.field1 = o1.xy;
            stageVertex.field2 = o2.xyz;
            stageVertex.field3 = o3.xyzw;
            geometryStream.Append(stageVertex);
            geometryStream.RestartStrip();
            r0.w = (asint((r0.wwww + (1u).xxxx))).w;
        }
    }

    return;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Model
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass Particles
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
        GeometryShader = compile gs_5_0 fxo_entry4();
    }
}

