// Decompiled by fxopack.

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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < bool exposed = true; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 diffuseUVSpeedAlphaOffset < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Diffuse Map. 
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной. 
Если включено Use Time текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и анатомируется в секвенции. "; string zName = "Forward Multiplier"; string zDesc = "Множитель яркости эффектов для Forward render."; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Lighting"; string wGroupName = "Volumetric Settings.Other"; > = float4(0.0, 0.0, 1.0, 0.0);
float4 diffuseUVScale < bool exposed = true; string xyName = "UV Scale"; string xyDesc = "Масштабирование Diffuse Map.
Изменяет масштаб Diffuse Map, для более крупного или мелкого рисунка текстуры.
Используются 2 значения для масштабирования по каждой оси. Вертикальной и горизонтальной.
Больше 1.0 - Текстура сжимается.
Меньше 1.0 - Текстура растягивается."; string groupName = "Volumetric Settings.Diffuse Map"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 distortion_UV_Speed_Amount < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Distortion Map. 
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной. 
Если включенно Use Time текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и анимируеться в сиквенции. "; string zwName = "Distortion Amount"; string zwDesc = "Сила воздействия Distortion Map. 
Текстура Distortion Map искажает UV координаты.
И как следствие смещает пиксели в соответствии с направлением из текстуры Distortion Map,
и дистанцией заданной в этом параметре.
Дистанция в UV координатах.
Используются 2 значения искажений по каждой оси. Вертикальной и горизонтальной. "; string xyGroupName = "Volumetric Settings.Distortion Map"; string zwGroupName = "Volumetric Settings.Diffuse Map"; >;
float distortionFrequency < bool exposed = true; string name = "Frequency"; string desc = "Частота блендинга кадров.
Кадры в секунду"; string groupName = "Volumetric Settings.Distortion Map.Distortion Animation"; > = 1.0;
float4 distortionFrames < bool exposed = true; string xyName = "Offset Frames"; string xyDesc = "Смещение в UV для второго кадра. 
Для анимации блендинга используется 2 кадра. 
Для 2го кадра мы смещаем UV координаты модели на эти значения.
Используются 2 значения для смещения по каждой оси. Вертикальной и горизонтальной."; string zwName = "Distance Frames"; string zwDesc = "Смещение UV по времени.
Блендинг идет циклами, в каждом цикле происходит бленд 2х кадров. 
Для каждого следующего цикла, мы смещаем UV координаты пар кадров на это значение. 
Используются 2 значения для смещения по каждой оси. Вертикальной и горизонтальной."; string groupName = "Volumetric Settings.Distortion Map.Distortion Animation"; > = float4(0.1, 0.2, 0.5, 0.5);
float4 phase_UV_Speed_Scale < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Animation Map. 
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной. 
Если включено Use Time текстура анимируеться в шэйдере.
Если нет то UV Speed задает смещение текстуры. "; string zwName = "UV Scale"; string zwDesc = "Масштабирование Animation Map.
Изменяет масштаб Animation Map, для более крупного или мелкого рисунка текстуры.
Используются 2 значения для масштабирования по каждой оси. Вертикальной и горизонтальной.
1.0 - Масштаб как у Diffuse map. 
Больше 1.0 - Текстура сжимается.
Меньше 1.0 - Текстура растягивается."; string groupName = "Volumetric Settings.Distortion Map.Animation Map"; > = float4(0.0, 0.0, 1.0, 1.0);
float4 opacity_UV_Speed_Scale < bool exposed = true; string xyName = "UV Speed"; string xyDesc = "Скорость смещения Opacity Map. 
Используются 2 значения для анимации по каждой оси. Вертикальной и горизонтальной. 
Если включено Use Time текстура анимируеться в шэйдере.
Если нет то UV Speed задает смещение текстуры. "; string zwName = "UV Scale"; string zwDesc = "Масштабирование Opacity Map.
Изменяет масштаб Opacity Map, для более крупного или мелкого рисунка текстуры.
Используются 2 значения для масштабирования по каждой оси. Вертикальной и горизонтальной.
1.0 - Масштаб как у Diffuse map. 
Больше 1.0 - Текстура сжимается.
Меньше 1.0 - Текстура растягиваться."; string groupName = "Volumetric Settings.Opacity Map"; > = float4(0.0, 0.0, 1.0, 1.0);
bool enableLighting < bool exposed = true; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; >;
float4 lightMultipliers < bool exposed = true; string xName = "Deferred Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; > = float4(1.0, 0.0, 0.0, 0.0);
float3 selfIllumLight < bool exposed = true; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
bool g_useTime < bool exposed = true; string name = "Use Time"; string desc = "Включает / выключает анимацию скролинга в шэйдере для: 
Opacity Map, Diffuse Map, Distortion Map, Animation Map.
Если включенно Use Time, текстура анимируется в шэйдере.
Если нет то этот параметр задает смещение текстуры, и его можно анимировать в сиквенции. "; string groupName = "Volumetric Settings.Other"; > = true;
float4 softBorders < bool exposed = true; string xName = "Soft Border Left"; string yName = "Soft Border Right"; string zName = "Soft Border Top"; string wName = "Soft Border Bottom"; string groupName = "Volumetric Settings.Soft Border"; float4 range = {0, 2, 0.01, 2}; >;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float overTerrainHeight < bool exposed = true; string name = "Over Terrain Height"; string desc = "Отступ модели от террейна при её приклеивании."; string groupName = "Model Settings"; string control = "Slider"; float4 range = {0, 50, 0.01, 2}; >;
float4 alphaFadeAmountSoft < bool exposed = true; string xName = "Fade Min Alpha"; string yName = "Fade Max Distance"; string zName = "Fade Min Distance"; string wName = "Soft Factor"; string groupName = "Volumetric Settings.Other"; > = float4(1.0, 1.0, 0.01, 0.1);
float4 compensationValue < bool exposed = true; string xName = "Tonemap Compensation"; string xDesc = "Рекомендуется использовать в диапазоне 0-1 (выкл/вкл)"; string xGroupName = "Volumetric Settings.Lighting"; >;
float4 opacity_UV_Distortion_Amount < bool exposed = true; string xyName = "Distortion Amount"; string zwName = "UV Scale"; string xyDesc = "Сила воздействия Distortion Map на Opacity Map. 
Текстура Distortion Map искажает UV координаты.
И как следствие смещает пиксели в соответствии с направлением из текстуры Distortion Map,
и расстоянием заданным в этом параметре.
Расстояние в UV координатах.
Используются 2 значения искажений по каждой оси. Вертикальной и горизонтальной. "; string zwDesc = " Масштабирование Distortion Map.
Изменяет масштаб Distortion Map, для более крупного или мелкого рисунка текстуры.
Используются 2 значения для масштабирования по каждой оси. Вертикальной и горизонтальной.
1.0 - Масштаб как у Diffuse map. 
Больше 1.0 - Текстура сжимается.
Меньше 1.0 - Текстура растягиваться."; string xyGroupName = "Volumetric Settings.Opacity Map"; string zwGroupName = "Volumetric Settings.Distortion Map"; > = float4(0.0, 0.0, 1.0, 1.0);
float fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; >;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool gradientMapEnable < bool exposed = true; string name = "Use Gradient Map"; string desc = "Включает использование градиент маппинга.
Для градиент маппинга используется альфа канал Diffuse Map.
Если используется Gradient map, RGB - каналы Diffuse Map не используется."; string groupName = "Volumetric Settings.Gradient Map"; > = false : [true, false];
selection bool useSoftEdges < bool exposed = true; string name = "Use Soft Edges"; string groupName = "Volumetric Settings.Soft Border"; > = false : [true, false];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool attachToTerrain < bool exposed = true; string name = "Attach Model to Terrain"; string desc = "Перед тем как использовать данный функционал убедитесь, пожалуйста, в том,
что координаты вашей модели лежат в положительном полупространстве после экспорта.
Кроме того ожидается, что минимальная по высоте вершина модели
будет принадлежать плоскости y = 0, а максимальная по высоте вершина 
модели - плоскости y = h, где h - высота модели."; string groupName = "Model Settings"; > = false : [true, false];
selection bool alphaFreshnelEnable < bool exposed = true; string name = "Use Alpha Freshnel Map"; string desc = "Включает Alpha Freshnel.
Изменяет прозрачность и цвет полигона, в зависимости от угла между нормалью полигона и направлением камеры.
Нужен для скрытия полигона, если мы видим его в торец. А также и других эффектов.
Прозрачность и цвет полигона меняються в соотвествии с картой градиента и углом между нормалью и камерой."; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool opacityMapEnable < bool exposed = true; string name = "Use Opacity Map"; string desc = "Включает использование карты непрозрачности"; string groupName = "Volumetric Settings.Opacity Map"; > = false : [true, false];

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
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;
Texture2D diffuseMap < bool exposed = true; string name = "Diffuse Map"; string desc = "Видимая текстура. 
Если не используется Gradient map, RGB берется из этой текстуры.
Если используется Gradient map, то он применяется к альфа каналу Diffuse Map. RGB - каналы Diffuse Map не используеться.
Альфа канал используется всегда."; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D gradientMap < bool exposed = true; string name = "Gradient Map"; string desc = "Текстура градиента. 
Для градиент маппинга используется альфа канал Diffuse Map.
Текстура прямоугольная ~ 128 x 4
В HDR формате сохранять из Photoshop как (32 32 32 32f ARGB 128 bbp floating point)
Крайне левое положение на текстуре черные пиксели.
Крайне правое положение белые пиксели."; string groupName = "Volumetric Settings.Gradient Map"; >;
Texture2D distortionMap < bool exposed = true; string name = "Distortion Map"; string desc = "Векторная текстура искажений. 
Используется RG каналы для направления искажений по каждой оси. Вертикальной и горизонтальной. 
Текстура Distortion Map искажает UV координаты,
и смещает пиксели в соответствии с направлением из текстуры Distortion Map
Средняя точка серого (128,128,128) - нет искажений.
Отклонения от этого параметра в большую или меньшую сторону искажают UV."; string groupName = "Volumetric Settings.Distortion Map"; >;
Texture2D phaseMap < bool exposed = true; string name = "Animation Map"; string desc = "Текстура рандомизации анимации блендинга кадров.
Задает смещение по фазе анимации в зависимости от интенсивности G канала. 
Используется только G канал.
Лучше всего использовать DXT1.
Если назначить текстуру залитую одним цветом, кадры будут равномерно блендиться. 
Эта текстура позволяет разбить равномерный бленд кадров 
и получить не однородную анимацию."; string groupName = "Volumetric Settings.Distortion Map.Animation Map"; >;
Texture2D opacityMap < bool exposed = true; string name = "Opacity Map"; string desc = "Текстура прозрачности.
Как бы второй альфа канал.
Используется только G канал.
Лучше всего использовать DXT1."; string groupName = "Volumetric Settings.Opacity Map"; >;
Texture2D rampFreshnelMap < bool exposed = true; string name = "Freshnel Map"; string desc = "Текстура градиента. 
Цвет пикселя семплируеться из Freshnel Map,
с изменение угла между нормалью полигона и направлением камеры.
Текстура прямоугольная ~ 128 x 4
В HDR формате, сохраняеться из Photoshop как (32 32 32 32f ARGB 128 bbp floating point)
Крайне левое положение на текстуре - полигон виден в торец (угол 90 градусов).
Крайне правое положение - полигон виден фронтально (угол 0 градусов)."; string groupName = "Volumetric Settings.Alpha Freshnel"; >;

#define FXO_BLEND(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_COLOR : (x0 < 5) ? INV_SRC_COLOR : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_COLOR : (x0 < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT
#define FXO_BLENDALPHA(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_ALPHA : (x0 < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_ALPHA : (x0 < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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

sampler gradientMapSampler = sampler_state
{
    Texture = gradientMap;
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

sampler rampFreshnelMapSampler = sampler_state
{
    Texture = rampFreshnelMap;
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
    float4 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float texcoord5 : TEXCOORD5;
    float texcoord6 : TEXCOORD6;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool AttachToTerrain)
{
    VS_OUTPUT output;
    float2 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xz;
    float2 product = input.texcoord0 * diffuseUVScale.xy;
    float value11 = g_useTime ? g_time.x : 1.0;
    float2 sum9 = g_cameraPos.xz - transformed;
    float value12 = float(input.normal0 >> 8u & 255u);
    float value13 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value12 * 0.007874016
        - 1.0, value13 * 0.007874016 - 1.0), (float3x3)g_world).yzx);
    float3 product1 = lightMultipliers.y * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float value14 = enableLighting
        ? (product1.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.x)
        * input.color0.x : input.color0.x;
    float value15 = enableLighting
        ? (product1.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.y)
        * input.color0.y : input.color0.y;
    float value16 = enableLighting
        ? (product1.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * lightMultipliers.z + selfIllumLight.z)
        * input.color0.z : input.color0.z;
    float2 sum10 = transformed - g_fogParams.m_centerPosition.xz;
    float4 factor = saturate((transformed.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value17 = max(factor.yw, factor.xz);
    float value18 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);

    output.texcoord0 = float4(value11 * diffuseUVSpeedAlphaOffset.xy + product,
        (value11 * phase_UV_Speed_Scale.xy + product) * phase_UV_Speed_Scale.zw);
    output.texcoord1 = float4((value11 * distortion_UV_Speed_Amount.xy + product) * opacity_UV_Distortion_Amount.zw,
        (value11 * opacity_UV_Speed_Scale.xy + input.texcoord0) * opacity_UV_Speed_Scale.zw);
    output.texcoord2 = input.texcoord0;
    output.texcoord3 = float4(value14 * TintlColor.x * lightMultipliers.x, value15 * TintlColor.y * lightMultipliers.x,
        value16 * TintlColor.z * lightMultipliers.x, input.color0.w * TintlColor.w);

    float value10;

    if (AttachToTerrain)
    {
        float2 sum = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
        float2 value = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum * g_atlasDescHM.grid.xy), 0.0));
        float2 sum1 = sum * g_atlasDescHM.grid.xy - value;
        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
            float4((value + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
        float value1 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
        float value2 = floor(atlasIndirectHMSample.x - value1 / g_atlasDescHM.grid.z);
        float sum2 = value2 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
        float sum3 = value1 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w;
        float sum4 = (value2 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum2;
        float sum5 = (value1 + 1.0) * g_atlasDescHM.tex.z - 1.0 - g_atlasDescHM.tex.w - sum3;
        float sum6 = min(sum4, sum4 * sum1.x) + sum2;
        float sum7 = min(sum5, sum5 * sum1.y) + sum3;
        float value3 = frac(sum6);
        float value4 = frac(sum7);
        int value5 = int(sum6);
        int value6 = int(sum7);
        int value7 = value5 + 1;
        int value8 = value6 + 1;
        int value9 = 0 + 0;
        float blended = lerp(g_atlasTilesHM.Load(int3(value5 + 0, value8, value9)).x,
            g_atlasTilesHM.Load(int3(value7, value8, value9)).x, value3);
        float4 atlasTilesHMSample = g_atlasTilesHM.Load(int3(value5, value6, 0));

        value10 = lerp(lerp(atlasTilesHMSample.x, g_atlasTilesHM.Load(int3(value7, value6 + 0, value9)).x, value3),
            blended, value4) + overTerrainHeight + input.position0.y;
    }
    else
    {
        value10 = mul(float4(input.position0.xyz, 1.0), g_world).y;
    }

    float4 transformed1 = mul(float4(float3(transformed.x, value10, transformed.y), 1.0), g_viewProjMat);
    float sum8 = transformed1.w + diffuseUVSpeedAlphaOffset.w;
    float sum11 = value10 - g_fogParams.m_centerPosition.y;
    float product2 = (0.001 < abs(sum11) ? sum11 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float dotProduct = dot(float3(sum10.x, sum11, sum10.y), float3(sum10.x, sum11, sum10.y));
    float product3 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(float3(sum10.x, sum11, sum10.y)), -g_sunLight.m_dir));
    float sum12 = 1.0 - min(exp2(-(max(product3 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio)), 1.0);

    output.sv_position0 = float4(transformed1.xy, transformed1.w * transformed1.z / sum8, transformed1.w);
    output.texcoord5 = sum8;
    output.texcoord6 = 1.0 - (1.0
        - abs(dot(normalize(float3(sum9.x, g_cameraPos.y - value10, sum9.y)).yzx, direction)));

    float value19 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - value10 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value17.y, value17.x) : 0.0;
    float blended1 = lerp(1.0
        - min(exp2(-(max(product3 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value19);

    output.texcoord4 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + lerp(sum12, 1.0, value19)
        * (pow(factor1, value18) * g_fogParams.m_scatterColorSunExp.xyz)) * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended1 * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaFreshnelEnable, uniform bool GradientMapEnable,
    uniform bool OpacityMapEnable, uniform bool UseSoftEdges)
{
    PS_OUTPUT output;
    float sum1 = phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.zw).y - 0.5;
    float sum2 = g_time.x * distortionFrequency + sum1 * 2.0;
    float2 sum3 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum2 - 0.5)).xy - 0.5;
    float2 sum4 = distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord1.xy - distortionFrames.xy
        * floor(sum2) + distortionFrames.zw).xy - 0.5;
    float sum5 = sin(sum2 * 6.283185 - 1.5707963) + 1.0;
    float2 sum6 = sum4 * 2.0 * (sum5 * 0.5) + sum3 * 2.0 * (1.0 - sum5 * 0.5);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum6
        * distortion_UV_Speed_Amount.zw + input.texcoord0.xy);
    float2 product2 = input.sv_position0.xy * g_screen.zw;
    float factor = saturate(1.0 / max(alphaFadeAmountSoft.w, 0.0001)
        * (g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2, 0.0).x * g_farNearPlane.x
        - input.texcoord5));
    float sum7 = input.texcoord5 - alphaFadeAmountSoft.z;
    float product3 = factor * (saturate(saturate(sum7 / (alphaFadeAmountSoft.y - alphaFadeAmountSoft.z))
        + alphaFadeAmountSoft.x) * input.texcoord3.w);

    if (OpacityMapEnable)
    {
        product3 *= opacityMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, sum6 * opacity_UV_Distortion_Amount.xy
            * opacity_UV_Speed_Scale.zw + input.texcoord1.zw).y;
    }

    float diffuseMapW;

    if (UseSoftEdges)
    {
        float2 sum = 1.0 - softBorders.yw;
        float2 ratio = (input.texcoord2 - sum) / (1.01 - sum);
        float2 product = (1.0 - saturate(ratio)) * saturate((input.texcoord2 + 0.01) / (softBorders.xz + 0.01));
        float product1 = product.y * product.x;

        diffuseMapW = product1 * product1 * (3.0 - product1 * 2.0) * diffuseMapSample.w;
    }
    else
    {
        diffuseMapW = diffuseMapSample.w;
    }

    float product4 = diffuseMapW * product3;
    float3 gradientMapXyz;
    float4 rampFreshnelMapSample, gradientMapSample;

    if (AlphaFreshnelEnable && !GradientMapEnable)
    {
        rampFreshnelMapSample = tex2D(rampFreshnelMapSampler, float2(input.texcoord6, 0.5));
    }
    else if (!AlphaFreshnelEnable && GradientMapEnable)
    {
        gradientMapSample = tex2D(gradientMapSampler, float2(product4, 0.5));
        gradientMapXyz = gradientMapSample.xyz;
    }

    if (!GradientMapEnable)
    {
        gradientMapXyz = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
    }

    float3 rampFreshnelMapXyz1, rampFreshnelMapXyz;
    float4 gradientMapSample1;

    if (!AlphaFreshnelEnable || !GradientMapEnable)
    {
        rampFreshnelMapXyz = gradientMapXyz * input.texcoord3.xyz;
    }
    else
    {
        float4 rampFreshnelMapSample1 = rampFreshnelMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float2(input.texcoord6, 0.5));

        gradientMapSample1 = gradientMap.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float2(product4 * rampFreshnelMapSample1.w, 0.5));
        rampFreshnelMapXyz = rampFreshnelMapSample1.xyz;
        rampFreshnelMapXyz1 = gradientMapSample1.xyz * input.texcoord3.xyz;
    }

    if (AlphaFreshnelEnable)
    {
        if (!GradientMapEnable)
        {
            rampFreshnelMapXyz1 = rampFreshnelMapSample.xyz;
        }

        rampFreshnelMapXyz *= rampFreshnelMapXyz1;
    }

    float3 product5 = rampFreshnelMapXyz * g_volumetricEffectsMul;
    float3 blended = lerp(product5, product5
        * min(max(g_lastFrameAvgLumMap.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(0.0, 0.0)).x, 0.1), 10.0),
        compensationValue.x);

    output.sv_target0.xyz = lerp(blended, blended * input.texcoord4.w + input.texcoord4.xyz, 1.0
        - saturate(fogAdjustBlend));

    if (GradientMapEnable)
    {
        if (AlphaFreshnelEnable)
        {
            output.sv_target0.w = gradientMapSample1.w;
        }
        else
        {
            output.sv_target0.w = gradientMapSample.w;
        }
    }
    else if (AlphaFreshnelEnable)
    {
        output.sv_target0.w = product4 * rampFreshnelMapSample.w;
    }
    else
    {
        output.sv_target0.w = product4;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = FXO_BLEND(srcBlend);
            DestBlend = FXO_BLEND(destBlend);
            BlendOp = ADD;
            SrcBlendAlpha = FXO_BLENDALPHA(srcBlend);
            DestBlendAlpha = FXO_BLENDALPHA(destBlend);
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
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
        VertexShader = compile vs_4_0 fxo_entry0(attachToTerrain);
        PixelShader = compile ps_4_0 fxo_entry1(alphaFreshnelEnable, gradientMapEnable, opacityMapEnable, useSoftEdges);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerModelDrawMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_edgeDrawerModelDrawMode == 2) ? 0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_edgeDrawerModelDrawMode == 0 || g_edgeDrawerModelDrawMode == 3) ? GREATER : LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

