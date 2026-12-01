


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const client_dll = struct {


            pub const C_BaseCombatCharacter__WaterWakeMode_t = enum(u32) {
                WATER_WAKE_NONE = 0x0,
                WATER_WAKE_IDLE = 0x1,
                WATER_WAKE_WALKING = 0x2,
                WATER_WAKE_RUNNING = 0x3,
                WATER_WAKE_WATER_OVERHEAD = 0x4
            };


            pub const PulseBestOutflowRules_t = enum(u32) {
                SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
                SORT_BY_OUTFLOW_INDEX = 0x1
            };


            pub const PulseCursorCancelPriority_t = enum(u32) {
                None = 0x0,
                CancelOnSucceeded = 0x1,
                SoftCancel = 0x2,
                HardCancel = 0x3
            };


            pub const PulseMethodCallMode_t = enum(u32) {
                SYNC_WAIT_FOR_COMPLETION = 0x0,
                ASYNC_FIRE_AND_FORGET = 0x1
            };


            pub const PulseCursorWakePriority_t = enum(u32) {
                WakeElegantly = 0x0,
                WakeImmediate = 0x1
            };


            pub const CompositeMaterialInputLooseVariableType_t = enum(u32) {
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
            };


            pub const CompositeMaterialInputTextureType_t = enum(u32) {
                INPUT_TEXTURE_TYPE_DEFAULT = 0x0,
                INPUT_TEXTURE_TYPE_NORMALMAP = 0x1,
                INPUT_TEXTURE_TYPE_COLOR = 0x2,
                INPUT_TEXTURE_TYPE_MASKS = 0x3,
                INPUT_TEXTURE_TYPE_ROUGHNESS = 0x4,
                INPUT_TEXTURE_TYPE_PEARLESCENCE_MASK = 0x5,
                INPUT_TEXTURE_TYPE_AO = 0x6,
                INPUT_TEXTURE_TYPE_POSITION = 0x7
            };


            pub const InventoryNodeType_t = enum(u32) {
                NODE_TYPE_INVALID = 0x0,
                VIRTUAL_NODE_SCHEMA_PREFAB = 0x1,
                VIRTUAL_NODE_SCHEMA_ITEMDEF = 0x2,
                VIRTUAL_NODE_SCHEMA_STICKER = 0x3,
                VIRTUAL_NODE_SCHEMA_KEYCHAIN = 0x4,
                CONCRETE_NODE_SCHEMA_PREFAB = 0x5,
                CONCRETE_NODE_SCHEMA_ITEMDEF = 0x6,
                CONCRETE_NODE_SCHEMA_STICKER = 0x7,
                CONCRETE_NODE_SCHEMA_KEYCHAIN = 0x8
            };


            pub const CompositeMaterialInputContainerSourceType_t = enum(u32) {
                CONTAINER_SOURCE_TYPE_TARGET_MATERIAL = 0x0,
                CONTAINER_SOURCE_TYPE_MATERIAL_FROM_TARGET_ATTR = 0x1,
                CONTAINER_SOURCE_TYPE_SPECIFIC_MATERIAL = 0x2,
                CONTAINER_SOURCE_TYPE_LOOSE_VARIABLES = 0x3,
                CONTAINER_SOURCE_TYPE_VARIABLE_FROM_TARGET_ATTR = 0x4,
                CONTAINER_SOURCE_TYPE_TARGET_INSTANCE_MATERIAL = 0x5
            };


            pub const CompMatPropertyMutatorType_t = enum(u32) {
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
            };


            pub const CompositeMaterialVarSystemVar_t = enum(u32) {
                COMPMATSYSVAR_COMPOSITETIME = 0x0,
                COMPMATSYSVAR_EMPTY_RESOURCE_SPACER = 0x1
            };


            pub const P2P_Messages = enum(u32) {
                p2p_TextMessage = 0x100,
                p2p_Voice = 0x101,
                p2p_Ping = 0x102,
                p2p_VRAvatarPosition = 0x103,
                p2p_WatchSynchronization = 0x104,
                p2p_FightingGame_GameData = 0x105,
                p2p_FightingGame_Connection = 0x106
            };


            pub const CompositeMaterialMatchFilterType_t = enum(u32) {
                MATCH_FILTER_MATERIAL_ATTRIBUTE_EXISTS = 0x0,
                MATCH_FILTER_MATERIAL_SHADER = 0x1,
                MATCH_FILTER_MATERIAL_NAME_SUBSTR = 0x2,
                MATCH_FILTER_MATERIAL_ATTRIBUTE_EQUALS = 0x3,
                MATCH_FILTER_MATERIAL_PROPERTY_EXISTS = 0x4,
                MATCH_FILTER_MATERIAL_PROPERTY_EQUALS = 0x5
            };


            pub const CompMatPropertyMutatorConditionType_t = enum(u32) {
                COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_EXISTS = 0x0,
                COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_VALUE_EXISTS = 0x1,
                COMP_MAT_MUTATOR_CONDITION_INPUT_CONTAINER_VALUE_EQUALS = 0x2
            };


            pub const C_CSGO_TeamIntroCharacterPosition = struct {
            };


            pub const C_FireCrackerBlast = struct {
            };


            pub const CCSGO_WingmanIntroCounterTerroristPosition = struct {
            };








            pub const CPulseCell_WaitForCursorsWithTag = struct {
                pub const m_bTagSelfWhenComplete: usize = 0x128;
                pub const m_nDesiredKillPriority: usize = 0x12C;
            };


            pub const C_SceneEntity__QueuedEvents_t = struct {
                pub const starttime: usize = 0x0;
            };


            pub const CCSPlayer_PingServices = struct {
                pub const m_hPlayerPing: usize = 0x48;
            };


            pub const CEconItemAttribute = struct {
                pub const m_iAttributeDefinitionIndex: usize = 0x30;
                pub const m_flValue: usize = 0x34;
                pub const m_flInitialValue: usize = 0x38;
                pub const m_nRefundableCurrency: usize = 0x3C;
                pub const m_bSetBonus: usize = 0x40;
            };





            pub const CPulseCell_RaceCursors = struct {
                pub const m_Outflows: usize = 0xD8;
                pub const m_OnFinished: usize = 0xF0;
            };


            pub const CFuncRetakeBarrier = struct {
            };





            pub const C_EnvWindShared = struct {
                pub const m_flStartTime: usize = 0x8;
                pub const m_iWindSeed: usize = 0xC;
                pub const m_iMinWind: usize = 0x10;
                pub const m_iMaxWind: usize = 0x12;
                pub const m_windRadius: usize = 0x14;
                pub const m_iMinGust: usize = 0x18;
                pub const m_iMaxGust: usize = 0x1A;
                pub const m_flMinGustDelay: usize = 0x1C;
                pub const m_flMaxGustDelay: usize = 0x20;
                pub const m_flGustDuration: usize = 0x24;
                pub const m_iGustDirChange: usize = 0x28;
                pub const m_iInitialWindDir: usize = 0x2A;
                pub const m_flInitialWindSpeed: usize = 0x2C;
                pub const m_location: usize = 0x30;
                pub const m_hEntOwner: usize = 0x3C;
            };


            pub const C_SkyCamera = struct {
                pub const m_skyboxData: usize = 0x600;
                pub const m_skyboxSlotToken: usize = 0x690;
                pub const m_bUseAngles: usize = 0x694;
                pub const m_pNext: usize = 0x698;
            };





            pub const CPulseCell_Base = struct {
                pub const m_nEditorNodeID: usize = 0x8;
            };


            pub const C_FuncRotating = struct {
            };


            pub const C_SoundOpvarSetPointBase = struct {
                pub const m_iszStackName: usize = 0x600;
                pub const m_iszOperatorName: usize = 0x608;
                pub const m_iszOpvarName: usize = 0x610;
                pub const m_iOpvarIndex: usize = 0x618;
                pub const m_bUseAutoCompare: usize = 0x61C;
                pub const m_bFastRefresh: usize = 0x61D;
            };


            pub const C_EnvCubemapFog = struct {
                pub const m_flEndDistance: usize = 0x600;
                pub const m_flStartDistance: usize = 0x604;
                pub const m_flFogFalloffExponent: usize = 0x608;
                pub const m_bHeightFogEnabled: usize = 0x60C;
                pub const m_flFogHeightWidth: usize = 0x610;
                pub const m_flFogHeightEnd: usize = 0x614;
                pub const m_flFogHeightStart: usize = 0x618;
                pub const m_flFogHeightExponent: usize = 0x61C;
                pub const m_flLODBias: usize = 0x620;
                pub const m_bActive: usize = 0x624;
                pub const m_bStartDisabled: usize = 0x625;
                pub const m_flFogMaxOpacity: usize = 0x628;
                pub const m_nCubemapSourceType: usize = 0x62C;
                pub const m_hSkyMaterial: usize = 0x630;
                pub const m_iszSkyEntity: usize = 0x638;
                pub const m_nHeightFogType: usize = 0x640;
                pub const m_nFogHeightBlendMode: usize = 0x644;
                pub const m_nFogHeightCoordinateSpace: usize = 0x648;
                pub const m_nDistanceFogType: usize = 0x64C;
                pub const m_DistanceFogCurveString: usize = 0x650;
                pub const m_HeightFogCurveString: usize = 0x658;
                pub const m_hFogCubemapTexture: usize = 0x6F0;
                pub const m_bHasHeightFogEnd: usize = 0x6F8;
                pub const m_bFirstTime: usize = 0x6F9;
            };


            pub const C_CSGO_TeamSelectTerroristPosition = struct {
            };


            pub const C_EnvParticleGlow = struct {
                pub const m_flAlphaScale: usize = 0x1668;
                pub const m_flRadiusScale: usize = 0x166C;
                pub const m_flSelfIllumScale: usize = 0x1670;
                pub const m_ColorTint: usize = 0x1674;
                pub const m_hTextureOverride: usize = 0x1678;
            };


            pub const CCS_PortraitWorldCallbackHandler = struct {
            };


            pub const CCSPlayerController_InventoryServices = struct {
                pub const m_vecNetworkableLoadout: usize = 0x40;
                pub const m_unMusicID: usize = 0x58;
                pub const m_rank: usize = 0x5C;
                pub const m_nPersonaDataPublicLevel: usize = 0x74;
                pub const m_nPersonaDataPublicCommendsLeader: usize = 0x78;
                pub const m_nPersonaDataPublicCommendsTeacher: usize = 0x7C;
                pub const m_nPersonaDataPublicCommendsFriendly: usize = 0x80;
                pub const m_nPersonaDataXpTrailLevel: usize = 0x84;
                pub const m_vecServerAuthoritativeWeaponSlots: usize = 0x88;
            };


            pub const CCSPlayerModernJump = struct {
                pub const m_nLastActualJumpPressTick: usize = 0x10;
                pub const m_flLastActualJumpPressFrac: usize = 0x14;
                pub const m_nLastUsableJumpPressTick: usize = 0x18;
                pub const m_flLastUsableJumpPressFrac: usize = 0x1C;
                pub const m_nLastLandedTick: usize = 0x20;
                pub const m_flLastLandedFrac: usize = 0x24;
                pub const m_flLastLandedVelocityX: usize = 0x28;
                pub const m_flLastLandedVelocityY: usize = 0x2C;
                pub const m_flLastLandedVelocityZ: usize = 0x30;
            };


            pub const C_EconEntity__AttachedModelData_t = struct {
                pub const m_iModelDisplayFlags: usize = 0x0;
            };


            pub const CPulse_ResumePoint = struct {
            };


            pub const CTriggerFan = struct {
                pub const m_vFanOriginOffset: usize = 0x1180;
                pub const m_vDirection: usize = 0x118C;
                pub const m_bPushTowardsInfoTarget: usize = 0x1198;
                pub const m_bPushAwayFromInfoTarget: usize = 0x1199;
                pub const m_qNoiseDelta: usize = 0x11A0;
                pub const m_hInfoFan: usize = 0x11B0;
                pub const m_flForce: usize = 0x11B4;
                pub const m_bFalloff: usize = 0x11B8;
                pub const m_RampTimer: usize = 0x11C0;
            };


            pub const C_HostageCarriableProp = struct {
            };


            pub const C_BulletHitModel = struct {
                pub const m_matLocal: usize = 0x1268;
                pub const m_iBoneIndex: usize = 0x1298;
                pub const m_hPlayerParent: usize = 0x129C;
                pub const m_bIsHit: usize = 0x12A0;
                pub const m_flTimeCreated: usize = 0x12A4;
                pub const m_vecStartPos: usize = 0x12A8;
            };


            pub const C_FuncElectrifiedVolume = struct {
                pub const m_nAmbientEffect: usize = 0x1098;
                pub const m_EffectName: usize = 0x10A0;
                pub const m_bState: usize = 0x10A8;
            };


            pub const C_MapVetoPickController = struct {
                pub const m_nDraftType: usize = 0x610;
                pub const m_nTeamWinningCoinToss: usize = 0x614;
                pub const m_nTeamWithFirstChoice: usize = 0x618;
                pub const m_nVoteMapIdsList: usize = 0x718;
                pub const m_nAccountIDs: usize = 0x734;
                pub const m_nMapId0: usize = 0x834;
                pub const m_nMapId1: usize = 0x934;
                pub const m_nMapId2: usize = 0xA34;
                pub const m_nMapId3: usize = 0xB34;
                pub const m_nMapId4: usize = 0xC34;
                pub const m_nMapId5: usize = 0xD34;
                pub const m_nStartingSide0: usize = 0xE34;
                pub const m_nCurrentPhase: usize = 0xF34;
                pub const m_nPhaseStartTick: usize = 0xF38;
                pub const m_nPhaseDurationTicks: usize = 0xF3C;
                pub const m_nPostDataUpdateTick: usize = 0xF40;
                pub const m_bDisabledHud: usize = 0xF44;
            };


            pub const C_EnvVolumetricFogVolume = struct {
                pub const m_bActive: usize = 0x600;
                pub const m_vBoxMins: usize = 0x604;
                pub const m_vBoxMaxs: usize = 0x610;
                pub const m_bStartDisabled: usize = 0x61C;
                pub const m_bIndirectUseLPVs: usize = 0x61D;
                pub const m_flStrength: usize = 0x620;
                pub const m_nFalloffShape: usize = 0x624;
                pub const m_flFalloffExponent: usize = 0x628;
                pub const m_flHeightFogDepth: usize = 0x62C;
                pub const m_fHeightFogEdgeWidth: usize = 0x630;
                pub const m_fIndirectLightStrength: usize = 0x634;
                pub const m_fSunLightStrength: usize = 0x638;
                pub const m_fNoiseStrength: usize = 0x63C;
                pub const m_TintColor: usize = 0x640;
                pub const m_bOverrideTintColor: usize = 0x644;
                pub const m_bOverrideIndirectLightStrength: usize = 0x645;
                pub const m_bOverrideSunLightStrength: usize = 0x646;
                pub const m_bOverrideNoiseStrength: usize = 0x647;
            };


            pub const C_CSGO_EndOfMatchCharacterPosition = struct {
            };







            pub const CPulseCell_PlaySequence = struct {
                pub const m_SequenceName: usize = 0xD8;
                pub const m_PulseAnimEvents: usize = 0xE0;
                pub const m_OnFinished: usize = 0xF8;
            };


            pub const C_BarnLight = struct {
                pub const m_bEnabled: usize = 0x1098;
                pub const m_nColorMode: usize = 0x109C;
                pub const m_Color: usize = 0x10A0;
                pub const m_flColorTemperature: usize = 0x10A4;
                pub const m_flBrightness: usize = 0x10A8;
                pub const m_flBrightnessScale: usize = 0x10AC;
                pub const m_nDirectLight: usize = 0x10B0;
                pub const m_nBakedShadowIndex: usize = 0x10B4;
                pub const m_nLightPathUniqueId: usize = 0x10B8;
                pub const m_nLightMapUniqueId: usize = 0x10BC;
                pub const m_nLuminaireShape: usize = 0x10C0;
                pub const m_flLuminaireSize: usize = 0x10C4;
                pub const m_flLuminaireAnisotropy: usize = 0x10C8;
                pub const m_LightStyleString: usize = 0x10D0;
                pub const m_flLightStyleStartTime: usize = 0x10D8;
                pub const m_QueuedLightStyleStrings: usize = 0x10E0;
                pub const m_LightStyleEvents: usize = 0x10F8;
                pub const m_LightStyleTargets: usize = 0x1110;
                pub const m_StyleEvent: usize = 0x1128;
                pub const m_hLightCookie: usize = 0x1188;
                pub const m_flShape: usize = 0x1190;
                pub const m_flSoftX: usize = 0x1194;
                pub const m_flSoftY: usize = 0x1198;
                pub const m_flSkirt: usize = 0x119C;
                pub const m_flSkirtNear: usize = 0x11A0;
                pub const m_vSizeParams: usize = 0x11A4;
                pub const m_flRange: usize = 0x11B0;
                pub const m_vShear: usize = 0x11B4;
                pub const m_nBakeSpecularToCubemaps: usize = 0x11C0;
                pub const m_vBakeSpecularToCubemapsSize: usize = 0x11C4;
                pub const m_flBakeSpecularToCubemapsScale: usize = 0x11D0;
                pub const m_nCastShadows: usize = 0x11D4;
                pub const m_nShadowMapSize: usize = 0x11D8;
                pub const m_nShadowPriority: usize = 0x11DC;
                pub const m_bContactShadow: usize = 0x11E0;
                pub const m_bForceShadowsEnabled: usize = 0x11E1;
                pub const m_nBounceLight: usize = 0x11E4;
                pub const m_flBounceScale: usize = 0x11E8;
                pub const m_flMinRoughness: usize = 0x11EC;
                pub const m_vAlternateColor: usize = 0x11F0;
                pub const m_fAlternateColorBrightness: usize = 0x11FC;
                pub const m_nFog: usize = 0x1200;
                pub const m_flFogStrength: usize = 0x1204;
                pub const m_nFogShadows: usize = 0x1208;
                pub const m_flFogScale: usize = 0x120C;
                pub const m_flFadeSizeStart: usize = 0x1210;
                pub const m_flFadeSizeEnd: usize = 0x1214;
                pub const m_flShadowFadeSizeStart: usize = 0x1218;
                pub const m_flShadowFadeSizeEnd: usize = 0x121C;
                pub const m_bPrecomputedFieldsValid: usize = 0x1220;
                pub const m_vPrecomputedBoundsMins: usize = 0x1224;
                pub const m_vPrecomputedBoundsMaxs: usize = 0x1230;
                pub const m_vPrecomputedOBBOrigin: usize = 0x123C;
                pub const m_vPrecomputedOBBAngles: usize = 0x1248;
                pub const m_vPrecomputedOBBExtent: usize = 0x1254;
                pub const m_nPrecomputedSubFrusta: usize = 0x1260;
                pub const m_vPrecomputedOBBOrigin0: usize = 0x1264;
                pub const m_vPrecomputedOBBAngles0: usize = 0x1270;
                pub const m_vPrecomputedOBBExtent0: usize = 0x127C;
                pub const m_vPrecomputedOBBOrigin1: usize = 0x1288;
                pub const m_vPrecomputedOBBAngles1: usize = 0x1294;
                pub const m_vPrecomputedOBBExtent1: usize = 0x12A0;
                pub const m_vPrecomputedOBBOrigin2: usize = 0x12AC;
                pub const m_vPrecomputedOBBAngles2: usize = 0x12B8;
                pub const m_vPrecomputedOBBExtent2: usize = 0x12C4;
                pub const m_vPrecomputedOBBOrigin3: usize = 0x12D0;
                pub const m_vPrecomputedOBBAngles3: usize = 0x12DC;
                pub const m_vPrecomputedOBBExtent3: usize = 0x12E8;
                pub const m_vPrecomputedOBBOrigin4: usize = 0x12F4;
                pub const m_vPrecomputedOBBAngles4: usize = 0x1300;
                pub const m_vPrecomputedOBBExtent4: usize = 0x130C;
                pub const m_vPrecomputedOBBOrigin5: usize = 0x1318;
                pub const m_vPrecomputedOBBAngles5: usize = 0x1324;
                pub const m_vPrecomputedOBBExtent5: usize = 0x1330;
                pub const m_bInitialBoneSetup: usize = 0x1380;
                pub const m_VisClusters: usize = 0x1388;
            };





            pub const CPulseCell_LerpCameraSettings = struct {
                pub const m_flSeconds: usize = 0x120;
                pub const m_Start: usize = 0x124;
                pub const m_End: usize = 0x134;
            };


            pub const CPointOffScreenIndicatorUi = struct {
                pub const m_bBeenEnabled: usize = 0x1300;
                pub const m_bHide: usize = 0x1301;
                pub const m_flSeenTargetTime: usize = 0x1304;
                pub const m_pTargetPanel: usize = 0x1308;
            };


            pub const CCSObserver_UseServices = struct {
            };


            pub const C_PostProcessingVolume = struct {
                pub const m_hPostSettings: usize = 0x1190;
                pub const m_flFadeDuration: usize = 0x1198;
                pub const m_flMinLogExposure: usize = 0x119C;
                pub const m_flMaxLogExposure: usize = 0x11A0;
                pub const m_flMinExposure: usize = 0x11A4;
                pub const m_flMaxExposure: usize = 0x11A8;
                pub const m_flExposureCompensation: usize = 0x11AC;
                pub const m_flExposureFadeSpeedUp: usize = 0x11B0;
                pub const m_flExposureFadeSpeedDown: usize = 0x11B4;
                pub const m_flTonemapEVSmoothingRange: usize = 0x11B8;
                pub const m_bMaster: usize = 0x11BC;
                pub const m_bExposureControl: usize = 0x11BD;
            };


            pub const CCSMinimapVolume = struct {
                pub const m_strMinimapName: usize = 0x1198;
            };


            pub const CCSPlayer_UseServices = struct {
            };





            pub const C_BaseModelEntity__Emphasized_Phoneme = struct {
                pub const m_sClassName: usize = 0x0;
                pub const m_flAmount: usize = 0x18;
                pub const m_bRequired: usize = 0x1C;
                pub const m_bBasechecked: usize = 0x1D;
                pub const m_bValid: usize = 0x1E;
            };


            pub const C_CSGO_CounterTerroristWingmanIntroCamera = struct {
            };









            pub const CPulseCell_PickBestOutflowSelector = struct {
                pub const m_nCheckType: usize = 0x48;
                pub const m_OutflowList: usize = 0x50;
            };


            pub const CInfoFan = struct {
                pub const m_fFanForceMaxRadius: usize = 0x640;
                pub const m_fFanForceMinRadius: usize = 0x644;
                pub const m_flCurveDistRange: usize = 0x648;
                pub const m_FanForceCurveString: usize = 0x650;
            };


            pub const C_VoteController = struct {
                pub const m_iActiveIssueIndex: usize = 0x610;
                pub const m_iOnlyTeamToVote: usize = 0x614;
                pub const m_nVoteOptionCount: usize = 0x618;
                pub const m_nPotentialVotes: usize = 0x62C;
                pub const m_bVotesDirty: usize = 0x630;
                pub const m_bTypeDirty: usize = 0x631;
                pub const m_bIsYesNoVote: usize = 0x632;
            };


            pub const C_C4 = struct {
                pub const m_activeLightParticleIndex: usize = 0x1F60;
                pub const m_eActiveLightEffect: usize = 0x1F64;
                pub const m_bStartedArming: usize = 0x1F68;
                pub const m_fArmedTime: usize = 0x1F6C;
                pub const m_bBombPlacedAnimation: usize = 0x1F70;
                pub const m_bIsPlantingViaUse: usize = 0x1F71;
                pub const m_entitySpottedState: usize = 0x1F78;
                pub const m_nSpotRules: usize = 0x1F90;
                pub const m_bPlayedArmingBeeps: usize = 0x1F94;
                pub const m_bBombPlanted: usize = 0x1F9B;
            };


            pub const C_CSPlayerPawnBase = struct {
                pub const m_pPingServices: usize = 0x14D8;
                pub const m_previousPlayerState: usize = 0x14E0;
                pub const m_iPlayerState: usize = 0x14E4;
                pub const m_bHasMovedSinceSpawn: usize = 0x14E8;
                pub const m_flLastSpawnTimeIndex: usize = 0x14EC;
                pub const m_iProgressBarDuration: usize = 0x14F0;
                pub const m_flProgressBarStartTime: usize = 0x14F4;
                pub const m_flClientDeathTime: usize = 0x14F8;
                pub const m_flFlashBangTime: usize = 0x14FC;
                pub const m_flFlashScreenshotAlpha: usize = 0x1500;
                pub const m_flFlashOverlayAlpha: usize = 0x1504;
                pub const m_bFlashBuildUp: usize = 0x1508;
                pub const m_bFlashDspHasBeenCleared: usize = 0x1509;
                pub const m_bFlashScreenshotHasBeenGrabbed: usize = 0x150A;
                pub const m_flFlashMaxAlpha: usize = 0x150C;
                pub const m_flFlashDuration: usize = 0x1510;
                pub const m_flClientHealthFadeChangeTimestamp: usize = 0x1514;
                pub const m_nClientHealthFadeParityValue: usize = 0x1518;
                pub const m_fNextThinkPushAway: usize = 0x151C;
                pub const m_flCurrentMusicStartTime: usize = 0x1524;
                pub const m_flMusicRoundStartTime: usize = 0x1528;
                pub const m_bDeferStartMusicOnWarmup: usize = 0x152C;
                pub const m_flLastSmokeOverlayAlpha: usize = 0x1530;
                pub const m_flLastSmokeAge: usize = 0x1534;
                pub const m_vLastSmokeOverlayColor: usize = 0x1538;
                pub const m_hOriginalController: usize = 0x1560;
            };


            pub const C_BreakableProp = struct {
                pub const m_CPropDataComponent: usize = 0x12A0;
                pub const m_OnStartDeath: usize = 0x12E0;
                pub const m_OnBreak: usize = 0x12F8;
                pub const m_OnHealthChanged: usize = 0x1310;
                pub const m_OnTakeDamage: usize = 0x1330;
                pub const m_impactEnergyScale: usize = 0x1348;
                pub const m_iMinHealthDmg: usize = 0x134C;
                pub const m_flPressureDelay: usize = 0x1350;
                pub const m_flDefBurstScale: usize = 0x1354;
                pub const m_vDefBurstOffset: usize = 0x1358;
                pub const m_hBreaker: usize = 0x1364;
                pub const m_PerformanceMode: usize = 0x1368;
                pub const m_flPreventDamageBeforeTime: usize = 0x136C;
                pub const m_BreakableContentsType: usize = 0x1370;
                pub const m_strBreakableContentsPropGroupOverride: usize = 0x1378;
                pub const m_strBreakableContentsParticleOverride: usize = 0x1380;
                pub const m_bHasBreakPiecesOrCommands: usize = 0x1388;
                pub const m_explodeDamage: usize = 0x138C;
                pub const m_explodeRadius: usize = 0x1390;
                pub const m_sExplosionType: usize = 0x1398;
                pub const m_explosionDelay: usize = 0x13A0;
                pub const m_explosionBuildupSound: usize = 0x13A8;
                pub const m_explosionCustomEffect: usize = 0x13B0;
                pub const m_explosionCustomSound: usize = 0x13B8;
                pub const m_explosionModifier: usize = 0x13C0;
                pub const m_hPhysicsAttacker: usize = 0x13C8;
                pub const m_flLastPhysicsInfluenceTime: usize = 0x13CC;
                pub const m_flDefaultFadeScale: usize = 0x13D0;
                pub const m_hLastAttacker: usize = 0x13D4;
            };


            pub const CCSGO_WingmanIntroTerroristPosition = struct {
            };


            pub const C_RetakeGameRules = struct {
                pub const m_nMatchSeed: usize = 0x138;
                pub const m_bBlockersPresent: usize = 0x13C;
                pub const m_bRoundInProgress: usize = 0x13D;
                pub const m_iFirstSecondHalfRound: usize = 0x140;
                pub const m_iBombSite: usize = 0x144;
                pub const m_hBombPlanter: usize = 0x148;
            };


            pub const C_SoundOpvarSetDomeEntity = struct {
            };





            pub const CPrecipitationVData = struct {
                pub const m_szParticlePrecipitationEffect: usize = 0x28;
                pub const m_szParticlePrecipitationPuddleEffect: usize = 0x108;
                pub const m_szParticlePrecipitationPostEffect: usize = 0x1E8;
                pub const m_flInnerDistance: usize = 0x2C8;
                pub const m_nAttachType: usize = 0x2CC;
                pub const m_bBatchSameVolumeType: usize = 0x2D0;
                pub const m_nRTEnvCP: usize = 0x2D4;
                pub const m_nRTEnvCPComponent: usize = 0x2D8;
                pub const m_szModifier: usize = 0x2E0;
                pub const m_nUseSnapshotFromSurfaceGraph: usize = 0x2E8;
                pub const m_snapshotFilter: usize = 0x2EC;
            };








            pub const CPulseCell_WaitForObservable = struct {
                pub const m_Condition: usize = 0xD8;
                pub const m_OnTrue: usize = 0x168;
            };


            pub const C_SoundAreaEntitySphere = struct {
                pub const m_flRadius: usize = 0x628;
            };





            pub const CPulseCell_Step_EntFire = struct {
                pub const m_Input: usize = 0x48;
            };


            pub const C_WeaponAWP = struct {
            };


            pub const C_BaseButton = struct {
                pub const m_glowEntity: usize = 0x1098;
                pub const m_usable: usize = 0x109C;
                pub const m_szDisplayText: usize = 0x10A0;
            };


            pub const CCSObserver_ObserverServices = struct {
                pub const m_obsInterpState: usize = 0x70;
            };





            pub const CHitboxComponent = struct {
                pub const m_flBoundsExpandRadius: usize = 0x14;
            };


            pub const C_SoundEventBoxHelper = struct {
                pub const m_vMins: usize = 0x600;
                pub const m_vMaxs: usize = 0x60C;
            };


            pub const C_SoundEventBoxEntity = struct {
                pub const m_vecBoxHelpersNetworked: usize = 0x6C0;
            };


            pub const ServerAuthoritativeWeaponSlot_t = struct {
                pub const unClass: usize = 0x30;
                pub const unSlot: usize = 0x32;
                pub const unItemDefIdx: usize = 0x34;
            };


            pub const C_CSMinimapBoundary = struct {
            };





            pub const CPathQueryComponent = struct {
            };


            pub const C_Precipitation = struct {
                pub const m_flDensity: usize = 0x1180;
                pub const m_flParticleInnerDist: usize = 0x1190;
                pub const m_pParticleDef: usize = 0x1198;
                pub const m_tParticlePrecipTraceTimer: usize = 0x11AC;
                pub const m_bActiveParticlePrecipEmitter: usize = 0x11B4;
                pub const m_bParticlePrecipInitialized: usize = 0x11B5;
                pub const m_bHasSimulatedSinceLastSceneObjectUpdate: usize = 0x11B6;
                pub const m_nAvailableSheetSequencesMaxIndex: usize = 0x11B8;
            };


            pub const CLogicRelay = struct {
                pub const m_OnSpawn: usize = 0x600;
                pub const m_OnTrigger: usize = 0x618;
                pub const m_bDisabled: usize = 0x630;
                pub const m_bWaitForRefire: usize = 0x631;
                pub const m_bTriggerOnce: usize = 0x632;
                pub const m_bFastRetrigger: usize = 0x633;
                pub const m_bPassthoughCaller: usize = 0x634;
            };


            pub const SequenceHistory_t = struct {
                pub const m_hSequence: usize = 0x0;
                pub const m_flSeqStartTime: usize = 0x4;
                pub const m_flSeqFixedCycle: usize = 0x8;
                pub const m_nSeqLoopMode: usize = 0xC;
                pub const m_flPlaybackRate: usize = 0x10;
                pub const m_flCyclesPerSecond: usize = 0x14;
            };


            pub const CPlayer_ItemServices = struct {
            };


            pub const CPulse_OutflowConnection = struct {
                pub const m_SourceOutflowName: usize = 0x0;
                pub const m_nDestChunk: usize = 0x10;
                pub const m_nInstruction: usize = 0x14;
                pub const m_OutflowRegisterMap: usize = 0x18;
            };


            pub const C_WeaponUMP45 = struct {
            };


            pub const C_WeaponG3SG1 = struct {
            };


            pub const C_SpotlightEnd = struct {
                pub const m_flLightScale: usize = 0x1098;
                pub const m_Radius: usize = 0x109C;
            };


            pub const C_Fish = struct {
                pub const m_pos: usize = 0x1268;
                pub const m_vel: usize = 0x1274;
                pub const m_angles: usize = 0x1280;
                pub const m_localLifeState: usize = 0x128C;
                pub const m_deathDepth: usize = 0x1290;
                pub const m_deathAngle: usize = 0x1294;
                pub const m_buoyancy: usize = 0x1298;
                pub const m_wiggleTimer: usize = 0x12A0;
                pub const m_wigglePhase: usize = 0x12B8;
                pub const m_wiggleRate: usize = 0x12BC;
                pub const m_actualPos: usize = 0x12C0;
                pub const m_actualAngles: usize = 0x12CC;
                pub const m_poolOrigin: usize = 0x12D8;
                pub const m_waterLevel: usize = 0x12E4;
                pub const m_gotUpdate: usize = 0x12E8;
                pub const m_x: usize = 0x12EC;
                pub const m_y: usize = 0x12F0;
                pub const m_z: usize = 0x12F4;
                pub const m_angle: usize = 0x12F8;
                pub const m_errorHistory: usize = 0x12FC;
                pub const m_errorHistoryIndex: usize = 0x134C;
                pub const m_errorHistoryCount: usize = 0x1350;
                pub const m_averageError: usize = 0x1354;
            };


            pub const C_WeaponFamas = struct {
            };


            pub const C_EnvVolumetricFogController = struct {
                pub const m_flScattering: usize = 0x600;
                pub const m_TintColor: usize = 0x604;
                pub const m_flAnisotropy: usize = 0x608;
                pub const m_flFadeSpeed: usize = 0x60C;
                pub const m_flDrawDistance: usize = 0x610;
                pub const m_flFadeInStart: usize = 0x614;
                pub const m_flFadeInEnd: usize = 0x618;
                pub const m_flIndirectStrength: usize = 0x61C;
                pub const m_nVolumeDepth: usize = 0x620;
                pub const m_fFirstVolumeSliceThickness: usize = 0x624;
                pub const m_nIndirectTextureDimX: usize = 0x628;
                pub const m_nIndirectTextureDimY: usize = 0x62C;
                pub const m_nIndirectTextureDimZ: usize = 0x630;
                pub const m_vBoxMins: usize = 0x634;
                pub const m_vBoxMaxs: usize = 0x640;
                pub const m_bActive: usize = 0x64C;
                pub const m_flStartAnisoTime: usize = 0x650;
                pub const m_flStartScatterTime: usize = 0x654;
                pub const m_flStartDrawDistanceTime: usize = 0x658;
                pub const m_flStartAnisotropy: usize = 0x65C;
                pub const m_flStartScattering: usize = 0x660;
                pub const m_flStartDrawDistance: usize = 0x664;
                pub const m_flDefaultAnisotropy: usize = 0x668;
                pub const m_flDefaultScattering: usize = 0x66C;
                pub const m_flDefaultDrawDistance: usize = 0x670;
                pub const m_bStartDisabled: usize = 0x674;
                pub const m_bEnableIndirect: usize = 0x675;
                pub const m_bIsMaster: usize = 0x676;
                pub const m_hFogIndirectTexture: usize = 0x678;
                pub const m_nForceRefreshCount: usize = 0x680;
                pub const m_fNoiseSpeed: usize = 0x684;
                pub const m_fNoiseStrength: usize = 0x688;
                pub const m_vNoiseScale: usize = 0x68C;
                pub const m_fWindSpeed: usize = 0x698;
                pub const m_vWindDirection: usize = 0x69C;
                pub const m_bFirstTime: usize = 0x6A8;
            };





            pub const CPulseGraphDef = struct {
                pub const m_DomainIdentifier: usize = 0x8;
                pub const m_DomainSubType: usize = 0x18;
                pub const m_ParentMapName: usize = 0x30;
                pub const m_ParentXmlName: usize = 0x40;
                pub const m_Chunks: usize = 0x50;
                pub const m_Cells: usize = 0x68;
                pub const m_Vars: usize = 0x80;
                pub const m_TempVarBanks: usize = 0x98;
                pub const m_PublicOutputs: usize = 0xB0;
                pub const m_InvokeBindings: usize = 0xC8;
                pub const m_CallInfos: usize = 0xE0;
                pub const m_Constants: usize = 0xF8;
                pub const m_DomainValues: usize = 0x110;
                pub const m_BlackboardReferences: usize = 0x128;
                pub const m_OutputConnections: usize = 0x140;
            };


            pub const C_EnvDetailController = struct {
                pub const m_flFadeStartDist: usize = 0x600;
                pub const m_flFadeEndDist: usize = 0x604;
            };


            pub const CHostageRescueZoneShim = struct {
            };


            pub const CEnvSoundscapeAlias_snd_soundscape = struct {
            };


            pub const CCSPlayer_HostageServices = struct {
                pub const m_hCarriedHostage: usize = 0x48;
                pub const m_hCarriedHostageProp: usize = 0x4C;
            };


            pub const C_GameRulesProxy = struct {
            };





            pub const CRenderComponent = struct {
                pub const __m_pChainEntity: usize = 0x10;
                pub const m_bIsRenderingWithViewModels: usize = 0x50;
                pub const m_nSplitscreenFlags: usize = 0x54;
                pub const m_bEnableRendering: usize = 0x58;
                pub const m_bInterpolationReadyToDraw: usize = 0xA8;
            };


            pub const C_Team = struct {
                pub const m_aPlayerControllers: usize = 0x600;
                pub const m_aPlayers: usize = 0x618;
                pub const m_iScore: usize = 0x630;
                pub const m_szTeamname: usize = 0x634;
            };


            pub const C_PathParticleRopeAlias_path_particle_rope_clientside = struct {
            };


            pub const CPointChildModifier = struct {
                pub const m_bOrphanInsteadOfDeletingChildrenOnRemove: usize = 0x600;
            };


            pub const CCSPlayerLegacyJump = struct {
                pub const m_bOldJumpPressed: usize = 0x10;
                pub const m_flJumpPressedTime: usize = 0x14;
            };


            pub const C_WeaponNOVA = struct {
            };


            pub const C_CS2HudModelAddon = struct {
            };


            pub const C_DEagle = struct {
            };


            pub const C_TriggerMultiple = struct {
            };


            pub const C_CSGO_TerroristRushIntroCamera = struct {
            };


            pub const C_CSGO_TeamPreviewCamera = struct {
                pub const m_nVariant: usize = 0x688;
            };


            pub const C_ColorCorrectionVolume = struct {
                pub const m_LastEnterWeight: usize = 0x1180;
                pub const m_LastEnterTime: usize = 0x1184;
                pub const m_LastExitWeight: usize = 0x1188;
                pub const m_LastExitTime: usize = 0x118C;
                pub const m_bEnabled: usize = 0x1190;
                pub const m_MaxWeight: usize = 0x1194;
                pub const m_FadeDuration: usize = 0x1198;
                pub const m_Weight: usize = 0x119C;
                pub const m_lookupFilename: usize = 0x11A0;
            };


            pub const CPlayer_MovementServices = struct {
                pub const m_nImpulse: usize = 0x48;
                pub const m_nButtons: usize = 0x50;
                pub const m_nQueuedButtonDownMask: usize = 0x70;
                pub const m_nQueuedButtonChangeMask: usize = 0x78;
                pub const m_nButtonDoublePressed: usize = 0x80;
                pub const m_pButtonPressedCmdNumber: usize = 0x88;
                pub const m_nLastCommandNumberProcessed: usize = 0x188;
                pub const m_nToggleButtonDownMask: usize = 0x190;
                pub const m_flCmdForwardMove: usize = 0x1A0;
                pub const m_flCmdLeftMove: usize = 0x1A4;
                pub const m_flCmdUpMove: usize = 0x1A8;
                pub const m_flMaxspeed: usize = 0x1AC;
                pub const m_arrForceSubtickMoveWhen: usize = 0x1B0;
                pub const m_flForwardMove: usize = 0x1C0;
                pub const m_flLeftMove: usize = 0x1C4;
                pub const m_flUpMove: usize = 0x1C8;
                pub const m_vecLastMovementImpulses: usize = 0x1CC;
                pub const m_vecOldViewAngles: usize = 0x240;
            };


            pub const CInfoDynamicShadowHintBox = struct {
                pub const m_vBoxMins: usize = 0x618;
                pub const m_vBoxMaxs: usize = 0x624;
            };





            pub const CBaseAnimGraphController = struct {
                pub const m_nAnimationAlgorithm: usize = 0x18;
                pub const m_nNextExternalGraphHandle: usize = 0x1C;
                pub const m_vecSecondarySkeletonSlotIDs: usize = 0x20;
                pub const m_vecSecondarySkeletons: usize = 0x38;
                pub const m_nSecondarySkeletonMasterCount: usize = 0x50;
                pub const m_flSoundSyncTime: usize = 0x58;
                pub const m_nActiveIKChainMask: usize = 0x5C;
                pub const m_hSequence: usize = 0xB0;
                pub const m_flSeqStartTime: usize = 0xB4;
                pub const m_flSeqFixedCycle: usize = 0xB8;
                pub const m_nAnimLoopMode: usize = 0xBC;
                pub const m_flPlaybackRate: usize = 0xC0;
                pub const m_nNotifyState: usize = 0xCC;
                pub const m_bNetworkedAnimationInputsChanged: usize = 0xCD;
                pub const m_bNetworkedSequenceChanged: usize = 0xCE;
                pub const m_bLastUpdateSkipped: usize = 0xCF;
                pub const m_bSequenceFinished: usize = 0xD0;
                pub const m_nPrevAnimUpdateTick: usize = 0xD4;
                pub const m_hGraphDefinitionAG2: usize = 0x370;
                pub const m_SerializePoseRecipeAG2Slots: usize = 0x378;
                pub const m_SerializePoseRecipeAG2Dynamic: usize = 0x3E0;
                pub const m_nSerializePoseRecipeAG2ActiveSlot: usize = 0x3F8;
                pub const m_nSerializePoseRecipeVersionAG2: usize = 0x3FC;
                pub const m_nServerGraphInstanceIteration: usize = 0x400;
                pub const m_nServerSerializationContextIteration: usize = 0x404;
                pub const m_primaryGraphId: usize = 0x408;
                pub const m_vecExternalGraphIds: usize = 0x410;
                pub const m_vecExternalClipIds: usize = 0x428;
                pub const m_sAnimGraph2Identifier: usize = 0x440;
                pub const m_pGraphInstanceAG2: usize = 0x448;
                pub const m_vecExternalGraphs: usize = 0x668;
                pub const m_nPrevAnimationAlgorithm: usize = 0x699;
            };


            pub const C_ColorCorrection = struct {
                pub const m_vecOrigin: usize = 0x600;
                pub const m_MinFalloff: usize = 0x60C;
                pub const m_MaxFalloff: usize = 0x610;
                pub const m_flFadeInDuration: usize = 0x614;
                pub const m_flFadeOutDuration: usize = 0x618;
                pub const m_flMaxWeight: usize = 0x61C;
                pub const m_flCurWeight: usize = 0x620;
                pub const m_netlookupFilename: usize = 0x624;
                pub const m_bEnabled: usize = 0x824;
                pub const m_bMaster: usize = 0x825;
                pub const m_bClientSide: usize = 0x826;
                pub const m_bExclusive: usize = 0x827;
                pub const m_bEnabledOnClient: usize = 0x828;
                pub const m_flCurWeightOnClient: usize = 0x82C;
                pub const m_bFadingIn: usize = 0x830;
                pub const m_flFadeStartWeight: usize = 0x834;
                pub const m_flFadeStartTime: usize = 0x838;
                pub const m_flFadeDuration: usize = 0x83C;
            };


            pub const AnimGraph2SerializedPoseRecipeSlot_t = struct {
                pub const m_topology: usize = 0x30;
            };





            pub const CBuoyancyHelper = struct {
                pub const m_pController: usize = 0x8;
                pub const m_nFluidType: usize = 0x18;
                pub const m_flFluidDensity: usize = 0x1C;
                pub const m_flNeutrallyBuoyantGravity: usize = 0x20;
                pub const m_flNeutrallyBuoyantLinearDamping: usize = 0x24;
                pub const m_flNeutrallyBuoyantAngularDamping: usize = 0x28;
                pub const m_bNeutrallyBuoyant: usize = 0x2C;
                pub const m_vecFractionOfWheelSubmergedForWheelFriction: usize = 0x30;
                pub const m_vecWheelFrictionScales: usize = 0x48;
                pub const m_vecFractionOfWheelSubmergedForWheelDrag: usize = 0x60;
                pub const m_vecWheelDrag: usize = 0x78;
            };


            pub const C_PhysBox = struct {
            };


            pub const CCSPlayer_CameraServices = struct {
                pub const m_flDeathCamTilt: usize = 0x2B0;
                pub const m_hDeathCamBounds: usize = 0x2B4;
                pub const m_bDeathCamBoundsSearched: usize = 0x2B8;
                pub const m_vClientScopeInaccuracy: usize = 0x2C0;
            };


            pub const CFilterMultiple = struct {
                pub const m_nFilterType: usize = 0x638;
                pub const m_iFilterName: usize = 0x640;
                pub const m_hFilter: usize = 0x690;
            };





            pub const CPulseCell_FireCursors = struct {
                pub const m_Outflows: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            };


            pub const CEnvSoundscape = struct {
                pub const m_OnPlay: usize = 0x600;
                pub const m_flRadius: usize = 0x618;
                pub const m_soundEventName: usize = 0x620;
                pub const m_bOverrideWithEvent: usize = 0x628;
                pub const m_soundscapeIndex: usize = 0x62C;
                pub const m_soundscapeEntityListId: usize = 0x630;
                pub const m_positionNames: usize = 0x638;
                pub const m_hProxySoundscape: usize = 0x678;
                pub const m_bDisabled: usize = 0x67C;
                pub const m_soundscapeName: usize = 0x680;
                pub const m_soundEventHash: usize = 0x688;
            };


            pub const C_SoundEventEntityAlias_snd_event_point = struct {
            };


            pub const C_FogController = struct {
                pub const m_fog: usize = 0x600;
                pub const m_bUseAngles: usize = 0x668;
                pub const m_iChangedVariables: usize = 0x66C;
            };


            pub const C_SoundOpvarSetOBBWindEntity = struct {
            };


            pub const C_MolotovGrenade = struct {
            };


            pub const C_NetTestBaseCombatCharacter = struct {
            };





            pub const CBodyComponentPoint = struct {
                pub const m_sceneNode: usize = 0x80;
            };


            pub const C_WeaponM4A1Silencer = struct {
            };


            pub const C_SkyCameraVolume = struct {
                pub const m_vBoxMins: usize = 0x618;
                pub const m_vBoxMaxs: usize = 0x624;
                pub const m_hTarget: usize = 0x630;
                pub const m_nPriority: usize = 0x634;
                pub const m_bIsEnabled: usize = 0x638;
                pub const m_bSkyboxBlurEffect: usize = 0x639;
                pub const m_vBlurOrigin: usize = 0x63C;
                pub const m_bSkyboxReceivesWorldCsm: usize = 0x648;
                pub const m_bWorldReceivesSkyboxCsm: usize = 0x649;
                pub const m_bStartDisabled: usize = 0x64A;
                pub const m_iszTargetName: usize = 0x650;
            };


            pub const C_EconItemView = struct {
                pub const m_bInventoryImageRgbaRequested: usize = 0x60;
                pub const m_bInventoryImageTriedCache: usize = 0x61;
                pub const m_nInventoryImageRgbaWidth: usize = 0x80;
                pub const m_nInventoryImageRgbaHeight: usize = 0x84;
                pub const m_szCurrentLoadCachedFileName: usize = 0x88;
                pub const m_bRestoreCustomMaterialAfterPrecache: usize = 0x1B8;
                pub const m_iItemDefinitionIndex: usize = 0x1BA;
                pub const m_iEntityQuality: usize = 0x1BC;
                pub const m_iEntityLevel: usize = 0x1C0;
                pub const m_iItemID: usize = 0x1C8;
                pub const m_iItemIDHigh: usize = 0x1D0;
                pub const m_iItemIDLow: usize = 0x1D4;
                pub const m_iAccountID: usize = 0x1D8;
                pub const m_iInventoryPosition: usize = 0x1DC;
                pub const m_bInitialized: usize = 0x1E8;
                pub const m_bDisallowSOC: usize = 0x1E9;
                pub const m_bIsStoreItem: usize = 0x1EA;
                pub const m_bIsTradeItem: usize = 0x1EB;
                pub const m_iEntityQuantity: usize = 0x1EC;
                pub const m_iRarityOverride: usize = 0x1F0;
                pub const m_iQualityOverride: usize = 0x1F4;
                pub const m_iOriginOverride: usize = 0x1F8;
                pub const m_ubStyleOverride: usize = 0x1FC;
                pub const m_unClientFlags: usize = 0x1FD;
                pub const m_AttributeList: usize = 0x208;
                pub const m_NetworkedDynamicAttributes: usize = 0x280;
                pub const m_szCustomName: usize = 0x2F8;
                pub const m_szCustomNameOverride: usize = 0x399;
                pub const m_szCustomNameOverride2: usize = 0x43A;
                pub const m_szCustomNameOverride3: usize = 0x4DB;
                pub const m_bInitializedTags: usize = 0x5A8;
            };





            pub const CPulseCell_Timeline__TimelineEvent_t = struct {
                pub const m_flTimeFromPrevious: usize = 0x0;
                pub const m_EventOutflow: usize = 0x8;
            };





            pub const CPulseCell_IntervalTimer__CursorState_t = struct {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
                pub const m_flWaitInterval: usize = 0x8;
                pub const m_flWaitIntervalHigh: usize = 0xC;
                pub const m_bCompleteOnNextWake: usize = 0x10;
            };





            pub const CPulseCell_BaseRequirement = struct {
            };






            pub const CPulseCell_BaseState = struct {
            };





            pub const OutflowWithRequirements_t = struct {
                pub const m_Connection: usize = 0x0;
                pub const m_DestinationFlowNodeID: usize = 0x48;
                pub const m_RequirementNodeIDs: usize = 0x50;
                pub const m_nCursorStateBlockIndex: usize = 0x68;
            };





            pub const CPulseCell_IsRequirementValid = struct {
            };


            pub const C_SoundEventPathCornerEntity = struct {
                pub const m_vecCornerPairsNetworked: usize = 0x6C0;
            };


            pub const C_InfoVisibilityBox = struct {
                pub const m_nMode: usize = 0x604;
                pub const m_vBoxSize: usize = 0x608;
                pub const m_bEnabled: usize = 0x614;
            };


            pub const CCSPlayer_ItemServices = struct {
                pub const m_bHasDefuser: usize = 0x48;
                pub const m_bHasHelmet: usize = 0x49;
            };






            pub const CPulseCell_Value_Gradient = struct {
                pub const m_Gradient: usize = 0x48;
            };





            pub const IntervalTimer = struct {
                pub const m_timestamp: usize = 0x8;
                pub const m_nWorldGroupId: usize = 0xC;
            };





            pub const audioparams_t = struct {
                pub const localSound: usize = 0x8;
                pub const soundscapeIndex: usize = 0x68;
                pub const localBits: usize = 0x6C;
                pub const soundscapeEntityListIndex: usize = 0x70;
                pub const soundEventHash: usize = 0x74;
            };


            pub const C_PathParticleRope = struct {
                pub const m_bStartActive: usize = 0x608;
                pub const m_flMaxSimulationTime: usize = 0x60C;
                pub const m_iszEffectName: usize = 0x610;
                pub const m_PathNodes_Name: usize = 0x618;
                pub const m_flParticleSpacing: usize = 0x630;
                pub const m_flSlack: usize = 0x634;
                pub const m_flRadius: usize = 0x638;
                pub const m_ColorTint: usize = 0x63C;
                pub const m_nEffectState: usize = 0x640;
                pub const m_iEffectIndex: usize = 0x648;
                pub const m_PathNodes_Position: usize = 0x650;
                pub const m_PathNodes_TangentIn: usize = 0x668;
                pub const m_PathNodes_TangentOut: usize = 0x680;
                pub const m_PathNodes_Color: usize = 0x698;
                pub const m_PathNodes_PinEnabled: usize = 0x6B0;
                pub const m_PathNodes_RadiusScale: usize = 0x6C8;
            };


            pub const C_DecoyProjectile = struct {
                pub const m_nDecoyShotTick: usize = 0x1348;
                pub const m_nClientLastKnownDecoyShotTick: usize = 0x134C;
                pub const m_flTimeParticleEffectSpawn: usize = 0x1370;
            };


            pub const C_AttributeContainer = struct {
                pub const m_Item: usize = 0x50;
                pub const m_iExternalItemProviderRegisteredToken: usize = 0x600;
                pub const m_ullRegisteredAsItemID: usize = 0x608;
            };


            pub const C_CSWeaponBase = struct {
                pub const m_iWeaponGameplayAnimState: usize = 0x19E8;
                pub const m_flWeaponGameplayAnimStateTimestamp: usize = 0x19EC;
                pub const m_flInspectCancelCompleteTime: usize = 0x19F0;
                pub const m_bInspectPending: usize = 0x19F4;
                pub const m_bInspectShouldLoop: usize = 0x19F5;
                pub const m_nLastEmptySoundCmdNum: usize = 0x1A20;
                pub const m_bFireOnEmpty: usize = 0x1A24;
                pub const m_OnPlayerPickup: usize = 0x1A28;
                pub const m_weaponMode: usize = 0x1A40;
                pub const m_flTurningInaccuracyDelta: usize = 0x1A44;
                pub const m_vecTurningInaccuracyEyeDirLast: usize = 0x1A48;
                pub const m_flTurningInaccuracy: usize = 0x1A54;
                pub const m_fAccuracyPenalty: usize = 0x1A58;
                pub const m_flLastAccuracyUpdateTime: usize = 0x1A5C;
                pub const m_fAccuracySmoothedForZoom: usize = 0x1A60;
                pub const m_iRecoilIndex: usize = 0x1A64;
                pub const m_flRecoilIndex: usize = 0x1A68;
                pub const m_bBurstMode: usize = 0x1A6C;
                pub const m_flLastBurstModeChangeTime: usize = 0x1A70;
                pub const m_nPostponeFireReadyTicks: usize = 0x1A74;
                pub const m_flPostponeFireReadyFrac: usize = 0x1A78;
                pub const m_bInReload: usize = 0x1A7C;
                pub const m_nDeployTick: usize = 0x1A80;
                pub const m_flAttackHoldStartTime: usize = 0x1A84;
                pub const m_flDroppedAtTime: usize = 0x1A88;
                pub const m_bIsHauledBack: usize = 0x1A90;
                pub const m_bSilencerOn: usize = 0x1A91;
                pub const m_flTimeSilencerSwitchComplete: usize = 0x1A94;
                pub const m_bIsInStealthReload: usize = 0x1A98;
                pub const m_bInSilentReloadSection: usize = 0x1A99;
                pub const m_flStealthReloadHoldStartTime: usize = 0x1A9C;
                pub const m_bReloadHeldSinceStart: usize = 0x1AA0;
                pub const m_flWeaponActionPlaybackRate: usize = 0x1AA4;
                pub const m_iOriginalTeamNumber: usize = 0x1AA8;
                pub const m_iMostRecentTeamNumber: usize = 0x1AAC;
                pub const m_bDroppedNearBuyZone: usize = 0x1AB0;
                pub const m_flNextAttackRenderTimeOffset: usize = 0x1AB4;
                pub const m_bClearWeaponIdentifyingUGC: usize = 0x1B60;
                pub const m_bVisualsDataSet: usize = 0x1B61;
                pub const m_bUIWeapon: usize = 0x1B62;
                pub const m_nCustomEconReloadEventId: usize = 0x1B64;
                pub const m_bCanBePickedUp: usize = 0x1B70;
                pub const m_nextPrevOwnerUseTime: usize = 0x1B74;
                pub const m_hPrevOwner: usize = 0x1B78;
                pub const m_nDropTick: usize = 0x1B7C;
                pub const m_bWasActiveWeaponWhenDropped: usize = 0x1B80;
                pub const m_donated: usize = 0x1BA4;
                pub const m_fLastShotTime: usize = 0x1BA8;
                pub const m_bWasOwnedByCT: usize = 0x1BAC;
                pub const m_bWasOwnedByTerrorist: usize = 0x1BAD;
                pub const m_flNextClientFireBulletTime: usize = 0x1BB0;
                pub const m_flNextClientFireBulletTime_Repredict: usize = 0x1BB4;
                pub const m_IronSightController: usize = 0x1C10;
                pub const m_iIronSightMode: usize = 0x1CC0;
                pub const m_flLastLOSTraceFailureTime: usize = 0x1D38;
                pub const m_flWatTickOffset: usize = 0x1D98;
                pub const m_flLastShakeTime: usize = 0x1DAC;
            };





            pub const CTimeline = struct {
                pub const m_flValues: usize = 0x10;
                pub const m_nValueCounts: usize = 0x110;
                pub const m_nBucketCount: usize = 0x210;
                pub const m_flInterval: usize = 0x214;
                pub const m_flFinalValue: usize = 0x218;
                pub const m_nCompressionType: usize = 0x21C;
                pub const m_bStopped: usize = 0x220;
            };


            pub const C_TonemapController2 = struct {
                pub const m_flAutoExposureMin: usize = 0x600;
                pub const m_flAutoExposureMax: usize = 0x604;
                pub const m_flExposureAdaptationSpeedUp: usize = 0x608;
                pub const m_flExposureAdaptationSpeedDown: usize = 0x60C;
                pub const m_flTonemapEVSmoothingRange: usize = 0x610;
            };





            pub const CountdownTimer = struct {
                pub const m_duration: usize = 0x8;
                pub const m_timestamp: usize = 0xC;
                pub const m_timescale: usize = 0x10;
                pub const m_nWorldGroupId: usize = 0x14;
            };








            pub const CNoiseStreamData = struct {
                pub const m_Stream: usize = 0x0;
            };





            pub const PulseNodeDynamicOutflows_t__DynamicOutflow_t = struct {
                pub const m_OutflowID: usize = 0x0;
                pub const m_Connection: usize = 0x8;
            };


            pub const C_WeaponMag7 = struct {
            };


            pub const WeaponPurchaseCount_t = struct {
                pub const m_nItemDefIndex: usize = 0x30;
                pub const m_nCount: usize = 0x32;
            };


            pub const CBasePulseGraphInstance = struct {
            };


            pub const FilterHealth = struct {
                pub const m_bAdrenalineActive: usize = 0x638;
                pub const m_iHealthMin: usize = 0x63C;
                pub const m_iHealthMax: usize = 0x640;
            };


            pub const C_PointClientUIHUD = struct {
                pub const m_bCheckCSSClasses: usize = 0x10D0;
                pub const m_bIgnoreInput: usize = 0x1248;
                pub const m_flWidth: usize = 0x124C;
                pub const m_flHeight: usize = 0x1250;
                pub const m_flDPI: usize = 0x1254;
                pub const m_flInteractDistance: usize = 0x1258;
                pub const m_flDepthOffset: usize = 0x125C;
                pub const m_unOwnerContext: usize = 0x1260;
                pub const m_unHorizontalAlign: usize = 0x1264;
                pub const m_unVerticalAlign: usize = 0x1268;
                pub const m_unOrientation: usize = 0x126C;
                pub const m_bAllowInteractionFromAllSceneWorlds: usize = 0x1270;
                pub const m_vecCSSClasses: usize = 0x1278;
            };





            pub const CPulseCell_Inflow_GraphHook = struct {
                pub const m_HookName: usize = 0x80;
            };


            pub const SignatureOutflow_Resume = struct {
            };


            pub const C_InfoLadderDismount = struct {
            };


            pub const C_PointCommentaryNode = struct {
                pub const m_bActive: usize = 0x1280;
                pub const m_bWasActive: usize = 0x1281;
                pub const m_flEndTime: usize = 0x1284;
                pub const m_flStartTime: usize = 0x1288;
                pub const m_flStartTimeInCommentary: usize = 0x128C;
                pub const m_iszCommentaryFile: usize = 0x1290;
                pub const m_iszTitle: usize = 0x1298;
                pub const m_iszSpeakers: usize = 0x12A0;
                pub const m_iNodeNumber: usize = 0x12A8;
                pub const m_iNodeNumberMax: usize = 0x12AC;
                pub const m_bListenedTo: usize = 0x12B0;
                pub const m_sndCommentary: usize = 0x12B8;
                pub const m_hViewPosition: usize = 0x12C0;
                pub const m_bRestartAfterRestore: usize = 0x12C4;
            };


            pub const CSpriteOriented = struct {
            };


            pub const shard_model_desc_t = struct {
                pub const m_nModelID: usize = 0x8;
                pub const m_hMaterialBase: usize = 0x10;
                pub const m_hMaterialDamageOverlay: usize = 0x18;
                pub const m_solid: usize = 0x20;
                pub const m_vecPanelSize: usize = 0x24;
                pub const m_vecStressPositionA: usize = 0x2C;
                pub const m_vecStressPositionB: usize = 0x34;
                pub const m_vecPanelVertices: usize = 0x40;
                pub const m_vInitialPanelVertices: usize = 0x58;
                pub const m_flGlassHalfThickness: usize = 0x70;
                pub const m_bHasParent: usize = 0x74;
                pub const m_bParentFrozen: usize = 0x75;
                pub const m_SurfacePropStringToken: usize = 0x78;
            };


            pub const C_KeychainModule = struct {
                pub const m_nKeychainDefID: usize = 0x1270;
                pub const m_nKeychainSeed: usize = 0x1274;
            };


            pub const CFuncWater = struct {
                pub const m_BuoyancyHelper: usize = 0x1098;
            };


            pub const CCSPlayer_GlowServices = struct {
            };


            pub const CCSGameModeRules = struct {
                pub const __m_pChainEntity: usize = 0x8;
            };


            pub const C_Flashbang = struct {
            };


            pub const C_PointClientUIWorldTextPanel = struct {
                pub const m_messageText: usize = 0x1300;
            };


            pub const CCSPlayer_WaterServices = struct {
                pub const m_flWaterJumpTime: usize = 0x48;
                pub const m_vecWaterJumpVel: usize = 0x4C;
                pub const m_flSwimSoundTime: usize = 0x58;
            };


            pub const C_CSObserverPawn = struct {
                pub const m_hDetectParentChange: usize = 0x1568;
            };


            pub const ViewAngleServerChange_t = struct {
                pub const nType: usize = 0x30;
                pub const qAngle: usize = 0x34;
                pub const nIndex: usize = 0x40;
            };


            pub const C_FuncLadder = struct {
                pub const m_vecLadderDir: usize = 0x1098;
                pub const m_Dismounts: usize = 0x10A8;
                pub const m_vecLocalTop: usize = 0x10C0;
                pub const m_vecPlayerMountPositionTop: usize = 0x10CC;
                pub const m_vecPlayerMountPositionBottom: usize = 0x10D8;
                pub const m_flAutoRideSpeed: usize = 0x10E4;
                pub const m_bDisabled: usize = 0x10E8;
                pub const m_bFakeLadder: usize = 0x10E9;
                pub const m_bHasSlack: usize = 0x10EA;
            };


            pub const C_WeaponMP5SD = struct {
            };


            pub const C_World = struct {
            };


            pub const C_CSGO_TeamSelectCounterTerroristPosition = struct {
            };


            pub const C_WeaponGalilAR = struct {
            };


            pub const CCSPlayerBase_CameraServices = struct {
                pub const m_iFOV: usize = 0x298;
                pub const m_iFOVStart: usize = 0x29C;
                pub const m_flFOVTime: usize = 0x2A0;
                pub const m_flFOVRate: usize = 0x2A4;
                pub const m_hZoomOwner: usize = 0x2A8;
                pub const m_flLastShotFOV: usize = 0x2AC;
            };


            pub const C_TeamplayRules = struct {
            };





            pub const CPulseCell_Inflow_BaseEntrypoint = struct {
                pub const m_EntryChunk: usize = 0x48;
                pub const m_RegisterMap: usize = 0x50;
            };


            pub const C_WeaponSG556 = struct {
            };


            pub const C_CSPlayerPawn = struct {
                pub const m_pBulletServices: usize = 0x1570;
                pub const m_pHostageServices: usize = 0x1578;
                pub const m_pBuyServices: usize = 0x1580;
                pub const m_pGlowServices: usize = 0x1588;
                pub const m_pActionTrackingServices: usize = 0x1590;
                pub const m_pAimPunchServices: usize = 0x1598;
                pub const m_pDamageReactServices: usize = 0x15A0;
                pub const m_flHealthShotBoostExpirationTime: usize = 0x15A8;
                pub const m_flLastFiredWeaponTime: usize = 0x15AC;
                pub const m_bHasFemaleVoice: usize = 0x15B0;
                pub const m_flLandingTimeSeconds: usize = 0x15B4;
                pub const m_flOldFallVelocity: usize = 0x15B8;
                pub const m_szLastPlaceName: usize = 0x15BC;
                pub const m_bPrevDefuser: usize = 0x15CE;
                pub const m_bPrevHelmet: usize = 0x15CF;
                pub const m_nPrevArmorVal: usize = 0x15D0;
                pub const m_nPrevGrenadeAmmoCount: usize = 0x15D4;
                pub const m_unPreviousWeaponHash: usize = 0x15D8;
                pub const m_unWeaponHash: usize = 0x15DC;
                pub const m_bInBuyZone: usize = 0x15E0;
                pub const m_bPreviouslyInBuyZone: usize = 0x15E1;
                pub const m_bInLanding: usize = 0x15E2;
                pub const m_flLandingStartTime: usize = 0x15E4;
                pub const m_bInHostageRescueZone: usize = 0x15E8;
                pub const m_bInBombZone: usize = 0x15E9;
                pub const m_bIsBuyMenuOpen: usize = 0x15EA;
                pub const m_flTimeOfLastInjury: usize = 0x15EC;
                pub const m_flNextSprayDecalTime: usize = 0x15F0;
                pub const m_iRetakesOffering: usize = 0x1788;
                pub const m_iRetakesOfferingCard: usize = 0x178C;
                pub const m_bRetakesHasDefuseKit: usize = 0x1790;
                pub const m_bRetakesMVPLastRound: usize = 0x1791;
                pub const m_iRetakesMVPBoostItem: usize = 0x1794;
                pub const m_RetakesMVPBoostExtraUtility: usize = 0x1798;
                pub const m_bNeedToReApplyGloves: usize = 0x179D;
                pub const m_EconGloves: usize = 0x17A0;
                pub const m_nEconGlovesChanged: usize = 0x1D50;
                pub const m_bMustSyncRagdollState: usize = 0x1D51;
                pub const m_nRagdollDamageBone: usize = 0x1D54;
                pub const m_vRagdollDamageForce: usize = 0x1D58;
                pub const m_szRagdollDamageWeaponName: usize = 0x1D64;
                pub const m_bRagdollDamageHeadshot: usize = 0x1DA4;
                pub const m_vRagdollServerOrigin: usize = 0x1DA8;
                pub const m_lastLandTime: usize = 0x1DB4;
                pub const m_bOnGroundLastTick: usize = 0x1DB8;
                pub const m_hHudModelArms: usize = 0x1DD8;
                pub const m_qDeathEyeAngles: usize = 0x1DDC;
                pub const m_bLeftHanded: usize = 0x1DE8;
                pub const m_fSwitchedHandednessTime: usize = 0x1DEC;
                pub const m_flViewmodelOffsetX: usize = 0x1DF0;
                pub const m_flViewmodelOffsetY: usize = 0x1DF4;
                pub const m_flViewmodelOffsetZ: usize = 0x1DF8;
                pub const m_flViewmodelFOV: usize = 0x1DFC;
                pub const m_vecPlayerPatchEconIndices: usize = 0x1E00;
                pub const m_GunGameImmunityColor: usize = 0x1E48;
                pub const m_vecBulletHitModels: usize = 0x1E98;
                pub const m_bIsWalking: usize = 0x1EB0;
                pub const m_entitySpottedState: usize = 0x1EB8;
                pub const m_bIsScoped: usize = 0x1ED0;
                pub const m_bResumeZoom: usize = 0x1ED1;
                pub const m_bIsDefusing: usize = 0x1ED2;
                pub const m_bIsGrabbingHostage: usize = 0x1ED3;
                pub const m_iBlockingUseActionInProgress: usize = 0x1ED4;
                pub const m_flEmitSoundTime: usize = 0x1ED8;
                pub const m_flEmitSoundTime_Client: usize = 0x1EDC;
                pub const m_bInNoDefuseArea: usize = 0x1EE0;
                pub const m_nWhichBombZone: usize = 0x1EE4;
                pub const m_iShotsFired: usize = 0x1EE8;
                pub const m_flFlinchStack: usize = 0x1EEC;
                pub const m_flVelocityModifier: usize = 0x1EF0;
                pub const m_bWaitForNoAttack: usize = 0x1EF4;
                pub const m_ignoreLadderJumpTime: usize = 0x1EF8;
                pub const m_bKilledByHeadshot: usize = 0x1EFD;
                pub const m_ArmorValue: usize = 0x1F00;
                pub const m_unCurrentEquipmentValue: usize = 0x1F04;
                pub const m_unRoundStartEquipmentValue: usize = 0x1F06;
                pub const m_unFreezetimeEndEquipmentValue: usize = 0x1F08;
                pub const m_nLastKillerIndex: usize = 0x1F0C;
                pub const m_bOldIsScoped: usize = 0x1F10;
                pub const m_bHasDeathInfo: usize = 0x1F11;
                pub const m_flDeathInfoTime: usize = 0x1F14;
                pub const m_vecDeathInfoOrigin: usize = 0x1F18;
                pub const m_grenadeParameterStashTime: usize = 0x1F50;
                pub const m_bGrenadeParametersStashed: usize = 0x1F54;
                pub const m_angStashedShootAngles: usize = 0x1F58;
                pub const m_vecStashedGrenadeThrowPosition: usize = 0x1F64;
                pub const m_vecStashedGrenadeThrowPawnCenter: usize = 0x1F70;
                pub const m_vecStashedVelocity: usize = 0x1F7C;
                pub const m_flInterpolatedInaccuracy: usize = 0x1F88;
                pub const m_bShouldAutobuyDMWeapons: usize = 0x3530;
                pub const m_fImmuneToGunGameDamageTime: usize = 0x3534;
                pub const m_bGunGameImmunity: usize = 0x3538;
                pub const m_fImmuneToGunGameDamageTimeLast: usize = 0x353C;
                pub const m_flBigHeadScale: usize = 0x3540;
                pub const m_fMolotovDamageTime: usize = 0x3544;
                pub const m_nPlayerInfernoBodyFx: usize = 0x35B8;
                pub const m_angEyeAngles: usize = 0x3630;
                pub const m_arrOldEyeAnglesTimes: usize = 0x36C0;
                pub const m_arrOldEyeAngles: usize = 0x36D0;
                pub const m_angEyeAnglesVelocity: usize = 0x3700;
                pub const m_iIDEntIndex: usize = 0x370C;
                pub const m_delayTargetIDTimer: usize = 0x3710;
                pub const m_iTargetItemEntIdx: usize = 0x3728;
                pub const m_iOldIDEntIndex: usize = 0x372C;
                pub const m_holdTargetIDTimer: usize = 0x3730;
            };


            pub const C_CSGO_TeamIntroTerroristPosition = struct {
            };






            pub const CPulseCell_WaitForCursorsWithTagBase = struct {
                pub const m_nCursorsAllowedToWait: usize = 0xD8;
                pub const m_WaitComplete: usize = 0xE0;
            };


            pub const C_Hostage = struct {
                pub const m_entitySpottedState: usize = 0x12F0;
                pub const m_leader: usize = 0x1308;
                pub const m_reuseTimer: usize = 0x1310;
                pub const m_vel: usize = 0x1328;
                pub const m_isRescued: usize = 0x1334;
                pub const m_jumpedThisFrame: usize = 0x1335;
                pub const m_nHostageState: usize = 0x1338;
                pub const m_bHandsHaveBeenCut: usize = 0x133C;
                pub const m_hHostageGrabber: usize = 0x1340;
                pub const m_fLastGrabTime: usize = 0x1344;
                pub const m_vecGrabbedPos: usize = 0x1348;
                pub const m_flRescueStartTime: usize = 0x1354;
                pub const m_flGrabSuccessTime: usize = 0x1358;
                pub const m_flDropStartTime: usize = 0x135C;
                pub const m_blinkTimer: usize = 0x1360;
                pub const m_lookAt: usize = 0x1378;
                pub const m_lookAroundTimer: usize = 0x1388;
                pub const m_isInit: usize = 0x13A0;
                pub const m_eyeAttachment: usize = 0x13A1;
                pub const m_chestAttachment: usize = 0x13A2;
                pub const m_pPredictionOwner: usize = 0x13A8;
                pub const m_fNewestAlphaThinkTime: usize = 0x13B0;
            };





            pub const C_fogplayerparams_t = struct {
                pub const m_hCtrl: usize = 0x8;
                pub const m_flTransitionTime: usize = 0xC;
                pub const m_OldColor: usize = 0x10;
                pub const m_flOldStart: usize = 0x14;
                pub const m_flOldEnd: usize = 0x18;
                pub const m_flOldMaxDensity: usize = 0x1C;
                pub const m_flOldHDRColorScale: usize = 0x20;
                pub const m_flOldFarZ: usize = 0x24;
                pub const m_NewColor: usize = 0x28;
                pub const m_flNewStart: usize = 0x2C;
                pub const m_flNewEnd: usize = 0x30;
                pub const m_flNewMaxDensity: usize = 0x34;
                pub const m_flNewHDRColorScale: usize = 0x38;
                pub const m_flNewFarZ: usize = 0x3C;
            };





            pub const CGameSceneNode = struct {
                pub const m_nodeToWorld: usize = 0x10;
                pub const m_pOwner: usize = 0x30;
                pub const m_pParent: usize = 0x38;
                pub const m_pChild: usize = 0x40;
                pub const m_pNextSibling: usize = 0x48;
                pub const m_hParent: usize = 0x70;
                pub const m_vecOrigin: usize = 0x80;
                pub const m_angRotation: usize = 0xB8;
                pub const m_flScale: usize = 0xC4;
                pub const m_vecAbsOrigin: usize = 0xC8;
                pub const m_angAbsRotation: usize = 0xD4;
                pub const m_flAbsScale: usize = 0xE0;
                pub const m_vecWrappedLocalOrigin: usize = 0xE4;
                pub const m_angWrappedLocalRotation: usize = 0xF0;
                pub const m_flWrappedScale: usize = 0xFC;
                pub const m_nParentAttachmentOrBone: usize = 0x100;
                pub const m_bDebugAbsOriginChanges: usize = 0x102;
                pub const m_bDormant: usize = 0x103;
                pub const m_bForceParentToBeNetworked: usize = 0x104;
                pub const m_bDirtyHierarchy: usize = 0x0;
                pub const m_bDirtyBoneMergeInfo: usize = 0x0;
                pub const m_bNetworkedPositionChanged: usize = 0x0;
                pub const m_bNetworkedAnglesChanged: usize = 0x0;
                pub const m_bNetworkedScaleChanged: usize = 0x0;
                pub const m_bWillBeCallingPostDataUpdate: usize = 0x0;
                pub const m_bBoneMergeFlex: usize = 0x0;
                pub const m_nLatchAbsOrigin: usize = 0x0;
                pub const m_bDirtyBoneMergeBoneToRoot: usize = 0x0;
                pub const m_nHierarchicalDepth: usize = 0x107;
                pub const m_nHierarchyType: usize = 0x108;
                pub const m_nDoNotSetAnimTimeInInvalidatePhysicsCount: usize = 0x109;
                pub const m_name: usize = 0x10C;
                pub const m_hierarchyAttachName: usize = 0x120;
                pub const m_flClientLocalScale: usize = 0x124;
            };


            pub const CPlayer_ObserverServices = struct {
                pub const m_iObserverMode: usize = 0x48;
                pub const m_hObserverTarget: usize = 0x4C;
                pub const m_iObserverLastMode: usize = 0x50;
                pub const m_bForcedObserverMode: usize = 0x54;
                pub const m_flObserverChaseDistance: usize = 0x58;
                pub const m_flObserverChaseDistanceCalcTime: usize = 0x5C;
            };


            pub const CCashStack = struct {
                pub const m_nCashStackValue: usize = 0x1098;
            };


            pub const C_SoundAreaEntityBase = struct {
                pub const m_bDisabled: usize = 0x600;
                pub const m_bWasEnabled: usize = 0x608;
                pub const m_iszSoundAreaType: usize = 0x610;
                pub const m_vPos: usize = 0x618;
            };


            pub const C_PlayerVisibility = struct {
                pub const m_flVisibilityStrength: usize = 0x600;
                pub const m_flFogDistanceMultiplier: usize = 0x604;
                pub const m_flFogMaxDensityMultiplier: usize = 0x608;
                pub const m_flFadeTime: usize = 0x60C;
                pub const m_bStartDisabled: usize = 0x610;
                pub const m_bIsEnabled: usize = 0x611;
            };


            pub const CAttributeManager__cached_attribute_float_t = struct {
                pub const flIn: usize = 0x0;
                pub const iAttribHook: usize = 0x8;
                pub const flOut: usize = 0x10;
            };


            pub const C_BasePlayerWeapon = struct {
                pub const m_nNextPrimaryAttackTick: usize = 0x1918;
                pub const m_flNextPrimaryAttackTickRatio: usize = 0x191C;
                pub const m_nNextSecondaryAttackTick: usize = 0x1920;
                pub const m_flNextSecondaryAttackTickRatio: usize = 0x1924;
                pub const m_iClip1: usize = 0x1928;
                pub const m_iClip2: usize = 0x192C;
                pub const m_pReserveAmmo: usize = 0x1930;
            };


            pub const CRagdollManager = struct {
                pub const m_iCurrentMaxRagdollCount: usize = 0x600;
            };


            pub const CSoundOpvarSetBoxEntity = struct {
            };


            pub const C_HEGrenade = struct {
            };


            pub const C_EnvSky = struct {
                pub const m_hSkyMaterial: usize = 0x1098;
                pub const m_hSkyMaterialLightingOnly: usize = 0x10A0;
                pub const m_bStartDisabled: usize = 0x10A8;
                pub const m_vTintColor: usize = 0x10AC;
                pub const m_vTintColorLightingOnly: usize = 0x10B0;
                pub const m_flBrightnessScale: usize = 0x10B4;
                pub const m_nFogType: usize = 0x10B8;
                pub const m_flFogMinStart: usize = 0x10BC;
                pub const m_flFogMinEnd: usize = 0x10C0;
                pub const m_flFogMaxStart: usize = 0x10C4;
                pub const m_flFogMaxEnd: usize = 0x10C8;
                pub const m_bEnabled: usize = 0x10CC;
            };





            pub const CPulse_InvokeBinding = struct {
                pub const m_RegisterMap: usize = 0x0;
                pub const m_FuncName: usize = 0x30;
                pub const m_nCellIndex: usize = 0x40;
                pub const m_nSrcChunk: usize = 0x44;
                pub const m_nSrcInstruction: usize = 0x48;
            };


            pub const C_GameRules = struct {
                pub const __m_pChainEntity: usize = 0x8;
                pub const m_nTotalPausedTicks: usize = 0x30;
                pub const m_nPauseStartTick: usize = 0x34;
                pub const m_bGamePaused: usize = 0x38;
            };


            pub const C_WeaponMAC10 = struct {
            };


            pub const C_CSGO_MapPreviewCameraPath = struct {
                pub const m_flZFar: usize = 0x600;
                pub const m_flZNear: usize = 0x604;
                pub const m_bLoop: usize = 0x608;
                pub const m_bVerticalFOV: usize = 0x609;
                pub const m_bConstantSpeed: usize = 0x60A;
                pub const m_flDuration: usize = 0x60C;
                pub const m_flPathLength: usize = 0x650;
                pub const m_flPathDuration: usize = 0x654;
                pub const m_bDofEnabled: usize = 0x66C;
                pub const m_flDofNearBlurry: usize = 0x670;
                pub const m_flDofNearCrisp: usize = 0x674;
                pub const m_flDofFarCrisp: usize = 0x678;
                pub const m_flDofFarBlurry: usize = 0x67C;
                pub const m_flDofTiltToGround: usize = 0x680;
            };


            pub const C_PointWorldText = struct {
                pub const m_bForceRecreateNextUpdate: usize = 0x10A0;
                pub const m_nTextWidthPx: usize = 0x10B8;
                pub const m_nTextHeightPx: usize = 0x10BC;
                pub const m_messageText: usize = 0x10C0;
                pub const m_FontName: usize = 0x12C0;
                pub const m_BackgroundMaterialName: usize = 0x1300;
                pub const m_bEnabled: usize = 0x1340;
                pub const m_bFullbright: usize = 0x1341;
                pub const m_flWorldUnitsPerPx: usize = 0x1344;
                pub const m_flFontSize: usize = 0x1348;
                pub const m_flDepthOffset: usize = 0x134C;
                pub const m_bDrawBackground: usize = 0x1350;
                pub const m_flBackgroundBorderWidth: usize = 0x1354;
                pub const m_flBackgroundBorderHeight: usize = 0x1358;
                pub const m_flBackgroundWorldToUV: usize = 0x135C;
                pub const m_Color: usize = 0x1360;
                pub const m_nJustifyHorizontal: usize = 0x1364;
                pub const m_nJustifyVertical: usize = 0x1368;
                pub const m_nReorientMode: usize = 0x136C;
            };


            pub const C_RopeKeyframe = struct {
                pub const m_LinksTouchingSomething: usize = 0x10A0;
                pub const m_nLinksTouchingSomething: usize = 0x10A4;
                pub const m_bApplyWind: usize = 0x10A8;
                pub const m_fPrevLockedPoints: usize = 0x10AC;
                pub const m_iForcePointMoveCounter: usize = 0x10B0;
                pub const m_bPrevEndPointPos: usize = 0x10B4;
                pub const m_vPrevEndPointPos: usize = 0x10B8;
                pub const m_flCurScroll: usize = 0x10D0;
                pub const m_flScrollSpeed: usize = 0x10D4;
                pub const m_RopeFlags: usize = 0x10D8;
                pub const m_iRopeMaterialModelIndex: usize = 0x10E0;
                pub const m_nSegments: usize = 0x1358;
                pub const m_hStartPoint: usize = 0x135C;
                pub const m_hEndPoint: usize = 0x1360;
                pub const m_iStartAttachment: usize = 0x1364;
                pub const m_iEndAttachment: usize = 0x1365;
                pub const m_Subdiv: usize = 0x1366;
                pub const m_RopeLength: usize = 0x1368;
                pub const m_Slack: usize = 0x136A;
                pub const m_TextureScale: usize = 0x136C;
                pub const m_fLockedPoints: usize = 0x1370;
                pub const m_nChangeCount: usize = 0x1371;
                pub const m_Width: usize = 0x1374;
                pub const m_PhysicsDelegate: usize = 0x1378;
                pub const m_hMaterial: usize = 0x1388;
                pub const m_TextureHeight: usize = 0x1390;
                pub const m_vecImpulse: usize = 0x1394;
                pub const m_vecPreviousImpulse: usize = 0x13A0;
                pub const m_flCurrentGustTimer: usize = 0x13AC;
                pub const m_flCurrentGustLifetime: usize = 0x13B0;
                pub const m_flTimeToNextGust: usize = 0x13B4;
                pub const m_vWindDir: usize = 0x13B8;
                pub const m_vColorMod: usize = 0x13C4;
                pub const m_vCachedEndPointAttachmentPos: usize = 0x13D0;
                pub const m_vCachedEndPointAttachmentAngle: usize = 0x13E8;
                pub const m_bConstrainBetweenEndpoints: usize = 0x1400;
                pub const m_bEndPointAttachmentPositionsDirty: usize = 0x0;
                pub const m_bEndPointAttachmentAnglesDirty: usize = 0x0;
                pub const m_bNewDataThisFrame: usize = 0x0;
                pub const m_bPhysicsInitted: usize = 0x0;
            };


            pub const C_BaseToggle = struct {
            };


            pub const C_EnvCubemapBox = struct {
            };


            pub const C_EnvCombinedLightProbeVolumeAlias_func_combined_light_probe_volume = struct {
            };


            pub const C_RopeKeyframe__CPhysicsDelegate = struct {
                pub const m_pKeyframe: usize = 0x8;
            };


            pub const CInfoDynamicShadowHint = struct {
                pub const m_bDisabled: usize = 0x600;
                pub const m_flRange: usize = 0x604;
                pub const m_nImportance: usize = 0x608;
                pub const m_nLightChoice: usize = 0x60C;
                pub const m_hLight: usize = 0x610;
            };


            pub const CPathNode = struct {
                pub const m_vInTangentLocal: usize = 0x600;
                pub const m_vOutTangentLocal: usize = 0x60C;
                pub const m_strParentPathUniqueID: usize = 0x618;
                pub const m_strPathNodeParameter: usize = 0x620;
                pub const m_xWSPrevParent: usize = 0x630;
                pub const m_hPath: usize = 0x650;
            };


            pub const C_FuncMoveLinear = struct {
            };


            pub const C_EnvShakeVolume = struct {
                pub const m_vBoxMins: usize = 0x618;
                pub const m_vBoxMaxs: usize = 0x624;
                pub const m_flAmplitude: usize = 0x630;
                pub const m_flFrequency: usize = 0x634;
                pub const m_flFalloffDistance: usize = 0x638;
                pub const m_flRollScale: usize = 0x63C;
            };


            pub const CServerOnlyModelEntity = struct {
            };


            pub const C_CSGO_TeamSelectCamera = struct {
            };









            pub const CPulseCell_IntervalTimer = struct {
                pub const m_Completed: usize = 0xD8;
                pub const m_OnInterval: usize = 0x120;
            };


            pub const C_WeaponXM1014 = struct {
            };


            pub const C_WorldModelGloves = struct {
            };


            pub const C_PhysicsPropMultiplayer = struct {
            };


            pub const C_SoundEventOBBEntity = struct {
                pub const m_vMins: usize = 0x6C0;
                pub const m_vMaxs: usize = 0x6CC;
            };





            pub const CPulseCell_BaseLerp = struct {
                pub const m_WakeResume: usize = 0xD8;
            };


            pub const C_WeaponAug = struct {
            };


            pub const C_BasePropDoor = struct {
                pub const m_eDoorState: usize = 0x14C0;
                pub const m_modelChanged: usize = 0x14C4;
                pub const m_bLocked: usize = 0x14C5;
                pub const m_bNoNPCs: usize = 0x14C6;
                pub const m_closedPosition: usize = 0x14C8;
                pub const m_closedAngles: usize = 0x14D4;
                pub const m_hMaster: usize = 0x14E0;
                pub const m_vWhereToSetLightingOrigin: usize = 0x14E4;
            };


            pub const CChoreoInfoTarget = struct {
            };





            pub const CNetworkedSequenceOperation = struct {
                pub const m_hSequence: usize = 0x8;
                pub const m_flPrevCycle: usize = 0xC;
                pub const m_flCycle: usize = 0x10;
                pub const m_flWeight: usize = 0x14;
                pub const m_bSequenceChangeNetworked: usize = 0x1C;
                pub const m_bDiscontinuity: usize = 0x1D;
                pub const m_flPrevCycleFromDiscontinuity: usize = 0x20;
                pub const m_flPrevCycleForAnimEventDetection: usize = 0x24;
            };


            pub const C_Item_Healthshot = struct {
            };


            pub const CCSCustomHudLayout = struct {
                pub const m_strLayout: usize = 0x618;
                pub const m_bObservable: usize = 0x620;
                pub const m_vecPlayerLayoutStates: usize = 0x628;
                pub const m_globalLayoutState: usize = 0x690;
                pub const m_vecPanelIds: usize = 0x798;
                pub const m_vecClassNames: usize = 0x7B0;
                pub const m_vecDialogVariableNames: usize = 0x7C8;
            };


            pub const CEntityInstance = struct {
                pub const m_iszPrivateVScripts: usize = 0x8;
                pub const m_pEntity: usize = 0x10;
                pub const m_CScriptComponent: usize = 0x28;
            };


            pub const C_BaseModelEntity = struct {
                pub const m_CRenderComponent: usize = 0xAF8;
                pub const m_CHitboxComponent: usize = 0xB00;
                pub const m_pChoreoComponent: usize = 0xB18;
                pub const m_nDestructiblePartInitialStateDestructed0: usize = 0xB20;
                pub const m_nDestructiblePartInitialStateDestructed1: usize = 0xB24;
                pub const m_nDestructiblePartInitialStateDestructed2: usize = 0xB28;
                pub const m_nDestructiblePartInitialStateDestructed3: usize = 0xB2C;
                pub const m_nDestructiblePartInitialStateDestructed4: usize = 0xB30;
                pub const m_nDestructiblePartInitialStateDestructed0_PartIndex: usize = 0xB34;
                pub const m_nDestructiblePartInitialStateDestructed1_PartIndex: usize = 0xB38;
                pub const m_nDestructiblePartInitialStateDestructed2_PartIndex: usize = 0xB3C;
                pub const m_nDestructiblePartInitialStateDestructed3_PartIndex: usize = 0xB40;
                pub const m_nDestructiblePartInitialStateDestructed4_PartIndex: usize = 0xB44;
                pub const m_bDestructiblePartInitialStateDestructed0_GenerateBreakpieces: usize = 0xB48;
                pub const m_bDestructiblePartInitialStateDestructed1_GenerateBreakpieces: usize = 0xB49;
                pub const m_bDestructiblePartInitialStateDestructed2_GenerateBreakpieces: usize = 0xB4A;
                pub const m_bDestructiblePartInitialStateDestructed3_GenerateBreakpieces: usize = 0xB4B;
                pub const m_bDestructiblePartInitialStateDestructed4_GenerateBreakpieces: usize = 0xB4C;
                pub const m_pDestructiblePartsSystemComponent: usize = 0xB50;
                pub const m_bInitModelEffects: usize = 0xC78;
                pub const m_bDoingModelEffects: usize = 0xC79;
                pub const m_iOldHealth: usize = 0xC7C;
                pub const m_nRenderMode: usize = 0xC80;
                pub const m_nRenderFX: usize = 0xC81;
                pub const m_bAllowFadeInView: usize = 0xC82;
                pub const m_clrRender: usize = 0xCA0;
                pub const m_vecRenderAttributes: usize = 0xCA8;
                pub const m_bRenderToCubemaps: usize = 0xD28;
                pub const m_bExpandRenderBoundsToIncludeCloth: usize = 0xD29;
                pub const m_bNoInterpolate: usize = 0xD2A;
                pub const m_Collision: usize = 0xD30;
                pub const m_Glow: usize = 0xDE8;
                pub const m_flGlowBackfaceMult: usize = 0xE40;
                pub const m_fadeMinDist: usize = 0xE44;
                pub const m_fadeMaxDist: usize = 0xE48;
                pub const m_flFadeScale: usize = 0xE4C;
                pub const m_flShadowStrength: usize = 0xE50;
                pub const m_nObjectCulling: usize = 0xE54;
                pub const m_nRequiredDecalRtEncoding: usize = 0xE55;
                pub const m_bodyGroupTotalRequestCount: usize = 0xE58;
                pub const m_bodyGroupRequests: usize = 0xE60;
                pub const m_bodyGroupChoices: usize = 0xF38;
                pub const m_vecViewOffset: usize = 0xF60;
                pub const m_pClientAlphaProperty: usize = 0x1040;
                pub const m_ClientOverrideTint: usize = 0x1048;
                pub const m_bUseClientOverrideTint: usize = 0x104C;
                pub const m_bvDisabledHitGroups: usize = 0x1088;
            };


            pub const CCSPlayer_BulletServices = struct {
                pub const m_totalHitsOnServer: usize = 0x48;
            };


            pub const C_SoundOpvarSetAutoRoomEntity = struct {
            };


            pub const C_EnvCombinedLightProbeVolume = struct {
                pub const m_Entity_Color: usize = 0x718;
                pub const m_Entity_flBrightness: usize = 0x71C;
                pub const m_Entity_hCubemapTexture: usize = 0x720;
                pub const m_Entity_bCustomCubemapTexture: usize = 0x728;
                pub const m_Entity_hLightProbeTexture_AmbientCube: usize = 0x730;
                pub const m_Entity_hLightProbeTexture_SDF: usize = 0x738;
                pub const m_Entity_hLightProbeTexture_SH2_DC: usize = 0x740;
                pub const m_Entity_hLightProbeTexture_SH2_L1: usize = 0x748;
                pub const m_Entity_hLightProbeDirectLightIndicesTexture: usize = 0x750;
                pub const m_Entity_hLightProbeDirectLightScalarsTexture: usize = 0x758;
                pub const m_Entity_hLightProbeDirectLightShadowsTexture: usize = 0x760;
                pub const m_Entity_vBoxMins: usize = 0x768;
                pub const m_Entity_vBoxMaxs: usize = 0x774;
                pub const m_Entity_bMoveable: usize = 0x780;
                pub const m_Entity_nHandshake: usize = 0x784;
                pub const m_Entity_nEnvCubeMapArrayIndex: usize = 0x788;
                pub const m_Entity_nPriority: usize = 0x78C;
                pub const m_Entity_bStartDisabled: usize = 0x790;
                pub const m_Entity_flEdgeFadeDist: usize = 0x794;
                pub const m_Entity_vEdgeFadeDists: usize = 0x798;
                pub const m_Entity_nLightProbeSizeX: usize = 0x7A4;
                pub const m_Entity_nLightProbeSizeY: usize = 0x7A8;
                pub const m_Entity_nLightProbeSizeZ: usize = 0x7AC;
                pub const m_Entity_nLightProbeAtlasX: usize = 0x7B0;
                pub const m_Entity_nLightProbeAtlasY: usize = 0x7B4;
                pub const m_Entity_nLightProbeAtlasZ: usize = 0x7B8;
                pub const m_Entity_bEnabled: usize = 0x7D1;
            };


            pub const CCSGO_EndOfMatchLineupEnd = struct {
            };


            pub const C_MultiplayRules = struct {
            };


            pub const CPlayer_AutoaimServices = struct {
            };


            pub const C_LightDirectionalEntity = struct {
            };


            pub const C_BaseEntity = struct {
                pub const m_CBodyComponent: usize = 0x30;
                pub const m_NetworkTransmitComponent: usize = 0x38;
                pub const m_nLastThinkTick: usize = 0x328;
                pub const m_pGameSceneNode: usize = 0x330;
                pub const m_pRenderComponent: usize = 0x338;
                pub const m_pCollision: usize = 0x340;
                pub const m_iMaxHealth: usize = 0x348;
                pub const m_iHealth: usize = 0x34C;
                pub const m_flDamageAccumulator: usize = 0x350;
                pub const m_lifeState: usize = 0x354;
                pub const m_bTakesDamage: usize = 0x355;
                pub const m_nTakeDamageFlags: usize = 0x358;
                pub const m_nPlatformType: usize = 0x360;
                pub const m_ubInterpolationFrame: usize = 0x361;
                pub const m_hSceneObjectController: usize = 0x364;
                pub const m_nNoInterpolationTick: usize = 0x368;
                pub const m_nVisibilityNoInterpolationTick: usize = 0x36C;
                pub const m_flProxyRandomValue: usize = 0x370;
                pub const m_iEFlags: usize = 0x374;
                pub const m_nWaterType: usize = 0x378;
                pub const m_bInterpolateEvenWithNoModel: usize = 0x379;
                pub const m_bPredictionEligible: usize = 0x37A;
                pub const m_bApplyLayerMatchIDToModel: usize = 0x37B;
                pub const m_tokLayerMatchID: usize = 0x37C;
                pub const m_nSubclassID: usize = 0x380;
                pub const m_nSimulationTick: usize = 0x390;
                pub const m_iCurrentThinkContext: usize = 0x394;
                pub const m_aThinkFunctions: usize = 0x398;
                pub const m_bDisabledContextThinks: usize = 0x3B0;
                pub const m_flAnimTime: usize = 0x3B4;
                pub const m_flSimulationTime: usize = 0x3B8;
                pub const m_nSceneObjectOverrideFlags: usize = 0x3BC;
                pub const m_bHasSuccessfullyInterpolated: usize = 0x3BD;
                pub const m_bHasAddedVarsToInterpolation: usize = 0x3BE;
                pub const m_bRenderEvenWhenNotSuccessfullyInterpolated: usize = 0x3BF;
                pub const m_nInterpolationLatchDirtyFlags: usize = 0x3C0;
                pub const m_ListEntry: usize = 0x3C8;
                pub const m_flCreateTime: usize = 0x3E0;
                pub const m_EntClientFlags: usize = 0x3E4;
                pub const m_bClientSideRagdoll: usize = 0x3E6;
                pub const m_iTeamNum: usize = 0x3E7;
                pub const m_spawnflags: usize = 0x3E8;
                pub const m_nNextThinkTick: usize = 0x3EC;
                pub const m_fFlags: usize = 0x3F4;
                pub const m_vecAbsVelocity: usize = 0x3F8;
                pub const m_vecServerVelocity: usize = 0x404;
                pub const m_vecVelocity: usize = 0x430;
                pub const m_vecBaseVelocity: usize = 0x510;
                pub const m_hEffectEntity: usize = 0x51C;
                pub const m_hOwnerEntity: usize = 0x520;
                pub const m_MoveCollide: usize = 0x524;
                pub const m_MoveType: usize = 0x525;
                pub const m_nActualMoveType: usize = 0x526;
                pub const m_flWaterLevel: usize = 0x528;
                pub const m_fEffects: usize = 0x52C;
                pub const m_hGroundEntity: usize = 0x530;
                pub const m_nGroundBodyIndex: usize = 0x534;
                pub const m_flFriction: usize = 0x538;
                pub const m_flElasticity: usize = 0x53C;
                pub const m_flGravityScale: usize = 0x540;
                pub const m_flTimeScale: usize = 0x544;
                pub const m_bAnimatedEveryTick: usize = 0x548;
                pub const m_bGravityDisabled: usize = 0x549;
                pub const m_flNavIgnoreUntilTime: usize = 0x54C;
                pub const m_hThink: usize = 0x550;
                pub const m_fBBoxVisFlags: usize = 0x560;
                pub const m_flActualGravityScale: usize = 0x564;
                pub const m_bGravityActuallyDisabled: usize = 0x568;
                pub const m_bPredictable: usize = 0x569;
                pub const m_bRenderWithViewModels: usize = 0x56A;
                pub const m_nFirstPredictableCommand: usize = 0x56C;
                pub const m_nLastPredictableCommand: usize = 0x570;
                pub const m_hOldMoveParent: usize = 0x574;
                pub const m_Particles: usize = 0x578;
                pub const m_vecAngVelocity: usize = 0x5A8;
                pub const m_DataChangeEventRef: usize = 0x5B4;
                pub const m_dependencies: usize = 0x5B8;
                pub const m_nCreationTick: usize = 0x5D0;
                pub const m_bAnimTimeChanged: usize = 0x5E1;
                pub const m_bSimulationTimeChanged: usize = 0x5E2;
                pub const m_sUniqueHammerID: usize = 0x5F0;
                pub const m_nBloodType: usize = 0x5F8;
            };





            pub const ActiveModelConfig_t = struct {
                pub const m_Handle: usize = 0x30;
                pub const m_Name: usize = 0x38;
                pub const m_AssociatedEntities: usize = 0x40;
                pub const m_AssociatedEntityNames: usize = 0x58;
            };


            pub const C_WeaponSSG08 = struct {
            };






            pub const CPulseCell_Value_Curve = struct {
                pub const m_Curve: usize = 0x48;
            };


            pub const C_Chicken = struct {
                pub const m_leader: usize = 0x14C0;
                pub const m_owner: usize = 0x14C4;
                pub const m_AttributeManager: usize = 0x14C8;
                pub const m_bAttributesInitialized: usize = 0x1AD8;
                pub const m_hWaterWakeParticles: usize = 0x1ADC;
                pub const m_bIsPreviewModel: usize = 0x1AE0;
                pub const m_bSpawnDyingParticles: usize = 0x1B98;
            };


            pub const C_BasePlayerPawn = struct {
                pub const m_pWeaponServices: usize = 0x12F0;
                pub const m_pItemServices: usize = 0x12F8;
                pub const m_pAutoaimServices: usize = 0x1300;
                pub const m_pObserverServices: usize = 0x1308;
                pub const m_pWaterServices: usize = 0x1310;
                pub const m_pUseServices: usize = 0x1318;
                pub const m_pFlashlightServices: usize = 0x1320;
                pub const m_pCameraServices: usize = 0x1328;
                pub const m_pMovementServices: usize = 0x1330;
                pub const m_ServerViewAngleChanges: usize = 0x1340;
                pub const v_angle: usize = 0x13A8;
                pub const v_anglePrevious: usize = 0x13B4;
                pub const m_iHideHUD: usize = 0x13C0;
                pub const m_skybox3d: usize = 0x13C8;
                pub const m_flDeathTime: usize = 0x1458;
                pub const m_vecPredictionError: usize = 0x1460;
                pub const m_flPredictionErrorTime: usize = 0x146C;
                pub const m_vecLastCameraSetupLocalOrigin: usize = 0x148C;
                pub const m_flLastCameraSetupTime: usize = 0x1498;
                pub const m_flFOVSensitivityAdjust: usize = 0x149C;
                pub const m_flMouseSensitivity: usize = 0x14A0;
                pub const m_vOldOrigin: usize = 0x14A4;
                pub const m_flOldSimulationTime: usize = 0x14B0;
                pub const m_nLastExecutedCommandNumber: usize = 0x14B4;
                pub const m_nLastExecutedCommandTick: usize = 0x14B8;
                pub const m_hController: usize = 0x14BC;
                pub const m_hDefaultController: usize = 0x14C0;
                pub const m_bIsSwappingToPredictableController: usize = 0x14C4;
            };


            pub const C_SoundOpvarSetAABBEntity = struct {
            };


            pub const C_WeaponBizon = struct {
            };


            pub const C_StattrakModule = struct {
                pub const m_bKnife: usize = 0x1270;
            };


            pub const CCSObserver_CameraServices = struct {
                pub const m_hPrevPostProcessingVolume: usize = 0x2B0;
            };


            pub const CEnvSoundscapeProxy = struct {
                pub const m_MainSoundscapeName: usize = 0x690;
            };


            pub const C_SoundEventEntity = struct {
                pub const m_bStartOnSpawn: usize = 0x600;
                pub const m_bToLocalPlayer: usize = 0x601;
                pub const m_bStopOnNew: usize = 0x602;
                pub const m_bSaveRestore: usize = 0x603;
                pub const m_bSavedIsPlaying: usize = 0x604;
                pub const m_flSavedElapsedTime: usize = 0x608;
                pub const m_iszSourceEntityName: usize = 0x610;
                pub const m_iszAttachmentName: usize = 0x618;
                pub const m_onGUIDChanged: usize = 0x620;
                pub const m_onSoundFinished: usize = 0x650;
                pub const m_flClientCullRadius: usize = 0x668;
                pub const m_iszSoundName: usize = 0x698;
                pub const m_hSource: usize = 0x6B4;
                pub const m_nEntityIndexSelection: usize = 0x6B8;
                pub const m_bClientSideOnly: usize = 0x0;
            };





            pub const CPulseCell_Inflow_EventHandler = struct {
                pub const m_EventName: usize = 0x80;
            };


            pub const C_LightOrthoEntity = struct {
            };





            pub const CPulseCell_BaseFlow = struct {
            };


            pub const CBombTarget = struct {
                pub const m_bBombPlantedHere: usize = 0x1180;
            };


            pub const C_Knife = struct {
                pub const m_bFirstAttack: usize = 0x1F60;
            };


            pub const C_CSGO_TerroristWingmanIntroCamera = struct {
            };





            pub const CSkeletonInstance = struct {
                pub const m_modelState: usize = 0x140;
                pub const m_bUseParentRenderBounds: usize = 0x3F0;
                pub const m_bDisableSolidCollisionsForHierarchy: usize = 0x3F1;
                pub const m_bDirtyMotionType: usize = 0x3F2;
                pub const m_bIsGeneratingLatchedParentSpaceState: usize = 0x3F3;
                pub const m_materialGroup: usize = 0x3F8;
                pub const m_nHitboxSet: usize = 0x3FC;
            };


            pub const CEntityComponent = struct {
            };


            pub const C_ItemDogtags = struct {
                pub const m_OwningPlayer: usize = 0x1A18;
                pub const m_KillingPlayer: usize = 0x1A1C;
            };


            pub const C_LateUpdatedAnimating = struct {
            };


            pub const C_CSGO_TeamPreviewCameraBone = struct {
            };





            pub const CPulseCell_Outflow_CycleShuffled__InstanceState_t = struct {
                pub const m_Shuffle: usize = 0x0;
                pub const m_nNextShuffle: usize = 0x20;
            };





            pub const CPulseCell_BaseLerp__CursorState_t = struct {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
            };


            pub const C_BaseClientUIEntity = struct {
                pub const m_bEnabled: usize = 0x10A0;
                pub const m_DialogXMLName: usize = 0x10A8;
                pub const m_PanelClassName: usize = 0x10B0;
                pub const m_PanelID: usize = 0x10B8;
            };


            pub const C_WeaponUSPSilencer = struct {
            };


            pub const C_MolotovProjectile = struct {
                pub const m_bIsIncGrenade: usize = 0x1348;
            };


            pub const C_TriggerLerpObject = struct {
            };


            pub const C_WeaponRevolver = struct {
            };


            pub const C_WeaponElite = struct {
            };


            pub const C_DynamicPropAlias_cable_dynamic = struct {
            };


            pub const CBaseProp = struct {
                pub const m_bModelOverrodeBlockLOS: usize = 0x1268;
                pub const m_iShapeType: usize = 0x126C;
                pub const m_bConformToCollisionBounds: usize = 0x1270;
                pub const m_mPreferredCatchTransform: usize = 0x1280;
            };


            pub const CInfoOffscreenPanoramaTexture = struct {
                pub const m_bDisabled: usize = 0x600;
                pub const m_bEnableMipGen: usize = 0x601;
                pub const m_nResolutionX: usize = 0x604;
                pub const m_nResolutionY: usize = 0x608;
                pub const m_szPanelType: usize = 0x610;
                pub const m_szLayoutFileName: usize = 0x618;
                pub const m_RenderAttrName: usize = 0x620;
                pub const m_TargetEntities: usize = 0x628;
                pub const m_nTargetChangeCount: usize = 0x640;
                pub const m_vecCSSClasses: usize = 0x648;
                pub const m_szTargetsName: usize = 0x660;
                pub const m_AdditionalTargetEntities: usize = 0x668;
                pub const m_bCheckCSSClasses: usize = 0x7E0;
            };







            pub const CCSWeaponBaseVData = struct {
                pub const m_WeaponType: usize = 0x520;
                pub const m_WeaponCategory: usize = 0x524;
                pub const m_szAnimSkeleton: usize = 0x528;
                pub const m_vecMuzzlePos0: usize = 0x608;
                pub const m_vecMuzzlePos1: usize = 0x614;
                pub const m_szTracerParticle: usize = 0x620;
                pub const m_GearSlot: usize = 0x700;
                pub const m_GearSlotPosition: usize = 0x704;
                pub const m_DefaultLoadoutSlot: usize = 0x708;
                pub const m_nPrice: usize = 0x70C;
                pub const m_nKillAward: usize = 0x710;
                pub const m_nPrimaryReserveAmmoMax: usize = 0x714;
                pub const m_nSecondaryReserveAmmoMax: usize = 0x718;
                pub const m_bMeleeWeapon: usize = 0x71C;
                pub const m_bHasBurstMode: usize = 0x71D;
                pub const m_bIsRevolver: usize = 0x71E;
                pub const m_bCannotShootUnderwater: usize = 0x71F;
                pub const m_szName: usize = 0x720;
                pub const m_eSilencerType: usize = 0x728;
                pub const m_bShowCrosshair: usize = 0x72C;
                pub const m_bIsFullAuto: usize = 0x72D;
                pub const m_nNumBullets: usize = 0x730;
                pub const m_bReloadsSingleShells: usize = 0x734;
                pub const m_flCycleTime: usize = 0x738;
                pub const m_flCycleTimeWhenInBurstMode: usize = 0x740;
                pub const m_flTimeBetweenBurstShots: usize = 0x744;
                pub const m_flMaxSpeed: usize = 0x748;
                pub const m_flSpread: usize = 0x750;
                pub const m_flInaccuracyCrouch: usize = 0x758;
                pub const m_flInaccuracyStand: usize = 0x760;
                pub const m_flInaccuracyJump: usize = 0x768;
                pub const m_flInaccuracyLand: usize = 0x770;
                pub const m_flInaccuracyLadder: usize = 0x778;
                pub const m_flInaccuracyFire: usize = 0x780;
                pub const m_flInaccuracyMove: usize = 0x788;
                pub const m_flRecoilAngle: usize = 0x790;
                pub const m_flRecoilAngleVariance: usize = 0x798;
                pub const m_flRecoilMagnitude: usize = 0x7A0;
                pub const m_flRecoilMagnitudeVariance: usize = 0x7A8;
                pub const m_nTracerFrequency: usize = 0x7B0;
                pub const m_flInaccuracyJumpInitial: usize = 0x7B8;
                pub const m_flInaccuracyJumpApex: usize = 0x7BC;
                pub const m_flInaccuracyReload: usize = 0x7C0;
                pub const m_flDeployDuration: usize = 0x7C4;
                pub const m_flDisallowAttackAfterReloadStartDuration: usize = 0x7C8;
                pub const m_nBurstShotCount: usize = 0x7CC;
                pub const m_bAllowBurstHolster: usize = 0x7D0;
                pub const m_nRecoilSeed: usize = 0x7D4;
                pub const m_nSpreadSeed: usize = 0x7D8;
                pub const m_flAttackMovespeedFactor: usize = 0x7DC;
                pub const m_flInaccuracyPitchShift: usize = 0x7E0;
                pub const m_flInaccuracyAltSoundThreshold: usize = 0x7E4;
                pub const m_szUseRadioSubtitle: usize = 0x7E8;
                pub const m_bUnzoomsAfterShot: usize = 0x7F0;
                pub const m_bHideViewModelWhenZoomed: usize = 0x7F1;
                pub const m_nZoomLevels: usize = 0x7F4;
                pub const m_nZoomFOV1: usize = 0x7F8;
                pub const m_nZoomFOV2: usize = 0x7FC;
                pub const m_flZoomTime0: usize = 0x800;
                pub const m_flZoomTime1: usize = 0x804;
                pub const m_flZoomTime2: usize = 0x808;
                pub const m_flIronSightPullUpSpeed: usize = 0x80C;
                pub const m_flIronSightPutDownSpeed: usize = 0x810;
                pub const m_flIronSightFOV: usize = 0x814;
                pub const m_flIronSightPivotForward: usize = 0x818;
                pub const m_flIronSightLooseness: usize = 0x81C;
                pub const m_nDamage: usize = 0x820;
                pub const m_flHeadshotMultiplier: usize = 0x824;
                pub const m_flArmorRatio: usize = 0x828;
                pub const m_flPenetration: usize = 0x82C;
                pub const m_flRange: usize = 0x830;
                pub const m_flRangeModifier: usize = 0x834;
                pub const m_flFlinchVelocityModifierLarge: usize = 0x838;
                pub const m_flFlinchVelocityModifierSmall: usize = 0x83C;
                pub const m_flRecoveryTimeCrouch: usize = 0x840;
                pub const m_flRecoveryTimeStand: usize = 0x844;
                pub const m_flRecoveryTimeCrouchFinal: usize = 0x848;
                pub const m_flRecoveryTimeStandFinal: usize = 0x84C;
                pub const m_nRecoveryTransitionStartBullet: usize = 0x850;
                pub const m_nRecoveryTransitionEndBullet: usize = 0x854;
                pub const m_flThrowVelocity: usize = 0x858;
                pub const m_vSmokeColor: usize = 0x85C;
                pub const m_szAnimClass: usize = 0x868;
            };


            pub const CAttributeManager = struct {
                pub const m_Providers: usize = 0x8;
                pub const m_iReapplyProvisionParity: usize = 0x20;
                pub const m_hOuter: usize = 0x24;
                pub const m_bPreventLoopback: usize = 0x28;
                pub const m_ProviderType: usize = 0x2C;
                pub const m_CachedResults: usize = 0x30;
            };


            pub const SignatureOutflow_Continue = struct {
            };


            pub const CInfoTarget = struct {
            };


            pub const CPlayer_CameraServices = struct {
                pub const m_vecCsViewPunchAngle: usize = 0x48;
                pub const m_nCsViewPunchAngleTick: usize = 0x54;
                pub const m_flCsViewPunchAngleTickRatio: usize = 0x58;
                pub const m_PlayerFog: usize = 0x60;
                pub const m_hColorCorrectionCtrl: usize = 0xA0;
                pub const m_hViewEntity: usize = 0xA4;
                pub const m_hTonemapController: usize = 0xA8;
                pub const m_audio: usize = 0xB0;
                pub const m_PostProcessingVolumes: usize = 0x128;
                pub const m_flOldPlayerZ: usize = 0x140;
                pub const m_flOldPlayerViewOffsetZ: usize = 0x144;
                pub const m_CurrentFog: usize = 0x148;
                pub const m_hOldFogController: usize = 0x1B0;
                pub const m_bOverrideFogColor: usize = 0x1B4;
                pub const m_OverrideFogColor: usize = 0x1BC;
                pub const m_bOverrideFogStartEnd: usize = 0x1D0;
                pub const m_fOverrideFogStart: usize = 0x1D8;
                pub const m_fOverrideFogEnd: usize = 0x1EC;
                pub const m_hActivePostProcessingVolume: usize = 0x200;
                pub const m_angDemoViewAngles: usize = 0x208;
            };





            pub const CPulseCell_Timeline = struct {
                pub const m_TimelineEvents: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            };





            pub const CPulseCell_Inflow_EntOutputHandler = struct {
                pub const m_SourceEntity: usize = 0x80;
                pub const m_SourceOutput: usize = 0x90;
                pub const m_ExpectedParamType: usize = 0xA0;
            };


            pub const C_BaseCSGrenade = struct {
                pub const m_bClientPredictDelete: usize = 0x1F60;
                pub const m_bRedraw: usize = 0x1F61;
                pub const m_bIsHeldByPlayer: usize = 0x1F62;
                pub const m_bPinPulled: usize = 0x1F63;
                pub const m_bJumpThrow: usize = 0x1F64;
                pub const m_bThrowAnimating: usize = 0x1F65;
                pub const m_fThrowTime: usize = 0x1F68;
                pub const m_flThrowStrength: usize = 0x1F70;
                pub const m_fDropTime: usize = 0x1FE8;
                pub const m_fPinPullTime: usize = 0x1FEC;
                pub const m_bJustPulledPin: usize = 0x1FF0;
                pub const m_nNextHoldTick: usize = 0x1FF4;
                pub const m_flNextHoldFrac: usize = 0x1FF8;
                pub const m_hSwitchToWeaponAfterThrow: usize = 0x1FFC;
            };


            pub const CFilterAttributeInt = struct {
                pub const m_sAttributeName: usize = 0x638;
            };


            pub const CPointTemplate = struct {
                pub const m_iszWorldName: usize = 0x600;
                pub const m_iszSource2EntityLumpName: usize = 0x608;
                pub const m_iszEntityFilterName: usize = 0x610;
                pub const m_flTimeoutInterval: usize = 0x618;
                pub const m_bAsynchronouslySpawnEntities: usize = 0x61C;
                pub const m_clientOnlyEntityBehavior: usize = 0x620;
                pub const m_ownerSpawnGroupType: usize = 0x624;
                pub const m_createdSpawnGroupHandles: usize = 0x628;
                pub const m_SpawnedEntityHandles: usize = 0x640;
                pub const m_ScriptSpawnCallback: usize = 0x658;
                pub const m_ScriptCallbackScope: usize = 0x660;
                pub const m_OnEntitySpawned: usize = 0x668;
            };


            pub const CPlayer_FlashlightServices = struct {
            };


            pub const CCSPlayerController = struct {
                pub const m_pInGameMoneyServices: usize = 0x818;
                pub const m_pInventoryServices: usize = 0x820;
                pub const m_pActionTrackingServices: usize = 0x828;
                pub const m_pDamageServices: usize = 0x830;
                pub const m_iPing: usize = 0x838;
                pub const m_bHasCommunicationAbuseMute: usize = 0x83C;
                pub const m_uiCommunicationMuteFlags: usize = 0x840;
                pub const m_szCrosshairCodes: usize = 0x848;
                pub const m_iPendingTeamNum: usize = 0x850;
                pub const m_flForceTeamTime: usize = 0x854;
                pub const m_iCompTeammateColor: usize = 0x858;
                pub const m_bEverPlayedOnTeam: usize = 0x85C;
                pub const m_flPreviousForceJoinTeamTime: usize = 0x860;
                pub const m_szClan: usize = 0x868;
                pub const m_unClanId32bit: usize = 0x870;
                pub const m_sSanitizedPlayerName: usize = 0x878;
                pub const m_sSanitizedClanTag: usize = 0x880;
                pub const m_iCoachingTeam: usize = 0x888;
                pub const m_nPlayerDominated: usize = 0x890;
                pub const m_nPlayerDominatingMe: usize = 0x898;
                pub const m_iCompetitiveRanking: usize = 0x8A0;
                pub const m_iCompetitiveWins: usize = 0x8A4;
                pub const m_iCompetitiveRankType: usize = 0x8A8;
                pub const m_iCompetitiveRankingPredicted_Win: usize = 0x8AC;
                pub const m_iCompetitiveRankingPredicted_Loss: usize = 0x8B0;
                pub const m_iCompetitiveRankingPredicted_Tie: usize = 0x8B4;
                pub const m_nEndMatchNextMapVote: usize = 0x8B8;
                pub const m_unActiveQuestId: usize = 0x8BC;
                pub const m_rtActiveMissionPeriod: usize = 0x8C0;
                pub const m_nQuestProgressReason: usize = 0x8C4;
                pub const m_unPlayerTvControlFlags: usize = 0x8C8;
                pub const m_iDraftIndex: usize = 0x8F8;
                pub const m_msQueuedModeDisconnectionTimestamp: usize = 0x8FC;
                pub const m_uiAbandonRecordedReason: usize = 0x900;
                pub const m_eNetworkDisconnectionReason: usize = 0x904;
                pub const m_bCannotBeKicked: usize = 0x908;
                pub const m_bEverFullyConnected: usize = 0x909;
                pub const m_bAbandonAllowsSurrender: usize = 0x90A;
                pub const m_bAbandonOffersInstantSurrender: usize = 0x90B;
                pub const m_bDisconnection1MinWarningPrinted: usize = 0x90C;
                pub const m_bScoreReported: usize = 0x90D;
                pub const m_nDisconnectionTick: usize = 0x910;
                pub const m_bControllingBot: usize = 0x920;
                pub const m_bHasControlledBotThisRound: usize = 0x921;
                pub const m_bHasBeenControlledByPlayerThisRound: usize = 0x922;
                pub const m_nBotsControlledThisRound: usize = 0x924;
                pub const m_bCanControlObservedBot: usize = 0x928;
                pub const m_hPlayerPawn: usize = 0x92C;
                pub const m_hObserverPawn: usize = 0x930;
                pub const m_bPawnIsAlive: usize = 0x934;
                pub const m_iPawnHealth: usize = 0x938;
                pub const m_iPawnArmor: usize = 0x93C;
                pub const m_bPawnHasDefuser: usize = 0x940;
                pub const m_bPawnHasHelmet: usize = 0x941;
                pub const m_nPawnCharacterDefIndex: usize = 0x942;
                pub const m_iPawnLifetimeStart: usize = 0x944;
                pub const m_iPawnLifetimeEnd: usize = 0x948;
                pub const m_iPawnBotDifficulty: usize = 0x94C;
                pub const m_hOriginalControllerOfCurrentPawn: usize = 0x950;
                pub const m_iScore: usize = 0x954;
                pub const m_recentKillQueue: usize = 0x958;
                pub const m_nFirstKill: usize = 0x960;
                pub const m_nKillCount: usize = 0x961;
                pub const m_bMvpNoMusic: usize = 0x962;
                pub const m_eMvpReason: usize = 0x964;
                pub const m_iMusicKitID: usize = 0x968;
                pub const m_iMusicKitMVPs: usize = 0x96C;
                pub const m_iMVPs: usize = 0x970;
                pub const m_bIsPlayerNameDirty: usize = 0x974;
                pub const m_bFireBulletsSeedSynchronized: usize = 0x97C;
            };


            pub const C_CSGO_CounterTerroristRushIntroCamera = struct {
            };


            pub const C_CSGO_TeamIntroCounterTerroristPosition = struct {
            };


            pub const C_CSGO_PreviewModel = struct {
                pub const m_defaultAnim: usize = 0x1268;
                pub const m_nDefaultAnimLoopMode: usize = 0x1270;
                pub const m_flInitialModelScale: usize = 0x1274;
                pub const m_sInitialWeaponState: usize = 0x1278;
            };


            pub const C_CSGO_TeamSelectCharacterPosition = struct {
            };





            pub const CPulseCell_Outflow_CycleOrdered__InstanceState_t = struct {
                pub const m_nNextIndex: usize = 0x0;
            };


            pub const CCSObservableElement = struct {
                pub const m_iszObservableModelEntity: usize = 0x618;
                pub const m_hObservableModelEntity: usize = 0x620;
                pub const m_hObservableModelEntity2: usize = 0x624;
                pub const m_nTeamFilter: usize = 0x628;
            };


            pub const C_SoundEventAABBEntity = struct {
                pub const m_vMins: usize = 0x6C0;
                pub const m_vMaxs: usize = 0x6CC;
            };


            pub const CCSPlayer_MovementServices = struct {
                pub const m_AnimationState: usize = 0x310;
                pub const m_bUsingGroundTopologyOffset: usize = 0x3F0;
                pub const m_flUsingGroundTopologyOffsetTransitionSmoothing: usize = 0x3F4;
                pub const m_vecLadderNormal: usize = 0x3F8;
                pub const m_nLadderSurfacePropIndex: usize = 0x404;
                pub const m_bDucked: usize = 0x408;
                pub const m_flDuckAmount: usize = 0x40C;
                pub const m_flDuckSpeed: usize = 0x410;
                pub const m_bDuckOverride: usize = 0x414;
                pub const m_bDesiresDuck: usize = 0x415;
                pub const m_bDucking: usize = 0x416;
                pub const m_flDuckRootOffset: usize = 0x418;
                pub const m_flDuckViewOffset: usize = 0x41C;
                pub const m_flLastDuckTime: usize = 0x420;
                pub const m_flBombPlantViewOffset: usize = 0x424;
                pub const m_vecLastPositionAtFullCrouchSpeed: usize = 0x430;
                pub const m_duckUntilOnGround: usize = 0x438;
                pub const m_bHasWalkMovedSinceLastJump: usize = 0x439;
                pub const m_bInStuckTest: usize = 0x43A;
                pub const m_nTraceCount: usize = 0x648;
                pub const m_StuckLast: usize = 0x64C;
                pub const m_bSpeedCropped: usize = 0x650;
                pub const m_nOldWaterLevel: usize = 0x654;
                pub const m_flWaterEntryTime: usize = 0x658;
                pub const m_vecForward: usize = 0x65C;
                pub const m_vecLeft: usize = 0x668;
                pub const m_vecUp: usize = 0x674;
                pub const m_nGameCodeHasMovedPlayerAfterCommand: usize = 0x680;
                pub const m_fStashGrenadeParameterWhen: usize = 0x684;
                pub const m_bUseFrictionStashedSpeed: usize = 0x688;
                pub const m_flUseFrictionStashedSpeedUntilFrac: usize = 0x68C;
                pub const m_flFrictionStashedSpeed: usize = 0x690;
                pub const m_flStamina: usize = 0x694;
                pub const m_flHeightAtJumpStart: usize = 0x698;
                pub const m_flMaxJumpHeightThisJump: usize = 0x69C;
                pub const m_flMaxJumpHeightLastJump: usize = 0x6A0;
                pub const m_flStaminaAtJumpStart: usize = 0x6A4;
                pub const m_flVelMulAtJumpStart: usize = 0x6A8;
                pub const m_flAccumulatedJumpError: usize = 0x6AC;
                pub const m_LegacyJump: usize = 0x6B0;
                pub const m_ModernJump: usize = 0x6C8;
                pub const m_nLastJumpTick: usize = 0x700;
                pub const m_flLastJumpFrac: usize = 0x704;
                pub const m_flLastJumpVelocityZ: usize = 0x708;
                pub const m_bJumpApexPending: usize = 0x70C;
                pub const m_flTicksSinceLastSurfingDetected: usize = 0x710;
                pub const m_bWasSurfing: usize = 0x714;
                pub const m_vecWalkWishVel: usize = 0x7A4;
                pub const m_bHasEverProcessedCommand: usize = 0xFD0;
            };


            pub const SellbackPurchaseEntry_t = struct {
                pub const m_unDefIdx: usize = 0x30;
                pub const m_nCost: usize = 0x34;
                pub const m_nPrevArmor: usize = 0x38;
                pub const m_bPrevHelmet: usize = 0x3C;
                pub const m_hItem: usize = 0x40;
            };


            pub const C_TintController = struct {
            };


            pub const C_WeaponBaseItem = struct {
                pub const m_bSequenceInProgress: usize = 0x1F60;
                pub const m_bRedraw: usize = 0x1F61;
            };


            pub const CWaterSplasher = struct {
            };


            pub const C_FuncBrush = struct {
            };





            pub const PhysicsRagdollPose_t = struct {
                pub const m_RelativeTransforms: usize = 0x8;
                pub const m_hOwner: usize = 0x20;
                pub const m_bSetFromDebugHistory: usize = 0x24;
            };





            pub const CPropDataComponent = struct {
                pub const m_flDmgModBullet: usize = 0x10;
                pub const m_flDmgModClub: usize = 0x14;
                pub const m_flDmgModExplosive: usize = 0x18;
                pub const m_flDmgModFire: usize = 0x1C;
                pub const m_iszPhysicsDamageTableName: usize = 0x20;
                pub const m_iszBasePropData: usize = 0x28;
                pub const m_nInteractions: usize = 0x30;
                pub const m_bSpawnMotionDisabled: usize = 0x34;
                pub const m_nDisableTakePhysicsDamageSpawnFlag: usize = 0x38;
                pub const m_nMotionDisabledSpawnFlag: usize = 0x3C;
            };





            pub const CPulseCell_LimitCount__InstanceState_t = struct {
                pub const m_nCurrentCount: usize = 0x0;
            };


            pub const C_WeaponCZ75a = struct {
                pub const m_bMagazineRemoved: usize = 0x1F90;
            };


            pub const C_DynamicLight = struct {
                pub const m_Flags: usize = 0x1098;
                pub const m_LightStyle: usize = 0x1099;
                pub const m_Radius: usize = 0x109C;
                pub const m_Exponent: usize = 0x10A0;
                pub const m_InnerAngle: usize = 0x10A4;
                pub const m_OuterAngle: usize = 0x10A8;
                pub const m_SpotRadius: usize = 0x10AC;
            };





            pub const CCS2PawnGraphController = struct {
                pub const m_bIsDefusing: usize = 0x2D8;
                pub const m_moveType: usize = 0x2F0;
                pub const m_moveDirectionID: usize = 0x308;
                pub const m_flMoveSpeedX: usize = 0x320;
                pub const m_flMoveSpeedY: usize = 0x338;
                pub const m_flMoveSpeedHorizontal: usize = 0x350;
                pub const m_flPreviousMoveSpeedHorizontal: usize = 0x368;
                pub const m_flCrouchAmount: usize = 0x380;
                pub const m_bIsWalking: usize = 0x398;
                pub const m_flWeaponDropAmount: usize = 0x3B0;
                pub const m_groundAction: usize = 0x3C8;
                pub const m_groundActionDirectionID: usize = 0x3E0;
                pub const m_flGroundTurnAngleOrVelocity: usize = 0x3F8;
                pub const m_flLadderCycle: usize = 0x410;
                pub const m_flLadderYaw: usize = 0x428;
                pub const m_flLadderYawBackwards: usize = 0x440;
                pub const m_airAction: usize = 0x458;
                pub const m_flAirHeightAboveGround: usize = 0x470;
                pub const m_leftFootTarget: usize = 0x488;
                pub const m_rightFootTarget: usize = 0x4A0;
                pub const m_flFlashedAmount: usize = 0x4B8;
                pub const m_flAimPitchAngle: usize = 0x4D0;
                pub const m_flAimYawAngle: usize = 0x4E8;
                pub const m_flinchHead: usize = 0x500;
                pub const m_flinchHeadRestart: usize = 0x518;
                pub const m_flinchBody: usize = 0x530;
                pub const m_flinchBodyRestart: usize = 0x548;
                pub const m_flinchIsOnFire: usize = 0x560;
            };





            pub const EngineCountdownTimer = struct {
                pub const m_duration: usize = 0x8;
                pub const m_timestamp: usize = 0xC;
                pub const m_timescale: usize = 0x10;
            };


            pub const C_SoundEventSphereEntity = struct {
                pub const m_flRadius: usize = 0x6C0;
            };


            pub const CCSPlayerController_DamageServices = struct {
                pub const m_nSendUpdate: usize = 0x40;
                pub const m_DamageList: usize = 0x48;
            };


            pub const C_CSGO_TeamPreviewModel = struct {
            };


            pub const C_TonemapController2Alias_env_tonemap_controller2 = struct {
            };


            pub const C_Inferno = struct {
                pub const m_nfxFireDamageEffect: usize = 0x10D8;
                pub const m_hInfernoPointsSnapshot: usize = 0x10E0;
                pub const m_hInfernoFillerPointsSnapshot: usize = 0x10E8;
                pub const m_hInfernoOutlinePointsSnapshot: usize = 0x10F0;
                pub const m_hInfernoClimbingOutlinePointsSnapshot: usize = 0x10F8;
                pub const m_hInfernoDecalsSnapshot: usize = 0x1100;
                pub const m_firePositions: usize = 0x1108;
                pub const m_fireParentPositions: usize = 0x1408;
                pub const m_bFireIsBurning: usize = 0x1708;
                pub const m_BurnNormal: usize = 0x1748;
                pub const m_fireCount: usize = 0x1A48;
                pub const m_nInfernoType: usize = 0x1A4C;
                pub const m_nFireLifetime: usize = 0x1A50;
                pub const m_bInPostEffectTime: usize = 0x1A54;
                pub const m_lastFireCount: usize = 0x1A58;
                pub const m_nFireEffectTickBegin: usize = 0x1A5C;
                pub const m_drawableCount: usize = 0x8660;
                pub const m_blosCheck: usize = 0x8664;
                pub const m_nlosperiod: usize = 0x8668;
                pub const m_maxFireHalfWidth: usize = 0x866C;
                pub const m_maxFireHeight: usize = 0x8670;
                pub const m_minBounds: usize = 0x8674;
                pub const m_maxBounds: usize = 0x8680;
                pub const m_flLastGrassBurnThink: usize = 0x868C;
            };


            pub const CFilterLOS = struct {
            };


            pub const CPointOrient = struct {
                pub const m_iszSpawnTargetName: usize = 0x600;
                pub const m_hTarget: usize = 0x608;
                pub const m_bActive: usize = 0x60C;
                pub const m_nGoalDirection: usize = 0x610;
                pub const m_nConstraint: usize = 0x614;
                pub const m_flMaxTurnRate: usize = 0x618;
                pub const m_flLastGameTime: usize = 0x61C;
            };


            pub const C_GlobalLight = struct {
                pub const m_WindClothForceHandle: usize = 0xAC0;
            };


            pub const C_EnvWindClientside = struct {
                pub const m_EnvWindShared: usize = 0x600;
            };





            pub const sky3dparams_t = struct {
                pub const scale: usize = 0x8;
                pub const origin: usize = 0xC;
                pub const bClip3DSkyBoxNearToWorldFar: usize = 0x18;
                pub const flClip3DSkyBoxNearToWorldFarOffset: usize = 0x1C;
                pub const fog: usize = 0x20;
                pub const m_nWorldGroupID: usize = 0x88;
            };


            pub const C_FlashbangProjectile = struct {
            };


            pub const C_SoundEventConeEntity = struct {
                pub const m_flEmitterAngle: usize = 0x6C0;
                pub const m_flSweetSpotAngle: usize = 0x6C4;
                pub const m_flAttenMin: usize = 0x6C8;
                pub const m_flAttenMax: usize = 0x6CC;
                pub const m_iszParameterName: usize = 0x6D0;
            };





            pub const CDestructiblePartsComponent = struct {
                pub const __m_pChainEntity: usize = 0x0;
                pub const m_vecDamageTakenByHitGroup: usize = 0x48;
                pub const m_hOwner: usize = 0x60;
                pub const m_pAnimGraphDestructibleGraphController: usize = 0x68;
            };


            pub const C_WeaponP90 = struct {
            };


            pub const C_EnvWind = struct {
                pub const m_EnvWindShared: usize = 0x600;
            };


            pub const C_CSGO_TerroristTeamIntroCamera = struct {
            };





            pub const CPulseCell_Step_DebugLog = struct {
            };


            pub const C_PointDeathcamBounds = struct {
                pub const m_vBoxMins: usize = 0x600;
                pub const m_vBoxMaxs: usize = 0x60C;
                pub const m_flLerpDistance: usize = 0x618;
            };


            pub const CCSPlayerController_ActionTrackingServices = struct {
                pub const m_perRoundStats: usize = 0x40;
                pub const m_matchStats: usize = 0xA8;
                pub const m_iNumRoundKills: usize = 0x128;
                pub const m_iNumRoundKillsHeadshots: usize = 0x12C;
                pub const m_flTotalRoundDamageDealt: usize = 0x130;
            };





            pub const CBodyComponentBaseAnimGraph = struct {
                pub const m_animationController: usize = 0x510;
            };


            pub const C_CSGO_PreviewModelAlias_csgo_item_previewmodel = struct {
            };


            pub const C_InfoInstructorHintHostageRescueZone = struct {
            };






            pub const CPulseCell_BaseYieldingInflow = struct {
                pub const m_BaseFlow_OnAfterCancel: usize = 0x48;
                pub const m_BaseFlow_WhileActive: usize = 0x90;
            };





            pub const PulseNodeDynamicOutflows_t = struct {
                pub const m_Outflows: usize = 0x0;
            };


            pub const C_TriggerBuoyancy = struct {
                pub const m_BuoyancyHelper: usize = 0x1180;
                pub const m_flFluidDensity: usize = 0x1298;
            };


            pub const CPlayer_MovementServices_Humanoid = struct {
                pub const m_flStepSoundTime: usize = 0x258;
                pub const m_flFallVelocity: usize = 0x25C;
                pub const m_groundNormal: usize = 0x260;
                pub const m_flSurfaceFriction: usize = 0x26C;
                pub const m_surfaceProps: usize = 0x270;
                pub const m_nStepside: usize = 0x280;
            };


            pub const CPulseCell_IsRequirementValid__Criteria_t = struct {
                pub const m_bIsValid: usize = 0x0;
            };


            pub const C_WeaponTec9 = struct {
            };


            pub const C_PhysPropClientside = struct {
                pub const m_flTouchDelta: usize = 0x13E0;
                pub const m_fDeathTime: usize = 0x13E4;
                pub const m_vecDamagePosition: usize = 0x13E8;
                pub const m_vecDamageDirection: usize = 0x13F4;
                pub const m_nDamageType: usize = 0x1400;
            };


            pub const C_BaseDoor = struct {
                pub const m_bIsUsable: usize = 0x1098;
            };


            pub const CSMatchStats_t = struct {
                pub const m_iEnemy5Ks: usize = 0x68;
                pub const m_iEnemy4Ks: usize = 0x6C;
                pub const m_iEnemy3Ks: usize = 0x70;
                pub const m_iEnemyKnifeKills: usize = 0x74;
                pub const m_iEnemyTaserKills: usize = 0x78;
            };





            pub const EntityRenderAttribute_t = struct {
                pub const m_ID: usize = 0x30;
                pub const m_Values: usize = 0x34;
            };





            pub const CPulseCell_Inflow_ObservableVariableListener = struct {
                pub const m_nBlackboardReference: usize = 0x80;
                pub const m_bSelfReference: usize = 0x82;
            };


            pub const CCSGO_RushIntroTerroristPosition = struct {
            };


            pub const CHostageRescueZone = struct {
            };





            pub const CModelState = struct {
                pub const m_hModel: usize = 0xA0;
                pub const m_ModelName: usize = 0xA8;
                pub const m_pVPhysicsAggregate: usize = 0xE0;
                pub const m_flRootBoneOffset_x: usize = 0xE8;
                pub const m_flRootBoneOffset_y: usize = 0xEC;
                pub const m_flRootBoneOffset_z: usize = 0xF0;
                pub const m_nRootBoneOffsetResetSerialNumber: usize = 0xF4;
                pub const m_bClientClothCreationSuppressed: usize = 0x110;
                pub const m_nAnimStateNoInterpSerialNumber: usize = 0x200;
                pub const m_MeshGroupMask: usize = 0x208;
                pub const m_nBodyGroupChoices: usize = 0x258;
                pub const m_nIdealMotionType: usize = 0x2A2;
                pub const m_nForceLOD: usize = 0x2A3;
                pub const m_nClothUpdateFlags: usize = 0x2A4;
            };





            pub const CPulseCell_LerpCameraSettings__CursorState_t = struct {
                pub const m_hCamera: usize = 0x8;
                pub const m_OverlaidStart: usize = 0xC;
                pub const m_OverlaidEnd: usize = 0x1C;
            };





            pub const CPulseCell_Outflow_CycleOrdered = struct {
                pub const m_Outputs: usize = 0x48;
            };


            pub const C_CSWeaponBaseGun = struct {
                pub const m_zoomLevel: usize = 0x1F60;
                pub const m_iBurstShotsRemaining: usize = 0x1F64;
                pub const m_iSilencerBodygroup: usize = 0x1F68;
                pub const m_silencedModelIndex: usize = 0x1F78;
                pub const m_inPrecache: usize = 0x1F7C;
                pub const m_bNeedsBoltAction: usize = 0x1F7D;
                pub const m_nRevolverCylinderIdx: usize = 0x1F80;
            };


            pub const C_CSGameRulesProxy = struct {
                pub const m_pGameRules: usize = 0x600;
            };





            pub const CCollisionProperty = struct {
                pub const m_collisionAttribute: usize = 0x10;
                pub const m_vecMins: usize = 0x40;
                pub const m_vecMaxs: usize = 0x4C;
                pub const m_usSolidFlags: usize = 0x5A;
                pub const m_nSolidType: usize = 0x5B;
                pub const m_triggerBloat: usize = 0x5C;
                pub const m_nSurroundType: usize = 0x5D;
                pub const m_CollisionGroup: usize = 0x5E;
                pub const m_nEnablePhysics: usize = 0x5F;
                pub const m_flBoundingRadius: usize = 0x60;
                pub const m_vecSpecifiedSurroundingMins: usize = 0x64;
                pub const m_vecSpecifiedSurroundingMaxs: usize = 0x70;
                pub const m_vecSurroundingMaxs: usize = 0x7C;
                pub const m_vecSurroundingMins: usize = 0x88;
                pub const m_vCapsuleCenter1: usize = 0x94;
                pub const m_vCapsuleCenter2: usize = 0xA0;
                pub const m_flCapsuleRadius: usize = 0xAC;
            };


            pub const C_WeaponP250 = struct {
            };


            pub const CFilterMassGreater = struct {
                pub const m_fFilterMass: usize = 0x638;
            };


            pub const C_ShatterGlassShardPhysics = struct {
                pub const m_ShardDesc: usize = 0x10A0;
            };


            pub const C_EntityDissolve = struct {
                pub const m_flStartTime: usize = 0x10A0;
                pub const m_flFadeInStart: usize = 0x10A4;
                pub const m_flFadeInLength: usize = 0x10A8;
                pub const m_flFadeOutModelStart: usize = 0x10AC;
                pub const m_flFadeOutModelLength: usize = 0x10B0;
                pub const m_flFadeOutStart: usize = 0x10B4;
                pub const m_flFadeOutLength: usize = 0x10B8;
                pub const m_nDissolveType: usize = 0x10BC;
                pub const m_nMagnitude: usize = 0x10C0;
                pub const m_vDissolverOrigin: usize = 0x10C4;
                pub const m_flNextSparkTime: usize = 0x10D0;
                pub const m_bCoreExplode: usize = 0x10D4;
                pub const m_bLinkedToServerEnt: usize = 0x10D5;
            };


            pub const C_SoundOpvarSetOBBEntity = struct {
            };


            pub const CCSCustomPlayerCamera = struct {
                pub const m_hPawn: usize = 0x600;
                pub const m_nCameraMode: usize = 0x604;
                pub const m_hFollowEntity: usize = 0x608;
                pub const m_bFollowEyes: usize = 0x60C;
                pub const m_vecFollowOffset: usize = 0x610;
                pub const m_vecCameraOffset: usize = 0x61C;
                pub const m_bClipCameraOffset: usize = 0x628;
                pub const m_flCameraOffsetReturnStrength: usize = 0x62C;
            };


            pub const CCSGameModeRules_ArmsRace = struct {
                pub const m_WeaponSequence: usize = 0x30;
            };


            pub const C_FuncMonitor = struct {
                pub const m_targetCamera: usize = 0x1098;
                pub const m_nResolutionEnum: usize = 0x10A0;
                pub const m_bRenderShadows: usize = 0x10A4;
                pub const m_bUseUniqueColorTarget: usize = 0x10A5;
                pub const m_brushModelName: usize = 0x10A8;
                pub const m_hTargetCamera: usize = 0x10B0;
                pub const m_bEnabled: usize = 0x10B4;
                pub const m_bDraw3DSkybox: usize = 0x10B5;
            };


            pub const C_ClientRagdoll = struct {
                pub const m_bFadeOut: usize = 0x1268;
                pub const m_bImportant: usize = 0x1269;
                pub const m_flEffectTime: usize = 0x126C;
                pub const m_gibDespawnTime: usize = 0x1270;
                pub const m_iCurrentFriction: usize = 0x1274;
                pub const m_iMinFriction: usize = 0x1278;
                pub const m_iMaxFriction: usize = 0x127C;
                pub const m_iFrictionAnimState: usize = 0x1280;
                pub const m_bReleaseRagdoll: usize = 0x1284;
                pub const m_iEyeAttachment: usize = 0x1285;
                pub const m_bFadingOut: usize = 0x1286;
                pub const m_flScaleEnd: usize = 0x1288;
                pub const m_flScaleTimeStart: usize = 0x12B0;
                pub const m_flScaleTimeEnd: usize = 0x12D8;
            };





            pub const PulseSelectorOutflowList_t = struct {
                pub const m_Outflows: usize = 0x0;
            };





            pub const C_BaseModelEntity__BodyGroupRequest_t = struct {
                pub const m_uRequestID: usize = 0x0;
                pub const m_nGroupName: usize = 0x4;
                pub const m_sChoiceName: usize = 0x8;
                pub const m_nGroup: usize = 0x10;
                pub const m_uChoice: usize = 0x14;
                pub const m_uRefCount: usize = 0x16;
            };





            pub const CPulseCell_PlaySequence__CursorState_t = struct {
                pub const m_hTarget: usize = 0x0;
            };





            pub const CBodyComponentSkeletonInstance = struct {
                pub const m_skeletonInstance: usize = 0x80;
            };


            pub const C_CS2WeaponModuleBase = struct {
            };


            pub const C_CSGO_TeamPreviewCharacterPosition = struct {
                pub const m_nVariant: usize = 0x600;
                pub const m_nRandom: usize = 0x604;
                pub const m_nOrdinal: usize = 0x608;
                pub const m_sWeaponName: usize = 0x610;
                pub const m_xuid: usize = 0x618;
                pub const m_agentItem: usize = 0x620;
                pub const m_glovesItem: usize = 0xBD0;
                pub const m_weaponItem: usize = 0x1180;
                pub const m_petItem: usize = 0x1730;
            };


            pub const C_SmokeGrenadeProjectile = struct {
                pub const m_nSmokeEffectTickBegin: usize = 0x1360;
                pub const m_bDidSmokeEffect: usize = 0x1364;
                pub const m_nRandomSeed: usize = 0x1368;
                pub const m_vSmokeColor: usize = 0x136C;
                pub const m_vSmokeDetonationPos: usize = 0x1378;
                pub const m_VoxelFrameData: usize = 0x1388;
                pub const m_nVoxelFrameDataSize: usize = 0x13A0;
                pub const m_nVoxelUpdate: usize = 0x13A4;
                pub const m_nSmokeLightProbeRegen: usize = 0x13A8;
                pub const m_bSmokeVolumeDataReceived: usize = 0x13A9;
                pub const m_bSmokeEffectSpawned: usize = 0x13AA;
            };





            pub const CScriptComponent = struct {
                pub const m_scriptClassName: usize = 0x30;
            };


            pub const CCSPlayer_BuyServices = struct {
                pub const m_vecSellbackPurchaseEntries: usize = 0x48;
            };


            pub const C_SkyCameraVolumeTarget = struct {
                pub const m_nSkyboxScale: usize = 0x600;
                pub const m_hSkyMaterial: usize = 0x608;
            };


            pub const C_PortraitWorldCallbackHandler = struct {
            };


            pub const C_DynamicProp = struct {
                pub const m_bGraphControllerEnabled: usize = 0x13E0;
                pub const m_bUseHitboxesForRenderBox: usize = 0x13E1;
                pub const m_bUseAnimGraph: usize = 0x13E2;
                pub const m_pOutputAnimBegun: usize = 0x13E8;
                pub const m_pOutputAnimOver: usize = 0x1400;
                pub const m_pOutputAnimLoopCycleOver: usize = 0x1418;
                pub const m_OnAnimReachedStart: usize = 0x1430;
                pub const m_OnAnimReachedEnd: usize = 0x1448;
                pub const m_iszIdleAnim: usize = 0x1460;
                pub const m_nIdleAnimLoopMode: usize = 0x1468;
                pub const m_bRandomizeCycle: usize = 0x146C;
                pub const m_bStartDisabled: usize = 0x146D;
                pub const m_bFiredStartEndOutput: usize = 0x146E;
                pub const m_bForceNpcExclude: usize = 0x146F;
                pub const m_bCreateMovableSurfaceGraph: usize = 0x1470;
                pub const m_bCreateNonSolid: usize = 0x1471;
                pub const m_bIsOverrideProp: usize = 0x1472;
                pub const m_iInitialGlowState: usize = 0x1474;
                pub const m_nGlowRange: usize = 0x1478;
                pub const m_nGlowRangeMin: usize = 0x147C;
                pub const m_glowColor: usize = 0x1480;
                pub const m_nGlowTeam: usize = 0x1484;
                pub const m_iCachedFrameCount: usize = 0x1488;
                pub const m_vecCachedRenderMins: usize = 0x148C;
                pub const m_vecCachedRenderMaxs: usize = 0x1498;
            };


            pub const C_CSTeam = struct {
                pub const m_szTeamMatchStat: usize = 0x6B8;
                pub const m_numMapVictories: usize = 0x8B8;
                pub const m_bSurrendered: usize = 0x8BC;
                pub const m_scoreFirstHalf: usize = 0x8C0;
                pub const m_scoreSecondHalf: usize = 0x8C4;
                pub const m_scoreOvertime: usize = 0x8C8;
                pub const m_szClanTeamname: usize = 0x8CC;
                pub const m_iClanID: usize = 0x950;
                pub const m_szTeamFlagImage: usize = 0x954;
                pub const m_szTeamLogoImage: usize = 0x95C;
            };


            pub const C_CS2HudModelWeapon = struct {
            };


            pub const C_TextureBasedAnimatable = struct {
                pub const m_bLoop: usize = 0x1098;
                pub const m_flFPS: usize = 0x109C;
                pub const m_hPositionKeys: usize = 0x10A0;
                pub const m_hRotationKeys: usize = 0x10A8;
                pub const m_vAnimationBoundsMin: usize = 0x10B0;
                pub const m_vAnimationBoundsMax: usize = 0x10BC;
                pub const m_flStartTime: usize = 0x10C8;
                pub const m_flStartFrame: usize = 0x10CC;
            };


            pub const C_LightEnvironmentEntity = struct {
            };


            pub const C_TriggerPhysics = struct {
                pub const m_gravityScale: usize = 0x1180;
                pub const m_linearLimit: usize = 0x1184;
                pub const m_linearDamping: usize = 0x1188;
                pub const m_angularLimit: usize = 0x118C;
                pub const m_angularDamping: usize = 0x1190;
                pub const m_linearForce: usize = 0x1194;
                pub const m_flFrequency: usize = 0x1198;
                pub const m_flDampingRatio: usize = 0x119C;
                pub const m_vecLinearForcePointAt: usize = 0x11A0;
                pub const m_bCollapseToForcePoint: usize = 0x11AC;
                pub const m_vecLinearForcePointAtWorld: usize = 0x11B0;
                pub const m_vecLinearForceDirection: usize = 0x11BC;
                pub const m_bForceDirectionIsInLocalSpace: usize = 0x11C8;
                pub const m_bConvertToDebrisWhenPossible: usize = 0x11C9;
            };


            pub const C_PropDoorRotating = struct {
            };


            pub const C_HandleTest = struct {
                pub const m_Handle: usize = 0x600;
                pub const m_bSendHandle: usize = 0x604;
            };


            pub const CInfoWorldLayer = struct {
                pub const m_pOutputOnEntitiesSpawned: usize = 0x600;
                pub const m_worldName: usize = 0x618;
                pub const m_layerName: usize = 0x620;
                pub const m_bWorldLayerVisible: usize = 0x628;
                pub const m_bEntitiesSpawned: usize = 0x629;
                pub const m_bCreateAsChildSpawnGroup: usize = 0x62A;
                pub const m_hLayerSpawnGroup: usize = 0x62C;
                pub const m_bWorldLayerActuallyVisible: usize = 0x630;
            };


            pub const CBodyComponentBaseModelEntity = struct {
            };


            pub const C_Multimeter = struct {
                pub const m_hTargetC4: usize = 0x1268;
            };


            pub const C_BaseTrigger = struct {
                pub const m_OnStartTouch: usize = 0x1098;
                pub const m_OnStartTouchAll: usize = 0x10B0;
                pub const m_OnEndTouch: usize = 0x10C8;
                pub const m_OnEndTouchAll: usize = 0x10E0;
                pub const m_OnTouching: usize = 0x10F8;
                pub const m_OnTouchingEachEntity: usize = 0x1110;
                pub const m_OnNotTouching: usize = 0x1128;
                pub const m_OnTouchingChanged: usize = 0x1140;
                pub const m_hTouchingEntities: usize = 0x1158;
                pub const m_iFilterName: usize = 0x1170;
                pub const m_hFilter: usize = 0x1178;
                pub const m_bDisabled: usize = 0x117C;
            };


            pub const FilterDamageType = struct {
                pub const m_iDamageType: usize = 0x638;
            };


            pub const CAttributeList = struct {
                pub const m_Attributes: usize = 0x8;
                pub const m_pManager: usize = 0x70;
            };









            pub const CPulseCell_Inflow_Wait = struct {
                pub const m_WakeResume: usize = 0xD8;
            };


            pub const CFilterProximity = struct {
                pub const m_flRadius: usize = 0x638;
            };





            pub const CCS2WeaponGraphController = struct {
                pub const m_action: usize = 0xC0;
                pub const m_bActionReset: usize = 0xD8;
                pub const m_flWeaponActionSpeedScale: usize = 0xF0;
                pub const m_weaponCategory: usize = 0x108;
                pub const m_weaponType: usize = 0x120;
                pub const m_weaponExtraInfo: usize = 0x138;
                pub const m_flWeaponAmmo: usize = 0x150;
                pub const m_flWeaponAmmoMax: usize = 0x168;
                pub const m_flWeaponAmmoReserve: usize = 0x180;
                pub const m_bWeaponIsSilenced: usize = 0x198;
                pub const m_flWeaponIronsightAmount: usize = 0x1B0;
                pub const m_bIsUsingLegacyModel: usize = 0x1C8;
                pub const m_idleVariation: usize = 0x1E0;
                pub const m_deployVariation: usize = 0x1F8;
                pub const m_attackType: usize = 0x210;
                pub const m_attackThrowStrength: usize = 0x228;
                pub const m_flAttackVariation: usize = 0x240;
                pub const m_inspectVariation: usize = 0x258;
                pub const m_inspectExtraInfo: usize = 0x270;
                pub const m_reloadStage: usize = 0x288;
            };


            pub const CEffectData = struct {
                pub const m_vOrigin: usize = 0x8;
                pub const m_vStart: usize = 0x14;
                pub const m_vNormal: usize = 0x20;
                pub const m_vAngles: usize = 0x2C;
                pub const m_hEntity: usize = 0x38;
                pub const m_hOtherEntity: usize = 0x3C;
                pub const m_flScale: usize = 0x40;
                pub const m_flMagnitude: usize = 0x44;
                pub const m_flRadius: usize = 0x48;
                pub const m_nSurfaceProp: usize = 0x4C;
                pub const m_nEffectIndex: usize = 0x50;
                pub const m_nDamageType: usize = 0x58;
                pub const m_nPenetrate: usize = 0x5C;
                pub const m_nMaterial: usize = 0x5E;
                pub const m_nHitBox: usize = 0x60;
                pub const m_nColor: usize = 0x62;
                pub const m_fFlags: usize = 0x63;
                pub const m_nAttachmentIndex: usize = 0x64;
                pub const m_nAttachmentName: usize = 0x68;
                pub const m_iEffectName: usize = 0x6C;
            };


            pub const C_ParticleSystem = struct {
                pub const m_szSnapshotFileName: usize = 0x1098;
                pub const m_bActive: usize = 0x1298;
                pub const m_bFrozen: usize = 0x1299;
                pub const m_flFreezeTransitionDuration: usize = 0x129C;
                pub const m_nStopType: usize = 0x12A0;
                pub const m_bAnimateDuringGameplayPause: usize = 0x12A4;
                pub const m_iEffectIndex: usize = 0x12A8;
                pub const m_flStartTime: usize = 0x12B0;
                pub const m_flPreSimTime: usize = 0x12B4;
                pub const m_vServerControlPoints: usize = 0x12B8;
                pub const m_iServerControlPointAssignments: usize = 0x12E8;
                pub const m_hControlPointEnts: usize = 0x12EC;
                pub const m_bDataStringLocalized: usize = 0x13EC;
                pub const m_strDataString: usize = 0x13F0;
                pub const m_bNoSave: usize = 0x13F8;
                pub const m_bNoFreeze: usize = 0x13F9;
                pub const m_bNoRamp: usize = 0x13FA;
                pub const m_bStartActive: usize = 0x13FB;
                pub const m_iszEffectName: usize = 0x1400;
                pub const m_iszControlPointNames: usize = 0x1408;
                pub const m_nDataCP: usize = 0x1608;
                pub const m_vecDataCPValue: usize = 0x160C;
                pub const m_nTintCP: usize = 0x1618;
                pub const m_clrTint: usize = 0x161C;
                pub const m_bOldActive: usize = 0x1640;
                pub const m_bOldFrozen: usize = 0x1641;
            };





            pub const CPulseCell_Outflow_CycleShuffled = struct {
                pub const m_Outputs: usize = 0x48;
            };


            pub const C_WeaponSCAR20 = struct {
            };


            pub const C_FuncMover = struct {
            };


            pub const CCSPlayerController_InventoryServices__NetworkedLoadoutSlot_t = struct {
                pub const pItem: usize = 0x0;
                pub const team: usize = 0x8;
                pub const slot: usize = 0xA;
            };





            pub const CLightComponent = struct {
                pub const __m_pChainEntity: usize = 0x38;
                pub const m_Color: usize = 0x78;
                pub const m_SecondaryColor: usize = 0x7C;
                pub const m_flBrightness: usize = 0x80;
                pub const m_flBrightnessScale: usize = 0x84;
                pub const m_flBrightnessMult: usize = 0x88;
                pub const m_flRange: usize = 0x8C;
                pub const m_flFalloff: usize = 0x90;
                pub const m_flAttenuation0: usize = 0x94;
                pub const m_flAttenuation1: usize = 0x98;
                pub const m_flAttenuation2: usize = 0x9C;
                pub const m_flTheta: usize = 0xA0;
                pub const m_flPhi: usize = 0xA4;
                pub const m_hLightCookie: usize = 0xA8;
                pub const m_nCascades: usize = 0xB0;
                pub const m_nCastShadows: usize = 0xB4;
                pub const m_nShadowWidth: usize = 0xB8;
                pub const m_nShadowHeight: usize = 0xBC;
                pub const m_bRenderDiffuse: usize = 0xC0;
                pub const m_nRenderSpecular: usize = 0xC4;
                pub const m_bRenderTransmissive: usize = 0xC8;
                pub const m_flOrthoLightWidth: usize = 0xCC;
                pub const m_flOrthoLightHeight: usize = 0xD0;
                pub const m_nStyle: usize = 0xD4;
                pub const m_Pattern: usize = 0xD8;
                pub const m_nCascadeRenderStaticObjects: usize = 0xE0;
                pub const m_flShadowCascadeCrossFade: usize = 0xE4;
                pub const m_flShadowCascadeDistanceFade: usize = 0xE8;
                pub const m_flShadowCascadeDistance0: usize = 0xEC;
                pub const m_flShadowCascadeDistance1: usize = 0xF0;
                pub const m_flShadowCascadeDistance2: usize = 0xF4;
                pub const m_flShadowCascadeDistance3: usize = 0xF8;
                pub const m_nShadowCascadeResolution0: usize = 0xFC;
                pub const m_nShadowCascadeResolution1: usize = 0x100;
                pub const m_nShadowCascadeResolution2: usize = 0x104;
                pub const m_nShadowCascadeResolution3: usize = 0x108;
                pub const m_bUsesBakedShadowing: usize = 0x10C;
                pub const m_nShadowPriority: usize = 0x110;
                pub const m_nBakedShadowIndex: usize = 0x114;
                pub const m_nLightPathUniqueId: usize = 0x118;
                pub const m_nLightMapUniqueId: usize = 0x11C;
                pub const m_bRenderToCubemaps: usize = 0x120;
                pub const m_bAllowSSTGeneration: usize = 0x121;
                pub const m_nDirectLight: usize = 0x124;
                pub const m_nBounceLight: usize = 0x128;
                pub const m_flBounceScale: usize = 0x12C;
                pub const m_flFadeMinDist: usize = 0x130;
                pub const m_flFadeMaxDist: usize = 0x134;
                pub const m_flShadowFadeMinDist: usize = 0x138;
                pub const m_flShadowFadeMaxDist: usize = 0x13C;
                pub const m_bEnabled: usize = 0x140;
                pub const m_bFlicker: usize = 0x141;
                pub const m_bPrecomputedFieldsValid: usize = 0x142;
                pub const m_vPrecomputedBoundsMins: usize = 0x144;
                pub const m_vPrecomputedBoundsMaxs: usize = 0x150;
                pub const m_vPrecomputedOBBOrigin: usize = 0x15C;
                pub const m_vPrecomputedOBBAngles: usize = 0x168;
                pub const m_vPrecomputedOBBExtent: usize = 0x174;
                pub const m_flPrecomputedMaxRange: usize = 0x180;
                pub const m_nFogLightingMode: usize = 0x184;
                pub const m_flFogContributionStength: usize = 0x188;
                pub const m_flNearClipPlane: usize = 0x18C;
                pub const m_SkyColor: usize = 0x190;
                pub const m_flSkyIntensity: usize = 0x194;
                pub const m_SkyAmbientBounce: usize = 0x198;
                pub const m_bUseSecondaryColor: usize = 0x19C;
                pub const m_bMixedShadows: usize = 0x19D;
                pub const m_flLightStyleStartTime: usize = 0x1A0;
                pub const m_flCapsuleLength: usize = 0x1A4;
                pub const m_flMinRoughness: usize = 0x1A8;
                pub const m_bAmbientOcclusionProxyOverride: usize = 0x1AC;
                pub const m_hAmbientOcclusionProxyPosition0: usize = 0x1B0;
                pub const m_hAmbientOcclusionProxyPosition1: usize = 0x1B4;
                pub const m_hAmbientOcclusionProxyPosition2: usize = 0x1B8;
                pub const m_hAmbientOcclusionProxyPosition3: usize = 0x1BC;
                pub const m_flAmbientOcclusionProxyStrength0: usize = 0x1C0;
                pub const m_flAmbientOcclusionProxyStrength1: usize = 0x1C4;
                pub const m_flAmbientOcclusionProxyStrength2: usize = 0x1C8;
                pub const m_flAmbientOcclusionProxyStrength3: usize = 0x1CC;
                pub const m_flAmbientOcclusionProxyAmbientStrength: usize = 0x1D0;
                pub const m_flAmbientOcclusionProxyConeAngle0: usize = 0x1D4;
                pub const m_flAmbientOcclusionProxyConeAngle1: usize = 0x1D8;
                pub const m_flAmbientOcclusionProxyConeAngle2: usize = 0x1DC;
                pub const m_flAmbientOcclusionProxyConeAngle3: usize = 0x1E0;
            };


            pub const C_DecoyGrenade = struct {
            };


            pub const C_WaterBullet = struct {
            };


            pub const CCSPlayer_ActionTrackingServices = struct {
                pub const m_hLastWeaponBeforeC4AutoSwitch: usize = 0x48;
                pub const m_bIsRescuing: usize = 0x4C;
                pub const m_weaponPurchasesThisMatch: usize = 0x50;
                pub const m_weaponPurchasesThisRound: usize = 0xC0;
                pub const m_weaponCarryOverIntoThisRound: usize = 0x130;
            };


            pub const CBrokenGlassTrap = struct {
            };


            pub const C_EnvCubemap = struct {
                pub const m_Entity_hCubemapTexture: usize = 0x680;
                pub const m_Entity_bCustomCubemapTexture: usize = 0x688;
                pub const m_Entity_flInfluenceRadius: usize = 0x68C;
                pub const m_Entity_vBoxProjectMins: usize = 0x690;
                pub const m_Entity_vBoxProjectMaxs: usize = 0x69C;
                pub const m_Entity_bMoveable: usize = 0x6A8;
                pub const m_Entity_nHandshake: usize = 0x6AC;
                pub const m_Entity_nEnvCubeMapArrayIndex: usize = 0x6B0;
                pub const m_Entity_nPriority: usize = 0x6B4;
                pub const m_Entity_flEdgeFadeDist: usize = 0x6B8;
                pub const m_Entity_vEdgeFadeDists: usize = 0x6BC;
                pub const m_Entity_flDiffuseScale: usize = 0x6C8;
                pub const m_Entity_bStartDisabled: usize = 0x6CC;
                pub const m_Entity_bDefaultEnvMap: usize = 0x6CD;
                pub const m_Entity_bDefaultSpecEnvMap: usize = 0x6CE;
                pub const m_Entity_bIndoorCubeMap: usize = 0x6CF;
                pub const m_Entity_bCopyDiffuseFromDefaultCubemap: usize = 0x6D0;
                pub const m_Entity_bEnabled: usize = 0x6E0;
            };


            pub const CCSObserver_MovementServices = struct {
            };





            pub const CBodyComponent = struct {
                pub const m_pSceneNode: usize = 0x8;
                pub const __m_pChainEntity: usize = 0x48;
            };





            pub const CPulseCell_Inflow_Method = struct {
                pub const m_MethodName: usize = 0x80;
                pub const m_Description: usize = 0x90;
                pub const m_bIsPublic: usize = 0x98;
                pub const m_Args: usize = 0xA0;
                pub const m_ReturnValues: usize = 0xB0;
            };


            pub const C_BaseCombatCharacter = struct {
                pub const m_hMyWearables: usize = 0x1268;
                pub const m_leftFootAttachment: usize = 0x1280;
                pub const m_rightFootAttachment: usize = 0x1281;
                pub const m_nWaterWakeMode: usize = 0x1284;
                pub const m_flWaterWorldZ: usize = 0x1288;
                pub const m_flWaterNextTraceTime: usize = 0x128C;
            };





            pub const CGlowProperty = struct {
                pub const m_fGlowColor: usize = 0x8;
                pub const m_iGlowType: usize = 0x30;
                pub const m_iGlowTeam: usize = 0x34;
                pub const m_nGlowRange: usize = 0x38;
                pub const m_nGlowRangeMin: usize = 0x3C;
                pub const m_glowColorOverride: usize = 0x40;
                pub const m_bFlashing: usize = 0x44;
                pub const m_flGlowTime: usize = 0x48;
                pub const m_flGlowStartTime: usize = 0x4C;
                pub const m_bEligibleForScreenHighlight: usize = 0x50;
                pub const m_bGlowing: usize = 0x51;
            };


            pub const C_PointClientUIDialog = struct {
                pub const m_hActivator: usize = 0x10C8;
                pub const m_bStartEnabled: usize = 0x10CC;
            };


            pub const C_SoundEventMultiPointEntity = struct {
            };





            pub const CPulseCell_BaseValue = struct {
            };


            pub const C_WeaponHKP2000 = struct {
            };


            pub const C_FootstepControl = struct {
                pub const m_source: usize = 0x1180;
                pub const m_destination: usize = 0x1188;
            };


            pub const CCitadelSoundOpvarSetOBB = struct {
                pub const m_iszStackName: usize = 0x618;
                pub const m_iszOperatorName: usize = 0x620;
                pub const m_iszOpvarName: usize = 0x628;
                pub const m_vDistanceInnerMins: usize = 0x630;
                pub const m_vDistanceInnerMaxs: usize = 0x63C;
                pub const m_vDistanceOuterMins: usize = 0x648;
                pub const m_vDistanceOuterMaxs: usize = 0x654;
                pub const m_nAABBDirection: usize = 0x660;
            };


            pub const C_CSGO_EndOfMatchLineupStart = struct {
            };


            pub const CPlayer_WaterServices = struct {
            };








            pub const CPulseCell_BooleanSwitchState = struct {
                pub const m_Condition: usize = 0xD8;
                pub const m_WhenTrue: usize = 0x168;
                pub const m_WhenFalse: usize = 0x1B0;
            };


            pub const CDamageRecord = struct {
                pub const m_PlayerDamager: usize = 0x30;
                pub const m_PlayerRecipient: usize = 0x34;
                pub const m_hPlayerControllerDamager: usize = 0x38;
                pub const m_hPlayerControllerRecipient: usize = 0x3C;
                pub const m_szPlayerDamagerName: usize = 0x40;
                pub const m_szPlayerRecipientName: usize = 0x48;
                pub const m_DamagerXuid: usize = 0x50;
                pub const m_RecipientXuid: usize = 0x58;
                pub const m_flBulletsDamage: usize = 0x60;
                pub const m_flDamage: usize = 0x64;
                pub const m_flActualHealthRemoved: usize = 0x68;
                pub const m_iNumHits: usize = 0x6C;
                pub const m_iLastBulletUpdate: usize = 0x70;
                pub const m_bIsOtherEnemy: usize = 0x74;
                pub const m_killType: usize = 0x75;
            };





            pub const VPhysicsCollisionAttribute_t = struct {
                pub const m_nInteractsAs: usize = 0x8;
                pub const m_nInteractsWith: usize = 0x10;
                pub const m_nInteractsExclude: usize = 0x18;
                pub const m_nEntityId: usize = 0x20;
                pub const m_nOwnerId: usize = 0x24;
                pub const m_nHierarchyId: usize = 0x28;
                pub const m_nDetailLayerMask: usize = 0x2A;
                pub const m_nDetailLayerMaskType: usize = 0x2C;
                pub const m_nTargetDetailLayer: usize = 0x2D;
                pub const m_nCollisionGroup: usize = 0x2E;
                pub const m_nCollisionFunctionMask: usize = 0x2F;
            };


            pub const C_DynamicPropAlias_dynamic_prop = struct {
            };


            pub const CEnvSoundscapeProxyAlias_snd_soundscape_proxy = struct {
            };


            pub const C_OmniLight = struct {
                pub const m_flInnerAngle: usize = 0x13A8;
                pub const m_flOuterAngle: usize = 0x13AC;
                pub const m_bShowLight: usize = 0x13B0;
            };


            pub const C_SceneEntity = struct {
                pub const m_bIsPlayingBack: usize = 0x608;
                pub const m_bPaused: usize = 0x609;
                pub const m_bMultiplayer: usize = 0x60A;
                pub const m_bAutogenerated: usize = 0x60B;
                pub const m_bAllRequirementsComplete: usize = 0x60C;
                pub const m_flForceClientTime: usize = 0x610;
                pub const m_nSceneStringIndex: usize = 0x614;
                pub const m_bClientOnly: usize = 0x616;
                pub const m_hOwner: usize = 0x618;
                pub const m_hActorList: usize = 0x620;
                pub const m_bWasPlaying: usize = 0x638;
                pub const m_QueuedEvents: usize = 0x648;
                pub const m_flCurrentTime: usize = 0x660;
            };





            pub const CPulseCell_Inflow_Yield = struct {
                pub const m_UnyieldResume: usize = 0xD8;
            };


            pub const C_NametagModule = struct {
                pub const m_strNametagString: usize = 0x1270;
            };


            pub const C_EconEntity = struct {
                pub const m_flFlexDelayTime: usize = 0x1278;
                pub const m_flFlexDelayedWeight: usize = 0x1280;
                pub const m_bAttributesInitialized: usize = 0x1288;
                pub const m_AttributeManager: usize = 0x1290;
                pub const m_OriginalOwnerXuidLow: usize = 0x18A0;
                pub const m_OriginalOwnerXuidHigh: usize = 0x18A4;
                pub const m_nFallbackPaintKit: usize = 0x18A8;
                pub const m_nFallbackSeed: usize = 0x18AC;
                pub const m_flFallbackWear: usize = 0x18B0;
                pub const m_nFallbackStatTrak: usize = 0x18B4;
                pub const m_bClientside: usize = 0x18B8;
                pub const m_bParticleSystemsCreated: usize = 0x18B9;
                pub const m_vecAttachedParticles: usize = 0x18C0;
                pub const m_hViewmodelAttachment: usize = 0x18D8;
                pub const m_iOldTeam: usize = 0x18DC;
                pub const m_bAttachmentDirty: usize = 0x18E0;
                pub const m_nUnloadedModelIndex: usize = 0x18E4;
                pub const m_iNumOwnerValidationRetries: usize = 0x18E8;
                pub const m_hOldProvidee: usize = 0x18F8;
                pub const m_vecAttachedModels: usize = 0x1900;
            };


            pub const CPlayer_UseServices = struct {
            };


            pub const C_PointValueRemapper = struct {
                pub const m_bDisabled: usize = 0x600;
                pub const m_bDisabledOld: usize = 0x601;
                pub const m_bUpdateOnClient: usize = 0x602;
                pub const m_nInputType: usize = 0x604;
                pub const m_hRemapLineStart: usize = 0x608;
                pub const m_hRemapLineEnd: usize = 0x60C;
                pub const m_flMaximumChangePerSecond: usize = 0x610;
                pub const m_flDisengageDistance: usize = 0x614;
                pub const m_flEngageDistance: usize = 0x618;
                pub const m_bRequiresUseKey: usize = 0x61C;
                pub const m_nOutputType: usize = 0x620;
                pub const m_hOutputEntities: usize = 0x628;
                pub const m_nHapticsType: usize = 0x640;
                pub const m_nMomentumType: usize = 0x644;
                pub const m_flMomentumModifier: usize = 0x648;
                pub const m_flSnapValue: usize = 0x64C;
                pub const m_flCurrentMomentum: usize = 0x650;
                pub const m_nRatchetType: usize = 0x654;
                pub const m_flRatchetOffset: usize = 0x658;
                pub const m_flInputOffset: usize = 0x65C;
                pub const m_bEngaged: usize = 0x660;
                pub const m_bFirstUpdate: usize = 0x661;
                pub const m_flPreviousValue: usize = 0x664;
                pub const m_flPreviousUpdateTickTime: usize = 0x668;
                pub const m_vecPreviousTestPoint: usize = 0x66C;
            };





            pub const CGameSceneNodeHandle = struct {
                pub const m_hOwner: usize = 0x8;
                pub const m_name: usize = 0xC;
            };


            pub const CPulseCell_Unknown = struct {
                pub const m_UnknownKeys: usize = 0x48;
            };


            pub const C_WeaponMP7 = struct {
            };


            pub const CSPerRoundStats_t = struct {
                pub const m_iKills: usize = 0x30;
                pub const m_iDeaths: usize = 0x34;
                pub const m_iAssists: usize = 0x38;
                pub const m_iDamage: usize = 0x3C;
                pub const m_iEquipmentValue: usize = 0x40;
                pub const m_iMoneySaved: usize = 0x44;
                pub const m_iKillReward: usize = 0x48;
                pub const m_iLiveTime: usize = 0x4C;
                pub const m_iHeadShotKills: usize = 0x50;
                pub const m_iObjective: usize = 0x54;
                pub const m_iCashEarned: usize = 0x58;
                pub const m_iUtilityDamage: usize = 0x5C;
                pub const m_iEnemiesFlashed: usize = 0x60;
            };





            pub const CPulseCell_Outflow_CycleRandom = struct {
                pub const m_Outputs: usize = 0x48;
            };





            pub const CPulseCell_Step_PublicOutput = struct {
                pub const m_OutputIndex: usize = 0x48;
            };


            pub const C_CS2HudModelBase = struct {
            };


            pub const C_CSGameRules = struct {
                pub const m_bFreezePeriod: usize = 0x40;
                pub const m_bWarmupPeriod: usize = 0x41;
                pub const m_fWarmupPeriodEnd: usize = 0x44;
                pub const m_fWarmupPeriodStart: usize = 0x48;
                pub const m_bTerroristTimeOutActive: usize = 0x4C;
                pub const m_bCTTimeOutActive: usize = 0x4D;
                pub const m_flTerroristTimeOutRemaining: usize = 0x50;
                pub const m_flCTTimeOutRemaining: usize = 0x54;
                pub const m_nTerroristTimeOuts: usize = 0x58;
                pub const m_nCTTimeOuts: usize = 0x5C;
                pub const m_bTechnicalTimeOut: usize = 0x60;
                pub const m_bMatchWaitingForResume: usize = 0x61;
                pub const m_iFreezeTime: usize = 0x64;
                pub const m_iRoundTime: usize = 0x68;
                pub const m_fMatchStartTime: usize = 0x6C;
                pub const m_fRoundStartTime: usize = 0x70;
                pub const m_flRestartRoundTime: usize = 0x74;
                pub const m_bGameRestart: usize = 0x78;
                pub const m_flGameStartTime: usize = 0x7C;
                pub const m_timeUntilNextPhaseStarts: usize = 0x80;
                pub const m_gamePhase: usize = 0x84;
                pub const m_totalRoundsPlayed: usize = 0x88;
                pub const m_nRoundsPlayedThisPhase: usize = 0x8C;
                pub const m_nOvertimePlaying: usize = 0x90;
                pub const m_iHostagesRemaining: usize = 0x94;
                pub const m_bAnyHostageReached: usize = 0x98;
                pub const m_bMapHasBombTarget: usize = 0x99;
                pub const m_bMapHasRescueZone: usize = 0x9A;
                pub const m_bMapHasBuyZone: usize = 0x9B;
                pub const m_bIsQueuedMatchmaking: usize = 0x9C;
                pub const m_nQueuedMatchmakingMode: usize = 0xA0;
                pub const m_bIsValveDS: usize = 0xA4;
                pub const m_bLogoMap: usize = 0xA5;
                pub const m_bPlayAllStepSoundsOnServer: usize = 0xA6;
                pub const m_iSpectatorSlotCount: usize = 0xA8;
                pub const m_MatchDevice: usize = 0xAC;
                pub const m_bHasMatchStarted: usize = 0xB0;
                pub const m_nNextMapInMapgroup: usize = 0xB4;
                pub const m_szTournamentEventName: usize = 0xB8;
                pub const m_szTournamentEventStage: usize = 0x2B8;
                pub const m_szMatchStatTxt: usize = 0x4B8;
                pub const m_szTournamentPredictionsTxt: usize = 0x6B8;
                pub const m_nTournamentPredictionsPct: usize = 0x8B8;
                pub const m_flCMMItemDropRevealStartTime: usize = 0x8BC;
                pub const m_flCMMItemDropRevealEndTime: usize = 0x8C0;
                pub const m_bIsDroppingItems: usize = 0x8C4;
                pub const m_bIsQuestEligible: usize = 0x8C5;
                pub const m_bIsHltvActive: usize = 0x8C6;
                pub const m_bBombPlanted: usize = 0x8C7;
                pub const m_arrProhibitedItemIndices: usize = 0x8C8;
                pub const m_arrTournamentActiveCasterAccounts: usize = 0x990;
                pub const m_numBestOfMaps: usize = 0x9A0;
                pub const m_nHalloweenMaskListSeed: usize = 0x9A4;
                pub const m_bBombDropped: usize = 0x9A8;
                pub const m_iRoundWinStatus: usize = 0x9AC;
                pub const m_eRoundWinReason: usize = 0x9B0;
                pub const m_bTCantBuy: usize = 0x9B4;
                pub const m_bCTCantBuy: usize = 0x9B5;
                pub const m_iMatchStats_RoundResults: usize = 0x9B8;
                pub const m_iMatchStats_PlayersAlive_CT: usize = 0xA30;
                pub const m_iMatchStats_PlayersAlive_T: usize = 0xAA8;
                pub const m_TeamRespawnWaveTimes: usize = 0xB20;
                pub const m_nActiveMutators: usize = 0xBA0;
                pub const m_flNextRespawnWave: usize = 0xBA4;
                pub const m_vMinimapMins: usize = 0xC24;
                pub const m_vMinimapMaxs: usize = 0xC30;
                pub const m_MinimapVerticalSectionHeights: usize = 0xC3C;
                pub const m_ullLocalMatchID: usize = 0xC60;
                pub const m_nEndMatchMapGroupVoteTypes: usize = 0xC68;
                pub const m_nEndMatchMapGroupVoteOptions: usize = 0xC90;
                pub const m_nEndMatchMapVoteWinner: usize = 0xCB8;
                pub const m_iNumConsecutiveCTLoses: usize = 0xCBC;
                pub const m_iNumConsecutiveTerroristLoses: usize = 0xCC0;
                pub const m_nMatchAbortedEarlyReason: usize = 0xD80;
                pub const m_bHasTriggeredRoundStartMusic: usize = 0xD84;
                pub const m_bSwitchingTeamsAtRoundReset: usize = 0xD85;
                pub const m_pGameModeRules: usize = 0xDA0;
                pub const m_RetakeRules: usize = 0xDA8;
                pub const m_nMatchEndCount: usize = 0xF00;
                pub const m_nTTeamIntroVariant: usize = 0xF04;
                pub const m_nCTTeamIntroVariant: usize = 0xF08;
                pub const m_bTeamIntroPeriod: usize = 0xF0C;
                pub const m_iRoundEndWinnerTeam: usize = 0xF10;
                pub const m_eRoundEndReason: usize = 0xF14;
                pub const m_bRoundEndShowTimerDefend: usize = 0xF18;
                pub const m_iRoundEndTimerTime: usize = 0xF1C;
                pub const m_sRoundEndFunFactToken: usize = 0xF20;
                pub const m_iRoundEndFunFactPlayerSlot: usize = 0xF28;
                pub const m_iRoundEndFunFactData1: usize = 0xF2C;
                pub const m_iRoundEndFunFactData2: usize = 0xF30;
                pub const m_iRoundEndFunFactData3: usize = 0xF34;
                pub const m_sRoundEndMessage: usize = 0xF38;
                pub const m_iRoundEndPlayerCount: usize = 0xF40;
                pub const m_bRoundEndNoMusic: usize = 0xF44;
                pub const m_iRoundEndLegacy: usize = 0xF48;
                pub const m_nRoundEndCount: usize = 0xF4C;
                pub const m_iRoundStartRoundNumber: usize = 0xF50;
                pub const m_nRoundStartCount: usize = 0xF54;
                pub const m_flLastPerfSampleTime: usize = 0x4F60;
            };


            pub const CGrenadeTracer = struct {
                pub const m_flTracerDuration: usize = 0x10B0;
                pub const m_nType: usize = 0x10B4;
            };


            pub const CCSGameModeRules_Noop = struct {
            };





            pub const CPulse_BlackboardReference = struct {
                pub const m_hBlackboardResource: usize = 0x0;
                pub const m_BlackboardResource: usize = 0x8;
                pub const m_nNodeID: usize = 0x18;
                pub const m_NodeName: usize = 0x20;
            };


            pub const C_BaseCSGrenadeProjectile = struct {
                pub const m_vInitialPosition: usize = 0x12B0;
                pub const m_vInitialVelocity: usize = 0x12BC;
                pub const m_nBounces: usize = 0x12C8;
                pub const m_nExplodeEffectIndex: usize = 0x12D0;
                pub const m_nExplodeEffectTickBegin: usize = 0x12D8;
                pub const m_vecExplodeEffectOrigin: usize = 0x12DC;
                pub const m_flSpawnTime: usize = 0x12E8;
                pub const vecLastTrailLinePos: usize = 0x12EC;
                pub const flNextTrailLineTime: usize = 0x12F8;
                pub const m_bExplodeEffectBegan: usize = 0x12FC;
                pub const m_bCanCreateGrenadeTrail: usize = 0x12FD;
                pub const m_nSnapshotTrajectoryEffectIndex: usize = 0x1300;
                pub const m_hSnapshotTrajectoryParticleSnapshot: usize = 0x1308;
                pub const m_arrTrajectoryTrailPoints: usize = 0x1310;
                pub const m_arrTrajectoryTrailPointCreationTimes: usize = 0x1328;
                pub const m_flTrajectoryTrailEffectCreationTime: usize = 0x1340;
            };


            pub const CCSGO_RushIntroCounterTerroristPosition = struct {
            };





            pub const CPulseCell_ReturnValues = struct {
            };


            pub const C_GradientFog = struct {
                pub const m_hGradientFogTexture: usize = 0x600;
                pub const m_flFogStartDistance: usize = 0x608;
                pub const m_flFogEndDistance: usize = 0x60C;
                pub const m_bHeightFogEnabled: usize = 0x610;
                pub const m_flFogStartHeight: usize = 0x614;
                pub const m_flFogEndHeight: usize = 0x618;
                pub const m_flFarZ: usize = 0x61C;
                pub const m_flFogMaxOpacity: usize = 0x620;
                pub const m_flFogFalloffExponent: usize = 0x624;
                pub const m_flFogVerticalExponent: usize = 0x628;
                pub const m_fogColor: usize = 0x62C;
                pub const m_flFogStrength: usize = 0x630;
                pub const m_flFadeTime: usize = 0x634;
                pub const m_bStartDisabled: usize = 0x638;
                pub const m_bIsEnabled: usize = 0x639;
                pub const m_bGradientFogNeedsTextures: usize = 0x63A;
            };


            pub const CCSPlayerController_InGameMoneyServices = struct {
                pub const m_iAccount: usize = 0x40;
                pub const m_iStartAccount: usize = 0x44;
                pub const m_iTotalCashSpent: usize = 0x48;
                pub const m_iCashSpentThisRound: usize = 0x4C;
            };


            pub const CCSPlayer_AimPunchServices = struct {
                pub const m_predictableBaseTick: usize = 0x48;
                pub const m_predictableBaseTickInterpAmount: usize = 0x4C;
                pub const m_predictableBaseAngle: usize = 0x50;
                pub const m_predictableBaseAngleVel: usize = 0x5C;
                pub const m_unpredictableBaseTick: usize = 0xA0;
                pub const m_unpredictableBaseAngle: usize = 0xA4;
            };


            pub const C_HEGrenadeProjectile = struct {
            };


            pub const CFilterModel = struct {
                pub const m_iFilterModel: usize = 0x638;
            };


            pub const C_SoundAreaEntityOrientedBox = struct {
                pub const m_vMin: usize = 0x628;
                pub const m_vMax: usize = 0x634;
            };


            pub const C_SoundOpvarSetPointEntity = struct {
            };


            pub const CPulseGameBlackboard = struct {
                pub const m_strGraphName: usize = 0x608;
                pub const m_strStateBlob: usize = 0x610;
            };





            pub const CChoreoComponent = struct {
                pub const __m_pChainEntity: usize = 0x8;
                pub const m_hOwner: usize = 0x30;
                pub const m_nExernalChoreoGraphCount: usize = 0x34;
                pub const m_sActiveExternalChoreoGraphSlotID: usize = 0x38;
                pub const m_nNextSceneEventId: usize = 0x70;
                pub const m_flAllowResponsesEndTime: usize = 0x74;
            };








            pub const CPulseCell_Value_RandomInt = struct {
            };


            pub const C_CSWeaponBaseShotgun = struct {
            };


            pub const C_RagdollPropAttached = struct {
                pub const m_boneIndexAttached: usize = 0x12F0;
                pub const m_ragdollAttachedObjectIndex: usize = 0x12F4;
                pub const m_attachmentPointBoneSpace: usize = 0x12F8;
                pub const m_attachmentPointRagdollSpace: usize = 0x1304;
                pub const m_vecOffset: usize = 0x1310;
                pub const m_parentTime: usize = 0x131C;
                pub const m_bHasParent: usize = 0x1320;
            };


            pub const C_ModelPointEntity = struct {
            };


            pub const C_CSGO_PreviewPlayer = struct {
                pub const m_animgraphCharacterModeString: usize = 0x3750;
                pub const m_flInitialModelScale: usize = 0x3758;
            };


            pub const C_RectLight = struct {
                pub const m_bShowLight: usize = 0x13A8;
            };


            pub const CCSRadarElement = struct {
                pub const m_nElementType: usize = 0x618;
                pub const m_nElementColor: usize = 0x61C;
                pub const m_nTeamFilter: usize = 0x620;
            };


            pub const CPathSimple = struct {
                pub const m_CPathQueryComponent: usize = 0x610;
                pub const m_pathString: usize = 0x700;
                pub const m_bClosedLoop: usize = 0x708;
            };


            pub const C_FuncTrackTrain = struct {
                pub const m_nLongAxis: usize = 0x1098;
                pub const m_flRadius: usize = 0x109C;
                pub const m_flLineLength: usize = 0x10A0;
            };


            pub const C_EconWearable = struct {
                pub const m_nForceSkin: usize = 0x1918;
                pub const m_bAlwaysAllow: usize = 0x191C;
            };


            pub const C_EnvDecal = struct {
                pub const m_hDecalMaterial: usize = 0x1098;
                pub const m_flWidth: usize = 0x10A0;
                pub const m_flHeight: usize = 0x10A4;
                pub const m_flDepth: usize = 0x10A8;
                pub const m_nRenderOrder: usize = 0x10AC;
                pub const m_bProjectOnWorld: usize = 0x10B0;
                pub const m_bProjectOnCharacters: usize = 0x10B1;
                pub const m_bProjectOnWater: usize = 0x10B2;
                pub const m_flDepthSortBias: usize = 0x10B4;
            };


            pub const EntitySpottedState_t = struct {
                pub const m_bSpotted: usize = 0x8;
                pub const m_bSpottedByMask: usize = 0xC;
            };





            pub const fogparams_t = struct {
                pub const dirPrimary: usize = 0x8;
                pub const colorPrimary: usize = 0x14;
                pub const colorSecondary: usize = 0x18;
                pub const colorPrimaryLerpTo: usize = 0x1C;
                pub const colorSecondaryLerpTo: usize = 0x20;
                pub const start: usize = 0x24;
                pub const end: usize = 0x28;
                pub const farz: usize = 0x2C;
                pub const maxdensity: usize = 0x30;
                pub const exponent: usize = 0x34;
                pub const HDRColorScale: usize = 0x38;
                pub const skyboxFogFactor: usize = 0x3C;
                pub const skyboxFogFactorLerpTo: usize = 0x40;
                pub const startLerpTo: usize = 0x44;
                pub const endLerpTo: usize = 0x48;
                pub const maxdensityLerpTo: usize = 0x4C;
                pub const lerptime: usize = 0x50;
                pub const duration: usize = 0x54;
                pub const blendtobackground: usize = 0x58;
                pub const scattering: usize = 0x5C;
                pub const locallightscale: usize = 0x60;
                pub const enable: usize = 0x64;
                pub const blend: usize = 0x65;
                pub const m_bPadding2: usize = 0x66;
                pub const m_bPadding: usize = 0x67;
            };


            pub const C_WeaponM4A1 = struct {
            };


            pub const C_Item = struct {
                pub const m_pReticleHintTextName: usize = 0x1918;
            };


            pub const C_CSPetPlacement = struct {
            };


            pub const C_Beam = struct {
                pub const m_flFrameRate: usize = 0x1098;
                pub const m_flHDRColorScale: usize = 0x109C;
                pub const m_flFireTime: usize = 0x10A0;
                pub const m_flDamage: usize = 0x10A4;
                pub const m_nNumBeamEnts: usize = 0x10A8;
                pub const m_queryHandleHalo: usize = 0x10AC;
                pub const m_hBaseMaterial: usize = 0x10D0;
                pub const m_nHaloIndex: usize = 0x10D8;
                pub const m_nBeamType: usize = 0x10E0;
                pub const m_nBeamFlags: usize = 0x10E4;
                pub const m_hAttachEntity: usize = 0x10E8;
                pub const m_nAttachIndex: usize = 0x1110;
                pub const m_fWidth: usize = 0x111C;
                pub const m_fEndWidth: usize = 0x1120;
                pub const m_fFadeLength: usize = 0x1124;
                pub const m_fHaloScale: usize = 0x1128;
                pub const m_fAmplitude: usize = 0x112C;
                pub const m_fStartFrame: usize = 0x1130;
                pub const m_fSpeed: usize = 0x1134;
                pub const m_flFrame: usize = 0x1138;
                pub const m_bTurnedOff: usize = 0x113C;
                pub const m_vecEndPos: usize = 0x1140;
                pub const m_hEndEntity: usize = 0x114C;
            };


            pub const C_EnvLightProbeVolume = struct {
                pub const m_Entity_hLightProbeTexture_AmbientCube: usize = 0x698;
                pub const m_Entity_hLightProbeTexture_SDF: usize = 0x6A0;
                pub const m_Entity_hLightProbeTexture_SH2_DC: usize = 0x6A8;
                pub const m_Entity_hLightProbeTexture_SH2_L1: usize = 0x6B0;
                pub const m_Entity_hLightProbeDirectLightIndicesTexture: usize = 0x6B8;
                pub const m_Entity_hLightProbeDirectLightScalarsTexture: usize = 0x6C0;
                pub const m_Entity_hLightProbeDirectLightShadowsTexture: usize = 0x6C8;
                pub const m_Entity_vBoxMins: usize = 0x6D0;
                pub const m_Entity_vBoxMaxs: usize = 0x6DC;
                pub const m_Entity_bMoveable: usize = 0x6E8;
                pub const m_Entity_nHandshake: usize = 0x6EC;
                pub const m_Entity_nPriority: usize = 0x6F0;
                pub const m_Entity_bStartDisabled: usize = 0x6F4;
                pub const m_Entity_nLightProbeSizeX: usize = 0x6F8;
                pub const m_Entity_nLightProbeSizeY: usize = 0x6FC;
                pub const m_Entity_nLightProbeSizeZ: usize = 0x700;
                pub const m_Entity_nLightProbeAtlasX: usize = 0x704;
                pub const m_Entity_nLightProbeAtlasY: usize = 0x708;
                pub const m_Entity_nLightProbeAtlasZ: usize = 0x70C;
                pub const m_Entity_bEnabled: usize = 0x719;
            };







            pub const CExplosionTypeData = struct {
                pub const m_SoundName: usize = 0x0;
                pub const m_ParticleEffect: usize = 0x10;
                pub const m_bIsIncindiary: usize = 0xF0;
                pub const m_bHasForces: usize = 0xF1;
                pub const m_DecalType: usize = 0xF8;
            };


            pub const C_FuncConveyor = struct {
                pub const m_vecMoveDirEntitySpace: usize = 0x10A0;
                pub const m_flTargetSpeed: usize = 0x10AC;
                pub const m_nTransitionStartTick: usize = 0x10B0;
                pub const m_nTransitionDurationTicks: usize = 0x10B4;
                pub const m_flTransitionStartSpeed: usize = 0x10B8;
                pub const m_flFrictionScale: usize = 0x10BC;
                pub const m_hConveyorModels: usize = 0x10C0;
                pub const m_flCurrentConveyorOffset: usize = 0x10D8;
                pub const m_flCurrentConveyorSpeed: usize = 0x10DC;
            };


            pub const CCSPlayer_WeaponServices = struct {
                pub const m_flNextAttack: usize = 0xD0;
                pub const m_nOldTotalShootPositionHistoryCount: usize = 0xD4;
                pub const m_nOldTotalInputHistoryCount: usize = 0x370;
                pub const m_networkAnimTiming: usize = 0x15C0;
                pub const m_bBlockInspectUntilNextGraphUpdate: usize = 0x15D8;
            };


            pub const C_PhysMagnet = struct {
                pub const m_aAttachedObjectsFromServer: usize = 0x1268;
                pub const m_aAttachedObjects: usize = 0x1280;
            };


            pub const CEnvSoundscapeTriggerableAlias_snd_soundscape_triggerable = struct {
            };


            pub const C_Breakable = struct {
            };


            pub const C_PlantedC4 = struct {
                pub const m_bBombTicking: usize = 0x1288;
                pub const m_nBombSite: usize = 0x128C;
                pub const m_nSourceSoundscapeHash: usize = 0x1290;
                pub const m_entitySpottedState: usize = 0x1298;
                pub const m_flNextGlow: usize = 0x12B0;
                pub const m_flNextBeep: usize = 0x12B4;
                pub const m_flC4Blow: usize = 0x12B8;
                pub const m_bCannotBeDefused: usize = 0x12BC;
                pub const m_bHasExploded: usize = 0x12BD;
                pub const m_flTimerLength: usize = 0x12C0;
                pub const m_bBeingDefused: usize = 0x12C4;
                pub const m_bTriggerWarning: usize = 0x12C8;
                pub const m_bExplodeWarning: usize = 0x12CC;
                pub const m_bC4Activated: usize = 0x12D0;
                pub const m_bTenSecWarning: usize = 0x12D1;
                pub const m_flDefuseLength: usize = 0x12D4;
                pub const m_flDefuseCountDown: usize = 0x12D8;
                pub const m_bBombDefused: usize = 0x12DC;
                pub const m_hBombDefuser: usize = 0x12E0;
                pub const m_AttributeManager: usize = 0x12E8;
                pub const m_hDefuserMultimeter: usize = 0x18F8;
                pub const m_flNextRadarFlashTime: usize = 0x18FC;
                pub const m_bRadarFlash: usize = 0x1900;
                pub const m_pBombDefuser: usize = 0x1904;
                pub const m_fLastDefuseTime: usize = 0x1908;
                pub const m_pPredictionOwner: usize = 0x1910;
                pub const m_vecC4ExplodeSpectatePos: usize = 0x1918;
                pub const m_vecC4ExplodeSpectateAng: usize = 0x1924;
                pub const m_flC4ExplodeSpectateDuration: usize = 0x1930;
            };


            pub const CCSCustomHudLayoutState = struct {
                pub const m_playerSlot: usize = 0x30;
                pub const m_bInputCaptureEnabled: usize = 0x34;
                pub const m_vecHasClasses: usize = 0x38;
                pub const m_vecDialogVariableStrings: usize = 0x50;
            };


            pub const CCSGO_WingmanIntroCharacterPosition = struct {
            };


            pub const CFilterName = struct {
                pub const m_iFilterName: usize = 0x638;
            };


            pub const C_RagdollProp = struct {
                pub const m_ragEnabled: usize = 0x1268;
                pub const m_ragPos: usize = 0x1280;
                pub const m_ragAngles: usize = 0x1298;
                pub const m_flBlendWeight: usize = 0x12B0;
                pub const m_hRagdollSource: usize = 0x12B4;
                pub const m_iEyeAttachment: usize = 0x12B8;
                pub const m_flBlendWeightCurrent: usize = 0x12BC;
                pub const m_parentPhysicsBoneIndices: usize = 0x12C0;
                pub const m_worldSpaceBoneComputationOrder: usize = 0x12D8;
            };





            pub const CPulse_CallInfo = struct {
                pub const m_PortName: usize = 0x0;
                pub const m_nEditorNodeID: usize = 0x10;
                pub const m_RegisterMap: usize = 0x18;
                pub const m_CallMethodID: usize = 0x48;
                pub const m_nSrcChunk: usize = 0x4C;
                pub const m_nSrcInstruction: usize = 0x50;
                pub const m_nBreakDestChunk: usize = 0x54;
                pub const m_nBreakDestInstruction: usize = 0x58;
            };


            pub const C_MapPreviewParticleSystem = struct {
            };


            pub const CBaseAnimGraph = struct {
                pub const m_graphControllerManager: usize = 0x1098;
                pub const m_pMainGraphController: usize = 0x1130;
                pub const m_bInitiallyPopulateInterpHistory: usize = 0x1138;
                pub const m_bSuppressAnimEventSounds: usize = 0x113A;
                pub const m_OnLayerCycleUpdated: usize = 0x1140;
                pub const m_OnExternalChoreoGraphChanged: usize = 0x1160;
                pub const m_bAnimGraphUpdateEnabled: usize = 0x1180;
                pub const m_bAnimationUpdateScheduled: usize = 0x1181;
                pub const m_vecForce: usize = 0x1184;
                pub const m_nForceBone: usize = 0x1190;
                pub const m_pClientsideRagdoll: usize = 0x1198;
                pub const m_bBuiltRagdoll: usize = 0x11A0;
                pub const m_pRagdollControl: usize = 0x11B0;
                pub const m_RagdollPose: usize = 0x11B8;
                pub const m_bRagdollEnabled: usize = 0x1200;
                pub const m_bRagdollClientSide: usize = 0x1201;
                pub const m_bShouldUpdateTransformations: usize = 0x1202;
                pub const m_bHasAnimatedMaterialAttributes: usize = 0x1210;
            };





            pub const CPulseCell_InlineNodeSkipSelector = struct {
                pub const m_nFlowNodeID: usize = 0x48;
                pub const m_bAnd: usize = 0x4C;
                pub const m_PassOutflow: usize = 0x50;
                pub const m_FailOutflow: usize = 0x68;
            };


            pub const C_LightEntity = struct {
                pub const m_CLightComponent: usize = 0x1098;
            };


            pub const C_WeaponM249 = struct {
            };


            pub const C_LocalTempEntity = struct {
                pub const flags: usize = 0x1268;
                pub const die: usize = 0x126C;
                pub const m_flFrameMax: usize = 0x1270;
                pub const x: usize = 0x1274;
                pub const y: usize = 0x1278;
                pub const fadeSpeed: usize = 0x127C;
                pub const bounceFactor: usize = 0x1280;
                pub const hitSound: usize = 0x1284;
                pub const priority: usize = 0x1288;
                pub const tentOffset: usize = 0x128C;
                pub const m_vecTempEntAngVelocity: usize = 0x1298;
                pub const tempent_renderamt: usize = 0x12A4;
                pub const m_vecNormal: usize = 0x12A8;
                pub const m_flSpriteScale: usize = 0x12B4;
                pub const m_nFlickerFrame: usize = 0x12B8;
                pub const m_flFrameRate: usize = 0x12BC;
                pub const m_flFrame: usize = 0x12C0;
                pub const m_pszImpactEffect: usize = 0x12C8;
                pub const m_pszParticleEffect: usize = 0x12D0;
                pub const m_bParticleCollision: usize = 0x12D8;
                pub const m_iLastCollisionFrame: usize = 0x12DC;
                pub const m_vLastCollisionOrigin: usize = 0x12E0;
                pub const m_vecTempEntVelocity: usize = 0x12EC;
                pub const m_vecPrevAbsOrigin: usize = 0x12F8;
                pub const m_vecTempEntAcceleration: usize = 0x1304;
            };


            pub const C_WeaponTaser = struct {
                pub const m_fFireTime: usize = 0x1F90;
                pub const m_nLastAttackTick: usize = 0x1F94;
            };


            pub const C_PointEntity = struct {
            };


            pub const C_SingleplayRules = struct {
            };


            pub const CLogicalEntity = struct {
            };


            pub const C_PrecipitationBlocker = struct {
            };


            pub const C_CSGO_CounterTerroristTeamIntroCamera = struct {
            };


            pub const C_SoundOpvarSetPathCornerEntity = struct {
            };


            pub const CPlayer_WeaponServices = struct {
                pub const m_hMyWeapons: usize = 0x48;
                pub const m_hActiveWeapon: usize = 0x60;
                pub const m_hLastWeapon: usize = 0x64;
                pub const m_iAmmo: usize = 0x68;
            };


            pub const C_WeaponNegev = struct {
            };


            pub const C_WeaponFiveSeven = struct {
            };


            pub const C_WeaponSawedoff = struct {
            };


            pub const C_TriggerVolume = struct {
            };







            pub const CPulseCell_LimitCount = struct {
                pub const m_nLimitCount: usize = 0x48;
            };





            pub const CPulseCell_Step_CallExternalMethod = struct {
                pub const m_MethodName: usize = 0xD8;
                pub const m_nBlackboardIndex: usize = 0xE8;
                pub const m_ExpectedArgs: usize = 0xF0;
                pub const m_nAsyncCallMode: usize = 0x100;
                pub const m_OnFinished: usize = 0x108;
            };


            pub const C_WeaponMP9 = struct {
            };


            pub const C_DynamicPropAlias_prop_dynamic_override = struct {
            };


            pub const CEnvSoundscapeTriggerable = struct {
            };


            pub const C_PlayerPing = struct {
                pub const m_hPlayer: usize = 0x630;
                pub const m_hPingedEntity: usize = 0x634;
                pub const m_iType: usize = 0x638;
                pub const m_bUrgent: usize = 0x63C;
                pub const m_szPlaceName: usize = 0x63D;
            };


            pub const C_AK47 = struct {
            };


            pub const C_CSGO_MapPreviewCameraPathNode = struct {
                pub const m_szParentPathUniqueID: usize = 0x600;
                pub const m_nPathIndex: usize = 0x608;
                pub const m_vInTangentLocal: usize = 0x60C;
                pub const m_vOutTangentLocal: usize = 0x618;
                pub const m_flFOV: usize = 0x624;
                pub const m_flCameraSpeed: usize = 0x628;
                pub const m_flEaseIn: usize = 0x62C;
                pub const m_flEaseOut: usize = 0x630;
                pub const m_vInTangentWorld: usize = 0x634;
                pub const m_vOutTangentWorld: usize = 0x640;
            };


            pub const C_CSPlayerResource = struct {
                pub const m_bHostageAlive: usize = 0x600;
                pub const m_isHostageFollowingSomeone: usize = 0x60C;
                pub const m_iHostageEntityIDs: usize = 0x618;
                pub const m_bombsiteCenterA: usize = 0x648;
                pub const m_bombsiteCenterB: usize = 0x654;
                pub const m_hostageRescueX: usize = 0x660;
                pub const m_hostageRescueY: usize = 0x670;
                pub const m_hostageRescueZ: usize = 0x680;
                pub const m_bEndMatchNextMapAllVoted: usize = 0x690;
                pub const m_foundGoalPositions: usize = 0x691;
            };


            pub const CSkyboxReference = struct {
                pub const m_worldGroupId: usize = 0x600;
                pub const m_hSkyCamera: usize = 0x604;
            };


            pub const C_IncendiaryGrenade = struct {
            };


            pub const CFilterClass = struct {
                pub const m_iFilterClass: usize = 0x638;
            };


            pub const C_PointCameraVFOV = struct {
                pub const m_flVerticalFOV: usize = 0x660;
            };


            pub const C_PointCamera = struct {
                pub const m_FOV: usize = 0x600;
                pub const m_Resolution: usize = 0x604;
                pub const m_bFogEnable: usize = 0x608;
                pub const m_FogColor: usize = 0x60C;
                pub const m_flFogStart: usize = 0x610;
                pub const m_flFogEnd: usize = 0x614;
                pub const m_flFogMaxDensity: usize = 0x618;
                pub const m_bActive: usize = 0x61C;
                pub const m_bUseScreenAspectRatio: usize = 0x61D;
                pub const m_flAspectRatio: usize = 0x620;
                pub const m_bNoSky: usize = 0x624;
                pub const m_fBrightness: usize = 0x628;
                pub const m_flZFar: usize = 0x62C;
                pub const m_flZNear: usize = 0x630;
                pub const m_bCanHLTVUse: usize = 0x634;
                pub const m_bAlignWithParent: usize = 0x635;
                pub const m_bDofEnabled: usize = 0x636;
                pub const m_flDofNearBlurry: usize = 0x638;
                pub const m_flDofNearCrisp: usize = 0x63C;
                pub const m_flDofFarCrisp: usize = 0x640;
                pub const m_flDofFarBlurry: usize = 0x644;
                pub const m_flDofTiltToGround: usize = 0x648;
                pub const m_TargetFOV: usize = 0x64C;
                pub const m_DegreesPerSecond: usize = 0x650;
                pub const m_bIsOn: usize = 0x654;
                pub const m_pNext: usize = 0x658;
            };


            pub const CPathWithDynamicNodes = struct {
                pub const m_vecPathNodes: usize = 0x710;
                pub const m_xInitialPathWorldToLocal: usize = 0x730;
                pub const m_eDesiredDirection: usize = 0x750;
                pub const m_bIgnoreParentRotation: usize = 0x754;
            };


            pub const CBaseFilter = struct {
                pub const m_bNegated: usize = 0x600;
                pub const m_OnPass: usize = 0x608;
                pub const m_OnFail: usize = 0x620;
            };


            pub const WeaponPurchaseTracker_t = struct {
                pub const m_weaponPurchases: usize = 0x8;
            };


            pub const CMapInfo = struct {
                pub const m_iBuyingStatus: usize = 0x600;
                pub const m_flBombRadius: usize = 0x604;
                pub const m_iPetPopulation: usize = 0x608;
                pub const m_bUseNormalSpawnsForDM: usize = 0x60C;
                pub const m_bDisableAutoGeneratedDMSpawns: usize = 0x60D;
                pub const m_flBotMaxVisionDistance: usize = 0x610;
                pub const m_iHostageCount: usize = 0x614;
                pub const m_bFadePlayerVisibilityFarZ: usize = 0x618;
                pub const m_bRainTraceToSkyEnabled: usize = 0x619;
                pub const m_bGPUCullSkybox: usize = 0x61A;
                pub const m_flEnvRainStrength: usize = 0x61C;
                pub const m_flEnvPuddleRippleStrength: usize = 0x620;
                pub const m_flEnvPuddleRippleDirection: usize = 0x624;
                pub const m_flEnvWetnessCoverage: usize = 0x628;
                pub const m_flEnvWetnessDryingAmount: usize = 0x62C;
                pub const m_bFrostEnabled: usize = 0x630;
            };


            pub const C_CSGO_EndOfMatchCamera = struct {
            };


            pub const C_BaseGrenade = struct {
                pub const m_bHasWarnedAI: usize = 0x1268;
                pub const m_bIsSmokeGrenade: usize = 0x1269;
                pub const m_bIsLive: usize = 0x126A;
                pub const m_DmgRadius: usize = 0x126C;
                pub const m_flDetonateTime: usize = 0x1270;
                pub const m_flWarnAITime: usize = 0x1274;
                pub const m_flDamage: usize = 0x1278;
                pub const m_iszBounceSound: usize = 0x1280;
                pub const m_ExplosionSound: usize = 0x1288;
                pub const m_hThrower: usize = 0x1290;
                pub const m_flNextAttack: usize = 0x12A8;
                pub const m_hOriginalThrower: usize = 0x12AC;
            };


            pub const C_PlayerSprayDecal = struct {
                pub const m_nUniqueID: usize = 0x1098;
                pub const m_unAccountID: usize = 0x109C;
                pub const m_unTraceID: usize = 0x10A0;
                pub const m_rtGcTime: usize = 0x10A4;
                pub const m_vecEndPos: usize = 0x10A8;
                pub const m_vecStart: usize = 0x10B4;
                pub const m_vecLeft: usize = 0x10C0;
                pub const m_vecNormal: usize = 0x10CC;
                pub const m_nPlayer: usize = 0x10D8;
                pub const m_nEntity: usize = 0x10DC;
                pub const m_nHitbox: usize = 0x10E0;
                pub const m_flCreationTime: usize = 0x10E4;
                pub const m_nTintID: usize = 0x10E8;
                pub const m_nVersion: usize = 0x10EC;
                pub const m_ubSignature: usize = 0x10ED;
                pub const m_SprayRenderHelper: usize = 0x1178;
            };





            pub const CEntityIdentity = struct {
                pub const m_nameStringTableIndex: usize = 0x14;
                pub const m_name: usize = 0x18;
                pub const m_designerName: usize = 0x20;
                pub const m_flags: usize = 0x30;
                pub const m_worldGroupId: usize = 0x38;
                pub const m_fDataObjectTypes: usize = 0x3C;
                pub const m_PathIndex: usize = 0x40;
                pub const m_pAttributes: usize = 0x48;
                pub const m_pPrev: usize = 0x50;
                pub const m_pNext: usize = 0x58;
                pub const m_pPrevByClass: usize = 0x60;
                pub const m_pNextByClass: usize = 0x68;
            };


            pub const CPulseCell_LimitCount__Criteria_t = struct {
                pub const m_bLimitCountPasses: usize = 0x0;
            };


            pub const C_CS2HudModelArms = struct {
            };





            pub const CBasePlayerVData = struct {
                pub const m_sModelName: usize = 0x28;
                pub const m_sModelNameAg2Override: usize = 0x108;
                pub const m_flHeadDamageMultiplier: usize = 0x1E8;
                pub const m_flChestDamageMultiplier: usize = 0x1F8;
                pub const m_flStomachDamageMultiplier: usize = 0x208;
                pub const m_flArmDamageMultiplier: usize = 0x218;
                pub const m_flLegDamageMultiplier: usize = 0x228;
                pub const m_flHoldBreathTime: usize = 0x238;
                pub const m_flDrowningDamageInterval: usize = 0x23C;
                pub const m_nDrowningDamageInitial: usize = 0x240;
                pub const m_nDrowningDamageMax: usize = 0x244;
                pub const m_nWaterSpeed: usize = 0x248;
                pub const m_flUseRange: usize = 0x24C;
                pub const m_flUseAngleTolerance: usize = 0x250;
                pub const m_flCrouchTime: usize = 0x254;
            };


            pub const C_LightSpotEntity = struct {
            };


            pub const CCSGameModeRules_Deathmatch = struct {
                pub const m_flDMBonusStartTime: usize = 0x30;
                pub const m_flDMBonusTimeLength: usize = 0x34;
                pub const m_sDMBonusWeapon: usize = 0x38;
            };








            pub const CPulseCell_CursorQueue = struct {
                pub const m_nCursorsAllowedToRunParallel: usize = 0x128;
            };








            pub const CPulseCell_Value_RandomFloat = struct {
            };


            pub const CPulseExecCursor = struct {
            };


            pub const C_Sprite = struct {
                pub const m_hSpriteMaterial: usize = 0x1098;
                pub const m_hAttachedToEntity: usize = 0x10A0;
                pub const m_nAttachment: usize = 0x10A4;
                pub const m_flSpriteFramerate: usize = 0x10A8;
                pub const m_flFrame: usize = 0x10AC;
                pub const m_flDieTime: usize = 0x10B0;
                pub const m_nBrightness: usize = 0x10C0;
                pub const m_flBrightnessDuration: usize = 0x10C4;
                pub const m_flSpriteScale: usize = 0x10C8;
                pub const m_flScaleDuration: usize = 0x10CC;
                pub const m_bWorldSpaceScale: usize = 0x10D0;
                pub const m_flGlowProxySize: usize = 0x10D4;
                pub const m_flHDRColorScale: usize = 0x10D8;
                pub const m_flLastTime: usize = 0x10DC;
                pub const m_flMaxFrame: usize = 0x10E0;
                pub const m_flStartScale: usize = 0x10E4;
                pub const m_flDestScale: usize = 0x10E8;
                pub const m_flScaleTimeStart: usize = 0x10EC;
                pub const m_nStartBrightness: usize = 0x10F0;
                pub const m_nDestBrightness: usize = 0x10F4;
                pub const m_flBrightnessTimeStart: usize = 0x10F8;
                pub const m_nSpriteWidth: usize = 0x1108;
                pub const m_nSpriteHeight: usize = 0x110C;
                pub const m_flSpeed: usize = 0x1110;
            };


            pub const C_CsmFovOverride = struct {
                pub const m_cameraName: usize = 0x600;
                pub const m_flCsmFovOverrideValue: usize = 0x608;
            };


            pub const C_WeaponGlock = struct {
            };


            pub const C_PhysicsProp = struct {
                pub const m_bAwake: usize = 0x13E0;
            };


            pub const CFilterTeam = struct {
                pub const m_iFilterTeam: usize = 0x638;
            };





            pub const CBasePlayerWeaponVData = struct {
                pub const m_szWorldModel: usize = 0x28;
                pub const m_szWorldModelAg2Override: usize = 0x108;
                pub const m_sToolsOnlyOwnerModelName: usize = 0x1E8;
                pub const m_bBuiltRightHanded: usize = 0x2C8;
                pub const m_bAllowFlipping: usize = 0x2C9;
                pub const m_sMuzzleAttachment: usize = 0x2D0;
                pub const m_szMuzzleFlashParticle: usize = 0x2F0;
                pub const m_szMuzzleFlashParticleConfig: usize = 0x3D0;
                pub const m_szBarrelSmokeParticle: usize = 0x3D8;
                pub const m_nMuzzleSmokeShotThreshold: usize = 0x4B8;
                pub const m_flMuzzleSmokeTimeout: usize = 0x4BC;
                pub const m_flMuzzleSmokeDecrementRate: usize = 0x4C0;
                pub const m_bGenerateMuzzleLight: usize = 0x4C4;
                pub const m_bShouldAnimateInWorld: usize = 0x4C5;
                pub const m_bLinkedCooldowns: usize = 0x4C6;
                pub const m_iFlags: usize = 0x4C7;
                pub const m_iWeight: usize = 0x4C8;
                pub const m_bAutoSwitchTo: usize = 0x4CC;
                pub const m_bAutoSwitchFrom: usize = 0x4CD;
                pub const m_nPrimaryAmmoType: usize = 0x4CE;
                pub const m_nSecondaryAmmoType: usize = 0x4CF;
                pub const m_iMaxClip1: usize = 0x4D0;
                pub const m_iMaxClip2: usize = 0x4D4;
                pub const m_iDefaultClip1: usize = 0x4D8;
                pub const m_iDefaultClip2: usize = 0x4DC;
                pub const m_bReserveAmmoAsClips: usize = 0x4E0;
                pub const m_bTreatAsSingleClip: usize = 0x4E1;
                pub const m_bKeepLoadedAmmo: usize = 0x4E2;
                pub const m_iRumbleEffect: usize = 0x4E4;
                pub const m_flDropSpeed: usize = 0x4E8;
                pub const m_iSlot: usize = 0x4EC;
                pub const m_iPosition: usize = 0x4F0;
                pub const m_aShootSounds: usize = 0x4F8;
            };


            pub const C_SmokeGrenade = struct {
            };


            pub const C_CSGO_PreviewPlayerAlias_csgo_player_previewmodel = struct {
            };


            pub const CCSGO_RushIntroCharacterPosition = struct {
            };


            pub const CInfoParticleTarget = struct {
            };


            pub const CCSPlayer_DamageReactServices = struct {
            };


            pub const C_PointClientUIWorldPanel = struct {
                pub const m_bForceRecreateNextUpdate: usize = 0x10D0;
                pub const m_bMoveViewToPlayerNextThink: usize = 0x10D1;
                pub const m_bCheckCSSClasses: usize = 0x10D2;
                pub const m_anchorDeltaTransform: usize = 0x10E0;
                pub const m_pOffScreenIndicator: usize = 0x1270;
                pub const m_bIgnoreInput: usize = 0x1298;
                pub const m_bLit: usize = 0x1299;
                pub const m_bFollowPlayerAcrossTeleport: usize = 0x129A;
                pub const m_flWidth: usize = 0x129C;
                pub const m_flHeight: usize = 0x12A0;
                pub const m_flDPI: usize = 0x12A4;
                pub const m_flWindowUIScale: usize = 0x12A8;
                pub const m_flInteractDistance: usize = 0x12AC;
                pub const m_flDepthOffset: usize = 0x12B0;
                pub const m_unOwnerContext: usize = 0x12B4;
                pub const m_unHorizontalAlign: usize = 0x12B8;
                pub const m_unVerticalAlign: usize = 0x12BC;
                pub const m_unOrientation: usize = 0x12C0;
                pub const m_bAllowInteractionFromAllSceneWorlds: usize = 0x12C4;
                pub const m_vecCSSClasses: usize = 0x12C8;
                pub const m_bOpaque: usize = 0x12E0;
                pub const m_bNoDepth: usize = 0x12E1;
                pub const m_bVisibleWhenParentNoDraw: usize = 0x12E2;
                pub const m_bRenderBackface: usize = 0x12E3;
                pub const m_bUseOffScreenIndicator: usize = 0x12E4;
                pub const m_bExcludeFromSaveGames: usize = 0x12E5;
                pub const m_bGrabbable: usize = 0x12E6;
                pub const m_bOnlyRenderToTexture: usize = 0x12E7;
                pub const m_bDisableMipGen: usize = 0x12E8;
                pub const m_nExplicitImageLayout: usize = 0x12EC;
                pub const m_bIgnoreParentOrientation: usize = 0x12F0;
            };


            pub const C_EntityFlame = struct {
                pub const m_hEntAttached: usize = 0x600;
                pub const m_hOldAttached: usize = 0x628;
                pub const m_bCheapEffect: usize = 0x62C;
            };


            pub const CBaseAnimGraphAlias_baseanimating = struct {
            };


            pub const CBasePlayerController = struct {
                pub const m_CommandContext: usize = 0x608;
                pub const m_nInButtonsWhichAreToggles: usize = 0x6B0;
                pub const m_nTickBase: usize = 0x6B8;
                pub const m_hPawn: usize = 0x6BC;
                pub const m_bKnownTeamMismatch: usize = 0x6C0;
                pub const m_hPredictedPawn: usize = 0x6C4;
                pub const m_nSplitScreenSlot: usize = 0x6CC;
                pub const m_hSplitOwner: usize = 0x6D0;
                pub const m_hSplitScreenPlayers: usize = 0x6D8;
                pub const m_bIsHLTV: usize = 0x6F0;
                pub const m_iConnected: usize = 0x6F4;
                pub const m_iMostConnected: usize = 0x6F8;
                pub const m_iszPlayerName: usize = 0x6FC;
                pub const m_steamID: usize = 0x788;
                pub const m_bIsLocalPlayerController: usize = 0x790;
                pub const m_bNoClipEnabled: usize = 0x791;
                pub const m_iDesiredFOV: usize = 0x794;
            };


            pub const C_CSGO_EndOfMatchLineupEndpoint = struct {
            };





            pub const GeneratedTextureHandle_t = struct {
                pub const m_strBitmapName: usize = 0x0;
            };






            pub const CompositeMaterialInputContainer_t = struct {
                pub const m_bEnabled: usize = 0x0;
                pub const m_nCompositeMaterialInputContainerSourceType: usize = 0x4;
                pub const m_strSpecificContainerMaterial: usize = 0x8;
                pub const m_strAttrName: usize = 0xE8;
                pub const m_strAlias: usize = 0xF0;
                pub const m_vecLooseVariables: usize = 0xF8;
                pub const m_strAttrNameForVar: usize = 0x110;
                pub const m_bExposeExternally: usize = 0x118;
            };






            pub const CompositeMaterialAssemblyProcedure_t = struct {
                pub const m_vecCompMatIncludes: usize = 0x0;
                pub const m_vecMatchFilters: usize = 0x18;
                pub const m_vecCompositeInputContainers: usize = 0x30;
                pub const m_vecPropertyMutators: usize = 0x48;
            };






            pub const CompositeMaterialInputLooseVariable_t = struct {
                pub const m_strName: usize = 0x0;
                pub const m_bExposeExternally: usize = 0x8;
                pub const m_strExposedFriendlyName: usize = 0x10;
                pub const m_strExposedFriendlyGroupName: usize = 0x18;
                pub const m_bExposedVariableIsFixedRange: usize = 0x20;
                pub const m_strExposedVisibleWhenTrue: usize = 0x28;
                pub const m_strExposedHiddenWhenTrue: usize = 0x30;
                pub const m_strExposedValueList: usize = 0x38;
                pub const m_nVariableType: usize = 0x40;
                pub const m_bValueBoolean: usize = 0x44;
                pub const m_nValueIntX: usize = 0x48;
                pub const m_nValueIntY: usize = 0x4C;
                pub const m_nValueIntZ: usize = 0x50;
                pub const m_nValueIntW: usize = 0x54;
                pub const m_bHasFloatBounds: usize = 0x58;
                pub const m_flValueFloatX: usize = 0x5C;
                pub const m_flValueFloatX_Min: usize = 0x60;
                pub const m_flValueFloatX_Max: usize = 0x64;
                pub const m_flValueFloatY: usize = 0x68;
                pub const m_flValueFloatY_Min: usize = 0x6C;
                pub const m_flValueFloatY_Max: usize = 0x70;
                pub const m_flValueFloatZ: usize = 0x74;
                pub const m_flValueFloatZ_Min: usize = 0x78;
                pub const m_flValueFloatZ_Max: usize = 0x7C;
                pub const m_flValueFloatW: usize = 0x80;
                pub const m_flValueFloatW_Min: usize = 0x84;
                pub const m_flValueFloatW_Max: usize = 0x88;
                pub const m_cValueColor4: usize = 0x8C;
                pub const m_nValueSystemVar: usize = 0x90;
                pub const m_strResourceMaterial: usize = 0x98;
                pub const m_strTextureContentAssetPath: usize = 0x178;
                pub const m_strTextureRuntimeResourcePath: usize = 0x180;
                pub const m_strTextureCompilationVtexTemplate: usize = 0x260;
                pub const m_nTextureType: usize = 0x268;
                pub const m_strString: usize = 0x270;
                pub const m_strPanoramaPanelPath: usize = 0x278;
                pub const m_nPanoramaRenderRes: usize = 0x280;
            };





            pub const screenshake_t = struct {
                pub const endtime: usize = 0x0;
                pub const duration: usize = 0x4;
                pub const amplitude: usize = 0x8;
                pub const frequency: usize = 0xC;
                pub const nextShake: usize = 0x10;
                pub const offset: usize = 0x14;
                pub const angle: usize = 0x20;
                pub const direction: usize = 0x28;
                pub const nShakeType: usize = 0x34;
            };





            pub const CCS2UIPawnGraphController = struct {
                pub const m_nAnimationSeed: usize = 0xC0;
                pub const m_characterMode: usize = 0xD8;
                pub const m_bCharacterModeReset: usize = 0xF0;
                pub const m_nTeamPreviewVariant: usize = 0x108;
                pub const m_nTeamPreviewRandom: usize = 0x120;
                pub const m_nTeamPreviewPosition: usize = 0x138;
                pub const m_endOfMatchCelebration: usize = 0x150;
                pub const m_action: usize = 0x168;
                pub const m_bannerAnimation: usize = 0x180;
                pub const m_weaponCategory: usize = 0x198;
                pub const m_weaponType: usize = 0x1B0;
                pub const m_weaponState: usize = 0x1C8;
                pub const m_inspectTurnAngle: usize = 0x1E0;
                pub const m_nChickSnapshotVariant: usize = 0x1F8;
                pub const m_nChickLifeStage: usize = 0x210;
                pub const m_bCT: usize = 0x228;
            };





            pub const inv_image_light_barn_t = struct {
                pub const color: usize = 0x0;
                pub const angle: usize = 0xC;
                pub const brightness: usize = 0x18;
                pub const orbit_distance: usize = 0x1C;
            };





            pub const inv_image_map_t = struct {
                pub const map_name: usize = 0x0;
                pub const map_rotation: usize = 0x8;
            };





            pub const inv_image_light_fill_t = struct {
                pub const color: usize = 0x0;
                pub const angle: usize = 0xC;
                pub const brightness: usize = 0x18;
            };


            pub const CInterpolatedValue = struct {
                pub const m_flStartTime: usize = 0x0;
                pub const m_flEndTime: usize = 0x4;
                pub const m_flStartValue: usize = 0x8;
                pub const m_flEndValue: usize = 0xC;
                pub const m_nInterpType: usize = 0x10;
            };





            pub const inv_image_item_t = struct {
                pub const position: usize = 0x0;
                pub const angle: usize = 0xC;
                pub const pose_sequence: usize = 0x18;
            };





            pub const TimedEvent = struct {
                pub const m_TimeBetweenEvents: usize = 0x0;
                pub const m_fNextEvent: usize = 0x4;
            };


            pub const CFlashlightEffect = struct {
                pub const m_bIsOn: usize = 0x10;
                pub const m_bMuzzleFlashEnabled: usize = 0x20;
                pub const m_flMuzzleFlashBrightness: usize = 0x24;
                pub const m_quatMuzzleFlashOrientation: usize = 0x30;
                pub const m_vecMuzzleFlashOrigin: usize = 0x40;
                pub const m_flFov: usize = 0x4C;
                pub const m_flFarZ: usize = 0x50;
                pub const m_flLinearAtten: usize = 0x54;
                pub const m_bCastsShadows: usize = 0x58;
                pub const m_flCurrentPullBackDist: usize = 0x5C;
                pub const m_FlashlightTexture: usize = 0x60;
                pub const m_MuzzleFlashTexture: usize = 0x68;
                pub const m_textureName: usize = 0x70;
            };





            pub const inv_image_camera_t = struct {
                pub const angle: usize = 0x0;
                pub const fov_h: usize = 0xC;
                pub const fov_v: usize = 0x10;
                pub const znear: usize = 0x14;
                pub const zfar: usize = 0x18;
                pub const target: usize = 0x1C;
                pub const target_nudge: usize = 0x28;
                pub const orbit_distance: usize = 0x34;
            };














            pub const CInventoryImageData = struct {
                pub const m_nNodeType: usize = 0x0;
                pub const name: usize = 0x8;
                pub const inventory_image_data: usize = 0x10;
            };





            pub const inv_image_clearcolor_t = struct {
                pub const color: usize = 0x0;
            };





            pub const C_CommandContext = struct {
                pub const needsprocessing: usize = 0x0;
                pub const command_number: usize = 0xA0;
            };





            pub const CompositeMaterialEditorPoint_t = struct {
                pub const m_ModelName: usize = 0x0;
                pub const m_nSequenceIndex: usize = 0xE0;
                pub const m_flCycle: usize = 0xE4;
                pub const m_KVModelStateChoices: usize = 0xE8;
                pub const m_bEnableChildModel: usize = 0xF8;
                pub const m_ChildModelName: usize = 0x100;
                pub const m_vecCompositeMaterialAssemblyProcedures: usize = 0x1E0;
                pub const m_vecCompositeMaterials: usize = 0x1F8;
            };


            pub const CPlayerSprayDecalRenderHelper = struct {
            };


            pub const C_IronSightController = struct {
                pub const m_bIronSightAvailable: usize = 0x10;
                pub const m_flIronSightAmount: usize = 0x14;
                pub const m_flIronSightAmountGained: usize = 0x18;
                pub const m_flIronSightAmountBiased: usize = 0x1C;
                pub const m_flIronSightAmount_Interpolated: usize = 0x20;
                pub const m_flIronSightAmountGained_Interpolated: usize = 0x24;
                pub const m_flIronSightAmountBiased_Interpolated: usize = 0x28;
                pub const m_flInterpolationLastUpdated: usize = 0x2C;
                pub const m_angDeltaAverage: usize = 0x30;
                pub const m_angViewLast: usize = 0x90;
                pub const m_vecDotCoords: usize = 0x9C;
                pub const m_flFiringInaccuracyExtraWidthMultiplier: usize = 0xA4;
                pub const m_flSpeedRatio: usize = 0xA8;
            };






            pub const CompMatMutatorCondition_t = struct {
                pub const m_nMutatorCondition: usize = 0x0;
                pub const m_strMutatorConditionContainerName: usize = 0x8;
                pub const m_strMutatorConditionContainerVarName: usize = 0x10;
                pub const m_strMutatorConditionContainerVarValue: usize = 0x18;
                pub const m_bPassWhenTrue: usize = 0x20;
            };





            pub const inv_image_data_t = struct {
                pub const map: usize = 0x0;
                pub const item: usize = 0x10;
                pub const camera: usize = 0x30;
                pub const lightsun: usize = 0x68;
                pub const lightfill: usize = 0x84;
                pub const light0: usize = 0xA0;
                pub const light1: usize = 0xC0;
                pub const clearcolor: usize = 0xE0;
            };






            pub const CompMatPropertyMutator_t = struct {
                pub const m_bEnabled: usize = 0x0;
                pub const m_nMutatorCommandType: usize = 0x4;
                pub const m_strInitWith_Container: usize = 0x8;
                pub const m_strCopyProperty_InputContainerSrc: usize = 0x10;
                pub const m_strCopyProperty_InputContainerProperty: usize = 0x18;
                pub const m_strCopyProperty_TargetProperty: usize = 0x20;
                pub const m_strRandomRollInputVars_SeedInputVar: usize = 0x28;
                pub const m_vecRandomRollInputVars_InputVarsToRoll: usize = 0x30;
                pub const m_strCopyMatchingKeys_InputContainerSrc: usize = 0x48;
                pub const m_strCopyKeysWithSuffix_InputContainerSrc: usize = 0x50;
                pub const m_strCopyKeysWithSuffix_FindSuffix: usize = 0x58;
                pub const m_strCopyKeysWithSuffix_ReplaceSuffix: usize = 0x60;
                pub const m_nSetValue_Value: usize = 0x68;
                pub const m_strGenerateTexture_TargetParam: usize = 0x2F0;
                pub const m_strGenerateTexture_InitialContainer: usize = 0x2F8;
                pub const m_nResolution: usize = 0x300;
                pub const m_bIsScratchTarget: usize = 0x304;
                pub const m_strCompressionFormat: usize = 0x308;
                pub const m_bSplatDebugInfo: usize = 0x310;
                pub const m_bCaptureInRenderDoc: usize = 0x311;
                pub const m_vecTexGenInstructions: usize = 0x318;
                pub const m_vecConditionalMutators: usize = 0x330;
                pub const m_strPopInputQueue_Container: usize = 0x348;
                pub const m_strDrawText_InputContainerSrc: usize = 0x350;
                pub const m_strDrawText_InputContainerProperty: usize = 0x358;
                pub const m_vecDrawText_Position: usize = 0x360;
                pub const m_colDrawText_Color: usize = 0x368;
                pub const m_strDrawText_Font: usize = 0x370;
                pub const m_vecConditions: usize = 0x378;
            };





            pub const CCompositeMaterialEditorDoc = struct {
                pub const m_nVersion: usize = 0x8;
                pub const m_Points: usize = 0x10;
                pub const m_KVthumbnail: usize = 0x28;
            };





            pub const CClientAlphaProperty = struct {
                pub const m_nDistFadeStart: usize = 0x10;
                pub const m_nDistFadeEnd: usize = 0x12;
                pub const m_nDesyncOffset: usize = 0x0;
                pub const m_bAlphaOverride: usize = 0x0;
                pub const m_bShadowAlphaOverride: usize = 0x0;
                pub const m_nRenderMode: usize = 0x0;
                pub const m_nRenderFX: usize = 0x0;
                pub const m_nAlpha: usize = 0x17;
                pub const m_flFadeScale: usize = 0x18;
                pub const m_flRenderFxStartTime: usize = 0x1C;
                pub const m_flRenderFxDuration: usize = 0x20;
            };





            pub const screenfade_t = struct {
                pub const Speed: usize = 0x0;
                pub const End: usize = 0x4;
                pub const Reset: usize = 0x8;
                pub const m_Color: usize = 0xC;
                pub const Flags: usize = 0x10;
            };


            pub const CGlobalLightBase = struct {
                pub const m_bSpotLight: usize = 0x10;
                pub const m_SpotLightOrigin: usize = 0x14;
                pub const m_SpotLightAngles: usize = 0x20;
                pub const m_ShadowDirection: usize = 0x2C;
                pub const m_AmbientDirection: usize = 0x38;
                pub const m_SpecularDirection: usize = 0x44;
                pub const m_InspectorSpecularDirection: usize = 0x50;
                pub const m_flSpecularPower: usize = 0x5C;
                pub const m_flSpecularIndependence: usize = 0x60;
                pub const m_SpecularColor: usize = 0x64;
                pub const m_bStartDisabled: usize = 0x68;
                pub const m_bEnabled: usize = 0x69;
                pub const m_LightColor: usize = 0x6C;
                pub const m_AmbientColor1: usize = 0x70;
                pub const m_AmbientColor2: usize = 0x74;
                pub const m_AmbientColor3: usize = 0x78;
                pub const m_flSunDistance: usize = 0x7C;
                pub const m_flFOV: usize = 0x80;
                pub const m_flNearZ: usize = 0x84;
                pub const m_flFarZ: usize = 0x88;
                pub const m_bEnableShadows: usize = 0x8C;
                pub const m_bOldEnableShadows: usize = 0x8D;
                pub const m_bBackgroundClearNotRequired: usize = 0x8E;
                pub const m_flCloudScale: usize = 0x90;
                pub const m_flCloud1Speed: usize = 0x94;
                pub const m_flCloud1Direction: usize = 0x98;
                pub const m_flCloud2Speed: usize = 0x9C;
                pub const m_flCloud2Direction: usize = 0xA0;
                pub const m_flAmbientScale1: usize = 0xB0;
                pub const m_flAmbientScale2: usize = 0xB4;
                pub const m_flGroundScale: usize = 0xB8;
                pub const m_flLightScale: usize = 0xBC;
                pub const m_flFoWDarkness: usize = 0xC0;
                pub const m_bEnableSeparateSkyboxFog: usize = 0xC4;
                pub const m_vFowColor: usize = 0xC8;
                pub const m_ViewOrigin: usize = 0xD4;
                pub const m_ViewAngles: usize = 0xE0;
                pub const m_flViewFoV: usize = 0xEC;
                pub const m_WorldPoints: usize = 0xF0;
                pub const m_vFogOffsetLayer0: usize = 0x4A8;
                pub const m_vFogOffsetLayer1: usize = 0x4B0;
                pub const m_hEnvWind: usize = 0x4B8;
                pub const m_hEnvSky: usize = 0x4BC;
            };





            pub const IClientAlphaProperty = struct {
            };





            pub const inv_image_light_sun_t = struct {
                pub const color: usize = 0x0;
                pub const angle: usize = 0xC;
                pub const brightness: usize = 0x18;
            };






            pub const CompositeMaterialMatchFilter_t = struct {
                pub const m_nCompositeMaterialMatchFilterType: usize = 0x0;
                pub const m_strMatchFilter: usize = 0x8;
                pub const m_strMatchValue: usize = 0x10;
                pub const m_bPassWhenTrue: usize = 0x18;
            };





            pub const CompositeMaterial_t = struct {
                pub const m_TargetKVs: usize = 0x8;
                pub const m_PreGenerationKVs: usize = 0x18;
                pub const m_FinalKVs: usize = 0x58;
                pub const m_vecGeneratedTextures: usize = 0x80;
            };
        };
    };
};
