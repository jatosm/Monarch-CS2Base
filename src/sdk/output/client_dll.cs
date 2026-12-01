


namespace CS2Dumper.Schemas {



    public static class ClientDll {


        public enum C_BaseCombatCharacter__WaterWakeMode_t : uint {
            WATER_WAKE_NONE = 0x0,
            WATER_WAKE_IDLE = 0x1,
            WATER_WAKE_WALKING = 0x2,
            WATER_WAKE_RUNNING = 0x3,
            WATER_WAKE_WATER_OVERHEAD = 0x4
        }


        public enum PulseBestOutflowRules_t : uint {
            SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
            SORT_BY_OUTFLOW_INDEX = 0x1
        }


        public enum PulseCursorCancelPriority_t : uint {
            None = 0x0,
            CancelOnSucceeded = 0x1,
            SoftCancel = 0x2,
            HardCancel = 0x3
        }


        public enum PulseMethodCallMode_t : uint {
            SYNC_WAIT_FOR_COMPLETION = 0x0,
            ASYNC_FIRE_AND_FORGET = 0x1
        }


        public enum PulseCursorWakePriority_t : uint {
            WakeElegantly = 0x0,
            WakeImmediate = 0x1
        }


        public enum CompositeMaterialInputLooseVariableType_t : uint {
            LOOSE_VARIABLE_TYPE_BOOLEAN = 0x0,
            LOOSE_VARIABLE_TYPE_INTEGER1 = 0x1,
            LOOSE_VARIABLE_TYPE_INTEGER2 = 0x2,
            LOOSE_VARIABLE_TYPE_INTEGER3 = 0x3,
            LOOSE_VARIABLE_TYPE_INTEGER4 = 0x4,
            LOOSE_VARIABLE_TYPE_FLOAT1 = 0x5,
            LOOSE_VARIABLE_TYPE_FLOAT2 = 0x6,
            LOOSE_VARIABLE_TYPE_FLOAT3 = 0x7,
            LOOSE_VARIABLE_TYPE_FLOAT4 = 0x8,
            LOOSE_VARIABLE_TYPE_COLOR4 = 0x9,
            LOOSE_VARIABLE_TYPE_STRING = 0xA,
            LOOSE_VARIABLE_TYPE_SYSTEMVAR = 0xB,
            LOOSE_VARIABLE_TYPE_RESOURCE_MATERIAL = 0xC,
            LOOSE_VARIABLE_TYPE_RESOURCE_TEXTURE = 0xD,
            LOOSE_VARIABLE_TYPE_PANORAMA_RENDER = 0xE
        }


        public enum CompositeMaterialInputTextureType_t : uint {
            INPUT_TEXTURE_TYPE_DEFAULT = 0x0,
            INPUT_TEXTURE_TYPE_NORMALMAP = 0x1,
            INPUT_TEXTURE_TYPE_COLOR = 0x2,
            INPUT_TEXTURE_TYPE_MASKS = 0x3,
            INPUT_TEXTURE_TYPE_ROUGHNESS = 0x4,
            INPUT_TEXTURE_TYPE_PEARLESCENCE_MASK = 0x5,
            INPUT_TEXTURE_TYPE_AO = 0x6,
            INPUT_TEXTURE_TYPE_POSITION = 0x7
        }


        public enum InventoryNodeType_t : uint {
            NODE_TYPE_INVALID = 0x0,
            VIRTUAL_NODE_SCHEMA_PREFAB = 0x1,
            VIRTUAL_NODE_SCHEMA_ITEMDEF = 0x2,
            VIRTUAL_NODE_SCHEMA_STICKER = 0x3,
            VIRTUAL_NODE_SCHEMA_KEYCHAIN = 0x4,
            CONCRETE_NODE_SCHEMA_PREFAB = 0x5,
            CONCRETE_NODE_SCHEMA_ITEMDEF = 0x6,
            CONCRETE_NODE_SCHEMA_STICKER = 0x7,
            CONCRETE_NODE_SCHEMA_KEYCHAIN = 0x8
        }


        public enum CompositeMaterialInputContainerSourceType_t : uint {
            CONTAINER_SOURCE_TYPE_TARGET_MATERIAL = 0x0,
            CONTAINER_SOURCE_TYPE_MATERIAL_FROM_TARGET_ATTR = 0x1,
            CONTAINER_SOURCE_TYPE_SPECIFIC_MATERIAL = 0x2,
            CONTAINER_SOURCE_TYPE_LOOSE_VARIABLES = 0x3,
            CONTAINER_SOURCE_TYPE_VARIABLE_FROM_TARGET_ATTR = 0x4,
            CONTAINER_SOURCE_TYPE_TARGET_INSTANCE_MATERIAL = 0x5
        }


        public enum CompMatPropertyMutatorType_t : uint {
            COMP_MAT_PROPERTY_MUTATOR_INIT = 0x0,
            COMP_MAT_PROPERTY_MUTATOR_COPY_MATCHING_KEYS = 0x1,
            COMP_MAT_PROPERTY_MUTATOR_COPY_KEYS_WITH_SUFFIX = 0x2,
            COMP_MAT_PROPERTY_MUTATOR_COPY_PROPERTY = 0x3,
            COMP_MAT_PROPERTY_MUTATOR_SET_VALUE = 0x4,
            COMP_MAT_PROPERTY_MUTATOR_GENERATE_TEXTURE = 0x5,
            COMP_MAT_PROPERTY_MUTATOR_CONDITIONAL_MUTATORS = 0x6,
            COMP_MAT_PROPERTY_MUTATOR_POP_INPUT_QUEUE = 0x7,
            COMP_MAT_PROPERTY_MUTATOR_DRAW_TEXT = 0x8,
            COMP_MAT_PROPERTY_MUTATOR_RANDOM_ROLL_INPUT_VARIABLES = 0x9
        }


        public enum CompositeMaterialVarSystemVar_t : uint {
            COMPMATSYSVAR_COMPOSITETIME = 0x0,
            COMPMATSYSVAR_EMPTY_RESOURCE_SPACER = 0x1
        }


        public enum P2P_Messages : uint {
            p2p_TextMessage = 0x100,
            p2p_Voice = 0x101,
            p2p_Ping = 0x102,
            p2p_VRAvatarPosition = 0x103,
            p2p_WatchSynchronization = 0x104,
            p2p_FightingGame_GameData = 0x105,
            p2p_FightingGame_Connection = 0x106
        }


        public enum CompositeMaterialMatchFilterType_t : uint {
            MATCH_FILTER_MATERIAL_ATTRIBUTE_EXISTS = 0x0,
            MATCH_FILTER_MATERIAL_SHADER = 0x1,
            MATCH_FILTER_MATERIAL_NAME_SUBSTR = 0x2,
            MATCH_FILTER_MATERIAL_ATTRIBUTE_EQUALS = 0x3,
            MATCH_FILTER_MATERIAL_PROPERTY_EXISTS = 0x4,
            MATCH_FILTER_MATERIAL_PROPERTY_EQUALS = 0x5
        }


        public enum CompMatPropertyMutatorConditionType_t : uint {
            COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_EXISTS = 0x0,
            COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_VALUE_EXISTS = 0x1,
            COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_VALUE_EQUALS = 0x2
        }


        public static class C_CSGO_TeamIntroCharacterPosition {
        }


        public static class C_FireCrackerBlast {
        }


        public static class CCSGO_WingmanIntroCounterTerroristPosition {
        }








        public static class CPulseCell_WaitForCursorsWithTag {
            public const nint m_bTagSelfWhenComplete = 0x128;
            public const nint m_nDesiredKillPriority = 0x12C;
        }


        public static class C_SceneEntity__QueuedEvents_t {
            public const nint starttime = 0x0;
        }


        public static class CCSPlayer_PingServices {
            public const nint m_hPlayerPing = 0x48;
        }


        public static class CEconItemAttribute {
            public const nint m_iAttributeDefinitionIndex = 0x30;
            public const nint m_flValue = 0x34;
            public const nint m_flInitialValue = 0x38;
            public const nint m_nRefundableCurrency = 0x3C;
            public const nint m_bSetBonus = 0x40;
        }





        public static class CPulseCell_RaceCursors {
            public const nint m_Outflows = 0xD8;
            public const nint m_OnFinished = 0xF0;
        }


        public static class CFuncRetakeBarrier {
        }





        public static class C_EnvWindShared {
            public const nint m_flStartTime = 0x8;
            public const nint m_iWindSeed = 0xC;
            public const nint m_iMinWind = 0x10;
            public const nint m_iMaxWind = 0x12;
            public const nint m_windRadius = 0x14;
            public const nint m_iMinGust = 0x18;
            public const nint m_iMaxGust = 0x1A;
            public const nint m_flMinGustDelay = 0x1C;
            public const nint m_flMaxGustDelay = 0x20;
            public const nint m_flGustDuration = 0x24;
            public const nint m_iGustDirChange = 0x28;
            public const nint m_iInitialWindDir = 0x2A;
            public const nint m_flInitialWindSpeed = 0x2C;
            public const nint m_location = 0x30;
            public const nint m_hEntOwner = 0x3C;
        }


        public static class C_SkyCamera {
            public const nint m_skyboxData = 0x600;
            public const nint m_skyboxSlotToken = 0x690;
            public const nint m_bUseAngles = 0x694;
            public const nint m_pNext = 0x698;
        }





        public static class CPulseCell_Base {
            public const nint m_nEditorNodeID = 0x8;
        }


        public static class C_FuncRotating {
        }


        public static class C_SoundOpvarSetPointBase {
            public const nint m_iszStackName = 0x600;
            public const nint m_iszOperatorName = 0x608;
            public const nint m_iszOpvarName = 0x610;
            public const nint m_iOpvarIndex = 0x618;
            public const nint m_bUseAutoCompare = 0x61C;
            public const nint m_bFastRefresh = 0x61D;
        }


        public static class C_EnvCubemapFog {
            public const nint m_flEndDistance = 0x600;
            public const nint m_flStartDistance = 0x604;
            public const nint m_flFogFalloffExponent = 0x608;
            public const nint m_bHeightFogEnabled = 0x60C;
            public const nint m_flFogHeightWidth = 0x610;
            public const nint m_flFogHeightEnd = 0x614;
            public const nint m_flFogHeightStart = 0x618;
            public const nint m_flFogHeightExponent = 0x61C;
            public const nint m_flLODBias = 0x620;
            public const nint m_bActive = 0x624;
            public const nint m_bStartDisabled = 0x625;
            public const nint m_flFogMaxOpacity = 0x628;
            public const nint m_nCubemapSourceType = 0x62C;
            public const nint m_hSkyMaterial = 0x630;
            public const nint m_iszSkyEntity = 0x638;
            public const nint m_nHeightFogType = 0x640;
            public const nint m_nFogHeightBlendMode = 0x644;
            public const nint m_nFogHeightCoordinateSpace = 0x648;
            public const nint m_nDistanceFogType = 0x64C;
            public const nint m_DistanceFogCurveString = 0x650;
            public const nint m_HeightFogCurveString = 0x658;
            public const nint m_hFogCubemapTexture = 0x6F0;
            public const nint m_bHasHeightFogEnd = 0x6F8;
            public const nint m_bFirstTime = 0x6F9;
        }


        public static class C_CSGO_TeamSelectTerroristPosition {
        }


        public static class C_EnvParticleGlow {
            public const nint m_flAlphaScale = 0x1668;
            public const nint m_flRadiusScale = 0x166C;
            public const nint m_flSelfIllumScale = 0x1670;
            public const nint m_ColorTint = 0x1674;
            public const nint m_hTextureOverride = 0x1678;
        }


        public static class CCS_PortraitWorldCallbackHandler {
        }


        public static class CCSPlayerController_InventoryServices {
            public const nint m_vecNetworkableLoadout = 0x40;
            public const nint m_unMusicID = 0x58;
            public const nint m_rank = 0x5C;
            public const nint m_nPersonaDataPublicLevel = 0x74;
            public const nint m_nPersonaDataPublicCommendsLeader = 0x78;
            public const nint m_nPersonaDataPublicCommendsTeacher = 0x7C;
            public const nint m_nPersonaDataPublicCommendsFriendly = 0x80;
            public const nint m_nPersonaDataXpTrailLevel = 0x84;
            public const nint m_vecServerAuthoritativeWeaponSlots = 0x88;
        }


        public static class CCSPlayerModernJump {
            public const nint m_nLastActualJumpPressTick = 0x10;
            public const nint m_flLastActualJumpPressFrac = 0x14;
            public const nint m_nLastUsableJumpPressTick = 0x18;
            public const nint m_flLastUsableJumpPressFrac = 0x1C;
            public const nint m_nLastLandedTick = 0x20;
            public const nint m_flLastLandedFrac = 0x24;
            public const nint m_flLastLandedVelocityX = 0x28;
            public const nint m_flLastLandedVelocityY = 0x2C;
            public const nint m_flLastLandedVelocityZ = 0x30;
        }


        public static class C_EconEntity__AttachedModelData_t {
            public const nint m_iModelDisplayFlags = 0x0;
        }


        public static class CPulse_ResumePoint {
        }


        public static class CTriggerFan {
            public const nint m_vFanOriginOffset = 0x1180;
            public const nint m_vDirection = 0x118C;
            public const nint m_bPushTowardsInfoTarget = 0x1198;
            public const nint m_bPushAwayFromInfoTarget = 0x1199;
            public const nint m_qNoiseDelta = 0x11A0;
            public const nint m_hInfoFan = 0x11B0;
            public const nint m_flForce = 0x11B4;
            public const nint m_bFalloff = 0x11B8;
            public const nint m_RampTimer = 0x11C0;
        }


        public static class C_HostageCarriableProp {
        }


        public static class C_BulletHitModel {
            public const nint m_matLocal = 0x1268;
            public const nint m_iBoneIndex = 0x1298;
            public const nint m_hPlayerParent = 0x129C;
            public const nint m_bIsHit = 0x12A0;
            public const nint m_flTimeCreated = 0x12A4;
            public const nint m_vecStartPos = 0x12A8;
        }


        public static class C_FuncElectrifiedVolume {
            public const nint m_nAmbientEffect = 0x1098;
            public const nint m_EffectName = 0x10A0;
            public const nint m_bState = 0x10A8;
        }


        public static class C_MapVetoPickController {
            public const nint m_nDraftType = 0x610;
            public const nint m_nTeamWinningCoinToss = 0x614;
            public const nint m_nTeamWithFirstChoice = 0x618;
            public const nint m_nVoteMapIdsList = 0x718;
            public const nint m_nAccountIDs = 0x734;
            public const nint m_nMapId0 = 0x834;
            public const nint m_nMapId1 = 0x934;
            public const nint m_nMapId2 = 0xA34;
            public const nint m_nMapId3 = 0xB34;
            public const nint m_nMapId4 = 0xC34;
            public const nint m_nMapId5 = 0xD34;
            public const nint m_nStartingSide0 = 0xE34;
            public const nint m_nCurrentPhase = 0xF34;
            public const nint m_nPhaseStartTick = 0xF38;
            public const nint m_nPhaseDurationTicks = 0xF3C;
            public const nint m_nPostDataUpdateTick = 0xF40;
            public const nint m_bDisabledHud = 0xF44;
        }


        public static class C_EnvVolumetricFogVolume {
            public const nint m_bActive = 0x600;
            public const nint m_vBoxMins = 0x604;
            public const nint m_vBoxMaxs = 0x610;
            public const nint m_bStartDisabled = 0x61C;
            public const nint m_bIndirectUseLPVs = 0x61D;
            public const nint m_flStrength = 0x620;
            public const nint m_nFalloffShape = 0x624;
            public const nint m_flFalloffExponent = 0x628;
            public const nint m_flHeightFogDepth = 0x62C;
            public const nint m_fHeightFogEdgeWidth = 0x630;
            public const nint m_fIndirectLightStrength = 0x634;
            public const nint m_fSunLightStrength = 0x638;
            public const nint m_fNoiseStrength = 0x63C;
            public const nint m_TintColor = 0x640;
            public const nint m_bOverrideTintColor = 0x644;
            public const nint m_bOverrideIndirectLightStrength = 0x645;
            public const nint m_bOverrideSunLightStrength = 0x646;
            public const nint m_bOverrideNoiseStrength = 0x647;
        }


        public static class C_CSGO_EndOfMatchCharacterPosition {
        }







        public static class CPulseCell_PlaySequence {
            public const nint m_SequenceName = 0xD8;
            public const nint m_PulseAnimEvents = 0xE0;
            public const nint m_OnFinished = 0xF8;
        }


        public static class C_BarnLight {
            public const nint m_bEnabled = 0x1098;
            public const nint m_nColorMode = 0x109C;
            public const nint m_Color = 0x10A0;
            public const nint m_flColorTemperature = 0x10A4;
            public const nint m_flBrightness = 0x10A8;
            public const nint m_flBrightnessScale = 0x10AC;
            public const nint m_nDirectLight = 0x10B0;
            public const nint m_nBakedShadowIndex = 0x10B4;
            public const nint m_nLightPathUniqueId = 0x10B8;
            public const nint m_nLightMapUniqueId = 0x10BC;
            public const nint m_nLuminaireShape = 0x10C0;
            public const nint m_flLuminaireSize = 0x10C4;
            public const nint m_flLuminaireAnisotropy = 0x10C8;
            public const nint m_LightStyleString = 0x10D0;
            public const nint m_flLightStyleStartTime = 0x10D8;
            public const nint m_QueuedLightStyleStrings = 0x10E0;
            public const nint m_LightStyleEvents = 0x10F8;
            public const nint m_LightStyleTargets = 0x1110;
            public const nint m_StyleEvent = 0x1128;
            public const nint m_hLightCookie = 0x1188;
            public const nint m_flShape = 0x1190;
            public const nint m_flSoftX = 0x1194;
            public const nint m_flSoftY = 0x1198;
            public const nint m_flSkirt = 0x119C;
            public const nint m_flSkirtNear = 0x11A0;
            public const nint m_vSizeParams = 0x11A4;
            public const nint m_flRange = 0x11B0;
            public const nint m_vShear = 0x11B4;
            public const nint m_nBakeSpecularToCubemaps = 0x11C0;
            public const nint m_vBakeSpecularToCubemapsSize = 0x11C4;
            public const nint m_flBakeSpecularToCubemapsScale = 0x11D0;
            public const nint m_nCastShadows = 0x11D4;
            public const nint m_nShadowMapSize = 0x11D8;
            public const nint m_nShadowPriority = 0x11DC;
            public const nint m_bContactShadow = 0x11E0;
            public const nint m_bForceShadowsEnabled = 0x11E1;
            public const nint m_nBounceLight = 0x11E4;
            public const nint m_flBounceScale = 0x11E8;
            public const nint m_flMinRoughness = 0x11EC;
            public const nint m_vAlternateColor = 0x11F0;
            public const nint m_fAlternateColorBrightness = 0x11FC;
            public const nint m_nFog = 0x1200;
            public const nint m_flFogStrength = 0x1204;
            public const nint m_nFogShadows = 0x1208;
            public const nint m_flFogScale = 0x120C;
            public const nint m_flFadeSizeStart = 0x1210;
            public const nint m_flFadeSizeEnd = 0x1214;
            public const nint m_flShadowFadeSizeStart = 0x1218;
            public const nint m_flShadowFadeSizeEnd = 0x121C;
            public const nint m_bPrecomputedFieldsValid = 0x1220;
            public const nint m_vPrecomputedBoundsMins = 0x1224;
            public const nint m_vPrecomputedBoundsMaxs = 0x1230;
            public const nint m_vPrecomputedOBBOrigin = 0x123C;
            public const nint m_vPrecomputedOBBAngles = 0x1248;
            public const nint m_vPrecomputedOBBExtent = 0x1254;
            public const nint m_nPrecomputedSubFrusta = 0x1260;
            public const nint m_vPrecomputedOBBOrigin0 = 0x1264;
            public const nint m_vPrecomputedOBBAngles0 = 0x1270;
            public const nint m_vPrecomputedOBBExtent0 = 0x127C;
            public const nint m_vPrecomputedOBBOrigin1 = 0x1288;
            public const nint m_vPrecomputedOBBAngles1 = 0x1294;
            public const nint m_vPrecomputedOBBExtent1 = 0x12A0;
            public const nint m_vPrecomputedOBBOrigin2 = 0x12AC;
            public const nint m_vPrecomputedOBBAngles2 = 0x12B8;
            public const nint m_vPrecomputedOBBExtent2 = 0x12C4;
            public const nint m_vPrecomputedOBBOrigin3 = 0x12D0;
            public const nint m_vPrecomputedOBBAngles3 = 0x12DC;
            public const nint m_vPrecomputedOBBExtent3 = 0x12E8;
            public const nint m_vPrecomputedOBBOrigin4 = 0x12F4;
            public const nint m_vPrecomputedOBBAngles4 = 0x1300;
            public const nint m_vPrecomputedOBBExtent4 = 0x130C;
            public const nint m_vPrecomputedOBBOrigin5 = 0x1318;
            public const nint m_vPrecomputedOBBAngles5 = 0x1324;
            public const nint m_vPrecomputedOBBExtent5 = 0x1330;
            public const nint m_bInitialBoneSetup = 0x1380;
            public const nint m_VisClusters = 0x1388;
        }





        public static class CPulseCell_LerpCameraSettings {
            public const nint m_flSeconds = 0x120;
            public const nint m_Start = 0x124;
            public const nint m_End = 0x134;
        }


        public static class CPointOffScreenIndicatorUi {
            public const nint m_bBeenEnabled = 0x1300;
            public const nint m_bHide = 0x1301;
            public const nint m_flSeenTargetTime = 0x1304;
            public const nint m_pTargetPanel = 0x1308;
        }


        public static class CCSObserver_UseServices {
        }


        public static class C_PostProcessingVolume {
            public const nint m_hPostSettings = 0x1190;
            public const nint m_flFadeDuration = 0x1198;
            public const nint m_flMinLogExposure = 0x119C;
            public const nint m_flMaxLogExposure = 0x11A0;
            public const nint m_flMinExposure = 0x11A4;
            public const nint m_flMaxExposure = 0x11A8;
            public const nint m_flExposureCompensation = 0x11AC;
            public const nint m_flExposureFadeSpeedUp = 0x11B0;
            public const nint m_flExposureFadeSpeedDown = 0x11B4;
            public const nint m_flTonemapEVSmoothingRange = 0x11B8;
            public const nint m_bMaster = 0x11BC;
            public const nint m_bExposureControl = 0x11BD;
        }


        public static class CCSMinimapVolume {
            public const nint m_strMinimapName = 0x1198;
        }


        public static class CCSPlayer_UseServices {
        }





        public static class C_BaseModelEntity__Emphasized_Phoneme {
            public const nint m_sClassName = 0x0;
            public const nint m_flAmount = 0x18;
            public const nint m_bRequired = 0x1C;
            public const nint m_bBasechecked = 0x1D;
            public const nint m_bValid = 0x1E;
        }


        public static class C_CSGO_CounterTerroristWingmanIntroCamera {
        }









        public static class CPulseCell_PickBestOutflowSelector {
            public const nint m_nCheckType = 0x48;
            public const nint m_OutflowList = 0x50;
        }


        public static class CInfoFan {
            public const nint m_fFanForceMaxRadius = 0x640;
            public const nint m_fFanForceMinRadius = 0x644;
            public const nint m_flCurveDistRange = 0x648;
            public const nint m_FanForceCurveString = 0x650;
        }


        public static class C_VoteController {
            public const nint m_iActiveIssueIndex = 0x610;
            public const nint m_iOnlyTeamToVote = 0x614;
            public const nint m_nVoteOptionCount = 0x618;
            public const nint m_nPotentialVotes = 0x62C;
            public const nint m_bVotesDirty = 0x630;
            public const nint m_bTypeDirty = 0x631;
            public const nint m_bIsYesNoVote = 0x632;
        }


        public static class C_C4 {
            public const nint m_activeLightParticleIndex = 0x1F60;
            public const nint m_eActiveLightEffect = 0x1F64;
            public const nint m_bStartedArming = 0x1F68;
            public const nint m_fArmedTime = 0x1F6C;
            public const nint m_bBombPlacedAnimation = 0x1F70;
            public const nint m_bIsPlantingViaUse = 0x1F71;
            public const nint m_entitySpottedState = 0x1F78;
            public const nint m_nSpotRules = 0x1F90;
            public const nint m_bPlayedArmingBeeps = 0x1F94;
            public const nint m_bBombPlanted = 0x1F9B;
        }


        public static class C_CSPlayerPawnBase {
            public const nint m_pPingServices = 0x14D8;
            public const nint m_previousPlayerState = 0x14E0;
            public const nint m_iPlayerState = 0x14E4;
            public const nint m_bHasMovedSinceSpawn = 0x14E8;
            public const nint m_flLastSpawnTimeIndex = 0x14EC;
            public const nint m_iProgressBarDuration = 0x14F0;
            public const nint m_flProgressBarStartTime = 0x14F4;
            public const nint m_flClientDeathTime = 0x14F8;
            public const nint m_flFlashBangTime = 0x14FC;
            public const nint m_flFlashScreenshotAlpha = 0x1500;
            public const nint m_flFlashOverlayAlpha = 0x1504;
            public const nint m_bFlashBuildUp = 0x1508;
            public const nint m_bFlashDspHasBeenCleared = 0x1509;
            public const nint m_bFlashScreenshotHasBeenGrabbed = 0x150A;
            public const nint m_flFlashMaxAlpha = 0x150C;
            public const nint m_flFlashDuration = 0x1510;
            public const nint m_flClientHealthFadeChangeTimestamp = 0x1514;
            public const nint m_nClientHealthFadeParityValue = 0x1518;
            public const nint m_fNextThinkPushAway = 0x151C;
            public const nint m_flCurrentMusicStartTime = 0x1524;
            public const nint m_flMusicRoundStartTime = 0x1528;
            public const nint m_bDeferStartMusicOnWarmup = 0x152C;
            public const nint m_flLastSmokeOverlayAlpha = 0x1530;
            public const nint m_flLastSmokeAge = 0x1534;
            public const nint m_vLastSmokeOverlayColor = 0x1538;
            public const nint m_hOriginalController = 0x1560;
        }


        public static class C_BreakableProp {
            public const nint m_CPropDataComponent = 0x12A0;
            public const nint m_OnStartDeath = 0x12E0;
            public const nint m_OnBreak = 0x12F8;
            public const nint m_OnHealthChanged = 0x1310;
            public const nint m_OnTakeDamage = 0x1330;
            public const nint m_impactEnergyScale = 0x1348;
            public const nint m_iMinHealthDmg = 0x134C;
            public const nint m_flPressureDelay = 0x1350;
            public const nint m_flDefBurstScale = 0x1354;
            public const nint m_vDefBurstOffset = 0x1358;
            public const nint m_hBreaker = 0x1364;
            public const nint m_PerformanceMode = 0x1368;
            public const nint m_flPreventDamageBeforeTime = 0x136C;
            public const nint m_BreakableContentsType = 0x1370;
            public const nint m_strBreakableContentsPropGroupOverride = 0x1378;
            public const nint m_strBreakableContentsParticleOverride = 0x1380;
            public const nint m_bHasBreakPiecesOrCommands = 0x1388;
            public const nint m_explodeDamage = 0x138C;
            public const nint m_explodeRadius = 0x1390;
            public const nint m_sExplosionType = 0x1398;
            public const nint m_explosionDelay = 0x13A0;
            public const nint m_explosionBuildupSound = 0x13A8;
            public const nint m_explosionCustomEffect = 0x13B0;
            public const nint m_explosionCustomSound = 0x13B8;
            public const nint m_explosionModifier = 0x13C0;
            public const nint m_hPhysicsAttacker = 0x13C8;
            public const nint m_flLastPhysicsInfluenceTime = 0x13CC;
            public const nint m_flDefaultFadeScale = 0x13D0;
            public const nint m_hLastAttacker = 0x13D4;
        }


        public static class CCSGO_WingmanIntroTerroristPosition {
        }


        public static class C_RetakeGameRules {
            public const nint m_nMatchSeed = 0x138;
            public const nint m_bBlockersPresent = 0x13C;
            public const nint m_bRoundInProgress = 0x13D;
            public const nint m_iFirstSecondHalfRound = 0x140;
            public const nint m_iBombSite = 0x144;
            public const nint m_hBombPlanter = 0x148;
        }


        public static class C_SoundOpvarSetDomeEntity {
        }





        public static class CPrecipitationVData {
            public const nint m_szParticlePrecipitationEffect = 0x28;
            public const nint m_szParticlePrecipitationPuddleEffect = 0x108;
            public const nint m_szParticlePrecipitationPostEffect = 0x1E8;
            public const nint m_flInnerDistance = 0x2C8;
            public const nint m_nAttachType = 0x2CC;
            public const nint m_bBatchSameVolumeType = 0x2D0;
            public const nint m_nRTEnvCP = 0x2D4;
            public const nint m_nRTEnvCPComponent = 0x2D8;
            public const nint m_szModifier = 0x2E0;
            public const nint m_nUseSnapshotFromSurfaceGraph = 0x2E8;
            public const nint m_snapshotFilter = 0x2EC;
        }








        public static class CPulseCell_WaitForObservable {
            public const nint m_Condition = 0xD8;
            public const nint m_OnTrue = 0x168;
        }


        public static class C_SoundAreaEntitySphere {
            public const nint m_flRadius = 0x628;
        }





        public static class CPulseCell_Step_EntFire {
            public const nint m_Input = 0x48;
        }


        public static class C_WeaponAWP {
        }


        public static class C_BaseButton {
            public const nint m_glowEntity = 0x1098;
            public const nint m_usable = 0x109C;
            public const nint m_szDisplayText = 0x10A0;
        }


        public static class CCSObserver_ObserverServices {
            public const nint m_obsInterpState = 0x70;
        }





        public static class CHitboxComponent {
            public const nint m_flBoundsExpandRadius = 0x14;
        }


        public static class C_SoundEventBoxHelper {
            public const nint m_vMins = 0x600;
            public const nint m_vMaxs = 0x60C;
        }


        public static class C_SoundEventBoxEntity {
            public const nint m_vecBoxHelpersNetworked = 0x6C0;
        }


        public static class ServerAuthoritativeWeaponSlot_t {
            public const nint unClass = 0x30;
            public const nint unSlot = 0x32;
            public const nint unItemDefIdx = 0x34;
        }


        public static class C_CSMinimapBoundary {
        }





        public static class CPathQueryComponent {
        }


        public static class C_Precipitation {
            public const nint m_flDensity = 0x1180;
            public const nint m_flParticleInnerDist = 0x1190;
            public const nint m_pParticleDef = 0x1198;
            public const nint m_tParticlePrecipTraceTimer = 0x11AC;
            public const nint m_bActiveParticlePrecipEmitter = 0x11B4;
            public const nint m_bParticlePrecipInitialized = 0x11B5;
            public const nint m_bHasSimulatedSinceLastSceneObjectUpdate = 0x11B6;
            public const nint m_nAvailableSheetSequencesMaxIndex = 0x11B8;
        }


        public static class CLogicRelay {
            public const nint m_OnSpawn = 0x600;
            public const nint m_OnTrigger = 0x618;
            public const nint m_bDisabled = 0x630;
            public const nint m_bWaitForRefire = 0x631;
            public const nint m_bTriggerOnce = 0x632;
            public const nint m_bFastRetrigger = 0x633;
            public const nint m_bPassthoughCaller = 0x634;
        }


        public static class SequenceHistory_t {
            public const nint m_hSequence = 0x0;
            public const nint m_flSeqStartTime = 0x4;
            public const nint m_flSeqFixedCycle = 0x8;
            public const nint m_nSeqLoopMode = 0xC;
            public const nint m_flPlaybackRate = 0x10;
            public const nint m_flCyclesPerSecond = 0x14;
        }


        public static class CPlayer_ItemServices {
        }


        public static class CPulse_OutflowConnection {
            public const nint m_SourceOutflowName = 0x0;
            public const nint m_nDestChunk = 0x10;
            public const nint m_nInstruction = 0x14;
            public const nint m_OutflowRegisterMap = 0x18;
        }


        public static class C_WeaponUMP45 {
        }


        public static class C_WeaponG3SG1 {
        }


        public static class C_SpotlightEnd {
            public const nint m_flLightScale = 0x1098;
            public const nint m_Radius = 0x109C;
        }


        public static class C_Fish {
            public const nint m_pos = 0x1268;
            public const nint m_vel = 0x1274;
            public const nint m_angles = 0x1280;
            public const nint m_localLifeState = 0x128C;
            public const nint m_deathDepth = 0x1290;
            public const nint m_deathAngle = 0x1294;
            public const nint m_buoyancy = 0x1298;
            public const nint m_wiggleTimer = 0x12A0;
            public const nint m_wigglePhase = 0x12B8;
            public const nint m_wiggleRate = 0x12BC;
            public const nint m_actualPos = 0x12C0;
            public const nint m_actualAngles = 0x12CC;
            public const nint m_poolOrigin = 0x12D8;
            public const nint m_waterLevel = 0x12E4;
            public const nint m_gotUpdate = 0x12E8;
            public const nint m_x = 0x12EC;
            public const nint m_y = 0x12F0;
            public const nint m_z = 0x12F4;
            public const nint m_angle = 0x12F8;
            public const nint m_errorHistory = 0x12FC;
            public const nint m_errorHistoryIndex = 0x134C;
            public const nint m_errorHistoryCount = 0x1350;
            public const nint m_averageError = 0x1354;
        }


        public static class C_WeaponFamas {
        }


        public static class C_EnvVolumetricFogController {
            public const nint m_flScattering = 0x600;
            public const nint m_TintColor = 0x604;
            public const nint m_flAnisotropy = 0x608;
            public const nint m_flFadeSpeed = 0x60C;
            public const nint m_flDrawDistance = 0x610;
            public const nint m_flFadeInStart = 0x614;
            public const nint m_flFadeInEnd = 0x618;
            public const nint m_flIndirectStrength = 0x61C;
            public const nint m_nVolumeDepth = 0x620;
            public const nint m_fFirstVolumeSliceThickness = 0x624;
            public const nint m_nIndirectTextureDimX = 0x628;
            public const nint m_nIndirectTextureDimY = 0x62C;
            public const nint m_nIndirectTextureDimZ = 0x630;
            public const nint m_vBoxMins = 0x634;
            public const nint m_vBoxMaxs = 0x640;
            public const nint m_bActive = 0x64C;
            public const nint m_flStartAnisoTime = 0x650;
            public const nint m_flStartScatterTime = 0x654;
            public const nint m_flStartDrawDistanceTime = 0x658;
            public const nint m_flStartAnisotropy = 0x65C;
            public const nint m_flStartScattering = 0x660;
            public const nint m_flStartDrawDistance = 0x664;
            public const nint m_flDefaultAnisotropy = 0x668;
            public const nint m_flDefaultScattering = 0x66C;
            public const nint m_flDefaultDrawDistance = 0x670;
            public const nint m_bStartDisabled = 0x674;
            public const nint m_bEnableIndirect = 0x675;
            public const nint m_bIsMaster = 0x676;
            public const nint m_hFogIndirectTexture = 0x678;
            public const nint m_nForceRefreshCount = 0x680;
            public const nint m_fNoiseSpeed = 0x684;
            public const nint m_fNoiseStrength = 0x688;
            public const nint m_vNoiseScale = 0x68C;
            public const nint m_fWindSpeed = 0x698;
            public const nint m_vWindDirection = 0x69C;
            public const nint m_bFirstTime = 0x6A8;
        }





        public static class CPulseGraphDef {
            public const nint m_DomainIdentifier = 0x8;
            public const nint m_DomainSubType = 0x18;
            public const nint m_ParentMapName = 0x30;
            public const nint m_ParentXmlName = 0x40;
            public const nint m_Chunks = 0x50;
            public const nint m_Cells = 0x68;
            public const nint m_Vars = 0x80;
            public const nint m_TempVarBanks = 0x98;
            public const nint m_PublicOutputs = 0xB0;
            public const nint m_InvokeBindings = 0xC8;
            public const nint m_CallInfos = 0xE0;
            public const nint m_Constants = 0xF8;
            public const nint m_DomainValues = 0x110;
            public const nint m_BlackboardReferences = 0x128;
            public const nint m_OutputConnections = 0x140;
        }


        public static class C_EnvDetailController {
            public const nint m_flFadeStartDist = 0x600;
            public const nint m_flFadeEndDist = 0x604;
        }


        public static class CHostageRescueZoneShim {
        }


        public static class CEnvSoundscapeAlias_snd_soundscape {
        }


        public static class CCSPlayer_HostageServices {
            public const nint m_hCarriedHostage = 0x48;
            public const nint m_hCarriedHostageProp = 0x4C;
        }


        public static class C_GameRulesProxy {
        }





        public static class CRenderComponent {
            public const nint __m_pChainEntity = 0x10;
            public const nint m_bIsRenderingWithViewModels = 0x50;
            public const nint m_nSplitscreenFlags = 0x54;
            public const nint m_bEnableRendering = 0x58;
            public const nint m_bInterpolationReadyToDraw = 0xA8;
        }


        public static class C_Team {
            public const nint m_aPlayerControllers = 0x600;
            public const nint m_aPlayers = 0x618;
            public const nint m_iScore = 0x630;
            public const nint m_szTeamname = 0x634;
        }


        public static class C_PathParticleRopeAlias_path_particle_rope_clientside {
        }


        public static class CPointChildModifier {
            public const nint m_bOrphanInsteadOfDeletingChildrenOnRemove = 0x600;
        }


        public static class CCSPlayerLegacyJump {
            public const nint m_bOldJumpPressed = 0x10;
            public const nint m_flJumpPressedTime = 0x14;
        }


        public static class C_WeaponNOVA {
        }


        public static class C_CS2HudModelAddon {
        }


        public static class C_DEagle {
        }


        public static class C_TriggerMultiple {
        }


        public static class C_CSGO_TerroristRushIntroCamera {
        }


        public static class C_CSGO_TeamPreviewCamera {
            public const nint m_nVariant = 0x688;
        }


        public static class C_ColorCorrectionVolume {
            public const nint m_LastEnterWeight = 0x1180;
            public const nint m_LastEnterTime = 0x1184;
            public const nint m_LastExitWeight = 0x1188;
            public const nint m_LastExitTime = 0x118C;
            public const nint m_bEnabled = 0x1190;
            public const nint m_MaxWeight = 0x1194;
            public const nint m_FadeDuration = 0x1198;
            public const nint m_Weight = 0x119C;
            public const nint m_lookupFilename = 0x11A0;
        }


        public static class CPlayer_MovementServices {
            public const nint m_nImpulse = 0x48;
            public const nint m_nButtons = 0x50;
            public const nint m_nQueuedButtonDownMask = 0x70;
            public const nint m_nQueuedButtonChangeMask = 0x78;
            public const nint m_nButtonDoublePressed = 0x80;
            public const nint m_pButtonPressedCmdNumber = 0x88;
            public const nint m_nLastCommandNumberProcessed = 0x188;
            public const nint m_nToggleButtonDownMask = 0x190;
            public const nint m_flCmdForwardMove = 0x1A0;
            public const nint m_flCmdLeftMove = 0x1A4;
            public const nint m_flCmdUpMove = 0x1A8;
            public const nint m_flMaxspeed = 0x1AC;
            public const nint m_arrForceSubtickMoveWhen = 0x1B0;
            public const nint m_flForwardMove = 0x1C0;
            public const nint m_flLeftMove = 0x1C4;
            public const nint m_flUpMove = 0x1C8;
            public const nint m_vecLastMovementImpulses = 0x1CC;
            public const nint m_vecOldViewAngles = 0x240;
        }


        public static class CInfoDynamicShadowHintBox {
            public const nint m_vBoxMins = 0x618;
            public const nint m_vBoxMaxs = 0x624;
        }





        public static class CBaseAnimGraphController {
            public const nint m_nAnimationAlgorithm = 0x18;
            public const nint m_nNextExternalGraphHandle = 0x1C;
            public const nint m_vecSecondarySkeletonSlotIDs = 0x20;
            public const nint m_vecSecondarySkeletons = 0x38;
            public const nint m_nSecondarySkeletonMasterCount = 0x50;
            public const nint m_flSoundSyncTime = 0x58;
            public const nint m_nActiveIKChainMask = 0x5C;
            public const nint m_hSequence = 0xB0;
            public const nint m_flSeqStartTime = 0xB4;
            public const nint m_flSeqFixedCycle = 0xB8;
            public const nint m_nAnimLoopMode = 0xBC;
            public const nint m_flPlaybackRate = 0xC0;
            public const nint m_nNotifyState = 0xCC;
            public const nint m_bNetworkedAnimationInputsChanged = 0xCD;
            public const nint m_bNetworkedSequenceChanged = 0xCE;
            public const nint m_bLastUpdateSkipped = 0xCF;
            public const nint m_bSequenceFinished = 0xD0;
            public const nint m_nPrevAnimUpdateTick = 0xD4;
            public const nint m_hGraphDefinitionAG2 = 0x370;
            public const nint m_SerializePoseRecipeAG2Slots = 0x378;
            public const nint m_SerializePoseRecipeAG2Dynamic = 0x3E0;
            public const nint m_nSerializePoseRecipeAG2ActiveSlot = 0x3F8;
            public const nint m_nSerializePoseRecipeVersionAG2 = 0x3FC;
            public const nint m_nServerGraphInstanceIteration = 0x400;
            public const nint m_nServerSerializationContextIteration = 0x404;
            public const nint m_primaryGraphId = 0x408;
            public const nint m_vecExternalGraphIds = 0x410;
            public const nint m_vecExternalClipIds = 0x428;
            public const nint m_sAnimGraph2Identifier = 0x440;
            public const nint m_pGraphInstanceAG2 = 0x448;
            public const nint m_vecExternalGraphs = 0x668;
            public const nint m_nPrevAnimationAlgorithm = 0x699;
        }


        public static class C_ColorCorrection {
            public const nint m_vecOrigin = 0x600;
            public const nint m_MinFalloff = 0x60C;
            public const nint m_MaxFalloff = 0x610;
            public const nint m_flFadeInDuration = 0x614;
            public const nint m_flFadeOutDuration = 0x618;
            public const nint m_flMaxWeight = 0x61C;
            public const nint m_flCurWeight = 0x620;
            public const nint m_netlookupFilename = 0x624;
            public const nint m_bEnabled = 0x824;
            public const nint m_bMaster = 0x825;
            public const nint m_bClientSide = 0x826;
            public const nint m_bExclusive = 0x827;
            public const nint m_bEnabledOnClient = 0x828;
            public const nint m_flCurWeightOnClient = 0x82C;
            public const nint m_bFadingIn = 0x830;
            public const nint m_flFadeStartWeight = 0x834;
            public const nint m_flFadeStartTime = 0x838;
            public const nint m_flFadeDuration = 0x83C;
        }


        public static class AnimGraph2SerializedPoseRecipeSlot_t {
            public const nint m_topology = 0x30;
        }





        public static class CBuoyancyHelper {
            public const nint m_pController = 0x8;
            public const nint m_nFluidType = 0x18;
            public const nint m_flFluidDensity = 0x1C;
            public const nint m_flNeutrallyBuoyantGravity = 0x20;
            public const nint m_flNeutrallyBuoyantLinearDamping = 0x24;
            public const nint m_flNeutrallyBuoyantAngularDamping = 0x28;
            public const nint m_bNeutrallyBuoyant = 0x2C;
            public const nint m_vecFractionOfWheelSubmergedForWheelFriction = 0x30;
            public const nint m_vecWheelFrictionScales = 0x48;
            public const nint m_vecFractionOfWheelSubmergedForWheelDrag = 0x60;
            public const nint m_vecWheelDrag = 0x78;
        }


        public static class C_PhysBox {
        }


        public static class CCSPlayer_CameraServices {
            public const nint m_flDeathCamTilt = 0x2B0;
            public const nint m_hDeathCamBounds = 0x2B4;
            public const nint m_bDeathCamBoundsSearched = 0x2B8;
            public const nint m_vClientScopeInaccuracy = 0x2C0;
        }


        public static class CFilterMultiple {
            public const nint m_nFilterType = 0x638;
            public const nint m_iFilterName = 0x640;
            public const nint m_hFilter = 0x690;
        }





        public static class CPulseCell_FireCursors {
            public const nint m_Outflows = 0xD8;
            public const nint m_bWaitForChildOutflows = 0xF0;
            public const nint m_OnFinished = 0xF8;
        }


        public static class CEnvSoundscape {
            public const nint m_OnPlay = 0x600;
            public const nint m_flRadius = 0x618;
            public const nint m_soundEventName = 0x620;
            public const nint m_bOverrideWithEvent = 0x628;
            public const nint m_soundscapeIndex = 0x62C;
            public const nint m_soundscapeEntityListId = 0x630;
            public const nint m_positionNames = 0x638;
            public const nint m_hProxySoundscape = 0x678;
            public const nint m_bDisabled = 0x67C;
            public const nint m_soundscapeName = 0x680;
            public const nint m_soundEventHash = 0x688;
        }


        public static class C_SoundEventEntityAlias_snd_event_point {
        }


        public static class C_FogController {
            public const nint m_fog = 0x600;
            public const nint m_bUseAngles = 0x668;
            public const nint m_iChangedVariables = 0x66C;
        }


        public static class C_SoundOpvarSetOBBWindEntity {
        }


        public static class C_MolotovGrenade {
        }


        public static class C_NetTestBaseCombatCharacter {
        }





        public static class CBodyComponentPoint {
            public const nint m_sceneNode = 0x80;
        }


        public static class C_WeaponM4A1Silencer {
        }


        public static class C_SkyCameraVolume {
            public const nint m_vBoxMins = 0x618;
            public const nint m_vBoxMaxs = 0x624;
            public const nint m_hTarget = 0x630;
            public const nint m_nPriority = 0x634;
            public const nint m_bIsEnabled = 0x638;
            public const nint m_bSkyboxBlurEffect = 0x639;
            public const nint m_vBlurOrigin = 0x63C;
            public const nint m_bSkyboxReceivesWorldCsm = 0x648;
            public const nint m_bWorldReceivesSkyboxCsm = 0x649;
            public const nint m_bStartDisabled = 0x64A;
            public const nint m_iszTargetName = 0x650;
        }


        public static class C_EconItemView {
            public const nint m_bInventoryImageRgbaRequested = 0x60;
            public const nint m_bInventoryImageTriedCache = 0x61;
            public const nint m_nInventoryImageRgbaWidth = 0x80;
            public const nint m_nInventoryImageRgbaHeight = 0x84;
            public const nint m_szCurrentLoadCachedFileName = 0x88;
            public const nint m_bRestoreCustomMaterialAfterPrecache = 0x1B8;
            public const nint m_iItemDefinitionIndex = 0x1BA;
            public const nint m_iEntityQuality = 0x1BC;
            public const nint m_iEntityLevel = 0x1C0;
            public const nint m_iItemID = 0x1C8;
            public const nint m_iItemIDHigh = 0x1D0;
            public const nint m_iItemIDLow = 0x1D4;
            public const nint m_iAccountID = 0x1D8;
            public const nint m_iInventoryPosition = 0x1DC;
            public const nint m_bInitialized = 0x1E8;
            public const nint m_bDisallowSOC = 0x1E9;
            public const nint m_bIsStoreItem = 0x1EA;
            public const nint m_bIsTradeItem = 0x1EB;
            public const nint m_iEntityQuantity = 0x1EC;
            public const nint m_iRarityOverride = 0x1F0;
            public const nint m_iQualityOverride = 0x1F4;
            public const nint m_iOriginOverride = 0x1F8;
            public const nint m_ubStyleOverride = 0x1FC;
            public const nint m_unClientFlags = 0x1FD;
            public const nint m_AttributeList = 0x208;
            public const nint m_NetworkedDynamicAttributes = 0x280;
            public const nint m_szCustomName = 0x2F8;
            public const nint m_szCustomNameOverride = 0x399;
            public const nint m_szCustomNameOverride2 = 0x43A;
            public const nint m_szCustomNameOverride3 = 0x4DB;
            public const nint m_bInitializedTags = 0x5A8;
        }





        public static class CPulseCell_Timeline__TimelineEvent_t {
            public const nint m_flTimeFromPrevious = 0x0;
            public const nint m_EventOutflow = 0x8;
        }





        public static class CPulseCell_IntervalTimer__CursorState_t {
            public const nint m_StartTime = 0x0;
            public const nint m_EndTime = 0x4;
            public const nint m_flWaitInterval = 0x8;
            public const nint m_flWaitIntervalHigh = 0xC;
            public const nint m_bCompleteOnNextWake = 0x10;
        }





        public static class CPulseCell_BaseRequirement {
        }






        public static class CPulseCell_BaseState {
        }





        public static class OutflowWithRequirements_t {
            public const nint m_Connection = 0x0;
            public const nint m_DestinationFlowNodeID = 0x48;
            public const nint m_RequirementNodeIDs = 0x50;
            public const nint m_nCursorStateBlockIndex = 0x68;
        }





        public static class CPulseCell_IsRequirementValid {
        }


        public static class C_SoundEventPathCornerEntity {
            public const nint m_vecCornerPairsNetworked = 0x6C0;
        }


        public static class C_InfoVisibilityBox {
            public const nint m_nMode = 0x604;
            public const nint m_vBoxSize = 0x608;
            public const nint m_bEnabled = 0x614;
        }


        public static class CCSPlayer_ItemServices {
            public const nint m_bHasDefuser = 0x48;
            public const nint m_bHasHelmet = 0x49;
        }






        public static class CPulseCell_Value_Gradient {
            public const nint m_Gradient = 0x48;
        }





        public static class IntervalTimer {
            public const nint m_timestamp = 0x8;
            public const nint m_nWorldGroupId = 0xC;
        }





        public static class audioparams_t {
            public const nint localSound = 0x8;
            public const nint soundscapeIndex = 0x68;
            public const nint localBits = 0x6C;
            public const nint soundscapeEntityListIndex = 0x70;
            public const nint soundEventHash = 0x74;
        }


        public static class C_PathParticleRope {
            public const nint m_bStartActive = 0x608;
            public const nint m_flMaxSimulationTime = 0x60C;
            public const nint m_iszEffectName = 0x610;
            public const nint m_PathNodes_Name = 0x618;
            public const nint m_flParticleSpacing = 0x630;
            public const nint m_flSlack = 0x634;
            public const nint m_flRadius = 0x638;
            public const nint m_ColorTint = 0x63C;
            public const nint m_nEffectState = 0x640;
            public const nint m_iEffectIndex = 0x648;
            public const nint m_PathNodes_Position = 0x650;
            public const nint m_PathNodes_TangentIn = 0x668;
            public const nint m_PathNodes_TangentOut = 0x680;
            public const nint m_PathNodes_Color = 0x698;
            public const nint m_PathNodes_PinEnabled = 0x6B0;
            public const nint m_PathNodes_RadiusScale = 0x6C8;
        }


        public static class C_DecoyProjectile {
            public const nint m_nDecoyShotTick = 0x1348;
            public const nint m_nClientLastKnownDecoyShotTick = 0x134C;
            public const nint m_flTimeParticleEffectSpawn = 0x1370;
        }


        public static class C_AttributeContainer {
            public const nint m_Item = 0x50;
            public const nint m_iExternalItemProviderRegisteredToken = 0x600;
            public const nint m_ullRegisteredAsItemID = 0x608;
        }


        public static class C_CSWeaponBase {
            public const nint m_iWeaponGameplayAnimState = 0x19E8;
            public const nint m_flWeaponGameplayAnimStateTimestamp = 0x19EC;
            public const nint m_flInspectCancelCompleteTime = 0x19F0;
            public const nint m_bInspectPending = 0x19F4;
            public const nint m_bInspectShouldLoop = 0x19F5;
            public const nint m_nLastEmptySoundCmdNum = 0x1A20;
            public const nint m_bFireOnEmpty = 0x1A24;
            public const nint m_OnPlayerPickup = 0x1A28;
            public const nint m_weaponMode = 0x1A40;
            public const nint m_flTurningInaccuracyDelta = 0x1A44;
            public const nint m_vecTurningInaccuracyEyeDirLast = 0x1A48;
            public const nint m_flTurningInaccuracy = 0x1A54;
            public const nint m_fAccuracyPenalty = 0x1A58;
            public const nint m_flLastAccuracyUpdateTime = 0x1A5C;
            public const nint m_fAccuracySmoothedForZoom = 0x1A60;
            public const nint m_iRecoilIndex = 0x1A64;
            public const nint m_flRecoilIndex = 0x1A68;
            public const nint m_bBurstMode = 0x1A6C;
            public const nint m_flLastBurstModeChangeTime = 0x1A70;
            public const nint m_nPostponeFireReadyTicks = 0x1A74;
            public const nint m_flPostponeFireReadyFrac = 0x1A78;
            public const nint m_bInReload = 0x1A7C;
            public const nint m_nDeployTick = 0x1A80;
            public const nint m_flAttackHoldStartTime = 0x1A84;
            public const nint m_flDroppedAtTime = 0x1A88;
            public const nint m_bIsHauledBack = 0x1A90;
            public const nint m_bSilencerOn = 0x1A91;
            public const nint m_flTimeSilencerSwitchComplete = 0x1A94;
            public const nint m_bIsInStealthReload = 0x1A98;
            public const nint m_bInSilentReloadSection = 0x1A99;
            public const nint m_flStealthReloadHoldStartTime = 0x1A9C;
            public const nint m_bReloadHeldSinceStart = 0x1AA0;
            public const nint m_flWeaponActionPlaybackRate = 0x1AA4;
            public const nint m_iOriginalTeamNumber = 0x1AA8;
            public const nint m_iMostRecentTeamNumber = 0x1AAC;
            public const nint m_bDroppedNearBuyZone = 0x1AB0;
            public const nint m_flNextAttackRenderTimeOffset = 0x1AB4;
            public const nint m_bClearWeaponIdentifyingUGC = 0x1B60;
            public const nint m_bVisualsDataSet = 0x1B61;
            public const nint m_bUIWeapon = 0x1B62;
            public const nint m_nCustomEconReloadEventId = 0x1B64;
            public const nint m_bCanBePickedUp = 0x1B70;
            public const nint m_nextPrevOwnerUseTime = 0x1B74;
            public const nint m_hPrevOwner = 0x1B78;
            public const nint m_nDropTick = 0x1B7C;
            public const nint m_bWasActiveWeaponWhenDropped = 0x1B80;
            public const nint m_donated = 0x1BA4;
            public const nint m_fLastShotTime = 0x1BA8;
            public const nint m_bWasOwnedByCT = 0x1BAC;
            public const nint m_bWasOwnedByTerrorist = 0x1BAD;
            public const nint m_flNextClientFireBulletTime = 0x1BB0;
            public const nint m_flNextClientFireBulletTime_Repredict = 0x1BB4;
            public const nint m_IronSightController = 0x1C10;
            public const nint m_iIronSightMode = 0x1CC0;
            public const nint m_flLastLOSTraceFailureTime = 0x1D38;
            public const nint m_flWatTickOffset = 0x1D98;
            public const nint m_flLastShakeTime = 0x1DAC;
        }





        public static class CTimeline {
            public const nint m_flValues = 0x10;
            public const nint m_nValueCounts = 0x110;
            public const nint m_nBucketCount = 0x210;
            public const nint m_flInterval = 0x214;
            public const nint m_flFinalValue = 0x218;
            public const nint m_nCompressionType = 0x21C;
            public const nint m_bStopped = 0x220;
        }


        public static class C_TonemapController2 {
            public const nint m_flAutoExposureMin = 0x600;
            public const nint m_flAutoExposureMax = 0x604;
            public const nint m_flExposureAdaptationSpeedUp = 0x608;
            public const nint m_flExposureAdaptationSpeedDown = 0x60C;
            public const nint m_flTonemapEVSmoothingRange = 0x610;
        }





        public static class CountdownTimer {
            public const nint m_duration = 0x8;
            public const nint m_timestamp = 0xC;
            public const nint m_timescale = 0x10;
            public const nint m_nWorldGroupId = 0x14;
        }








        public static class CNoiseStreamData {
            public const nint m_Stream = 0x0;
        }





        public static class PulseNodeDynamicOutflows_t__DynamicOutflow_t {
            public const nint m_OutflowID = 0x0;
            public const nint m_Connection = 0x8;
        }


        public static class C_WeaponMag7 {
        }


        public static class WeaponPurchaseCount_t {
            public const nint m_nItemDefIndex = 0x30;
            public const nint m_nCount = 0x32;
        }


        public static class CBasePulseGraphInstance {
        }


        public static class FilterHealth {
            public const nint m_bAdrenalineActive = 0x638;
            public const nint m_iHealthMin = 0x63C;
            public const nint m_iHealthMax = 0x640;
        }


        public static class C_PointClientUIHUD {
            public const nint m_bCheckCSSClasses = 0x10D0;
            public const nint m_bIgnoreInput = 0x1248;
            public const nint m_flWidth = 0x124C;
            public const nint m_flHeight = 0x1250;
            public const nint m_flDPI = 0x1254;
            public const nint m_flInteractDistance = 0x1258;
            public const nint m_flDepthOffset = 0x125C;
            public const nint m_unOwnerContext = 0x1260;
            public const nint m_unHorizontalAlign = 0x1264;
            public const nint m_unVerticalAlign = 0x1268;
            public const nint m_unOrientation = 0x126C;
            public const nint m_bAllowInteractionFromAllSceneWorlds = 0x1270;
            public const nint m_vecCSSClasses = 0x1278;
        }





        public static class CPulseCell_Inflow_GraphHook {
            public const nint m_HookName = 0x80;
        }


        public static class SignatureOutflow_Resume {
        }


        public static class C_InfoLadderDismount {
        }


        public static class C_PointCommentaryNode {
            public const nint m_bActive = 0x1280;
            public const nint m_bWasActive = 0x1281;
            public const nint m_flEndTime = 0x1284;
            public const nint m_flStartTime = 0x1288;
            public const nint m_flStartTimeInCommentary = 0x128C;
            public const nint m_iszCommentaryFile = 0x1290;
            public const nint m_iszTitle = 0x1298;
            public const nint m_iszSpeakers = 0x12A0;
            public const nint m_iNodeNumber = 0x12A8;
            public const nint m_iNodeNumberMax = 0x12AC;
            public const nint m_bListenedTo = 0x12B0;
            public const nint m_sndCommentary = 0x12B8;
            public const nint m_hViewPosition = 0x12C0;
            public const nint m_bRestartAfterRestore = 0x12C4;
        }


        public static class CSpriteOriented {
        }


        public static class shard_model_desc_t {
            public const nint m_nModelID = 0x8;
            public const nint m_hMaterialBase = 0x10;
            public const nint m_hMaterialDamageOverlay = 0x18;
            public const nint m_solid = 0x20;
            public const nint m_vecPanelSize = 0x24;
            public const nint m_vecStressPositionA = 0x2C;
            public const nint m_vecStressPositionB = 0x34;
            public const nint m_vecPanelVertices = 0x40;
            public const nint m_vInitialPanelVertices = 0x58;
            public const nint m_flGlassHalfThickness = 0x70;
            public const nint m_bHasParent = 0x74;
            public const nint m_bParentFrozen = 0x75;
            public const nint m_SurfacePropStringToken = 0x78;
        }


        public static class C_KeychainModule {
            public const nint m_nKeychainDefID = 0x1270;
            public const nint m_nKeychainSeed = 0x1274;
        }


        public static class CFuncWater {
            public const nint m_BuoyancyHelper = 0x1098;
        }


        public static class CCSPlayer_GlowServices {
        }


        public static class CCSGameModeRules {
            public const nint __m_pChainEntity = 0x8;
        }


        public static class C_Flashbang {
        }


        public static class C_PointClientUIWorldTextPanel {
            public const nint m_messageText = 0x1300;
        }


        public static class CCSPlayer_WaterServices {
            public const nint m_flWaterJumpTime = 0x48;
            public const nint m_vecWaterJumpVel = 0x4C;
            public const nint m_flSwimSoundTime = 0x58;
        }


        public static class C_CSObserverPawn {
            public const nint m_hDetectParentChange = 0x1568;
        }


        public static class ViewAngleServerChange_t {
            public const nint nType = 0x30;
            public const nint qAngle = 0x34;
            public const nint nIndex = 0x40;
        }


        public static class C_FuncLadder {
            public const nint m_vecLadderDir = 0x1098;
            public const nint m_Dismounts = 0x10A8;
            public const nint m_vecLocalTop = 0x10C0;
            public const nint m_vecPlayerMountPositionTop = 0x10CC;
            public const nint m_vecPlayerMountPositionBottom = 0x10D8;
            public const nint m_flAutoRideSpeed = 0x10E4;
            public const nint m_bDisabled = 0x10E8;
            public const nint m_bFakeLadder = 0x10E9;
            public const nint m_bHasSlack = 0x10EA;
        }


        public static class C_WeaponMP5SD {
        }


        public static class C_World {
        }


        public static class C_CSGO_TeamSelectCounterTerroristPosition {
        }


        public static class C_WeaponGalilAR {
        }


        public static class CCSPlayerBase_CameraServices {
            public const nint m_iFOV = 0x298;
            public const nint m_iFOVStart = 0x29C;
            public const nint m_flFOVTime = 0x2A0;
            public const nint m_flFOVRate = 0x2A4;
            public const nint m_hZoomOwner = 0x2A8;
            public const nint m_flLastShotFOV = 0x2AC;
        }


        public static class C_TeamplayRules {
        }





        public static class CPulseCell_Inflow_BaseEntrypoint {
            public const nint m_EntryChunk = 0x48;
            public const nint m_RegisterMap = 0x50;
        }


        public static class C_WeaponSG556 {
        }


        public static class C_CSPlayerPawn {
            public const nint m_pBulletServices = 0x1570;
            public const nint m_pHostageServices = 0x1578;
            public const nint m_pBuyServices = 0x1580;
            public const nint m_pGlowServices = 0x1588;
            public const nint m_pActionTrackingServices = 0x1590;
            public const nint m_pAimPunchServices = 0x1598;
            public const nint m_pDamageReactServices = 0x15A0;
            public const nint m_flHealthShotBoostExpirationTime = 0x15A8;
            public const nint m_flLastFiredWeaponTime = 0x15AC;
            public const nint m_bHasFemaleVoice = 0x15B0;
            public const nint m_flLandingTimeSeconds = 0x15B4;
            public const nint m_flOldFallVelocity = 0x15B8;
            public const nint m_szLastPlaceName = 0x15BC;
            public const nint m_bPrevDefuser = 0x15CE;
            public const nint m_bPrevHelmet = 0x15CF;
            public const nint m_nPrevArmorVal = 0x15D0;
            public const nint m_nPrevGrenadeAmmoCount = 0x15D4;
            public const nint m_unPreviousWeaponHash = 0x15D8;
            public const nint m_unWeaponHash = 0x15DC;
            public const nint m_bInBuyZone = 0x15E0;
            public const nint m_bPreviouslyInBuyZone = 0x15E1;
            public const nint m_bInLanding = 0x15E2;
            public const nint m_flLandingStartTime = 0x15E4;
            public const nint m_bInHostageRescueZone = 0x15E8;
            public const nint m_bInBombZone = 0x15E9;
            public const nint m_bIsBuyMenuOpen = 0x15EA;
            public const nint m_flTimeOfLastInjury = 0x15EC;
            public const nint m_flNextSprayDecalTime = 0x15F0;
            public const nint m_iRetakesOffering = 0x1788;
            public const nint m_iRetakesOfferingCard = 0x178C;
            public const nint m_bRetakesHasDefuseKit = 0x1790;
            public const nint m_bRetakesMVPLastRound = 0x1791;
            public const nint m_iRetakesMVPBoostItem = 0x1794;
            public const nint m_RetakesMVPBoostExtraUtility = 0x1798;
            public const nint m_bNeedToReApplyGloves = 0x179D;
            public const nint m_EconGloves = 0x17A0;
            public const nint m_nEconGlovesChanged = 0x1D50;
            public const nint m_bMustSyncRagdollState = 0x1D51;
            public const nint m_nRagdollDamageBone = 0x1D54;
            public const nint m_vRagdollDamageForce = 0x1D58;
            public const nint m_szRagdollDamageWeaponName = 0x1D64;
            public const nint m_bRagdollDamageHeadshot = 0x1DA4;
            public const nint m_vRagdollServerOrigin = 0x1DA8;
            public const nint m_lastLandTime = 0x1DB4;
            public const nint m_bOnGroundLastTick = 0x1DB8;
            public const nint m_hHudModelArms = 0x1DD8;
            public const nint m_qDeathEyeAngles = 0x1DDC;
            public const nint m_bLeftHanded = 0x1DE8;
            public const nint m_fSwitchedHandednessTime = 0x1DEC;
            public const nint m_flViewmodelOffsetX = 0x1DF0;
            public const nint m_flViewmodelOffsetY = 0x1DF4;
            public const nint m_flViewmodelOffsetZ = 0x1DF8;
            public const nint m_flViewmodelFOV = 0x1DFC;
            public const nint m_vecPlayerPatchEconIndices = 0x1E00;
            public const nint m_GunGameImmunityColor = 0x1E48;
            public const nint m_vecBulletHitModels = 0x1E98;
            public const nint m_bIsWalking = 0x1EB0;
            public const nint m_entitySpottedState = 0x1EB8;
            public const nint m_bIsScoped = 0x1ED0;
            public const nint m_bResumeZoom = 0x1ED1;
            public const nint m_bIsDefusing = 0x1ED2;
            public const nint m_bIsGrabbingHostage = 0x1ED3;
            public const nint m_iBlockingUseActionInProgress = 0x1ED4;
            public const nint m_flEmitSoundTime = 0x1ED8;
            public const nint m_flEmitSoundTime_Client = 0x1EDC;
            public const nint m_bInNoDefuseArea = 0x1EE0;
            public const nint m_nWhichBombZone = 0x1EE4;
            public const nint m_iShotsFired = 0x1EE8;
            public const nint m_flFlinchStack = 0x1EEC;
            public const nint m_flVelocityModifier = 0x1EF0;
            public const nint m_bWaitForNoAttack = 0x1EF4;
            public const nint m_ignoreLadderJumpTime = 0x1EF8;
            public const nint m_bKilledByHeadshot = 0x1EFD;
            public const nint m_ArmorValue = 0x1F00;
            public const nint m_unCurrentEquipmentValue = 0x1F04;
            public const nint m_unRoundStartEquipmentValue = 0x1F06;
            public const nint m_unFreezetimeEndEquipmentValue = 0x1F08;
            public const nint m_nLastKillerIndex = 0x1F0C;
            public const nint m_bOldIsScoped = 0x1F10;
            public const nint m_bHasDeathInfo = 0x1F11;
            public const nint m_flDeathInfoTime = 0x1F14;
            public const nint m_vecDeathInfoOrigin = 0x1F18;
            public const nint m_grenadeParameterStashTime = 0x1F50;
            public const nint m_bGrenadeParametersStashed = 0x1F54;
            public const nint m_angStashedShootAngles = 0x1F58;
            public const nint m_vecStashedGrenadeThrowPosition = 0x1F64;
            public const nint m_vecStashedGrenadeThrowPawnCenter = 0x1F70;
            public const nint m_vecStashedVelocity = 0x1F7C;
            public const nint m_flInterpolatedInaccuracy = 0x1F88;
            public const nint m_bShouldAutobuyDMWeapons = 0x3530;
            public const nint m_fImmuneToGunGameDamageTime = 0x3534;
            public const nint m_bGunGameImmunity = 0x3538;
            public const nint m_fImmuneToGunGameDamageTimeLast = 0x353C;
            public const nint m_flBigHeadScale = 0x3540;
            public const nint m_fMolotovDamageTime = 0x3544;
            public const nint m_nPlayerInfernoBodyFx = 0x35B8;
            public const nint m_angEyeAngles = 0x3630;
            public const nint m_arrOldEyeAnglesTimes = 0x36C0;
            public const nint m_arrOldEyeAngles = 0x36D0;
            public const nint m_angEyeAnglesVelocity = 0x3700;
            public const nint m_iIDEntIndex = 0x370C;
            public const nint m_delayTargetIDTimer = 0x3710;
            public const nint m_iTargetItemEntIdx = 0x3728;
            public const nint m_iOldIDEntIndex = 0x372C;
            public const nint m_holdTargetIDTimer = 0x3730;
        }


        public static class C_CSGO_TeamIntroTerroristPosition {
        }






        public static class CPulseCell_WaitForCursorsWithTagBase {
            public const nint m_nCursorsAllowedToWait = 0xD8;
            public const nint m_WaitComplete = 0xE0;
        }


        public static class C_Hostage {
            public const nint m_entitySpottedState = 0x12F0;
            public const nint m_leader = 0x1308;
            public const nint m_reuseTimer = 0x1310;
            public const nint m_vel = 0x1328;
            public const nint m_isRescued = 0x1334;
            public const nint m_jumpedThisFrame = 0x1335;
            public const nint m_nHostageState = 0x1338;
            public const nint m_bHandsHaveBeenCut = 0x133C;
            public const nint m_hHostageGrabber = 0x1340;
            public const nint m_fLastGrabTime = 0x1344;
            public const nint m_vecGrabbedPos = 0x1348;
            public const nint m_flRescueStartTime = 0x1354;
            public const nint m_flGrabSuccessTime = 0x1358;
            public const nint m_flDropStartTime = 0x135C;
            public const nint m_blinkTimer = 0x1360;
            public const nint m_lookAt = 0x1378;
            public const nint m_lookAroundTimer = 0x1388;
            public const nint m_isInit = 0x13A0;
            public const nint m_eyeAttachment = 0x13A1;
            public const nint m_chestAttachment = 0x13A2;
            public const nint m_pPredictionOwner = 0x13A8;
            public const nint m_fNewestAlphaThinkTime = 0x13B0;
        }





        public static class C_fogplayerparams_t {
            public const nint m_hCtrl = 0x8;
            public const nint m_flTransitionTime = 0xC;
            public const nint m_OldColor = 0x10;
            public const nint m_flOldStart = 0x14;
            public const nint m_flOldEnd = 0x18;
            public const nint m_flOldMaxDensity = 0x1C;
            public const nint m_flOldHDRColorScale = 0x20;
            public const nint m_flOldFarZ = 0x24;
            public const nint m_NewColor = 0x28;
            public const nint m_flNewStart = 0x2C;
            public const nint m_flNewEnd = 0x30;
            public const nint m_flNewMaxDensity = 0x34;
            public const nint m_flNewHDRColorScale = 0x38;
            public const nint m_flNewFarZ = 0x3C;
        }





        public static class CGameSceneNode {
            public const nint m_nodeToWorld = 0x10;
            public const nint m_pOwner = 0x30;
            public const nint m_pParent = 0x38;
            public const nint m_pChild = 0x40;
            public const nint m_pNextSibling = 0x48;
            public const nint m_hParent = 0x70;
            public const nint m_vecOrigin = 0x80;
            public const nint m_angRotation = 0xB8;
            public const nint m_flScale = 0xC4;
            public const nint m_vecAbsOrigin = 0xC8;
            public const nint m_angAbsRotation = 0xD4;
            public const nint m_flAbsScale = 0xE0;
            public const nint m_vecWrappedLocalOrigin = 0xE4;
            public const nint m_angWrappedLocalRotation = 0xF0;
            public const nint m_flWrappedScale = 0xFC;
            public const nint m_nParentAttachmentOrBone = 0x100;
            public const nint m_bDebugAbsOriginChanges = 0x102;
            public const nint m_bDormant = 0x103;
            public const nint m_bForceParentToBeNetworked = 0x104;
            public const nint m_bDirtyHierarchy = 0x0;
            public const nint m_bDirtyBoneMergeInfo = 0x0;
            public const nint m_bNetworkedPositionChanged = 0x0;
            public const nint m_bNetworkedAnglesChanged = 0x0;
            public const nint m_bNetworkedScaleChanged = 0x0;
            public const nint m_bWillBeCallingPostDataUpdate = 0x0;
            public const nint m_bBoneMergeFlex = 0x0;
            public const nint m_nLatchAbsOrigin = 0x0;
            public const nint m_bDirtyBoneMergeBoneToRoot = 0x0;
            public const nint m_nHierarchicalDepth = 0x107;
            public const nint m_nHierarchyType = 0x108;
            public const nint m_nDoNotSetAnimTimeInInvalidatePhysicsCount = 0x109;
            public const nint m_name = 0x10C;
            public const nint m_hierarchyAttachName = 0x120;
            public const nint m_flClientLocalScale = 0x124;
        }


        public static class CPlayer_ObserverServices {
            public const nint m_iObserverMode = 0x48;
            public const nint m_hObserverTarget = 0x4C;
            public const nint m_iObserverLastMode = 0x50;
            public const nint m_bForcedObserverMode = 0x54;
            public const nint m_flObserverChaseDistance = 0x58;
            public const nint m_flObserverChaseDistanceCalcTime = 0x5C;
        }


        public static class CCashStack {
            public const nint m_nCashStackValue = 0x1098;
        }


        public static class C_SoundAreaEntityBase {
            public const nint m_bDisabled = 0x600;
            public const nint m_bWasEnabled = 0x608;
            public const nint m_iszSoundAreaType = 0x610;
            public const nint m_vPos = 0x618;
        }


        public static class C_PlayerVisibility {
            public const nint m_flVisibilityStrength = 0x600;
            public const nint m_flFogDistanceMultiplier = 0x604;
            public const nint m_flFogMaxDensityMultiplier = 0x608;
            public const nint m_flFadeTime = 0x60C;
            public const nint m_bStartDisabled = 0x610;
            public const nint m_bIsEnabled = 0x611;
        }


        public static class CAttributeManager__cached_attribute_float_t {
            public const nint flIn = 0x0;
            public const nint iAttribHook = 0x8;
            public const nint flOut = 0x10;
        }


        public static class C_BasePlayerWeapon {
            public const nint m_nNextPrimaryAttackTick = 0x1918;
            public const nint m_flNextPrimaryAttackTickRatio = 0x191C;
            public const nint m_nNextSecondaryAttackTick = 0x1920;
            public const nint m_flNextSecondaryAttackTickRatio = 0x1924;
            public const nint m_iClip1 = 0x1928;
            public const nint m_iClip2 = 0x192C;
            public const nint m_pReserveAmmo = 0x1930;
        }


        public static class CRagdollManager {
            public const nint m_iCurrentMaxRagdollCount = 0x600;
        }


        public static class CSoundOpvarSetBoxEntity {
        }


        public static class C_HEGrenade {
        }


        public static class C_EnvSky {
            public const nint m_hSkyMaterial = 0x1098;
            public const nint m_hSkyMaterialLightingOnly = 0x10A0;
            public const nint m_bStartDisabled = 0x10A8;
            public const nint m_vTintColor = 0x10AC;
            public const nint m_vTintColorLightingOnly = 0x10B0;
            public const nint m_flBrightnessScale = 0x10B4;
            public const nint m_nFogType = 0x10B8;
            public const nint m_flFogMinStart = 0x10BC;
            public const nint m_flFogMinEnd = 0x10C0;
            public const nint m_flFogMaxStart = 0x10C4;
            public const nint m_flFogMaxEnd = 0x10C8;
            public const nint m_bEnabled = 0x10CC;
        }





        public static class CPulse_InvokeBinding {
            public const nint m_RegisterMap = 0x0;
            public const nint m_FuncName = 0x30;
            public const nint m_nCellIndex = 0x40;
            public const nint m_nSrcChunk = 0x44;
            public const nint m_nSrcInstruction = 0x48;
        }


        public static class C_GameRules {
            public const nint __m_pChainEntity = 0x8;
            public const nint m_nTotalPausedTicks = 0x30;
            public const nint m_nPauseStartTick = 0x34;
            public const nint m_bGamePaused = 0x38;
        }


        public static class C_WeaponMAC10 {
        }


        public static class C_CSGO_MapPreviewCameraPath {
            public const nint m_flZFar = 0x600;
            public const nint m_flZNear = 0x604;
            public const nint m_bLoop = 0x608;
            public const nint m_bVerticalFOV = 0x609;
            public const nint m_bConstantSpeed = 0x60A;
            public const nint m_flDuration = 0x60C;
            public const nint m_flPathLength = 0x650;
            public const nint m_flPathDuration = 0x654;
            public const nint m_bDofEnabled = 0x66C;
            public const nint m_flDofNearBlurry = 0x670;
            public const nint m_flDofNearCrisp = 0x674;
            public const nint m_flDofFarCrisp = 0x678;
            public const nint m_flDofFarBlurry = 0x67C;
            public const nint m_flDofTiltToGround = 0x680;
        }


        public static class C_PointWorldText {
            public const nint m_bForceRecreateNextUpdate = 0x10A0;
            public const nint m_nTextWidthPx = 0x10B8;
            public const nint m_nTextHeightPx = 0x10BC;
            public const nint m_messageText = 0x10C0;
            public const nint m_FontName = 0x12C0;
            public const nint m_BackgroundMaterialName = 0x1300;
            public const nint m_bEnabled = 0x1340;
            public const nint m_bFullbright = 0x1341;
            public const nint m_flWorldUnitsPerPx = 0x1344;
            public const nint m_flFontSize = 0x1348;
            public const nint m_flDepthOffset = 0x134C;
            public const nint m_bDrawBackground = 0x1350;
            public const nint m_flBackgroundBorderWidth = 0x1354;
            public const nint m_flBackgroundBorderHeight = 0x1358;
            public const nint m_flBackgroundWorldToUV = 0x135C;
            public const nint m_Color = 0x1360;
            public const nint m_nJustifyHorizontal = 0x1364;
            public const nint m_nJustifyVertical = 0x1368;
            public const nint m_nReorientMode = 0x136C;
        }


        public static class C_RopeKeyframe {
            public const nint m_LinksTouchingSomething = 0x10A0;
            public const nint m_nLinksTouchingSomething = 0x10A4;
            public const nint m_bApplyWind = 0x10A8;
            public const nint m_fPrevLockedPoints = 0x10AC;
            public const nint m_iForcePointMoveCounter = 0x10B0;
            public const nint m_bPrevEndPointPos = 0x10B4;
            public const nint m_vPrevEndPointPos = 0x10B8;
            public const nint m_flCurScroll = 0x10D0;
            public const nint m_flScrollSpeed = 0x10D4;
            public const nint m_RopeFlags = 0x10D8;
            public const nint m_iRopeMaterialModelIndex = 0x10E0;
            public const nint m_nSegments = 0x1358;
            public const nint m_hStartPoint = 0x135C;
            public const nint m_hEndPoint = 0x1360;
            public const nint m_iStartAttachment = 0x1364;
            public const nint m_iEndAttachment = 0x1365;
            public const nint m_Subdiv = 0x1366;
            public const nint m_RopeLength = 0x1368;
            public const nint m_Slack = 0x136A;
            public const nint m_TextureScale = 0x136C;
            public const nint m_fLockedPoints = 0x1370;
            public const nint m_nChangeCount = 0x1371;
            public const nint m_Width = 0x1374;
            public const nint m_PhysicsDelegate = 0x1378;
            public const nint m_hMaterial = 0x1388;
            public const nint m_TextureHeight = 0x1390;
            public const nint m_vecImpulse = 0x1394;
            public const nint m_vecPreviousImpulse = 0x13A0;
            public const nint m_flCurrentGustTimer = 0x13AC;
            public const nint m_flCurrentGustLifetime = 0x13B0;
            public const nint m_flTimeToNextGust = 0x13B4;
            public const nint m_vWindDir = 0x13B8;
            public const nint m_vColorMod = 0x13C4;
            public const nint m_vCachedEndPointAttachmentPos = 0x13D0;
            public const nint m_vCachedEndPointAttachmentAngle = 0x13E8;
            public const nint m_bConstrainBetweenEndpoints = 0x1400;
            public const nint m_bEndPointAttachmentPositionsDirty = 0x0;
            public const nint m_bEndPointAttachmentAnglesDirty = 0x0;
            public const nint m_bNewDataThisFrame = 0x0;
            public const nint m_bPhysicsInitted = 0x0;
        }


        public static class C_BaseToggle {
        }


        public static class C_EnvCubemapBox {
        }


        public static class C_EnvCombinedLightProbeVolumeAlias_func_combined_light_probe_volume {
        }


        public static class C_RopeKeyframe__CPhysicsDelegate {
            public const nint m_pKeyframe = 0x8;
        }


        public static class CInfoDynamicShadowHint {
            public const nint m_bDisabled = 0x600;
            public const nint m_flRange = 0x604;
            public const nint m_nImportance = 0x608;
            public const nint m_nLightChoice = 0x60C;
            public const nint m_hLight = 0x610;
        }


        public static class CPathNode {
            public const nint m_vInTangentLocal = 0x600;
            public const nint m_vOutTangentLocal = 0x60C;
            public const nint m_strParentPathUniqueID = 0x618;
            public const nint m_strPathNodeParameter = 0x620;
            public const nint m_xWSPrevParent = 0x630;
            public const nint m_hPath = 0x650;
        }


        public static class C_FuncMoveLinear {
        }


        public static class C_EnvShakeVolume {
            public const nint m_vBoxMins = 0x618;
            public const nint m_vBoxMaxs = 0x624;
            public const nint m_flAmplitude = 0x630;
            public const nint m_flFrequency = 0x634;
            public const nint m_flFalloffDistance = 0x638;
            public const nint m_flRollScale = 0x63C;
        }


        public static class CServerOnlyModelEntity {
        }


        public static class C_CSGO_TeamSelectCamera {
        }









        public static class CPulseCell_IntervalTimer {
            public const nint m_Completed = 0xD8;
            public const nint m_OnInterval = 0x120;
        }


        public static class C_WeaponXM1014 {
        }


        public static class C_WorldModelGloves {
        }


        public static class C_PhysicsPropMultiplayer {
        }


        public static class C_SoundEventOBBEntity {
            public const nint m_vMins = 0x6C0;
            public const nint m_vMaxs = 0x6CC;
        }





        public static class CPulseCell_BaseLerp {
            public const nint m_WakeResume = 0xD8;
        }


        public static class C_WeaponAug {
        }


        public static class C_BasePropDoor {
            public const nint m_eDoorState = 0x14C0;
            public const nint m_modelChanged = 0x14C4;
            public const nint m_bLocked = 0x14C5;
            public const nint m_bNoNPCs = 0x14C6;
            public const nint m_closedPosition = 0x14C8;
            public const nint m_closedAngles = 0x14D4;
            public const nint m_hMaster = 0x14E0;
            public const nint m_vWhereToSetLightingOrigin = 0x14E4;
        }


        public static class CChoreoInfoTarget {
        }





        public static class CNetworkedSequenceOperation {
            public const nint m_hSequence = 0x8;
            public const nint m_flPrevCycle = 0xC;
            public const nint m_flCycle = 0x10;
            public const nint m_flWeight = 0x14;
            public const nint m_bSequenceChangeNetworked = 0x1C;
            public const nint m_bDiscontinuity = 0x1D;
            public const nint m_flPrevCycleFromDiscontinuity = 0x20;
            public const nint m_flPrevCycleForAnimEventDetection = 0x24;
        }


        public static class C_Item_Healthshot {
        }


        public static class CCSCustomHudLayout {
            public const nint m_strLayout = 0x618;
            public const nint m_bObservable = 0x620;
            public const nint m_vecPlayerLayoutStates = 0x628;
            public const nint m_globalLayoutState = 0x690;
            public const nint m_vecPanelIds = 0x798;
            public const nint m_vecClassNames = 0x7B0;
            public const nint m_vecDialogVariableNames = 0x7C8;
        }


        public static class CEntityInstance {
            public const nint m_iszPrivateVScripts = 0x8;
            public const nint m_pEntity = 0x10;
            public const nint m_CScriptComponent = 0x28;
        }


        public static class C_BaseModelEntity {
            public const nint m_CRenderComponent = 0xAF8;
            public const nint m_CHitboxComponent = 0xB00;
            public const nint m_pChoreoComponent = 0xB18;
            public const nint m_nDestructiblePartInitialStateDestructed0 = 0xB20;
            public const nint m_nDestructiblePartInitialStateDestructed1 = 0xB24;
            public const nint m_nDestructiblePartInitialStateDestructed2 = 0xB28;
            public const nint m_nDestructiblePartInitialStateDestructed3 = 0xB2C;
            public const nint m_nDestructiblePartInitialStateDestructed4 = 0xB30;
            public const nint m_nDestructiblePartInitialStateDestructed0_PartIndex = 0xB34;
            public const nint m_nDestructiblePartInitialStateDestructed1_PartIndex = 0xB38;
            public const nint m_nDestructiblePartInitialStateDestructed2_PartIndex = 0xB3C;
            public const nint m_nDestructiblePartInitialStateDestructed3_PartIndex = 0xB40;
            public const nint m_nDestructiblePartInitialStateDestructed4_PartIndex = 0xB44;
            public const nint m_bDestructiblePartInitialStateDestructed0_GenerateBreakpieces = 0xB48;
            public const nint m_bDestructiblePartInitialStateDestructed1_GenerateBreakpieces = 0xB49;
            public const nint m_bDestructiblePartInitialStateDestructed2_GenerateBreakpieces = 0xB4A;
            public const nint m_bDestructiblePartInitialStateDestructed3_GenerateBreakpieces = 0xB4B;
            public const nint m_bDestructiblePartInitialStateDestructed4_GenerateBreakpieces = 0xB4C;
            public const nint m_pDestructiblePartsSystemComponent = 0xB50;
            public const nint m_bInitModelEffects = 0xC78;
            public const nint m_bDoingModelEffects = 0xC79;
            public const nint m_iOldHealth = 0xC7C;
            public const nint m_nRenderMode = 0xC80;
            public const nint m_nRenderFX = 0xC81;
            public const nint m_bAllowFadeInView = 0xC82;
            public const nint m_clrRender = 0xCA0;
            public const nint m_vecRenderAttributes = 0xCA8;
            public const nint m_bRenderToCubemaps = 0xD28;
            public const nint m_bExpandRenderBoundsToIncludeCloth = 0xD29;
            public const nint m_bNoInterpolate = 0xD2A;
            public const nint m_Collision = 0xD30;
            public const nint m_Glow = 0xDE8;
            public const nint m_flGlowBackfaceMult = 0xE40;
            public const nint m_fadeMinDist = 0xE44;
            public const nint m_fadeMaxDist = 0xE48;
            public const nint m_flFadeScale = 0xE4C;
            public const nint m_flShadowStrength = 0xE50;
            public const nint m_nObjectCulling = 0xE54;
            public const nint m_nRequiredDecalRtEncoding = 0xE55;
            public const nint m_bodyGroupTotalRequestCount = 0xE58;
            public const nint m_bodyGroupRequests = 0xE60;
            public const nint m_bodyGroupChoices = 0xF38;
            public const nint m_vecViewOffset = 0xF60;
            public const nint m_pClientAlphaProperty = 0x1040;
            public const nint m_ClientOverrideTint = 0x1048;
            public const nint m_bUseClientOverrideTint = 0x104C;
            public const nint m_bvDisabledHitGroups = 0x1088;
        }


        public static class CCSPlayer_BulletServices {
            public const nint m_totalHitsOnServer = 0x48;
        }


        public static class C_SoundOpvarSetAutoRoomEntity {
        }


        public static class C_EnvCombinedLightProbeVolume {
            public const nint m_Entity_Color = 0x718;
            public const nint m_Entity_flBrightness = 0x71C;
            public const nint m_Entity_hCubemapTexture = 0x720;
            public const nint m_Entity_bCustomCubemapTexture = 0x728;
            public const nint m_Entity_hLightProbeTexture_AmbientCube = 0x730;
            public const nint m_Entity_hLightProbeTexture_SDF = 0x738;
            public const nint m_Entity_hLightProbeTexture_SH2_DC = 0x740;
            public const nint m_Entity_hLightProbeTexture_SH2_L1 = 0x748;
            public const nint m_Entity_hLightProbeDirectLightIndicesTexture = 0x750;
            public const nint m_Entity_hLightProbeDirectLightScalarsTexture = 0x758;
            public const nint m_Entity_hLightProbeDirectLightShadowsTexture = 0x760;
            public const nint m_Entity_vBoxMins = 0x768;
            public const nint m_Entity_vBoxMaxs = 0x774;
            public const nint m_Entity_bMoveable = 0x780;
            public const nint m_Entity_nHandshake = 0x784;
            public const nint m_Entity_nEnvCubeMapArrayIndex = 0x788;
            public const nint m_Entity_nPriority = 0x78C;
            public const nint m_Entity_bStartDisabled = 0x790;
            public const nint m_Entity_flEdgeFadeDist = 0x794;
            public const nint m_Entity_vEdgeFadeDists = 0x798;
            public const nint m_Entity_nLightProbeSizeX = 0x7A4;
            public const nint m_Entity_nLightProbeSizeY = 0x7A8;
            public const nint m_Entity_nLightProbeSizeZ = 0x7AC;
            public const nint m_Entity_nLightProbeAtlasX = 0x7B0;
            public const nint m_Entity_nLightProbeAtlasY = 0x7B4;
            public const nint m_Entity_nLightProbeAtlasZ = 0x7B8;
            public const nint m_Entity_bEnabled = 0x7D1;
        }


        public static class CCSGO_EndOfMatchLineupEnd {
        }


        public static class C_MultiplayRules {
        }


        public static class CPlayer_AutoaimServices {
        }


        public static class C_LightDirectionalEntity {
        }


        public static class C_BaseEntity {
            public const nint m_CBodyComponent = 0x30;
            public const nint m_NetworkTransmitComponent = 0x38;
            public const nint m_nLastThinkTick = 0x328;
            public const nint m_pGameSceneNode = 0x330;
            public const nint m_pRenderComponent = 0x338;
            public const nint m_pCollision = 0x340;
            public const nint m_iMaxHealth = 0x348;
            public const nint m_iHealth = 0x34C;
            public const nint m_flDamageAccumulator = 0x350;
            public const nint m_lifeState = 0x354;
            public const nint m_bTakesDamage = 0x355;
            public const nint m_nTakeDamageFlags = 0x358;
            public const nint m_nPlatformType = 0x360;
            public const nint m_ubInterpolationFrame = 0x361;
            public const nint m_hSceneObjectController = 0x364;
            public const nint m_nNoInterpolationTick = 0x368;
            public const nint m_nVisibilityNoInterpolationTick = 0x36C;
            public const nint m_flProxyRandomValue = 0x370;
            public const nint m_iEFlags = 0x374;
            public const nint m_nWaterType = 0x378;
            public const nint m_bInterpolateEvenWithNoModel = 0x379;
            public const nint m_bPredictionEligible = 0x37A;
            public const nint m_bApplyLayerMatchIDToModel = 0x37B;
            public const nint m_tokLayerMatchID = 0x37C;
            public const nint m_nSubclassID = 0x380;
            public const nint m_nSimulationTick = 0x390;
            public const nint m_iCurrentThinkContext = 0x394;
            public const nint m_aThinkFunctions = 0x398;
            public const nint m_bDisabledContextThinks = 0x3B0;
            public const nint m_flAnimTime = 0x3B4;
            public const nint m_flSimulationTime = 0x3B8;
            public const nint m_nSceneObjectOverrideFlags = 0x3BC;
            public const nint m_bHasSuccessfullyInterpolated = 0x3BD;
            public const nint m_bHasAddedVarsToInterpolation = 0x3BE;
            public const nint m_bRenderEvenWhenNotSuccessfullyInterpolated = 0x3BF;
            public const nint m_nInterpolationLatchDirtyFlags = 0x3C0;
            public const nint m_ListEntry = 0x3C8;
            public const nint m_flCreateTime = 0x3E0;
            public const nint m_EntClientFlags = 0x3E4;
            public const nint m_bClientSideRagdoll = 0x3E6;
            public const nint m_iTeamNum = 0x3E7;
            public const nint m_spawnflags = 0x3E8;
            public const nint m_nNextThinkTick = 0x3EC;
            public const nint m_fFlags = 0x3F4;
            public const nint m_vecAbsVelocity = 0x3F8;
            public const nint m_vecServerVelocity = 0x404;
            public const nint m_vecVelocity = 0x430;
            public const nint m_vecBaseVelocity = 0x510;
            public const nint m_hEffectEntity = 0x51C;
            public const nint m_hOwnerEntity = 0x520;
            public const nint m_MoveCollide = 0x524;
            public const nint m_MoveType = 0x525;
            public const nint m_nActualMoveType = 0x526;
            public const nint m_flWaterLevel = 0x528;
            public const nint m_fEffects = 0x52C;
            public const nint m_hGroundEntity = 0x530;
            public const nint m_nGroundBodyIndex = 0x534;
            public const nint m_flFriction = 0x538;
            public const nint m_flElasticity = 0x53C;
            public const nint m_flGravityScale = 0x540;
            public const nint m_flTimeScale = 0x544;
            public const nint m_bAnimatedEveryTick = 0x548;
            public const nint m_bGravityDisabled = 0x549;
            public const nint m_flNavIgnoreUntilTime = 0x54C;
            public const nint m_hThink = 0x550;
            public const nint m_fBBoxVisFlags = 0x560;
            public const nint m_flActualGravityScale = 0x564;
            public const nint m_bGravityActuallyDisabled = 0x568;
            public const nint m_bPredictable = 0x569;
            public const nint m_bRenderWithViewModels = 0x56A;
            public const nint m_nFirstPredictableCommand = 0x56C;
            public const nint m_nLastPredictableCommand = 0x570;
            public const nint m_hOldMoveParent = 0x574;
            public const nint m_Particles = 0x578;
            public const nint m_vecAngVelocity = 0x5A8;
            public const nint m_DataChangeEventRef = 0x5B4;
            public const nint m_dependencies = 0x5B8;
            public const nint m_nCreationTick = 0x5D0;
            public const nint m_bAnimTimeChanged = 0x5E1;
            public const nint m_bSimulationTimeChanged = 0x5E2;
            public const nint m_sUniqueHammerID = 0x5F0;
            public const nint m_nBloodType = 0x5F8;
        }





        public static class ActiveModelConfig_t {
            public const nint m_Handle = 0x30;
            public const nint m_Name = 0x38;
            public const nint m_AssociatedEntities = 0x40;
            public const nint m_AssociatedEntityNames = 0x58;
        }


        public static class C_WeaponSSG08 {
        }






        public static class CPulseCell_Value_Curve {
            public const nint m_Curve = 0x48;
        }


        public static class C_Chicken {
            public const nint m_leader = 0x14C0;
            public const nint m_owner = 0x14C4;
            public const nint m_AttributeManager = 0x14C8;
            public const nint m_bAttributesInitialized = 0x1AD8;
            public const nint m_hWaterWakeParticles = 0x1ADC;
            public const nint m_bIsPreviewModel = 0x1AE0;
            public const nint m_bSpawnDyingParticles = 0x1B98;
        }


        public static class C_BasePlayerPawn {
            public const nint m_pWeaponServices = 0x12F0;
            public const nint m_pItemServices = 0x12F8;
            public const nint m_pAutoaimServices = 0x1300;
            public const nint m_pObserverServices = 0x1308;
            public const nint m_pWaterServices = 0x1310;
            public const nint m_pUseServices = 0x1318;
            public const nint m_pFlashlightServices = 0x1320;
            public const nint m_pCameraServices = 0x1328;
            public const nint m_pMovementServices = 0x1330;
            public const nint m_ServerViewAngleChanges = 0x1340;
            public const nint v_angle = 0x13A8;
            public const nint v_anglePrevious = 0x13B4;
            public const nint m_iHideHUD = 0x13C0;
            public const nint m_skybox3d = 0x13C8;
            public const nint m_flDeathTime = 0x1458;
            public const nint m_vecPredictionError = 0x1460;
            public const nint m_flPredictionErrorTime = 0x146C;
            public const nint m_vecLastCameraSetupLocalOrigin = 0x148C;
            public const nint m_flLastCameraSetupTime = 0x1498;
            public const nint m_flFOVSensitivityAdjust = 0x149C;
            public const nint m_flMouseSensitivity = 0x14A0;
            public const nint m_vOldOrigin = 0x14A4;
            public const nint m_flOldSimulationTime = 0x14B0;
            public const nint m_nLastExecutedCommandNumber = 0x14B4;
            public const nint m_nLastExecutedCommandTick = 0x14B8;
            public const nint m_hController = 0x14BC;
            public const nint m_hDefaultController = 0x14C0;
            public const nint m_bIsSwappingToPredictableController = 0x14C4;
        }


        public static class C_SoundOpvarSetAABBEntity {
        }


        public static class C_WeaponBizon {
        }


        public static class C_StattrakModule {
            public const nint m_bKnife = 0x1270;
        }


        public static class CCSObserver_CameraServices {
            public const nint m_hPrevPostProcessingVolume = 0x2B0;
        }


        public static class CEnvSoundscapeProxy {
            public const nint m_MainSoundscapeName = 0x690;
        }


        public static class C_SoundEventEntity {
            public const nint m_bStartOnSpawn = 0x600;
            public const nint m_bToLocalPlayer = 0x601;
            public const nint m_bStopOnNew = 0x602;
            public const nint m_bSaveRestore = 0x603;
            public const nint m_bSavedIsPlaying = 0x604;
            public const nint m_flSavedElapsedTime = 0x608;
            public const nint m_iszSourceEntityName = 0x610;
            public const nint m_iszAttachmentName = 0x618;
            public const nint m_onGUIDChanged = 0x620;
            public const nint m_onSoundFinished = 0x650;
            public const nint m_flClientCullRadius = 0x668;
            public const nint m_iszSoundName = 0x698;
            public const nint m_hSource = 0x6B4;
            public const nint m_nEntityIndexSelection = 0x6B8;
            public const nint m_bClientSideOnly = 0x0;
        }





        public static class CPulseCell_Inflow_EventHandler {
            public const nint m_EventName = 0x80;
        }


        public static class C_LightOrthoEntity {
        }





        public static class CPulseCell_BaseFlow {
        }


        public static class CBombTarget {
            public const nint m_bBombPlantedHere = 0x1180;
        }


        public static class C_Knife {
            public const nint m_bFirstAttack = 0x1F60;
        }


        public static class C_CSGO_TerroristWingmanIntroCamera {
        }





        public static class CSkeletonInstance {
            public const nint m_modelState = 0x140;
            public const nint m_bUseParentRenderBounds = 0x3F0;
            public const nint m_bDisableSolidCollisionsForHierarchy = 0x3F1;
            public const nint m_bDirtyMotionType = 0x3F2;
            public const nint m_bIsGeneratingLatchedParentSpaceState = 0x3F3;
            public const nint m_materialGroup = 0x3F8;
            public const nint m_nHitboxSet = 0x3FC;
        }


        public static class CEntityComponent {
        }


        public static class C_ItemDogtags {
            public const nint m_OwningPlayer = 0x1A18;
            public const nint m_KillingPlayer = 0x1A1C;
        }


        public static class C_LateUpdatedAnimating {
        }


        public static class C_CSGO_TeamPreviewCameraBone {
        }





        public static class CPulseCell_Outflow_CycleShuffled__InstanceState_t {
            public const nint m_Shuffle = 0x0;
            public const nint m_nNextShuffle = 0x20;
        }





        public static class CPulseCell_BaseLerp__CursorState_t {
            public const nint m_StartTime = 0x0;
            public const nint m_EndTime = 0x4;
        }


        public static class C_BaseClientUIEntity {
            public const nint m_bEnabled = 0x10A0;
            public const nint m_DialogXMLName = 0x10A8;
            public const nint m_PanelClassName = 0x10B0;
            public const nint m_PanelID = 0x10B8;
        }


        public static class C_WeaponUSPSilencer {
        }


        public static class C_MolotovProjectile {
            public const nint m_bIsIncGrenade = 0x1348;
        }


        public static class C_TriggerLerpObject {
        }


        public static class C_WeaponRevolver {
        }


        public static class C_WeaponElite {
        }


        public static class C_DynamicPropAlias_cable_dynamic {
        }


        public static class CBaseProp {
            public const nint m_bModelOverrodeBlockLOS = 0x1268;
            public const nint m_iShapeType = 0x126C;
            public const nint m_bConformToCollisionBounds = 0x1270;
            public const nint m_mPreferredCatchTransform = 0x1280;
        }


        public static class CInfoOffscreenPanoramaTexture {
            public const nint m_bDisabled = 0x600;
            public const nint m_bEnableMipGen = 0x601;
            public const nint m_nResolutionX = 0x604;
            public const nint m_nResolutionY = 0x608;
            public const nint m_szPanelType = 0x610;
            public const nint m_szLayoutFileName = 0x618;
            public const nint m_RenderAttrName = 0x620;
            public const nint m_TargetEntities = 0x628;
            public const nint m_nTargetChangeCount = 0x640;
            public const nint m_vecCSSClasses = 0x648;
            public const nint m_szTargetsName = 0x660;
            public const nint m_AdditionalTargetEntities = 0x668;
            public const nint m_bCheckCSSClasses = 0x7E0;
        }







        public static class CCSWeaponBaseVData {
            public const nint m_WeaponType = 0x520;
            public const nint m_WeaponCategory = 0x524;
            public const nint m_szAnimSkeleton = 0x528;
            public const nint m_vecMuzzlePos0 = 0x608;
            public const nint m_vecMuzzlePos1 = 0x614;
            public const nint m_szTracerParticle = 0x620;
            public const nint m_GearSlot = 0x700;
            public const nint m_GearSlotPosition = 0x704;
            public const nint m_DefaultLoadoutSlot = 0x708;
            public const nint m_nPrice = 0x70C;
            public const nint m_nKillAward = 0x710;
            public const nint m_nPrimaryReserveAmmoMax = 0x714;
            public const nint m_nSecondaryReserveAmmoMax = 0x718;
            public const nint m_bMeleeWeapon = 0x71C;
            public const nint m_bHasBurstMode = 0x71D;
            public const nint m_bIsRevolver = 0x71E;
            public const nint m_bCannotShootUnderwater = 0x71F;
            public const nint m_szName = 0x720;
            public const nint m_eSilencerType = 0x728;
            public const nint m_bShowCrosshair = 0x72C;
            public const nint m_bIsFullAuto = 0x72D;
            public const nint m_nNumBullets = 0x730;
            public const nint m_bReloadsSingleShells = 0x734;
            public const nint m_flCycleTime = 0x738;
            public const nint m_flCycleTimeWhenInBurstMode = 0x740;
            public const nint m_flTimeBetweenBurstShots = 0x744;
            public const nint m_flMaxSpeed = 0x748;
            public const nint m_flSpread = 0x750;
            public const nint m_flInaccuracyCrouch = 0x758;
            public const nint m_flInaccuracyStand = 0x760;
            public const nint m_flInaccuracyJump = 0x768;
            public const nint m_flInaccuracyLand = 0x770;
            public const nint m_flInaccuracyLadder = 0x778;
            public const nint m_flInaccuracyFire = 0x780;
            public const nint m_flInaccuracyMove = 0x788;
            public const nint m_flRecoilAngle = 0x790;
            public const nint m_flRecoilAngleVariance = 0x798;
            public const nint m_flRecoilMagnitude = 0x7A0;
            public const nint m_flRecoilMagnitudeVariance = 0x7A8;
            public const nint m_nTracerFrequency = 0x7B0;
            public const nint m_flInaccuracyJumpInitial = 0x7B8;
            public const nint m_flInaccuracyJumpApex = 0x7BC;
            public const nint m_flInaccuracyReload = 0x7C0;
            public const nint m_flDeployDuration = 0x7C4;
            public const nint m_flDisallowAttackAfterReloadStartDuration = 0x7C8;
            public const nint m_nBurstShotCount = 0x7CC;
            public const nint m_bAllowBurstHolster = 0x7D0;
            public const nint m_nRecoilSeed = 0x7D4;
            public const nint m_nSpreadSeed = 0x7D8;
            public const nint m_flAttackMovespeedFactor = 0x7DC;
            public const nint m_flInaccuracyPitchShift = 0x7E0;
            public const nint m_flInaccuracyAltSoundThreshold = 0x7E4;
            public const nint m_szUseRadioSubtitle = 0x7E8;
            public const nint m_bUnzoomsAfterShot = 0x7F0;
            public const nint m_bHideViewModelWhenZoomed = 0x7F1;
            public const nint m_nZoomLevels = 0x7F4;
            public const nint m_nZoomFOV1 = 0x7F8;
            public const nint m_nZoomFOV2 = 0x7FC;
            public const nint m_flZoomTime0 = 0x800;
            public const nint m_flZoomTime1 = 0x804;
            public const nint m_flZoomTime2 = 0x808;
            public const nint m_flIronSightPullUpSpeed = 0x80C;
            public const nint m_flIronSightPutDownSpeed = 0x810;
            public const nint m_flIronSightFOV = 0x814;
            public const nint m_flIronSightPivotForward = 0x818;
            public const nint m_flIronSightLooseness = 0x81C;
            public const nint m_nDamage = 0x820;
            public const nint m_flHeadshotMultiplier = 0x824;
            public const nint m_flArmorRatio = 0x828;
            public const nint m_flPenetration = 0x82C;
            public const nint m_flRange = 0x830;
            public const nint m_flRangeModifier = 0x834;
            public const nint m_flFlinchVelocityModifierLarge = 0x838;
            public const nint m_flFlinchVelocityModifierSmall = 0x83C;
            public const nint m_flRecoveryTimeCrouch = 0x840;
            public const nint m_flRecoveryTimeStand = 0x844;
            public const nint m_flRecoveryTimeCrouchFinal = 0x848;
            public const nint m_flRecoveryTimeStandFinal = 0x84C;
            public const nint m_nRecoveryTransitionStartBullet = 0x850;
            public const nint m_nRecoveryTransitionEndBullet = 0x854;
            public const nint m_flThrowVelocity = 0x858;
            public const nint m_vSmokeColor = 0x85C;
            public const nint m_szAnimClass = 0x868;
        }


        public static class CAttributeManager {
            public const nint m_Providers = 0x8;
            public const nint m_iReapplyProvisionParity = 0x20;
            public const nint m_hOuter = 0x24;
            public const nint m_bPreventLoopback = 0x28;
            public const nint m_ProviderType = 0x2C;
            public const nint m_CachedResults = 0x30;
        }


        public static class SignatureOutflow_Continue {
        }


        public static class CInfoTarget {
        }


        public static class CPlayer_CameraServices {
            public const nint m_vecCsViewPunchAngle = 0x48;
            public const nint m_nCsViewPunchAngleTick = 0x54;
            public const nint m_flCsViewPunchAngleTickRatio = 0x58;
            public const nint m_PlayerFog = 0x60;
            public const nint m_hColorCorrectionCtrl = 0xA0;
            public const nint m_hViewEntity = 0xA4;
            public const nint m_hTonemapController = 0xA8;
            public const nint m_audio = 0xB0;
            public const nint m_PostProcessingVolumes = 0x128;
            public const nint m_flOldPlayerZ = 0x140;
            public const nint m_flOldPlayerViewOffsetZ = 0x144;
            public const nint m_CurrentFog = 0x148;
            public const nint m_hOldFogController = 0x1B0;
            public const nint m_bOverrideFogColor = 0x1B4;
            public const nint m_OverrideFogColor = 0x1BC;
            public const nint m_bOverrideFogStartEnd = 0x1D0;
            public const nint m_fOverrideFogStart = 0x1D8;
            public const nint m_fOverrideFogEnd = 0x1EC;
            public const nint m_hActivePostProcessingVolume = 0x200;
            public const nint m_angDemoViewAngles = 0x208;
        }





        public static class CPulseCell_Timeline {
            public const nint m_TimelineEvents = 0xD8;
            public const nint m_bWaitForChildOutflows = 0xF0;
            public const nint m_OnFinished = 0xF8;
        }





        public static class CPulseCell_Inflow_EntOutputHandler {
            public const nint m_SourceEntity = 0x80;
            public const nint m_SourceOutput = 0x90;
            public const nint m_ExpectedParamType = 0xA0;
        }


        public static class C_BaseCSGrenade {
            public const nint m_bClientPredictDelete = 0x1F60;
            public const nint m_bRedraw = 0x1F61;
            public const nint m_bIsHeldByPlayer = 0x1F62;
            public const nint m_bPinPulled = 0x1F63;
            public const nint m_bJumpThrow = 0x1F64;
            public const nint m_bThrowAnimating = 0x1F65;
            public const nint m_fThrowTime = 0x1F68;
            public const nint m_flThrowStrength = 0x1F70;
            public const nint m_fDropTime = 0x1FE8;
            public const nint m_fPinPullTime = 0x1FEC;
            public const nint m_bJustPulledPin = 0x1FF0;
            public const nint m_nNextHoldTick = 0x1FF4;
            public const nint m_flNextHoldFrac = 0x1FF8;
            public const nint m_hSwitchToWeaponAfterThrow = 0x1FFC;
        }


        public static class CFilterAttributeInt {
            public const nint m_sAttributeName = 0x638;
        }


        public static class CPointTemplate {
            public const nint m_iszWorldName = 0x600;
            public const nint m_iszSource2EntityLumpName = 0x608;
            public const nint m_iszEntityFilterName = 0x610;
            public const nint m_flTimeoutInterval = 0x618;
            public const nint m_bAsynchronouslySpawnEntities = 0x61C;
            public const nint m_clientOnlyEntityBehavior = 0x620;
            public const nint m_ownerSpawnGroupType = 0x624;
            public const nint m_createdSpawnGroupHandles = 0x628;
            public const nint m_SpawnedEntityHandles = 0x640;
            public const nint m_ScriptSpawnCallback = 0x658;
            public const nint m_ScriptCallbackScope = 0x660;
            public const nint m_OnEntitySpawned = 0x668;
        }


        public static class CPlayer_FlashlightServices {
        }


        public static class CCSPlayerController {
            public const nint m_pInGameMoneyServices = 0x818;
            public const nint m_pInventoryServices = 0x820;
            public const nint m_pActionTrackingServices = 0x828;
            public const nint m_pDamageServices = 0x830;
            public const nint m_iPing = 0x838;
            public const nint m_bHasCommunicationAbuseMute = 0x83C;
            public const nint m_uiCommunicationMuteFlags = 0x840;
            public const nint m_szCrosshairCodes = 0x848;
            public const nint m_iPendingTeamNum = 0x850;
            public const nint m_flForceTeamTime = 0x854;
            public const nint m_iCompTeammateColor = 0x858;
            public const nint m_bEverPlayedOnTeam = 0x85C;
            public const nint m_flPreviousForceJoinTeamTime = 0x860;
            public const nint m_szClan = 0x868;
            public const nint m_unClanId32bit = 0x870;
            public const nint m_sSanitizedPlayerName = 0x878;
            public const nint m_sSanitizedClanTag = 0x880;
            public const nint m_iCoachingTeam = 0x888;
            public const nint m_nPlayerDominated = 0x890;
            public const nint m_nPlayerDominatingMe = 0x898;
            public const nint m_iCompetitiveRanking = 0x8A0;
            public const nint m_iCompetitiveWins = 0x8A4;
            public const nint m_iCompetitiveRankType = 0x8A8;
            public const nint m_iCompetitiveRankingPredicted_Win = 0x8AC;
            public const nint m_iCompetitiveRankingPredicted_Loss = 0x8B0;
            public const nint m_iCompetitiveRankingPredicted_Tie = 0x8B4;
            public const nint m_nEndMatchNextMapVote = 0x8B8;
            public const nint m_unActiveQuestId = 0x8BC;
            public const nint m_rtActiveMissionPeriod = 0x8C0;
            public const nint m_nQuestProgressReason = 0x8C4;
            public const nint m_unPlayerTvControlFlags = 0x8C8;
            public const nint m_iDraftIndex = 0x8F8;
            public const nint m_msQueuedModeDisconnectionTimestamp = 0x8FC;
            public const nint m_uiAbandonRecordedReason = 0x900;
            public const nint m_eNetworkDisconnectionReason = 0x904;
            public const nint m_bCannotBeKicked = 0x908;
            public const nint m_bEverFullyConnected = 0x909;
            public const nint m_bAbandonAllowsSurrender = 0x90A;
            public const nint m_bAbandonOffersInstantSurrender = 0x90B;
            public const nint m_bDisconnection1MinWarningPrinted = 0x90C;
            public const nint m_bScoreReported = 0x90D;
            public const nint m_nDisconnectionTick = 0x910;
            public const nint m_bControllingBot = 0x920;
            public const nint m_bHasControlledBotThisRound = 0x921;
            public const nint m_bHasBeenControlledByPlayerThisRound = 0x922;
            public const nint m_nBotsControlledThisRound = 0x924;
            public const nint m_bCanControlObservedBot = 0x928;
            public const nint m_hPlayerPawn = 0x92C;
            public const nint m_hObserverPawn = 0x930;
            public const nint m_bPawnIsAlive = 0x934;
            public const nint m_iPawnHealth = 0x938;
            public const nint m_iPawnArmor = 0x93C;
            public const nint m_bPawnHasDefuser = 0x940;
            public const nint m_bPawnHasHelmet = 0x941;
            public const nint m_nPawnCharacterDefIndex = 0x942;
            public const nint m_iPawnLifetimeStart = 0x944;
            public const nint m_iPawnLifetimeEnd = 0x948;
            public const nint m_iPawnBotDifficulty = 0x94C;
            public const nint m_hOriginalControllerOfCurrentPawn = 0x950;
            public const nint m_iScore = 0x954;
            public const nint m_recentKillQueue = 0x958;
            public const nint m_nFirstKill = 0x960;
            public const nint m_nKillCount = 0x961;
            public const nint m_bMvpNoMusic = 0x962;
            public const nint m_eMvpReason = 0x964;
            public const nint m_iMusicKitID = 0x968;
            public const nint m_iMusicKitMVPs = 0x96C;
            public const nint m_iMVPs = 0x970;
            public const nint m_bIsPlayerNameDirty = 0x974;
            public const nint m_bFireBulletsSeedSynchronized = 0x97C;
        }


        public static class C_CSGO_CounterTerroristRushIntroCamera {
        }


        public static class C_CSGO_TeamIntroCounterTerroristPosition {
        }


        public static class C_CSGO_PreviewModel {
            public const nint m_defaultAnim = 0x1268;
            public const nint m_nDefaultAnimLoopMode = 0x1270;
            public const nint m_flInitialModelScale = 0x1274;
            public const nint m_sInitialWeaponState = 0x1278;
        }


        public static class C_CSGO_TeamSelectCharacterPosition {
        }





        public static class CPulseCell_Outflow_CycleOrdered__InstanceState_t {
            public const nint m_nNextIndex = 0x0;
        }


        public static class CCSObservableElement {
            public const nint m_iszObservableModelEntity = 0x618;
            public const nint m_hObservableModelEntity = 0x620;
            public const nint m_hObservableModelEntity2 = 0x624;
            public const nint m_nTeamFilter = 0x628;
        }


        public static class C_SoundEventAABBEntity {
            public const nint m_vMins = 0x6C0;
            public const nint m_vMaxs = 0x6CC;
        }


        public static class CCSPlayer_MovementServices {
            public const nint m_AnimationState = 0x310;
            public const nint m_bUsingGroundTopologyOffset = 0x3F0;
            public const nint m_flUsingGroundTopologyOffsetTransitionSmoothing = 0x3F4;
            public const nint m_vecLadderNormal = 0x3F8;
            public const nint m_nLadderSurfacePropIndex = 0x404;
            public const nint m_bDucked = 0x408;
            public const nint m_flDuckAmount = 0x40C;
            public const nint m_flDuckSpeed = 0x410;
            public const nint m_bDuckOverride = 0x414;
            public const nint m_bDesiresDuck = 0x415;
            public const nint m_bDucking = 0x416;
            public const nint m_flDuckRootOffset = 0x418;
            public const nint m_flDuckViewOffset = 0x41C;
            public const nint m_flLastDuckTime = 0x420;
            public const nint m_flBombPlantViewOffset = 0x424;
            public const nint m_vecLastPositionAtFullCrouchSpeed = 0x430;
            public const nint m_duckUntilOnGround = 0x438;
            public const nint m_bHasWalkMovedSinceLastJump = 0x439;
            public const nint m_bInStuckTest = 0x43A;
            public const nint m_nTraceCount = 0x648;
            public const nint m_StuckLast = 0x64C;
            public const nint m_bSpeedCropped = 0x650;
            public const nint m_nOldWaterLevel = 0x654;
            public const nint m_flWaterEntryTime = 0x658;
            public const nint m_vecForward = 0x65C;
            public const nint m_vecLeft = 0x668;
            public const nint m_vecUp = 0x674;
            public const nint m_nGameCodeHasMovedPlayerAfterCommand = 0x680;
            public const nint m_fStashGrenadeParameterWhen = 0x684;
            public const nint m_bUseFrictionStashedSpeed = 0x688;
            public const nint m_flUseFrictionStashedSpeedUntilFrac = 0x68C;
            public const nint m_flFrictionStashedSpeed = 0x690;
            public const nint m_flStamina = 0x694;
            public const nint m_flHeightAtJumpStart = 0x698;
            public const nint m_flMaxJumpHeightThisJump = 0x69C;
            public const nint m_flMaxJumpHeightLastJump = 0x6A0;
            public const nint m_flStaminaAtJumpStart = 0x6A4;
            public const nint m_flVelMulAtJumpStart = 0x6A8;
            public const nint m_flAccumulatedJumpError = 0x6AC;
            public const nint m_LegacyJump = 0x6B0;
            public const nint m_ModernJump = 0x6C8;
            public const nint m_nLastJumpTick = 0x700;
            public const nint m_flLastJumpFrac = 0x704;
            public const nint m_flLastJumpVelocityZ = 0x708;
            public const nint m_bJumpApexPending = 0x70C;
            public const nint m_flTicksSinceLastSurfingDetected = 0x710;
            public const nint m_bWasSurfing = 0x714;
            public const nint m_vecWalkWishVel = 0x7A4;
            public const nint m_bHasEverProcessedCommand = 0xFD0;
        }


        public static class SellbackPurchaseEntry_t {
            public const nint m_unDefIdx = 0x30;
            public const nint m_nCost = 0x34;
            public const nint m_nPrevArmor = 0x38;
            public const nint m_bPrevHelmet = 0x3C;
            public const nint m_hItem = 0x40;
        }


        public static class C_TintController {
        }


        public static class C_WeaponBaseItem {
            public const nint m_bSequenceInProgress = 0x1F60;
            public const nint m_bRedraw = 0x1F61;
        }


        public static class CWaterSplasher {
        }


        public static class C_FuncBrush {
        }





        public static class PhysicsRagdollPose_t {
            public const nint m_RelativeTransforms = 0x8;
            public const nint m_hOwner = 0x20;
            public const nint m_bSetFromDebugHistory = 0x24;
        }





        public static class CPropDataComponent {
            public const nint m_flDmgModBullet = 0x10;
            public const nint m_flDmgModClub = 0x14;
            public const nint m_flDmgModExplosive = 0x18;
            public const nint m_flDmgModFire = 0x1C;
            public const nint m_iszPhysicsDamageTableName = 0x20;
            public const nint m_iszBasePropData = 0x28;
            public const nint m_nInteractions = 0x30;
            public const nint m_bSpawnMotionDisabled = 0x34;
            public const nint m_nDisableTakePhysicsDamageSpawnFlag = 0x38;
            public const nint m_nMotionDisabledSpawnFlag = 0x3C;
        }





        public static class CPulseCell_LimitCount__InstanceState_t {
            public const nint m_nCurrentCount = 0x0;
        }


        public static class C_WeaponCZ75a {
            public const nint m_bMagazineRemoved = 0x1F90;
        }


        public static class C_DynamicLight {
            public const nint m_Flags = 0x1098;
            public const nint m_LightStyle = 0x1099;
            public const nint m_Radius = 0x109C;
            public const nint m_Exponent = 0x10A0;
            public const nint m_InnerAngle = 0x10A4;
            public const nint m_OuterAngle = 0x10A8;
            public const nint m_SpotRadius = 0x10AC;
        }





        public static class CCS2PawnGraphController {
            public const nint m_bIsDefusing = 0x2D8;
            public const nint m_moveType = 0x2F0;
            public const nint m_moveDirectionID = 0x308;
            public const nint m_flMoveSpeedX = 0x320;
            public const nint m_flMoveSpeedY = 0x338;
            public const nint m_flMoveSpeedHorizontal = 0x350;
            public const nint m_flPreviousMoveSpeedHorizontal = 0x368;
            public const nint m_flCrouchAmount = 0x380;
            public const nint m_bIsWalking = 0x398;
            public const nint m_flWeaponDropAmount = 0x3B0;
            public const nint m_groundAction = 0x3C8;
            public const nint m_groundActionDirectionID = 0x3E0;
            public const nint m_flGroundTurnAngleOrVelocity = 0x3F8;
            public const nint m_flLadderCycle = 0x410;
            public const nint m_flLadderYaw = 0x428;
            public const nint m_flLadderYawBackwards = 0x440;
            public const nint m_airAction = 0x458;
            public const nint m_flAirHeightAboveGround = 0x470;
            public const nint m_leftFootTarget = 0x488;
            public const nint m_rightFootTarget = 0x4A0;
            public const nint m_flFlashedAmount = 0x4B8;
            public const nint m_flAimPitchAngle = 0x4D0;
            public const nint m_flAimYawAngle = 0x4E8;
            public const nint m_flinchHead = 0x500;
            public const nint m_flinchHeadRestart = 0x518;
            public const nint m_flinchBody = 0x530;
            public const nint m_flinchBodyRestart = 0x548;
            public const nint m_flinchIsOnFire = 0x560;
        }





        public static class EngineCountdownTimer {
            public const nint m_duration = 0x8;
            public const nint m_timestamp = 0xC;
            public const nint m_timescale = 0x10;
        }


        public static class C_SoundEventSphereEntity {
            public const nint m_flRadius = 0x6C0;
        }


        public static class CCSPlayerController_DamageServices {
            public const nint m_nSendUpdate = 0x40;
            public const nint m_DamageList = 0x48;
        }


        public static class C_CSGO_TeamPreviewModel {
        }


        public static class C_TonemapController2Alias_env_tonemap_controller2 {
        }


        public static class C_Inferno {
            public const nint m_nfxFireDamageEffect = 0x10D8;
            public const nint m_hInfernoPointsSnapshot = 0x10E0;
            public const nint m_hInfernoFillerPointsSnapshot = 0x10E8;
            public const nint m_hInfernoOutlinePointsSnapshot = 0x10F0;
            public const nint m_hInfernoClimbingOutlinePointsSnapshot = 0x10F8;
            public const nint m_hInfernoDecalsSnapshot = 0x1100;
            public const nint m_firePositions = 0x1108;
            public const nint m_fireParentPositions = 0x1408;
            public const nint m_bFireIsBurning = 0x1708;
            public const nint m_BurnNormal = 0x1748;
            public const nint m_fireCount = 0x1A48;
            public const nint m_nInfernoType = 0x1A4C;
            public const nint m_nFireLifetime = 0x1A50;
            public const nint m_bInPostEffectTime = 0x1A54;
            public const nint m_lastFireCount = 0x1A58;
            public const nint m_nFireEffectTickBegin = 0x1A5C;
            public const nint m_drawableCount = 0x8660;
            public const nint m_blosCheck = 0x8664;
            public const nint m_nlosperiod = 0x8668;
            public const nint m_maxFireHalfWidth = 0x866C;
            public const nint m_maxFireHeight = 0x8670;
            public const nint m_minBounds = 0x8674;
            public const nint m_maxBounds = 0x8680;
            public const nint m_flLastGrassBurnThink = 0x868C;
        }


        public static class CFilterLOS {
        }


        public static class CPointOrient {
            public const nint m_iszSpawnTargetName = 0x600;
            public const nint m_hTarget = 0x608;
            public const nint m_bActive = 0x60C;
            public const nint m_nGoalDirection = 0x610;
            public const nint m_nConstraint = 0x614;
            public const nint m_flMaxTurnRate = 0x618;
            public const nint m_flLastGameTime = 0x61C;
        }


        public static class C_GlobalLight {
            public const nint m_WindClothForceHandle = 0xAC0;
        }


        public static class C_EnvWindClientside {
            public const nint m_EnvWindShared = 0x600;
        }





        public static class sky3dparams_t {
            public const nint scale = 0x8;
            public const nint origin = 0xC;
            public const nint bClip3DSkyBoxNearToWorldFar = 0x18;
            public const nint flClip3DSkyBoxNearToWorldFarOffset = 0x1C;
            public const nint fog = 0x20;
            public const nint m_nWorldGroupID = 0x88;
        }


        public static class C_FlashbangProjectile {
        }


        public static class C_SoundEventConeEntity {
            public const nint m_flEmitterAngle = 0x6C0;
            public const nint m_flSweetSpotAngle = 0x6C4;
            public const nint m_flAttenMin = 0x6C8;
            public const nint m_flAttenMax = 0x6CC;
            public const nint m_iszParameterName = 0x6D0;
        }





        public static class CDestructiblePartsComponent {
            public const nint __m_pChainEntity = 0x0;
            public const nint m_vecDamageTakenByHitGroup = 0x48;
            public const nint m_hOwner = 0x60;
            public const nint m_pAnimGraphDestructibleGraphController = 0x68;
        }


        public static class C_WeaponP90 {
        }


        public static class C_EnvWind {
            public const nint m_EnvWindShared = 0x600;
        }


        public static class C_CSGO_TerroristTeamIntroCamera {
        }





        public static class CPulseCell_Step_DebugLog {
        }


        public static class C_PointDeathcamBounds {
            public const nint m_vBoxMins = 0x600;
            public const nint m_vBoxMaxs = 0x60C;
            public const nint m_flLerpDistance = 0x618;
        }


        public static class CCSPlayerController_ActionTrackingServices {
            public const nint m_perRoundStats = 0x40;
            public const nint m_matchStats = 0xA8;
            public const nint m_iNumRoundKills = 0x128;
            public const nint m_iNumRoundKillsHeadshots = 0x12C;
            public const nint m_flTotalRoundDamageDealt = 0x130;
        }





        public static class CBodyComponentBaseAnimGraph {
            public const nint m_animationController = 0x510;
        }


        public static class C_CSGO_PreviewModelAlias_csgo_item_previewmodel {
        }


        public static class C_InfoInstructorHintHostageRescueZone {
        }






        public static class CPulseCell_BaseYieldingInflow {
            public const nint m_BaseFlow_OnAfterCancel = 0x48;
            public const nint m_BaseFlow_WhileActive = 0x90;
        }





        public static class PulseNodeDynamicOutflows_t {
            public const nint m_Outflows = 0x0;
        }


        public static class C_TriggerBuoyancy {
            public const nint m_BuoyancyHelper = 0x1180;
            public const nint m_flFluidDensity = 0x1298;
        }


        public static class CPlayer_MovementServices_Humanoid {
            public const nint m_flStepSoundTime = 0x258;
            public const nint m_flFallVelocity = 0x25C;
            public const nint m_groundNormal = 0x260;
            public const nint m_flSurfaceFriction = 0x26C;
            public const nint m_surfaceProps = 0x270;
            public const nint m_nStepside = 0x280;
        }


        public static class CPulseCell_IsRequirementValid__Criteria_t {
            public const nint m_bIsValid = 0x0;
        }


        public static class C_WeaponTec9 {
        }


        public static class C_PhysPropClientside {
            public const nint m_flTouchDelta = 0x13E0;
            public const nint m_fDeathTime = 0x13E4;
            public const nint m_vecDamagePosition = 0x13E8;
            public const nint m_vecDamageDirection = 0x13F4;
            public const nint m_nDamageType = 0x1400;
        }


        public static class C_BaseDoor {
            public const nint m_bIsUsable = 0x1098;
        }


        public static class CSMatchStats_t {
            public const nint m_iEnemy5Ks = 0x68;
            public const nint m_iEnemy4Ks = 0x6C;
            public const nint m_iEnemy3Ks = 0x70;
            public const nint m_iEnemyKnifeKills = 0x74;
            public const nint m_iEnemyTaserKills = 0x78;
        }





        public static class EntityRenderAttribute_t {
            public const nint m_ID = 0x30;
            public const nint m_Values = 0x34;
        }





        public static class CPulseCell_Inflow_ObservableVariableListener {
            public const nint m_nBlackboardReference = 0x80;
            public const nint m_bSelfReference = 0x82;
        }


        public static class CCSGO_RushIntroTerroristPosition {
        }


        public static class CHostageRescueZone {
        }





        public static class CModelState {
            public const nint m_hModel = 0xA0;
            public const nint m_ModelName = 0xA8;
            public const nint m_pVPhysicsAggregate = 0xE0;
            public const nint m_flRootBoneOffset_x = 0xE8;
            public const nint m_flRootBoneOffset_y = 0xEC;
            public const nint m_flRootBoneOffset_z = 0xF0;
            public const nint m_nRootBoneOffsetResetSerialNumber = 0xF4;
            public const nint m_bClientClothCreationSuppressed = 0x110;
            public const nint m_nAnimStateNoInterpSerialNumber = 0x200;
            public const nint m_MeshGroupMask = 0x208;
            public const nint m_nBodyGroupChoices = 0x258;
            public const nint m_nIdealMotionType = 0x2A2;
            public const nint m_nForceLOD = 0x2A3;
            public const nint m_nClothUpdateFlags = 0x2A4;
        }





        public static class CPulseCell_LerpCameraSettings__CursorState_t {
            public const nint m_hCamera = 0x8;
            public const nint m_OverlaidStart = 0xC;
            public const nint m_OverlaidEnd = 0x1C;
        }





        public static class CPulseCell_Outflow_CycleOrdered {
            public const nint m_Outputs = 0x48;
        }


        public static class C_CSWeaponBaseGun {
            public const nint m_zoomLevel = 0x1F60;
            public const nint m_iBurstShotsRemaining = 0x1F64;
            public const nint m_iSilencerBodygroup = 0x1F68;
            public const nint m_silencedModelIndex = 0x1F78;
            public const nint m_inPrecache = 0x1F7C;
            public const nint m_bNeedsBoltAction = 0x1F7D;
            public const nint m_nRevolverCylinderIdx = 0x1F80;
        }


        public static class C_CSGameRulesProxy {
            public const nint m_pGameRules = 0x600;
        }





        public static class CCollisionProperty {
            public const nint m_collisionAttribute = 0x10;
            public const nint m_vecMins = 0x40;
            public const nint m_vecMaxs = 0x4C;
            public const nint m_usSolidFlags = 0x5A;
            public const nint m_nSolidType = 0x5B;
            public const nint m_triggerBloat = 0x5C;
            public const nint m_nSurroundType = 0x5D;
            public const nint m_CollisionGroup = 0x5E;
            public const nint m_nEnablePhysics = 0x5F;
            public const nint m_flBoundingRadius = 0x60;
            public const nint m_vecSpecifiedSurroundingMins = 0x64;
            public const nint m_vecSpecifiedSurroundingMaxs = 0x70;
            public const nint m_vecSurroundingMaxs = 0x7C;
            public const nint m_vecSurroundingMins = 0x88;
            public const nint m_vCapsuleCenter1 = 0x94;
            public const nint m_vCapsuleCenter2 = 0xA0;
            public const nint m_flCapsuleRadius = 0xAC;
        }


        public static class C_WeaponP250 {
        }


        public static class CFilterMassGreater {
            public const nint m_fFilterMass = 0x638;
        }


        public static class C_ShatterGlassShardPhysics {
            public const nint m_ShardDesc = 0x10A0;
        }


        public static class C_EntityDissolve {
            public const nint m_flStartTime = 0x10A0;
            public const nint m_flFadeInStart = 0x10A4;
            public const nint m_flFadeInLength = 0x10A8;
            public const nint m_flFadeOutModelStart = 0x10AC;
            public const nint m_flFadeOutModelLength = 0x10B0;
            public const nint m_flFadeOutStart = 0x10B4;
            public const nint m_flFadeOutLength = 0x10B8;
            public const nint m_nDissolveType = 0x10BC;
            public const nint m_nMagnitude = 0x10C0;
            public const nint m_vDissolverOrigin = 0x10C4;
            public const nint m_flNextSparkTime = 0x10D0;
            public const nint m_bCoreExplode = 0x10D4;
            public const nint m_bLinkedToServerEnt = 0x10D5;
        }


        public static class C_SoundOpvarSetOBBEntity {
        }


        public static class CCSCustomPlayerCamera {
            public const nint m_hPawn = 0x600;
            public const nint m_nCameraMode = 0x604;
            public const nint m_hFollowEntity = 0x608;
            public const nint m_bFollowEyes = 0x60C;
            public const nint m_vecFollowOffset = 0x610;
            public const nint m_vecCameraOffset = 0x61C;
            public const nint m_bClipCameraOffset = 0x628;
            public const nint m_flCameraOffsetReturnStrength = 0x62C;
        }


        public static class CCSGameModeRules_ArmsRace {
            public const nint m_WeaponSequence = 0x30;
        }


        public static class C_FuncMonitor {
            public const nint m_targetCamera = 0x1098;
            public const nint m_nResolutionEnum = 0x10A0;
            public const nint m_bRenderShadows = 0x10A4;
            public const nint m_bUseUniqueColorTarget = 0x10A5;
            public const nint m_brushModelName = 0x10A8;
            public const nint m_hTargetCamera = 0x10B0;
            public const nint m_bEnabled = 0x10B4;
            public const nint m_bDraw3DSkybox = 0x10B5;
        }


        public static class C_ClientRagdoll {
            public const nint m_bFadeOut = 0x1268;
            public const nint m_bImportant = 0x1269;
            public const nint m_flEffectTime = 0x126C;
            public const nint m_gibDespawnTime = 0x1270;
            public const nint m_iCurrentFriction = 0x1274;
            public const nint m_iMinFriction = 0x1278;
            public const nint m_iMaxFriction = 0x127C;
            public const nint m_iFrictionAnimState = 0x1280;
            public const nint m_bReleaseRagdoll = 0x1284;
            public const nint m_iEyeAttachment = 0x1285;
            public const nint m_bFadingOut = 0x1286;
            public const nint m_flScaleEnd = 0x1288;
            public const nint m_flScaleTimeStart = 0x12B0;
            public const nint m_flScaleTimeEnd = 0x12D8;
        }





        public static class PulseSelectorOutflowList_t {
            public const nint m_Outflows = 0x0;
        }





        public static class C_BaseModelEntity__BodyGroupRequest_t {
            public const nint m_uRequestID = 0x0;
            public const nint m_nGroupName = 0x4;
            public const nint m_sChoiceName = 0x8;
            public const nint m_nGroup = 0x10;
            public const nint m_uChoice = 0x14;
            public const nint m_uRefCount = 0x16;
        }





        public static class CPulseCell_PlaySequence__CursorState_t {
            public const nint m_hTarget = 0x0;
        }





        public static class CBodyComponentSkeletonInstance {
            public const nint m_skeletonInstance = 0x80;
        }


        public static class C_CS2WeaponModuleBase {
        }


        public static class C_CSGO_TeamPreviewCharacterPosition {
            public const nint m_nVariant = 0x600;
            public const nint m_nRandom = 0x604;
            public const nint m_nOrdinal = 0x608;
            public const nint m_sWeaponName = 0x610;
            public const nint m_xuid = 0x618;
            public const nint m_agentItem = 0x620;
            public const nint m_glovesItem = 0xBD0;
            public const nint m_weaponItem = 0x1180;
            public const nint m_petItem = 0x1730;
        }


        public static class C_SmokeGrenadeProjectile {
            public const nint m_nSmokeEffectTickBegin = 0x1360;
            public const nint m_bDidSmokeEffect = 0x1364;
            public const nint m_nRandomSeed = 0x1368;
            public const nint m_vSmokeColor = 0x136C;
            public const nint m_vSmokeDetonationPos = 0x1378;
            public const nint m_VoxelFrameData = 0x1388;
            public const nint m_nVoxelFrameDataSize = 0x13A0;
            public const nint m_nVoxelUpdate = 0x13A4;
            public const nint m_nSmokeLightProbeRegen = 0x13A8;
            public const nint m_bSmokeVolumeDataReceived = 0x13A9;
            public const nint m_bSmokeEffectSpawned = 0x13AA;
        }





        public static class CScriptComponent {
            public const nint m_scriptClassName = 0x30;
        }


        public static class CCSPlayer_BuyServices {
            public const nint m_vecSellbackPurchaseEntries = 0x48;
        }


        public static class C_SkyCameraVolumeTarget {
            public const nint m_nSkyboxScale = 0x600;
            public const nint m_hSkyMaterial = 0x608;
        }


        public static class C_PortraitWorldCallbackHandler {
        }


        public static class C_DynamicProp {
            public const nint m_bGraphControllerEnabled = 0x13E0;
            public const nint m_bUseHitboxesForRenderBox = 0x13E1;
            public const nint m_bUseAnimGraph = 0x13E2;
            public const nint m_pOutputAnimBegun = 0x13E8;
            public const nint m_pOutputAnimOver = 0x1400;
            public const nint m_pOutputAnimLoopCycleOver = 0x1418;
            public const nint m_OnAnimReachedStart = 0x1430;
            public const nint m_OnAnimReachedEnd = 0x1448;
            public const nint m_iszIdleAnim = 0x1460;
            public const nint m_nIdleAnimLoopMode = 0x1468;
            public const nint m_bRandomizeCycle = 0x146C;
            public const nint m_bStartDisabled = 0x146D;
            public const nint m_bFiredStartEndOutput = 0x146E;
            public const nint m_bForceNpcExclude = 0x146F;
            public const nint m_bCreateMovableSurfaceGraph = 0x1470;
            public const nint m_bCreateNonSolid = 0x1471;
            public const nint m_bIsOverrideProp = 0x1472;
            public const nint m_iInitialGlowState = 0x1474;
            public const nint m_nGlowRange = 0x1478;
            public const nint m_nGlowRangeMin = 0x147C;
            public const nint m_glowColor = 0x1480;
            public const nint m_nGlowTeam = 0x1484;
            public const nint m_iCachedFrameCount = 0x1488;
            public const nint m_vecCachedRenderMins = 0x148C;
            public const nint m_vecCachedRenderMaxs = 0x1498;
        }


        public static class C_CSTeam {
            public const nint m_szTeamMatchStat = 0x6B8;
            public const nint m_numMapVictories = 0x8B8;
            public const nint m_bSurrendered = 0x8BC;
            public const nint m_scoreFirstHalf = 0x8C0;
            public const nint m_scoreSecondHalf = 0x8C4;
            public const nint m_scoreOvertime = 0x8C8;
            public const nint m_szClanTeamname = 0x8CC;
            public const nint m_iClanID = 0x950;
            public const nint m_szTeamFlagImage = 0x954;
            public const nint m_szTeamLogoImage = 0x95C;
        }


        public static class C_CS2HudModelWeapon {
        }


        public static class C_TextureBasedAnimatable {
            public const nint m_bLoop = 0x1098;
            public const nint m_flFPS = 0x109C;
            public const nint m_hPositionKeys = 0x10A0;
            public const nint m_hRotationKeys = 0x10A8;
            public const nint m_vAnimationBoundsMin = 0x10B0;
            public const nint m_vAnimationBoundsMax = 0x10BC;
            public const nint m_flStartTime = 0x10C8;
            public const nint m_flStartFrame = 0x10CC;
        }


        public static class C_LightEnvironmentEntity {
        }


        public static class C_TriggerPhysics {
            public const nint m_gravityScale = 0x1180;
            public const nint m_linearLimit = 0x1184;
            public const nint m_linearDamping = 0x1188;
            public const nint m_angularLimit = 0x118C;
            public const nint m_angularDamping = 0x1190;
            public const nint m_linearForce = 0x1194;
            public const nint m_flFrequency = 0x1198;
            public const nint m_flDampingRatio = 0x119C;
            public const nint m_vecLinearForcePointAt = 0x11A0;
            public const nint m_bCollapseToForcePoint = 0x11AC;
            public const nint m_vecLinearForcePointAtWorld = 0x11B0;
            public const nint m_vecLinearForceDirection = 0x11BC;
            public const nint m_bForceDirectionIsInLocalSpace = 0x11C8;
            public const nint m_bConvertToDebrisWhenPossible = 0x11C9;
        }


        public static class C_PropDoorRotating {
        }


        public static class C_HandleTest {
            public const nint m_Handle = 0x600;
            public const nint m_bSendHandle = 0x604;
        }


        public static class CInfoWorldLayer {
            public const nint m_pOutputOnEntitiesSpawned = 0x600;
            public const nint m_worldName = 0x618;
            public const nint m_layerName = 0x620;
            public const nint m_bWorldLayerVisible = 0x628;
            public const nint m_bEntitiesSpawned = 0x629;
            public const nint m_bCreateAsChildSpawnGroup = 0x62A;
            public const nint m_hLayerSpawnGroup = 0x62C;
            public const nint m_bWorldLayerActuallyVisible = 0x630;
        }


        public static class CBodyComponentBaseModelEntity {
        }


        public static class C_Multimeter {
            public const nint m_hTargetC4 = 0x1268;
        }


        public static class C_BaseTrigger {
            public const nint m_OnStartTouch = 0x1098;
            public const nint m_OnStartTouchAll = 0x10B0;
            public const nint m_OnEndTouch = 0x10C8;
            public const nint m_OnEndTouchAll = 0x10E0;
            public const nint m_OnTouching = 0x10F8;
            public const nint m_OnTouchingEachEntity = 0x1110;
            public const nint m_OnNotTouching = 0x1128;
            public const nint m_OnTouchingChanged = 0x1140;
            public const nint m_hTouchingEntities = 0x1158;
            public const nint m_iFilterName = 0x1170;
            public const nint m_hFilter = 0x1178;
            public const nint m_bDisabled = 0x117C;
        }


        public static class FilterDamageType {
            public const nint m_iDamageType = 0x638;
        }


        public static class CAttributeList {
            public const nint m_Attributes = 0x8;
            public const nint m_pManager = 0x70;
        }









        public static class CPulseCell_Inflow_Wait {
            public const nint m_WakeResume = 0xD8;
        }


        public static class CFilterProximity {
            public const nint m_flRadius = 0x638;
        }





        public static class CCS2WeaponGraphController {
            public const nint m_action = 0xC0;
            public const nint m_bActionReset = 0xD8;
            public const nint m_flWeaponActionSpeedScale = 0xF0;
            public const nint m_weaponCategory = 0x108;
            public const nint m_weaponType = 0x120;
            public const nint m_weaponExtraInfo = 0x138;
            public const nint m_flWeaponAmmo = 0x150;
            public const nint m_flWeaponAmmoMax = 0x168;
            public const nint m_flWeaponAmmoReserve = 0x180;
            public const nint m_bWeaponIsSilenced = 0x198;
            public const nint m_flWeaponIronsightAmount = 0x1B0;
            public const nint m_bIsUsingLegacyModel = 0x1C8;
            public const nint m_idleVariation = 0x1E0;
            public const nint m_deployVariation = 0x1F8;
            public const nint m_attackType = 0x210;
            public const nint m_attackThrowStrength = 0x228;
            public const nint m_flAttackVariation = 0x240;
            public const nint m_inspectVariation = 0x258;
            public const nint m_inspectExtraInfo = 0x270;
            public const nint m_reloadStage = 0x288;
        }


        public static class CEffectData {
            public const nint m_vOrigin = 0x8;
            public const nint m_vStart = 0x14;
            public const nint m_vNormal = 0x20;
            public const nint m_vAngles = 0x2C;
            public const nint m_hEntity = 0x38;
            public const nint m_hOtherEntity = 0x3C;
            public const nint m_flScale = 0x40;
            public const nint m_flMagnitude = 0x44;
            public const nint m_flRadius = 0x48;
            public const nint m_nSurfaceProp = 0x4C;
            public const nint m_nEffectIndex = 0x50;
            public const nint m_nDamageType = 0x58;
            public const nint m_nPenetrate = 0x5C;
            public const nint m_nMaterial = 0x5E;
            public const nint m_nHitBox = 0x60;
            public const nint m_nColor = 0x62;
            public const nint m_fFlags = 0x63;
            public const nint m_nAttachmentIndex = 0x64;
            public const nint m_nAttachmentName = 0x68;
            public const nint m_iEffectName = 0x6C;
        }


        public static class C_ParticleSystem {
            public const nint m_szSnapshotFileName = 0x1098;
            public const nint m_bActive = 0x1298;
            public const nint m_bFrozen = 0x1299;
            public const nint m_flFreezeTransitionDuration = 0x129C;
            public const nint m_nStopType = 0x12A0;
            public const nint m_bAnimateDuringGameplayPause = 0x12A4;
            public const nint m_iEffectIndex = 0x12A8;
            public const nint m_flStartTime = 0x12B0;
            public const nint m_flPreSimTime = 0x12B4;
            public const nint m_vServerControlPoints = 0x12B8;
            public const nint m_iServerControlPointAssignments = 0x12E8;
            public const nint m_hControlPointEnts = 0x12EC;
            public const nint m_bDataStringLocalized = 0x13EC;
            public const nint m_strDataString = 0x13F0;
            public const nint m_bNoSave = 0x13F8;
            public const nint m_bNoFreeze = 0x13F9;
            public const nint m_bNoRamp = 0x13FA;
            public const nint m_bStartActive = 0x13FB;
            public const nint m_iszEffectName = 0x1400;
            public const nint m_iszControlPointNames = 0x1408;
            public const nint m_nDataCP = 0x1608;
            public const nint m_vecDataCPValue = 0x160C;
            public const nint m_nTintCP = 0x1618;
            public const nint m_clrTint = 0x161C;
            public const nint m_bOldActive = 0x1640;
            public const nint m_bOldFrozen = 0x1641;
        }





        public static class CPulseCell_Outflow_CycleShuffled {
            public const nint m_Outputs = 0x48;
        }


        public static class C_WeaponSCAR20 {
        }


        public static class C_FuncMover {
        }


        public static class CCSPlayerController_InventoryServices__NetworkedLoadoutSlot_t {
            public const nint pItem = 0x0;
            public const nint team = 0x8;
            public const nint slot = 0xA;
        }





        public static class CLightComponent {
            public const nint __m_pChainEntity = 0x38;
            public const nint m_Color = 0x78;
            public const nint m_SecondaryColor = 0x7C;
            public const nint m_flBrightness = 0x80;
            public const nint m_flBrightnessScale = 0x84;
            public const nint m_flBrightnessMult = 0x88;
            public const nint m_flRange = 0x8C;
            public const nint m_flFalloff = 0x90;
            public const nint m_flAttenuation0 = 0x94;
            public const nint m_flAttenuation1 = 0x98;
            public const nint m_flAttenuation2 = 0x9C;
            public const nint m_flTheta = 0xA0;
            public const nint m_flPhi = 0xA4;
            public const nint m_hLightCookie = 0xA8;
            public const nint m_nCascades = 0xB0;
            public const nint m_nCastShadows = 0xB4;
            public const nint m_nShadowWidth = 0xB8;
            public const nint m_nShadowHeight = 0xBC;
            public const nint m_bRenderDiffuse = 0xC0;
            public const nint m_nRenderSpecular = 0xC4;
            public const nint m_bRenderTransmissive = 0xC8;
            public const nint m_flOrthoLightWidth = 0xCC;
            public const nint m_flOrthoLightHeight = 0xD0;
            public const nint m_nStyle = 0xD4;
            public const nint m_Pattern = 0xD8;
            public const nint m_nCascadeRenderStaticObjects = 0xE0;
            public const nint m_flShadowCascadeCrossFade = 0xE4;
            public const nint m_flShadowCascadeDistanceFade = 0xE8;
            public const nint m_flShadowCascadeDistance0 = 0xEC;
            public const nint m_flShadowCascadeDistance1 = 0xF0;
            public const nint m_flShadowCascadeDistance2 = 0xF4;
            public const nint m_flShadowCascadeDistance3 = 0xF8;
            public const nint m_nShadowCascadeResolution0 = 0xFC;
            public const nint m_nShadowCascadeResolution1 = 0x100;
            public const nint m_nShadowCascadeResolution2 = 0x104;
            public const nint m_nShadowCascadeResolution3 = 0x108;
            public const nint m_bUsesBakedShadowing = 0x10C;
            public const nint m_nShadowPriority = 0x110;
            public const nint m_nBakedShadowIndex = 0x114;
            public const nint m_nLightPathUniqueId = 0x118;
            public const nint m_nLightMapUniqueId = 0x11C;
            public const nint m_bRenderToCubemaps = 0x120;
            public const nint m_bAllowSSTGeneration = 0x121;
            public const nint m_nDirectLight = 0x124;
            public const nint m_nBounceLight = 0x128;
            public const nint m_flBounceScale = 0x12C;
            public const nint m_flFadeMinDist = 0x130;
            public const nint m_flFadeMaxDist = 0x134;
            public const nint m_flShadowFadeMinDist = 0x138;
            public const nint m_flShadowFadeMaxDist = 0x13C;
            public const nint m_bEnabled = 0x140;
            public const nint m_bFlicker = 0x141;
            public const nint m_bPrecomputedFieldsValid = 0x142;
            public const nint m_vPrecomputedBoundsMins = 0x144;
            public const nint m_vPrecomputedBoundsMaxs = 0x150;
            public const nint m_vPrecomputedOBBOrigin = 0x15C;
            public const nint m_vPrecomputedOBBAngles = 0x168;
            public const nint m_vPrecomputedOBBExtent = 0x174;
            public const nint m_flPrecomputedMaxRange = 0x180;
            public const nint m_nFogLightingMode = 0x184;
            public const nint m_flFogContributionStength = 0x188;
            public const nint m_flNearClipPlane = 0x18C;
            public const nint m_SkyColor = 0x190;
            public const nint m_flSkyIntensity = 0x194;
            public const nint m_SkyAmbientBounce = 0x198;
            public const nint m_bUseSecondaryColor = 0x19C;
            public const nint m_bMixedShadows = 0x19D;
            public const nint m_flLightStyleStartTime = 0x1A0;
            public const nint m_flCapsuleLength = 0x1A4;
            public const nint m_flMinRoughness = 0x1A8;
            public const nint m_bAmbientOcclusionProxyOverride = 0x1AC;
            public const nint m_hAmbientOcclusionProxyPosition0 = 0x1B0;
            public const nint m_hAmbientOcclusionProxyPosition1 = 0x1B4;
            public const nint m_hAmbientOcclusionProxyPosition2 = 0x1B8;
            public const nint m_hAmbientOcclusionProxyPosition3 = 0x1BC;
            public const nint m_flAmbientOcclusionProxyStrength0 = 0x1C0;
            public const nint m_flAmbientOcclusionProxyStrength1 = 0x1C4;
            public const nint m_flAmbientOcclusionProxyStrength2 = 0x1C8;
            public const nint m_flAmbientOcclusionProxyStrength3 = 0x1CC;
            public const nint m_flAmbientOcclusionProxyAmbientStrength = 0x1D0;
            public const nint m_flAmbientOcclusionProxyConeAngle0 = 0x1D4;
            public const nint m_flAmbientOcclusionProxyConeAngle1 = 0x1D8;
            public const nint m_flAmbientOcclusionProxyConeAngle2 = 0x1DC;
            public const nint m_flAmbientOcclusionProxyConeAngle3 = 0x1E0;
        }


        public static class C_DecoyGrenade {
        }


        public static class C_WaterBullet {
        }


        public static class CCSPlayer_ActionTrackingServices {
            public const nint m_hLastWeaponBeforeC4AutoSwitch = 0x48;
            public const nint m_bIsRescuing = 0x4C;
            public const nint m_weaponPurchasesThisMatch = 0x50;
            public const nint m_weaponPurchasesThisRound = 0xC0;
            public const nint m_weaponCarryOverIntoThisRound = 0x130;
        }


        public static class CBrokenGlassTrap {
        }


        public static class C_EnvCubemap {
            public const nint m_Entity_hCubemapTexture = 0x680;
            public const nint m_Entity_bCustomCubemapTexture = 0x688;
            public const nint m_Entity_flInfluenceRadius = 0x68C;
            public const nint m_Entity_vBoxProjectMins = 0x690;
            public const nint m_Entity_vBoxProjectMaxs = 0x69C;
            public const nint m_Entity_bMoveable = 0x6A8;
            public const nint m_Entity_nHandshake = 0x6AC;
            public const nint m_Entity_nEnvCubeMapArrayIndex = 0x6B0;
            public const nint m_Entity_nPriority = 0x6B4;
            public const nint m_Entity_flEdgeFadeDist = 0x6B8;
            public const nint m_Entity_vEdgeFadeDists = 0x6BC;
            public const nint m_Entity_flDiffuseScale = 0x6C8;
            public const nint m_Entity_bStartDisabled = 0x6CC;
            public const nint m_Entity_bDefaultEnvMap = 0x6CD;
            public const nint m_Entity_bDefaultSpecEnvMap = 0x6CE;
            public const nint m_Entity_bIndoorCubeMap = 0x6CF;
            public const nint m_Entity_bCopyDiffuseFromDefaultCubemap = 0x6D0;
            public const nint m_Entity_bEnabled = 0x6E0;
        }


        public static class CCSObserver_MovementServices {
        }





        public static class CBodyComponent {
            public const nint m_pSceneNode = 0x8;
            public const nint __m_pChainEntity = 0x48;
        }





        public static class CPulseCell_Inflow_Method {
            public const nint m_MethodName = 0x80;
            public const nint m_Description = 0x90;
            public const nint m_bIsPublic = 0x98;
            public const nint m_Args = 0xA0;
            public const nint m_ReturnValues = 0xB0;
        }


        public static class C_BaseCombatCharacter {
            public const nint m_hMyWearables = 0x1268;
            public const nint m_leftFootAttachment = 0x1280;
            public const nint m_rightFootAttachment = 0x1281;
            public const nint m_nWaterWakeMode = 0x1284;
            public const nint m_flWaterWorldZ = 0x1288;
            public const nint m_flWaterNextTraceTime = 0x128C;
        }





        public static class CGlowProperty {
            public const nint m_fGlowColor = 0x8;
            public const nint m_iGlowType = 0x30;
            public const nint m_iGlowTeam = 0x34;
            public const nint m_nGlowRange = 0x38;
            public const nint m_nGlowRangeMin = 0x3C;
            public const nint m_glowColorOverride = 0x40;
            public const nint m_bFlashing = 0x44;
            public const nint m_flGlowTime = 0x48;
            public const nint m_flGlowStartTime = 0x4C;
            public const nint m_bEligibleForScreenHighlight = 0x50;
            public const nint m_bGlowing = 0x51;
        }


        public static class C_PointClientUIDialog {
            public const nint m_hActivator = 0x10C8;
            public const nint m_bStartEnabled = 0x10CC;
        }


        public static class C_SoundEventMultiPointEntity {
        }





        public static class CPulseCell_BaseValue {
        }


        public static class C_WeaponHKP2000 {
        }


        public static class C_FootstepControl {
            public const nint m_source = 0x1180;
            public const nint m_destination = 0x1188;
        }


        public static class CCitadelSoundOpvarSetOBB {
            public const nint m_iszStackName = 0x618;
            public const nint m_iszOperatorName = 0x620;
            public const nint m_iszOpvarName = 0x628;
            public const nint m_vDistanceInnerMins = 0x630;
            public const nint m_vDistanceInnerMaxs = 0x63C;
            public const nint m_vDistanceOuterMins = 0x648;
            public const nint m_vDistanceOuterMaxs = 0x654;
            public const nint m_nAABBDirection = 0x660;
        }


        public static class C_CSGO_EndOfMatchLineupStart {
        }


        public static class CPlayer_WaterServices {
        }








        public static class CPulseCell_BooleanSwitchState {
            public const nint m_Condition = 0xD8;
            public const nint m_WhenTrue = 0x168;
            public const nint m_WhenFalse = 0x1B0;
        }


        public static class CDamageRecord {
            public const nint m_PlayerDamager = 0x30;
            public const nint m_PlayerRecipient = 0x34;
            public const nint m_hPlayerControllerDamager = 0x38;
            public const nint m_hPlayerControllerRecipient = 0x3C;
            public const nint m_szPlayerDamagerName = 0x40;
            public const nint m_szPlayerRecipientName = 0x48;
            public const nint m_DamagerXuid = 0x50;
            public const nint m_RecipientXuid = 0x58;
            public const nint m_flBulletsDamage = 0x60;
            public const nint m_flDamage = 0x64;
            public const nint m_flActualHealthRemoved = 0x68;
            public const nint m_iNumHits = 0x6C;
            public const nint m_iLastBulletUpdate = 0x70;
            public const nint m_bIsOtherEnemy = 0x74;
            public const nint m_killType = 0x75;
        }





        public static class VPhysicsCollisionAttribute_t {
            public const nint m_nInteractsAs = 0x8;
            public const nint m_nInteractsWith = 0x10;
            public const nint m_nInteractsExclude = 0x18;
            public const nint m_nEntityId = 0x20;
            public const nint m_nOwnerId = 0x24;
            public const nint m_nHierarchyId = 0x28;
            public const nint m_nDetailLayerMask = 0x2A;
            public const nint m_nDetailLayerMaskType = 0x2C;
            public const nint m_nTargetDetailLayer = 0x2D;
            public const nint m_nCollisionGroup = 0x2E;
            public const nint m_nCollisionFunctionMask = 0x2F;
        }


        public static class C_DynamicPropAlias_dynamic_prop {
        }


        public static class CEnvSoundscapeProxyAlias_snd_soundscape_proxy {
        }


        public static class C_OmniLight {
            public const nint m_flInnerAngle = 0x13A8;
            public const nint m_flOuterAngle = 0x13AC;
            public const nint m_bShowLight = 0x13B0;
        }


        public static class C_SceneEntity {
            public const nint m_bIsPlayingBack = 0x608;
            public const nint m_bPaused = 0x609;
            public const nint m_bMultiplayer = 0x60A;
            public const nint m_bAutogenerated = 0x60B;
            public const nint m_bAllRequirementsComplete = 0x60C;
            public const nint m_flForceClientTime = 0x610;
            public const nint m_nSceneStringIndex = 0x614;
            public const nint m_bClientOnly = 0x616;
            public const nint m_hOwner = 0x618;
            public const nint m_hActorList = 0x620;
            public const nint m_bWasPlaying = 0x638;
            public const nint m_QueuedEvents = 0x648;
            public const nint m_flCurrentTime = 0x660;
        }





        public static class CPulseCell_Inflow_Yield {
            public const nint m_UnyieldResume = 0xD8;
        }


        public static class C_NametagModule {
            public const nint m_strNametagString = 0x1270;
        }


        public static class C_EconEntity {
            public const nint m_flFlexDelayTime = 0x1278;
            public const nint m_flFlexDelayedWeight = 0x1280;
            public const nint m_bAttributesInitialized = 0x1288;
            public const nint m_AttributeManager = 0x1290;
            public const nint m_OriginalOwnerXuidLow = 0x18A0;
            public const nint m_OriginalOwnerXuidHigh = 0x18A4;
            public const nint m_nFallbackPaintKit = 0x18A8;
            public const nint m_nFallbackSeed = 0x18AC;
            public const nint m_flFallbackWear = 0x18B0;
            public const nint m_nFallbackStatTrak = 0x18B4;
            public const nint m_bClientside = 0x18B8;
            public const nint m_bParticleSystemsCreated = 0x18B9;
            public const nint m_vecAttachedParticles = 0x18C0;
            public const nint m_hViewmodelAttachment = 0x18D8;
            public const nint m_iOldTeam = 0x18DC;
            public const nint m_bAttachmentDirty = 0x18E0;
            public const nint m_nUnloadedModelIndex = 0x18E4;
            public const nint m_iNumOwnerValidationRetries = 0x18E8;
            public const nint m_hOldProvidee = 0x18F8;
            public const nint m_vecAttachedModels = 0x1900;
        }


        public static class CPlayer_UseServices {
        }


        public static class C_PointValueRemapper {
            public const nint m_bDisabled = 0x600;
            public const nint m_bDisabledOld = 0x601;
            public const nint m_bUpdateOnClient = 0x602;
            public const nint m_nInputType = 0x604;
            public const nint m_hRemapLineStart = 0x608;
            public const nint m_hRemapLineEnd = 0x60C;
            public const nint m_flMaximumChangePerSecond = 0x610;
            public const nint m_flDisengageDistance = 0x614;
            public const nint m_flEngageDistance = 0x618;
            public const nint m_bRequiresUseKey = 0x61C;
            public const nint m_nOutputType = 0x620;
            public const nint m_hOutputEntities = 0x628;
            public const nint m_nHapticsType = 0x640;
            public const nint m_nMomentumType = 0x644;
            public const nint m_flMomentumModifier = 0x648;
            public const nint m_flSnapValue = 0x64C;
            public const nint m_flCurrentMomentum = 0x650;
            public const nint m_nRatchetType = 0x654;
            public const nint m_flRatchetOffset = 0x658;
            public const nint m_flInputOffset = 0x65C;
            public const nint m_bEngaged = 0x660;
            public const nint m_bFirstUpdate = 0x661;
            public const nint m_flPreviousValue = 0x664;
            public const nint m_flPreviousUpdateTickTime = 0x668;
            public const nint m_vecPreviousTestPoint = 0x66C;
        }





        public static class CGameSceneNodeHandle {
            public const nint m_hOwner = 0x8;
            public const nint m_name = 0xC;
        }


        public static class CPulseCell_Unknown {
            public const nint m_UnknownKeys = 0x48;
        }


        public static class C_WeaponMP7 {
        }


        public static class CSPerRoundStats_t {
            public const nint m_iKills = 0x30;
            public const nint m_iDeaths = 0x34;
            public const nint m_iAssists = 0x38;
            public const nint m_iDamage = 0x3C;
            public const nint m_iEquipmentValue = 0x40;
            public const nint m_iMoneySaved = 0x44;
            public const nint m_iKillReward = 0x48;
            public const nint m_iLiveTime = 0x4C;
            public const nint m_iHeadShotKills = 0x50;
            public const nint m_iObjective = 0x54;
            public const nint m_iCashEarned = 0x58;
            public const nint m_iUtilityDamage = 0x5C;
            public const nint m_iEnemiesFlashed = 0x60;
        }





        public static class CPulseCell_Outflow_CycleRandom {
            public const nint m_Outputs = 0x48;
        }





        public static class CPulseCell_Step_PublicOutput {
            public const nint m_OutputIndex = 0x48;
        }


        public static class C_CS2HudModelBase {
        }


        public static class C_CSGameRules {
            public const nint m_bFreezePeriod = 0x40;
            public const nint m_bWarmupPeriod = 0x41;
            public const nint m_fWarmupPeriodEnd = 0x44;
            public const nint m_fWarmupPeriodStart = 0x48;
            public const nint m_bTerroristTimeOutActive = 0x4C;
            public const nint m_bCTTimeOutActive = 0x4D;
            public const nint m_flTerroristTimeOutRemaining = 0x50;
            public const nint m_flCTTimeOutRemaining = 0x54;
            public const nint m_nTerroristTimeOuts = 0x58;
            public const nint m_nCTTimeOuts = 0x5C;
            public const nint m_bTechnicalTimeOut = 0x60;
            public const nint m_bMatchWaitingForResume = 0x61;
            public const nint m_iFreezeTime = 0x64;
            public const nint m_iRoundTime = 0x68;
            public const nint m_fMatchStartTime = 0x6C;
            public const nint m_fRoundStartTime = 0x70;
            public const nint m_flRestartRoundTime = 0x74;
            public const nint m_bGameRestart = 0x78;
            public const nint m_flGameStartTime = 0x7C;
            public const nint m_timeUntilNextPhaseStarts = 0x80;
            public const nint m_gamePhase = 0x84;
            public const nint m_totalRoundsPlayed = 0x88;
            public const nint m_nRoundsPlayedThisPhase = 0x8C;
            public const nint m_nOvertimePlaying = 0x90;
            public const nint m_iHostagesRemaining = 0x94;
            public const nint m_bAnyHostageReached = 0x98;
            public const nint m_bMapHasBombTarget = 0x99;
            public const nint m_bMapHasRescueZone = 0x9A;
            public const nint m_bMapHasBuyZone = 0x9B;
            public const nint m_bIsQueuedMatchmaking = 0x9C;
            public const nint m_nQueuedMatchmakingMode = 0xA0;
            public const nint m_bIsValveDS = 0xA4;
            public const nint m_bLogoMap = 0xA5;
            public const nint m_bPlayAllStepSoundsOnServer = 0xA6;
            public const nint m_iSpectatorSlotCount = 0xA8;
            public const nint m_MatchDevice = 0xAC;
            public const nint m_bHasMatchStarted = 0xB0;
            public const nint m_nNextMapInMapgroup = 0xB4;
            public const nint m_szTournamentEventName = 0xB8;
            public const nint m_szTournamentEventStage = 0x2B8;
            public const nint m_szMatchStatTxt = 0x4B8;
            public const nint m_szTournamentPredictionsTxt = 0x6B8;
            public const nint m_nTournamentPredictionsPct = 0x8B8;
            public const nint m_flCMMItemDropRevealStartTime = 0x8BC;
            public const nint m_flCMMItemDropRevealEndTime = 0x8C0;
            public const nint m_bIsDroppingItems = 0x8C4;
            public const nint m_bIsQuestEligible = 0x8C5;
            public const nint m_bIsHltvActive = 0x8C6;
            public const nint m_bBombPlanted = 0x8C7;
            public const nint m_arrProhibitedItemIndices = 0x8C8;
            public const nint m_arrTournamentActiveCasterAccounts = 0x990;
            public const nint m_numBestOfMaps = 0x9A0;
            public const nint m_nHalloweenMaskListSeed = 0x9A4;
            public const nint m_bBombDropped = 0x9A8;
            public const nint m_iRoundWinStatus = 0x9AC;
            public const nint m_eRoundWinReason = 0x9B0;
            public const nint m_bTCantBuy = 0x9B4;
            public const nint m_bCTCantBuy = 0x9B5;
            public const nint m_iMatchStats_RoundResults = 0x9B8;
            public const nint m_iMatchStats_PlayersAlive_CT = 0xA30;
            public const nint m_iMatchStats_PlayersAlive_T = 0xAA8;
            public const nint m_TeamRespawnWaveTimes = 0xB20;
            public const nint m_nActiveMutators = 0xBA0;
            public const nint m_flNextRespawnWave = 0xBA4;
            public const nint m_vMinimapMins = 0xC24;
            public const nint m_vMinimapMaxs = 0xC30;
            public const nint m_MinimapVerticalSectionHeights = 0xC3C;
            public const nint m_ullLocalMatchID = 0xC60;
            public const nint m_nEndMatchMapGroupVoteTypes = 0xC68;
            public const nint m_nEndMatchMapGroupVoteOptions = 0xC90;
            public const nint m_nEndMatchMapVoteWinner = 0xCB8;
            public const nint m_iNumConsecutiveCTLoses = 0xCBC;
            public const nint m_iNumConsecutiveTerroristLoses = 0xCC0;
            public const nint m_nMatchAbortedEarlyReason = 0xD80;
            public const nint m_bHasTriggeredRoundStartMusic = 0xD84;
            public const nint m_bSwitchingTeamsAtRoundReset = 0xD85;
            public const nint m_pGameModeRules = 0xDA0;
            public const nint m_RetakeRules = 0xDA8;
            public const nint m_nMatchEndCount = 0xF00;
            public const nint m_nTTeamIntroVariant = 0xF04;
            public const nint m_nCTTeamIntroVariant = 0xF08;
            public const nint m_bTeamIntroPeriod = 0xF0C;
            public const nint m_iRoundEndWinnerTeam = 0xF10;
            public const nint m_eRoundEndReason = 0xF14;
            public const nint m_bRoundEndShowTimerDefend = 0xF18;
            public const nint m_iRoundEndTimerTime = 0xF1C;
            public const nint m_sRoundEndFunFactToken = 0xF20;
            public const nint m_iRoundEndFunFactPlayerSlot = 0xF28;
            public const nint m_iRoundEndFunFactData1 = 0xF2C;
            public const nint m_iRoundEndFunFactData2 = 0xF30;
            public const nint m_iRoundEndFunFactData3 = 0xF34;
            public const nint m_sRoundEndMessage = 0xF38;
            public const nint m_iRoundEndPlayerCount = 0xF40;
            public const nint m_bRoundEndNoMusic = 0xF44;
            public const nint m_iRoundEndLegacy = 0xF48;
            public const nint m_nRoundEndCount = 0xF4C;
            public const nint m_iRoundStartRoundNumber = 0xF50;
            public const nint m_nRoundStartCount = 0xF54;
            public const nint m_flLastPerfSampleTime = 0x4F60;
        }


        public static class CGrenadeTracer {
            public const nint m_flTracerDuration = 0x10B0;
            public const nint m_nType = 0x10B4;
        }


        public static class CCSGameModeRules_Noop {
        }





        public static class CPulse_BlackboardReference {
            public const nint m_hBlackboardResource = 0x0;
            public const nint m_BlackboardResource = 0x8;
            public const nint m_nNodeID = 0x18;
            public const nint m_NodeName = 0x20;
        }


        public static class C_BaseCSGrenadeProjectile {
            public const nint m_vInitialPosition = 0x12B0;
            public const nint m_vInitialVelocity = 0x12BC;
            public const nint m_nBounces = 0x12C8;
            public const nint m_nExplodeEffectIndex = 0x12D0;
            public const nint m_nExplodeEffectTickBegin = 0x12D8;
            public const nint m_vecExplodeEffectOrigin = 0x12DC;
            public const nint m_flSpawnTime = 0x12E8;
            public const nint vecLastTrailLinePos = 0x12EC;
            public const nint flNextTrailLineTime = 0x12F8;
            public const nint m_bExplodeEffectBegan = 0x12FC;
            public const nint m_bCanCreateGrenadeTrail = 0x12FD;
            public const nint m_nSnapshotTrajectoryEffectIndex = 0x1300;
            public const nint m_hSnapshotTrajectoryParticleSnapshot = 0x1308;
            public const nint m_arrTrajectoryTrailPoints = 0x1310;
            public const nint m_arrTrajectoryTrailPointCreationTimes = 0x1328;
            public const nint m_flTrajectoryTrailEffectCreationTime = 0x1340;
        }


        public static class CCSGO_RushIntroCounterTerroristPosition {
        }





        public static class CPulseCell_ReturnValues {
        }


        public static class C_GradientFog {
            public const nint m_hGradientFogTexture = 0x600;
            public const nint m_flFogStartDistance = 0x608;
            public const nint m_flFogEndDistance = 0x60C;
            public const nint m_bHeightFogEnabled = 0x610;
            public const nint m_flFogStartHeight = 0x614;
            public const nint m_flFogEndHeight = 0x618;
            public const nint m_flFarZ = 0x61C;
            public const nint m_flFogMaxOpacity = 0x620;
            public const nint m_flFogFalloffExponent = 0x624;
            public const nint m_flFogVerticalExponent = 0x628;
            public const nint m_fogColor = 0x62C;
            public const nint m_flFogStrength = 0x630;
            public const nint m_flFadeTime = 0x634;
            public const nint m_bStartDisabled = 0x638;
            public const nint m_bIsEnabled = 0x639;
            public const nint m_bGradientFogNeedsTextures = 0x63A;
        }


        public static class CCSPlayerController_InGameMoneyServices {
            public const nint m_iAccount = 0x40;
            public const nint m_iStartAccount = 0x44;
            public const nint m_iTotalCashSpent = 0x48;
            public const nint m_iCashSpentThisRound = 0x4C;
        }


        public static class CCSPlayer_AimPunchServices {
            public const nint m_predictableBaseTick = 0x48;
            public const nint m_predictableBaseTickInterpAmount = 0x4C;
            public const nint m_predictableBaseAngle = 0x50;
            public const nint m_predictableBaseAngleVel = 0x5C;
            public const nint m_unpredictableBaseTick = 0xA0;
            public const nint m_unpredictableBaseAngle = 0xA4;
        }


        public static class C_HEGrenadeProjectile {
        }


        public static class CFilterModel {
            public const nint m_iFilterModel = 0x638;
        }


        public static class C_SoundAreaEntityOrientedBox {
            public const nint m_vMin = 0x628;
            public const nint m_vMax = 0x634;
        }


        public static class C_SoundOpvarSetPointEntity {
        }


        public static class CPulseGameBlackboard {
            public const nint m_strGraphName = 0x608;
            public const nint m_strStateBlob = 0x610;
        }





        public static class CChoreoComponent {
            public const nint __m_pChainEntity = 0x8;
            public const nint m_hOwner = 0x30;
            public const nint m_nExernalChoreoGraphCount = 0x34;
            public const nint m_sActiveExternalChoreoGraphSlotID = 0x38;
            public const nint m_nNextSceneEventId = 0x70;
            public const nint m_flAllowResponsesEndTime = 0x74;
        }








        public static class CPulseCell_Value_RandomInt {
        }


        public static class C_CSWeaponBaseShotgun {
        }


        public static class C_RagdollPropAttached {
            public const nint m_boneIndexAttached = 0x12F0;
            public const nint m_ragdollAttachedObjectIndex = 0x12F4;
            public const nint m_attachmentPointBoneSpace = 0x12F8;
            public const nint m_attachmentPointRagdollSpace = 0x1304;
            public const nint m_vecOffset = 0x1310;
            public const nint m_parentTime = 0x131C;
            public const nint m_bHasParent = 0x1320;
        }


        public static class C_ModelPointEntity {
        }


        public static class C_CSGO_PreviewPlayer {
            public const nint m_animgraphCharacterModeString = 0x3750;
            public const nint m_flInitialModelScale = 0x3758;
        }


        public static class C_RectLight {
            public const nint m_bShowLight = 0x13A8;
        }


        public static class CCSRadarElement {
            public const nint m_nElementType = 0x618;
            public const nint m_nElementColor = 0x61C;
            public const nint m_nTeamFilter = 0x620;
        }


        public static class CPathSimple {
            public const nint m_CPathQueryComponent = 0x610;
            public const nint m_pathString = 0x700;
            public const nint m_bClosedLoop = 0x708;
        }


        public static class C_FuncTrackTrain {
            public const nint m_nLongAxis = 0x1098;
            public const nint m_flRadius = 0x109C;
            public const nint m_flLineLength = 0x10A0;
        }


        public static class C_EconWearable {
            public const nint m_nForceSkin = 0x1918;
            public const nint m_bAlwaysAllow = 0x191C;
        }


        public static class C_EnvDecal {
            public const nint m_hDecalMaterial = 0x1098;
            public const nint m_flWidth = 0x10A0;
            public const nint m_flHeight = 0x10A4;
            public const nint m_flDepth = 0x10A8;
            public const nint m_nRenderOrder = 0x10AC;
            public const nint m_bProjectOnWorld = 0x10B0;
            public const nint m_bProjectOnCharacters = 0x10B1;
            public const nint m_bProjectOnWater = 0x10B2;
            public const nint m_flDepthSortBias = 0x10B4;
        }


        public static class EntitySpottedState_t {
            public const nint m_bSpotted = 0x8;
            public const nint m_bSpottedByMask = 0xC;
        }





        public static class fogparams_t {
            public const nint dirPrimary = 0x8;
            public const nint colorPrimary = 0x14;
            public const nint colorSecondary = 0x18;
            public const nint colorPrimaryLerpTo = 0x1C;
            public const nint colorSecondaryLerpTo = 0x20;
            public const nint start = 0x24;
            public const nint end = 0x28;
            public const nint farz = 0x2C;
            public const nint maxdensity = 0x30;
            public const nint exponent = 0x34;
            public const nint HDRColorScale = 0x38;
            public const nint skyboxFogFactor = 0x3C;
            public const nint skyboxFogFactorLerpTo = 0x40;
            public const nint startLerpTo = 0x44;
            public const nint endLerpTo = 0x48;
            public const nint maxdensityLerpTo = 0x4C;
            public const nint lerptime = 0x50;
            public const nint duration = 0x54;
            public const nint blendtobackground = 0x58;
            public const nint scattering = 0x5C;
            public const nint locallightscale = 0x60;
            public const nint enable = 0x64;
            public const nint blend = 0x65;
            public const nint m_bPadding2 = 0x66;
            public const nint m_bPadding = 0x67;
        }


        public static class C_WeaponM4A1 {
        }


        public static class C_Item {
            public const nint m_pReticleHintTextName = 0x1918;
        }


        public static class C_CSPetPlacement {
        }


        public static class C_Beam {
            public const nint m_flFrameRate = 0x1098;
            public const nint m_flHDRColorScale = 0x109C;
            public const nint m_flFireTime = 0x10A0;
            public const nint m_flDamage = 0x10A4;
            public const nint m_nNumBeamEnts = 0x10A8;
            public const nint m_queryHandleHalo = 0x10AC;
            public const nint m_hBaseMaterial = 0x10D0;
            public const nint m_nHaloIndex = 0x10D8;
            public const nint m_nBeamType = 0x10E0;
            public const nint m_nBeamFlags = 0x10E4;
            public const nint m_hAttachEntity = 0x10E8;
            public const nint m_nAttachIndex = 0x1110;
            public const nint m_fWidth = 0x111C;
            public const nint m_fEndWidth = 0x1120;
            public const nint m_fFadeLength = 0x1124;
            public const nint m_fHaloScale = 0x1128;
            public const nint m_fAmplitude = 0x112C;
            public const nint m_fStartFrame = 0x1130;
            public const nint m_fSpeed = 0x1134;
            public const nint m_flFrame = 0x1138;
            public const nint m_bTurnedOff = 0x113C;
            public const nint m_vecEndPos = 0x1140;
            public const nint m_hEndEntity = 0x114C;
        }


        public static class C_EnvLightProbeVolume {
            public const nint m_Entity_hLightProbeTexture_AmbientCube = 0x698;
            public const nint m_Entity_hLightProbeTexture_SDF = 0x6A0;
            public const nint m_Entity_hLightProbeTexture_SH2_DC = 0x6A8;
            public const nint m_Entity_hLightProbeTexture_SH2_L1 = 0x6B0;
            public const nint m_Entity_hLightProbeDirectLightIndicesTexture = 0x6B8;
            public const nint m_Entity_hLightProbeDirectLightScalarsTexture = 0x6C0;
            public const nint m_Entity_hLightProbeDirectLightShadowsTexture = 0x6C8;
            public const nint m_Entity_vBoxMins = 0x6D0;
            public const nint m_Entity_vBoxMaxs = 0x6DC;
            public const nint m_Entity_bMoveable = 0x6E8;
            public const nint m_Entity_nHandshake = 0x6EC;
            public const nint m_Entity_nPriority = 0x6F0;
            public const nint m_Entity_bStartDisabled = 0x6F4;
            public const nint m_Entity_nLightProbeSizeX = 0x6F8;
            public const nint m_Entity_nLightProbeSizeY = 0x6FC;
            public const nint m_Entity_nLightProbeSizeZ = 0x700;
            public const nint m_Entity_nLightProbeAtlasX = 0x704;
            public const nint m_Entity_nLightProbeAtlasY = 0x708;
            public const nint m_Entity_nLightProbeAtlasZ = 0x70C;
            public const nint m_Entity_bEnabled = 0x719;
        }







        public static class CExplosionTypeData {
            public const nint m_SoundName = 0x0;
            public const nint m_ParticleEffect = 0x10;
            public const nint m_bIsIncindiary = 0xF0;
            public const nint m_bHasForces = 0xF1;
            public const nint m_DecalType = 0xF8;
        }


        public static class C_FuncConveyor {
            public const nint m_vecMoveDirEntitySpace = 0x10A0;
            public const nint m_flTargetSpeed = 0x10AC;
            public const nint m_nTransitionStartTick = 0x10B0;
            public const nint m_nTransitionDurationTicks = 0x10B4;
            public const nint m_flTransitionStartSpeed = 0x10B8;
            public const nint m_flFrictionScale = 0x10BC;
            public const nint m_hConveyorModels = 0x10C0;
            public const nint m_flCurrentConveyorOffset = 0x10D8;
            public const nint m_flCurrentConveyorSpeed = 0x10DC;
        }


        public static class CCSPlayer_WeaponServices {
            public const nint m_flNextAttack = 0xD0;
            public const nint m_nOldTotalShootPositionHistoryCount = 0xD4;
            public const nint m_nOldTotalInputHistoryCount = 0x370;
            public const nint m_networkAnimTiming = 0x15C0;
            public const nint m_bBlockInspectUntilNextGraphUpdate = 0x15D8;
        }


        public static class C_PhysMagnet {
            public const nint m_aAttachedObjectsFromServer = 0x1268;
            public const nint m_aAttachedObjects = 0x1280;
        }


        public static class CEnvSoundscapeTriggerableAlias_snd_soundscape_triggerable {
        }


        public static class C_Breakable {
        }


        public static class C_PlantedC4 {
            public const nint m_bBombTicking = 0x1288;
            public const nint m_nBombSite = 0x128C;
            public const nint m_nSourceSoundscapeHash = 0x1290;
            public const nint m_entitySpottedState = 0x1298;
            public const nint m_flNextGlow = 0x12B0;
            public const nint m_flNextBeep = 0x12B4;
            public const nint m_flC4Blow = 0x12B8;
            public const nint m_bCannotBeDefused = 0x12BC;
            public const nint m_bHasExploded = 0x12BD;
            public const nint m_flTimerLength = 0x12C0;
            public const nint m_bBeingDefused = 0x12C4;
            public const nint m_bTriggerWarning = 0x12C8;
            public const nint m_bExplodeWarning = 0x12CC;
            public const nint m_bC4Activated = 0x12D0;
            public const nint m_bTenSecWarning = 0x12D1;
            public const nint m_flDefuseLength = 0x12D4;
            public const nint m_flDefuseCountDown = 0x12D8;
            public const nint m_bBombDefused = 0x12DC;
            public const nint m_hBombDefuser = 0x12E0;
            public const nint m_AttributeManager = 0x12E8;
            public const nint m_hDefuserMultimeter = 0x18F8;
            public const nint m_flNextRadarFlashTime = 0x18FC;
            public const nint m_bRadarFlash = 0x1900;
            public const nint m_pBombDefuser = 0x1904;
            public const nint m_fLastDefuseTime = 0x1908;
            public const nint m_pPredictionOwner = 0x1910;
            public const nint m_vecC4ExplodeSpectatePos = 0x1918;
            public const nint m_vecC4ExplodeSpectateAng = 0x1924;
            public const nint m_flC4ExplodeSpectateDuration = 0x1930;
        }


        public static class CCSCustomHudLayoutState {
            public const nint m_playerSlot = 0x30;
            public const nint m_bInputCaptureEnabled = 0x34;
            public const nint m_vecHasClasses = 0x38;
            public const nint m_vecDialogVariableStrings = 0x50;
        }


        public static class CCSGO_WingmanIntroCharacterPosition {
        }


        public static class CFilterName {
            public const nint m_iFilterName = 0x638;
        }


        public static class C_RagdollProp {
            public const nint m_ragEnabled = 0x1268;
            public const nint m_ragPos = 0x1280;
            public const nint m_ragAngles = 0x1298;
            public const nint m_flBlendWeight = 0x12B0;
            public const nint m_hRagdollSource = 0x12B4;
            public const nint m_iEyeAttachment = 0x12B8;
            public const nint m_flBlendWeightCurrent = 0x12BC;
            public const nint m_parentPhysicsBoneIndices = 0x12C0;
            public const nint m_worldSpaceBoneComputationOrder = 0x12D8;
        }





        public static class CPulse_CallInfo {
            public const nint m_PortName = 0x0;
            public const nint m_nEditorNodeID = 0x10;
            public const nint m_RegisterMap = 0x18;
            public const nint m_CallMethodID = 0x48;
            public const nint m_nSrcChunk = 0x4C;
            public const nint m_nSrcInstruction = 0x50;
            public const nint m_nBreakDestChunk = 0x54;
            public const nint m_nBreakDestInstruction = 0x58;
        }


        public static class C_MapPreviewParticleSystem {
        }


        public static class CBaseAnimGraph {
            public const nint m_graphControllerManager = 0x1098;
            public const nint m_pMainGraphController = 0x1130;
            public const nint m_bInitiallyPopulateInterpHistory = 0x1138;
            public const nint m_bSuppressAnimEventSounds = 0x113A;
            public const nint m_OnLayerCycleUpdated = 0x1140;
            public const nint m_OnExternalChoreoGraphChanged = 0x1160;
            public const nint m_bAnimGraphUpdateEnabled = 0x1180;
            public const nint m_bAnimationUpdateScheduled = 0x1181;
            public const nint m_vecForce = 0x1184;
            public const nint m_nForceBone = 0x1190;
            public const nint m_pClientsideRagdoll = 0x1198;
            public const nint m_bBuiltRagdoll = 0x11A0;
            public const nint m_pRagdollControl = 0x11B0;
            public const nint m_RagdollPose = 0x11B8;
            public const nint m_bRagdollEnabled = 0x1200;
            public const nint m_bRagdollClientSide = 0x1201;
            public const nint m_bShouldUpdateTransformations = 0x1202;
            public const nint m_bHasAnimatedMaterialAttributes = 0x1210;
        }





        public static class CPulseCell_InlineNodeSkipSelector {
            public const nint m_nFlowNodeID = 0x48;
            public const nint m_bAnd = 0x4C;
            public const nint m_PassOutflow = 0x50;
            public const nint m_FailOutflow = 0x68;
        }


        public static class C_LightEntity {
            public const nint m_CLightComponent = 0x1098;
        }


        public static class C_WeaponM249 {
        }


        public static class C_LocalTempEntity {
            public const nint flags = 0x1268;
            public const nint die = 0x126C;
            public const nint m_flFrameMax = 0x1270;
            public const nint x = 0x1274;
            public const nint y = 0x1278;
            public const nint fadeSpeed = 0x127C;
            public const nint bounceFactor = 0x1280;
            public const nint hitSound = 0x1284;
            public const nint priority = 0x1288;
            public const nint tentOffset = 0x128C;
            public const nint m_vecTempEntAngVelocity = 0x1298;
            public const nint tempent_renderamt = 0x12A4;
            public const nint m_vecNormal = 0x12A8;
            public const nint m_flSpriteScale = 0x12B4;
            public const nint m_nFlickerFrame = 0x12B8;
            public const nint m_flFrameRate = 0x12BC;
            public const nint m_flFrame = 0x12C0;
            public const nint m_pszImpactEffect = 0x12C8;
            public const nint m_pszParticleEffect = 0x12D0;
            public const nint m_bParticleCollision = 0x12D8;
            public const nint m_iLastCollisionFrame = 0x12DC;
            public const nint m_vLastCollisionOrigin = 0x12E0;
            public const nint m_vecTempEntVelocity = 0x12EC;
            public const nint m_vecPrevAbsOrigin = 0x12F8;
            public const nint m_vecTempEntAcceleration = 0x1304;
        }


        public static class C_WeaponTaser {
            public const nint m_fFireTime = 0x1F90;
            public const nint m_nLastAttackTick = 0x1F94;
        }


        public static class C_PointEntity {
        }


        public static class C_SingleplayRules {
        }


        public static class CLogicalEntity {
        }


        public static class C_PrecipitationBlocker {
        }


        public static class C_CSGO_CounterTerroristTeamIntroCamera {
        }


        public static class C_SoundOpvarSetPathCornerEntity {
        }


        public static class CPlayer_WeaponServices {
            public const nint m_hMyWeapons = 0x48;
            public const nint m_hActiveWeapon = 0x60;
            public const nint m_hLastWeapon = 0x64;
            public const nint m_iAmmo = 0x68;
        }


        public static class C_WeaponNegev {
        }


        public static class C_WeaponFiveSeven {
        }


        public static class C_WeaponSawedoff {
        }


        public static class C_TriggerVolume {
        }







        public static class CPulseCell_LimitCount {
            public const nint m_nLimitCount = 0x48;
        }





        public static class CPulseCell_Step_CallExternalMethod {
            public const nint m_MethodName = 0xD8;
            public const nint m_nBlackboardIndex = 0xE8;
            public const nint m_ExpectedArgs = 0xF0;
            public const nint m_nAsyncCallMode = 0x100;
            public const nint m_OnFinished = 0x108;
        }


        public static class C_WeaponMP9 {
        }


        public static class C_DynamicPropAlias_prop_dynamic_override {
        }


        public static class CEnvSoundscapeTriggerable {
        }


        public static class C_PlayerPing {
            public const nint m_hPlayer = 0x630;
            public const nint m_hPingedEntity = 0x634;
            public const nint m_iType = 0x638;
            public const nint m_bUrgent = 0x63C;
            public const nint m_szPlaceName = 0x63D;
        }


        public static class C_AK47 {
        }


        public static class C_CSGO_MapPreviewCameraPathNode {
            public const nint m_szParentPathUniqueID = 0x600;
            public const nint m_nPathIndex = 0x608;
            public const nint m_vInTangentLocal = 0x60C;
            public const nint m_vOutTangentLocal = 0x618;
            public const nint m_flFOV = 0x624;
            public const nint m_flCameraSpeed = 0x628;
            public const nint m_flEaseIn = 0x62C;
            public const nint m_flEaseOut = 0x630;
            public const nint m_vInTangentWorld = 0x634;
            public const nint m_vOutTangentWorld = 0x640;
        }


        public static class C_CSPlayerResource {
            public const nint m_bHostageAlive = 0x600;
            public const nint m_isHostageFollowingSomeone = 0x60C;
            public const nint m_iHostageEntityIDs = 0x618;
            public const nint m_bombsiteCenterA = 0x648;
            public const nint m_bombsiteCenterB = 0x654;
            public const nint m_hostageRescueX = 0x660;
            public const nint m_hostageRescueY = 0x670;
            public const nint m_hostageRescueZ = 0x680;
            public const nint m_bEndMatchNextMapAllVoted = 0x690;
            public const nint m_foundGoalPositions = 0x691;
        }


        public static class CSkyboxReference {
            public const nint m_worldGroupId = 0x600;
            public const nint m_hSkyCamera = 0x604;
        }


        public static class C_IncendiaryGrenade {
        }


        public static class CFilterClass {
            public const nint m_iFilterClass = 0x638;
        }


        public static class C_PointCameraVFOV {
            public const nint m_flVerticalFOV = 0x660;
        }


        public static class C_PointCamera {
            public const nint m_FOV = 0x600;
            public const nint m_Resolution = 0x604;
            public const nint m_bFogEnable = 0x608;
            public const nint m_FogColor = 0x60C;
            public const nint m_flFogStart = 0x610;
            public const nint m_flFogEnd = 0x614;
            public const nint m_flFogMaxDensity = 0x618;
            public const nint m_bActive = 0x61C;
            public const nint m_bUseScreenAspectRatio = 0x61D;
            public const nint m_flAspectRatio = 0x620;
            public const nint m_bNoSky = 0x624;
            public const nint m_fBrightness = 0x628;
            public const nint m_flZFar = 0x62C;
            public const nint m_flZNear = 0x630;
            public const nint m_bCanHLTVUse = 0x634;
            public const nint m_bAlignWithParent = 0x635;
            public const nint m_bDofEnabled = 0x636;
            public const nint m_flDofNearBlurry = 0x638;
            public const nint m_flDofNearCrisp = 0x63C;
            public const nint m_flDofFarCrisp = 0x640;
            public const nint m_flDofFarBlurry = 0x644;
            public const nint m_flDofTiltToGround = 0x648;
            public const nint m_TargetFOV = 0x64C;
            public const nint m_DegreesPerSecond = 0x650;
            public const nint m_bIsOn = 0x654;
            public const nint m_pNext = 0x658;
        }


        public static class CPathWithDynamicNodes {
            public const nint m_vecPathNodes = 0x710;
            public const nint m_xInitialPathWorldToLocal = 0x730;
            public const nint m_eDesiredDirection = 0x750;
            public const nint m_bIgnoreParentRotation = 0x754;
        }


        public static class CBaseFilter {
            public const nint m_bNegated = 0x600;
            public const nint m_OnPass = 0x608;
            public const nint m_OnFail = 0x620;
        }


        public static class WeaponPurchaseTracker_t {
            public const nint m_weaponPurchases = 0x8;
        }


        public static class CMapInfo {
            public const nint m_iBuyingStatus = 0x600;
            public const nint m_flBombRadius = 0x604;
            public const nint m_iPetPopulation = 0x608;
            public const nint m_bUseNormalSpawnsForDM = 0x60C;
            public const nint m_bDisableAutoGeneratedDMSpawns = 0x60D;
            public const nint m_flBotMaxVisionDistance = 0x610;
            public const nint m_iHostageCount = 0x614;
            public const nint m_bFadePlayerVisibilityFarZ = 0x618;
            public const nint m_bRainTraceToSkyEnabled = 0x619;
            public const nint m_bGPUCullSkybox = 0x61A;
            public const nint m_flEnvRainStrength = 0x61C;
            public const nint m_flEnvPuddleRippleStrength = 0x620;
            public const nint m_flEnvPuddleRippleDirection = 0x624;
            public const nint m_flEnvWetnessCoverage = 0x628;
            public const nint m_flEnvWetnessDryingAmount = 0x62C;
            public const nint m_bFrostEnabled = 0x630;
        }


        public static class C_CSGO_EndOfMatchCamera {
        }


        public static class C_BaseGrenade {
            public const nint m_bHasWarnedAI = 0x1268;
            public const nint m_bIsSmokeGrenade = 0x1269;
            public const nint m_bIsLive = 0x126A;
            public const nint m_DmgRadius = 0x126C;
            public const nint m_flDetonateTime = 0x1270;
            public const nint m_flWarnAITime = 0x1274;
            public const nint m_flDamage = 0x1278;
            public const nint m_iszBounceSound = 0x1280;
            public const nint m_ExplosionSound = 0x1288;
            public const nint m_hThrower = 0x1290;
            public const nint m_flNextAttack = 0x12A8;
            public const nint m_hOriginalThrower = 0x12AC;
        }


        public static class C_PlayerSprayDecal {
            public const nint m_nUniqueID = 0x1098;
            public const nint m_unAccountID = 0x109C;
            public const nint m_unTraceID = 0x10A0;
            public const nint m_rtGcTime = 0x10A4;
            public const nint m_vecEndPos = 0x10A8;
            public const nint m_vecStart = 0x10B4;
            public const nint m_vecLeft = 0x10C0;
            public const nint m_vecNormal = 0x10CC;
            public const nint m_nPlayer = 0x10D8;
            public const nint m_nEntity = 0x10DC;
            public const nint m_nHitbox = 0x10E0;
            public const nint m_flCreationTime = 0x10E4;
            public const nint m_nTintID = 0x10E8;
            public const nint m_nVersion = 0x10EC;
            public const nint m_ubSignature = 0x10ED;
            public const nint m_SprayRenderHelper = 0x1178;
        }





        public static class CEntityIdentity {
            public const nint m_nameStringTableIndex = 0x14;
            public const nint m_name = 0x18;
            public const nint m_designerName = 0x20;
            public const nint m_flags = 0x30;
            public const nint m_worldGroupId = 0x38;
            public const nint m_fDataObjectTypes = 0x3C;
            public const nint m_PathIndex = 0x40;
            public const nint m_pAttributes = 0x48;
            public const nint m_pPrev = 0x50;
            public const nint m_pNext = 0x58;
            public const nint m_pPrevByClass = 0x60;
            public const nint m_pNextByClass = 0x68;
        }


        public static class CPulseCell_LimitCount__Criteria_t {
            public const nint m_bLimitCountPasses = 0x0;
        }


        public static class C_CS2HudModelArms {
        }





        public static class CBasePlayerVData {
            public const nint m_sModelName = 0x28;
            public const nint m_sModelNameAg2Override = 0x108;
            public const nint m_flHeadDamageMultiplier = 0x1E8;
            public const nint m_flChestDamageMultiplier = 0x1F8;
            public const nint m_flStomachDamageMultiplier = 0x208;
            public const nint m_flArmDamageMultiplier = 0x218;
            public const nint m_flLegDamageMultiplier = 0x228;
            public const nint m_flHoldBreathTime = 0x238;
            public const nint m_flDrowningDamageInterval = 0x23C;
            public const nint m_nDrowningDamageInitial = 0x240;
            public const nint m_nDrowningDamageMax = 0x244;
            public const nint m_nWaterSpeed = 0x248;
            public const nint m_flUseRange = 0x24C;
            public const nint m_flUseAngleTolerance = 0x250;
            public const nint m_flCrouchTime = 0x254;
        }


        public static class C_LightSpotEntity {
        }


        public static class CCSGameModeRules_Deathmatch {
            public const nint m_flDMBonusStartTime = 0x30;
            public const nint m_flDMBonusTimeLength = 0x34;
            public const nint m_sDMBonusWeapon = 0x38;
        }








        public static class CPulseCell_CursorQueue {
            public const nint m_nCursorsAllowedToRunParallel = 0x128;
        }








        public static class CPulseCell_Value_RandomFloat {
        }


        public static class CPulseExecCursor {
        }


        public static class C_Sprite {
            public const nint m_hSpriteMaterial = 0x1098;
            public const nint m_hAttachedToEntity = 0x10A0;
            public const nint m_nAttachment = 0x10A4;
            public const nint m_flSpriteFramerate = 0x10A8;
            public const nint m_flFrame = 0x10AC;
            public const nint m_flDieTime = 0x10B0;
            public const nint m_nBrightness = 0x10C0;
            public const nint m_flBrightnessDuration = 0x10C4;
            public const nint m_flSpriteScale = 0x10C8;
            public const nint m_flScaleDuration = 0x10CC;
            public const nint m_bWorldSpaceScale = 0x10D0;
            public const nint m_flGlowProxySize = 0x10D4;
            public const nint m_flHDRColorScale = 0x10D8;
            public const nint m_flLastTime = 0x10DC;
            public const nint m_flMaxFrame = 0x10E0;
            public const nint m_flStartScale = 0x10E4;
            public const nint m_flDestScale = 0x10E8;
            public const nint m_flScaleTimeStart = 0x10EC;
            public const nint m_nStartBrightness = 0x10F0;
            public const nint m_nDestBrightness = 0x10F4;
            public const nint m_flBrightnessTimeStart = 0x10F8;
            public const nint m_nSpriteWidth = 0x1108;
            public const nint m_nSpriteHeight = 0x110C;
            public const nint m_flSpeed = 0x1110;
        }


        public static class C_CsmFovOverride {
            public const nint m_cameraName = 0x600;
            public const nint m_flCsmFovOverrideValue = 0x608;
        }


        public static class C_WeaponGlock {
        }


        public static class C_PhysicsProp {
            public const nint m_bAwake = 0x13E0;
        }


        public static class CFilterTeam {
            public const nint m_iFilterTeam = 0x638;
        }





        public static class CBasePlayerWeaponVData {
            public const nint m_szWorldModel = 0x28;
            public const nint m_szWorldModelAg2Override = 0x108;
            public const nint m_sToolsOnlyOwnerModelName = 0x1E8;
            public const nint m_bBuiltRightHanded = 0x2C8;
            public const nint m_bAllowFlipping = 0x2C9;
            public const nint m_sMuzzleAttachment = 0x2D0;
            public const nint m_szMuzzleFlashParticle = 0x2F0;
            public const nint m_szMuzzleFlashParticleConfig = 0x3D0;
            public const nint m_szBarrelSmokeParticle = 0x3D8;
            public const nint m_nMuzzleSmokeShotThreshold = 0x4B8;
            public const nint m_flMuzzleSmokeTimeout = 0x4BC;
            public const nint m_flMuzzleSmokeDecrementRate = 0x4C0;
            public const nint m_bGenerateMuzzleLight = 0x4C4;
            public const nint m_bShouldAnimateInWorld = 0x4C5;
            public const nint m_bLinkedCooldowns = 0x4C6;
            public const nint m_iFlags = 0x4C7;
            public const nint m_iWeight = 0x4C8;
            public const nint m_bAutoSwitchTo = 0x4CC;
            public const nint m_bAutoSwitchFrom = 0x4CD;
            public const nint m_nPrimaryAmmoType = 0x4CE;
            public const nint m_nSecondaryAmmoType = 0x4CF;
            public const nint m_iMaxClip1 = 0x4D0;
            public const nint m_iMaxClip2 = 0x4D4;
            public const nint m_iDefaultClip1 = 0x4D8;
            public const nint m_iDefaultClip2 = 0x4DC;
            public const nint m_bReserveAmmoAsClips = 0x4E0;
            public const nint m_bTreatAsSingleClip = 0x4E1;
            public const nint m_bKeepLoadedAmmo = 0x4E2;
            public const nint m_iRumbleEffect = 0x4E4;
            public const nint m_flDropSpeed = 0x4E8;
            public const nint m_iSlot = 0x4EC;
            public const nint m_iPosition = 0x4F0;
            public const nint m_aShootSounds = 0x4F8;
        }


        public static class C_SmokeGrenade {
        }


        public static class C_CSGO_PreviewPlayerAlias_csgo_player_previewmodel {
        }


        public static class CCSGO_RushIntroCharacterPosition {
        }


        public static class CInfoParticleTarget {
        }


        public static class CCSPlayer_DamageReactServices {
        }


        public static class C_PointClientUIWorldPanel {
            public const nint m_bForceRecreateNextUpdate = 0x10D0;
            public const nint m_bMoveViewToPlayerNextThink = 0x10D1;
            public const nint m_bCheckCSSClasses = 0x10D2;
            public const nint m_anchorDeltaTransform = 0x10E0;
            public const nint m_pOffScreenIndicator = 0x1270;
            public const nint m_bIgnoreInput = 0x1298;
            public const nint m_bLit = 0x1299;
            public const nint m_bFollowPlayerAcrossTeleport = 0x129A;
            public const nint m_flWidth = 0x129C;
            public const nint m_flHeight = 0x12A0;
            public const nint m_flDPI = 0x12A4;
            public const nint m_flWindowUIScale = 0x12A8;
            public const nint m_flInteractDistance = 0x12AC;
            public const nint m_flDepthOffset = 0x12B0;
            public const nint m_unOwnerContext = 0x12B4;
            public const nint m_unHorizontalAlign = 0x12B8;
            public const nint m_unVerticalAlign = 0x12BC;
            public const nint m_unOrientation = 0x12C0;
            public const nint m_bAllowInteractionFromAllSceneWorlds = 0x12C4;
            public const nint m_vecCSSClasses = 0x12C8;
            public const nint m_bOpaque = 0x12E0;
            public const nint m_bNoDepth = 0x12E1;
            public const nint m_bVisibleWhenParentNoDraw = 0x12E2;
            public const nint m_bRenderBackface = 0x12E3;
            public const nint m_bUseOffScreenIndicator = 0x12E4;
            public const nint m_bExcludeFromSaveGames = 0x12E5;
            public const nint m_bGrabbable = 0x12E6;
            public const nint m_bOnlyRenderToTexture = 0x12E7;
            public const nint m_bDisableMipGen = 0x12E8;
            public const nint m_nExplicitImageLayout = 0x12EC;
            public const nint m_bIgnoreParentOrientation = 0x12F0;
        }


        public static class C_EntityFlame {
            public const nint m_hEntAttached = 0x600;
            public const nint m_hOldAttached = 0x628;
            public const nint m_bCheapEffect = 0x62C;
        }


        public static class CBaseAnimGraphAlias_baseanimating {
        }


        public static class CBasePlayerController {
            public const nint m_CommandContext = 0x608;
            public const nint m_nInButtonsWhichAreToggles = 0x6B0;
            public const nint m_nTickBase = 0x6B8;
            public const nint m_hPawn = 0x6BC;
            public const nint m_bKnownTeamMismatch = 0x6C0;
            public const nint m_hPredictedPawn = 0x6C4;
            public const nint m_nSplitScreenSlot = 0x6CC;
            public const nint m_hSplitOwner = 0x6D0;
            public const nint m_hSplitScreenPlayers = 0x6D8;
            public const nint m_bIsHLTV = 0x6F0;
            public const nint m_iConnected = 0x6F4;
            public const nint m_iMostConnected = 0x6F8;
            public const nint m_iszPlayerName = 0x6FC;
            public const nint m_steamID = 0x788;
            public const nint m_bIsLocalPlayerController = 0x790;
            public const nint m_bNoClipEnabled = 0x791;
            public const nint m_iDesiredFOV = 0x794;
        }


        public static class C_CSGO_EndOfMatchLineupEndpoint {
        }





        public static class GeneratedTextureHandle_t {
            public const nint m_strBitmapName = 0x0;
        }






        public static class CompositeMaterialInputContainer_t {
            public const nint m_bEnabled = 0x0;
            public const nint m_nCompositeMaterialInputContainerSourceType = 0x4;
            public const nint m_strSpecificContainerMaterial = 0x8;
            public const nint m_strAttrName = 0xE8;
            public const nint m_strAlias = 0xF0;
            public const nint m_vecLooseVariables = 0xF8;
            public const nint m_strAttrNameForVar = 0x110;
            public const nint m_bExposeExternally = 0x118;
        }






        public static class CompositeMaterialAssemblyProcedure_t {
            public const nint m_vecCompMatIncludes = 0x0;
            public const nint m_vecMatchFilters = 0x18;
            public const nint m_vecCompositeInputContainers = 0x30;
            public const nint m_vecPropertyMutators = 0x48;
        }






        public static class CompositeMaterialInputLooseVariable_t {
            public const nint m_strName = 0x0;
            public const nint m_bExposeExternally = 0x8;
            public const nint m_strExposedFriendlyName = 0x10;
            public const nint m_strExposedFriendlyGroupName = 0x18;
            public const nint m_bExposedVariableIsFixedRange = 0x20;
            public const nint m_strExposedVisibleWhenTrue = 0x28;
            public const nint m_strExposedHiddenWhenTrue = 0x30;
            public const nint m_strExposedValueList = 0x38;
            public const nint m_nVariableType = 0x40;
            public const nint m_bValueBoolean = 0x44;
            public const nint m_nValueIntX = 0x48;
            public const nint m_nValueIntY = 0x4C;
            public const nint m_nValueIntZ = 0x50;
            public const nint m_nValueIntW = 0x54;
            public const nint m_bHasFloatBounds = 0x58;
            public const nint m_flValueFloatX = 0x5C;
            public const nint m_flValueFloatX_Min = 0x60;
            public const nint m_flValueFloatX_Max = 0x64;
            public const nint m_flValueFloatY = 0x68;
            public const nint m_flValueFloatY_Min = 0x6C;
            public const nint m_flValueFloatY_Max = 0x70;
            public const nint m_flValueFloatZ = 0x74;
            public const nint m_flValueFloatZ_Min = 0x78;
            public const nint m_flValueFloatZ_Max = 0x7C;
            public const nint m_flValueFloatW = 0x80;
            public const nint m_flValueFloatW_Min = 0x84;
            public const nint m_flValueFloatW_Max = 0x88;
            public const nint m_cValueColor4 = 0x8C;
            public const nint m_nValueSystemVar = 0x90;
            public const nint m_strResourceMaterial = 0x98;
            public const nint m_strTextureContentAssetPath = 0x178;
            public const nint m_strTextureRuntimeResourcePath = 0x180;
            public const nint m_strTextureCompilationVtexTemplate = 0x260;
            public const nint m_nTextureType = 0x268;
            public const nint m_strString = 0x270;
            public const nint m_strPanoramaPanelPath = 0x278;
            public const nint m_nPanoramaRenderRes = 0x280;
        }





        public static class screenshake_t {
            public const nint endtime = 0x0;
            public const nint duration = 0x4;
            public const nint amplitude = 0x8;
            public const nint frequency = 0xC;
            public const nint nextShake = 0x10;
            public const nint offset = 0x14;
            public const nint angle = 0x20;
            public const nint direction = 0x28;
            public const nint nShakeType = 0x34;
        }





        public static class CCS2UIPawnGraphController {
            public const nint m_nAnimationSeed = 0xC0;
            public const nint m_characterMode = 0xD8;
            public const nint m_bCharacterModeReset = 0xF0;
            public const nint m_nTeamPreviewVariant = 0x108;
            public const nint m_nTeamPreviewRandom = 0x120;
            public const nint m_nTeamPreviewPosition = 0x138;
            public const nint m_endOfMatchCelebration = 0x150;
            public const nint m_action = 0x168;
            public const nint m_bannerAnimation = 0x180;
            public const nint m_weaponCategory = 0x198;
            public const nint m_weaponType = 0x1B0;
            public const nint m_weaponState = 0x1C8;
            public const nint m_inspectTurnAngle = 0x1E0;
            public const nint m_nChickSnapshotVariant = 0x1F8;
            public const nint m_nChickLifeStage = 0x210;
            public const nint m_bCT = 0x228;
        }





        public static class inv_image_light_barn_t {
            public const nint color = 0x0;
            public const nint angle = 0xC;
            public const nint brightness = 0x18;
            public const nint orbit_distance = 0x1C;
        }





        public static class inv_image_map_t {
            public const nint map_name = 0x0;
            public const nint map_rotation = 0x8;
        }





        public static class inv_image_light_fill_t {
            public const nint color = 0x0;
            public const nint angle = 0xC;
            public const nint brightness = 0x18;
        }


        public static class CInterpolatedValue {
            public const nint m_flStartTime = 0x0;
            public const nint m_flEndTime = 0x4;
            public const nint m_flStartValue = 0x8;
            public const nint m_flEndValue = 0xC;
            public const nint m_nInterpType = 0x10;
        }





        public static class inv_image_item_t {
            public const nint position = 0x0;
            public const nint angle = 0xC;
            public const nint pose_sequence = 0x18;
        }





        public static class TimedEvent {
            public const nint m_TimeBetweenEvents = 0x0;
            public const nint m_fNextEvent = 0x4;
        }


        public static class CFlashlightEffect {
            public const nint m_bIsOn = 0x10;
            public const nint m_bMuzzleFlashEnabled = 0x20;
            public const nint m_flMuzzleFlashBrightness = 0x24;
            public const nint m_quatMuzzleFlashOrientation = 0x30;
            public const nint m_vecMuzzleFlashOrigin = 0x40;
            public const nint m_flFov = 0x4C;
            public const nint m_flFarZ = 0x50;
            public const nint m_flLinearAtten = 0x54;
            public const nint m_bCastsShadows = 0x58;
            public const nint m_flCurrentPullBackDist = 0x5C;
            public const nint m_FlashlightTexture = 0x60;
            public const nint m_MuzzleFlashTexture = 0x68;
            public const nint m_textureName = 0x70;
        }





        public static class inv_image_camera_t {
            public const nint angle = 0x0;
            public const nint fov_h = 0xC;
            public const nint fov_v = 0x10;
            public const nint znear = 0x14;
            public const nint zfar = 0x18;
            public const nint target = 0x1C;
            public const nint target_nudge = 0x28;
            public const nint orbit_distance = 0x34;
        }














        public static class CInventoryImageData {
            public const nint m_nNodeType = 0x0;
            public const nint name = 0x8;
            public const nint inventory_image_data = 0x10;
        }





        public static class inv_image_clearcolor_t {
            public const nint color = 0x0;
        }





        public static class C_CommandContext {
            public const nint needsprocessing = 0x0;
            public const nint command_number = 0xA0;
        }





        public static class CompositeMaterialEditorPoint_t {
            public const nint m_ModelName = 0x0;
            public const nint m_nSequenceIndex = 0xE0;
            public const nint m_flCycle = 0xE4;
            public const nint m_KVModelStateChoices = 0xE8;
            public const nint m_bEnableChildModel = 0xF8;
            public const nint m_ChildModelName = 0x100;
            public const nint m_vecCompositeMaterialAssemblyProcedures = 0x1E0;
            public const nint m_vecCompositeMaterials = 0x1F8;
        }


        public static class CPlayerSprayDecalRenderHelper {
        }


        public static class C_IronSightController {
            public const nint m_bIronSightAvailable = 0x10;
            public const nint m_flIronSightAmount = 0x14;
            public const nint m_flIronSightAmountGained = 0x18;
            public const nint m_flIronSightAmountBiased = 0x1C;
            public const nint m_flIronSightAmount_Interpolated = 0x20;
            public const nint m_flIronSightAmountGained_Interpolated = 0x24;
            public const nint m_flIronSightAmountBiased_Interpolated = 0x28;
            public const nint m_flInterpolationLastUpdated = 0x2C;
            public const nint m_angDeltaAverage = 0x30;
            public const nint m_angViewLast = 0x90;
            public const nint m_vecDotCoords = 0x9C;
            public const nint m_flFiringInaccuracyExtraWidthMultiplier = 0xA4;
            public const nint m_flSpeedRatio = 0xA8;
        }






        public static class CompMatMutatorCondition_t {
            public const nint m_nMutatorCondition = 0x0;
            public const nint m_strMutatorConditionContainerName = 0x8;
            public const nint m_strMutatorConditionContainerVarName = 0x10;
            public const nint m_strMutatorConditionContainerVarValue = 0x18;
            public const nint m_bPassWhenTrue = 0x20;
        }





        public static class inv_image_data_t {
            public const nint map = 0x0;
            public const nint item = 0x10;
            public const nint camera = 0x30;
            public const nint lightsun = 0x68;
            public const nint lightfill = 0x84;
            public const nint light0 = 0xA0;
            public const nint light1 = 0xC0;
            public const nint clearcolor = 0xE0;
        }






        public static class CompMatPropertyMutator_t {
            public const nint m_bEnabled = 0x0;
            public const nint m_nMutatorCommandType = 0x4;
            public const nint m_strInitWith_Container = 0x8;
            public const nint m_strCopyProperty_InputContainerSrc = 0x10;
            public const nint m_strCopyProperty_InputContainerProperty = 0x18;
            public const nint m_strCopyProperty_TargetProperty = 0x20;
            public const nint m_strRandomRollInputVars_SeedInputVar = 0x28;
            public const nint m_vecRandomRollInputVars_InputVarsToRoll = 0x30;
            public const nint m_strCopyMatchingKeys_InputContainerSrc = 0x48;
            public const nint m_strCopyKeysWithSuffix_InputContainerSrc = 0x50;
            public const nint m_strCopyKeysWithSuffix_FindSuffix = 0x58;
            public const nint m_strCopyKeysWithSuffix_ReplaceSuffix = 0x60;
            public const nint m_nSetValue_Value = 0x68;
            public const nint m_strGenerateTexture_TargetParam = 0x2F0;
            public const nint m_strGenerateTexture_InitialContainer = 0x2F8;
            public const nint m_nResolution = 0x300;
            public const nint m_bIsScratchTarget = 0x304;
            public const nint m_strCompressionFormat = 0x308;
            public const nint m_bSplatDebugInfo = 0x310;
            public const nint m_bCaptureInRenderDoc = 0x311;
            public const nint m_vecTexGenInstructions = 0x318;
            public const nint m_vecConditionalMutators = 0x330;
            public const nint m_strPopInputQueue_Container = 0x348;
            public const nint m_strDrawText_InputContainerSrc = 0x350;
            public const nint m_strDrawText_InputContainerProperty = 0x358;
            public const nint m_vecDrawText_Position = 0x360;
            public const nint m_colDrawText_Color = 0x368;
            public const nint m_strDrawText_Font = 0x370;
            public const nint m_vecConditions = 0x378;
        }





        public static class CCompositeMaterialEditorDoc {
            public const nint m_nVersion = 0x8;
            public const nint m_Points = 0x10;
            public const nint m_KVthumbnail = 0x28;
        }





        public static class CClientAlphaProperty {
            public const nint m_nDistFadeStart = 0x10;
            public const nint m_nDistFadeEnd = 0x12;
            public const nint m_nDesyncOffset = 0x0;
            public const nint m_bAlphaOverride = 0x0;
            public const nint m_bShadowAlphaOverride = 0x0;
            public const nint m_nRenderMode = 0x0;
            public const nint m_nRenderFX = 0x0;
            public const nint m_nAlpha = 0x17;
            public const nint m_flFadeScale = 0x18;
            public const nint m_flRenderFxStartTime = 0x1C;
            public const nint m_flRenderFxDuration = 0x20;
        }





        public static class screenfade_t {
            public const nint Speed = 0x0;
            public const nint End = 0x4;
            public const nint Reset = 0x8;
            public const nint m_Color = 0xC;
            public const nint Flags = 0x10;
        }


        public static class CGlobalLightBase {
            public const nint m_bSpotLight = 0x10;
            public const nint m_SpotLightOrigin = 0x14;
            public const nint m_SpotLightAngles = 0x20;
            public const nint m_ShadowDirection = 0x2C;
            public const nint m_AmbientDirection = 0x38;
            public const nint m_SpecularDirection = 0x44;
            public const nint m_InspectorSpecularDirection = 0x50;
            public const nint m_flSpecularPower = 0x5C;
            public const nint m_flSpecularIndependence = 0x60;
            public const nint m_SpecularColor = 0x64;
            public const nint m_bStartDisabled = 0x68;
            public const nint m_bEnabled = 0x69;
            public const nint m_LightColor = 0x6C;
            public const nint m_AmbientColor1 = 0x70;
            public const nint m_AmbientColor2 = 0x74;
            public const nint m_AmbientColor3 = 0x78;
            public const nint m_flSunDistance = 0x7C;
            public const nint m_flFOV = 0x80;
            public const nint m_flNearZ = 0x84;
            public const nint m_flFarZ = 0x88;
            public const nint m_bEnableShadows = 0x8C;
            public const nint m_bOldEnableShadows = 0x8D;
            public const nint m_bBackgroundClearNotRequired = 0x8E;
            public const nint m_flCloudScale = 0x90;
            public const nint m_flCloud1Speed = 0x94;
            public const nint m_flCloud1Direction = 0x98;
            public const nint m_flCloud2Speed = 0x9C;
            public const nint m_flCloud2Direction = 0xA0;
            public const nint m_flAmbientScale1 = 0xB0;
            public const nint m_flAmbientScale2 = 0xB4;
            public const nint m_flGroundScale = 0xB8;
            public const nint m_flLightScale = 0xBC;
            public const nint m_flFoWDarkness = 0xC0;
            public const nint m_bEnableSeparateSkyboxFog = 0xC4;
            public const nint m_vFowColor = 0xC8;
            public const nint m_ViewOrigin = 0xD4;
            public const nint m_ViewAngles = 0xE0;
            public const nint m_flViewFoV = 0xEC;
            public const nint m_WorldPoints = 0xF0;
            public const nint m_vFogOffsetLayer0 = 0x4A8;
            public const nint m_vFogOffsetLayer1 = 0x4B0;
            public const nint m_hEnvWind = 0x4B8;
            public const nint m_hEnvSky = 0x4BC;
        }





        public static class IClientAlphaProperty {
        }





        public static class inv_image_light_sun_t {
            public const nint color = 0x0;
            public const nint angle = 0xC;
            public const nint brightness = 0x18;
        }






        public static class CompositeMaterialMatchFilter_t {
            public const nint m_nCompositeMaterialMatchFilterType = 0x0;
            public const nint m_strMatchFilter = 0x8;
            public const nint m_strMatchValue = 0x10;
            public const nint m_bPassWhenTrue = 0x18;
        }





        public static class CompositeMaterial_t {
            public const nint m_TargetKVs = 0x8;
            public const nint m_PreGenerationKVs = 0x18;
            public const nint m_FinalKVs = 0x58;
            public const nint m_vecGeneratedTextures = 0x80;
        }
    }
}
