


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const soundsystem_dll = struct {


            pub const VMixUpMixRule_t = enum(u8) {
                DIVIDE = 0x0,
                BROADCAST = 0x1
            };


            pub const SndSeqInstrumentType_t = enum(u32) {
                eSndSeqInstNull = 0x0,
                eSndSeqInstSndEvt = 0x1,
                eSndSeqInstMidiSampler = 0x2
            };


            pub const EMode_t = enum(u32) {
                Peak = 0x0,
                RMS = 0x1
            };


            pub const SndBeatMidiStatusType_t = enum(u32) {
                SndSeqMidiStatusNoteOff = 0x8,
                SndSeqMidiStatusNoteOn = 0x9,
                SndSeqMidiStatusKeyPressure = 0xA,
                SndSeqMidiStatusCtrlChange = 0xB,
                SndSeqMidiStatusProgramChange = 0xC,
                SndSeqMidiStatusChannelPressure = 0xD,
                SndSeqMidiStatusPitchBend = 0xE
            };


            pub const VMixGraphCommandID_t = enum(u32) {
                CMD_INVALID = 0xFFFFFFFF,
                CMD_CONTROL_CONVERT_DB_TO_GAIN = 0x1,
                CMD_CONTROL_TRANSIENT_INPUT_STORE = 0x2,
                CMD_CONTROL_TRANSIENT_INPUT_RESET = 0x3,
                CMD_CONTROL_OUTPUT_STORE = 0x4,
                CMD_CONTROL_EVALUATE_CURVE = 0x5,
                CMD_CONTROL_COPY = 0x6,
                CMD_CONTROL_COND_COPY_IF_NEGATIVE = 0x7,
                CMD_CONTROL_REMAP_LINEAR = 0x8,
                CMD_CONTROL_REMAP_SINE = 0x9,
                CMD_CONTROL_REMAP_LOGLINEAR = 0xA,
                CMD_CONTROL_MAX = 0xB,
                CMD_CONTROL_RESET_TIMER = 0xC,
                CMD_CONTROL_INCREMENT_TIMER = 0xD,
                CMD_CONTROL_EVAL_ENVELOPE = 0xE,
                CMD_CONTROL_SINE_BLEND = 0xF,
                CMD_SUBMIX_PROCESS = 0x10,
                CMD_SUBMIX_GENERATE = 0x11,
                CMD_SUBMIX_GENERATE_SIDECHAIN = 0x12,
                CMD_SUBMIX_EXTRACTCONTAINER = 0x13,
                CMD_SUBMIX_DEBUG = 0x14,
                CMD_SUBMIX_MIX2x1 = 0x15,
                CMD_SUBMIX_OUTPUT = 0x16,
                CMD_SUBMIX_OUTPUTx2 = 0x17,
                CMD_SUBMIX_COPY = 0x18,
                CMD_SUBMIX_ACCUMULATE = 0x19,
                CMD_SUBMIX_METER = 0x1A,
                CMD_SUBMIX_METER_SPECTRUM = 0x1B,
                CMD_IMPULSERESPONSE_INPUT_STORE = 0x1C,
                CMD_PROCESSOR_SET_IMPULSERESPONSE_VALUE = 0x1D,
                CMD_REMAP_VSND_TO_IMPULSERESPONSE = 0x1E,
                CMD_IMPULSERESPONSE_RESET = 0x1F,
                CMD_BLEND_VSNDS_TO_IMPULSERESPONSE = 0x20,
                CMD_IMPULSERESPONSE_DELAY = 0x21
            };


            pub const EWaveform = enum(u8) {
                Sine = 0x0,
                Square = 0x1,
                Saw = 0x2,
                Triangle = 0x3,
                Noise = 0x4
            };


            pub const VMixFilterChannelSet_t = enum(u8) {
                FILTER_ALL_CHANNELS = 0x0,
                FILTER_LEFT_ONLY = 0x1,
                FILTER_RIGHT_ONLY = 0x2,
                FILTER_MID_ONLY = 0x3,
                FILTER_SIDE_ONLY = 0x4,
                FILTER_CHANNEL_SET_MAX = 0x5
            };


            pub const VMixLFOShape_t = enum(u32) {
                LFO_SHAPE_SINE = 0x0,
                LFO_SHAPE_SQUARE = 0x1,
                LFO_SHAPE_TRI = 0x2,
                LFO_SHAPE_SAW = 0x3,
                LFO_SHAPE_NOISE = 0x4
            };


            pub const VMixOffsetType_t = enum(u32) {
                VO_CHAR = 0x0,
                VO_ARRAY = 0x1,
                VO_BOOL = 0x2,
                VO_FLOAT = 0x3,
                VO_UINT32 = 0x4,
                VO_INT32 = 0x5,
                VO_VECTOR = 0x6,
                VO_QUATERNION = 0x7,
                VO_CUBIC_SPLINE = 0x8,
                VO_VSND_INPUT = 0x9,
                VO_FLOAT_UTLVECTOR = 0xA,
                VO_SHAREDPTR_IR = 0xB,
                VO_TYPE_COUNT = 0xC
            };


            pub const VMixMixDownRule_t = enum(u8) {
                SUM = 0x0,
                LEFT = 0x1,
                RIGHT = 0x2,
                MID = 0x3,
                SIDE = 0x4
            };


            pub const VMixFilterType_t = enum(u8) {
                FILTER_UNKNOWN = 0xFF,
                FILTER_LOWPASS = 0x0,
                FILTER_HIGHPASS = 0x1,
                FILTER_BANDPASS = 0x2,
                FILTER_NOTCH = 0x3,
                FILTER_PEAKING_EQ = 0x4,
                FILTER_LOW_SHELF = 0x5,
                FILTER_HIGH_SHELF = 0x6,
                FILTER_ALLPASS = 0x7,
                FILTER_PASSTHROUGH = 0x8
            };


            pub const SndBeatTrackPlaybackType_t = enum(u32) {
                eSndBeatTrackPlaybackTypeStep = 0x0,
                eSndBeatTrackPlaybackTypeFwd = 0x1
            };


            pub const VMixSendOperator_t = enum(u16) {
                NO_VOICES = 0xFFFF,
                ALL_VOICES = 0x0,
                ROOM_VOICES = 0x1,
                FACING_VOICES = 0x2,
                MIXGROUP_VOICES = 0x3,
                NAMED_SEND = 0x4,
                INVERSE_NAMED_SENDS = 0x5,
                INVERSE_TOTAL_SEND = 0x6,
                ALL_MAX_SEND = 0x7,
                TRACK = 0x8
            };


            pub const SndBeatEventType_t = enum(u32) {
                eSndBeatEventTypeInvalid = 0x0,
                eSndBeatEventTypeBeat = 0x1,
                eSndBeatEventTypeBar = 0x2,
                eSndBeatEventTypePhrase = 0x3,
                eSndBeatEventTypeLength = 0x4,
                eSndBeatEventTypeKeys = 0x5
            };


            pub const SosActionStopType_t = enum(u32) {
                SOS_STOPTYPE_NONE = 0x0,
                SOS_STOPTYPE_TIME = 0x1,
                SOS_STOPTYPE_OPVAR = 0x2
            };


            pub const SndBeatKeyType_t = enum(u32) {
                eSndBeatPatternTypeNone = 0x0,
                eSndBeatPatternTypeKeys = 0x1,
                eSndBeatPatternTypeKeyedFloats = 0x2,
                eSndBeatPatternTypeKeyedSndEvts = 0x3,
                eSndBeatPatternTypeKeyedMidi = 0x4
            };


            pub const SosEditItemType_t = enum(u32) {
                SOS_EDIT_ITEM_TYPE_SOUNDEVENTS = 0x0,
                SOS_EDIT_ITEM_TYPE_SOUNDEVENT = 0x1,
                SOS_EDIT_ITEM_TYPE_LIBRARYSTACKS = 0x2,
                SOS_EDIT_ITEM_TYPE_STACK = 0x3,
                SOS_EDIT_ITEM_TYPE_OPERATOR = 0x4,
                SOS_EDIT_ITEM_TYPE_FIELD = 0x5
            };


            pub const SndBeatSyncType_t = enum(u32) {
                eSndBeatSyncTypeInvalid = 0x0,
                eSndBeatSyncTypeReset = 0x1,
                eSndBeatSyncTypeSeekImmediate = 0x2
            };


            pub const PlayBackMode_t = enum(u32) {
                Random = 0x0,
                RandomNoRepeats = 0x1,
                RandomAvoidLast = 0x2,
                Sequential = 0x3,
                RandomWeights = 0x4
            };


            pub const EVsndTriggerMode = enum(u32) {
                Trigger = 0x0,
                Gate = 0x1
            };


            pub const SosGroupFieldBehavior_t = enum(u32) {
                kIgnore = 0x0,
                kBranch = 0x1,
                kMatch = 0x2
            };


            pub const soundlevel_t = enum(u32) {
                SNDLVL_NONE = 0x0,
                SNDLVL_20dB = 0x14,
                SNDLVL_25dB = 0x19,
                SNDLVL_30dB = 0x1E,
                SNDLVL_35dB = 0x23,
                SNDLVL_40dB = 0x28,
                SNDLVL_45dB = 0x2D,
                SNDLVL_50dB = 0x32,
                SNDLVL_55dB = 0x37,
                SNDLVL_IDLE = 0x3C,
                SNDLVL_65dB = 0x41,
                SNDLVL_STATIC = 0x42,
                SNDLVL_70dB = 0x46,
                SNDLVL_NORM = 0x4B,
                SNDLVL_80dB = 0x50,
                SNDLVL_85dB = 0x55,
                SNDLVL_90dB = 0x5A,
                SNDLVL_95dB = 0x5F,
                SNDLVL_100dB = 0x64,
                SNDLVL_105dB = 0x69,
                SNDLVL_110dB = 0x6E,
                SNDLVL_120dB = 0x78,
                SNDLVL_130dB = 0x82,
                SNDLVL_GUNFIRE = 0x8C,
                SNDLVL_150dB = 0x96,
                SNDLVL_180dB = 0xB4
            };


            pub const VMixPannerType_t = enum(u32) {
                PANNER_TYPE_LINEAR = 0x0,
                PANNER_TYPE_EQUAL_POWER = 0x1
            };


            pub const VMixChannelOperation_t = enum(u32) {
                VMIX_CHAN_STEREO = 0x0,
                VMIX_CHAN_LEFT = 0x1,
                VMIX_CHAN_RIGHT = 0x2,
                VMIX_CHAN_SWAP = 0x3,
                VMIX_CHAN_MONO = 0x4,
                VMIX_CHAN_MID_SIDE = 0x5
            };


            pub const EMidiNote = enum(u8) {
                C = 0x0,
                C_Sharp = 0x1,
                D = 0x2,
                D_Sharp = 0x3,
                E = 0x4,
                F = 0x5,
                F_Sharp = 0x6,
                G = 0x7,
                G_Sharp = 0x8,
                A = 0x9,
                A_Sharp = 0xA,
                B = 0xB,
                Count = 0xC
            };


            pub const VMixAutoControlType_t = enum(u8) {
                VMIX_AUTO_SEND_LEVEL = 0x0,
                VMIX_AUTO_STACK_VAR = 0x1,
                VMIX_AUTO_PLAYTIME = 0x2,
                VMIX_AUTO_DISTANCE = 0x3,
                VMIX_AUTO_POSITION_X = 0x4,
                VMIX_AUTO_POSITION_Y = 0x5,
                VMIX_AUTO_POSITION_Z = 0x6,
                VMIX_AUTO_POSITION_VECTOR = 0x7,
                VMIX_AUTO_LISTENER_YAW_SIN = 0x8,
                VMIX_AUTO_LISTENER_YAW_COS = 0x9,
                VMIX_AUTO_LISTENER_PITCH_SIN = 0xA,
                VMIX_AUTO_LISTENER_PITCH_COS = 0xB,
                VMIX_AUTO_LISTENER_ROLL_SIN = 0xC,
                VMIX_AUTO_LISTENER_ROLL_COS = 0xD
            };


            pub const CVSoundFormat_t = enum(u8) {
                PCM16 = 0x0,
                PCM8 = 0x1,
                MP3 = 0x2,
                ADPCM = 0x3
            };


            pub const VMixFilterSlope_t = enum(u8) {
                FILTER_SLOPE_1POLE_6dB = 0x0,
                FILTER_SLOPE_1POLE_12dB = 0x1,
                FILTER_SLOPE_1POLE_18dB = 0x2,
                FILTER_SLOPE_1POLE_24dB = 0x3,
                FILTER_SLOPE_12dB = 0x4,
                FILTER_SLOPE_24dB = 0x5,
                FILTER_SLOPE_36dB = 0x6,
                FILTER_SLOPE_48dB = 0x7
            };


            pub const SosActionLimitSortType_t = enum(u32) {
                SOS_LIMIT_SORTTYPE_HIGHEST = 0x0,
                SOS_LIMIT_SORTTYPE_LOWEST = 0x1
            };


            pub const VMixSubgraphSwitchInterpolationType_t = enum(u32) {
                SUBGRAPH_INTERPOLATION_TEMPORAL_CROSSFADE = 0x0,
                SUBGRAPH_INTERPOLATION_TEMPORAL_FADE_OUT = 0x1,
                SUBGRAPH_INTERPOLATION_KEEP_LAST_SUBGRAPH_RUNNING = 0x2
            };


            pub const SosGroupType_t = enum(u32) {
                SOS_GROUPTYPE_DYNAMIC = 0x0,
                SOS_GROUPTYPE_STATIC = 0x1
            };


            pub const VMixOffsetCategory_t = enum(u32) {
                NULL_POINTER = 0x0,
                HEAP_OFFSET = 0x1,
                INPUT_INDEX = 0x2,
                SUBMIX_INDEX = 0x3
            };


            pub const SndBeatSyncStartType_t = enum(u32) {
                eSndBeatSyncStartTypeInvalid = 0x0,
                eSndBeatSyncStartTypeImmediate = 0x1,
                eSndBeatSyncStartTypeQueue = 0x2
            };


            pub const SosActionSetParamSortType_t = enum(u32) {
                SOS_SETPARAM_SORTTYPE_HIGHEST = 0x0,
                SOS_SETPARAM_SORTTYPE_LOWEST = 0x1
            };


            pub const EVsndPlaybackMode = enum(u32) {
                Trigger = 0x0,
                Gate = 0x1
            };





            pub const CVMixInputBase = struct {
                pub const m_name: usize = 0x0;
            };







            pub const CVoiceContainerBlender = struct {
                pub const m_firstSound: usize = 0x78;
                pub const m_secondSound: usize = 0x98;
                pub const m_flBlendFactor: usize = 0xB8;
            };





            pub const CVMixPitchShiftProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramPitchScale: usize = 0x38;
            };





            pub const VMixFreeverbDesc_t = struct {
                pub const m_flRoomSize: usize = 0x0;
                pub const m_flDamp: usize = 0x4;
                pub const m_flWidth: usize = 0x8;
                pub const m_flLateReflections: usize = 0xC;
            };





            pub const CVoiceContainerStaticAdditiveSynth__CHarmonic = struct {
                pub const m_nWaveform: usize = 0x0;
                pub const m_nFundamental: usize = 0x1;
                pub const m_nOctave: usize = 0x4;
                pub const m_flCents: usize = 0x8;
                pub const m_flPhase: usize = 0xC;
                pub const m_curve: usize = 0x10;
                pub const m_volumeScaling: usize = 0x50;
            };





            pub const CVsndTriggerSlot = struct {
                pub const m_bEnableVsnd: usize = 0x0;
                pub const m_vsnd: usize = 0x8;
                pub const m_bEnableEndcap: usize = 0x28;
                pub const m_endcapVsnd: usize = 0x30;
                pub const m_bEnableLoopcap: usize = 0x50;
                pub const m_loopcapVsnd: usize = 0x58;
                pub const m_volume: usize = 0x78;
                pub const m_fadeOut: usize = 0x7C;
                pub const m_mode: usize = 0x80;
            };





            pub const CVoiceContainerStaticAdditiveSynth__CTone = struct {
                pub const m_harmonics: usize = 0x0;
                pub const m_curve: usize = 0x18;
                pub const m_bSyncInstances: usize = 0x58;
            };






            pub const CSosGroupActionOcclusionSchema = struct {
                pub const m_flCalculationInterval: usize = 0x8;
                pub const m_flRadius: usize = 0xC;
                pub const m_flOcclusionScale: usize = 0x10;
                pub const m_flOcclusionMin: usize = 0x14;
                pub const m_flOcclusionMax: usize = 0x18;
                pub const m_flTestDepth: usize = 0x1C;
            };







            pub const CVoiceContainerRandomSampler = struct {
                pub const m_flAmplitude: usize = 0x88;
                pub const m_flAmplitudeJitter: usize = 0x8C;
                pub const m_flTimeJitter: usize = 0x90;
                pub const m_flMaxLength: usize = 0x94;
                pub const m_nNumDelayVariations: usize = 0x98;
                pub const m_grainResources: usize = 0xA0;
            };





            pub const CVMixSteamAudioDirectProcessorDesc = struct {
                pub const m_paramPositionX: usize = 0x28;
                pub const m_paramPositionY: usize = 0x2C;
                pub const m_paramPositionZ: usize = 0x30;
                pub const m_paramRightX: usize = 0x34;
                pub const m_paramRightY: usize = 0x38;
                pub const m_paramRightZ: usize = 0x3C;
                pub const m_paramUpX: usize = 0x40;
                pub const m_paramUpY: usize = 0x44;
                pub const m_paramUpZ: usize = 0x48;
                pub const m_paramAheadX: usize = 0x4C;
                pub const m_paramAheadY: usize = 0x50;
                pub const m_paramAheadZ: usize = 0x54;
                pub const m_paramApplyDistanceAttenuation: usize = 0x58;
                pub const m_paramApplyAirAbsorption: usize = 0x5C;
                pub const m_paramApplyDirectivity: usize = 0x60;
                pub const m_paramApplyOcclusion: usize = 0x64;
                pub const m_paramApplyTransmission: usize = 0x68;
                pub const m_paramDipoleWeight: usize = 0x6C;
                pub const m_paramDipolePower: usize = 0x70;
                pub const m_paramOcclusion: usize = 0x74;
                pub const m_paramTransmissionLow: usize = 0x78;
                pub const m_paramTransmissionMid: usize = 0x7C;
                pub const m_paramTransmissionHigh: usize = 0x80;
                pub const m_paramBand: usize = 0x84;
                pub const m_paramTransmission: usize = 0x88;
            };





            pub const CVMixSteamAudioHRTFProcessorDesc = struct {
                pub const m_paramPositionX: usize = 0x28;
                pub const m_paramPositionY: usize = 0x2C;
                pub const m_paramPositionZ: usize = 0x30;
                pub const m_paramInterpolation: usize = 0x34;
                pub const m_paramDirectMixLevel: usize = 0x38;
                pub const m_paramPerspectiveCorrection: usize = 0x3C;
                pub const m_paramRelativePosition: usize = 0x40;
                pub const m_paramDelayLeft: usize = 0x44;
                pub const m_paramDelayRight: usize = 0x48;
            };







            pub const CVoiceContainerDefault = struct {
            };





            pub const CVSound = struct {
                pub const m_Sentences: usize = 0x0;
                pub const m_nRate: usize = 0x10;
                pub const m_nFormat: usize = 0x14;
                pub const m_nChannels: usize = 0x18;
                pub const m_nLoopStart: usize = 0x1C;
                pub const m_nSampleCount: usize = 0x20;
                pub const m_flDuration: usize = 0x24;
                pub const m_nStreamingSize: usize = 0x28;
                pub const m_nLoopEnd: usize = 0x2C;
            };






            pub const CDSPPresetMixgroupModifierTable = struct {
                pub const m_table: usize = 0x0;
            };






            pub const CSosGroupActionSoundeventClusterSchema = struct {
                pub const m_nMinNearby: usize = 0x8;
                pub const m_flClusterEpsilon: usize = 0xC;
                pub const m_shouldPlayOpvar: usize = 0x10;
                pub const m_shouldPlayClusterChild: usize = 0x18;
                pub const m_clusterSizeOpvar: usize = 0x20;
                pub const m_groupBoundingBoxMinsOpvar: usize = 0x28;
                pub const m_groupBoundingBoxMaxsOpvar: usize = 0x30;
            };






            pub const CSosGroupActionSetSoundeventParameterSchema = struct {
                pub const m_nMaxCount: usize = 0x8;
                pub const m_flMinValue: usize = 0xC;
                pub const m_flMaxValue: usize = 0x10;
                pub const m_opvarName: usize = 0x18;
                pub const m_nSortType: usize = 0x20;
            };







            pub const CSoundContainerReference = struct {
                pub const m_namespace: usize = 0x0;
                pub const m_bUseReference: usize = 0x8;
                pub const m_sound: usize = 0x10;
                pub const m_pSound: usize = 0x18;
            };







            pub const CVoiceContainerNull = struct {
            };





            pub const VMixSubgraphSwitchDesc_t = struct {
                pub const m_name: usize = 0x0;
                pub const m_effectName: usize = 0x8;
                pub const m_subgraphs: usize = 0x10;
                pub const m_interpolationMode: usize = 0x28;
                pub const m_bOnlyTailsOnFadeOut: usize = 0x2C;
                pub const m_flInterpolationTime: usize = 0x30;
            };








            pub const CVoiceContainerAnalysisBase = struct {
                pub const m_curve: usize = 0x8;
            };






            pub const CSosGroupActionSoundeventMinMaxValuesSchema = struct {
                pub const m_strQueryPublicFieldName: usize = 0x8;
                pub const m_strDelayPublicFieldName: usize = 0x10;
                pub const m_bExcludeStoppedSounds: usize = 0x18;
                pub const m_bExcludeDelayedSounds: usize = 0x19;
                pub const m_bExcludeSoundsBelowThreshold: usize = 0x1A;
                pub const m_flExcludeSoundsMinThresholdValue: usize = 0x1C;
                pub const m_bExcludSoundsAboveThreshold: usize = 0x20;
                pub const m_flExcludeSoundsMaxThresholdValue: usize = 0x24;
                pub const m_strMinValueName: usize = 0x28;
                pub const m_strMaxValueName: usize = 0x30;
            };





            pub const CVMixEnvelopeProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_outParamLevel: usize = 0x34;
                pub const m_outParamdBLevel: usize = 0x38;
            };





            pub const CVMixCommand = struct {
                pub const m_nCommand: usize = 0x0;
                pub const m_nParameterNameHash: usize = 0x4;
                pub const m_nOutputSubmix: usize = 0x8;
                pub const m_nInputSubmix0: usize = 0xC;
                pub const m_nInputSubmix1: usize = 0x10;
                pub const m_nProcessor: usize = 0x14;
                pub const m_nInputValue0: usize = 0x18;
                pub const m_nInputValue1: usize = 0x1C;
            };


            pub const SamplerVoice_t = struct {
                pub const nNoteNum: usize = 0x0;
            };





            pub const CVMixControlInput = struct {
                pub const m_flDefaultValue: usize = 0x10;
            };





            pub const CVMixBoxverbProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };





            pub const CVMixDynamicsCompressorProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_outParamLevel: usize = 0x50;
                pub const m_outParamdBLevel: usize = 0x54;
                pub const m_outParamReduction: usize = 0x58;
            };





            pub const VMixPannerDesc_t = struct {
                pub const m_type: usize = 0x0;
                pub const m_flStrength: usize = 0x4;
            };






            pub const CSosGroupActionSoundeventPrioritySchema = struct {
                pub const m_priorityValue: usize = 0x8;
                pub const m_priorityVolumeScalar: usize = 0x10;
                pub const m_priorityContributeButDontRead: usize = 0x18;
                pub const m_bPriorityReadButDontContribute: usize = 0x20;
            };







            pub const CVoiceContainerRealtimeFMSineWave = struct {
                pub const m_flCarrierFrequency: usize = 0x78;
                pub const m_flModulatorFrequency: usize = 0x7C;
                pub const m_flModulatorAmount: usize = 0x80;
            };





            pub const SelectedEditItemInfo_t = struct {
                pub const m_EditItems: usize = 0x0;
            };





            pub const VMixModDelayDesc_t = struct {
                pub const m_feedbackFilter: usize = 0x0;
                pub const m_bPhaseInvert: usize = 0x10;
                pub const m_flGlideTime: usize = 0x14;
                pub const m_flDelay: usize = 0x18;
                pub const m_flOutputGain: usize = 0x1C;
                pub const m_flFeedbackGain: usize = 0x20;
                pub const m_flModRate: usize = 0x24;
                pub const m_flModDepth: usize = 0x28;
                pub const m_bApplyAntialiasing: usize = 0x2C;
            };






            pub const CSndSeqInstSndEvtSchema = struct {
            };





            pub const CVMixNameInputMeter = struct {
                pub const m_nValueIndex: usize = 0x10;
            };


            pub const CSndSeqInstruments = struct {
            };





            pub const CVMixDynamics3BandProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };





            pub const VMixBoxverbDesc_t = struct {
                pub const m_flSizeMax: usize = 0x0;
                pub const m_flSizeMin: usize = 0x4;
                pub const m_flComplexity: usize = 0x8;
                pub const m_flDiffusion: usize = 0xC;
                pub const m_flModDepth: usize = 0x10;
                pub const m_flModRate: usize = 0x14;
                pub const m_bParallel: usize = 0x18;
                pub const m_filterType: usize = 0x1C;
                pub const m_flWidth: usize = 0x2C;
                pub const m_flHeight: usize = 0x30;
                pub const m_flDepth: usize = 0x34;
                pub const m_flFeedbackScale: usize = 0x38;
                pub const m_flFeedbackWidth: usize = 0x3C;
                pub const m_flFeedbackHeight: usize = 0x40;
                pub const m_flFeedbackDepth: usize = 0x44;
                pub const m_flOutputGain: usize = 0x48;
                pub const m_flTaps: usize = 0x4C;
            };





            pub const CSosGroupActionSchema = struct {
            };





            pub const CSosSoundEventGroupSchema = struct {
                pub const m_nGroupType: usize = 0x8;
                pub const m_bBlocksEvents: usize = 0xC;
                pub const m_nBlockMaxCount: usize = 0x10;
                pub const m_flMemberLifespanTime: usize = 0x14;
                pub const m_bInvertMatch: usize = 0x18;
                pub const m_Behavior_EventName: usize = 0x1C;
                pub const m_matchSoundEventName: usize = 0x20;
                pub const m_bMatchEventSubString: usize = 0x28;
                pub const m_matchSoundEventSubString: usize = 0x30;
                pub const m_Behavior_EntIndex: usize = 0x38;
                pub const m_flEntIndex: usize = 0x3C;
                pub const m_Behavior_Opvar: usize = 0x40;
                pub const m_flOpvar: usize = 0x44;
                pub const m_Behavior_String: usize = 0x48;
                pub const m_opvarString: usize = 0x50;
                pub const m_vActions: usize = 0x58;
            };






            pub const CSndSeqInstMidiSampler = struct {
                pub const m_bIsSoundEvent: usize = 0x20;
                pub const m_bStopPrevious: usize = 0x21;
                pub const m_nMinNote: usize = 0x22;
                pub const m_nMaxNote: usize = 0x23;
                pub const m_flMinVelocityAtten: usize = 0x24;
                pub const m_flMaxVelocityAtten: usize = 0x28;
                pub const m_flAttack: usize = 0x2C;
                pub const m_flRelease: usize = 0x30;
                pub const m_bBeatEnvelopes: usize = 0x34;
                pub const m_nNextVoiceSlot: usize = 0xD4;
                pub const m_hSoundEventHash: usize = 0xD8;
            };





            pub const VMixPointerFixupEntry_t = struct {
                pub const m_nIndex: usize = 0x0;
                pub const m_offset: usize = 0x4;
            };





            pub const CSndSeqInstBaseSchema = struct {
                pub const m_nType: usize = 0x8;
                pub const m_bStopCurrentEvents: usize = 0xE;
                pub const m_flBPM: usize = 0x10;
                pub const m_flBPMFactor: usize = 0x14;
                pub const m_flBPMInvFactor: usize = 0x18;
            };





            pub const VMixDynamics3BandDesc_t = struct {
                pub const m_fldbGainOutput: usize = 0x0;
                pub const m_flRMSTimeMS: usize = 0x4;
                pub const m_fldbKneeWidth: usize = 0x8;
                pub const m_flDepth: usize = 0xC;
                pub const m_flWetMix: usize = 0x10;
                pub const m_flTimeScale: usize = 0x14;
                pub const m_flLowCutoffFreq: usize = 0x18;
                pub const m_flHighCutoffFreq: usize = 0x1C;
                pub const m_bPeakMode: usize = 0x20;
                pub const m_bandDesc: usize = 0x24;
            };





            pub const CVMixEQ8ProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramEQScale: usize = 0xC8;
            };





            pub const CDSPMixgroupModifier = struct {
                pub const m_mixgroup: usize = 0x0;
                pub const m_flModifier: usize = 0x8;
                pub const m_flModifierMin: usize = 0xC;
                pub const m_flSourceModifier: usize = 0x10;
                pub const m_flSourceModifierMin: usize = 0x14;
                pub const m_flListenerReverbModifierWhenSourceReverbIsActive: usize = 0x18;
            };





            pub const CAudioMorphData = struct {
                pub const m_times: usize = 0x0;
                pub const m_nameHashCodes: usize = 0x18;
                pub const m_nameStrings: usize = 0x30;
                pub const m_samples: usize = 0x48;
                pub const m_flEaseIn: usize = 0x60;
                pub const m_flEaseOut: usize = 0x64;
            };





            pub const SndBeatEventKeyedFloats_t = struct {
                pub const m_flFloat: usize = 0x10;
            };





            pub const VMixDualCompressorDesc_t = struct {
                pub const m_flRMSTimeMS: usize = 0x0;
                pub const m_fldbKneeWidth: usize = 0x4;
                pub const m_flWetMix: usize = 0x8;
                pub const m_bPeakMode: usize = 0xC;
                pub const m_bandDesc: usize = 0x10;
            };





            pub const CVMixRuntimeGraph = struct {
                pub const m_submixes: usize = 0xD0;
                pub const m_impulseResponseValues: usize = 0xE0;
                pub const m_inputDefaultValues: usize = 0xF0;
                pub const m_sources: usize = 0x100;
                pub const m_fixups: usize = 0x110;
            };







            pub const CVoiceContainerStaticAdditiveSynth = struct {
                pub const m_tones: usize = 0x88;
            };







            pub const CVoiceContainerShapedNoise = struct {
                pub const m_bUseCurveForFrequency: usize = 0x78;
                pub const m_flFrequency: usize = 0x7C;
                pub const m_frequencySweep: usize = 0x80;
                pub const m_bUseCurveForResonance: usize = 0xC0;
                pub const m_flResonance: usize = 0xC4;
                pub const m_resonanceSweep: usize = 0xC8;
                pub const m_bUseCurveForAmplitude: usize = 0x108;
                pub const m_flGainInDecibels: usize = 0x10C;
                pub const m_gainSweep: usize = 0x110;
            };





            pub const CDspPresetModifierList = struct {
                pub const m_dspName: usize = 0x0;
                pub const m_modifiers: usize = 0x8;
            };









            pub const CVoiceContainerBase = struct {
                pub const m_bRegisteredVMix: usize = 0x10;
                pub const m_nResourceName: usize = 0x14;
                pub const m_vSound: usize = 0x30;
                pub const m_pEnvelopeAnalyzer: usize = 0x70;
            };





            pub const CVMixDiffusorProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };





            pub const CVMixUtilityProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };







            pub const CRandomPannerControls = struct {
                pub const m_panningControlInputName: usize = 0x0;
                pub const m_volumeControlInputName: usize = 0x8;
                pub const m_flMinVolume: usize = 0x10;
                pub const m_flMaxVolume: usize = 0x14;
                pub const m_strVectorStackParam: usize = 0x18;
            };






            pub const CVoiceContainerGranulator = struct {
                pub const m_flGrainLength: usize = 0x88;
                pub const m_flGrainCrossfadeAmount: usize = 0x8C;
                pub const m_flStartJitter: usize = 0x90;
                pub const m_flPlaybackJitter: usize = 0x94;
                pub const m_bShouldWraparound: usize = 0x98;
                pub const m_sourceAudio: usize = 0xA0;
                pub const m_bDoubleBufferSourceAudio: usize = 0xA8;
                pub const m_flMaxSourceLength: usize = 0xAC;
            };





            pub const CVMixPresetDSPProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramEffectName: usize = 0x38;
            };





            pub const VMixDelayDesc_t = struct {
                pub const m_feedbackFilter: usize = 0x0;
                pub const m_bEnableFilter: usize = 0x10;
                pub const m_flDelay: usize = 0x14;
                pub const m_flDirectGain: usize = 0x18;
                pub const m_flDelayGain: usize = 0x1C;
                pub const m_flFeedbackGain: usize = 0x20;
                pub const m_flWidth: usize = 0x24;
            };





            pub const VMixEQ8Desc_t = struct {
                pub const m_stages: usize = 0x0;
            };





            pub const CVMixDynamicsProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_outParamLevel: usize = 0x58;
                pub const m_outParamdBLevel: usize = 0x5C;
            };





            pub const VMixEQFilterDesc_t = struct {
                pub const m_nChannelSet: usize = 0x10;
            };







            pub const CVoiceContainerLoopXFade = struct {
                pub const m_sound: usize = 0x78;
                pub const m_flLoopEnd: usize = 0x98;
                pub const m_flLoopStart: usize = 0x9C;
                pub const m_flFadeOut: usize = 0xA0;
                pub const m_flFadeIn: usize = 0xA4;
                pub const m_bPlayHead: usize = 0xA8;
                pub const m_bPlayTail: usize = 0xA9;
                pub const m_bEqualPow: usize = 0xAA;
            };





            pub const VMixPresetDSPDesc_t = struct {
                pub const m_effectName: usize = 0x0;
            };





            pub const CAudioPhonemeTag = struct {
                pub const m_flStartTime: usize = 0x0;
                pub const m_flEndTime: usize = 0x4;
                pub const m_nPhonemeCode: usize = 0x8;
            };





            pub const CVsndRadioButtonSlot = struct {
                pub const m_bEnableVsnd: usize = 0x0;
                pub const m_vsnd: usize = 0x8;
                pub const m_bEnableEndcap: usize = 0x28;
                pub const m_endcapVsnd: usize = 0x30;
                pub const m_bEnableLoopcap: usize = 0x50;
                pub const m_loopcapVsnd: usize = 0x58;
                pub const m_group: usize = 0x78;
                pub const m_volume: usize = 0x7C;
                pub const m_fadeOut: usize = 0x80;
                pub const m_mode: usize = 0x84;
            };






            pub const CSosGroupActionSoundeventCountSchema = struct {
                pub const m_bExcludeStoppedSounds: usize = 0x8;
                pub const m_strCountKeyName: usize = 0x10;
            };







            pub const CVoiceContainerEnvelopeAnalyzer = struct {
                pub const m_mode: usize = 0x48;
                pub const m_fAnalysisWindowMs: usize = 0x4C;
                pub const m_flThreshold: usize = 0x50;
            };





            pub const CVMixBaseProcessorDesc = struct {
                pub const m_name: usize = 0x8;
                pub const m_nDebugId: usize = 0x10;
                pub const m_flxfade: usize = 0x14;
                pub const m_nChannels: usize = 0x18;
                pub const m_bDebugBypass: usize = 0x1C;
                pub const m_paramEnable: usize = 0x20;
                pub const m_paramMix: usize = 0x24;
            };





            pub const CVMixImpulseResponseInput = struct {
            };





            pub const CVMixSteamAudioHybridReverbProcessorDesc = struct {
                pub const m_paramReverbTimeLow: usize = 0x28;
                pub const m_paramReverbTimeMid: usize = 0x2C;
                pub const m_paramReverbTimeHigh: usize = 0x30;
                pub const m_paramBand: usize = 0x34;
                pub const m_paramReverbTime: usize = 0x38;
            };





            pub const VMixPitchShiftDesc_t = struct {
                pub const m_nGrainSampleCount: usize = 0x0;
                pub const m_flPitchShift: usize = 0x4;
                pub const m_nQuality: usize = 0x8;
                pub const m_nProcType: usize = 0xC;
            };





            pub const CVMixControlOutput = struct {
                pub const m_flDefaultValue: usize = 0x10;
            };





            pub const CVMixModDelayProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramCutoffFrequency: usize = 0x58;
                pub const m_paramDelay: usize = 0x5C;
                pub const m_paramModRate: usize = 0x60;
                pub const m_paramModDepth: usize = 0x64;
            };





            pub const CVMixShaperProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramDrive: usize = 0x3C;
            };





            pub const CVMixParameterFloat = struct {
                pub const m_offset: usize = 0x0;
            };





            pub const CVMixBaseGraphDescription = struct {
                pub const m_name: usize = 0x0;
                pub const m_nGraphOutputChannels: usize = 0x8;
                pub const m_bIsMainGraph: usize = 0xC;
                pub const m_processorNodes: usize = 0x10;
                pub const m_graphInputs: usize = 0x20;
                pub const m_controlTransientInputs: usize = 0x30;
                pub const m_controlOutputs: usize = 0x40;
                pub const m_impulseResponseInputs: usize = 0x50;
                pub const m_mixCommands: usize = 0x60;
                pub const m_heap: usize = 0x70;
                pub const m_audioMeters: usize = 0x80;
                pub const m_controlMeters: usize = 0x90;
                pub const m_nameInputMeters: usize = 0xA0;
                pub const m_additionalOutputs: usize = 0xB0;
                pub const m_automaticControlInputs: usize = 0xC0;
            };





            pub const CVMixAutomaticControlInput = struct {
                pub const m_name: usize = 0x0;
                pub const m_nGraphInputIndex: usize = 0xC;
                pub const m_nControlType: usize = 0x10;
            };







            pub const CSndBeatTrack = struct {
                pub const m_name: usize = 0x0;
                pub const m_playbackType: usize = 0x20;
                pub const m_nTranspose: usize = 0x24;
                pub const m_bSyncToVoice: usize = 0x28;
                pub const m_flBPM: usize = 0x2C;
            };







            pub const CVoiceContainerVsndRadioButton = struct {
                pub const m_namespace: usize = 0x78;
                pub const m_slot1: usize = 0x80;
                pub const m_slot2: usize = 0x108;
                pub const m_slot3: usize = 0x190;
                pub const m_slot4: usize = 0x218;
                pub const m_slot5: usize = 0x2A0;
                pub const m_slot6: usize = 0x328;
                pub const m_slot7: usize = 0x3B0;
                pub const m_slot8: usize = 0x438;
                pub const m_slot9: usize = 0x4C0;
                pub const m_slot10: usize = 0x548;
                pub const m_slot11: usize = 0x5D0;
                pub const m_slot12: usize = 0x658;
                pub const m_slot13: usize = 0x6E0;
                pub const m_slot14: usize = 0x768;
                pub const m_slot15: usize = 0x7F0;
                pub const m_slot16: usize = 0x878;
            };





            pub const CAudioEmphasisSample = struct {
                pub const m_flTime: usize = 0x0;
                pub const m_flValue: usize = 0x4;
            };





            pub const CVMixOscProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramFrequency: usize = 0x34;
                pub const m_paramPhase: usize = 0x38;
            };







            pub const CVoiceContainerLoopTriggerWithRandomPanner = struct {
                pub const m_randomPannerControls: usize = 0xA8;
            };





            pub const CVoiceContainerGenerator = struct {
            };







            pub const CVoiceContainerSet = struct {
                pub const m_soundsToPlay: usize = 0x78;
            };





            pub const VMixConvolutionDesc_t = struct {
                pub const m_fldbGain: usize = 0x0;
                pub const m_flPreDelayMS: usize = 0x4;
                pub const m_flWetMix: usize = 0x8;
                pub const m_fldbLow: usize = 0xC;
                pub const m_fldbMid: usize = 0x10;
                pub const m_fldbHigh: usize = 0x14;
                pub const m_flLowCutoffFreq: usize = 0x18;
                pub const m_flHighCutoffFreq: usize = 0x1C;
            };







            pub const CVoiceContainerVsndTrigger = struct {
                pub const m_namespace: usize = 0x78;
                pub const m_slot1: usize = 0x80;
                pub const m_slot2: usize = 0x108;
                pub const m_slot3: usize = 0x190;
                pub const m_slot4: usize = 0x218;
                pub const m_slot5: usize = 0x2A0;
                pub const m_slot6: usize = 0x328;
                pub const m_slot7: usize = 0x3B0;
                pub const m_slot8: usize = 0x438;
                pub const m_slot9: usize = 0x4C0;
                pub const m_slot10: usize = 0x548;
                pub const m_slot11: usize = 0x5D0;
                pub const m_slot12: usize = 0x658;
                pub const m_slot13: usize = 0x6E0;
                pub const m_slot14: usize = 0x768;
                pub const m_slot15: usize = 0x7F0;
                pub const m_slot16: usize = 0x878;
            };





            pub const CVoiceContainerSetElement = struct {
                pub const m_sound: usize = 0x0;
                pub const m_flVolumeDB: usize = 0x20;
            };






            pub const CSndBeatPatternManager = struct {
                pub const m_vecPatterns: usize = 0x38;
                pub const m_vecActiveTracks: usize = 0x70;
            };





            pub const CVoiceContainerAsyncGenerator = struct {
            };





            pub const CSoundInfoHeader = struct {
            };





            pub const CVMixDescription = struct {
                pub const m_submixList: usize = 0xD0;
                pub const m_sources: usize = 0xE0;
                pub const m_impulseResponseValues: usize = 0xF0;
                pub const m_nNameHashCode: usize = 0x100;
            };





            pub const SosEditItemInfo_t = struct {
                pub const itemType: usize = 0x0;
                pub const itemName: usize = 0x8;
                pub const itemTypeName: usize = 0x10;
                pub const itemKVString: usize = 0x20;
                pub const itemPos: usize = 0x28;
            };





            pub const CVMixSubmix = struct {
                pub const m_name: usize = 0x0;
                pub const m_SendNames: usize = 0x8;
                pub const m_nSoloNameHash: usize = 0x2C;
                pub const m_nChannels: usize = 0x30;
                pub const m_nSendOperator: usize = 0x34;
                pub const m_nMixDownRule: usize = 0x36;
                pub const m_nUpMixRule: usize = 0x37;
            };





            pub const CVMixFlangerProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramDelay: usize = 0x4C;
                pub const m_paramModRate: usize = 0x50;
                pub const m_paramModDepth: usize = 0x54;
            };





            pub const CVMixEffectChainProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramEffectName: usize = 0x30;
            };


            pub const KeyGroup_t = struct {
                pub const nCenterNote: usize = 0x0;
                pub const nMinNote: usize = 0x1;
                pub const nMaxNote: usize = 0x2;
                pub const nNumVelocityZones: usize = 0x3;
                pub const pVelocityZones: usize = 0x8;
            };





            pub const CVMixFreeverbProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };





            pub const VMixPlateverbDesc_t = struct {
                pub const m_flPrefilter: usize = 0x0;
                pub const m_flInputDiffusion1: usize = 0x4;
                pub const m_flInputDiffusion2: usize = 0x8;
                pub const m_flDecay: usize = 0xC;
                pub const m_flDamp: usize = 0x10;
                pub const m_flFeedbackDiffusion1: usize = 0x14;
                pub const m_flFeedbackDiffusion2: usize = 0x18;
            };





            pub const CVMixConvolutionProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramImpulseResponse: usize = 0x48;
            };





            pub const CVMixParameterBool = struct {
                pub const m_offset: usize = 0x0;
            };







            pub const CSoundContainerReferenceArray = struct {
                pub const m_bUseReference: usize = 0x0;
                pub const m_sounds: usize = 0x8;
                pub const m_pSounds: usize = 0x20;
            };





            pub const CVMixFilterProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramCutoffFreq: usize = 0x38;
                pub const m_paramQ: usize = 0x3C;
            };





            pub const CVMixAdditionalOutput = struct {
                pub const m_name: usize = 0x0;
            };






            pub const CVoiceContainerTapePlayer = struct {
                pub const m_bShouldWraparound: usize = 0x88;
                pub const m_sourceAudio: usize = 0x90;
                pub const m_flTapeSpeedAttackTime: usize = 0x98;
                pub const m_flTapeSpeedReleaseTime: usize = 0x9C;
            };





            pub const CVMixSubgraphSwitchProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramEffectName: usize = 0x60;
                pub const m_paramSelectionIndex: usize = 0x64;
            };





            pub const VMixDiffusorDesc_t = struct {
                pub const m_flSize: usize = 0x0;
                pub const m_flComplexity: usize = 0x4;
                pub const m_flFeedback: usize = 0x8;
                pub const m_flOutputGain: usize = 0xC;
            };





            pub const CVMixSteamAudioPathingProcessorDesc = struct {
                pub const m_paramPositionX: usize = 0x28;
                pub const m_paramPositionY: usize = 0x2C;
                pub const m_paramPositionZ: usize = 0x30;
                pub const m_paramPathingMixLevel: usize = 0x34;
                pub const m_paramBand: usize = 0x38;
                pub const m_paramArrayPathingEQ: usize = 0x3C;
                pub const m_paramArrayPathingCoefficients: usize = 0x40;
            };





            pub const CVMixPannerProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramPan: usize = 0x30;
            };





            pub const VMixDynamicsCompressorDesc_t = struct {
                pub const m_fldbOutputGain: usize = 0x0;
                pub const m_fldbCompressionThreshold: usize = 0x4;
                pub const m_fldbKneeWidth: usize = 0x8;
                pub const m_flCompressionRatio: usize = 0xC;
                pub const m_flAttackTimeMS: usize = 0x10;
                pub const m_flReleaseTimeMS: usize = 0x14;
                pub const m_flRMSTimeMS: usize = 0x18;
                pub const m_flWetMix: usize = 0x1C;
                pub const m_flSCHighPassFreq: usize = 0x20;
                pub const m_bPeakMode: usize = 0x24;
                pub const m_bAutoMakeupGain: usize = 0x25;
            };





            pub const CVMixHeap = struct {
                pub const m_storage: usize = 0x0;
            };







            pub const CVoiceContainerVMixSnd = struct {
                pub const m_resourceName: usize = 0x188;
            };





            pub const CVMixStereoDelayProcessorDesc = struct {
                pub const m_paramDelayLeft: usize = 0x28;
                pub const m_paramDelayRight: usize = 0x2C;
            };





            pub const VMixShaperDesc_t = struct {
                pub const m_nShape: usize = 0x0;
                pub const m_fldbDrive: usize = 0x4;
                pub const m_fldbOutputGain: usize = 0x8;
                pub const m_flWetMix: usize = 0xC;
                pub const m_nOversampleFactor: usize = 0x10;
            };


            pub const CVMixDataOffset = struct {
                pub const m_nOffset: usize = 0x0;
            };





            pub const VMixEnvelopeDesc_t = struct {
                pub const m_flAttackTimeMS: usize = 0x0;
                pub const m_flHoldTimeMS: usize = 0x4;
                pub const m_flReleaseTimeMS: usize = 0x8;
            };





            pub const CAudioSentence = struct {
                pub const m_bShouldVoiceDuck: usize = 0x0;
                pub const m_RunTimePhonemes: usize = 0x8;
                pub const m_EmphasisSamples: usize = 0x20;
                pub const m_morphData: usize = 0x38;
            };







            pub const CVoiceContainerParameterBlender = struct {
                pub const m_firstSound: usize = 0x78;
                pub const m_secondSound: usize = 0x98;
                pub const m_bEnableOcclusionBlend: usize = 0xB8;
                pub const m_curve1: usize = 0xC0;
                pub const m_curve2: usize = 0x100;
                pub const m_bEnableDistanceBlend: usize = 0x140;
                pub const m_curve3: usize = 0x148;
                pub const m_curve4: usize = 0x188;
            };





            pub const CVMixAudioMeter = struct {
                pub const m_name: usize = 0x0;
                pub const m_displayName: usize = 0x8;
                pub const m_nDebugId: usize = 0x10;
            };





            pub const CVMixVocoderProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramBandwidth: usize = 0x50;
            };






            pub const CSosGroupActionLimitSchema = struct {
                pub const m_nMaxCount: usize = 0x8;
                pub const m_nStopType: usize = 0xC;
                pub const m_nSortType: usize = 0x10;
                pub const m_bStopImmediate: usize = 0x14;
                pub const m_bCountStopped: usize = 0x15;
            };







            pub const CVoiceContainerAmpedDecayingSineWave = struct {
                pub const m_flGainAmount: usize = 0x80;
            };





            pub const VMixAutoFilterDesc_t = struct {
                pub const m_flEnvelopeAmount: usize = 0x0;
                pub const m_flAttackTimeMS: usize = 0x4;
                pub const m_flReleaseTimeMS: usize = 0x8;
                pub const m_filter: usize = 0xC;
                pub const m_flLFOAmount: usize = 0x1C;
                pub const m_flLFORate: usize = 0x20;
                pub const m_flPhase: usize = 0x24;
                pub const m_nLFOShape: usize = 0x28;
            };





            pub const VMixDynamicsBand_t = struct {
                pub const m_fldbGainInput: usize = 0x0;
                pub const m_fldbGainOutput: usize = 0x4;
                pub const m_fldbThresholdBelow: usize = 0x8;
                pub const m_fldbThresholdAbove: usize = 0xC;
                pub const m_flRatioBelow: usize = 0x10;
                pub const m_flRatioAbove: usize = 0x14;
                pub const m_flAttackTimeMS: usize = 0x18;
                pub const m_flReleaseTimeMS: usize = 0x1C;
                pub const m_bEnable: usize = 0x20;
                pub const m_bSolo: usize = 0x21;
            };





            pub const VMixEffectChainDesc_t = struct {
                pub const m_effectName: usize = 0x0;
            };





            pub const CVMixPlateReverbProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };







            pub const CVoiceContainerMultiBlender = struct {
                pub const m_soundsToPlay: usize = 0x78;
                pub const m_flBlendFactor: usize = 0xB0;
                pub const m_flCrossover: usize = 0xB4;
            };





            pub const CVMixVsndInput = struct {
                pub const m_defaultValue: usize = 0x0;
            };





            pub const CVoiceContainerStaticAdditiveSynth__CGainScalePerInstance = struct {
                pub const m_flMinVolume: usize = 0x0;
                pub const m_nInstancesAtMinVolume: usize = 0x4;
                pub const m_flMaxVolume: usize = 0x8;
                pub const m_nInstancesAtMaxVolume: usize = 0xC;
            };





            pub const CVMixParameterEffectName = struct {
                pub const m_offset: usize = 0x0;
            };





            pub const SndBeatTimeSignature_t = struct {
                pub const nNumerator: usize = 0x0;
                pub const nDenominator: usize = 0x1;
            };


            pub const VelocityZone_t = struct {
                pub const nMaxVel: usize = 0x0;
                pub const nNextSelection: usize = 0x1;
                pub const nNumSamples: usize = 0x2;
                pub const pSamples: usize = 0x4;
            };







            pub const CVoiceContainerSelector = struct {
                pub const m_mode: usize = 0x78;
                pub const m_soundsToPlay: usize = 0x80;
                pub const m_fProbabilityWeights: usize = 0xB8;
            };





            pub const SndBeatEventKeyedSndEvts_t = struct {
                pub const m_strSoundEventName: usize = 0x10;
            };





            pub const CVMixGraphInput = struct {
                pub const m_nOffset: usize = 0x10;
            };






            pub const CSosGroupActionTimeBlockLimitSchema = struct {
                pub const m_nMaxCount: usize = 0x8;
                pub const m_flMaxDuration: usize = 0xC;
            };





            pub const SndBeatEventKeyedMidiNotes_t = struct {
                pub const m_nStatus: usize = 0x10;
                pub const m_nNote: usize = 0x11;
                pub const m_nVelocity: usize = 0x12;
            };






            pub const CSosGroupActionMemberCountEnvelopeSchema = struct {
                pub const m_nBaseCount: usize = 0x8;
                pub const m_nTargetCount: usize = 0xC;
                pub const m_flBaseValue: usize = 0x10;
                pub const m_flTargetValue: usize = 0x14;
                pub const m_flAttack: usize = 0x18;
                pub const m_flDecay: usize = 0x1C;
                pub const m_resultVarName: usize = 0x20;
                pub const m_bSaveToGroup: usize = 0x28;
            };





            pub const CVMixDualCompressorProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_outParamLevel: usize = 0x5C;
                pub const m_outParamdBLevel: usize = 0x60;
                pub const m_outParamReduction: usize = 0x64;
            };







            pub const CVoiceContainerSwitch = struct {
                pub const m_soundsToPlay: usize = 0x78;
            };





            pub const CVMixControlMeter = struct {
                pub const m_nValueIndex: usize = 0x10;
            };







            pub const CVoiceContainerEnum = struct {
                pub const m_soundsToPlay: usize = 0x78;
                pub const m_iSelection: usize = 0xB0;
                pub const m_flCrossfadeTime: usize = 0xB4;
            };






            pub const CSosGroupActionTimeLimitSchema = struct {
                pub const m_flMaxDuration: usize = 0x8;
            };





            pub const VMixVocoderDesc_t = struct {
                pub const m_nBandCount: usize = 0x0;
                pub const m_flBandwidth: usize = 0x4;
                pub const m_fldBModGain: usize = 0x8;
                pub const m_flFreqRangeStart: usize = 0xC;
                pub const m_flFreqRangeEnd: usize = 0x10;
                pub const m_fldBUnvoicedGain: usize = 0x14;
                pub const m_flAttackTimeMS: usize = 0x18;
                pub const m_flReleaseTimeMS: usize = 0x1C;
                pub const m_nDebugBand: usize = 0x20;
                pub const m_bPeakMode: usize = 0x24;
            };





            pub const VMixUtilityDesc_t = struct {
                pub const m_nOp: usize = 0x0;
                pub const m_flInputPan: usize = 0x4;
                pub const m_flOutputBalance: usize = 0x8;
                pub const m_fldbOutputGain: usize = 0xC;
                pub const m_bBassMono: usize = 0x10;
                pub const m_flBassFreq: usize = 0x14;
            };







            pub const CVoiceContainerLoopTrigger = struct {
                pub const m_flRetriggerTimeMin: usize = 0x78;
                pub const m_flRetriggerTimeMax: usize = 0x7C;
                pub const m_flFadeTime: usize = 0x80;
                pub const m_bCrossFade: usize = 0x84;
                pub const m_sound: usize = 0x88;
            };






            pub const SndBeatEventKeys_t = struct {
                pub const m_flKey: usize = 0x8;
            };







            pub const CVoiceContainerDecayingSineWave = struct {
                pub const m_flFrequency: usize = 0x78;
                pub const m_flDecayTime: usize = 0x7C;
            };





            pub const CVMixDelayProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
                pub const m_paramCutoffFrequency: usize = 0x50;
                pub const m_paramDelay: usize = 0x54;
            };





            pub const CVMixBoxverb2ProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };





            pub const VMixFilterDesc_t = struct {
                pub const m_fldbGain: usize = 0x0;
                pub const m_flCutoffFreq: usize = 0x4;
                pub const m_flQ: usize = 0x8;
                pub const m_nFilterType: usize = 0xC;
                pub const m_nFilterSlope: usize = 0xD;
                pub const m_bEnabled: usize = 0xE;
            };







            pub const CSndBeatPattern = struct {
                pub const m_name: usize = 0x0;
                pub const m_flSyncPriority: usize = 0xC;
                pub const m_syncStartType: usize = 0x10;
                pub const m_syncType: usize = 0x14;
                pub const m_timeSignature: usize = 0x18;
                pub const m_flLength: usize = 0x20;
                pub const m_bLooping: usize = 0x24;
                pub const m_playEventType: usize = 0x28;
                pub const m_flPlayBeatMult: usize = 0x2C;
                pub const m_playKeyType: usize = 0x30;
                pub const m_vecPatternKeys: usize = 0x38;
                pub const m_vecPatternFloats: usize = 0x50;
                pub const m_vecPatternSndEvts: usize = 0x68;
                pub const m_vecPatternMidi: usize = 0x80;
                pub const m_syncEventType: usize = 0x98;
                pub const m_flSyncBeatMult: usize = 0x9C;
                pub const m_vecSyncPatternKeys: usize = 0xA0;
            };





            pub const CSubmix = struct {
            };





            pub const VMixOscDesc_t = struct {
                pub const oscType: usize = 0x0;
                pub const m_freq: usize = 0x4;
                pub const m_flPhase: usize = 0x8;
            };





            pub const CVMixAutoFilterProcessorDesc = struct {
                pub const m_desc: usize = 0x28;
            };


            pub const ISndSeqInstruments = struct {
            };





            pub const VMixFlangerDesc_t = struct {
                pub const m_bPhaseInvert: usize = 0x0;
                pub const m_flGlideTime: usize = 0x4;
                pub const m_flDelay: usize = 0x8;
                pub const m_flOutputGain: usize = 0xC;
                pub const m_flFeedbackGain: usize = 0x10;
                pub const m_flFeedforwardGain: usize = 0x14;
                pub const m_flModRate: usize = 0x18;
                pub const m_flModDepth: usize = 0x1C;
                pub const m_bApplyAntialiasing: usize = 0x20;
            };





            pub const VMixDynamicsDesc_t = struct {
                pub const m_fldbGain: usize = 0x0;
                pub const m_fldbNoiseGateThreshold: usize = 0x4;
                pub const m_fldbCompressionThreshold: usize = 0x8;
                pub const m_fldbLimiterThreshold: usize = 0xC;
                pub const m_fldbKneeWidth: usize = 0x10;
                pub const m_flRatio: usize = 0x14;
                pub const m_flLimiterRatio: usize = 0x18;
                pub const m_flAttackTimeMS: usize = 0x1C;
                pub const m_flReleaseTimeMS: usize = 0x20;
                pub const m_flRMSTimeMS: usize = 0x24;
                pub const m_flWetMix: usize = 0x28;
                pub const m_bPeakMode: usize = 0x2C;
            };
        };
    };
};
