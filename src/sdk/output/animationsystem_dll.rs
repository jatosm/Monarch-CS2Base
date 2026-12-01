


#![allow(non_upper_case_globals, non_camel_case_types, non_snake_case, unused)]

pub mod cs2_dumper {
    pub mod schemas {



        pub mod animationsystem_dll {


            #[repr(u32)]
            pub enum PulseBestOutflowRules_t {
                SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
                SORT_BY_OUTFLOW_INDEX = 0x1
            }


            #[repr(u32)]
            pub enum PulseCursorCancelPriority_t {
                None = 0x0,
                CancelOnSucceeded = 0x1,
                SoftCancel = 0x2,
                HardCancel = 0x3
            }


            #[repr(u32)]
            pub enum PulseMethodCallMode_t {
                SYNC_WAIT_FOR_COMPLETION = 0x0,
                ASYNC_FIRE_AND_FORGET = 0x1
            }


            #[repr(u32)]
            pub enum PulseCursorWakePriority_t {
                WakeElegantly = 0x0,
                WakeImmediate = 0x1
            }


            #[repr(u32)]
            pub enum ParticleSetMethod_t {
                PARTICLE_SET_REPLACE_VALUE = 0x0,
                PARTICLE_SET_SCALE_INITIAL_VALUE = 0x1,
                PARTICLE_SET_ADD_TO_INITIAL_VALUE = 0x2,
                PARTICLE_SET_RAMP_CURRENT_VALUE = 0x3,
                PARTICLE_SET_SCALE_CURRENT_VALUE = 0x4,
                PARTICLE_SET_ADD_TO_CURRENT_VALUE = 0x5
            }


            #[repr(u32)]
            pub enum SeqCmd_t {
                SeqCmd_Nop = 0x0,
                SeqCmd_LinearDelta = 0x1,
                SeqCmd_FetchFrameRange = 0x2,
                SeqCmd_Slerp = 0x3,
                SeqCmd_Add = 0x4,
                SeqCmd_Subtract = 0x5,
                SeqCmd_Scale = 0x6,
                SeqCmd_Copy = 0x7,
                SeqCmd_Blend = 0x8,
                SeqCmd_Worldspace = 0x9,
                SeqCmd_Sequence = 0xA,
                SeqCmd_FetchCycle = 0xB,
                SeqCmd_FetchFrame = 0xC,
                SeqCmd_IKLockInPlace = 0xD,
                SeqCmd_IKRestoreAll = 0xE,
                SeqCmd_ReverseSequence = 0xF,
                SeqCmd_Transform = 0x10
            }


            #[repr(u32)]
            pub enum CNmEventRelevance_t {
                ClientOnly = 0x0,
                ServerOnly = 0x1,
                ClientAndServer = 0x2
            }


            #[repr(u32)]
            pub enum BoneTransformSpace_t {
                BoneTransformSpace_Invalid = u32::MAX,
                BoneTransformSpace_Parent = 0x0,
                BoneTransformSpace_Model = 0x1,
                BoneTransformSpace_World = 0x2
            }


            #[repr(u32)]
            pub enum CAnimationGraphVisualizerPrimitiveType {
                ANIMATIONGRAPHVISUALIZERPRIMITIVETYPE_Text = 0x0,
                ANIMATIONGRAPHVISUALIZERPRIMITIVETYPE_Sphere = 0x1,
                ANIMATIONGRAPHVISUALIZERPRIMITIVETYPE_Line = 0x2,
                ANIMATIONGRAPHVISUALIZERPRIMITIVETYPE_Pie = 0x3,
                ANIMATIONGRAPHVISUALIZERPRIMITIVETYPE_Axis = 0x4
            }


            #[repr(u8)]
            pub enum NmTransitionRule_t {
                AllowTransition = 0x0,
                ConditionallyAllowTransition = 0x1,
                BlockTransition = 0x2
            }


            #[repr(u32)]
            pub enum BinaryNodeTiming {
                UseChild1 = 0x0,
                UseChild2 = 0x1,
                SyncChildren = 0x2
            }


            #[repr(u8)]
            pub enum NmFollowBoneMode_t {
                RotationAndTranslation = 0x0,
                RotationOnly = 0x1,
                TranslationOnly = 0x2
            }


            #[repr(u32)]
            pub enum SolveIKChainAnimNodeDebugSetting {
                SOLVEIKCHAINANIMNODEDEBUGSETTING_None = 0x0,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_X_Axis_Circle = 0x1,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_Y_Axis_Circle = 0x2,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_Z_Axis_Circle = 0x3,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_Forward = 0x4,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_Up = 0x5,
                SOLVEIKCHAINANIMNODEDEBUGSETTING_Left = 0x6
            }


            #[repr(u32)]
            pub enum CNmParticleEvent__Type_t {
                Create = 0x0,
                Create_CFG = 0x1
            }


            #[repr(u32)]
            pub enum ParticleFloatBiasType_t {
                PF_BIAS_TYPE_INVALID = u32::MAX,
                PF_BIAS_TYPE_STANDARD = 0x0,
                PF_BIAS_TYPE_GAIN = 0x1,
                PF_BIAS_TYPE_EXPONENTIAL = 0x2,
                PF_BIAS_TYPE_COUNT = 0x3
            }


            #[repr(u8)]
            pub enum CNmTargetWarpNode__TargetUpdateRule_t {
                None = 0x0,
                Recalculate = 0x1,
                Offset = 0x2,
                RecalculateOrOffset = 0x3
            }


            #[repr(u8)]
            pub enum SharedMovementGait_t {
                eInvalid = u8::MAX,
                eSlow = 0x0,
                eMedium = 0x1,
                eFast = 0x2,
                eVeryFast = 0x3,
                eCount = 0x4
            }


            #[repr(u32)]
            pub enum OrientationWarpRootMotionSource_t {
                eAnimationOrProcedural = 0x0,
                eAnimationOnly = 0x1,
                eProceduralOnly = 0x2
            }


            #[repr(u32)]
            pub enum PulseVariableKeysSource_t {
                PRIVATE = 0x0,
                CPP = 0x1,
                VMAP = 0x2,
                VMDL = 0x3,
                XML = 0x4,
                VDATA = 0x5,
                COUNT = 0x6
            }


            #[repr(u32)]
            pub enum IKTargetCoordinateSystem {
                IKTARGETCOORDINATESYSTEM_WorldSpace = 0x0,
                IKTARGETCOORDINATESYSTEM_ModelSpace = 0x1,
                IKTARGETCOORDINATESYSTEM_COUNT = 0x2
            }


            #[repr(u32)]
            pub enum ParticleFloatType_t {
                PF_TYPE_INVALID = u32::MAX,
                PF_TYPE_LITERAL = 0x0,
                PF_TYPE_NAMED_VALUE = 0x1,
                PF_TYPE_RANDOM_UNIFORM = 0x2,
                PF_TYPE_RANDOM_BIASED = 0x3,
                PF_TYPE_COLLECTION_AGE = 0x4,
                PF_TYPE_ENDCAP_AGE = 0x5,
                PF_TYPE_CONTROL_POINT_COMPONENT = 0x6,
                PF_TYPE_CONTROL_POINT_CHANGE_AGE = 0x7,
                PF_TYPE_CONTROL_POINT_SPEED = 0x8,
                PF_TYPE_CONTROL_POINT_DISTANCE = 0x9,
                PF_TYPE_PARTICLE_DETAIL_LEVEL = 0xA,
                PF_TYPE_CONCURRENT_DEF_COUNT = 0xB,
                PF_TYPE_CLOSEST_CAMERA_DISTANCE = 0xC,
                PF_TYPE_SNAPSHOT_COUNT = 0xD,
                PF_TYPE_SNAPSHOT_CHANGED = 0xE,
                PF_TYPE_CONTROL_POINT_IS_SET = 0xF,
                PF_TYPE_RENDERER_CAMERA_DISTANCE = 0x10,
                PF_TYPE_RENDERER_CAMERA_DOT_PRODUCT = 0x11,
                PF_TYPE_PARTICLE_NOISE = 0x12,
                PF_TYPE_PARTICLE_AGE = 0x13,
                PF_TYPE_PARTICLE_AGE_NORMALIZED = 0x14,
                PF_TYPE_PARTICLE_FLOAT = 0x15,
                PF_TYPE_PARTICLE_INITIAL_FLOAT = 0x16,
                PF_TYPE_PARTICLE_VECTOR_COMPONENT = 0x17,
                PF_TYPE_PARTICLE_INITIAL_VECTOR_COMPONENT = 0x18,
                PF_TYPE_PARTICLE_SPEED = 0x19,
                PF_TYPE_PARTICLE_NUMBER = 0x1A,
                PF_TYPE_PARTICLE_NUMBER_NORMALIZED = 0x1B,
                PF_TYPE_PARTICLE_ROPE_SEGMENT = 0x1C,
                PF_TYPE_PARTICLE_ROPE_SEGMENT_NORMALIZED = 0x1D,
                PF_TYPE_PARTICLE_SCREENSPACE_CAMERA_DISTANCE = 0x1E,
                PF_TYPE_PARTICLE_SCREENSPACE_CAMERA_DOT_PRODUCT = 0x1F,
                PF_TYPE_COUNT = 0x20
            }


            #[repr(u8)]
            pub enum CNmFloatAngleMathNode__Operation_t {
                ClampTo180 = 0x0,
                ClampTo360 = 0x1,
                FlipHemisphere = 0x2,
                FlipHemisphereNegate = 0x3
            }


            #[repr(u32)]
            pub enum VPhysXAggregateData_t__VPhysXFlagEnum_t {
                FLAG_IS_POLYSOUP_GEOMETRY = 0x1,
                FLAG_LEVEL_COLLISION = 0x10,
                FLAG_IGNORE_SCALE_OBSOLETE_DO_NOT_USE = 0x20
            }


            #[repr(u8)]
            pub enum CNmRootMotionOverrideNode__OverrideFlags_t {
                AllowMoveX = 0x0,
                AllowMoveY = 0x1,
                AllowMoveZ = 0x2,
                AllowFacingPitch = 0x3,
                ListenForEvents = 0x4
            }


            #[repr(u8)]
            pub enum NmEasingOperation_t {
                Linear = 0x0,
                InQuad = 0x1,
                OutQuad = 0x2,
                InOutQuad = 0x3,
                InCubic = 0x4,
                OutCubic = 0x5,
                InOutCubic = 0x6,
                InQuart = 0x7,
                OutQuart = 0x8,
                InOutQuart = 0x9,
                InQuint = 0xA,
                OutQuint = 0xB,
                InOutQuint = 0xC,
                InSine = 0xD,
                OutSine = 0xE,
                InOutSine = 0xF,
                InExpo = 0x10,
                OutExpo = 0x11,
                InOutExpo = 0x12,
                InCirc = 0x13,
                OutCirc = 0x14,
                InOutCirc = 0x15,
                None = 0x16
            }


            #[repr(u32)]
            pub enum EIKEndEffectorRotationFixUpMode {
                None = 0x0,
                MatchTargetOrientation = 0x1,
                LookAtTargetForward = 0x2,
                MaintainParentOrientation = 0x3,
                Count = 0x4
            }


            #[repr(u32)]
            pub enum MatterialAttributeTagType_t {
                MATERIAL_ATTRIBUTE_TAG_VALUE = 0x0,
                MATERIAL_ATTRIBUTE_TAG_COLOR = 0x1
            }


            #[repr(u32)]
            pub enum PFNoiseTurbulence_t {
                PF_NOISE_TURB_NONE = 0x0,
                PF_NOISE_TURB_HIGHLIGHT = 0x1,
                PF_NOISE_TURB_FEEDBACK = 0x2,
                PF_NOISE_TURB_LOOPY = 0x3,
                PF_NOISE_TURB_CONTRAST = 0x4,
                PF_NOISE_TURB_ALTERNATE = 0x5
            }


            #[repr(u8)]
            pub enum NmTargetWarpAlgorithm_t {
                Lerp = 0x0,
                Hermite = 0x1,
                HermiteFeaturePreserving = 0x2,
                Bezier = 0x3
            }


            #[repr(u32)]
            pub enum ParticleColorBlendMode_t {
                PARTICLEBLEND_DEFAULT = 0x0,
                PARTICLEBLEND_OVERLAY = 0x1,
                PARTICLEBLEND_DARKEN = 0x2,
                PARTICLEBLEND_LIGHTEN = 0x3,
                PARTICLEBLEND_MULTIPLY = 0x4
            }


            #[repr(u32)]
            pub enum ParticleColorBlendType_t {
                PARTICLE_COLOR_BLEND_MULTIPLY = 0x0,
                PARTICLE_COLOR_BLEND_MULTIPLY2X = 0x1,
                PARTICLE_COLOR_BLEND_DIVIDE = 0x2,
                PARTICLE_COLOR_BLEND_ADD = 0x3,
                PARTICLE_COLOR_BLEND_SUBTRACT = 0x4,
                PARTICLE_COLOR_BLEND_MOD2X = 0x5,
                PARTICLE_COLOR_BLEND_SCREEN = 0x6,
                PARTICLE_COLOR_BLEND_MAX = 0x7,
                PARTICLE_COLOR_BLEND_MIN = 0x8,
                PARTICLE_COLOR_BLEND_REPLACE = 0x9,
                PARTICLE_COLOR_BLEND_AVERAGE = 0xA,
                PARTICLE_COLOR_BLEND_NEGATE = 0xB,
                PARTICLE_COLOR_BLEND_LUMINANCE = 0xC
            }


            #[repr(u8)]
            pub enum NmTransitionRuleCondition_t {
                AnyAllowed = 0x0,
                FullyAllowed = 0x1,
                ConditionallyAllowed = 0x2,
                Blocked = 0x3
            }


            #[repr(u16)]
            pub enum ModelMeshBufferUsage_t {
                MESH_BUFFER_USAGE_NONE = 0x0,
                MESH_BUFFER_USAGE_VB = 0x1,
                MESH_BUFFER_USAGE_IB = 0x2,
                MESH_BUFFER_USAGE_ADJACENCY = 0x4,
                MESH_BUFFER_USAGE_MESHLET_TRIS = 0x8,
                MESH_BUFFER_USAGE_RT_PROXY = 0x10,
                MESH_BUFFER_USAGE_VERTEX_ALBEDO = 0x20,
                MESH_BUFFER_USAGE_VERTEX_EMISSIVE = 0x40,
                MESH_BUFFER_USAGE_MESHLETS = 0x80,
                MESH_BUFFER_USAGE_ALIAS_TABLE = 0x100
            }


            #[repr(u32)]
            pub enum NmGraphDebugMode_t {
                Off = 0x0,
                On = 0x1
            }


            #[repr(u32)]
            pub enum TargetWarpTimingMethod {
                ReachDestinationOnRootMotionEnd = 0x0,
                ReachDestinationOnWarpTagEnd = 0x1
            }


            #[repr(u32)]
            pub enum ScriptedMoveTo_t {
                eWait = 0x0,
                eMoveWithGait = 0x3,
                eTeleport = 0x4,
                eWaitFacing = 0x5,
                eObsoleteBackCompat1 = 0x1,
                eObsoleteBackCompat2 = 0x2
            }


            #[repr(u32)]
            pub enum EDemoBoneSelectionMode {
                CaptureAllBones = 0x0,
                CaptureSelectedBones = 0x1
            }


            #[repr(u32)]
            pub enum PulseDurationStringFormat_t {
                MM_SS_LEADING_ZERO = 0x0
            }


            #[repr(u32)]
            pub enum EPulseGraphExecutionHistoryFlag {
                NO_FLAGS = 0x0,
                CURSOR_ADD_TAG = 0x1,
                CURSOR_REMOVE_TAG = 0x2,
                CURSOR_RETIRED = 0x4,
                CURSOR_CREATE_CHILD = 0x8,
                REQUIREMENT_PASS = 0x10,
                REQUIREMENT_FAIL = 0x20,
                CALL_TO_PULSE = 0x40,
                RETURN = 0x80
            }


            #[repr(u32)]
            pub enum StepPhase {
                StepPhase_OnGround = 0x0,
                StepPhase_InAir = 0x1
            }


            #[repr(u32)]
            pub enum FlexOpCode_t {
                FLEX_OP_CONST = 0x1,
                FLEX_OP_FETCH1 = 0x2,
                FLEX_OP_FETCH2 = 0x3,
                FLEX_OP_ADD = 0x4,
                FLEX_OP_SUB = 0x5,
                FLEX_OP_MUL = 0x6,
                FLEX_OP_DIV = 0x7,
                FLEX_OP_NEG = 0x8,
                FLEX_OP_EXP = 0x9,
                FLEX_OP_OPEN = 0xA,
                FLEX_OP_CLOSE = 0xB,
                FLEX_OP_COMMA = 0xC,
                FLEX_OP_MAX = 0xD,
                FLEX_OP_MIN = 0xE,
                FLEX_OP_2WAY_0 = 0xF,
                FLEX_OP_2WAY_1 = 0x10,
                FLEX_OP_NWAY = 0x11,
                FLEX_OP_COMBO = 0x12,
                FLEX_OP_DOMINATE = 0x13,
                FLEX_OP_DME_LOWER_EYELID = 0x14,
                FLEX_OP_DME_UPPER_EYELID = 0x15,
                FLEX_OP_SQRT = 0x16,
                FLEX_OP_REMAPVALCLAMPED = 0x17,
                FLEX_OP_SIN = 0x18,
                FLEX_OP_COS = 0x19,
                FLEX_OP_ABS = 0x1A
            }


            #[repr(u32)]
            pub enum NmCachedValueMode_t {
                OnEntry = 0x0,
                OnExit = 0x1
            }


            #[repr(u32)]
            pub enum AnimNodeNetworkMode {
                ServerAuthoritative = 0x0,
                ClientSimulate = 0x1
            }


            #[repr(u32)]
            pub enum VPhysXBodyPart_t__VPhysXFlagEnum_t {
                FLAG_STATIC = 0x1,
                FLAG_KINEMATIC = 0x2,
                FLAG_JOINT = 0x4,
                FLAG_MASS = 0x8,
                FLAG_ALWAYS_DYNAMIC_ON_CLIENT = 0x10,
                FLAG_DISABLE_CCD = 0x20
            }


            #[repr(u8)]
            pub enum AnimParamType_t {
                ANIMPARAM_UNKNOWN = 0x0,
                ANIMPARAM_BOOL = 0x1,
                ANIMPARAM_ENUM = 0x2,
                ANIMPARAM_INT = 0x3,
                ANIMPARAM_FLOAT = 0x4,
                ANIMPARAM_VECTOR = 0x5,
                ANIMPARAM_QUATERNION = 0x6,
                ANIMPARAM_GLOBALSYMBOL = 0x7,
                ANIMPARAM_COUNT = 0x8
            }


            #[repr(u8)]
            pub enum NmEasingFunction_t {
                Linear = 0x0,
                Quad = 0x1,
                Cubic = 0x2,
                Quart = 0x3,
                Quint = 0x4,
                Sine = 0x5,
                Expo = 0x6,
                Circ = 0x7,
                Back = 0x8
            }


            #[repr(u32)]
            pub enum ParticleModelType_t {
                PM_TYPE_INVALID = 0x0,
                PM_TYPE_NAMED_VALUE_MODEL = 0x1,
                PM_TYPE_NAMED_VALUE_EHANDLE = 0x2,
                PM_TYPE_CONTROL_POINT = 0x3,
                PM_TYPE_COUNT = 0x4
            }


            #[repr(u32)]
            pub enum IKTargetSource {
                IKTARGETSOURCE_Bone = 0x0,
                IKTARGETSOURCE_AnimgraphParameter = 0x1,
                IKTARGETSOURCE_COUNT = 0x2
            }


            #[repr(u32)]
            pub enum PermModelInfo_t__FlagEnum {
                FLAG_TRANSLUCENT = 0x1,
                FLAG_TRANSLUCENT_TWO_PASS = 0x2,
                FLAG_MODEL_IS_RUNTIME_COMBINED = 0x4,
                FLAG_SOURCE1_IMPORT = 0x8,
                FLAG_MODEL_PART_CHILD = 0x10,
                FLAG_NAV_GEN_NONE = 0x20,
                FLAG_NAV_GEN_HULL = 0x40,
                FLAG_NO_FORCED_FADE = 0x800,
                FLAG_HAS_SKINNED_MESHES = 0x400,
                FLAG_DO_NOT_CAST_SHADOWS = 0x20000,
                FLAG_FORCE_PHONEME_CROSSFADE = 0x1000,
                FLAG_NO_ANIM_EVENTS = 0x100000,
                FLAG_ANIMATION_DRIVEN_FLEXES = 0x200000,
                FLAG_IMPLICIT_BIND_POSE_SEQUENCE = 0x400000,
                FLAG_MODEL_DOC = 0x800000
            }


            #[repr(u8)]
            pub enum CNmFloatMathNode__Operator_t {
                Add = 0x0,
                Sub = 0x1,
                Mul = 0x2,
                Div = 0x3,
                Mod = 0x4,
                Abs = 0x5,
                Negate = 0x6,
                Floor = 0x7,
                Ceiling = 0x8,
                IntegerPart = 0x9,
                FractionalPart = 0xA,
                InverseFractionalPart = 0xB
            }


            #[repr(u8)]
            pub enum CNmSyncEventIndexConditionNode__TriggerMode_t {
                ExactlyAtEventIndex = 0x0,
                GreaterThanEqualToEventIndex = 0x1
            }


            #[repr(u32)]
            pub enum ParticleFloatRoundType_t {
                PF_ROUND_TYPE_INVALID = u32::MAX,
                PF_ROUND_TYPE_NEAREST = 0x0,
                PF_ROUND_TYPE_FLOOR = 0x1,
                PF_ROUND_TYPE_CEIL = 0x2,
                PF_ROUND_TYPE_COUNT = 0x3
            }


            #[repr(u32)]
            pub enum PFNoiseType_t {
                PF_NOISE_TYPE_PERLIN = 0x0,
                PF_NOISE_TYPE_SIMPLEX = 0x1,
                PF_NOISE_TYPE_WORLEY = 0x2,
                PF_NOISE_TYPE_CURL = 0x3
            }


            #[repr(u32)]
            pub enum ParticleDirectionNoiseType_t {
                PARTICLE_DIR_NOISE_PERLIN = 0x0,
                PARTICLE_DIR_NOISE_CURL = 0x1,
                PARTICLE_DIR_NOISE_WORLEY_BASIC = 0x2
            }


            #[repr(u32)]
            pub enum AnimParamNetworkSetting {
                Auto = 0x0,
                AlwaysNetwork = 0x1,
                NeverNetwork = 0x2
            }


            #[repr(u32)]
            pub enum MorphFlexControllerRemapType_t {
                MORPH_FLEXCONTROLLER_REMAP_PASSTHRU = 0x0,
                MORPH_FLEXCONTROLLER_REMAP_2WAY = 0x1,
                MORPH_FLEXCONTROLLER_REMAP_NWAY = 0x2,
                MORPH_FLEXCONTROLLER_REMAP_EYELID = 0x3
            }


            #[repr(u32)]
            pub enum MeshDrawPrimitiveFlags_t {
                MESH_DRAW_FLAGS_NONE = 0x0,
                MESH_DRAW_FLAGS_USE_SHADOW_FAST_PATH = 0x1,
                MESH_DRAW_FLAGS_USE_COMPRESSED_NORMAL_TANGENT = 0x2,
                MESH_DRAW_INPUT_LAYOUT_IS_NOT_MATCHED_TO_MATERIAL = 0x8,
                MESH_DRAW_FLAGS_USE_COMPRESSED_PER_VERTEX_LIGHTING = 0x10,
                MESH_DRAW_FLAGS_USE_UNCOMPRESSED_PER_VERTEX_LIGHTING = 0x20,
                MESH_DRAW_FLAGS_CAN_BATCH_WITH_DYNAMIC_SHADER_CONSTANTS = 0x40,
                MESH_DRAW_FLAGS_DRAW_LAST = 0x80
            }


            #[repr(u32)]
            pub enum TargetWarpAngleMode_t {
                eFacingHeading = 0x0,
                eMoveHeading = 0x1
            }


            #[repr(u8)]
            pub enum NmIKBlendMode_t {
                Effector = 0x0,
                Pose = 0x1
            }


            #[repr(u32)]
            pub enum ModelBoneFlexComponent_t {
                MODEL_BONE_FLEX_INVALID = u32::MAX,
                MODEL_BONE_FLEX_TX = 0x0,
                MODEL_BONE_FLEX_TY = 0x1,
                MODEL_BONE_FLEX_TZ = 0x2
            }


            #[repr(u8)]
            pub enum CNmStateNode__TimedEvent_t__Comparison_t {
                LessThanEqual = 0x0,
                GreaterThanEqual = 0x1
            }


            #[repr(u8)]
            pub enum PoseType_t {
                POSETYPE_STATIC = 0x0,
                POSETYPE_DYNAMIC = 0x1,
                POSETYPE_INVALID = 0xFF
            }


            #[repr(u32)]
            pub enum CNmClothEvent__Type_t {
                Stiffen = 0x0,
                Effect = 0x1
            }


            #[repr(u8)]
            pub enum CNmRootMotionData__SamplingMode_t {
                Delta = 0x0,
                WorldSpace = 0x1
            }


            #[repr(u8)]
            pub enum NmEventConditionRules_t {
                LimitSearchToSourceState = 0x0,
                IgnoreInactiveEvents = 0x1,
                PreferHighestWeight = 0x2,
                PreferHighestProgress = 0x3,
                OperatorOr = 0x4,
                OperatorAnd = 0x5,
                SearchOnlyGraphEvents = 0x6,
                SearchOnlyAnimEvents = 0x7,
                SearchBothGraphAndAnimEvents = 0x8
            }


            #[repr(u32)]
            pub enum AnimationType_t {
                ANIMATION_TYPE_FIXED_RATE = 0x0,
                ANIMATION_TYPE_FIT_LIFETIME = 0x1,
                ANIMATION_TYPE_MANUAL_FRAMES = 0x2
            }


            #[repr(u32)]
            pub enum AnimValueSource {
                MoveHeading = 0x0,
                MoveSpeed = 0x1,
                ForwardSpeed = 0x2,
                StrafeSpeed = 0x3,
                FacingHeading = 0x4,
                LookHeading = 0x5,
                LookHeadingNormalized = 0x6,
                LookPitch = 0x7,
                LookDistance = 0x8,
                Parameter = 0x9,
                WayPointHeading = 0xA,
                WayPointDistance = 0xB,
                BoundaryRadius = 0xC,
                TargetMoveHeading = 0xD,
                TargetMoveSpeed = 0xE,
                AccelerationHeading = 0xF,
                AccelerationSpeed = 0x10,
                SlopeHeading = 0x11,
                SlopeAngle = 0x12,
                SlopePitch = 0x13,
                SlopeYaw = 0x14,
                GoalDistance = 0x15,
                AccelerationLeftRight = 0x16,
                AccelerationFrontBack = 0x17,
                RootMotionSpeed = 0x18,
                RootMotionTurnSpeed = 0x19,
                MoveHeadingRelativeToLookHeading = 0x1A,
                MaxMoveSpeed = 0x1B,
                FingerCurl_Thumb = 0x1C,
                FingerCurl_Index = 0x1D,
                FingerCurl_Middle = 0x1E,
                FingerCurl_Ring = 0x1F,
                FingerCurl_Pinky = 0x20,
                FingerSplay_Thumb_Index = 0x21,
                FingerSplay_Index_Middle = 0x22,
                FingerSplay_Middle_Ring = 0x23,
                FingerSplay_Ring_Pinky = 0x24
            }


            #[repr(u8)]
            pub enum CNmTimeConditionNode__Operator_t {
                LessThan = 0x0,
                LessThanEqual = 0x1,
                GreaterThan = 0x2,
                GreaterThanEqual = 0x3
            }


            #[repr(u32)]
            pub enum LinearRootMotionBlendMode_t {
                LERP = 0x0,
                NLERP = 0x1,
                SLERP = 0x2
            }


            #[repr(u32)]
            pub enum RagdollPoseControl {
                Absolute = 0x0
            }


            #[repr(u32)]
            pub enum IKSolverType {
                IKSOLVER_Perlin = 0x0,
                IKSOLVER_TwoBone = 0x1,
                IKSOLVER_Fabrik = 0x2,
                IKSOLVER_DogLeg3Bone = 0x3,
                IKSOLVER_CCD = 0x4,
                IKSOLVER_COUNT = 0x5
            }


            #[repr(u32)]
            pub enum TargetWarpCorrectionMethod {
                ScaleMotion = 0x0,
                AddCorrectionDelta = 0x1
            }


            #[repr(u32)]
            pub enum TargetSelectorAngleMode_t {
                eFacingHeading = 0x0,
                eMoveHeading = 0x1
            }


            #[repr(u32)]
            pub enum Blend2DMode {
                Blend2DMode_General = 0x0,
                Blend2DMode_Directional = 0x1
            }


            #[repr(u8)]
            pub enum HandshakeTagState_t {
                eInactive = 0x0,
                eActive = 0x1,
                eMomentarilyInactive = 0x2
            }


            #[repr(u32)]
            pub enum ChoiceChangeMethod {
                OnReset = 0x0,
                OnCycleEnd = 0x1,
                OnResetOrCycleEnd = 0x2
            }


            #[repr(u32)]
            pub enum ChoiceBlendMethod {
                SingleBlendTime = 0x0,
                PerChoiceBlendTimes = 0x1
            }


            #[repr(u32)]
            pub enum VPhysXConstraintParams_t__EnumFlags0_t {
                FLAG0_SHIFT_INTERPENETRATE = 0x0,
                FLAG0_SHIFT_CONSTRAIN = 0x1,
                FLAG0_SHIFT_BREAKABLE_FORCE = 0x2,
                FLAG0_SHIFT_BREAKABLE_TORQUE = 0x3
            }


            #[repr(u32)]
            pub enum ParticleFloatMapType_t {
                PF_MAP_TYPE_INVALID = u32::MAX,
                PF_MAP_TYPE_DIRECT = 0x0,
                PF_MAP_TYPE_MULT = 0x1,
                PF_MAP_TYPE_REMAP = 0x2,
                PF_MAP_TYPE_REMAP_BIASED = 0x3,
                PF_MAP_TYPE_CURVE = 0x4,
                PF_MAP_TYPE_NOTCHED = 0x5,
                PF_MAP_TYPE_ROUND = 0x6,
                PF_MAP_TYPE_MIN = 0x7,
                PF_MAP_TYPE_MAX = 0x8,
                PF_MAP_TYPE_MOD = 0x9,
                PF_MAP_TYPE_COUNT = 0xA
            }


            #[repr(u32)]
            pub enum AnimParamVectorType_t {
                ANIMPARAM_VECTOR_TYPE_NONE = 0x0,
                ANIMPARAM_VECTOR_TYPE_POSITION_WS = 0x1,
                ANIMPARAM_VECTOR_TYPE_POSITION_LS = 0x2,
                ANIMPARAM_VECTOR_TYPE_DIRECTION_WS = 0x3,
                ANIMPARAM_VECTOR_TYPE_DIRECTION_LS = 0x4
            }


            #[repr(u8)]
            pub enum CNmCurrentSyncEventNode__InfoType_t {
                IndexAndPercentage = 0x0,
                IndexOnly = 0x1,
                PercentageOnly = 0x2
            }


            #[repr(u32)]
            pub enum BlendKeyType {
                BlendKey_UserValue = 0x0,
                BlendKey_Velocity = 0x1,
                BlendKey_Distance = 0x2,
                BlendKey_RemainingDistance = 0x3
            }


            #[repr(u32)]
            pub enum StateActionBehavior {
                STATETAGBEHAVIOR_ACTIVE_WHILE_CURRENT = 0x0,
                STATETAGBEHAVIOR_FIRE_ON_ENTER = 0x1,
                STATETAGBEHAVIOR_FIRE_ON_EXIT = 0x2,
                STATETAGBEHAVIOR_FIRE_ON_ENTER_AND_EXIT = 0x3,
                STATETAGBEHAVIOR_ACTIVE_WHILE_FULLY_BLENDED = 0x4
            }


            #[repr(u8)]
            pub enum NmRootMotionBlendMode_t {
                Blend = 0x0,
                Additive = 0x1,
                IgnoreSource = 0x2,
                IgnoreTarget = 0x3
            }


            #[repr(u8)]
            pub enum NmFootPhaseCondition_t {
                LeftFootDown = 0x0,
                LeftFootPassing = 0x1,
                LeftPhase = 0x4,
                RightFootDown = 0x2,
                RightFootPassing = 0x3,
                RightPhase = 0x5,
                None = 0x6
            }


            #[repr(u32)]
            pub enum ModelSkeletonData_t__BoneFlags_t {
                FLAG_NO_BONE_FLAGS = 0x0,
                FLAG_BONEFLEXDRIVER = 0x4,
                FLAG_CLOTH = 0x8,
                FLAG_PHYSICS = 0x10,
                FLAG_ATTACHMENT = 0x20,
                FLAG_ANIMATION = 0x40,
                FLAG_MESH = 0x80,
                FLAG_HITBOX = 0x100,
                FLAG_BONE_USED_BY_VERTEX_LOD0 = 0x400,
                FLAG_BONE_USED_BY_VERTEX_LOD1 = 0x800,
                FLAG_BONE_USED_BY_VERTEX_LOD2 = 0x1000,
                FLAG_BONE_USED_BY_VERTEX_LOD3 = 0x2000,
                FLAG_BONE_USED_BY_VERTEX_LOD4 = 0x4000,
                FLAG_BONE_USED_BY_VERTEX_LOD5 = 0x8000,
                FLAG_BONE_USED_BY_VERTEX_LOD6 = 0x10000,
                FLAG_BONE_USED_BY_VERTEX_LOD7 = 0x20000,
                FLAG_BONE_MERGE_READ = 0x40000,
                FLAG_BONE_MERGE_WRITE = 0x80000,
                FLAG_ALL_BONE_FLAGS = 0xFFFFF,
                BLEND_PREALIGNED = 0x100000,
                FLAG_RIGIDLENGTH = 0x200000,
                FLAG_PROCEDURAL = 0x400000
            }


            #[repr(u8)]
            pub enum CNmOrientationWarpNode__AlignmentMode_t {
                MovementDirection = 0x0,
                AnimationEndFacing = 0x1
            }


            #[repr(u32)]
            pub enum GPUParticleCollisionMode_t {
                PARTICLE_GPU_COLLISION_MODE_RT = 0x0,
                PARTICLE_GPU_COLLISION_MODE_DEPTH = 0x1,
                PARTICLE_GPU_COLLISION_MODE_HYBRID = 0x2
            }


            #[repr(u32)]
            pub enum MorphBundleType_t {
                MORPH_BUNDLE_TYPE_NONE = 0x0,
                MORPH_BUNDLE_TYPE_POSITION_SPEED = 0x1,
                MORPH_BUNDLE_TYPE_NORMAL_WRINKLE = 0x2,
                MORPH_BUNDLE_TYPE_COUNT = 0x3
            }


            #[repr(u8)]
            pub enum CNmIDComparisonNode__Comparison_t {
                Matches = 0x0,
                DoesntMatch = 0x1
            }


            #[repr(u8)]
            pub enum NmPoseBlendMode_t {
                Overlay = 0x0,
                Additive = 0x1,
                ModelSpace = 0x2
            }


            #[repr(u32)]
            pub enum ParticleFloatInputMode_t {
                PF_INPUT_MODE_INVALID = u32::MAX,
                PF_INPUT_MODE_CLAMPED = 0x0,
                PF_INPUT_MODE_LOOPED = 0x1,
                PF_INPUT_MODE_COUNT = 0x2
            }


            #[repr(u32)]
            pub enum ResetCycleOption {
                Beginning = 0x0,
                SameCycleAsSource = 0x1,
                InverseSourceCycle = 0x2,
                FixedValue = 0x3,
                SameTimeAsSource = 0x4
            }


            #[repr(u8)]
            pub enum CNmVectorInfoNode__Info_t {
                X = 0x0,
                Y = 0x1,
                Z = 0x2,
                Length = 0x3,
                AngleHorizontal = 0x4,
                AngleVertical = 0x5
            }


            #[repr(u8)]
            pub enum TagActionStatus {
                Inactive = 0x0,
                Active = 0x1,
                Fired = 0x2
            }


            #[repr(u32)]
            pub enum IKChannelMode {
                TwoBone = 0x0,
                TwoBone_Translate = 0x1,
                OneBone = 0x2,
                OneBone_Translate = 0x3
            }


            #[repr(u8)]
            pub enum NmGraphValueType_t {
                Unknown = 0x0,
                Bool = 0x1,
                ID = 0x2,
                Float = 0x3,
                Vector = 0x4,
                Target = 0x5,
                BoneMask = 0x6,
                Pose = 0x7,
                Special = 0x8
            }


            #[repr(u32)]
            pub enum ParticleFloatRandomMode_t {
                PF_RANDOM_MODE_INVALID = u32::MAX,
                PF_RANDOM_MODE_CONSTANT = 0x0,
                PF_RANDOM_MODE_VARYING = 0x1,
                PF_RANDOM_MODE_COUNT = 0x2
            }


            #[repr(u32)]
            pub enum PulseValueType_t {
                PVAL_VOID = u32::MAX,
                PVAL_BOOL = 0x0,
                PVAL_INT = 0x1,
                PVAL_FLOAT = 0x2,
                PVAL_STRING = 0x3,
                PVAL_VEC2 = 0x4,
                PVAL_VEC3 = 0x5,
                PVAL_QANGLE = 0x6,
                PVAL_VEC3_WORLDSPACE = 0x7,
                PVAL_VEC4 = 0x8,
                PVAL_TRANSFORM = 0x9,
                PVAL_TRANSFORM_WORLDSPACE = 0xA,
                PVAL_COLOR_RGB = 0xB,
                PVAL_GAMETIME = 0xC,
                PVAL_EHANDLE = 0xD,
                PVAL_RESOURCE = 0xE,
                PVAL_RESOURCE_NAME = 0xF,
                PVAL_SNDEVT_GUID = 0x10,
                PVAL_SNDEVT_NAME = 0x11,
                PVAL_ENTITY_NAME = 0x12,
                PVAL_OPAQUE_HANDLE = 0x13,
                PVAL_TYPESAFE_INT = 0x14,
                PVAL_MODEL_MATERIAL_GROUP = 0x15,
                PVAL_CURSOR_FLOW = 0x16,
                PVAL_VARIANT = 0x17,
                PVAL_UNKNOWN = 0x18,
                PVAL_SCHEMA_ENUM = 0x19,
                PVAL_PANORAMA_PANEL_HANDLE = 0x1A,
                PVAL_TEST_HANDLE = 0x1B,
                PVAL_ARRAY = 0x1C,
                PVAL_TYPESAFE_INT64 = 0x1D,
                PVAL_PARTICLE_EHANDLE = 0x1E,
                PVAL_ANIM_SEQUENCE = 0x1F,
                PVAL_VDATA_CHOICE = 0x20,
                PVAL_COUNT = 0x21
            }


            #[repr(u32)]
            pub enum PFNoiseModifier_t {
                PF_NOISE_MODIFIER_NONE = 0x0,
                PF_NOISE_MODIFIER_LINES = 0x1,
                PF_NOISE_MODIFIER_CLUMPS = 0x2,
                PF_NOISE_MODIFIER_RINGS = 0x3
            }


            #[repr(u32)]
            pub enum ParticleVecType_t {
                PVEC_TYPE_INVALID = u32::MAX,
                PVEC_TYPE_LITERAL = 0x0,
                PVEC_TYPE_LITERAL_COLOR = 0x1,
                PVEC_TYPE_NAMED_VALUE = 0x2,
                PVEC_TYPE_PARTICLE_VECTOR = 0x3,
                PVEC_TYPE_PARTICLE_INITIAL_VECTOR = 0x4,
                PVEC_TYPE_PARTICLE_VELOCITY = 0x5,
                PVEC_TYPE_PARTICLE_GRAVITY = 0x6,
                PVEC_TYPE_CP_VALUE = 0x7,
                PVEC_TYPE_CP_RELATIVE_POSITION = 0x8,
                PVEC_TYPE_CP_RELATIVE_DIR = 0x9,
                PVEC_TYPE_CP_RELATIVE_RANDOM_DIR = 0xA,
                PVEC_TYPE_FLOAT_COMPONENTS = 0xB,
                PVEC_TYPE_FLOAT_INTERP_CLAMPED = 0xC,
                PVEC_TYPE_FLOAT_INTERP_OPEN = 0xD,
                PVEC_TYPE_FLOAT_INTERP_GRADIENT = 0xE,
                PVEC_TYPE_RANDOM_UNIFORM = 0xF,
                PVEC_TYPE_RANDOM_UNIFORM_OFFSET = 0x10,
                PVEC_TYPE_CP_DELTA = 0x11,
                PVEC_TYPE_CLOSEST_CAMERA_POSITION = 0x12,
                PVEC_TYPE_COUNT = 0x13
            }


            #[repr(u8)]
            pub enum NmFootPhase_t {
                LeftFootDown = 0x0,
                RightFootPassing = 0x1,
                RightFootDown = 0x2,
                LeftFootPassing = 0x3,
                None = 0x4
            }


            #[repr(u32)]
            pub enum CNmTargetInfoNode__Info_t {
                AngleHorizontal = 0x0,
                AngleVertical = 0x1,
                Distance = 0x2,
                DistanceHorizontalOnly = 0x3,
                DistanceVerticalOnly = 0x4,
                DeltaOrientationX = 0x5,
                DeltaOrientationY = 0x6,
                DeltaOrientationZ = 0x7
            }


            #[repr(u32)]
            pub enum FootstepLandedFootSoundType_t {
                FOOTSOUND_Left = 0x0,
                FOOTSOUND_Right = 0x1,
                FOOTSOUND_UseOverrideSound = 0x2
            }


            #[repr(u32)]
            pub enum FootLockSubVisualization {
                FOOTLOCKSUBVISUALIZATION_ReachabilityAnalysis = 0x0,
                FOOTLOCKSUBVISUALIZATION_IKSolve = 0x1
            }


            #[repr(u32)]
            pub enum CNmSoundEvent__Position_t {
                None = 0x0,
                World = 0x1,
                EntityPos = 0x2,
                EntityEyePos = 0x3,
                EntityAttachment = 0x4
            }


            #[repr(u8)]
            pub enum FootstepJumpPhase_t {
                Unknown = 0x0,
                NotJumping = 0x1,
                Jumping = 0x2,
                Landing = 0x4
            }


            #[repr(u32)]
            pub enum NmFrameSnapEventMode_t {
                Floor = 0x0,
                Round = 0x1
            }


            #[repr(u32)]
            pub enum FootPinningTimingSource {
                FootMotion = 0x0,
                Tag = 0x1,
                Parameter = 0x2
            }


            #[repr(u32)]
            pub enum DampingSpeedFunction {
                NoDamping = 0x0,
                Constant = 0x1,
                Spring = 0x2,
                AsymmetricSpring = 0x3
            }


            #[repr(u32)]
            pub enum PulseApiFeature_t {
                AF_NONE = 0x0,
                AF_ENTITIES = 0x1,
                AF_PANORAMA = 0x2,
                AF_PARTICLES = 0x8,
                AF_FAKE_ENTITIES = 0x10,
                AF_SELECTORS_WITHOUT_REQUIREMENTS = 0x20
            }


            #[repr(u32)]
            pub enum AnimationProcessingType_t {
                ANIMATION_PROCESSING_SERVER_SIMULATION = 0x0,
                ANIMATION_PROCESSING_CLIENT_SIMULATION = 0x1,
                ANIMATION_PROCESSING_CLIENT_PREDICTION = 0x2,
                ANIMATION_PROCESSING_CLIENT_INTERPOLATION = 0x3,
                ANIMATION_PROCESSING_CLIENT_RENDER = 0x4,
                ANIMATION_PROCESSING_MAX = 0x5
            }


            #[repr(u32)]
            pub enum JiggleBoneSimSpace {
                SimSpace_Local = 0x0,
                SimSpace_Model = 0x1,
                SimSpace_World = 0x2
            }


            #[repr(u32)]
            pub enum StanceOverrideMode {
                Sequence = 0x0,
                Node = 0x1
            }


            #[repr(u32)]
            pub enum IkEndEffectorType {
                IkEndEffector_Attachment = 0x0,
                IkEndEffector_Bone = 0x1
            }


            #[repr(u16)]
            pub enum AnimScriptType {
                ANIMSCRIPT_TYPE_INVALID = u16::MAX,
                ANIMSCRIPT_FUSE_GENERAL = 0x0,
                ANIMSCRIPT_FUSE_STATEMACHINE = 0x1
            }


            #[repr(u8)]
            pub enum CNmTimeConditionNode__ComparisonType_t {
                PercentageThroughState = 0x0,
                PercentageThroughSyncEvent = 0x1,
                ElapsedTime = 0x2
            }


            #[repr(u32)]
            pub enum SeqPoseSetting_t {
                SEQ_POSE_SETTING_CONSTANT = 0x0,
                SEQ_POSE_SETTING_ROTATION = 0x1,
                SEQ_POSE_SETTING_POSITION = 0x2,
                SEQ_POSE_SETTING_VELOCITY = 0x3
            }


            #[repr(u32)]
            pub enum AnimParamButton_t {
                ANIMPARAM_BUTTON_NONE = 0x0,
                ANIMPARAM_BUTTON_DPAD_UP = 0x1,
                ANIMPARAM_BUTTON_DPAD_RIGHT = 0x2,
                ANIMPARAM_BUTTON_DPAD_DOWN = 0x3,
                ANIMPARAM_BUTTON_DPAD_LEFT = 0x4,
                ANIMPARAM_BUTTON_A = 0x5,
                ANIMPARAM_BUTTON_B = 0x6,
                ANIMPARAM_BUTTON_X = 0x7,
                ANIMPARAM_BUTTON_Y = 0x8,
                ANIMPARAM_BUTTON_LEFT_SHOULDER = 0x9,
                ANIMPARAM_BUTTON_RIGHT_SHOULDER = 0xA,
                ANIMPARAM_BUTTON_LTRIGGER = 0xB,
                ANIMPARAM_BUTTON_RTRIGGER = 0xC
            }


            #[repr(u32)]
            pub enum SelectorTagBehavior_t {
                SelectorTagBehavior_OnWhileCurrent = 0x0,
                SelectorTagBehavior_OffWhenFinished = 0x1,
                SelectorTagBehavior_OffBeforeFinished = 0x2
            }


            #[repr(u32)]
            pub enum HandshakeTagType_t {
                eInvalid = u32::MAX,
                eTask = 0x0,
                eMovement = 0x1,
                eCount = 0x2
            }


            #[repr(u32)]
            pub enum OrientationWarpTargetOffsetMode_t {
                eLiteralValue = 0x0,
                eParameter = 0x1,
                eAnimationMovementHeading = 0x2,
                eAnimationMovementHeadingAtEnd = 0x3
            }


            #[repr(u32)]
            pub enum OrientationWarpMode_t {
                eInvalid = 0x0,
                eAngle = 0x1,
                eWorldPosition = 0x2
            }


            #[repr(u16)]
            pub enum PulseInstructionCode_t {
                INVALID = 0x0,
                IMMEDIATE_HALT = 0x1,
                RETURN_VOID = 0x2,
                RETURN_VALUE = 0x3,
                LOOP_BREAK = 0x4,
                NOP = 0x5,
                JUMP = 0x6,
                JUMP_COND = 0x7,
                CHUNK_LEAP = 0x8,
                CHUNK_LEAP_COND = 0x9,
                PULSE_CALL_SYNC = 0xA,
                PULSE_CALL_ASYNC_FIRE = 0xB,
                CREATE_CHILD_CURSOR_OUTFLOW = 0xC,
                CELL_INVOKE = 0xD,
                LIBRARY_INVOKE = 0xE,
                SET_VAR = 0xF,
                GET_VAR = 0x10,
                GET_VAR_DETACH = 0x11,
                DETACH_REGISTER = 0x12,
                SET_VAR_ARRAY_ELEMENT_1D = 0x13,
                SET_VAR_OBSERVABLE = 0x14,
                GET_CONST = 0x15,
                GET_ARRAY_ELEMENT = 0x16,
                GET_DOMAIN_VALUE = 0x17,
                COPY = 0x18,
                NOT = 0x19,
                NEGATE = 0x1A,
                ADD = 0x1B,
                SUB = 0x1C,
                MUL = 0x1D,
                DIV = 0x1E,
                MOD = 0x1F,
                LT = 0x20,
                LTE = 0x21,
                EQ = 0x22,
                NE = 0x23,
                AND = 0x24,
                OR = 0x25,
                SCALE = 0x26,
                SCALE_INV = 0x27,
                ELEMENT_ACCESS = 0x28,
                CONVERT_VALUE = 0x29,
                REINTERPRET_INSTANCE = 0x2A,
                GET_BLACKBOARD_REFERENCE = 0x2B,
                SET_BLACKBOARD_REFERENCE = 0x2C,
                GET_TEMPVAR = 0x2D,
                SET_TEMPVAR = 0x2E,
                SET_TEMPVAR_OBSERVABLE = 0x2F,
                LAST_SERIALIZED_CODE = 0x30,
                NEGATE_INT = 0x31,
                NEGATE_FLOAT = 0x32,
                NEGATE_VEC2 = 0x33,
                NEGATE_VEC3 = 0x34,
                NEGATE_VEC4 = 0x35,
                ADD_INT = 0x36,
                ADD_FLOAT = 0x37,
                ADD_STRING = 0x38,
                ADD_VEC2 = 0x39,
                ADD_VEC3 = 0x3A,
                ADD_VEC3WS_VEC3 = 0x3B,
                ADD_VEC3_VEC3WS = 0x3C,
                ADD_VEC4 = 0x3D,
                ADD_GAMETIME_FLOAT = 0x3E,
                ADD_FLOAT_GAMETIME = 0x3F,
                SUB_INT = 0x40,
                SUB_FLOAT = 0x41,
                SUB_VEC2 = 0x42,
                SUB_VEC3 = 0x43,
                SUB_VEC3WS_VEC3 = 0x44,
                SUB_VEC3WS_VEC3WS = 0x45,
                SUB_VEC4 = 0x46,
                SUB_GAMETIME_FLOAT = 0x47,
                SUB_GAMETIME = 0x48,
                MUL_INT = 0x49,
                MUL_FLOAT = 0x4A,
                DIV_FLOAT = 0x4B,
                MOD_INT = 0x4C,
                MOD_FLOAT = 0x4D,
                LT_INT = 0x4E,
                LT_FLOAT = 0x4F,
                LT_GAMETIME = 0x50,
                LTE_INT = 0x51,
                LTE_FLOAT = 0x52,
                LTE_GAMETIME = 0x53,
                EQ_BOOL = 0x54,
                EQ_INT = 0x55,
                EQ_FLOAT = 0x56,
                EQ_VEC2 = 0x57,
                EQ_VEC3 = 0x58,
                EQ_VEC3WS = 0x59,
                EQ_VEC4 = 0x5A,
                EQ_STRING = 0x5B,
                EQ_ENTITY_NAME = 0x5C,
                EQ_SCHEMA_ENUM = 0x5D,
                EQ_EHANDLE = 0x5E,
                EQ_PANEL_HANDLE = 0x5F,
                EQ_OPAQUE_HANDLE = 0x60,
                EQ_TEST_HANDLE = 0x61,
                EQ_COLOR_RGB = 0x62,
                EQ_ARRAY = 0x63,
                EQ_GAMETIME = 0x64,
                NE_BOOL = 0x65,
                NE_INT = 0x66,
                NE_FLOAT = 0x67,
                NE_VEC2 = 0x68,
                NE_VEC3 = 0x69,
                NE_VEC3WS = 0x6A,
                NE_VEC4 = 0x6B,
                NE_STRING = 0x6C,
                NE_ENTITY_NAME = 0x6D,
                NE_SCHEMA_ENUM = 0x6E,
                NE_EHANDLE = 0x6F,
                NE_PANEL_HANDLE = 0x70,
                NE_OPAQUE_HANDLE = 0x71,
                NE_TEST_HANDLE = 0x72,
                NE_COLOR_RGB = 0x73,
                NE_ARRAY = 0x74,
                NE_GAMETIME = 0x75,
                SCALE_VEC3 = 0x76,
                SCALE_VEC2 = 0x77,
                SCALE_VEC4 = 0x78,
                SCALE_INV_VEC3 = 0x79,
                SCALE_INV_VEC2 = 0x7A,
                SCALE_INV_VEC4 = 0x7B,
                ELEMENT_ACCESS_VEC2 = 0x7C,
                ELEMENT_ACCESS_VEC3 = 0x7D,
                ELEMENT_ACCESS_VEC3WS = 0x7E,
                ELEMENT_ACCESS_VEC4 = 0x7F,
                ELEMENT_ACCESS_COLOR_RGB = 0x80,
                GET_CONST_INLINE_STORAGE = 0x81
            }


            #[repr(u32)]
            pub enum ParticleTransformType_t {
                PT_TYPE_INVALID = 0x0,
                PT_TYPE_NAMED_VALUE = 0x1,
                PT_TYPE_CONTROL_POINT = 0x2,
                PT_TYPE_CONTROL_POINT_RANGE = 0x3,
                PT_TYPE_COUNT = 0x4
            }


            #[repr(u32)]
            pub enum ParticleAttachment_t {
                PATTACH_INVALID = u32::MAX,
                PATTACH_ABSORIGIN = 0x0,
                PATTACH_ABSORIGIN_FOLLOW = 0x1,
                PATTACH_CUSTOMORIGIN = 0x2,
                PATTACH_CUSTOMORIGIN_FOLLOW = 0x3,
                PATTACH_POINT = 0x4,
                PATTACH_POINT_FOLLOW = 0x5,
                PATTACH_EYES_FOLLOW = 0x6,
                PATTACH_OVERHEAD_FOLLOW = 0x7,
                PATTACH_WORLDORIGIN = 0x8,
                PATTACH_ROOTBONE_FOLLOW = 0x9,
                PATTACH_RENDERORIGIN_FOLLOW = 0xA,
                PATTACH_MAIN_VIEW = 0xB,
                PATTACH_WATERWAKE = 0xC,
                PATTACH_CENTER_FOLLOW = 0xD,
                PATTACH_CUSTOM_GAME_STATE_1 = 0xE,
                PATTACH_HEALTHBAR = 0xF,
                MAX_PATTACH_TYPES = 0x10
            }


            #[repr(u32)]
            pub enum CNmEventTargetEntity_t {
                Self = 0x0,
                Weapon = 0x1,
                HeldItem = 0x2,
                Custom = 0x3
            }


            #[repr(u32)]
            pub enum FieldNetworkOption {
                Auto = 0x0,
                ForceEnable = 0x1,
                ForceDisable = 0x2
            }


            #[repr(u8)]
            pub enum NmGraphEventTypeCondition_t {
                Entry = 0x0,
                FullyInState = 0x1,
                Exit = 0x2,
                Timed = 0x3,
                Generic = 0x4,
                Any = 0x5
            }


            #[repr(u8)]
            pub enum CNmTransitionNode__TransitionOptions_t {
                None = 0x0,
                ClampDuration = 0x1,
                Synchronized = 0x2,
                MatchSourceTime = 0x3,
                MatchSyncEventIndex = 0x4,
                MatchSyncEventID = 0x5,
                MatchSyncEventPercentage = 0x6,
                PreferClosestSyncEventID = 0x7,
                MatchTimeInSeconds = 0x8,
                OffsetTimeInSeconds = 0x9
            }


            #[repr(u8)]
            pub enum CNmFloatComparisonNode__Comparison_t {
                GreaterThanEqual = 0x0,
                LessThanEqual = 0x1,
                NearEqual = 0x2,
                GreaterThan = 0x3,
                LessThan = 0x4
            }


            #[repr(u32)]
            pub enum VPhysXJoint_t__Flags_t {
                JOINT_FLAGS_NONE = 0x0,
                JOINT_FLAGS_BODY1_FIXED = 0x1,
                JOINT_FLAGS_USE_BLOCK_SOLVER = 0x2
            }


            #[repr(u32)]
            pub enum ScriptedHeldWeaponBehavior_t {
                eInvalid = u32::MAX,
                eHolster = 0x0,
                eDeploy = 0x1,
                eDrop = 0x2
            }


            #[repr(u8)]
            pub enum VelocityMetricMode {
                DirectionOnly = 0x0,
                MagnitudeOnly = 0x1,
                DirectionAndMagnitude = 0x2
            }


            #[repr(u8)]
            pub enum FacingMode {
                FacingMode_Invalid = 0x0,
                FacingMode_Manual = 0x1,
                FacingMode_Path = 0x2,
                FacingMode_LookTarget = 0x3,
                FacingMode_ManualPosition = 0x4
            }


            #[repr(u8)]
            pub enum VertexAlbedoFormat_t {
                VERTEX_ALBEDO_NONE = 0x0,
                VERTEX_ALBEDO_8888 = 0x1,
                VERTEX_ALBEDO_565 = 0x2
            }


            #[repr(u32)]
            pub enum AimMatrixBlendMode {
                AimMatrixBlendMode_None = 0x0,
                AimMatrixBlendMode_Additive = 0x1,
                AimMatrixBlendMode_ModelSpaceAdditive = 0x2,
                AimMatrixBlendMode_BoneMask = 0x3
            }


            #[repr(u32)]
            pub enum AnimationSnapshotType_t {
                ANIMATION_SNAPSHOT_SERVER_SIMULATION = 0x0,
                ANIMATION_SNAPSHOT_CLIENT_SIMULATION = 0x1,
                ANIMATION_SNAPSHOT_CLIENT_PREDICTION = 0x2,
                ANIMATION_SNAPSHOT_CLIENT_INTERPOLATION = 0x3,
                ANIMATION_SNAPSHOT_CLIENT_RENDER = 0x4,
                ANIMATION_SNAPSHOT_FINAL_COMPOSITE = 0x5,
                ANIMATION_SNAPSHOT_MAX = 0x6
            }


            #[repr(u8)]
            pub enum NmTargetWarpRule_t {
                WarpXY = 0x0,
                WarpZ = 0x1,
                WarpXYZ = 0x2,
                RotationOnly = 0x3,
                FixedSection = 0x4
            }


            #[repr(u32)]
            pub enum FootFallTagFoot_t {
                FOOT1 = 0x0,
                FOOT2 = 0x1,
                FOOT3 = 0x2,
                FOOT4 = 0x3,
                FOOT5 = 0x4,
                FOOT6 = 0x5,
                FOOT7 = 0x6,
                FOOT8 = 0x7
            }


            #[repr(u32)]
            pub enum ChoiceMethod {
                WeightedRandom = 0x0,
                WeightedRandomNoRepeat = 0x1,
                Iterate = 0x2,
                IterateRandom = 0x3
            }


            #[repr(u32)]
            pub enum AnimVectorSource {
                MoveDirection = 0x0,
                FacingPosition = 0x1,
                LookDirection = 0x2,
                VectorParameter = 0x3,
                WayPointDirection = 0x4,
                Acceleration = 0x5,
                SlopeNormal = 0x6,
                SlopeNormal_WorldSpace = 0x7,
                LookTarget = 0x8,
                LookTarget_WorldSpace = 0x9,
                WayPointPosition = 0xA,
                GoalPosition = 0xB,
                RootMotionVelocity = 0xC,
                ManualTarget_WorldSpace = 0xD
            }


            #[repr(u32)]
            pub enum IkTargetType {
                IkTarget_Attachment = 0x0,
                IkTarget_Bone = 0x1,
                IkTarget_Parameter_ModelSpace = 0x2,
                IkTarget_Parameter_WorldSpace = 0x3
            }


            #[repr(u8)]
            pub enum RenderMeshSlotType_t {
                RENDERMESH_SLOT_INVALID = u8::MAX,
                RENDERMESH_SLOT_PER_VERTEX = 0x0,
                RENDERMESH_SLOT_PER_INSTANCE = 0x1
            }


            #[repr(u32)]
            pub enum BoneMaskBlendSpace {
                BlendSpace_Parent = 0x0,
                BlendSpace_Model = 0x1,
                BlendSpace_Model_RotationOnly = 0x2,
                BlendSpace_Model_TranslationOnly = 0x3
            }


            #[repr(u32)]
            pub enum MovementCapability_t {
                eStrafe = 0x0,
                eIdleTurn = 0x1,
                eStart = 0x2,
                eStop = 0x3,
                eInstantStop = 0x4,
                eShuffle = 0x5,
                ePlantedTurn = 0x6,
                eUseStartAsPlantedTurn = 0x7,
                eLean = 0x8,
                eForwardStartOnly = 0x9,
                eCount = 0xA
            }


            #[repr(u32)]
            pub enum ModelConfigAttachmentType_t {
                MODEL_CONFIG_ATTACHMENT_INVALID = u32::MAX,
                MODEL_CONFIG_ATTACHMENT_BONE_OR_ATTACHMENT = 0x0,
                MODEL_CONFIG_ATTACHMENT_ROOT_RELATIVE = 0x1,
                MODEL_CONFIG_ATTACHMENT_BONEMERGE = 0x2,
                MODEL_CONFIG_ATTACHMENT_COUNT = 0x3
            }


            #[repr(u32)]
            pub enum BinaryNodeChildOption {
                Child1 = 0x0,
                Child2 = 0x1
            }


            #[repr(u32)]
            pub enum NPCPhysicsHullType_t {
                eInvalid = 0x0,
                eGroundCapsule = 0x1,
                eCenteredCapsule = 0x2,
                eGenericCapsule = 0x3,
                eGroundBox = 0x4,
                eGroundCylinder = 0x5,
                eCenteredCylinder = 0x6
            }


            #[repr(u32)]
            pub enum PulseDomainValueType_t {
                INVALID = u32::MAX,
                ENTITY_NAME = 0x0,
                PANEL_ID = 0x1,
                COUNT = 0x2
            }


            #[repr(u32)]
            pub enum JumpCorrectionMethod {
                ScaleMotion = 0x0,
                AddCorrectionDelta = 0x1
            }


            #[repr(u32)]
            pub enum MoodType_t {
                eMoodType_Head = 0x0,
                eMoodType_Body = 0x1
            }








            pub mod CPulseCell_WaitForCursorsWithTag {
                pub const m_bTagSelfWhenComplete: usize = 0x128;
                pub const m_nDesiredKillPriority: usize = 0x12C;
            }





            pub mod CPulseCell_RaceCursors {
                pub const m_Outflows: usize = 0xD8;
                pub const m_OnFinished: usize = 0xF0;
            }





            pub mod CPulseCell_Base {
                pub const m_nEditorNodeID: usize = 0x8;
            }


            pub mod CPulse_ResumePoint {
            }









            pub mod CPulseCell_PickBestOutflowSelector {
                pub const m_nCheckType: usize = 0x48;
                pub const m_OutflowList: usize = 0x50;
            }


            pub mod CParticleBindingRealPulse {
            }








            pub mod CPulseCell_WaitForObservable {
                pub const m_Condition: usize = 0xD8;
                pub const m_OnTrue: usize = 0x168;
            }


            pub mod CPulse_OutflowConnection {
                pub const m_SourceOutflowName: usize = 0x0;
                pub const m_nDestChunk: usize = 0x10;
                pub const m_nInstruction: usize = 0x14;
                pub const m_OutflowRegisterMap: usize = 0x18;
            }





            pub mod CPulseGraphDef {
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
            }





            pub mod CPulseCell_FireCursors {
                pub const m_Outflows: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            }





            pub mod CPulseCell_Timeline__TimelineEvent_t {
                pub const m_flTimeFromPrevious: usize = 0x0;
                pub const m_EventOutflow: usize = 0x8;
            }





            pub mod CPulseCell_IntervalTimer__CursorState_t {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
                pub const m_flWaitInterval: usize = 0x8;
                pub const m_flWaitIntervalHigh: usize = 0xC;
                pub const m_bCompleteOnNextWake: usize = 0x10;
            }





            pub mod CPulseCell_BaseRequirement {
            }






            pub mod CPulseCell_BaseState {
            }





            pub mod OutflowWithRequirements_t {
                pub const m_Connection: usize = 0x0;
                pub const m_DestinationFlowNodeID: usize = 0x48;
                pub const m_RequirementNodeIDs: usize = 0x50;
                pub const m_nCursorStateBlockIndex: usize = 0x68;
            }





            pub mod CPulseCell_IsRequirementValid {
            }






            pub mod CPulseCell_Value_Gradient {
                pub const m_Gradient: usize = 0x48;
            }





            pub mod PulseNodeDynamicOutflows_t__DynamicOutflow_t {
                pub const m_OutflowID: usize = 0x0;
                pub const m_Connection: usize = 0x8;
            }


            pub mod CBasePulseGraphInstance {
            }





            pub mod CPulseCell_Inflow_GraphHook {
                pub const m_HookName: usize = 0x80;
            }


            pub mod SignatureOutflow_Resume {
            }





            pub mod CPulseCell_Inflow_BaseEntrypoint {
                pub const m_EntryChunk: usize = 0x48;
                pub const m_RegisterMap: usize = 0x50;
            }






            pub mod CPulseCell_WaitForCursorsWithTagBase {
                pub const m_nCursorsAllowedToWait: usize = 0xD8;
                pub const m_WaitComplete: usize = 0xE0;
            }





            pub mod CPulse_InvokeBinding {
                pub const m_RegisterMap: usize = 0x0;
                pub const m_FuncName: usize = 0x30;
                pub const m_nCellIndex: usize = 0x40;
                pub const m_nSrcChunk: usize = 0x44;
                pub const m_nSrcInstruction: usize = 0x48;
            }









            pub mod CPulseCell_IntervalTimer {
                pub const m_Completed: usize = 0xD8;
                pub const m_OnInterval: usize = 0x120;
            }





            pub mod CPulseCell_BaseLerp {
                pub const m_WakeResume: usize = 0xD8;
            }






            pub mod CPulseCell_Value_Curve {
                pub const m_Curve: usize = 0x48;
            }





            pub mod CPulseCell_Inflow_EventHandler {
                pub const m_EventName: usize = 0x80;
            }





            pub mod CPulseCell_BaseFlow {
            }





            pub mod CPulseCell_Outflow_CycleShuffled__InstanceState_t {
                pub const m_Shuffle: usize = 0x0;
                pub const m_nNextShuffle: usize = 0x20;
            }





            pub mod CPulseCell_BaseLerp__CursorState_t {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
            }


            pub mod SignatureOutflow_Continue {
            }





            pub mod CPulseCell_Timeline {
                pub const m_TimelineEvents: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            }





            pub mod CPulseCell_Inflow_EntOutputHandler {
                pub const m_SourceEntity: usize = 0x80;
                pub const m_SourceOutput: usize = 0x90;
                pub const m_ExpectedParamType: usize = 0xA0;
            }





            pub mod CPulseCell_Outflow_CycleOrdered__InstanceState_t {
                pub const m_nNextIndex: usize = 0x0;
            }


            pub mod CParticleCollectionBindingInstance {
            }





            pub mod CPulseCell_LimitCount__InstanceState_t {
                pub const m_nCurrentCount: usize = 0x0;
            }





            pub mod CPulseCell_Step_DebugLog {
            }






            pub mod CPulseCell_BaseYieldingInflow {
                pub const m_BaseFlow_OnAfterCancel: usize = 0x48;
                pub const m_BaseFlow_WhileActive: usize = 0x90;
            }





            pub mod PulseNodeDynamicOutflows_t {
                pub const m_Outflows: usize = 0x0;
            }


            pub mod CPulseCell_IsRequirementValid__Criteria_t {
                pub const m_bIsValid: usize = 0x0;
            }





            pub mod CPulseCell_Inflow_ObservableVariableListener {
                pub const m_nBlackboardReference: usize = 0x80;
                pub const m_bSelfReference: usize = 0x82;
            }





            pub mod CPulseCell_Outflow_CycleOrdered {
                pub const m_Outputs: usize = 0x48;
            }





            pub mod PulseSelectorOutflowList_t {
                pub const m_Outflows: usize = 0x0;
            }









            pub mod CPulseCell_Inflow_Wait {
                pub const m_WakeResume: usize = 0xD8;
            }





            pub mod CPulseCell_Outflow_CycleShuffled {
                pub const m_Outputs: usize = 0x48;
            }





            pub mod CPulseCell_Inflow_Method {
                pub const m_MethodName: usize = 0x80;
                pub const m_Description: usize = 0x90;
                pub const m_bIsPublic: usize = 0x98;
                pub const m_Args: usize = 0xA0;
                pub const m_ReturnValues: usize = 0xB0;
            }





            pub mod CPulseCell_BaseValue {
            }








            pub mod CPulseCell_BooleanSwitchState {
                pub const m_Condition: usize = 0xD8;
                pub const m_WhenTrue: usize = 0x168;
                pub const m_WhenFalse: usize = 0x1B0;
            }





            pub mod CPulseCell_Inflow_Yield {
                pub const m_UnyieldResume: usize = 0xD8;
            }


            pub mod CPulseCell_Unknown {
                pub const m_UnknownKeys: usize = 0x48;
            }





            pub mod CPulseCell_Outflow_CycleRandom {
                pub const m_Outputs: usize = 0x48;
            }





            pub mod CPulseCell_Step_PublicOutput {
                pub const m_OutputIndex: usize = 0x48;
            }





            pub mod CPulse_BlackboardReference {
                pub const m_hBlackboardResource: usize = 0x0;
                pub const m_BlackboardResource: usize = 0x8;
                pub const m_nNodeID: usize = 0x18;
                pub const m_NodeName: usize = 0x20;
            }





            pub mod CPulseCell_ReturnValues {
            }








            pub mod CPulseCell_Value_RandomInt {
            }





            pub mod CAnimationLayer {
                pub const m_hSequence: usize = 0x0;
                pub const m_flPrevCycle: usize = 0xC;
                pub const m_flCycle: usize = 0x10;
                pub const m_flWeight: usize = 0x1C;
                pub const m_nOrder: usize = 0x28;
                pub const m_bLooping: usize = 0x34;
                pub const m_nFlags: usize = 0x38;
                pub const m_bSequenceFinished: usize = 0x3C;
                pub const m_flKillRate: usize = 0x40;
                pub const m_flKillDelay: usize = 0x44;
                pub const m_nPriority: usize = 0x48;
            }





            pub mod CPulse_CallInfo {
                pub const m_PortName: usize = 0x0;
                pub const m_nEditorNodeID: usize = 0x10;
                pub const m_RegisterMap: usize = 0x18;
                pub const m_CallMethodID: usize = 0x48;
                pub const m_nSrcChunk: usize = 0x4C;
                pub const m_nSrcInstruction: usize = 0x50;
                pub const m_nBreakDestChunk: usize = 0x54;
                pub const m_nBreakDestInstruction: usize = 0x58;
            }





            pub mod CPulseCell_InlineNodeSkipSelector {
                pub const m_nFlowNodeID: usize = 0x48;
                pub const m_bAnd: usize = 0x4C;
                pub const m_PassOutflow: usize = 0x50;
                pub const m_FailOutflow: usize = 0x68;
            }







            pub mod CPulseCell_LimitCount {
                pub const m_nLimitCount: usize = 0x48;
            }





            pub mod CPulseCell_Step_CallExternalMethod {
                pub const m_MethodName: usize = 0xD8;
                pub const m_nBlackboardIndex: usize = 0xE8;
                pub const m_ExpectedArgs: usize = 0xF0;
                pub const m_nAsyncCallMode: usize = 0x100;
                pub const m_OnFinished: usize = 0x108;
            }


            pub mod CPulseCell_LimitCount__Criteria_t {
                pub const m_bLimitCountPasses: usize = 0x0;
            }








            pub mod CPulseCell_CursorQueue {
                pub const m_nCursorsAllowedToRunParallel: usize = 0x128;
            }








            pub mod CPulseCell_Value_RandomFloat {
            }


            pub mod CPulseExecCursor {
            }





            pub mod CAnimFrameBlockAnim {
                pub const m_nStartFrame: usize = 0x0;
                pub const m_nEndFrame: usize = 0x4;
                pub const m_segmentIndexArray: usize = 0x8;
            }





            pub mod CZeroPoseUpdateNode {
            }





            pub mod CSlowDownOnSlopesUpdateNode {
                pub const m_flSlowDownStrength: usize = 0x70;
            }





            pub mod COrientationWarpUpdateNode {
                pub const m_eMode: usize = 0x74;
                pub const m_hTargetParam: usize = 0x78;
                pub const m_hTargetPositionParam: usize = 0x7A;
                pub const m_hFallbackTargetPositionParam: usize = 0x7C;
                pub const m_eTargetOffsetMode: usize = 0x80;
                pub const m_flTargetOffset: usize = 0x84;
                pub const m_hTargetOffsetParam: usize = 0x88;
                pub const m_damping: usize = 0x90;
                pub const m_eRootMotionSource: usize = 0xA8;
                pub const m_flMaxRootMotionScale: usize = 0xAC;
                pub const m_bEnablePreferredRotationDirection: usize = 0xB0;
                pub const m_ePreferredRotationDirection: usize = 0xB4;
                pub const m_flPreferredRotationThreshold: usize = 0xB8;
            }





            pub mod CAnimParameterBase {
                pub const m_name: usize = 0x18;
                pub const m_sComment: usize = 0x20;
                pub const m_group: usize = 0x28;
                pub const m_id: usize = 0x30;
                pub const m_componentName: usize = 0x48;
                pub const m_bNetworkingRequested: usize = 0x68;
                pub const m_bIsReferenced: usize = 0x69;
            }






            pub mod CSequenceFinishedAnimTag {
                pub const m_sequenceName: usize = 0x58;
            }





            pub mod CSceneObjectData {
                pub const m_vMinBounds: usize = 0x0;
                pub const m_vMaxBounds: usize = 0xC;
                pub const m_drawCalls: usize = 0x18;
                pub const m_drawBounds: usize = 0x28;
                pub const m_meshlets: usize = 0x38;
                pub const m_rtProxyDrawCalls: usize = 0x48;
                pub const m_vTintColor: usize = 0x58;
            }





            pub mod CFootCycle {
            }







            pub mod CParticleModelInput {
                pub const m_nType: usize = 0x10;
                pub const m_NamedValue: usize = 0x18;
                pub const m_nControlPoint: usize = 0x58;
            }





            pub mod CInputStreamUpdateNode {
            }


            pub mod CNmFootIKTask {
                pub const m_nLeftEffectorBoneIdx: usize = 0x70;
                pub const m_nRightEffectorBoneIdx: usize = 0x74;
                pub const m_leftTargetTransform: usize = 0x80;
                pub const m_rightTargetTransform: usize = 0xA0;
                pub const m_nLeftTargetBoneIdx: usize = 0xC0;
                pub const m_nRightTargetBoneIdx: usize = 0xC4;
                pub const m_leftTarget: usize = 0xD0;
                pub const m_rightTarget: usize = 0x100;
                pub const m_blendMode: usize = 0x130;
                pub const m_flBlendWeight: usize = 0x134;
                pub const m_bIsTargetInWorldSpace: usize = 0x138;
                pub const m_bIsRunningFromDeserializedData: usize = 0x139;
            }






            pub mod CIntAnimParameter {
                pub const m_defaultValue: usize = 0x80;
                pub const m_minValue: usize = 0x84;
                pub const m_maxValue: usize = 0x88;
            }





            pub mod CNmParameterizedBlendNode__CDefinition {
                pub const m_sourceNodeIndices: usize = 0x10;
                pub const m_nInputParameterValueNodeIdx: usize = 0x28;
                pub const m_bAllowLooping: usize = 0x2A;
            }


            pub mod CNmScaleTask {
            }





            pub mod PerTickSettings_t {
                pub const m_startingLocalToWorld: usize = 0x0;
                pub const m_prevLocalToWorld: usize = 0x20;
                pub const m_finalLocalToWorld: usize = 0x40;
                pub const m_rootMotion: usize = 0x60;
                pub const m_updateID: usize = 0x69C;
                pub const m_flLastTimeStep: usize = 0x6A4;
                pub const m_flPrevAnimTime: usize = 0x6A8;
                pub const m_flNextAnimTime: usize = 0x6AC;
                pub const m_bAwaken: usize = 0x6B4;
                pub const m_bTeleported: usize = 0x6B5;
                pub const m_bIsClient: usize = 0x6B6;
                pub const m_bIsPredicted: usize = 0x6B7;
            }





            pub mod CNmFrameSnapEvent {
                pub const m_frameSnapMode: usize = 0x18;
            }





            pub mod CAnimNodePath {
                pub const m_path: usize = 0x0;
                pub const m_nCount: usize = 0x2C;
            }





            pub mod AnimNodeOutputID {
                pub const m_id: usize = 0x0;
            }





            pub mod CNmSyncTrack {
                pub const m_syncEvents: usize = 0x0;
                pub const m_nStartEventOffset: usize = 0xA8;
            }





            pub mod CSeqBoneMaskList {
                pub const m_sName: usize = 0x0;
                pub const m_nLocalBoneArray: usize = 0x10;
                pub const m_flBoneWeightArray: usize = 0x28;
                pub const m_flDefaultMorphCtrlWeight: usize = 0x40;
                pub const m_morphCtrlWeightArray: usize = 0x48;
            }





            pub mod CAnimEncodedFrames {
                pub const m_fileName: usize = 0x0;
                pub const m_nFrames: usize = 0x10;
                pub const m_nFramesPerBlock: usize = 0x14;
                pub const m_frameblockArray: usize = 0x18;
                pub const m_usageDifferences: usize = 0x30;
            }





            pub mod SampleCode {
                pub const m_subCode: usize = 0x0;
            }





            pub mod CCachedPose {
                pub const m_transforms: usize = 0x8;
                pub const m_morphWeights: usize = 0x20;
                pub const m_hSequence: usize = 0x38;
                pub const m_flCycle: usize = 0x3C;
            }





            pub mod CNmTransitionEventConditionNode__CDefinition {
                pub const m_requireRuleID: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x18;
                pub const m_nSourceStateNodeIdx: usize = 0x1C;
                pub const m_ruleCondition: usize = 0x1E;
            }






            pub mod CTaskStatusAnimTag {
            }





            pub mod CStateNodeInstanceData {
                pub const m_stateWeights: usize = 0x0;
                pub const m_vTransitionVelocityDeltaWS: usize = 0x8;
                pub const m_currentStateStartTime: usize = 0x20;
                pub const m_resetCount: usize = 0x3C;
            }





            pub mod CMotionGraphConfig {
                pub const m_paramValues: usize = 0x0;
                pub const m_flDuration: usize = 0x10;
                pub const m_nMotionIndex: usize = 0x14;
                pub const m_nSampleStart: usize = 0x18;
                pub const m_nSampleCount: usize = 0x1C;
            }





            pub mod CMotionSearchNode {
                pub const m_children: usize = 0x0;
                pub const m_quantizer: usize = 0x18;
                pub const m_sampleCodes: usize = 0x38;
                pub const m_sampleIndices: usize = 0x50;
                pub const m_selectableSamples: usize = 0x68;
            }





            pub mod CAnimActivity {
                pub const m_name: usize = 0x0;
                pub const m_nActivity: usize = 0x10;
                pub const m_nFlags: usize = 0x14;
                pub const m_nWeight: usize = 0x18;
            }





            pub mod CAnimScriptManager {
                pub const m_scriptInfo: usize = 0x10;
            }





            pub mod AnimationDecodeDebugDumpElement_t {
                pub const m_nEntityIndex: usize = 0x0;
                pub const m_modelName: usize = 0x8;
                pub const m_poseParams: usize = 0x10;
                pub const m_decodeOps: usize = 0x28;
                pub const m_internalOps: usize = 0x40;
                pub const m_decodedAnims: usize = 0x58;
            }





            pub mod CChoreoInstanceData {
                pub const m_AnimOverlay: usize = 0x0;
            }


            pub mod PulseRuntimeVarIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod ConfigIndex {
                pub const m_nGroup: usize = 0x0;
                pub const m_nConfig: usize = 0x2;
            }





            pub mod VPhysXCollisionAttributes_t {
                pub const m_nIncludeDetailLayerCount: usize = 0x0;
                pub const m_CollisionGroup: usize = 0x4;
                pub const m_InteractAs: usize = 0x8;
                pub const m_InteractWith: usize = 0x20;
                pub const m_InteractExclude: usize = 0x38;
                pub const m_DetailLayers: usize = 0x50;
                pub const m_CollisionGroupString: usize = 0x68;
                pub const m_InteractAsStrings: usize = 0x70;
                pub const m_InteractWithStrings: usize = 0x88;
                pub const m_InteractExcludeStrings: usize = 0xA0;
                pub const m_DetailLayerStrings: usize = 0xB8;
            }





            pub mod CSequenceUpdateNode {
                pub const m_hSequence: usize = 0x78;
                pub const m_duration: usize = 0x7C;
                pub const m_paramSpans: usize = 0x80;
                pub const m_tags: usize = 0x98;
            }





            pub mod CStateMachineInstanceData {
                pub const m_flTimeInState: usize = 0x0;
                pub const m_currentTransitionIndex: usize = 0x4;
                pub const m_prevStateIndex: usize = 0x10;
                pub const m_scheduledTransitionIndex: usize = 0x14;
            }





            pub mod CNmPassthroughNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CNmClipReferenceNode__CDefinition {
            }





            pub mod CNmGraphDefinition__ExternalGraphSlot_t {
                pub const m_nNodeIdx: usize = 0x0;
                pub const m_slotID: usize = 0x8;
            }


            pub mod PulseRuntimeEntrypointIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CAimCameraUpdateNode {
                pub const m_hParameterPosition: usize = 0x70;
                pub const m_hParameterOrientation: usize = 0x72;
                pub const m_hParameterPelvisOffset: usize = 0x74;
                pub const m_hParameterCameraOnly: usize = 0x76;
                pub const m_hParameterWeaponDepenetrationDistance: usize = 0x78;
                pub const m_hParameterWeaponDepenetrationDelta: usize = 0x7A;
                pub const m_hParameterCameraClearanceDistance: usize = 0x7C;
                pub const m_opFixedSettings: usize = 0x80;
            }


            pub mod PulseRuntimeDomainValueIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod LookData {
                pub const m_vLookTarget: usize = 0x0;
            }





            pub mod CSeqSeqDescFlag {
                pub const m_bLooping: usize = 0x0;
                pub const m_bSnap: usize = 0x1;
                pub const m_bAutoplay: usize = 0x2;
                pub const m_bPost: usize = 0x3;
                pub const m_bHidden: usize = 0x4;
                pub const m_bMulti: usize = 0x5;
                pub const m_bLegacyDelta: usize = 0x6;
                pub const m_bLegacyWorldspace: usize = 0x7;
                pub const m_bLegacyCyclepose: usize = 0x8;
                pub const m_bLegacyRealtime: usize = 0x9;
                pub const m_bModelDoc: usize = 0xA;
            }





            pub mod PermModelInfo_t {
                pub const m_nFlags: usize = 0x0;
                pub const m_vHullMin: usize = 0x4;
                pub const m_vHullMax: usize = 0x10;
                pub const m_vViewMin: usize = 0x1C;
                pub const m_vViewMax: usize = 0x28;
                pub const m_flMass: usize = 0x34;
                pub const m_vEyePosition: usize = 0x38;
                pub const m_flMaxEyeDeflection: usize = 0x44;
                pub const m_sSurfaceProperty: usize = 0x48;
                pub const m_keyValueText: usize = 0x50;
            }





            pub mod StanceInfo_t {
                pub const m_vPosition: usize = 0x0;
                pub const m_flDirection: usize = 0xC;
            }


            pub mod IKBoneNameAndIndex_t {
                pub const m_Name: usize = 0x0;
            }





            pub mod CPulse_Chunk {
                pub const m_Instructions: usize = 0x0;
                pub const m_Registers: usize = 0x10;
                pub const m_InstructionDebugInfos: usize = 0x20;
                pub const m_nTempVarBank: usize = 0x30;
            }





            pub mod CStanceScaleUpdateNode {
                pub const m_hParam: usize = 0x70;
            }





            pub mod CPulseBreakpointLocation {
                pub const m_NodeID: usize = 0x0;
                pub const m_SequencePoint: usize = 0x8;
                pub const m_PortName: usize = 0x18;
                pub const m_bDeferBreak: usize = 0x28;
            }


            pub mod PulseRuntimeInvokeIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CNmBoneMaskBlendNode__CDefinition {
                pub const m_nSourceMaskNodeIdx: usize = 0x10;
                pub const m_nTargetMaskNodeIdx: usize = 0x12;
                pub const m_nBlendWeightValueNodeIdx: usize = 0x14;
            }





            pub mod CNmIDEventNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x14;
                pub const m_defaultValue: usize = 0x18;
            }





            pub mod HitReactFixedSettings_t {
                pub const m_nWeightListIndex: usize = 0x0;
                pub const m_nEffectedBoneCount: usize = 0x4;
                pub const m_flMaxImpactForce: usize = 0x8;
                pub const m_flMinImpactForce: usize = 0xC;
                pub const m_flWhipImpactScale: usize = 0x10;
                pub const m_flCounterRotationScale: usize = 0x14;
                pub const m_flDistanceFadeScale: usize = 0x18;
                pub const m_flPropagationScale: usize = 0x1C;
                pub const m_flWhipDelay: usize = 0x20;
                pub const m_flSpringStrength: usize = 0x24;
                pub const m_flWhipSpringStrength: usize = 0x28;
                pub const m_flMaxAngleRadians: usize = 0x2C;
                pub const m_nHipBoneIndex: usize = 0x30;
                pub const m_flHipBoneTranslationScale: usize = 0x34;
                pub const m_flHipDipSpringStrength: usize = 0x38;
                pub const m_flHipDipImpactScale: usize = 0x3C;
                pub const m_flHipDipDelay: usize = 0x40;
            }


            pub mod CNmPoseNode__CDefinition {
            }





            pub mod CAnimTagBase {
                pub const m_name: usize = 0x18;
                pub const m_sComment: usize = 0x20;
                pub const m_group: usize = 0x28;
                pub const m_tagID: usize = 0x30;
                pub const m_bIsReferenced: usize = 0x48;
            }






            pub mod CPerParticleVecInput {
            }





            pub mod CMotionGraph {
                pub const m_paramSpans: usize = 0x10;
                pub const m_tags: usize = 0x28;
                pub const m_pRootNode: usize = 0x40;
                pub const m_nParameterCount: usize = 0x48;
                pub const m_nConfigStartIndex: usize = 0x4C;
                pub const m_nConfigCount: usize = 0x50;
                pub const m_bLoop: usize = 0x54;
            }





            pub mod CNmVectorInfoNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_desiredInfo: usize = 0x12;
            }





            pub mod AnimationSnapshot_t {
                pub const m_nEntIndex: usize = 0x110;
                pub const m_modelName: usize = 0x118;
            }


            pub mod CNmBlendTask {
            }


            pub mod CNmVectorValueNode__CDefinition {
            }





            pub mod CSeqTransition {
                pub const m_flFadeInTime: usize = 0x0;
                pub const m_flFadeOutTime: usize = 0x4;
            }


            pub mod CNmPoseTask {
            }





            pub mod CAnimGraphSettingsGroup {
            }





            pub mod CNmVirtualParameterTargetNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CAnimGraphDebugReplay {
                pub const m_animGraphFileName: usize = 0x40;
                pub const m_frameList: usize = 0x48;
                pub const m_startIndex: usize = 0x60;
                pub const m_writeIndex: usize = 0x64;
                pub const m_frameCount: usize = 0x68;
            }






            pub mod CVectorAnimParameter {
                pub const m_defaultValue: usize = 0x80;
                pub const m_bInterpolate: usize = 0x8C;
                pub const m_vectorType: usize = 0x90;
            }


            pub mod CNmCachedPoseReadTask {
            }





            pub mod CNmStateMachineNode__StateDefinition_t {
                pub const m_nStateNodeIdx: usize = 0x0;
                pub const m_nEntryConditionNodeIdx: usize = 0x2;
                pub const m_transitionDefinitions: usize = 0x8;
            }





            pub mod CStanceOverrideUpdateNode {
                pub const m_footStanceInfo: usize = 0x70;
                pub const m_pStanceSourceNode: usize = 0x88;
                pub const m_hParameter: usize = 0x98;
                pub const m_eMode: usize = 0x9C;
            }





            pub mod CNmGraphDefinition__ExternalPoseSlot_t {
                pub const m_nNodeIdx: usize = 0x0;
                pub const m_slotID: usize = 0x8;
            }





            pub mod PhysShapeMarkup_t {
                pub const m_nBodyInAggregate: usize = 0x0;
                pub const m_nShapeInBody: usize = 0x4;
                pub const m_sHitGroup: usize = 0x8;
            }





            pub mod CBlend2DInstanceData {
                pub const m_dampedValue: usize = 0x8;
                pub const m_flCycle: usize = 0x44;
                pub const m_flPrevCycle: usize = 0x48;
            }





            pub mod LookAtBone_t {
                pub const m_index: usize = 0x0;
                pub const m_weight: usize = 0x4;
            }





            pub mod CDirectPlaybackInstanceData {
                pub const m_vTargetPosition: usize = 0x0;
                pub const m_flTargetFacing: usize = 0xC;
                pub const m_flInterpEndTime: usize = 0x10;
                pub const m_weights: usize = 0x14;
                pub const m_sequences: usize = 0x24;
                pub const m_currentSequenceIndex: usize = 0x104;
                pub const m_currentSequenceData: usize = 0x108;
                pub const m_flFadeInTime: usize = 0x118;
                pub const m_flFadeOutTime: usize = 0x11C;
                pub const m_flForcedCycle: usize = 0x120;
                pub const m_bResetPending: usize = 0x130;
                pub const m_SequenceCycleZeroTime: usize = 0x138;
            }





            pub mod CNmTransitionNode__CDefinition {
                pub const m_nTargetStateNodeIdx: usize = 0x10;
                pub const m_nDurationOverrideNodeIdx: usize = 0x12;
                pub const m_timeOffsetOverrideNodeIdx: usize = 0x14;
                pub const m_startBoneMaskNodeIdx: usize = 0x16;
                pub const m_flDuration: usize = 0x18;
                pub const m_boneMaskBlendInTimePercentage: usize = 0x1C;
                pub const m_flTimeOffset: usize = 0x20;
                pub const m_transitionOptions: usize = 0x24;
                pub const m_targetSyncIDNodeIdx: usize = 0x28;
                pub const m_blendWeightEasing: usize = 0x2A;
                pub const m_rootMotionBlend: usize = 0x2B;
            }


            pub mod PulseRuntimeRegisterIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CNmFloatEaseNode__CDefinition {
                pub const m_flEaseTime: usize = 0x10;
                pub const m_flStartValue: usize = 0x14;
                pub const m_nInputValueNodeIdx: usize = 0x18;
                pub const m_easingOp: usize = 0x1A;
                pub const m_bUseStartValue: usize = 0x1B;
            }





            pub mod CAnimationGraphInstance {
                pub const m_bTagDispatchDirty: usize = 0x329;
            }





            pub mod CAnimEncodeDifference {
                pub const m_boneArray: usize = 0x0;
                pub const m_morphArray: usize = 0x18;
                pub const m_userArray: usize = 0x30;
                pub const m_bHasRotationBitArray: usize = 0x48;
                pub const m_bHasMovementBitArray: usize = 0x60;
                pub const m_bHasMorphBitArray: usize = 0x78;
                pub const m_bHasUserBitArray: usize = 0x90;
            }





            pub mod CRootUpdateNode {
            }





            pub mod CNmTargetOffsetNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_bIsBoneSpaceOffset: usize = 0x12;
                pub const m_rotationOffset: usize = 0x20;
                pub const m_translationOffset: usize = 0x30;
            }





            pub mod MotionMatchingInstanceData {
                pub const m_currentSelection: usize = 0x2C;
                pub const m_previousSelection: usize = 0x84;
            }





            pub mod CMotionGraphUpdateNode {
                pub const m_pMotionGraph: usize = 0x58;
            }





            pub mod CNmFloatAngleMathNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_operation: usize = 0x12;
            }


            pub mod PulseCursorID_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CAnimParamHandle {
                pub const m_type: usize = 0x0;
                pub const m_index: usize = 0x1;
            }





            pub mod WeightList {
                pub const m_name: usize = 0x0;
                pub const m_weights: usize = 0x8;
            }





            pub mod MotionIndex {
                pub const m_nGroup: usize = 0x0;
                pub const m_nMotion: usize = 0x2;
            }





            pub mod FollowAttachmentSettings_t {
                pub const m_attachment: usize = 0x0;
                pub const m_boneIndex: usize = 0x80;
                pub const m_attachmentHandle: usize = 0x84;
                pub const m_bMatchTranslation: usize = 0x85;
                pub const m_bMatchRotation: usize = 0x86;
            }





            pub mod CNmReferencedGraphNode__CDefinition {
                pub const m_nReferencedGraphIdx: usize = 0x10;
                pub const m_nFallbackNodeIdx: usize = 0x12;
            }





            pub mod AnimNodeID {
                pub const m_id: usize = 0x0;
            }





            pub mod CNmClipSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_conditionNodeIndices: usize = 0x28;
            }





            pub mod CLookComponentUpdater {
                pub const m_hLookHeading: usize = 0x34;
                pub const m_hLookHeadingNormalized: usize = 0x36;
                pub const m_hLookHeadingVelocity: usize = 0x38;
                pub const m_hLookPitch: usize = 0x3A;
                pub const m_hLookDistance: usize = 0x3C;
                pub const m_hLookDirection: usize = 0x3E;
                pub const m_hLookTarget: usize = 0x40;
                pub const m_hLookTargetWorldSpace: usize = 0x42;
                pub const m_bNetworkLookTarget: usize = 0x44;
            }





            pub mod CNmIsExternalPoseSetNode__CDefinition {
                pub const m_nExternalPoseNodeIdx: usize = 0x10;
            }






            pub mod CAnimGraphNetworkSettings {
                pub const m_bNetworkingEnabled: usize = 0x20;
            }





            pub mod CSingleFrameUpdateNode {
                pub const m_actions: usize = 0x58;
                pub const m_hPoseCacheHandle: usize = 0x70;
                pub const m_hSequence: usize = 0x74;
                pub const m_flCycle: usize = 0x78;
            }





            pub mod CNmChainLookatNode__CDefinition {
                pub const m_endEffectorBoneID: usize = 0x18;
                pub const m_endEffectorForwardAxis: usize = 0x20;
                pub const m_endEffectorOffset: usize = 0x2C;
                pub const m_nLookatTargetNodeIdx: usize = 0x38;
                pub const m_nEnabledNodeIdx: usize = 0x3A;
                pub const m_flBlendTimeSeconds: usize = 0x3C;
                pub const m_chainWeights: usize = 0x40;
                pub const m_nChainLength: usize = 0x70;
                pub const m_bIsTargetInWorldSpace: usize = 0x71;
            }





            pub mod CNmFollowBoneNode__CDefinition {
                pub const m_bone: usize = 0x18;
                pub const m_followTargetBone: usize = 0x20;
                pub const m_nEnabledNodeIdx: usize = 0x28;
                pub const m_mode: usize = 0x2A;
            }





            pub mod CBlockSelectionMetricEvaluator {
            }





            pub mod MovementData {
                pub const m_goalWayPointPos: usize = 0x0;
                pub const m_vMoveDir: usize = 0xC;
                pub const m_vAcceleration: usize = 0x20;
                pub const m_flCurrentMoveSpeed: usize = 0x34;
                pub const m_flTargetMoveSpeed: usize = 0x40;
                pub const m_flGoalDistance: usize = 0x4C;
                pub const m_flBoundaryRadius: usize = 0x58;
                pub const m_bGoalChanged: usize = 0x64;
                pub const m_bHasPath: usize = 0x68;
                pub const m_flFacingHeading: usize = 0x74;
                pub const m_vManualFacingDirection: usize = 0x80;
                pub const m_vManualFacingTarget: usize = 0x8C;
                pub const m_nFacingMode: usize = 0x98;
                pub const m_bForceFacing: usize = 0xA4;
                pub const m_nActiveMotorIndex: usize = 0xB0;
                pub const m_bOnGround: usize = 0xBC;
                pub const m_vFacingPosition: usize = 0xC8;
                pub const m_vPrevFacingPosition: usize = 0xDC;
            }





            pub mod CRemapValueComponentUpdater {
                pub const m_items: usize = 0x30;
            }





            pub mod CModelConfigList {
                pub const m_bHideMaterialGroupInTools: usize = 0x0;
                pub const m_bHideRenderColorInTools: usize = 0x1;
                pub const m_Configs: usize = 0x8;
            }





            pub mod CSeqAutoLayerFlag {
                pub const m_bPost: usize = 0x0;
                pub const m_bSpline: usize = 0x1;
                pub const m_bXFade: usize = 0x2;
                pub const m_bNoBlend: usize = 0x3;
                pub const m_bLocal: usize = 0x4;
                pub const m_bPose: usize = 0x5;
                pub const m_bFetchFrame: usize = 0x6;
                pub const m_bSubtract: usize = 0x7;
            }





            pub mod AnimStateID {
                pub const m_id: usize = 0x0;
            }





            pub mod CNmIDEventConditionNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x14;
                pub const m_eventIDs: usize = 0x18;
            }





            pub mod ModelBoneFlexDriver_t {
                pub const m_boneName: usize = 0x0;
                pub const m_boneNameToken: usize = 0x8;
                pub const m_controls: usize = 0x10;
            }





            pub mod CMorphData {
                pub const m_name: usize = 0x0;
                pub const m_morphRectDatas: usize = 0x8;
            }





            pub mod CFootPinningUpdateNode {
                pub const m_poseOpFixedData: usize = 0x78;
                pub const m_eTimingSource: usize = 0xA8;
                pub const m_params: usize = 0xB0;
                pub const m_bResetChild: usize = 0xC8;
            }





            pub mod CSeqPoseSetting {
                pub const m_sPoseParameter: usize = 0x0;
                pub const m_sAttachment: usize = 0x10;
                pub const m_sReferenceSequence: usize = 0x20;
                pub const m_flValue: usize = 0x30;
                pub const m_bX: usize = 0x34;
                pub const m_bY: usize = 0x35;
                pub const m_bZ: usize = 0x36;
                pub const m_eType: usize = 0x38;
            }





            pub mod PulseGraphExecutionHistoryCursorDesc_t {
                pub const vecAncestorCursorIDs: usize = 0x0;
                pub const nSpawnNodeID: usize = 0x18;
                pub const nRetiredAtNodeID: usize = 0x1C;
                pub const flLastReferenced: usize = 0x20;
                pub const nLastValidEntryIdx: usize = 0x24;
                pub const bWasAnObservableComputation: usize = 0x28;
            }





            pub mod CNmVirtualParameterFloatNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CAttachment {
                pub const m_name: usize = 0x0;
                pub const m_influenceNames: usize = 0x8;
                pub const m_vInfluenceRotations: usize = 0x20;
                pub const m_vInfluenceOffsets: usize = 0x50;
                pub const m_influenceWeights: usize = 0x74;
                pub const m_bInfluenceRootTransform: usize = 0x80;
                pub const m_nInfluences: usize = 0x83;
                pub const m_bIgnoreRotation: usize = 0x84;
            }





            pub mod CSequenceUpdateNodeBase {
                pub const m_playbackSpeed: usize = 0x6C;
                pub const m_bLoop: usize = 0x70;
            }





            pub mod CDrawCullingData {
                pub const m_ConeAxis: usize = 0x0;
                pub const m_ConeCutoff: usize = 0x3;
            }





            pub mod VPhysXJoint_t {
                pub const m_nType: usize = 0x0;
                pub const m_nBody1: usize = 0x2;
                pub const m_nBody2: usize = 0x4;
                pub const m_nFlags: usize = 0x6;
                pub const m_Frame1: usize = 0x10;
                pub const m_Frame2: usize = 0x30;
                pub const m_bEnableCollision: usize = 0x50;
                pub const m_bIsLinearConstraintDisabled: usize = 0x51;
                pub const m_bIsAngularConstraintDisabled: usize = 0x52;
                pub const m_bEnableLinearLimit: usize = 0x53;
                pub const m_LinearLimit: usize = 0x54;
                pub const m_bEnableLinearMotor: usize = 0x5C;
                pub const m_vLinearTargetVelocity: usize = 0x60;
                pub const m_flMaxForce: usize = 0x6C;
                pub const m_bEnableSwingLimit: usize = 0x70;
                pub const m_SwingLimit: usize = 0x74;
                pub const m_bEnableTwistLimit: usize = 0x7C;
                pub const m_TwistLimit: usize = 0x80;
                pub const m_bEnableAngularMotor: usize = 0x88;
                pub const m_vAngularTargetVelocity: usize = 0x8C;
                pub const m_flMaxTorque: usize = 0x98;
                pub const m_flLinearFrequency: usize = 0x9C;
                pub const m_flLinearDampingRatio: usize = 0xA0;
                pub const m_flAngularFrequency: usize = 0xA4;
                pub const m_flAngularDampingRatio: usize = 0xA8;
                pub const m_flFriction: usize = 0xAC;
                pub const m_flElasticity: usize = 0xB0;
                pub const m_flElasticDamping: usize = 0xB4;
                pub const m_flPlasticity: usize = 0xB8;
                pub const m_Tag: usize = 0xC0;
            }





            pub mod CStateNodeTransitionData {
                pub const m_curve: usize = 0x0;
                pub const m_blendDuration: usize = 0x8;
                pub const m_resetCycleValue: usize = 0x10;
                pub const m_bReset: usize = 0x0;
                pub const m_resetCycleOption: usize = 0x0;
            }





            pub mod CTimeRemainingMetricEvaluator {
                pub const m_bMatchByTimeRemaining: usize = 0x50;
                pub const m_flMaxTimeRemaining: usize = 0x54;
                pub const m_bFilterByTimeRemaining: usize = 0x58;
                pub const m_flMinTimeRemaining: usize = 0x5C;
            }





            pub mod CParticleInput {
            }


            pub mod PulseRuntimeTempVarIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CModelConfigElement {
                pub const m_ElementName: usize = 0x8;
                pub const m_NestedElements: usize = 0x10;
            }





            pub mod CNmControlParameterVectorNode__CDefinition {
            }





            pub mod FootFixedSettings {
                pub const m_traceSettings: usize = 0x0;
                pub const m_vFootBaseBindPosePositionMS: usize = 0x10;
                pub const m_flFootBaseLength: usize = 0x20;
                pub const m_flMaxRotationLeft: usize = 0x24;
                pub const m_flMaxRotationRight: usize = 0x28;
                pub const m_footstepLandedTagIndex: usize = 0x2C;
                pub const m_bEnableTracing: usize = 0x30;
                pub const m_flTraceAngleBlend: usize = 0x34;
                pub const m_nDisableTagIndex: usize = 0x38;
                pub const m_nFootIndex: usize = 0x3C;
            }





            pub mod CNmBoneMaskSwitchNode__CDefinition {
                pub const m_nSwitchValueNodeIdx: usize = 0x10;
                pub const m_nTrueValueNodeIdx: usize = 0x12;
                pub const m_nFalseValueNodeIdx: usize = 0x14;
                pub const m_flBlendTimeSeconds: usize = 0x18;
                pub const m_bSwitchDynamically: usize = 0x1C;
            }





            pub mod CModelConfig {
                pub const m_ConfigName: usize = 0x0;
                pub const m_Elements: usize = 0x8;
                pub const m_bTopLevel: usize = 0x20;
                pub const m_bActiveInEditorByDefault: usize = 0x21;
            }





            pub mod AnimComponentID {
                pub const m_id: usize = 0x0;
            }





            pub mod VPhysXAggregateData_t {
                pub const m_nFlags: usize = 0x0;
                pub const m_nRefCounter: usize = 0x2;
                pub const m_bCompoundsPacked: usize = 0x4;
                pub const m_bonesHash: usize = 0x8;
                pub const m_boneNames: usize = 0x20;
                pub const m_indexNames: usize = 0x38;
                pub const m_indexHash: usize = 0x50;
                pub const m_bindPose: usize = 0x68;
                pub const m_parts: usize = 0x80;
                pub const m_shapeMarkups: usize = 0x98;
                pub const m_constraints2: usize = 0xB0;
                pub const m_joints: usize = 0xC8;
                pub const m_pFeModel: usize = 0xE0;
                pub const m_boneParents: usize = 0xE8;
                pub const m_surfacePropertyHashes: usize = 0x100;
                pub const m_collisionAttributes: usize = 0x118;
                pub const m_debugPartNames: usize = 0x130;
                pub const m_embeddedKeyvalues: usize = 0x148;
            }





            pub mod CNmGraphDefinition {
                pub const m_variationID: usize = 0x0;
                pub const m_skeleton: usize = 0x8;
                pub const m_supportedSecondarySkeletons: usize = 0x10;
                pub const m_pUserData: usize = 0x28;
                pub const m_persistentNodeIndices: usize = 0x30;
                pub const m_nRootNodeIdx: usize = 0x48;
                pub const m_controlParameterIDs: usize = 0x50;
                pub const m_virtualParameterIDs: usize = 0x68;
                pub const m_virtualParameterNodeIndices: usize = 0x80;
                pub const m_referencedGraphSlots: usize = 0x98;
                pub const m_externalGraphSlots: usize = 0xB0;
                pub const m_externalPoseSlots: usize = 0xC8;
                pub const m_nodePaths: usize = 0x150;
                pub const m_resources: usize = 0x168;
            }





            pub mod CNmSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_conditionNodeIndices: usize = 0x28;
            }





            pub mod CAnimDemoCaptureSettings {
                pub const m_vecErrorRangeSplineRotation: usize = 0x0;
                pub const m_vecErrorRangeSplineTranslation: usize = 0x8;
                pub const m_vecErrorRangeSplineScale: usize = 0x10;
                pub const m_flIkRotation_MaxSplineError: usize = 0x18;
                pub const m_flIkTranslation_MaxSplineError: usize = 0x1C;
                pub const m_vecErrorRangeQuantizationRotation: usize = 0x20;
                pub const m_vecErrorRangeQuantizationTranslation: usize = 0x28;
                pub const m_vecErrorRangeQuantizationScale: usize = 0x30;
                pub const m_flIkRotation_MaxQuantizationError: usize = 0x38;
                pub const m_flIkTranslation_MaxQuantizationError: usize = 0x3C;
                pub const m_baseSequence: usize = 0x40;
                pub const m_nBaseSequenceFrame: usize = 0x48;
                pub const m_boneSelectionMode: usize = 0x4C;
                pub const m_bones: usize = 0x50;
                pub const m_ikChains: usize = 0x68;
            }





            pub mod IKDemoCaptureSettings_t {
                pub const m_parentBoneName: usize = 0x0;
                pub const m_eMode: usize = 0x8;
                pub const m_ikChainName: usize = 0x10;
                pub const m_oneBoneStart: usize = 0x18;
                pub const m_oneBoneEnd: usize = 0x20;
            }





            pub mod CSeqMultiFetchFlag {
                pub const m_bRealtime: usize = 0x0;
                pub const m_bCylepose: usize = 0x1;
                pub const m_b0D: usize = 0x2;
                pub const m_b1D: usize = 0x3;
                pub const m_b2D: usize = 0x4;
                pub const m_b2D_TRI: usize = 0x5;
            }


            pub mod PulseRegisterMap_t {
                pub const m_Inparams: usize = 0x0;
                pub const m_InparamsWhichCanBeMoved: usize = 0x10;
                pub const m_Outparams: usize = 0x20;
            }





            pub mod VPhysXRange_t {
                pub const m_flMin: usize = 0x0;
                pub const m_flMax: usize = 0x4;
            }





            pub mod CStopAtGoalUpdateNode {
                pub const m_flOuterRadius: usize = 0x74;
                pub const m_flInnerRadius: usize = 0x78;
                pub const m_flMaxScale: usize = 0x7C;
                pub const m_flMinScale: usize = 0x80;
                pub const m_damping: usize = 0x88;
            }





            pub mod CNmIDEventPercentageThroughNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x14;
                pub const m_eventID: usize = 0x18;
            }





            pub mod CAnimBoneDifference {
                pub const m_name: usize = 0x0;
                pub const m_parent: usize = 0x10;
                pub const m_posError: usize = 0x20;
                pub const m_bHasRotation: usize = 0x2C;
                pub const m_bHasMovement: usize = 0x2D;
            }





            pub mod CNmCachedBoolNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_mode: usize = 0x14;
            }





            pub mod CAnimCycle {
            }





            pub mod CActionComponentUpdater {
                pub const m_actions: usize = 0x30;
            }





            pub mod CDirectionalBlendInstanceData {
                pub const m_dampedValue: usize = 0x0;
                pub const m_flCycle: usize = 0x14;
                pub const m_flPrevCycle: usize = 0x18;
                pub const m_flPlaybackRate: usize = 0x1C;
                pub const m_flCycleZeroTime: usize = 0x28;
                pub const m_resetCycleValue: usize = 0x34;
                pub const m_resetCount: usize = 0x40;
            }





            pub mod CDampedPathAnimMotorUpdater {
                pub const m_flAnticipationTime: usize = 0x2C;
                pub const m_flMinSpeedScale: usize = 0x30;
                pub const m_hAnticipationPosParam: usize = 0x34;
                pub const m_hAnticipationHeadingParam: usize = 0x36;
                pub const m_flSpringConstant: usize = 0x38;
                pub const m_flMinSpringTension: usize = 0x3C;
                pub const m_flMaxSpringTension: usize = 0x40;
            }





            pub mod CNmCachedFloatNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_mode: usize = 0x14;
            }





            pub mod CNmFloatSwitchNode__CDefinition {
                pub const m_nSwitchValueNodeIdx: usize = 0x10;
                pub const m_nTrueValueNodeIdx: usize = 0x12;
                pub const m_nFalseValueNodeIdx: usize = 0x14;
                pub const m_flFalseValue: usize = 0x18;
                pub const m_flTrueValue: usize = 0x1C;
            }





            pub mod CModelConfigElement_SetMaterialGroupOnAttachedModels {
                pub const m_MaterialGroupName: usize = 0x48;
            }





            pub mod CNmFloatChannelData {
                pub const m_skeleton: usize = 0x0;
                pub const m_setID: usize = 0x8;
                pub const m_channelSettings: usize = 0x10;
                pub const m_compressedData: usize = 0x28;
                pub const m_compressedOffsets: usize = 0x40;
            }





            pub mod CNmEntityAttributeEventBase {
                pub const m_target: usize = 0x18;
                pub const m_attributeName: usize = 0x20;
            }





            pub mod CNmVirtualParameterBoneMaskNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod SequenceData {
                pub const m_hSequence: usize = 0x0;
                pub const m_cycle: usize = 0x4;
            }





            pub mod CPathHelperUpdateNode {
                pub const m_flStoppingRadius: usize = 0x70;
                pub const m_flStoppingSpeedScale: usize = 0x74;
            }





            pub mod MaterialGroup_t {
                pub const m_name: usize = 0x0;
                pub const m_materials: usize = 0x8;
            }





            pub mod CMorphBundleData {
                pub const m_flULeftSrc: usize = 0x0;
                pub const m_flVTopSrc: usize = 0x4;
                pub const m_offsets: usize = 0x8;
                pub const m_ranges: usize = 0x20;
            }





            pub mod CModelConfigElement_UserPick {
                pub const m_Choices: usize = 0x48;
            }





            pub mod CSolveIKTargetHandle_t {
                pub const m_positionHandle: usize = 0x0;
                pub const m_orientationHandle: usize = 0x2;
            }





            pub mod CFootAdjustmentUpdateNode {
                pub const m_clips: usize = 0x78;
                pub const m_hBasePoseCacheHandle: usize = 0x90;
                pub const m_facingTarget: usize = 0x94;
                pub const m_flTurnTimeMin: usize = 0x98;
                pub const m_flTurnTimeMax: usize = 0x9C;
                pub const m_flStepHeightMax: usize = 0xA0;
                pub const m_flStepHeightMaxAngle: usize = 0xA4;
                pub const m_bResetChild: usize = 0xA8;
                pub const m_bAnimationDriven: usize = 0xA9;
            }





            pub mod CChoreoUpdateNode {
            }





            pub mod CAimConstraint {
                pub const m_qAimOffset: usize = 0x60;
                pub const m_nUpType: usize = 0x70;
            }





            pub mod CMaterialDrawDescriptor__RigidMeshPart_t {
                pub const m_nRigidBLASIndex: usize = 0x0;
                pub const m_nBoneIndex: usize = 0x2;
                pub const m_nStartIndexOffset: usize = 0x4;
                pub const m_nPrimitiveCount: usize = 0x8;
            }






            pub mod CFootFallAnimTag {
                pub const m_foot: usize = 0x58;
            }





            pub mod CMaterialDrawDescriptor {
                pub const m_flUvDensity: usize = 0x0;
                pub const m_vTintColor: usize = 0x4;
                pub const m_flAlpha: usize = 0x10;
                pub const m_nNumMeshlets: usize = 0x18;
                pub const m_nFirstMeshlet: usize = 0x20;
                pub const m_nAppliedIndexOffset: usize = 0x24;
                pub const m_nEmissivePrimitiveCount: usize = 0x28;
                pub const m_nDepthVertexBufferIndex: usize = 0x2C;
                pub const m_nMeshletPackedIVBIndex: usize = 0x2D;
                pub const m_rigidMeshParts: usize = 0x30;
                pub const m_rootBvhNodes: usize = 0x40;
                pub const m_nPrimitiveType: usize = 0x50;
                pub const m_nBaseVertex: usize = 0x54;
                pub const m_nVertexCount: usize = 0x58;
                pub const m_nStartIndex: usize = 0x5C;
                pub const m_nIndexCount: usize = 0x60;
                pub const m_indexBuffer: usize = 0xC8;
                pub const m_meshletPackedIVB: usize = 0xE8;
                pub const m_material: usize = 0x118;
            }





            pub mod CNmSkeleton {
                pub const m_ID: usize = 0x0;
                pub const m_boneIDs: usize = 0x8;
                pub const m_parentIndices: usize = 0x18;
                pub const m_parentSpaceReferencePose: usize = 0x30;
                pub const m_modelSpaceReferencePose: usize = 0x48;
                pub const m_numBonesToSampleAtLowLOD: usize = 0x60;
                pub const m_bIsPropSkeleton: usize = 0x64;
                pub const m_maskDefinitions: usize = 0x88;
                pub const m_secondarySkeletons: usize = 0xA8;
                pub const m_floatChannelSets: usize = 0xB8;
                pub const m_contactConfigs: usize = 0xC8;
                pub const m_gameplayRelevantBoneIndices: usize = 0xE0;
                pub const m_nSpecialDependencyHash: usize = 0xF8;
            }





            pub mod CStepsRemainingMetricEvaluator {
                pub const m_footIndices: usize = 0x50;
                pub const m_flMinStepsRemaining: usize = 0x68;
            }





            pub mod CNmVelocityBlendNode__CDefinition {
            }


            pub mod CNmZeroPoseTask {
            }





            pub mod CNmClothEvent {
                pub const m_type: usize = 0x18;
                pub const m_flStiffness: usize = 0x1C;
                pub const m_flSpeedIn: usize = 0x20;
                pub const m_flSpeedOut: usize = 0x24;
                pub const m_flLengthSeconds: usize = 0x28;
                pub const m_vertexSetName: usize = 0x30;
                pub const m_effectName: usize = 0x38;
            }







            pub mod CBodyGroupSetting {
                pub const m_BodyGroupName: usize = 0x0;
                pub const m_nBodyGroupOption: usize = 0x8;
            }





            pub mod CVectorQuantizer {
                pub const m_centroidVectors: usize = 0x0;
                pub const m_nCentroids: usize = 0x18;
                pub const m_nDimensions: usize = 0x1C;
            }





            pub mod ParticleNamedValueConfiguration_t {
                pub const m_ConfigName: usize = 0x0;
                pub const m_ConfigValue: usize = 0x8;
                pub const m_BoundValuePath: usize = 0x18;
                pub const m_iAttachType: usize = 0x20;
                pub const m_strEntityScope: usize = 0x28;
                pub const m_strAttachmentName: usize = 0x30;
            }





            pub mod CNmVectorCreateNode__CDefinition {
                pub const m_inputVectorValueNodeIdx: usize = 0x10;
                pub const m_inputValueXNodeIdx: usize = 0x12;
                pub const m_inputValueYNodeIdx: usize = 0x14;
                pub const m_inputValueZNodeIdx: usize = 0x16;
            }






            pub mod CParticleVecInput {
                pub const m_nType: usize = 0x10;
                pub const m_vLiteralValue: usize = 0x14;
                pub const m_LiteralColor: usize = 0x20;
                pub const m_NamedValue: usize = 0x28;
                pub const m_bFollowNamedValue: usize = 0x68;
                pub const m_nVectorAttribute: usize = 0x6C;
                pub const m_vVectorAttributeScale: usize = 0x70;
                pub const m_nControlPoint: usize = 0x7C;
                pub const m_nDeltaControlPoint: usize = 0x80;
                pub const m_vCPValueScale: usize = 0x84;
                pub const m_vCPRelativePosition: usize = 0x90;
                pub const m_vCPRelativeDir: usize = 0x9C;
                pub const m_FloatComponentX: usize = 0xA8;
                pub const m_FloatComponentY: usize = 0x220;
                pub const m_FloatComponentZ: usize = 0x398;
                pub const m_FloatInterp: usize = 0x510;
                pub const m_flInterpInput0: usize = 0x688;
                pub const m_flInterpInput1: usize = 0x68C;
                pub const m_vInterpOutput0: usize = 0x690;
                pub const m_vInterpOutput1: usize = 0x69C;
                pub const m_Gradient: usize = 0x6A8;
                pub const m_vRandomMin: usize = 0x6C0;
                pub const m_vRandomMax: usize = 0x6CC;
            }





            pub mod CNmStateNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
                pub const m_entryEvents: usize = 0x18;
                pub const m_executeEvents: usize = 0x38;
                pub const m_exitEvents: usize = 0x58;
                pub const m_timedRemainingEvents: usize = 0x78;
                pub const m_timedElapsedEvents: usize = 0x90;
                pub const m_nLayerWeightNodeIdx: usize = 0xA8;
                pub const m_nLayerRootMotionWeightNodeIdx: usize = 0xAA;
                pub const m_nLayerBoneMaskNodeIdx: usize = 0xAC;
                pub const m_bIsOffState: usize = 0xAE;
                pub const m_bUseActualElapsedTimeInStateForTimedEvents: usize = 0xAF;
            }





            pub mod CNmBoneMaskSelectorNode__CDefinition {
                pub const m_defaultMaskNodeIdx: usize = 0x10;
                pub const m_parameterValueNodeIdx: usize = 0x12;
                pub const m_bSwitchDynamically: usize = 0x14;
                pub const m_maskNodeIndices: usize = 0x18;
                pub const m_parameterValues: usize = 0x30;
                pub const m_flBlendTimeSeconds: usize = 0x70;
            }





            pub mod CNmVirtualParameterVectorNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CFootCycleMetricEvaluator {
                pub const m_footIndices: usize = 0x50;
            }





            pub mod CNmConstIDNode__CDefinition {
                pub const m_value: usize = 0x10;
            }





            pub mod CHitBox {
                pub const m_name: usize = 0x0;
                pub const m_sSurfaceProperty: usize = 0x8;
                pub const m_sBoneName: usize = 0x10;
                pub const m_vMinBounds: usize = 0x18;
                pub const m_vMaxBounds: usize = 0x24;
                pub const m_flShapeRadius: usize = 0x30;
                pub const m_nBoneNameHash: usize = 0x34;
                pub const m_nGroupId: usize = 0x38;
                pub const m_nShapeType: usize = 0x3C;
                pub const m_bTranslationOnly: usize = 0x3D;
                pub const m_CRC: usize = 0x40;
                pub const m_cRenderColor: usize = 0x44;
                pub const m_nHitBoxIndex: usize = 0x48;
            }





            pub mod CNmParameterizedSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_optionWeights: usize = 0x28;
                pub const m_parameterNodeIdx: usize = 0x38;
                pub const m_bIgnoreInvalidOptions: usize = 0x3A;
                pub const m_bHasWeightsSet: usize = 0x3B;
            }





            pub mod ModelSkeletonData_t {
                pub const m_boneName: usize = 0x0;
                pub const m_nParent: usize = 0x18;
                pub const m_boneSphere: usize = 0x30;
                pub const m_nFlag: usize = 0x48;
                pub const m_bonePosParent: usize = 0x60;
                pub const m_boneRotParent: usize = 0x78;
                pub const m_boneScaleParent: usize = 0x90;
            }





            pub mod CNmEvent {
                pub const m_flStartTime: usize = 0x8;
                pub const m_flDuration: usize = 0xC;
                pub const m_syncID: usize = 0x10;
            }





            pub mod NmCompressionSettings_t__QuantizationRange_t {
                pub const m_flRangeStart: usize = 0x0;
                pub const m_flRangeLength: usize = 0x4;
            }


            pub mod CNmBlendTaskBase {
            }





            pub mod TagSpan_t {
                pub const m_tagIndex: usize = 0x0;
                pub const m_startCycle: usize = 0x4;
                pub const m_endCycle: usize = 0x8;
            }





            pub mod CNmConstTargetNode__CDefinition {
                pub const m_value: usize = 0x10;
            }





            pub mod CRemapValueUpdateItem {
                pub const m_hParamIn: usize = 0x0;
                pub const m_hParamOut: usize = 0x2;
                pub const m_flMinInputValue: usize = 0x4;
                pub const m_flMaxInputValue: usize = 0x8;
                pub const m_flMinOutputValue: usize = 0xC;
                pub const m_flMaxOutputValue: usize = 0x10;
            }





            pub mod PermModelDataAnimatedMaterialAttribute_t {
                pub const m_AttributeName: usize = 0x0;
                pub const m_nNumChannels: usize = 0x8;
            }





            pub mod CMotionDataSet {
                pub const m_groups: usize = 0x0;
                pub const m_nDimensionCount: usize = 0x18;
            }


            pub mod ParticleAttributeIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CProductQuantizer {
                pub const m_subQuantizers: usize = 0x0;
                pub const m_nDimensions: usize = 0x18;
            }





            pub mod CChoiceUpdateNode {
                pub const m_children: usize = 0x60;
                pub const m_weights: usize = 0x78;
                pub const m_blendTimes: usize = 0x90;
                pub const m_choiceMethod: usize = 0xA8;
                pub const m_choiceChangeMethod: usize = 0xAC;
                pub const m_blendMethod: usize = 0xB0;
                pub const m_blendTime: usize = 0xB4;
                pub const m_bCrossFade: usize = 0xB8;
                pub const m_bResetChosen: usize = 0xB9;
                pub const m_bDontResetSameSelection: usize = 0xBA;
            }





            pub mod SkeletonAnimCapture_t__Bone_t {
                pub const m_Name: usize = 0x0;
                pub const m_BindPose: usize = 0x10;
                pub const m_nParent: usize = 0x30;
            }





            pub mod CExpressionActionUpdater {
                pub const m_hParam: usize = 0x18;
                pub const m_eParamType: usize = 0x1A;
                pub const m_hScript: usize = 0x1C;
            }





            pub mod CNmFloatMathNode__CDefinition {
                pub const m_nInputValueNodeIdxA: usize = 0x10;
                pub const m_nInputValueNodeIdxB: usize = 0x12;
                pub const m_bReturnAbsoluteResult: usize = 0x14;
                pub const m_bReturnNegatedResult: usize = 0x15;
                pub const m_operator: usize = 0x16;
                pub const m_flValueB: usize = 0x18;
            }





            pub mod CAnimationGraphVisualizerLine {
                pub const m_vWsPositionStart: usize = 0x40;
                pub const m_vWsPositionEnd: usize = 0x50;
                pub const m_Color: usize = 0x60;
            }





            pub mod CCycleControlUpdateNode {
                pub const m_valueSource: usize = 0x70;
                pub const m_paramIndex: usize = 0x74;
                pub const m_bLockWhenWaning: usize = 0x76;
            }





            pub mod CNmTargetInfoNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_infoType: usize = 0x14;
                pub const m_bIsWorldSpaceTarget: usize = 0x18;
            }





            pub mod CDampedValueComponentUpdater {
                pub const m_items: usize = 0x30;
            }





            pub mod CBaseConstraint {
                pub const m_name: usize = 0x20;
                pub const m_vUpVector: usize = 0x28;
                pub const m_slaves: usize = 0x38;
                pub const m_targets: usize = 0x48;
            }





            pub mod CNmControlParameterFloatNode__CDefinition {
            }





            pub mod BlendItem_t {
                pub const m_tags: usize = 0x0;
                pub const m_pChild: usize = 0x18;
                pub const m_hSequence: usize = 0x28;
                pub const m_vPos: usize = 0x2C;
                pub const m_flDuration: usize = 0x34;
                pub const m_bUseCustomDuration: usize = 0x38;
            }





            pub mod DampedPathMotorInstanceData_t {
                pub const m_vVelocity: usize = 0x0;
                pub const m_vAcceleration: usize = 0xC;
                pub const m_bStopping: usize = 0x24;
            }





            pub mod CNmIsExternalGraphSlotFilledNode__CDefinition {
                pub const m_nExternalGraphNodeIdx: usize = 0x10;
            }


            pub mod CNewParticleEffect {
                pub const m_pNext: usize = 0x10;
                pub const m_pPrev: usize = 0x18;
                pub const m_pParticles: usize = 0x20;
                pub const m_pDebugName: usize = 0x28;
                pub const m_bDontRemove: usize = 0x0;
                pub const m_bRemove: usize = 0x0;
                pub const m_bNeedsBBoxUpdate: usize = 0x0;
                pub const m_bIsFirstFrame: usize = 0x0;
                pub const m_bAutoUpdateBBox: usize = 0x0;
                pub const m_bAllocated: usize = 0x0;
                pub const m_bSimulate: usize = 0x0;
                pub const m_bShouldPerformCullCheck: usize = 0x0;
                pub const m_bForceNoDraw: usize = 0x0;
                pub const m_bSuppressScreenSpaceEffect: usize = 0x0;
                pub const m_bShouldSave: usize = 0x0;
                pub const m_bShouldSimulateDuringGamePaused: usize = 0x0;
                pub const m_bShouldCheckFoW: usize = 0x0;
                pub const m_bIsAsyncCreate: usize = 0x0;
                pub const m_bFreezeTransitionActive: usize = 0x0;
                pub const m_bFreezeTargetState: usize = 0x0;
                pub const m_bCanFreeze: usize = 0x0;
                pub const m_vSortOrigin: usize = 0x40;
                pub const m_flScale: usize = 0x4C;
                pub const m_hOwner: usize = 0x50;
                pub const m_pOwningParticleProperty: usize = 0x58;
                pub const m_flFreezeTransitionStart: usize = 0x70;
                pub const m_flFreezeTransitionDuration: usize = 0x74;
                pub const m_flFreezeTransitionOverride: usize = 0x78;
                pub const m_LastMin: usize = 0x7C;
                pub const m_LastMax: usize = 0x88;
                pub const m_nSplitScreenUser: usize = 0x94;
                pub const m_vecAggregationCenter: usize = 0x98;
                pub const m_RefCount: usize = 0xD0;
            }





            pub mod CNmClipNode__CDefinition {
                pub const m_nPlayInReverseValueNodeIdx: usize = 0x10;
                pub const m_bSampleRootMotion: usize = 0x12;
                pub const m_bAllowLooping: usize = 0x13;
                pub const m_nDataSlotIdx: usize = 0x14;
                pub const m_nResetTimeValueNodeIdx: usize = 0x16;
                pub const m_graphEvents: usize = 0x18;
                pub const m_flSpeedMultiplier: usize = 0x40;
                pub const m_nStartSyncEventOffset: usize = 0x44;
            }





            pub mod CNmMaterialAttributeEvent {
                pub const m_target: usize = 0x18;
                pub const m_attributeName: usize = 0x20;
                pub const m_attributeNameToken: usize = 0x28;
                pub const m_x: usize = 0x30;
                pub const m_y: usize = 0x70;
                pub const m_z: usize = 0xB0;
                pub const m_w: usize = 0xF0;
            }





            pub mod TagStatus {
                pub const m_TagStatus: usize = 0x0;
                pub const m_flTagStartAnimTime: usize = 0x4;
            }





            pub mod CNmBlend1DNode__CDefinition {
                pub const m_parameterization: usize = 0x30;
            }





            pub mod CConcreteAnimParameter {
                pub const m_previewButton: usize = 0x70;
                pub const m_eNetworkSetting: usize = 0x74;
                pub const m_bUseMostRecentValue: usize = 0x78;
                pub const m_bAutoReset: usize = 0x79;
                pub const m_bGameWritable: usize = 0x7A;
                pub const m_bGraphWritable: usize = 0x7B;
            }





            pub mod CNmBoneWeightList {
                pub const m_skeletonName: usize = 0x0;
                pub const m_boneIDs: usize = 0xE0;
                pub const m_weights: usize = 0xF8;
            }





            pub mod CPairedSequenceUpdateNode {
                pub const m_sPairedSequenceRole: usize = 0x78;
            }





            pub mod CModelConfigElement_RandomPick {
                pub const m_Choices: usize = 0x48;
                pub const m_ChoiceWeights: usize = 0x60;
            }


            pub mod CNmReferencePoseTask {
            }





            pub mod CNmScaleNode__CDefinition {
                pub const m_nMaskNodeIdx: usize = 0x18;
                pub const m_nEnableNodeIdx: usize = 0x1A;
            }





            pub mod VPhysXConstraint2_t {
                pub const m_nFlags: usize = 0x0;
                pub const m_nParent: usize = 0x4;
                pub const m_nChild: usize = 0x6;
                pub const m_params: usize = 0x8;
            }





            pub mod CConstraintTarget {
                pub const m_qOffset: usize = 0x20;
                pub const m_vOffset: usize = 0x30;
                pub const m_nBoneHash: usize = 0x3C;
                pub const m_sName: usize = 0x40;
                pub const m_flWeight: usize = 0x48;
                pub const m_bIsAttachment: usize = 0x59;
            }





            pub mod SkeletonAnimCapture_t {
                pub const m_nEntIndex: usize = 0x0;
                pub const m_nEntParent: usize = 0x4;
                pub const m_ImportedCollision: usize = 0x8;
                pub const m_ModelName: usize = 0x20;
                pub const m_CaptureName: usize = 0x28;
                pub const m_ModelBindPose: usize = 0x30;
                pub const m_FeModelInitPose: usize = 0x48;
                pub const m_nFlexControllers: usize = 0x60;
                pub const m_bPredicted: usize = 0x64;
                pub const m_Frames: usize = 0xA8;
            }





            pub mod CAnimUser {
                pub const m_name: usize = 0x0;
                pub const m_nType: usize = 0x10;
            }





            pub mod CPulse_TempVarBankDefinition {
                pub const m_TempVars: usize = 0x0;
            }





            pub mod CRagdollComponentUpdater {
                pub const m_ragdollNodePaths: usize = 0x30;
                pub const m_followAttachmentNodePaths: usize = 0x48;
                pub const m_boneIndices: usize = 0x60;
                pub const m_boneNames: usize = 0x78;
                pub const m_weightLists: usize = 0x90;
                pub const m_boneToWeightIndices: usize = 0xA8;
                pub const m_flSpringFrequencyMin: usize = 0xC0;
                pub const m_flSpringFrequencyMax: usize = 0xC4;
                pub const m_flMaxStretch: usize = 0xC8;
                pub const m_bSolidCollisionAtZeroWeight: usize = 0xCC;
            }





            pub mod ParticleNamedValueSource_t {
                pub const m_Name: usize = 0x0;
                pub const m_IsPublic: usize = 0x8;
                pub const m_ValueType: usize = 0x10;
                pub const m_DefaultConfig: usize = 0x28;
            }





            pub mod CFootDefinition {
                pub const m_name: usize = 0x0;
                pub const m_ankleBoneName: usize = 0x8;
                pub const m_toeBoneName: usize = 0x10;
                pub const m_vBallOffset: usize = 0x18;
                pub const m_vHeelOffset: usize = 0x24;
                pub const m_flFootLength: usize = 0x30;
                pub const m_flBindPoseDirectionMS: usize = 0x34;
                pub const m_flTraceHeight: usize = 0x38;
                pub const m_flTraceRadius: usize = 0x3C;
            }





            pub mod CSeqSynthAnimDesc {
                pub const m_sName: usize = 0x0;
                pub const m_flags: usize = 0x10;
                pub const m_transition: usize = 0x1C;
                pub const m_nLocalBaseReference: usize = 0x24;
                pub const m_nLocalBoneMask: usize = 0x26;
                pub const m_activityArray: usize = 0x28;
            }





            pub mod CNmLayerBlendNode__LayerDefinition_t {
                pub const m_nInputNodeIdx: usize = 0x0;
                pub const m_nWeightValueNodeIdx: usize = 0x2;
                pub const m_nBoneMaskValueNodeIdx: usize = 0x4;
                pub const m_nRootMotionWeightValueNodeIdx: usize = 0x6;
                pub const m_bIsSynchronized: usize = 0x8;
                pub const m_bIgnoreEvents: usize = 0x9;
                pub const m_bIsStateMachineLayer: usize = 0xA;
                pub const m_blendMode: usize = 0xB;
            }





            pub mod CAnimComponentUpdater {
                pub const m_name: usize = 0x18;
                pub const m_id: usize = 0x20;
                pub const m_networkMode: usize = 0x24;
                pub const m_bStartEnabled: usize = 0x28;
            }





            pub mod CBlend2DUpdateNode {
                pub const m_items: usize = 0x60;
                pub const m_tags: usize = 0x78;
                pub const m_paramSpans: usize = 0x90;
                pub const m_nodeItemIndices: usize = 0xA8;
                pub const m_damping: usize = 0xC0;
                pub const m_blendSourceX: usize = 0xD8;
                pub const m_paramX: usize = 0xDC;
                pub const m_blendSourceY: usize = 0xE0;
                pub const m_paramY: usize = 0xE4;
                pub const m_eBlendMode: usize = 0xE8;
                pub const m_playbackSpeed: usize = 0xEC;
                pub const m_bLoop: usize = 0xF0;
                pub const m_bLockBlendOnReset: usize = 0xF1;
                pub const m_bLockWhenWaning: usize = 0xF2;
                pub const m_bAnimEventsAndTagsOnMostWeightedOnly: usize = 0xF3;
            }





            pub mod CNmVelocityBasedSpeedScaleNode__CDefinition {
            }








            pub mod CNPCPhysicsHull {
                pub const m_sName: usize = 0x0;
                pub const m_eType: usize = 0x8;
                pub const m_flCapsuleHeight: usize = 0xC;
                pub const m_flCapsuleRadius: usize = 0x10;
                pub const m_vCapsuleCenter1: usize = 0x14;
                pub const m_vCapsuleCenter2: usize = 0x20;
                pub const m_flGroundBoxHeight: usize = 0x2C;
                pub const m_flGroundBoxWidth: usize = 0x30;
            }





            pub mod PermModelExtPart_t {
                pub const m_Transform: usize = 0x0;
                pub const m_Name: usize = 0x20;
                pub const m_nParent: usize = 0x28;
                pub const m_refModel: usize = 0x30;
            }





            pub mod CNmCachedIDNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_mode: usize = 0x14;
            }





            pub mod CLeanMatrixUpdateNode {
                pub const m_frameCorners: usize = 0x5C;
                pub const m_poses: usize = 0x80;
                pub const m_damping: usize = 0xA8;
                pub const m_blendSource: usize = 0xC0;
                pub const m_paramIndex: usize = 0xC4;
                pub const m_verticalAxis: usize = 0xC8;
                pub const m_horizontalAxis: usize = 0xD4;
                pub const m_hSequence: usize = 0xE0;
                pub const m_flMaxValue: usize = 0xE4;
                pub const m_nSequenceMaxFrame: usize = 0xE8;
            }






            pub mod CSymbolAnimParameter {
                pub const m_defaultValue: usize = 0x80;
            }





            pub mod CNmFloatCurveEventNode__CDefinition {
                pub const m_eventID: usize = 0x10;
                pub const m_nDefaultNodeIdx: usize = 0x18;
                pub const m_flDefaultValue: usize = 0x1C;
                pub const m_eventConditionRules: usize = 0x20;
            }


            pub mod IAnimationGraphInstance {
            }





            pub mod CNmStateMachineNode__TransitionDefinition_t {
                pub const m_nTargetStateIdx: usize = 0x0;
                pub const m_nConditionNodeIdx: usize = 0x2;
                pub const m_nTransitionNodeIdx: usize = 0x4;
                pub const m_bCanBeForced: usize = 0x6;
            }





            pub mod CNmFloatSelectorNode__CDefinition {
                pub const m_conditionNodeIndices: usize = 0x10;
                pub const m_values: usize = 0x28;
                pub const m_flDefaultValue: usize = 0x48;
                pub const m_flEaseTime: usize = 0x4C;
                pub const m_easingOp: usize = 0x50;
            }





            pub mod CTargetSelectorUpdateNode {
                pub const m_eAngleMode: usize = 0x60;
                pub const m_children: usize = 0x68;
                pub const m_hTargetPosition: usize = 0x84;
                pub const m_hTargetFacePositionParameter: usize = 0x86;
                pub const m_hMoveHeadingParameter: usize = 0x88;
                pub const m_hDesiredMoveHeadingParameter: usize = 0x8A;
                pub const m_bTargetPositionIsWorldSpace: usize = 0x8C;
                pub const m_bTargetFacePositionIsWorldSpace: usize = 0x8D;
                pub const m_bEnablePhaseMatching: usize = 0x8E;
                pub const m_flPhaseMatchingMaxRootMotionSkip: usize = 0x90;
            }





            pub mod SlopeData {
                pub const m_vSlopeNormal: usize = 0x0;
            }





            pub mod CHitBoxSetList {
                pub const m_HitBoxSets: usize = 0x0;
            }





            pub mod CNmIsInactiveBranchConditionNode__CDefinition {
            }





            pub mod MotionDBIndex {
                pub const m_nIndex: usize = 0x0;
            }





            pub mod CDirectPlaybackTagData {
                pub const m_sequenceName: usize = 0x0;
                pub const m_tags: usize = 0x8;
            }






            pub mod CParticleCollectionVecInput {
            }





            pub mod CNmGraphEventConditionNode__Condition_t {
                pub const m_eventID: usize = 0x0;
                pub const m_eventTypeCondition: usize = 0x8;
            }





            pub mod CNmFloatRemapNode__RemapRange_t {
                pub const m_flBegin: usize = 0x0;
                pub const m_flEnd: usize = 0x4;
            }





            pub mod CNmCurrentSyncEventIDNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
            }





            pub mod CNmStateCompletedConditionNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_nTransitionDurationOverrideNodeIdx: usize = 0x12;
                pub const m_flTransitionDurationSeconds: usize = 0x14;
            }





            pub mod CNmCameraFOVEvent {
                pub const m_curve: usize = 0x18;
            }





            pub mod CNmTargetWarpEvent {
                pub const m_rule: usize = 0x18;
                pub const m_algorithm: usize = 0x19;
            }





            pub mod CParamSpanUpdater {
                pub const m_spans: usize = 0x0;
            }





            pub mod CAnimActionUpdater {
            }






            pub mod CParticleAnimTag {
                pub const m_hParticleSystem: usize = 0x58;
                pub const m_particleSystemName: usize = 0x60;
                pub const m_configName: usize = 0x68;
                pub const m_bDetachFromOwner: usize = 0x70;
                pub const m_bAggregate: usize = 0x71;
                pub const m_bStopWhenTagEnds: usize = 0x72;
                pub const m_bTagEndStopIsInstant: usize = 0x73;
                pub const m_attachmentName: usize = 0x78;
                pub const m_attachmentType: usize = 0x80;
                pub const m_attachmentCP1Name: usize = 0x88;
                pub const m_attachmentCP1Type: usize = 0x90;
            }





            pub mod CCycleBase {
                pub const m_flCycle: usize = 0x0;
            }





            pub mod FollowTargetOpFixedSettings_t {
                pub const m_boneIndex: usize = 0x0;
                pub const m_bBoneTarget: usize = 0x4;
                pub const m_boneTargetIndex: usize = 0x8;
                pub const m_bWorldCoodinateTarget: usize = 0xC;
                pub const m_bMatchTargetOrientation: usize = 0xD;
            }





            pub mod CNmIDSwitchNode__CDefinition {
                pub const m_nSwitchValueNodeIdx: usize = 0x10;
                pub const m_nTrueValueNodeIdx: usize = 0x12;
                pub const m_nFalseValueNodeIdx: usize = 0x14;
                pub const m_falseValue: usize = 0x18;
                pub const m_trueValue: usize = 0x20;
            }





            pub mod CNmRootMotionEvent {
                pub const m_flBlendTimeSeconds: usize = 0x18;
            }





            pub mod CPulse_PublicOutput {
                pub const m_Name: usize = 0x0;
                pub const m_Description: usize = 0x10;
                pub const m_Args: usize = 0x18;
            }





            pub mod CChoiceInstanceData {
                pub const m_currentChoice: usize = 0x10;
                pub const m_previousChoice: usize = 0x1C;
                pub const m_flClipStartTime: usize = 0x20;
                pub const m_choicePreviousCycle: usize = 0x2C;
            }







            pub mod CNmContactAudioTypeVData {
            }





            pub mod CNmCameraDOFEvent {
                pub const m_curve: usize = 0x18;
            }





            pub mod AnimationSnapshotBase_t {
                pub const m_flRealTime: usize = 0x0;
                pub const m_rootToWorld: usize = 0x10;
                pub const m_bBonesInWorldSpace: usize = 0x40;
                pub const m_boneSetupMask: usize = 0x48;
                pub const m_boneTransforms: usize = 0x60;
                pub const m_flexControllers: usize = 0x78;
                pub const m_SnapshotType: usize = 0x90;
                pub const m_bHasDecodeDump: usize = 0x94;
                pub const m_DecodeDump: usize = 0x98;
            }





            pub mod CEmitTagActionUpdater {
                pub const m_nTagIndex: usize = 0x18;
                pub const m_bIsZeroDuration: usize = 0x1C;
            }





            pub mod DynamicMeshDeformParams_t {
                pub const m_flTensionCompressScale: usize = 0x0;
                pub const m_flTensionStretchScale: usize = 0x4;
                pub const m_bRecomputeSmoothNormalsAfterAnimation: usize = 0x8;
                pub const m_bComputeDynamicMeshTensionAfterAnimation: usize = 0x9;
                pub const m_bSmoothNormalsAcrossUvSeams: usize = 0xA;
                pub const m_bEnableEyeBulgeDeformation: usize = 0xB;
            }





            pub mod CNmTimeConditionNode__CDefinition {
                pub const m_sourceStateNodeIdx: usize = 0x10;
                pub const m_nInputValueNodeIdx: usize = 0x12;
                pub const m_flComparand: usize = 0x14;
                pub const m_type: usize = 0x18;
                pub const m_operator: usize = 0x19;
            }





            pub mod CNmSyncEventIndexConditionNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_triggerMode: usize = 0x12;
                pub const m_syncEventIdx: usize = 0x14;
            }





            pub mod CAnimStateMachineUpdater {
                pub const m_states: usize = 0x8;
                pub const m_transitions: usize = 0x20;
                pub const m_startStateIndex: usize = 0x50;
            }





            pub mod CUnaryUpdateNode {
                pub const m_pChildNode: usize = 0x60;
            }





            pub mod CNmIDToFloatNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_defaultValue: usize = 0x14;
                pub const m_IDs: usize = 0x18;
                pub const m_values: usize = 0x48;
            }





            pub mod PlayerInputMotorInstanceData_t {
                pub const m_vInputVectorWS: usize = 0x0;
                pub const m_vVelocityWS: usize = 0xC;
                pub const m_vAccelerationWS: usize = 0x18;
            }





            pub mod CSelectorUpdateNode {
                pub const m_children: usize = 0x60;
                pub const m_tags: usize = 0x78;
                pub const m_blendCurve: usize = 0x94;
                pub const m_flBlendTime: usize = 0x9C;
                pub const m_hParameter: usize = 0xA4;
                pub const m_nTagIndex: usize = 0xA8;
                pub const m_eTagBehavior: usize = 0xAC;
                pub const m_bResetOnChange: usize = 0xB0;
                pub const m_bLockWhenWaning: usize = 0xB1;
                pub const m_bSyncCyclesOnChange: usize = 0xB2;
            }





            pub mod NmPercent_t {
                pub const m_flValue: usize = 0x0;
            }





            pub mod CStateMachineComponentUpdater {
                pub const m_stateMachine: usize = 0x30;
            }





            pub mod CAnimUpdateNodeRef {
                pub const m_nodeIndex: usize = 0x8;
            }





            pub mod CPulse_OutputConnection {
                pub const m_SourceOutput: usize = 0x0;
                pub const m_TargetEntity: usize = 0x10;
                pub const m_TargetInput: usize = 0x20;
                pub const m_Param: usize = 0x30;
            }





            pub mod CPhysSurfaceProperties {
                pub const m_name: usize = 0x0;
                pub const m_nameHash: usize = 0x8;
                pub const m_baseNameHash: usize = 0xC;
                pub const m_bHidden: usize = 0x18;
                pub const m_description: usize = 0x20;
                pub const m_physics: usize = 0x28;
                pub const m_vehicleParams: usize = 0x40;
                pub const m_audioSounds: usize = 0x48;
                pub const m_audioParams: usize = 0xA8;
            }


            pub mod CNmBoneMaskValueNode__CDefinition {
            }





            pub mod CSeqPoseParamDesc {
                pub const m_sName: usize = 0x0;
                pub const m_flStart: usize = 0x10;
                pub const m_flEnd: usize = 0x14;
                pub const m_flLoop: usize = 0x18;
                pub const m_bLooping: usize = 0x1C;
            }





            pub mod CModelConfigElement_SetBodygroup {
                pub const m_GroupName: usize = 0x48;
                pub const m_nChoice: usize = 0x50;
            }





            pub mod CAnimMovement {
                pub const endframe: usize = 0x0;
                pub const motionflags: usize = 0x4;
                pub const v0: usize = 0x8;
                pub const v1: usize = 0xC;
                pub const angle: usize = 0x10;
                pub const vector: usize = 0x14;
                pub const position: usize = 0x20;
            }






            pub mod CParticleRemapFloatInput {
            }





            pub mod FollowAttachmentData {
                pub const m_boneIndex: usize = 0x0;
                pub const m_attachmentHandle: usize = 0x4;
            }





            pub mod FootStepTrigger {
                pub const m_tags: usize = 0x0;
                pub const m_nFootIndex: usize = 0x18;
                pub const m_triggerPhase: usize = 0x1C;
            }





            pub mod CNmSyncTrack__EventMarker_t {
                pub const m_startTime: usize = 0x0;
                pub const m_ID: usize = 0x8;
            }





            pub mod CPathMetricEvaluator {
                pub const m_pathTimeSamples: usize = 0x50;
                pub const m_flDistance: usize = 0x68;
                pub const m_bExtrapolateMovement: usize = 0x6C;
                pub const m_flMinExtrapolationSpeed: usize = 0x70;
            }





            pub mod CFootLockUpdateNode {
                pub const m_opFixedSettings: usize = 0x70;
                pub const m_footSettings: usize = 0xE0;
                pub const m_hipShiftDamping: usize = 0xF8;
                pub const m_rootHeightDamping: usize = 0x110;
                pub const m_flStrideCurveScale: usize = 0x128;
                pub const m_flStrideCurveLimitScale: usize = 0x12C;
                pub const m_flStepHeightIncreaseScale: usize = 0x130;
                pub const m_flStepHeightDecreaseScale: usize = 0x134;
                pub const m_flHipShiftScale: usize = 0x138;
                pub const m_flBlendTime: usize = 0x13C;
                pub const m_flMaxRootHeightOffset: usize = 0x140;
                pub const m_flMinRootHeightOffset: usize = 0x144;
                pub const m_flTiltPlanePitchSpringStrength: usize = 0x148;
                pub const m_flTiltPlaneRollSpringStrength: usize = 0x14C;
                pub const m_bApplyFootRotationLimits: usize = 0x150;
                pub const m_bApplyHipShift: usize = 0x151;
                pub const m_bModulateStepHeight: usize = 0x152;
                pub const m_bResetChild: usize = 0x153;
                pub const m_bEnableVerticalCurvedPaths: usize = 0x154;
                pub const m_bEnableRootHeightDamping: usize = 0x155;
            }





            pub mod CNmOrientationWarpEvent {
            }


            pub mod CNmIDValueNode__CDefinition {
            }





            pub mod PulseGraphExecutionHistoryNodeDesc_t {
                pub const strCellDesc: usize = 0x0;
                pub const strBindingName: usize = 0x10;
            }





            pub mod JiggleBoneSettings_t {
                pub const m_nBoneIndex: usize = 0x0;
                pub const m_flSpringStrength: usize = 0x4;
                pub const m_flMaxTimeStep: usize = 0x8;
                pub const m_flDamping: usize = 0xC;
                pub const m_vBoundsMaxLS: usize = 0x10;
                pub const m_vBoundsMinLS: usize = 0x1C;
                pub const m_eSimSpace: usize = 0x28;
            }





            pub mod CJumpHelperUpdateNode {
                pub const m_hTargetParam: usize = 0xB0;
                pub const m_flOriginalJumpMovement: usize = 0xB4;
                pub const m_flOriginalJumpDuration: usize = 0xC0;
                pub const m_flJumpStartCycle: usize = 0xC4;
                pub const m_flJumpEndCycle: usize = 0xC8;
                pub const m_eCorrectionMethod: usize = 0xCC;
                pub const m_bTranslationAxis: usize = 0xD0;
                pub const m_bScaleSpeed: usize = 0xD3;
            }





            pub mod CNmControlParameterBoolNode__CDefinition {
            }


            pub mod CNmChainLookatTask {
            }





            pub mod FootLockPoseOpFixedSettings {
                pub const m_footInfo: usize = 0x0;
                pub const m_hipDampingSettings: usize = 0x18;
                pub const m_nHipBoneIndex: usize = 0x30;
                pub const m_ikSolverType: usize = 0x34;
                pub const m_bApplyTilt: usize = 0x38;
                pub const m_bApplyHipDrop: usize = 0x39;
                pub const m_bAlwaysUseFallbackHinge: usize = 0x3A;
                pub const m_bApplyFootRotationLimits: usize = 0x3B;
                pub const m_bApplyLegTwistLimits: usize = 0x3C;
                pub const m_flMaxFootHeight: usize = 0x40;
                pub const m_flExtensionScale: usize = 0x44;
                pub const m_flMaxLegTwist: usize = 0x48;
                pub const m_bEnableLockBreaking: usize = 0x4C;
                pub const m_flLockBreakTolerance: usize = 0x50;
                pub const m_flLockBlendTime: usize = 0x54;
                pub const m_bEnableStretching: usize = 0x58;
                pub const m_flMaxStretchAmount: usize = 0x5C;
                pub const m_flStretchExtensionScale: usize = 0x60;
            }





            pub mod CBoneVelocityMetricEvaluator {
                pub const m_nBoneIndex: usize = 0x50;
            }






            pub mod CWarpSectionAnimTag {
                pub const m_bWarpPosition: usize = 0x50;
                pub const m_bWarpOrientation: usize = 0x51;
            }





            pub mod SelectorInstanceData_t {
                pub const m_weights: usize = 0x0;
                pub const m_currentIndexStartTime: usize = 0x8;
                pub const m_currentIndex: usize = 0x14;
                pub const m_previousIndex: usize = 0x18;
            }





            pub mod CModelConfigElement_RandomColor {
                pub const m_Gradient: usize = 0x48;
            }





            pub mod CFootMotion {
                pub const m_strides: usize = 0x0;
                pub const m_name: usize = 0x18;
                pub const m_bAdditive: usize = 0x20;
            }





            pub mod CJiggleBoneUpdateNode {
                pub const m_opFixedData: usize = 0x70;
            }





            pub mod CNmConstVectorNode__CDefinition {
                pub const m_value: usize = 0x10;
            }






            pub mod MoodAnimation_t {
                pub const m_sName: usize = 0x0;
                pub const m_flWeight: usize = 0x8;
            }





            pub mod CLODComponentUpdater {
                pub const m_nServerLOD: usize = 0x30;
            }





            pub mod CNmIsTargetSetNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
            }





            pub mod CPhysSurfacePropertiesVehicle {
                pub const m_wheelDrag: usize = 0x0;
                pub const m_wheelFrictionScale: usize = 0x4;
            }





            pub mod CAnimDataChannelDesc {
                pub const m_szChannelClass: usize = 0x0;
                pub const m_szVariableName: usize = 0x10;
                pub const m_nFlags: usize = 0x20;
                pub const m_nType: usize = 0x24;
                pub const m_szGrouping: usize = 0x28;
                pub const m_szDescription: usize = 0x38;
                pub const m_szElementNameArray: usize = 0x48;
                pub const m_nElementIndexArray: usize = 0x60;
                pub const m_nElementMaskArray: usize = 0x78;
            }





            pub mod CPairedSequenceComponentUpdater {
            }





            pub mod CNmParticleEvent {
                pub const m_relevance: usize = 0x18;
                pub const m_type: usize = 0x1C;
                pub const m_target: usize = 0x20;
                pub const m_hParticleSystem: usize = 0x28;
                pub const m_tags: usize = 0x30;
                pub const m_bStopImmediately: usize = 0x38;
                pub const m_bDetachFromOwner: usize = 0x39;
                pub const m_bPlayEndCap: usize = 0x3A;
                pub const m_attachmentPoint0: usize = 0x40;
                pub const m_attachmentType0: usize = 0x48;
                pub const m_attachmentPoint1: usize = 0x50;
                pub const m_attachmentType1: usize = 0x58;
                pub const m_config: usize = 0x60;
                pub const m_effectForConfig: usize = 0x68;
            }





            pub mod MotionSelection {
                pub const m_nConfigIndex: usize = 0x24;
                pub const m_flCycleZeroTime: usize = 0x30;
                pub const m_flPlaybackSpeed: usize = 0x3C;
                pub const m_flStartTime: usize = 0x48;
                pub const m_nSample: usize = 0x54;
            }





            pub mod CMorphRectData {
                pub const m_nXLeftDst: usize = 0x0;
                pub const m_nYTopDst: usize = 0x2;
                pub const m_flUWidthSrc: usize = 0x4;
                pub const m_flVHeightSrc: usize = 0x8;
                pub const m_bundleDatas: usize = 0x10;
            }





            pub mod CAnimFoot {
                pub const m_name: usize = 0x0;
                pub const m_vBallOffset: usize = 0x8;
                pub const m_vHeelOffset: usize = 0x14;
                pub const m_ankleBoneIndex: usize = 0x20;
                pub const m_toeBoneIndex: usize = 0x24;
            }





            pub mod CParentConstraint {
            }





            pub mod CNmCachedVectorNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_mode: usize = 0x14;
            }





            pub mod CNmStateNode__TimedEvent_t {
                pub const m_ID: usize = 0x0;
                pub const m_flTimeValueSeconds: usize = 0x8;
                pub const m_comparisionOperator: usize = 0xC;
            }





            pub mod CFootPositionMetricEvaluator {
                pub const m_footIndices: usize = 0x50;
                pub const m_bIgnoreSlope: usize = 0x68;
            }






            pub mod CParticleVariableRef {
                pub const m_variableName: usize = 0x0;
                pub const m_variableType: usize = 0x38;
            }





            pub mod CMoverInstanceData {
                pub const m_flDampedValue: usize = 0x0;
                pub const m_vMovement: usize = 0x4;
                pub const m_Rotation: usize = 0x1C;
                pub const m_TargetOrientation: usize = 0x20;
            }


            pub mod HSequence {
                pub const m_Value: usize = 0x0;
            }





            pub mod CDampedValueUpdateItem {
                pub const m_damping: usize = 0x0;
                pub const m_hParamIn: usize = 0x20;
                pub const m_hParamOut: usize = 0x22;
            }





            pub mod CAnimLocalHierarchy {
                pub const m_sBone: usize = 0x0;
                pub const m_sNewParent: usize = 0x10;
                pub const m_nStartFrame: usize = 0x20;
                pub const m_nPeakFrame: usize = 0x24;
                pub const m_nTailFrame: usize = 0x28;
                pub const m_nEndFrame: usize = 0x2C;
            }





            pub mod CBlendUpdateNode {
                pub const m_children: usize = 0x60;
                pub const m_sortedOrder: usize = 0x78;
                pub const m_targetValues: usize = 0x90;
                pub const m_blendValueSource: usize = 0xAC;
                pub const m_eLinearRootMotionBlendMode: usize = 0xB0;
                pub const m_paramIndex: usize = 0xB4;
                pub const m_damping: usize = 0xB8;
                pub const m_blendKeyType: usize = 0xD0;
                pub const m_bLockBlendOnReset: usize = 0xD4;
                pub const m_bSyncCycles: usize = 0xD5;
                pub const m_bLoop: usize = 0xD6;
                pub const m_bLockWhenWaning: usize = 0xD7;
                pub const m_bIsAngle: usize = 0xD8;
            }





            pub mod PulseGraphExecutionHistoryEntry_t {
                pub const nCursorID: usize = 0x0;
                pub const nEditorID: usize = 0x4;
                pub const seqPoint: usize = 0x8;
                pub const flExecTime: usize = 0x18;
                pub const unFlags: usize = 0x1C;
                pub const tagName: usize = 0x20;
                pub const childID: usize = 0x30;
            }






            pub mod CQuaternionAnimParameter {
                pub const m_defaultValue: usize = 0x80;
                pub const m_bInterpolate: usize = 0x90;
            }





            pub mod PermModelData_t {
                pub const m_name: usize = 0x0;
                pub const m_modelInfo: usize = 0x8;
                pub const m_ExtParts: usize = 0x60;
                pub const m_refMeshes: usize = 0x78;
                pub const m_refMeshGroupMasks: usize = 0x90;
                pub const m_refPhysGroupMasks: usize = 0xA8;
                pub const m_refLODGroupMasks: usize = 0xC0;
                pub const m_lodGroupSwitchDistances: usize = 0xD8;
                pub const m_refPhysicsData: usize = 0xF0;
                pub const m_refPhysicsHitboxData: usize = 0x108;
                pub const m_refAnimGroups: usize = 0x120;
                pub const m_refSequenceGroups: usize = 0x138;
                pub const m_meshGroups: usize = 0x150;
                pub const m_materialGroups: usize = 0x168;
                pub const m_nDefaultMeshGroupMask: usize = 0x180;
                pub const m_modelSkeleton: usize = 0x188;
                pub const m_remappingTable: usize = 0x230;
                pub const m_remappingTableStarts: usize = 0x248;
                pub const m_boneFlexDrivers: usize = 0x260;
                pub const m_pModelConfigList: usize = 0x278;
                pub const m_BodyGroupsHiddenInTools: usize = 0x280;
                pub const m_refAnimIncludeModels: usize = 0x298;
                pub const m_AnimatedMaterialAttributes: usize = 0x2B0;
                pub const m_animGraph2Refs: usize = 0x2C8;
                pub const m_vecNmSkeletonRefs: usize = 0x2E0;
            }


            pub mod PulseCursorYieldToken_t {
                pub const m_Value: usize = 0x0;
            }


            pub mod CNmSampleTask {
            }





            pub mod CFollowPathInstanceData {
                pub const m_xLastPredictedTransformsDeltas: usize = 0x0;
                pub const m_dampedTurnValue: usize = 0x8;
                pub const m_flTurnAmount: usize = 0xC;
                pub const m_flPredictionScale: usize = 0x10;
                pub const m_flLastPathTime: usize = 0x1C;
            }





            pub mod CStaticPoseCacheBuilder {
            }





            pub mod ModelMeshBufferData_t {
                pub const m_nBlockIndex: usize = 0x0;
                pub const m_nElementCount: usize = 0x4;
                pub const m_nElementSizeInBytes: usize = 0x8;
                pub const m_bMeshoptCompressed: usize = 0xC;
                pub const m_bMeshoptIndexSequence: usize = 0xD;
                pub const m_nMeshoptMeshletEncodeVersion: usize = 0xE;
                pub const m_bCompressedZSTD: usize = 0xF;
                pub const m_bCreateBufferSRV: usize = 0x10;
                pub const m_bCreateBufferUAV: usize = 0x11;
                pub const m_bCreateRawBuffer: usize = 0x12;
                pub const m_bCreatePooledBuffer: usize = 0x13;
                pub const m_nBufferUsage: usize = 0x14;
                pub const m_inputLayoutFields: usize = 0x18;
            }





            pub mod CSequenceGroupData {
                pub const m_sName: usize = 0x10;
                pub const m_nFlags: usize = 0x20;
                pub const m_localSequenceNameArray: usize = 0x28;
                pub const m_localS1SeqDescArray: usize = 0x40;
                pub const m_localMultiSeqDescArray: usize = 0x58;
                pub const m_localSynthAnimDescArray: usize = 0x70;
                pub const m_localCmdSeqDescArray: usize = 0x88;
                pub const m_localBoneMaskArray: usize = 0xA0;
                pub const m_localScaleSetArray: usize = 0xB8;
                pub const m_localBoneNameArray: usize = 0xD0;
                pub const m_localNodeName: usize = 0xE8;
                pub const m_localPoseParamArray: usize = 0xF8;
                pub const m_keyValues: usize = 0x110;
                pub const m_localIKAutoplayLockArray: usize = 0x120;
            }





            pub mod CStateMachineUpdateNode {
                pub const m_stateMachine: usize = 0x70;
                pub const m_stateData: usize = 0xC8;
                pub const m_transitionData: usize = 0xE0;
                pub const m_bBlockWaningTags: usize = 0xFC;
                pub const m_bLockStateWhenWaning: usize = 0xFD;
                pub const m_bResetWhenActivated: usize = 0xFE;
            }





            pub mod CNmIDBasedSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_optionIDs: usize = 0x28;
                pub const m_nParameterNodeIdx: usize = 0x58;
                pub const m_nFallbackNodeIdx: usize = 0x5A;
                pub const m_bIgnoreInvalidOptions: usize = 0x5C;
            }





            pub mod CAimMatrixUpdateNode {
                pub const m_opFixedSettings: usize = 0x70;
                pub const m_target: usize = 0x168;
                pub const m_paramIndex: usize = 0x16C;
                pub const m_hSequence: usize = 0x170;
                pub const m_bResetChild: usize = 0x174;
                pub const m_bLockWhenWaning: usize = 0x175;
            }





            pub mod SkeletonAnimCapture_t__Frame_t {
                pub const m_flTime: usize = 0x0;
                pub const m_Stamp: usize = 0x4;
                pub const m_Transform: usize = 0x20;
                pub const m_bTeleport: usize = 0x40;
                pub const m_CompositeBones: usize = 0x48;
                pub const m_SimStateBones: usize = 0x60;
                pub const m_FeModelAnims: usize = 0x78;
                pub const m_FeModelPos: usize = 0x90;
                pub const m_FlexControllerWeights: usize = 0xA8;
            }





            pub mod CModelConfigElement_Command {
                pub const m_Command: usize = 0x48;
                pub const m_Args: usize = 0x50;
            }





            pub mod TargetSelectorInstanceData_t {
                pub const m_currentIndex: usize = 0x0;
                pub const m_vMSRootMotionAnlyzerTarget: usize = 0x1C;
            }





            pub mod CAnimEventDefinition {
                pub const m_nFrame: usize = 0x8;
                pub const m_nEndFrame: usize = 0xC;
                pub const m_flCycle: usize = 0x10;
                pub const m_flDuration: usize = 0x14;
                pub const m_EventData: usize = 0x18;
                pub const m_sLegacyOptions: usize = 0x28;
                pub const m_sEventName: usize = 0x38;
            }





            pub mod CNmRootMotionData {
                pub const m_transforms: usize = 0x0;
                pub const m_nNumFrames: usize = 0x18;
                pub const m_flAverageLinearVelocity: usize = 0x1C;
                pub const m_flAverageAngularVelocityRadians: usize = 0x20;
                pub const m_totalDelta: usize = 0x30;
            }





            pub mod CPulseGraphExecutionHistory {
                pub const m_nInstanceID: usize = 0x0;
                pub const m_strFileName: usize = 0x8;
                pub const m_vecHistory: usize = 0x10;
                pub const m_mapCellDesc: usize = 0x28;
                pub const m_mapCursorDesc: usize = 0x50;
            }





            pub mod AnimScriptHandle {
                pub const m_id: usize = 0x0;
            }





            pub mod CFlexOp {
                pub const m_OpCode: usize = 0x0;
                pub const m_Data: usize = 0x4;
            }





            pub mod CHitReactUpdateNode {
                pub const m_opFixedSettings: usize = 0x70;
                pub const m_triggerParam: usize = 0xBC;
                pub const m_hitBoneParam: usize = 0xBE;
                pub const m_hitOffsetParam: usize = 0xC0;
                pub const m_hitDirectionParam: usize = 0xC2;
                pub const m_hitStrengthParam: usize = 0xC4;
                pub const m_flMinDelayBetweenHits: usize = 0xC8;
                pub const m_bResetChild: usize = 0xCC;
            }





            pub mod CLookAtUpdateNode {
                pub const m_opFixedSettings: usize = 0x70;
                pub const m_target: usize = 0x148;
                pub const m_paramIndex: usize = 0x14C;
                pub const m_weightParamIndex: usize = 0x14E;
                pub const m_bResetChild: usize = 0x150;
                pub const m_bLockWhenWaning: usize = 0x151;
            }





            pub mod CAnimBone {
                pub const m_name: usize = 0x0;
                pub const m_parent: usize = 0x10;
                pub const m_pos: usize = 0x14;
                pub const m_quat: usize = 0x20;
                pub const m_scale: usize = 0x30;
                pub const m_qAlignment: usize = 0x34;
                pub const m_flags: usize = 0x44;
            }





            pub mod CAnimParameterManagerUpdater {
                pub const m_parameters: usize = 0x18;
                pub const m_idToIndexMap: usize = 0x30;
                pub const m_nameToIndexMap: usize = 0x50;
                pub const m_indexToHandle: usize = 0x70;
                pub const m_autoResetParams: usize = 0x88;
                pub const m_autoResetMap: usize = 0xA0;
            }





            pub mod BoneDemoCaptureSettings_t {
                pub const m_boneName: usize = 0x0;
                pub const m_flErrorSplineRotationMax: usize = 0x8;
                pub const m_flErrorSplineTranslationMax: usize = 0xC;
                pub const m_flErrorSplineScaleMax: usize = 0x10;
                pub const m_flErrorQuantizationRotationMax: usize = 0x14;
                pub const m_flErrorQuantizationTranslationMax: usize = 0x18;
                pub const m_flErrorQuantizationScaleMax: usize = 0x1C;
            }





            pub mod PairedSequenceData {
                pub const m_vecPairedSequences: usize = 0x0;
            }


            pub mod CBoneConstraintPoseSpaceMorph__Input_t {
                pub const m_inputValue: usize = 0x0;
                pub const m_outputWeightList: usize = 0x10;
            }






            pub mod MoodAnimationLayer_t {
                pub const m_sName: usize = 0x0;
                pub const m_bActiveListening: usize = 0x8;
                pub const m_bActiveTalking: usize = 0x9;
                pub const m_layerAnimations: usize = 0x10;
                pub const m_flIntensity: usize = 0x28;
                pub const m_flDurationScale: usize = 0x30;
                pub const m_bScaleWithInts: usize = 0x38;
                pub const m_flNextStart: usize = 0x3C;
                pub const m_flStartOffset: usize = 0x44;
                pub const m_flEndOffset: usize = 0x4C;
                pub const m_flFadeIn: usize = 0x54;
                pub const m_flFadeOut: usize = 0x58;
            }





            pub mod CSpeedScaleUpdateNode {
                pub const m_paramIndex: usize = 0x70;
            }





            pub mod CSequenceTagSpans {
                pub const m_sSequenceName: usize = 0x0;
                pub const m_tags: usize = 0x8;
            }





            pub mod CModelConfigElement_SetBodygroupOnAttachedModels {
                pub const m_GroupName: usize = 0x48;
                pub const m_nChoice: usize = 0x50;
            }





            pub mod CCurrentVelocityMetricEvaluator {
            }


            pub mod CNmBoolValueNode__CDefinition {
            }





            pub mod CAnimReplayFrame {
                pub const m_inputDataBlocks: usize = 0x10;
                pub const m_instanceData: usize = 0x28;
                pub const m_startingLocalToWorldTransform: usize = 0x40;
                pub const m_localToWorldTransform: usize = 0x60;
                pub const m_timeStamp: usize = 0x80;
            }





            pub mod CNmTransitionEvent {
                pub const m_rule: usize = 0x18;
                pub const m_ID: usize = 0x20;
            }





            pub mod CNmFloatCurveEvent {
                pub const m_ID: usize = 0x18;
                pub const m_curve: usize = 0x20;
            }







            pub mod CParticleTransformInput {
                pub const m_nType: usize = 0x10;
                pub const m_NamedValue: usize = 0x18;
                pub const m_bFollowNamedValue: usize = 0x58;
                pub const m_bSupportsDisabled: usize = 0x59;
                pub const m_bUseOrientation: usize = 0x5A;
                pub const m_nControlPoint: usize = 0x5C;
                pub const m_nControlPointRangeMax: usize = 0x60;
                pub const m_flEndCPGrowthTime: usize = 0x64;
            }





            pub mod CPathAnimMotorUpdaterBase {
                pub const m_bLockToPath: usize = 0x20;
            }





            pub mod PGDInstruction_t {
                pub const m_nCode: usize = 0x0;
                pub const m_nVar: usize = 0x4;
                pub const m_nReg0: usize = 0x8;
                pub const m_nReg1: usize = 0xA;
                pub const m_nReg2: usize = 0xC;
                pub const m_nInvokeBindingIndex: usize = 0x10;
                pub const m_nChunk: usize = 0x14;
                pub const m_nDestInstruction: usize = 0x18;
                pub const m_nCallInfoIndex: usize = 0x1C;
                pub const m_nConstIdx: usize = 0x20;
                pub const m_nDomainValueIdx: usize = 0x22;
                pub const m_nBlackboardReferenceIdx: usize = 0x24;
                pub const m_nTempVarIdx: usize = 0x26;
            }





            pub mod CNmFootstepEventPercentageThroughNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_phaseCondition: usize = 0x12;
                pub const m_eventConditionRules: usize = 0x14;
            }





            pub mod AimCameraOpFixedSettings_t {
                pub const m_nChainIndex: usize = 0x0;
                pub const m_nCameraJointIndex: usize = 0x4;
                pub const m_nPelvisJointIndex: usize = 0x8;
                pub const m_nClavicleLeftJointIndex: usize = 0xC;
                pub const m_nClavicleRightJointIndex: usize = 0x10;
                pub const m_nDepenetrationJointIndex: usize = 0x14;
                pub const m_propJoints: usize = 0x18;
            }





            pub mod SkeletonAnimCapture_t__Camera_t {
                pub const m_tmCamera: usize = 0x0;
                pub const m_flTime: usize = 0x20;
            }





            pub mod CNmGraphEventConditionNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x14;
                pub const m_conditions: usize = 0x18;
            }





            pub mod CFollowAttachmentUpdateNode {
                pub const m_opFixedData: usize = 0x70;
            }





            pub mod CMovementComponentUpdater {
                pub const m_motors: usize = 0x30;
                pub const m_facingDamping: usize = 0x48;
                pub const m_nDefaultMotorIndex: usize = 0x68;
                pub const m_flDefaultRunSpeed: usize = 0x6C;
                pub const m_bMoveVarsDisabled: usize = 0x70;
                pub const m_bNetworkPath: usize = 0x71;
                pub const m_bNetworkFacing: usize = 0x72;
                pub const m_paramHandles: usize = 0x73;
            }





            pub mod CModelConfigElement_SetMaterialGroup {
                pub const m_MaterialGroupName: usize = 0x48;
            }


            pub mod IParticleEffect {
            }





            pub mod CFutureFacingMetricEvaluator {
                pub const m_flDistance: usize = 0x50;
                pub const m_flTime: usize = 0x54;
            }





            pub mod CNmIDBasedClipSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_optionIDs: usize = 0x28;
                pub const m_nParameterNodeIdx: usize = 0x58;
                pub const m_nFallbackNodeIdx: usize = 0x5A;
                pub const m_bIgnoreInvalidOptions: usize = 0x5C;
            }





            pub mod CLeanMatrixInstanceData {
                pub const m_flValueY: usize = 0x0;
                pub const m_flValueX: usize = 0x4;
            }





            pub mod NmCompressionSettings_t {
                pub const m_translationRangeX: usize = 0x0;
                pub const m_translationRangeY: usize = 0x8;
                pub const m_translationRangeZ: usize = 0x10;
                pub const m_scaleRange: usize = 0x18;
                pub const m_nTrackReadOffset: usize = 0x20;
                pub const m_constantRotation: usize = 0x30;
                pub const m_bIsRotationStatic: usize = 0x40;
                pub const m_bIsTranslationStatic: usize = 0x41;
                pub const m_bIsScaleStatic: usize = 0x42;
            }





            pub mod CPulse_Variable {
                pub const m_Name: usize = 0x0;
                pub const m_Description: usize = 0x10;
                pub const m_Type: usize = 0x18;
                pub const m_DefaultValue: usize = 0x30;
                pub const m_nKeysSource: usize = 0x44;
                pub const m_bIsPublicBlackboardVariable: usize = 0x48;
                pub const m_bIsObservable: usize = 0x49;
                pub const m_nEditorNodeID: usize = 0x4C;
                pub const m_Metadata: usize = 0x50;
            }


            pub mod PARTICLE_EHANDLE__ {
                pub const unused: usize = 0x0;
            }





            pub mod CAddUpdateNode {
                pub const m_footMotionTiming: usize = 0x94;
                pub const m_bApplyToFootMotion: usize = 0x98;
                pub const m_bApplyChannelsSeparately: usize = 0x99;
                pub const m_bUseModelSpace: usize = 0x9A;
                pub const m_bApplyScale: usize = 0x9B;
            }


            pub mod CAnimEnum {
                pub const m_value: usize = 0x0;
            }





            pub mod CDemoSettingsComponentUpdater {
                pub const m_settings: usize = 0x30;
            }





            pub mod CAnimDecoder {
                pub const m_szName: usize = 0x0;
                pub const m_nVersion: usize = 0x10;
                pub const m_nType: usize = 0x14;
            }





            pub mod CNmCachedTargetNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_mode: usize = 0x14;
            }






            pub mod CPerParticleFloatInput {
            }





            pub mod CNmConstBoolNode__CDefinition {
                pub const m_bValue: usize = 0x10;
            }





            pub mod CNmBitFlags {
                pub const m_flags: usize = 0x0;
            }





            pub mod CFootStride {
                pub const m_definition: usize = 0x0;
                pub const m_trajectories: usize = 0x40;
            }





            pub mod CSceneObjectData__RTProxyDrawDescriptor_t {
                pub const m_materialGroupToken: usize = 0x0;
                pub const m_nSrcDrawIndex: usize = 0x4;
                pub const m_drawDesc: usize = 0x8;
                pub const m_mWorldFromLocal: usize = 0x128;
                pub const m_nVertexAlbedoFormat: usize = 0x158;
                pub const m_nVertexAlbedoVB: usize = 0x159;
                pub const m_nVertexAlbedoOffset: usize = 0x15A;
                pub const m_nVertexAlbedoStride: usize = 0x15C;
                pub const m_nVertexEmissiveFormat: usize = 0x15E;
                pub const m_nVertexEmissiveVB: usize = 0x15F;
                pub const m_nVertexEmissiveOffset: usize = 0x160;
                pub const m_nVertexEmissiveStride: usize = 0x162;
                pub const m_fEmissiveFactor: usize = 0x164;
            }





            pub mod CNmLegacyEvent {
                pub const m_animEventClassName: usize = 0x18;
                pub const m_KV: usize = 0x20;
            }





            pub mod CStateNodeStateData {
                pub const m_pChild: usize = 0x0;
                pub const m_bExclusiveRootMotion: usize = 0x0;
                pub const m_bExclusiveRootMotionFirstFrame: usize = 0x0;
            }






            pub mod CFootstepLandedAnimTag {
                pub const m_FootstepType: usize = 0x58;
                pub const m_OverrideSoundName: usize = 0x60;
                pub const m_DebugAnimSourceString: usize = 0x68;
                pub const m_BoneName: usize = 0x70;
                pub const m_footstepJumpPhase: usize = 0x78;
            }






            pub mod CEnumAnimParameter {
                pub const m_defaultValue: usize = 0x88;
                pub const m_enumOptions: usize = 0x90;
                pub const m_vecEnumReferenced: usize = 0xA8;
            }





            pub mod CHandshakeAnimTagBase {
                pub const m_bIsDisableTag: usize = 0x50;
            }





            pub mod AnimTagID {
                pub const m_id: usize = 0x0;
            }





            pub mod CWayPointHelperInstanceData {
                pub const m_vMovement: usize = 0x0;
                pub const m_vRotation: usize = 0xC;
                pub const m_vWaypointPosWS: usize = 0x18;
                pub const m_bStopUpdatingWaypointPos: usize = 0x24;
            }





            pub mod CAnimFrameSegment {
                pub const m_nUniqueFrameIndex: usize = 0x0;
                pub const m_nLocalElementMasks: usize = 0x4;
                pub const m_nLocalChannel: usize = 0x8;
                pub const m_container: usize = 0x10;
            }





            pub mod CSlopeComponentUpdater {
                pub const m_flTraceDistance: usize = 0x34;
                pub const m_hSlopeAngle: usize = 0x38;
                pub const m_hSlopeAngleFront: usize = 0x3A;
                pub const m_hSlopeAngleSide: usize = 0x3C;
                pub const m_hSlopeHeading: usize = 0x3E;
                pub const m_hSlopeNormal: usize = 0x40;
                pub const m_hSlopeNormal_WorldSpace: usize = 0x42;
            }






            pub mod CAnimInputDamping {
                pub const m_speedFunction: usize = 0x8;
                pub const m_fSpeedScale: usize = 0xC;
                pub const m_fFallingSpeedScale: usize = 0x10;
            }





            pub mod CHitBoxSet {
                pub const m_name: usize = 0x0;
                pub const m_nNameHash: usize = 0x8;
                pub const m_HitBoxes: usize = 0x10;
                pub const m_SourceFilename: usize = 0x28;
            }





            pub mod ChainToSolveData_t {
                pub const m_nChainIndex: usize = 0x0;
                pub const m_SolverSettings: usize = 0x4;
                pub const m_TargetSettings: usize = 0x10;
                pub const m_DebugSetting: usize = 0x38;
                pub const m_flDebugNormalizedValue: usize = 0x3C;
                pub const m_vDebugOffset: usize = 0x40;
            }





            pub mod CConstraintSlave {
                pub const m_qBaseOrientation: usize = 0x0;
                pub const m_vBasePosition: usize = 0x10;
                pub const m_nBoneHash: usize = 0x1C;
                pub const m_flWeight: usize = 0x20;
                pub const m_sName: usize = 0x28;
            }


            pub mod PulseRuntimeOutputIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CFootCycleDefinition {
                pub const m_vStancePositionMS: usize = 0x0;
                pub const m_vMidpointPositionMS: usize = 0xC;
                pub const m_flStanceDirectionMS: usize = 0x18;
                pub const m_vToStrideStartPos: usize = 0x1C;
                pub const m_stanceCycle: usize = 0x28;
                pub const m_footLiftCycle: usize = 0x2C;
                pub const m_footOffCycle: usize = 0x30;
                pub const m_footStrikeCycle: usize = 0x34;
                pub const m_footLandCycle: usize = 0x38;
            }





            pub mod CVirtualAnimParameter {
                pub const m_expressionString: usize = 0x70;
                pub const m_eParamType: usize = 0x78;
            }





            pub mod CMotionMetricEvaluator {
                pub const m_means: usize = 0x18;
                pub const m_standardDeviations: usize = 0x30;
                pub const m_flWeight: usize = 0x48;
                pub const m_nDimensionStartIndex: usize = 0x4C;
            }





            pub mod CFutureVelocityMetricEvaluator {
                pub const m_flDistance: usize = 0x50;
                pub const m_flStoppingDistance: usize = 0x54;
                pub const m_flTargetSpeed: usize = 0x58;
                pub const m_eMode: usize = 0x5C;
            }





            pub mod CNmSkeleton__SecondarySkeleton_t {
                pub const m_attachToBoneID: usize = 0x0;
                pub const m_skeleton: usize = 0x8;
            }





            pub mod CAnimUpdateNodeBase {
                pub const m_nodePath: usize = 0x18;
                pub const m_networkMode: usize = 0x48;
                pub const m_name: usize = 0x50;
            }





            pub mod CSetParameterActionUpdater {
                pub const m_hParam: usize = 0x18;
                pub const m_value: usize = 0x1A;
            }





            pub mod CNmFixedWeightBoneMaskNode__CDefinition {
                pub const m_flBoneWeight: usize = 0x10;
            }





            pub mod SkeletonAnimCapture_t__FrameStamp_t {
                pub const m_flTime: usize = 0x0;
                pub const m_flEntitySimTime: usize = 0x4;
                pub const m_bTeleportTick: usize = 0x8;
                pub const m_bPredicted: usize = 0x9;
                pub const m_flCurTime: usize = 0xC;
                pub const m_flRealTime: usize = 0x10;
                pub const m_nFrameCount: usize = 0x14;
                pub const m_nTickCount: usize = 0x18;
            }





            pub mod CPulse_DomainValue {
                pub const m_nType: usize = 0x0;
                pub const m_Value: usize = 0x8;
                pub const m_RequiredRuntimeType: usize = 0x10;
            }





            pub mod CBonePositionMetricEvaluator {
                pub const m_nBoneIndex: usize = 0x50;
            }





            pub mod CRenderBufferBinding {
                pub const m_hBuffer: usize = 0x0;
                pub const m_nBindOffsetBytes: usize = 0x10;
            }






            pub mod CParticleCollectionRendererFloatInput {
            }





            pub mod CNmParameterizedBlendNode__Parameterization_t {
                pub const m_blendRanges: usize = 0x0;
                pub const m_parameterRange: usize = 0x48;
            }





            pub mod CNmEntityAttributeIntEvent {
                pub const m_nIntValue: usize = 0x38;
            }





            pub mod CNmNotNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
            }





            pub mod CMeshletDescriptor {
                pub const m_PackedAABB: usize = 0x0;
                pub const m_CullingData: usize = 0x8;
                pub const m_nVertexOffset: usize = 0xC;
                pub const m_nTriangleOffset: usize = 0x10;
                pub const m_nVertexCount: usize = 0x14;
                pub const m_nTriangleCount: usize = 0x15;
                pub const m_nBoneIndex: usize = 0x16;
            }





            pub mod CMorphSetData {
                pub const m_nWidth: usize = 0x10;
                pub const m_nHeight: usize = 0x14;
                pub const m_bundleTypes: usize = 0x18;
                pub const m_morphDatas: usize = 0x30;
                pub const m_pTextureAtlas: usize = 0x48;
                pub const m_FlexDesc: usize = 0x50;
                pub const m_FlexControllers: usize = 0x68;
                pub const m_FlexRules: usize = 0x80;
            }





            pub mod CNmAndNode__CDefinition {
                pub const m_conditionNodeIndices: usize = 0x10;
            }





            pub mod CMorphConstraint {
                pub const m_sTargetMorph: usize = 0x60;
                pub const m_nSlaveChannel: usize = 0x68;
                pub const m_flMin: usize = 0x6C;
                pub const m_flMax: usize = 0x70;
            }






            pub mod CClothSettingsAnimTag {
                pub const m_flStiffness: usize = 0x58;
                pub const m_flEaseIn: usize = 0x5C;
                pub const m_flEaseOut: usize = 0x60;
                pub const m_nVertexSet: usize = 0x68;
            }





            pub mod CAnimDesc_Flag {
                pub const m_bLooping: usize = 0x0;
                pub const m_bAllZeros: usize = 0x1;
                pub const m_bHidden: usize = 0x2;
                pub const m_bDelta: usize = 0x3;
                pub const m_bLegacyWorldspace: usize = 0x4;
                pub const m_bModelDoc: usize = 0x5;
                pub const m_bImplicitSeqIgnoreDelta: usize = 0x6;
                pub const m_bAnimGraphAdditive: usize = 0x7;
            }





            pub mod CNmBlend2DNode__CDefinition {
                pub const m_sourceNodeIndices: usize = 0x10;
                pub const m_values: usize = 0x28;
                pub const m_indices: usize = 0x80;
                pub const m_hullIndices: usize = 0xA8;
                pub const m_nInputParameterNodeIdx0: usize = 0xC0;
                pub const m_nInputParameterNodeIdx1: usize = 0xC2;
                pub const m_bAllowLooping: usize = 0xC4;
            }





            pub mod CNmFloatChannelData__ChannelSettings_t {
                pub const m_range: usize = 0x0;
                pub const m_bIsStatic: usize = 0x8;
            }





            pub mod CBlendCurve {
                pub const m_flControlPoint1: usize = 0x0;
                pub const m_flControlPoint2: usize = 0x4;
            }





            pub mod CNmSkeleton__ContactConfig_t {
                pub const m_ID: usize = 0x0;
                pub const m_nBoneIdx: usize = 0x8;
                pub const m_vBoneLocalProbeDir: usize = 0xC;
                pub const m_flProbeMaxDist: usize = 0x18;
                pub const m_audioInfo: usize = 0x20;
            }





            pub mod CNmGraphNode__CDefinition {
                pub const m_nNodeIdx: usize = 0x8;
            }





            pub mod CAnimationGraphVisualizerSphere {
                pub const m_vWsPosition: usize = 0x40;
                pub const m_flRadius: usize = 0x50;
                pub const m_Color: usize = 0x54;
            }





            pub mod CNmClip__ModelSpaceSamplingChainLink_t {
                pub const m_nBoneIdx: usize = 0x0;
                pub const m_nParentBoneIdx: usize = 0x4;
                pub const m_nParentChainLinkIdx: usize = 0x8;
            }





            pub mod CAnimUserDifference {
                pub const m_name: usize = 0x0;
                pub const m_nType: usize = 0x10;
            }





            pub mod CNmDurationScaleNode__CDefinition {
            }





            pub mod CTransitionUpdateData {
                pub const m_srcStateIndex: usize = 0x0;
                pub const m_destStateIndex: usize = 0x1;
                pub const m_nHandshakeMaskToDisableFirst: usize = 0x0;
                pub const m_bDisabled: usize = 0x0;
            }


            pub mod PulseRuntimeBlackboardReferenceIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CNmContactEvent {
                pub const m_configID: usize = 0x18;
                pub const m_probeBoneID: usize = 0x20;
                pub const m_vBoneLocalProbeDir: usize = 0x28;
                pub const m_flProbeMaxDist: usize = 0x34;
                pub const m_audioInfo: usize = 0x38;
            }






            pub mod CMovementHandshakeAnimTag {
            }


            pub mod CBoneConstraintPoseSpaceBone__Input_t {
                pub const m_inputValue: usize = 0x0;
                pub const m_outputTransformList: usize = 0x10;
            }





            pub mod CSeqMultiFetch {
                pub const m_flags: usize = 0x0;
                pub const m_localReferenceArray: usize = 0x8;
                pub const m_nGroupSize: usize = 0x20;
                pub const m_nLocalPose: usize = 0x28;
                pub const m_poseKeyArray0: usize = 0x30;
                pub const m_poseKeyArray1: usize = 0x48;
                pub const m_nLocalCyclePoseParameter: usize = 0x60;
                pub const m_bCalculatePoseParameters: usize = 0x64;
                pub const m_bFixedBlendWeight: usize = 0x65;
                pub const m_flFixedBlendWeightVals: usize = 0x68;
            }





            pub mod CPhysSurfacePropertiesSoundNames {
                pub const m_impactSoft: usize = 0x0;
                pub const m_impactHard: usize = 0x8;
                pub const m_scrapeSmooth: usize = 0x10;
                pub const m_scrapeRough: usize = 0x18;
                pub const m_bulletImpact: usize = 0x20;
                pub const m_rolling: usize = 0x28;
                pub const m_break: usize = 0x30;
                pub const m_strain: usize = 0x38;
                pub const m_meleeImpact: usize = 0x40;
                pub const m_pushOff: usize = 0x48;
                pub const m_skidStop: usize = 0x50;
                pub const m_resonant: usize = 0x58;
            }





            pub mod NmBoneMaskSetDefinition_t {
                pub const m_ID: usize = 0x0;
                pub const m_primaryWeightList: usize = 0x8;
                pub const m_secondaryWeightLists: usize = 0x118;
            }






            pub mod CAudioAnimTag {
                pub const m_clipName: usize = 0x58;
                pub const m_attachmentName: usize = 0x60;
                pub const m_flVolume: usize = 0x68;
                pub const m_bStopWhenTagEnds: usize = 0x6C;
                pub const m_bStopWhenGraphEnds: usize = 0x6D;
                pub const m_bPlayOnServer: usize = 0x6E;
                pub const m_bPlayOnClient: usize = 0x6F;
            }





            pub mod CTurnHelperUpdateNode {
                pub const m_facingTarget: usize = 0x74;
                pub const m_turnStartTimeOffset: usize = 0x78;
                pub const m_turnDuration: usize = 0x7C;
                pub const m_bMatchChildDuration: usize = 0x80;
                pub const m_manualTurnOffset: usize = 0x84;
                pub const m_bUseManualTurnOffset: usize = 0x88;
            }





            pub mod CAnimationGroup {
                pub const m_nFlags: usize = 0x10;
                pub const m_name: usize = 0x18;
                pub const m_localHAnimArray_Handle: usize = 0x60;
                pub const m_includedGroupArray_Handle: usize = 0x78;
                pub const m_directHSeqGroup_Handle: usize = 0x90;
                pub const m_decodeKey: usize = 0x98;
                pub const m_szScripts: usize = 0x110;
                pub const m_AdditionalExtRefs: usize = 0x128;
            }





            pub mod CPulse_TempVarInfo {
                pub const m_Name: usize = 0x0;
                pub const m_Type: usize = 0x10;
                pub const m_nEditorNodeID: usize = 0x28;
                pub const m_bIsObservable: usize = 0x2C;
            }





            pub mod NmContactAudioInfo_t {
                pub const m_audioActionID: usize = 0x0;
                pub const m_audioTypeID: usize = 0x8;
                pub const m_soundeventOverrideID: usize = 0x10;
            }





            pub mod NmSyncTrackTime_t {
                pub const m_nEventIdx: usize = 0x0;
                pub const m_percentageThrough: usize = 0x4;
            }





            pub mod CNmClip {
                pub const m_skeleton: usize = 0x0;
                pub const m_nNumFrames: usize = 0x8;
                pub const m_flDuration: usize = 0xC;
                pub const m_compressedPoseData: usize = 0x10;
                pub const m_trackCompressionSettings: usize = 0x20;
                pub const m_compressedPoseOffsets: usize = 0x38;
                pub const m_secondaryAnimations: usize = 0x78;
                pub const m_floatChannelData: usize = 0x98;
                pub const m_syncTrack: usize = 0xC0;
                pub const m_rootMotion: usize = 0x170;
                pub const m_bIsAdditive: usize = 0x1C0;
                pub const m_modelSpaceSamplingChain: usize = 0x1C8;
                pub const m_modelSpaceBoneSamplingIndices: usize = 0x1E0;
            }





            pub mod CToggleComponentActionUpdater {
                pub const m_componentID: usize = 0x18;
                pub const m_bSetEnabled: usize = 0x1C;
            }


            pub mod CNmOverlayBlendTask {
            }





            pub mod CNmSpeedScaleBaseNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x18;
                pub const m_flDefaultInputValue: usize = 0x1C;
            }


            pub mod CNmValueNode__CDefinition {
            }





            pub mod CAnimationGraphVisualizerPrimitiveBase {
                pub const m_Type: usize = 0x8;
                pub const m_OwningAnimNodePaths: usize = 0xC;
                pub const m_nOwningAnimNodePathCount: usize = 0x38;
            }





            pub mod CBindPoseUpdateNode {
            }





            pub mod NmSyncTrackTimeRange_t {
                pub const m_startTime: usize = 0x0;
                pub const m_endTime: usize = 0x8;
            }





            pub mod CAnimationGraphVisualizerText {
                pub const m_vWsPosition: usize = 0x40;
                pub const m_Color: usize = 0x50;
                pub const m_Text: usize = 0x58;
            }





            pub mod CFootTrajectory {
                pub const m_vOffset: usize = 0x8;
                pub const m_flRotationOffset: usize = 0x14;
                pub const m_flProgression: usize = 0x18;
            }





            pub mod CMotionMatchingUpdateNode {
                pub const m_dataSet: usize = 0x58;
                pub const m_metrics: usize = 0x78;
                pub const m_weights: usize = 0x90;
                pub const m_bSearchEveryTick: usize = 0xE0;
                pub const m_flSearchInterval: usize = 0xE4;
                pub const m_bSearchWhenClipEnds: usize = 0xE8;
                pub const m_bSearchWhenGoalChanges: usize = 0xE9;
                pub const m_blendCurve: usize = 0xEC;
                pub const m_flSampleRate: usize = 0xF4;
                pub const m_flBlendTime: usize = 0xF8;
                pub const m_bLockClipWhenWaning: usize = 0xFC;
                pub const m_flSelectionThreshold: usize = 0x100;
                pub const m_flReselectionTimeWindow: usize = 0x104;
                pub const m_bEnableRotationCorrection: usize = 0x108;
                pub const m_bGoalAssist: usize = 0x109;
                pub const m_flGoalAssistDistance: usize = 0x10C;
                pub const m_flGoalAssistTolerance: usize = 0x110;
                pub const m_distanceScale_Damping: usize = 0x118;
                pub const m_flDistanceScale_OuterRadius: usize = 0x130;
                pub const m_flDistanceScale_InnerRadius: usize = 0x134;
                pub const m_flDistanceScale_MaxScale: usize = 0x138;
                pub const m_flDistanceScale_MinScale: usize = 0x13C;
                pub const m_bEnableDistanceScaling: usize = 0x140;
            }





            pub mod CNmReferencePoseNode__CDefinition {
            }





            pub mod CSeqS1SeqDesc {
                pub const m_sName: usize = 0x0;
                pub const m_flags: usize = 0x10;
                pub const m_fetch: usize = 0x20;
                pub const m_nLocalWeightlist: usize = 0x90;
                pub const m_autoLayerArray: usize = 0x98;
                pub const m_IKLockArray: usize = 0xB0;
                pub const m_transition: usize = 0xC8;
                pub const m_SequenceKeys: usize = 0xD0;
                pub const m_LegacyKeyValueText: usize = 0xE0;
                pub const m_activityArray: usize = 0xF0;
                pub const m_footMotion: usize = 0x108;
            }





            pub mod CFlexController {
                pub const m_szName: usize = 0x0;
                pub const m_szType: usize = 0x8;
                pub const min: usize = 0x10;
                pub const max: usize = 0x14;
            }





            pub mod SkeletonDemoDb_t {
                pub const m_AnimCaptures: usize = 0x0;
                pub const m_CameraTrack: usize = 0x18;
                pub const m_flRecordingTime: usize = 0x30;
            }





            pub mod CNmFloatRangeComparisonNode__CDefinition {
                pub const m_range: usize = 0x10;
                pub const m_nInputValueNodeIdx: usize = 0x18;
                pub const m_bIsInclusiveCheck: usize = 0x1A;
            }





            pub mod CMotionNodeSequence {
                pub const m_tags: usize = 0x28;
                pub const m_hSequence: usize = 0x40;
                pub const m_flPlaybackSpeed: usize = 0x44;
            }





            pub mod CNmTwoBoneIKNode__CDefinition {
                pub const m_effectorBoneID: usize = 0x18;
                pub const m_nEffectorTargetNodeIdx: usize = 0x20;
                pub const m_nEnabledNodeIdx: usize = 0x22;
                pub const m_flBlendTimeSeconds: usize = 0x24;
                pub const m_blendMode: usize = 0x28;
                pub const m_bIsTargetInWorldSpace: usize = 0x29;
                pub const m_flChainRotationWeight: usize = 0x2C;
            }


            pub mod CNmGraphInstance {
            }





            pub mod CFlexDesc {
                pub const m_szFacs: usize = 0x0;
            }





            pub mod CRenderMesh {
                pub const m_sceneObjects: usize = 0x10;
                pub const m_constraints: usize = 0xD0;
                pub const m_skeleton: usize = 0xE0;
                pub const m_bUseUV2ForCharting: usize = 0x1F8;
                pub const m_bEmbeddedMapMesh: usize = 0x1F9;
                pub const m_meshDeformParams: usize = 0x220;
                pub const m_pGroomData: usize = 0x230;
            }





            pub mod CAnimSkeleton {
                pub const m_localSpaceTransforms: usize = 0x10;
                pub const m_modelSpaceTransforms: usize = 0x28;
                pub const m_boneNames: usize = 0x40;
                pub const m_children: usize = 0x58;
                pub const m_parents: usize = 0x70;
                pub const m_feet: usize = 0x88;
                pub const m_morphNames: usize = 0xA0;
                pub const m_lodBoneCounts: usize = 0xB8;
            }


            pub mod PulseRuntimeConstantIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CFootAdjustmentInstanceData {
                pub const m_flStartTime: usize = 0xC;
                pub const m_flDuration: usize = 0x18;
                pub const m_flStartHeadingWS: usize = 0x3C;
            }





            pub mod CNmBodyGroupNode__CDefinition {
                pub const m_nEnabledNodeIdx: usize = 0x18;
                pub const m_event: usize = 0x20;
            }





            pub mod CNmTimeControlledClipNode__CDefinition {
                pub const m_nPlayInReverseValueNodeIdx: usize = 0x10;
                pub const m_bSampleRootMotion: usize = 0x12;
                pub const m_nDataSlotIdx: usize = 0x14;
                pub const m_nTimeValueNodeIdx: usize = 0x16;
                pub const m_graphEvents: usize = 0x18;
            }





            pub mod VPhysics2ShapeDef_t {
                pub const m_spheres: usize = 0x0;
                pub const m_capsules: usize = 0x10;
                pub const m_hulls: usize = 0x20;
                pub const m_meshes: usize = 0x30;
                pub const m_compounds: usize = 0x40;
                pub const m_CollisionAttributeIndices: usize = 0x50;
            }





            pub mod CNmFloatCurveNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_curve: usize = 0x18;
            }





            pub mod CAnimationGraphVisualizerAxis {
                pub const m_xWsTransform: usize = 0x40;
                pub const m_flAxisSize: usize = 0x60;
            }





            pub mod CTwistConstraint {
                pub const m_bInverse: usize = 0x60;
                pub const m_qParentBindRotation: usize = 0x70;
                pub const m_qChildBindRotation: usize = 0x80;
            }


            pub mod PulseDocNodeID_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod ModelBoneFlexDriverControl_t {
                pub const m_nBoneComponent: usize = 0x0;
                pub const m_flexController: usize = 0x8;
                pub const m_flexControllerToken: usize = 0x10;
                pub const m_flMin: usize = 0x14;
                pub const m_flMax: usize = 0x18;
            }






            pub mod CParticleCollectionFloatInput {
            }





            pub mod CSeqCmdLayer {
                pub const m_cmd: usize = 0x0;
                pub const m_nLocalReference: usize = 0x2;
                pub const m_nLocalBonemask: usize = 0x4;
                pub const m_nDstResult: usize = 0x6;
                pub const m_nSrcResult: usize = 0x8;
                pub const m_bSpline: usize = 0xA;
                pub const m_flVar1: usize = 0xC;
                pub const m_flVar2: usize = 0x10;
                pub const m_nLineNumber: usize = 0x14;
            }





            pub mod FootPinningPoseOpFixedData_t {
                pub const m_footInfo: usize = 0x0;
                pub const m_flBlendTime: usize = 0x18;
                pub const m_flLockBreakDistance: usize = 0x1C;
                pub const m_flMaxLegTwist: usize = 0x20;
                pub const m_nHipBoneIndex: usize = 0x24;
                pub const m_bApplyLegTwistLimits: usize = 0x28;
                pub const m_bApplyFootRotationLimits: usize = 0x29;
            }





            pub mod RenderSkeletonBone_t {
                pub const m_boneName: usize = 0x0;
                pub const m_parentName: usize = 0x8;
                pub const m_invBindPose: usize = 0x10;
                pub const m_bbox: usize = 0x40;
                pub const m_flSphereRadius: usize = 0x58;
            }





            pub mod CDistanceRemainingMetricEvaluator {
                pub const m_flMaxDistance: usize = 0x50;
                pub const m_flMinDistance: usize = 0x54;
                pub const m_flStartGoalFilterDistance: usize = 0x58;
                pub const m_flMaxGoalOvershootScale: usize = 0x5C;
                pub const m_bFilterFixedMinDistance: usize = 0x60;
                pub const m_bFilterGoalDistance: usize = 0x61;
                pub const m_bFilterGoalOvershoot: usize = 0x62;
            }





            pub mod CDirectPlaybackUpdateNode {
                pub const m_bFinishEarly: usize = 0x74;
                pub const m_bResetOnFinish: usize = 0x75;
                pub const m_allTags: usize = 0x78;
            }





            pub mod CNmIDEvent {
                pub const m_ID: usize = 0x18;
                pub const m_secondaryID: usize = 0x20;
            }





            pub mod CFlexRule {
                pub const m_nFlex: usize = 0x0;
                pub const m_FlexOps: usize = 0x8;
            }





            pub mod ScriptInfo_t {
                pub const m_code: usize = 0x0;
                pub const m_paramsModified: usize = 0x8;
                pub const m_proxyReadParams: usize = 0x20;
                pub const m_proxyWriteParams: usize = 0x38;
                pub const m_eScriptType: usize = 0x50;
            }





            pub mod CBoneConstraintRbf {
                pub const m_inputBones: usize = 0x20;
                pub const m_outputBones: usize = 0x38;
            }





            pub mod CNetworkedCycle {
                pub const m_flCycleUnclamped: usize = 0x0;
                pub const m_flPrevCycleUnclamped: usize = 0x4;
                pub const m_flCyclesPerSecond: usize = 0x10;
                pub const m_flCycleZeroTime: usize = 0x1C;
                pub const m_resetCount: usize = 0x28;
            }





            pub mod CNmSoundEvent {
                pub const m_relevance: usize = 0x18;
                pub const m_name: usize = 0x20;
                pub const m_position: usize = 0x28;
                pub const m_attachmentName: usize = 0x30;
                pub const m_tags: usize = 0x38;
                pub const m_bContinuePlayingSoundAtDurationEnd: usize = 0x40;
                pub const m_flDurationInterruptionThreshold: usize = 0x44;
            }





            pub mod CRenderGroom {
                pub const m_hairs: usize = 0x0;
                pub const m_hairPositionOffsets: usize = 0x18;
                pub const m_hSimParamsMat: usize = 0x40;
                pub const m_strandSegmentCountHist: usize = 0x48;
                pub const m_nMaxSegmentsPerHairStrand: usize = 0x78;
                pub const m_nGuideHairCount: usize = 0x7C;
                pub const m_nHairCount: usize = 0x80;
                pub const m_nTotalVertexCount: usize = 0x84;
                pub const m_nTotalSegmentCount: usize = 0x88;
                pub const m_nGroomGroupID: usize = 0x8C;
                pub const m_nAttachBoneIdx: usize = 0x90;
                pub const m_nAttachMeshIdx: usize = 0x94;
                pub const m_nAttachMeshDrawCallIdx: usize = 0x98;
                pub const m_bEnableSimulation: usize = 0xAC;
            }





            pub mod CNmParameterizedClipSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_optionWeights: usize = 0x28;
                pub const m_parameterNodeIdx: usize = 0x38;
                pub const m_bIgnoreInvalidOptions: usize = 0x3A;
                pub const m_bHasWeightsSet: usize = 0x3B;
            }





            pub mod CTiltTwistConstraint {
                pub const m_nTargetAxis: usize = 0x60;
                pub const m_nSlaveAxis: usize = 0x64;
            }





            pub mod CNmSpeedScaleNode__CDefinition {
            }





            pub mod CVPhysXSurfacePropertiesList {
                pub const m_surfacePropertiesList: usize = 0x0;
            }





            pub mod CNmFloatSpringNode__CDefinition {
                pub const m_flStartValue: usize = 0x10;
                pub const m_flHertz: usize = 0x14;
                pub const m_flDampingRatio: usize = 0x18;
                pub const m_nInputValueNodeIdx: usize = 0x1C;
                pub const m_bUseStartValue: usize = 0x1E;
            }





            pub mod RenderHairStrandInfo_t {
                pub const m_nGuideHairIndices_nSurfaceTriIndex: usize = 0x0;
                pub const m_vGuideBary_vBaseBary: usize = 0x8;
                pub const m_vRootOffset_flLengthScale: usize = 0x10;
                pub const m_nPackedBaseUv: usize = 0x18;
                pub const m_nPackedSurfaceNormalOs: usize = 0x1C;
                pub const m_nPackedSurfaceTangentOs: usize = 0x20;
                pub const m_nDataOffset_Segments: usize = 0x24;
            }





            pub mod CCycleControlClipUpdateNode {
                pub const m_tags: usize = 0x60;
                pub const m_hSequence: usize = 0x7C;
                pub const m_duration: usize = 0x80;
                pub const m_valueSource: usize = 0x84;
                pub const m_paramIndex: usize = 0x88;
                pub const m_bLockWhenWaning: usize = 0x8A;
            }





            pub mod CNmTargetPointNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_bIsWorldSpaceTarget: usize = 0x12;
            }





            pub mod CNmTargetSelectorNode__CDefinition {
                pub const m_optionNodeIndices: usize = 0x10;
                pub const m_flOrientationScoreWeight: usize = 0x28;
                pub const m_flPositionScoreWeight: usize = 0x2C;
                pub const m_parameterNodeIdx: usize = 0x30;
                pub const m_bIgnoreInvalidOptions: usize = 0x32;
                pub const m_bIsWorldSpaceTarget: usize = 0x33;
                pub const m_alignmentBoneID: usize = 0x38;
            }





            pub mod CPulse_RegisterInfo {
                pub const m_nReg: usize = 0x0;
                pub const m_Type: usize = 0x8;
                pub const m_OriginName: usize = 0x20;
                pub const m_nWrittenByInstruction: usize = 0x58;
                pub const m_nLastReadByInstruction: usize = 0x5C;
            }


            pub mod CNmFloatValueNode__CDefinition {
            }





            pub mod CWarpSectionAnimTagBase {
            }





            pub mod CNmGraphVariationUserData {
            }





            pub mod CStaticPoseCache {
                pub const m_poses: usize = 0x10;
                pub const m_nBoneCount: usize = 0x28;
                pub const m_nMorphCount: usize = 0x2C;
            }





            pub mod LookAtOpFixedSettings_t {
                pub const m_attachment: usize = 0x0;
                pub const m_damping: usize = 0x80;
                pub const m_bones: usize = 0x98;
                pub const m_flYawLimit: usize = 0xB0;
                pub const m_flPitchLimit: usize = 0xB4;
                pub const m_flHysteresisInnerAngle: usize = 0xB8;
                pub const m_flHysteresisOuterAngle: usize = 0xBC;
                pub const m_bRotateYawForward: usize = 0xC0;
                pub const m_bMaintainUpDirection: usize = 0xC1;
                pub const m_bTargetIsPosition: usize = 0xC2;
                pub const m_bUseHysteresis: usize = 0xC3;
            }





            pub mod CRootMotion {
                pub const m_deltaTransform: usize = 0x0;
                pub const m_vVelocityMS: usize = 0x10;
                pub const m_vUpOverride: usize = 0x1C;
            }





            pub mod CAnimGraphSettingsManager {
                pub const m_settingsGroups: usize = 0x18;
            }





            pub mod CAnimGraphModelBinding {
                pub const m_modelName: usize = 0x8;
                pub const m_pSharedData: usize = 0x10;
            }





            pub mod CBoneConstraintPoseSpaceBone {
                pub const m_inputList: usize = 0x60;
            }


            pub mod CNmTwoBoneIKTask {
                pub const m_nEffectorBoneIdx: usize = 0x70;
                pub const m_nEffectorTargetBoneIdx: usize = 0x74;
                pub const m_targetTransform: usize = 0x80;
            }





            pub mod MotionBlendItem {
                pub const m_pChild: usize = 0x0;
                pub const m_flKeyValue: usize = 0x8;
            }





            pub mod CBoneConstraintPoseSpaceMorph {
                pub const m_sBoneName: usize = 0x20;
                pub const m_sAttachmentName: usize = 0x28;
                pub const m_outputMorph: usize = 0x30;
                pub const m_inputList: usize = 0x48;
                pub const m_bClamp: usize = 0x60;
            }






            pub mod CFloatAnimParameter {
                pub const m_fDefaultValue: usize = 0x80;
                pub const m_fMinValue: usize = 0x84;
                pub const m_fMaxValue: usize = 0x88;
                pub const m_bInterpolate: usize = 0x8C;
            }







            pub mod CNmContactAudioActionVData {
            }





            pub mod CStateActionUpdater {
                pub const m_pAction: usize = 0x0;
                pub const m_eBehavior: usize = 0x8;
            }





            pub mod CPlayerInputAnimMotorUpdater {
                pub const m_sampleTimes: usize = 0x20;
                pub const m_flSpringConstant: usize = 0x3C;
                pub const m_flAnticipationDistance: usize = 0x40;
                pub const m_hAnticipationPosParam: usize = 0x44;
                pub const m_hAnticipationHeadingParam: usize = 0x46;
                pub const m_bUseAcceleration: usize = 0x48;
            }





            pub mod CRenderSkeleton {
                pub const m_bones: usize = 0x0;
                pub const m_boneParents: usize = 0x30;
                pub const m_nBoneWeightCount: usize = 0x48;
            }





            pub mod CSeqIKLock {
                pub const m_flPosWeight: usize = 0x0;
                pub const m_flAngleWeight: usize = 0x4;
                pub const m_nLocalBone: usize = 0x8;
                pub const m_bBonesOrientedAlongPositiveX: usize = 0xA;
            }





            pub mod CAnimParamHandleMap {
                pub const m_list: usize = 0x0;
            }





            pub mod CNmFloatClampNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_clampRange: usize = 0x14;
            }


            pub mod PulseRuntimeCellIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CNmExternalPoseNode__CDefinition {
                pub const m_bShouldSampleRootMotion: usize = 0x10;
            }





            pub mod CAnimDesc {
                pub const m_name: usize = 0x0;
                pub const m_flags: usize = 0x10;
                pub const fps: usize = 0x18;
                pub const m_Data: usize = 0x20;
                pub const m_movementArray: usize = 0xF8;
                pub const m_xInitialOffset: usize = 0x110;
                pub const m_eventArray: usize = 0x130;
                pub const m_activityArray: usize = 0x148;
                pub const m_hierarchyArray: usize = 0x160;
                pub const framestalltime: usize = 0x178;
                pub const m_vecRootMin: usize = 0x17C;
                pub const m_vecRootMax: usize = 0x188;
                pub const m_vecBoneWorldMin: usize = 0x198;
                pub const m_vecBoneWorldMax: usize = 0x1B0;
                pub const m_sequenceParams: usize = 0x1C8;
            }





            pub mod CNmRootMotionOverrideNode__CDefinition {
                pub const m_desiredMovingVelocityNodeIdx: usize = 0x18;
                pub const m_desiredFacingDirectionNodeIdx: usize = 0x1A;
                pub const m_linearVelocityLimitNodeIdx: usize = 0x1C;
                pub const m_angularVelocityLimitNodeIdx: usize = 0x1E;
                pub const m_enabledNodeIdx: usize = 0x20;
                pub const m_maxLinearVelocity: usize = 0x24;
                pub const m_maxAngularVelocityRadians: usize = 0x28;
                pub const m_overrideFlags: usize = 0x2C;
            }





            pub mod CNmTargetWarpNode__CDefinition {
                pub const m_nClipReferenceNodeIdx: usize = 0x10;
                pub const m_nTargetValueNodeIdx: usize = 0x12;
                pub const m_samplingMode: usize = 0x14;
                pub const m_targetUpdateRule: usize = 0x15;
                pub const m_bAlignWithTargetAtLastWarpEvent: usize = 0x16;
                pub const m_flSamplingPositionErrorThresholdSq: usize = 0x18;
                pub const m_flMaxTangentLength: usize = 0x1C;
                pub const m_flLerpFallbackDistanceThreshold: usize = 0x20;
                pub const m_flTargetUpdateDistanceThreshold: usize = 0x24;
                pub const m_flTargetUpdateAngleThresholdRadians: usize = 0x28;
                pub const m_alignmentBoneID: usize = 0x30;
            }





            pub mod CPhysSurfacePropertiesPhysics {
                pub const m_friction: usize = 0x0;
                pub const m_elasticity: usize = 0x4;
                pub const m_density: usize = 0x8;
                pub const m_thickness: usize = 0xC;
                pub const m_softContactFrequency: usize = 0x10;
                pub const m_softContactDampingRatio: usize = 0x14;
            }





            pub mod CAnimationGraphVisualizerPie {
                pub const m_vWsCenter: usize = 0x40;
                pub const m_vWsStart: usize = 0x50;
                pub const m_vWsEnd: usize = 0x60;
                pub const m_Color: usize = 0x70;
            }





            pub mod NmFloatCurveCompressionSettings_t {
                pub const m_range: usize = 0x0;
                pub const m_bIsStatic: usize = 0x8;
            }





            pub mod CBoneConstraintDotToMorph {
                pub const m_sBoneName: usize = 0x20;
                pub const m_sTargetBoneName: usize = 0x28;
                pub const m_sMorphChannelName: usize = 0x30;
                pub const m_flRemap: usize = 0x38;
            }





            pub mod CPointConstraint {
            }





            pub mod CCurrentRotationVelocityMetricEvaluator {
            }





            pub mod TraceSettings_t {
                pub const m_flTraceHeight: usize = 0x0;
                pub const m_flTraceRadius: usize = 0x4;
            }





            pub mod ParamSpanSample_t {
                pub const m_value: usize = 0x0;
                pub const m_flCycle: usize = 0x14;
            }


            pub mod CNmFollowBoneTask {
            }





            pub mod VPhysXConstraintParams_t {
                pub const m_nType: usize = 0x0;
                pub const m_nTranslateMotion: usize = 0x1;
                pub const m_nRotateMotion: usize = 0x2;
                pub const m_nFlags: usize = 0x3;
                pub const m_anchor: usize = 0x4;
                pub const m_axes: usize = 0x1C;
                pub const m_maxForce: usize = 0x3C;
                pub const m_maxTorque: usize = 0x40;
                pub const m_linearLimitValue: usize = 0x44;
                pub const m_linearLimitRestitution: usize = 0x48;
                pub const m_linearLimitSpring: usize = 0x4C;
                pub const m_linearLimitDamping: usize = 0x50;
                pub const m_twistLowLimitValue: usize = 0x54;
                pub const m_twistLowLimitRestitution: usize = 0x58;
                pub const m_twistLowLimitSpring: usize = 0x5C;
                pub const m_twistLowLimitDamping: usize = 0x60;
                pub const m_twistHighLimitValue: usize = 0x64;
                pub const m_twistHighLimitRestitution: usize = 0x68;
                pub const m_twistHighLimitSpring: usize = 0x6C;
                pub const m_twistHighLimitDamping: usize = 0x70;
                pub const m_swing1LimitValue: usize = 0x74;
                pub const m_swing1LimitRestitution: usize = 0x78;
                pub const m_swing1LimitSpring: usize = 0x7C;
                pub const m_swing1LimitDamping: usize = 0x80;
                pub const m_swing2LimitValue: usize = 0x84;
                pub const m_swing2LimitRestitution: usize = 0x88;
                pub const m_swing2LimitSpring: usize = 0x8C;
                pub const m_swing2LimitDamping: usize = 0x90;
                pub const m_goalPosition: usize = 0x94;
                pub const m_goalOrientation: usize = 0xA0;
                pub const m_goalAngularVelocity: usize = 0xB0;
                pub const m_driveSpringX: usize = 0xBC;
                pub const m_driveSpringY: usize = 0xC0;
                pub const m_driveSpringZ: usize = 0xC4;
                pub const m_driveDampingX: usize = 0xC8;
                pub const m_driveDampingY: usize = 0xCC;
                pub const m_driveDampingZ: usize = 0xD0;
                pub const m_driveSpringTwist: usize = 0xD4;
                pub const m_driveSpringSwing: usize = 0xD8;
                pub const m_driveSpringSlerp: usize = 0xDC;
                pub const m_driveDampingTwist: usize = 0xE0;
                pub const m_driveDampingSwing: usize = 0xE4;
                pub const m_driveDampingSlerp: usize = 0xE8;
                pub const m_solverIterationCount: usize = 0xEC;
                pub const m_projectionLinearTolerance: usize = 0xF0;
                pub const m_projectionAngularTolerance: usize = 0xF4;
            }





            pub mod CNmFloatComparisonNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_nComparandValueNodeIdx: usize = 0x12;
                pub const m_comparison: usize = 0x14;
                pub const m_flEpsilon: usize = 0x18;
                pub const m_flComparisonValue: usize = 0x1C;
            }





            pub mod CStateUpdateData {
                pub const m_name: usize = 0x0;
                pub const m_hScript: usize = 0x8;
                pub const m_transitionIndices: usize = 0x10;
                pub const m_actions: usize = 0x28;
                pub const m_stateID: usize = 0x40;
                pub const m_bIsStartState: usize = 0x0;
                pub const m_bIsEndState: usize = 0x0;
                pub const m_bIsPassthrough: usize = 0x0;
                pub const m_bIsPassthroughRootMotion: usize = 0x0;
                pub const m_bPreEvaluatePassthroughTransitionPath: usize = 0x0;
            }





            pub mod CTurnHelperInstanceData {
                pub const m_turnAmount: usize = 0x0;
                pub const m_turnStartTime: usize = 0x4;
                pub const m_duration: usize = 0x8;
            }


            pub mod CNmTargetValueNode__CDefinition {
            }





            pub mod COrientConstraint {
            }





            pub mod CCycleClipInstanceData {
                pub const m_flCycle: usize = 0x0;
                pub const m_flPrevCycle: usize = 0xC;
            }


            pub mod PulseRuntimeTempVarBankIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CMoverUpdateNode {
                pub const m_damping: usize = 0x78;
                pub const m_facingTarget: usize = 0x90;
                pub const m_hMoveVecParam: usize = 0x94;
                pub const m_hMoveHeadingParam: usize = 0x96;
                pub const m_hTurnToFaceParam: usize = 0x98;
                pub const m_flTurnToFaceOffset: usize = 0x9C;
                pub const m_flTurnToFaceLimit: usize = 0xA0;
                pub const m_bAdditive: usize = 0xA4;
                pub const m_bApplyMovement: usize = 0xA5;
                pub const m_bOrientMovement: usize = 0xA6;
                pub const m_bApplyRotation: usize = 0xA7;
                pub const m_bLimitOnly: usize = 0xA8;
            }





            pub mod CNmLayerBlendNode__CDefinition {
                pub const m_nBaseNodeIdx: usize = 0x10;
                pub const m_bOnlySampleBaseRootMotion: usize = 0x12;
                pub const m_layerDefinition: usize = 0x18;
            }





            pub mod CNmFootIKNode__CDefinition {
                pub const m_leftEffectorBoneID: usize = 0x18;
                pub const m_rightEffectorBoneID: usize = 0x20;
                pub const m_nLeftTargetNodeIdx: usize = 0x28;
                pub const m_nRightTargetNodeIdx: usize = 0x2A;
                pub const m_nEnabledNodeIdx: usize = 0x2C;
                pub const m_flBlendTimeSeconds: usize = 0x30;
                pub const m_blendMode: usize = 0x34;
                pub const m_bIsTargetInWorldSpace: usize = 0x35;
            }





            pub mod CAnimMotorUpdaterBase {
                pub const m_name: usize = 0x10;
                pub const m_bDefault: usize = 0x18;
            }





            pub mod JiggleBoneSettingsList_t {
                pub const m_boneSettings: usize = 0x0;
            }





            pub mod CSubtractUpdateNode {
                pub const m_footMotionTiming: usize = 0x94;
                pub const m_bApplyToFootMotion: usize = 0x98;
                pub const m_bApplyChannelsSeparately: usize = 0x99;
                pub const m_bUseModelSpace: usize = 0x9A;
            }


            pub mod PulseGraphInstanceID_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CNmFloatRemapNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_inputRange: usize = 0x14;
                pub const m_outputRange: usize = 0x1C;
            }





            pub mod CPoseHandle {
                pub const m_nIndex: usize = 0x0;
                pub const m_eType: usize = 0x2;
            }





            pub mod CNmFootstepEventIDNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_eventConditionRules: usize = 0x14;
            }





            pub mod CSolveIKChainUpdateNode {
                pub const m_targetHandles: usize = 0x70;
                pub const m_opFixedData: usize = 0x88;
            }





            pub mod CNmOrNode__CDefinition {
                pub const m_conditionNodeIndices: usize = 0x10;
            }





            pub mod CSeqCmdSeqDesc {
                pub const m_sName: usize = 0x0;
                pub const m_flags: usize = 0x10;
                pub const m_transition: usize = 0x1C;
                pub const m_nFrameRangeSequence: usize = 0x24;
                pub const m_nFrameCount: usize = 0x26;
                pub const m_flFPS: usize = 0x28;
                pub const m_nSubCycles: usize = 0x2C;
                pub const m_numLocalResults: usize = 0x2E;
                pub const m_cmdLayerArray: usize = 0x30;
                pub const m_eventArray: usize = 0x48;
                pub const m_activityArray: usize = 0x60;
                pub const m_poseSettingArray: usize = 0x78;
            }





            pub mod CBoneMaskUpdateNode {
                pub const m_nWeightListIndex: usize = 0x94;
                pub const m_flRootMotionBlend: usize = 0x98;
                pub const m_blendSpace: usize = 0x9C;
                pub const m_footMotionTiming: usize = 0xA0;
                pub const m_bUseBlendScale: usize = 0xA4;
                pub const m_blendValueSource: usize = 0xA8;
                pub const m_hBlendParameter: usize = 0xAC;
            }





            pub mod CLeafUpdateNode {
            }





            pub mod CPulse_Constant {
                pub const m_Type: usize = 0x0;
                pub const m_Value: usize = 0x18;
            }






            pub mod CParticleFloatInput {
                pub const m_nType: usize = 0x10;
                pub const m_nMapType: usize = 0x14;
                pub const m_flLiteralValue: usize = 0x18;
                pub const m_NamedValue: usize = 0x20;
                pub const m_nControlPoint: usize = 0x60;
                pub const m_nScalarAttribute: usize = 0x64;
                pub const m_nVectorAttribute: usize = 0x68;
                pub const m_nVectorComponent: usize = 0x6C;
                pub const m_bReverseOrder: usize = 0x70;
                pub const m_flRandomMin: usize = 0x74;
                pub const m_flRandomMax: usize = 0x78;
                pub const m_bHasRandomSignFlip: usize = 0x7C;
                pub const m_nRandomSeed: usize = 0x80;
                pub const m_nRandomMode: usize = 0x84;
                pub const m_strSnapshotSubset: usize = 0x90;
                pub const m_flLOD0: usize = 0x98;
                pub const m_flLOD1: usize = 0x9C;
                pub const m_flLOD2: usize = 0xA0;
                pub const m_flLOD3: usize = 0xA4;
                pub const m_nNoiseInputVectorAttribute: usize = 0xA8;
                pub const m_flNoiseOutputMin: usize = 0xAC;
                pub const m_flNoiseOutputMax: usize = 0xB0;
                pub const m_flNoiseScale: usize = 0xB4;
                pub const m_vecNoiseOffsetRate: usize = 0xB8;
                pub const m_flNoiseOffset: usize = 0xC4;
                pub const m_nNoiseOctaves: usize = 0xC8;
                pub const m_nNoiseTurbulence: usize = 0xCC;
                pub const m_nNoiseType: usize = 0xD0;
                pub const m_nNoiseModifier: usize = 0xD4;
                pub const m_flNoiseTurbulenceScale: usize = 0xD8;
                pub const m_flNoiseTurbulenceMix: usize = 0xDC;
                pub const m_flNoiseImgPreviewScale: usize = 0xE0;
                pub const m_bNoiseImgPreviewLive: usize = 0xE4;
                pub const m_flNoCameraFallback: usize = 0xF0;
                pub const m_bUseBoundsCenter: usize = 0xF4;
                pub const m_nInputMode: usize = 0xF8;
                pub const m_flMultFactor: usize = 0xFC;
                pub const m_flInput0: usize = 0x100;
                pub const m_flInput1: usize = 0x104;
                pub const m_flOutput0: usize = 0x108;
                pub const m_flOutput1: usize = 0x10C;
                pub const m_flNotchedRangeMin: usize = 0x110;
                pub const m_flNotchedRangeMax: usize = 0x114;
                pub const m_flNotchedOutputOutside: usize = 0x118;
                pub const m_flNotchedOutputInside: usize = 0x11C;
                pub const m_nRoundType: usize = 0x120;
                pub const m_nBiasType: usize = 0x124;
                pub const m_flBiasParameter: usize = 0x128;
                pub const m_Curve: usize = 0x130;
                pub const m_flCompareValue: usize = 0x170;
            }





            pub mod SolveIKChainPoseOpFixedSettings_t {
                pub const m_ChainsToSolveData: usize = 0x0;
            }





            pub mod CNmEntityAttributeFloatEvent {
                pub const m_FloatValue: usize = 0x38;
            }





            pub mod CNmIDSelectorNode__CDefinition {
                pub const m_conditionNodeIndices: usize = 0x10;
                pub const m_values: usize = 0x28;
                pub const m_defaultValue: usize = 0x58;
            }





            pub mod TwoBoneIKSettings_t {
                pub const m_endEffectorType: usize = 0x0;
                pub const m_endEffectorAttachment: usize = 0x10;
                pub const m_targetType: usize = 0x90;
                pub const m_targetAttachment: usize = 0xA0;
                pub const m_targetBoneIndex: usize = 0x120;
                pub const m_hPositionParam: usize = 0x124;
                pub const m_hRotationParam: usize = 0x126;
                pub const m_bAlwaysUseFallbackHinge: usize = 0x128;
                pub const m_vLsFallbackHingeAxis: usize = 0x130;
                pub const m_nFixedBoneIndex: usize = 0x140;
                pub const m_nMiddleBoneIndex: usize = 0x144;
                pub const m_nEndBoneIndex: usize = 0x148;
                pub const m_bMatchTargetOrientation: usize = 0x14C;
                pub const m_bConstrainTwist: usize = 0x14D;
                pub const m_flMaxTwist: usize = 0x150;
            }


            pub mod CNmCachedPoseWriteTask {
            }





            pub mod CAnimUpdateSharedData {
                pub const m_nodes: usize = 0x10;
                pub const m_nodeIndexMap: usize = 0x28;
                pub const m_components: usize = 0x48;
                pub const m_pParamListUpdater: usize = 0x60;
                pub const m_pTagManagerUpdater: usize = 0x68;
                pub const m_scriptManager: usize = 0x70;
                pub const m_settings: usize = 0x78;
                pub const m_pStaticPoseCache: usize = 0xA8;
                pub const m_pSkeleton: usize = 0xB0;
                pub const m_rootNodePath: usize = 0xB8;
            }





            pub mod CAnimAttachment {
                pub const m_influenceRotations: usize = 0x0;
                pub const m_influenceOffsets: usize = 0x30;
                pub const m_influenceIndices: usize = 0x60;
                pub const m_influenceWeights: usize = 0x6C;
                pub const m_numInfluences: usize = 0x78;
            }





            pub mod CFootTrajectories {
                pub const m_trajectories: usize = 0x0;
            }





            pub mod CNmIDComparisonNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
                pub const m_comparison: usize = 0x12;
                pub const m_comparisionIDs: usize = 0x18;
            }





            pub mod PairedSequence_t {
                pub const m_sRole: usize = 0x0;
                pub const m_sSequenceName: usize = 0x8;
                pub const m_hSequence: usize = 0x10;
            }





            pub mod CEditableMotionGraph {
            }





            pub mod CNmConstFloatNode__CDefinition {
                pub const m_flValue: usize = 0x10;
            }






            pub mod CStringAnimTag {
            }






            pub mod CBoolAnimParameter {
                pub const m_bDefaultValue: usize = 0x80;
            }






            pub mod CRagdollAnimTag {
                pub const m_profileName: usize = 0x58;
            }





            pub mod CMotionNode {
                pub const m_name: usize = 0x18;
                pub const m_id: usize = 0x20;
            }





            pub mod CNmStateMachineNode__CDefinition {
                pub const m_stateDefinitions: usize = 0x10;
                pub const m_nDefaultStateIndex: usize = 0x130;
            }






            pub mod CBodyGroupAnimTag {
                pub const m_nPriority: usize = 0x58;
                pub const m_bodyGroupSettings: usize = 0x60;
            }


            pub mod CNmModelSpaceBlendTask {
            }





            pub mod CNmZeroPoseNode__CDefinition {
            }





            pub mod CNmOrientationWarpNode__CDefinition {
                pub const m_nClipReferenceNodeIdx: usize = 0x10;
                pub const m_nTargetValueNodeIdx: usize = 0x12;
                pub const m_bIsOffsetNode: usize = 0x14;
                pub const m_bIsOffsetRelativeToCharacter: usize = 0x15;
                pub const m_bWarpTranslation: usize = 0x16;
                pub const m_alignmentMode: usize = 0x17;
                pub const m_samplingMode: usize = 0x18;
            }





            pub mod AnimParamID {
                pub const m_id: usize = 0x0;
            }





            pub mod CNmBoneMaskNode__CDefinition {
                pub const m_boneMaskID: usize = 0x10;
            }





            pub mod ModelAnimGraph2Ref_t {
                pub const m_sIdentifier: usize = 0x0;
                pub const m_hGraph: usize = 0x8;
            }





            pub mod AnimationDecodeDebugDump_t {
                pub const m_processingType: usize = 0x0;
                pub const m_elems: usize = 0x8;
            }





            pub mod CNmVirtualParameterIDNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CSeqScaleSet {
                pub const m_sName: usize = 0x0;
                pub const m_bRootOffset: usize = 0x10;
                pub const m_vRootOffset: usize = 0x14;
                pub const m_nLocalBoneArray: usize = 0x20;
                pub const m_flBoneScaleArray: usize = 0x38;
            }


            pub mod PulseRuntimeCallInfoIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CDirectionalBlendUpdateNode {
                pub const m_hSequences: usize = 0x5C;
                pub const m_damping: usize = 0x80;
                pub const m_blendValueSource: usize = 0x98;
                pub const m_paramIndex: usize = 0x9C;
                pub const m_playbackSpeed: usize = 0xA0;
                pub const m_duration: usize = 0xA4;
                pub const m_bLoop: usize = 0xA8;
                pub const m_bLockBlendOnReset: usize = 0xA9;
            }





            pub mod CNmGraphDefinition__ReferencedGraphSlot_t {
                pub const m_nNodeIdx: usize = 0x0;
                pub const m_dataSlotIdx: usize = 0x2;
            }





            pub mod ParamSpan_t {
                pub const m_samples: usize = 0x0;
                pub const m_hParam: usize = 0x18;
                pub const m_eParamType: usize = 0x1A;
                pub const m_flStartCycle: usize = 0x1C;
                pub const m_flEndCycle: usize = 0x20;
            }





            pub mod CFootStepTriggerUpdateNode {
                pub const m_triggers: usize = 0x70;
                pub const m_flTolerance: usize = 0x8C;
            }


            pub mod IKTargetSettings_t {
                pub const m_TargetSource: usize = 0x0;
                pub const m_Bone: usize = 0x8;
                pub const m_AnimgraphParameterNamePosition: usize = 0x18;
                pub const m_AnimgraphParameterNameOrientation: usize = 0x1C;
                pub const m_TargetCoordSystem: usize = 0x20;
            }





            pub mod CModelConfigElement_SetRenderColor {
                pub const m_Color: usize = 0x48;
            }


            pub mod CNmAdditiveBlendTask {
            }





            pub mod CNmAnimationPoseNode__CDefinition {
                pub const m_nPoseTimeValueNodeIdx: usize = 0x10;
                pub const m_nDataSlotIdx: usize = 0x12;
                pub const m_inputTimeRemapRange: usize = 0x14;
                pub const m_flUserSpecifiedTime: usize = 0x1C;
                pub const m_bUseFramesAsInput: usize = 0x20;
            }





            pub mod CMotionSearchDB {
                pub const m_rootNode: usize = 0x0;
                pub const m_residualQuantizer: usize = 0x80;
                pub const m_codeIndices: usize = 0xA0;
            }





            pub mod CMotionNodeBlend1D {
                pub const m_blendItems: usize = 0x28;
                pub const m_nParamIndex: usize = 0x40;
            }





            pub mod CNmCurrentSyncEventNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_infoType: usize = 0x12;
            }





            pub mod CNmControlParameterTargetNode__CDefinition {
            }





            pub mod SkeletonBoneBounds_t {
                pub const m_vecCenter: usize = 0x0;
                pub const m_vecSize: usize = 0xC;
            }





            pub mod CTwoBoneIKUpdateNode {
                pub const m_opFixedData: usize = 0x70;
            }





            pub mod VPhysXBodyPart_t {
                pub const m_nFlags: usize = 0x0;
                pub const m_flMass: usize = 0x4;
                pub const m_rnShape: usize = 0x8;
                pub const m_nCollisionAttributeIndex: usize = 0x70;
                pub const m_nReserved: usize = 0x72;
                pub const m_flInertiaScale: usize = 0x74;
                pub const m_flLinearDamping: usize = 0x78;
                pub const m_flAngularDamping: usize = 0x7C;
                pub const m_flLinearDrag: usize = 0x80;
                pub const m_flAngularDrag: usize = 0x84;
                pub const m_bOverrideMassCenter: usize = 0x88;
                pub const m_vMassCenterOverride: usize = 0x8C;
            }


            pub mod PulseRuntimeChunkIndex_t {
                pub const m_Value: usize = 0x0;
            }






            pub mod CTaskHandshakeAnimTag {
            }





            pub mod CFollowPathUpdateNode {
                pub const m_flBlendOutTime: usize = 0x74;
                pub const m_bBlockNonPathMovement: usize = 0x78;
                pub const m_bStopFeetAtGoal: usize = 0x79;
                pub const m_bScaleSpeed: usize = 0x7A;
                pub const m_flScale: usize = 0x7C;
                pub const m_flMinAngle: usize = 0x80;
                pub const m_flMaxAngle: usize = 0x84;
                pub const m_flSpeedScaleBlending: usize = 0x88;
                pub const m_turnDamping: usize = 0x90;
                pub const m_facingTarget: usize = 0xA8;
                pub const m_hParam: usize = 0xAC;
                pub const m_flTurnToFaceOffset: usize = 0xB0;
                pub const m_bTurnToFace: usize = 0xB4;
            }





            pub mod AimMatrixOpFixedSettings_t {
                pub const m_attachment: usize = 0x0;
                pub const m_damping: usize = 0x80;
                pub const m_poseCacheHandles: usize = 0x98;
                pub const m_eBlendMode: usize = 0xC0;
                pub const m_flMaxYawAngle: usize = 0xC4;
                pub const m_flMaxPitchAngle: usize = 0xC8;
                pub const m_nSequenceMaxFrame: usize = 0xCC;
                pub const m_nBoneMaskIndex: usize = 0xD0;
                pub const m_bTargetIsPosition: usize = 0xD4;
                pub const m_bUseBiasAndClamp: usize = 0xD5;
                pub const m_flBiasAndClampYawOffset: usize = 0xD8;
                pub const m_flBiasAndClampPitchOffset: usize = 0xDC;
                pub const m_biasAndClampBlendCurve: usize = 0xE0;
            }





            pub mod CAnimScriptComponentUpdater {
                pub const m_hScript: usize = 0x30;
            }





            pub mod CRagdollUpdateNode {
                pub const m_nWeightListIndex: usize = 0x70;
                pub const m_poseControlMethod: usize = 0x74;
            }





            pub mod CBoneConstraintBase {
            }





            pub mod CPathAnimMotorUpdater {
            }






            pub mod CMaterialAttributeAnimTag {
                pub const m_AttributeName: usize = 0x58;
                pub const m_AttributeType: usize = 0x60;
                pub const m_flValue: usize = 0x64;
                pub const m_Color: usize = 0x68;
            }





            pub mod CNmFootEventConditionNode__CDefinition {
                pub const m_nSourceStateNodeIdx: usize = 0x10;
                pub const m_phaseCondition: usize = 0x12;
                pub const m_eventConditionRules: usize = 0x14;
            }





            pub mod CNmFloatChannelSet_t {
                pub const m_ID: usize = 0x0;
                pub const m_channelIDs: usize = 0x8;
            }





            pub mod CNmFootEvent {
                pub const m_phase: usize = 0x18;
            }





            pub mod CPhysSurfacePropertiesAudio {
                pub const m_reflectivity: usize = 0x0;
                pub const m_hardnessFactor: usize = 0x4;
                pub const m_roughnessFactor: usize = 0x8;
                pub const m_roughThreshold: usize = 0xC;
                pub const m_hardThreshold: usize = 0x10;
                pub const m_hardVelocityThreshold: usize = 0x14;
                pub const m_flStaticImpactVolume: usize = 0x18;
                pub const m_flOcclusionFactor: usize = 0x1C;
            }





            pub mod CSeqAutoLayer {
                pub const m_nLocalReference: usize = 0x0;
                pub const m_nLocalPose: usize = 0x2;
                pub const m_flags: usize = 0x4;
                pub const m_start: usize = 0xC;
                pub const m_peak: usize = 0x10;
                pub const m_tail: usize = 0x14;
                pub const m_end: usize = 0x18;
            }





            pub mod ModelEmbeddedMesh_t {
                pub const m_Name: usize = 0x0;
                pub const m_nMeshIndex: usize = 0x10;
                pub const m_nDataBlock: usize = 0x14;
                pub const m_nMorphBlock: usize = 0x18;
                pub const m_vertexBuffers: usize = 0x20;
                pub const m_indexBuffers: usize = 0x38;
                pub const m_toolsBuffers: usize = 0x50;
                pub const m_nVBIBBlock: usize = 0x68;
                pub const m_nToolsVBBlock: usize = 0x6C;
            }





            pub mod PhysSoftbodyDesc_t {
                pub const m_ParticleBoneHash: usize = 0x0;
                pub const m_Particles: usize = 0x18;
                pub const m_Springs: usize = 0x30;
                pub const m_Capsules: usize = 0x48;
                pub const m_InitPose: usize = 0x60;
                pub const m_ParticleBoneName: usize = 0x78;
            }





            pub mod CPulseRuntimeMethodArg {
                pub const m_Name: usize = 0x0;
                pub const m_Description: usize = 0x38;
                pub const m_Type: usize = 0x40;
            }





            pub mod CAnimSequenceParams {
                pub const m_flFadeInTime: usize = 0x0;
                pub const m_flFadeOutTime: usize = 0x4;
            }





            pub mod CTargetWarpUpdateNode {
                pub const m_eAngleMode: usize = 0x74;
                pub const m_hTargetPositionParameter: usize = 0x78;
                pub const m_hTargetUpVectorParameter: usize = 0x7A;
                pub const m_hTargetFacePositionParameter: usize = 0x7C;
                pub const m_hMoveHeadingParameter: usize = 0x7E;
                pub const m_hDesiredMoveHeadingParameter: usize = 0x80;
                pub const m_eCorrectionMethod: usize = 0x84;
                pub const m_eTargetWarpTimingMethod: usize = 0x88;
                pub const m_bTargetFacePositionIsWorldSpace: usize = 0x8C;
                pub const m_bTargetPositionIsWorldSpace: usize = 0x8D;
                pub const m_bOnlyWarpWhenTagIsFound: usize = 0x8E;
                pub const m_bWarpOrientationDuringTranslation: usize = 0x8F;
                pub const m_bWarpAroundCenter: usize = 0x90;
                pub const m_flMaxAngle: usize = 0x94;
            }





            pub mod CNmVirtualParameterBoolNode__CDefinition {
                pub const m_nChildNodeIdx: usize = 0x10;
            }





            pub mod CFollowTargetUpdateNode {
                pub const m_opFixedData: usize = 0x70;
                pub const m_hParameterPosition: usize = 0x88;
                pub const m_hParameterOrientation: usize = 0x8A;
            }


            pub mod PulseRuntimeStateOffset_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CCPPScriptComponentUpdater {
                pub const m_scriptsToRun: usize = 0x30;
            }





            pub mod NetVarConfigIndex {
                pub const m_index: usize = 0x0;
            }





            pub mod CAnimData {
                pub const m_name: usize = 0x10;
                pub const m_animArray: usize = 0x20;
                pub const m_decoderArray: usize = 0x38;
                pub const m_nMaxUniqueFrameIndex: usize = 0x50;
                pub const m_segmentArray: usize = 0x58;
            }


            pub mod IKSolverSettings_t {
                pub const m_SolverType: usize = 0x0;
                pub const m_nNumIterations: usize = 0x4;
                pub const m_EndEffectorRotationFixUpMode: usize = 0x8;
            }





            pub mod CBinaryUpdateNode {
                pub const m_pChild1: usize = 0x60;
                pub const m_pChild2: usize = 0x70;
                pub const m_timingBehavior: usize = 0x80;
                pub const m_flTimingBlend: usize = 0x84;
                pub const m_bResetChild1: usize = 0x88;
                pub const m_bResetChild2: usize = 0x89;
            }





            pub mod CBlendNodeInstanceData {
                pub const m_dampedValue: usize = 0x0;
                pub const m_flCycle: usize = 0x4;
                pub const m_flCycleZeroTime: usize = 0x8;
                pub const m_flPlaybackRate: usize = 0xC;
                pub const m_flBlendValue: usize = 0x10;
                pub const m_flDuration: usize = 0x1C;
                pub const m_resetCount: usize = 0x20;
            }





            pub mod CNmParameterizedBlendNode__BlendRange_t {
                pub const m_nInputIdx0: usize = 0x0;
                pub const m_nInputIdx1: usize = 0x2;
                pub const m_parameterValueRange: usize = 0x4;
            }





            pub mod CAnimKeyData {
                pub const m_name: usize = 0x0;
                pub const m_boneArray: usize = 0x10;
                pub const m_userArray: usize = 0x28;
                pub const m_morphArray: usize = 0x40;
                pub const m_nChannelElements: usize = 0x58;
                pub const m_dataChannelArray: usize = 0x60;
            }


            pub mod AttachmentHandle_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod CAnimMorphDifference {
                pub const m_name: usize = 0x0;
            }





            pub mod FootFixedData_t {
                pub const m_vToeOffset: usize = 0x0;
                pub const m_vHeelOffset: usize = 0x10;
                pub const m_nTargetBoneIndex: usize = 0x20;
                pub const m_nAnkleBoneIndex: usize = 0x24;
                pub const m_nIKAnchorBoneIndex: usize = 0x28;
                pub const m_ikChainIndex: usize = 0x2C;
                pub const m_flMaxIKLength: usize = 0x30;
                pub const m_nFootIndex: usize = 0x34;
                pub const m_nTagIndex: usize = 0x38;
                pub const m_flMaxRotationLeft: usize = 0x3C;
                pub const m_flMaxRotationRight: usize = 0x40;
            }





            pub mod CMotionGraphGroup {
                pub const m_searchDB: usize = 0x0;
                pub const m_motionGraphs: usize = 0xB8;
                pub const m_motionGraphConfigs: usize = 0xD0;
                pub const m_sampleToConfig: usize = 0xE8;
                pub const m_hIsActiveScript: usize = 0x100;
            }





            pub mod CPulse_InstructionDebug {
                pub const m_nFlowNodeID: usize = 0x0;
                pub const m_nValueNodeID: usize = 0x4;
                pub const m_SequencePointName: usize = 0x8;
            }





            pub mod CNmVectorNegateNode__CDefinition {
                pub const m_nInputValueNodeIdx: usize = 0x10;
            }





            pub mod CNmSyncTrack__Event_t {
                pub const m_ID: usize = 0x0;
                pub const m_startTime: usize = 0x8;
                pub const m_duration: usize = 0xC;
            }






            pub mod CParticleCollectionRendererVecInput {
            }





            pub mod CNmTarget {
                pub const m_transform: usize = 0x0;
                pub const m_boneID: usize = 0x20;
                pub const m_bIsBoneTarget: usize = 0x28;
                pub const m_bIsUsingBoneSpaceOffsets: usize = 0x29;
                pub const m_bHasOffsets: usize = 0x2A;
                pub const m_bIsSet: usize = 0x2B;
            }





            pub mod CNmControlParameterIDNode__CDefinition {
            }





            pub mod CNmBodyGroupEvent {
                pub const m_target: usize = 0x18;
                pub const m_groupName: usize = 0x20;
                pub const m_choiceName: usize = 0x28;
            }





            pub mod CWayPointHelperUpdateNode {
                pub const m_flStartCycle: usize = 0x74;
                pub const m_flEndCycle: usize = 0x78;
                pub const m_bOnlyGoals: usize = 0x7C;
                pub const m_bPreventOvershoot: usize = 0x7D;
                pub const m_bPreventUndershoot: usize = 0x7E;
            }






            pub mod CMoodVData {
                pub const m_sModelName: usize = 0x0;
                pub const m_nMoodType: usize = 0xE0;
                pub const m_animationLayers: usize = 0xE8;
            }





            pub mod CModelConfigElement_AttachedModel {
                pub const m_InstanceName: usize = 0x48;
                pub const m_EntityClass: usize = 0x50;
                pub const m_hModel: usize = 0x58;
                pub const m_vOffset: usize = 0x60;
                pub const m_aAngOffset: usize = 0x6C;
                pub const m_AttachmentName: usize = 0x78;
                pub const m_LocalAttachmentOffsetName: usize = 0x80;
                pub const m_AttachmentType: usize = 0x88;
                pub const m_bBoneMergeFlex: usize = 0x8C;
                pub const m_bUserSpecifiedColor: usize = 0x8D;
                pub const m_bUserSpecifiedMaterialGroup: usize = 0x8E;
                pub const m_BodygroupOnOtherModels: usize = 0x90;
                pub const m_MaterialGroupOnOtherModels: usize = 0x98;
                pub const m_bCollideWithHierarchy: usize = 0xA0;
                pub const m_bCollideOutsideHierarchy: usize = 0xA1;
            }





            pub mod CAnimTagManagerUpdater {
                pub const m_tags: usize = 0x38;
            }





            pub mod CParticleProperty {
            }
        }
    }
}
