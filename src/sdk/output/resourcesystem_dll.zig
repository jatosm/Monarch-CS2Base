


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const resourcesystem_dll = struct {


            pub const NoiseStreamModifier_t = enum(u32) {
                NOISE_STREAM_MODIFIER_NONE = 0x0,
                NOISE_STREAM_MODIFIER_LINES = 0x1,
                NOISE_STREAM_MODIFIER_CLUMPS = 0x2,
                NOISE_STREAM_MODIFIER_RINGS = 0x3
            };


            pub const NoiseStreamTurbulence_t = enum(u32) {
                NOISE_STREAM_TURB_NONE = 0x0,
                NOISE_STREAM_TURB_HIGHLIGHT = 0x1,
                NOISE_STREAM_TURB_FEEDBACK = 0x2,
                NOISE_STREAM_TURB_LOOPY = 0x3,
                NOISE_STREAM_TURB_CONTRAST = 0x4,
                NOISE_STREAM_TURB_ALTERNATE = 0x5
            };


            pub const NoiseStreamType_t = enum(u32) {
                NOISE_STREAM_TYPE_PERLIN = 0x0,
                NOISE_STREAM_TYPE_SIMPLEX = 0x1,
                NOISE_STREAM_TYPE_WORLEY = 0x2,
                NOISE_STREAM_TYPE_CURL = 0x3,
                NOISE_STREAM_TYPE_NONE = 0x4
            };


            pub const FuseVariableType_t = enum(u8) {
                INVALID = 0x0,
                BOOL = 0x1,
                INT8 = 0x2,
                INT16 = 0x3,
                INT32 = 0x4,
                UINT8 = 0x5,
                UINT16 = 0x6,
                UINT32 = 0x7,
                FLOAT32 = 0x8
            };


            pub const FuseVariableAccess_t = enum(u8) {
                WRITABLE = 0x0,
                READ_ONLY = 0x1
            };





            pub const InfoForResourceTypeCResponseRulesList = struct {
            };


            pub const AABBWS_t = struct {
                pub const m_vMinBounds: usize = 0x0;
                pub const m_vMaxBounds: usize = 0xC;
            };





            pub const InfoForResourceTypeCDotaItemDefinitionResource = struct {
            };





            pub const InfoForResourceTypeCMorphSetData = struct {
            };





            pub const InfoForResourceTypeCVSoundStackScriptList = struct {
            };


            pub const PackedAABB_t = struct {
                pub const m_nPackedMin: usize = 0x0;
                pub const m_nPackedMax: usize = 0x4;
            };





            pub const InfoForResourceTypeCVPhysXSurfacePropertiesList = struct {
            };





            pub const InfoForResourceTypeManifestTestResource_t = struct {
            };





            pub const ConstantInfo_t = struct {
                pub const m_name: usize = 0x0;
                pub const m_nameToken: usize = 0x8;
                pub const m_flValue: usize = 0xC;
            };


            pub const FuseFunctionIndex_t = struct {
                pub const m_Value: usize = 0x0;
            };





            pub const InfoForResourceTypeCGcExportableExternalData = struct {
            };





            pub const InfoForResourceTypeIAnimGraphModelBinding = struct {
            };





            pub const InfoForResourceTypeCJavaScriptResource = struct {
            };





            pub const CFuseSymbolTable = struct {
                pub const m_constants: usize = 0x0;
                pub const m_variables: usize = 0x18;
                pub const m_functions: usize = 0x30;
                pub const m_constantMap: usize = 0x48;
                pub const m_variableMap: usize = 0x68;
                pub const m_functionMap: usize = 0x88;
            };





            pub const InfoForResourceTypeCRenderMesh = struct {
            };





            pub const InfoForResourceTypeCVoxelVisibility = struct {
            };





            pub const InfoForResourceTypeISmartProp = struct {
            };





            pub const InfoForResourceTypeCPhysAggregateData = struct {
            };





            pub const InfoForResourceTypeCNmClip = struct {
            };





            pub const InfoForResourceTypeWorld_t = struct {
            };





            pub const InfoForResourceTypeProceduralTestResource_t = struct {
            };


            pub const AABB_t = struct {
                pub const m_vMinBounds: usize = 0x0;
                pub const m_vMaxBounds: usize = 0xC;
            };





            pub const InfoForResourceTypeCPostProcessingResource = struct {
            };





            pub const VariableInfo_t = struct {
                pub const m_name: usize = 0x0;
                pub const m_nameToken: usize = 0x8;
                pub const m_nIndex: usize = 0xC;
                pub const m_nNumComponents: usize = 0xE;
                pub const m_eVarType: usize = 0xF;
                pub const m_eAccess: usize = 0x10;
            };





            pub const InfoForResourceTypeIParticleSnapshot = struct {
            };


            pub const FourQuaternions = struct {
                pub const x: usize = 0x0;
                pub const y: usize = 0x10;
                pub const z: usize = 0x20;
                pub const w: usize = 0x30;
            };





            pub const InfoForResourceTypeCPanoramaLayout = struct {
            };





            pub const InfoForResourceTypeCTypeScriptResource = struct {
            };





            pub const InfoForResourceTypeCChoreoSceneResource = struct {
            };





            pub const InfoForResourceTypeCNmSkeleton = struct {
            };





            pub const InfoForResourceTypeCTestResourceData = struct {
            };





            pub const InfoForResourceTypeCAnimationGroup = struct {
            };





            pub const InfoForResourceTypeCVSoundEventScriptList = struct {
            };





            pub const InfoForResourceTypeCVoiceContainerBase = struct {
            };





            pub const InfoForResourceTypeCPanoramaStyle = struct {
            };





            pub const InfoForResourceTypeCWorldNode = struct {
            };





            pub const InfoForResourceTypeCSurfaceGraph = struct {
            };





            pub const InfoForResourceTypeCCSGOEconItem = struct {
            };





            pub const InfoForResourceTypeCNmGraphDefinition = struct {
            };





            pub const CFuseProgram = struct {
                pub const m_programBuffer: usize = 0x0;
                pub const m_variablesRead: usize = 0x18;
                pub const m_variablesWritten: usize = 0x30;
                pub const m_nMaxTempVarsUsed: usize = 0x48;
            };





            pub const InfoForResourceTypeCCompositeMaterialKit = struct {
            };





            pub const InfoForResourceTypeCAnimData = struct {
            };





            pub const InfoForResourceTypeIMaterial2 = struct {
            };





            pub const InfoForResourceTypeCVDSPResource = struct {
            };





            pub const InfoForResourceTypeIVectorGraphic = struct {
            };





            pub const InfoForResourceTypeCPanoramaDynamicImages = struct {
            };





            pub const InfoForResourceTypeIPulseGraphDef = struct {
            };





            pub const InfoForResourceTypeCVDataItemDefs = struct {
            };





            pub const FunctionInfo_t = struct {
                pub const m_name: usize = 0x8;
                pub const m_nameToken: usize = 0x10;
                pub const m_nParamCount: usize = 0x14;
                pub const m_nIndex: usize = 0x18;
                pub const m_bIsPure: usize = 0x1A;
            };





            pub const InfoForResourceTypeCVDataResource = struct {
            };





            pub const NoiseOscillatorDef_t = struct {
                pub const m_flPhase: usize = 0x0;
                pub const m_flFrequency: usize = 0x4;
                pub const m_flAmplitude: usize = 0x8;
            };





            pub const InfoForResourceTypeCModel = struct {
            };





            pub const InfoForResourceTypeCDOTANovelsList = struct {
            };





            pub const NoiseStreamDef_t = struct {
                pub const m_nType: usize = 0x0;
                pub const m_nModifier: usize = 0x4;
                pub const m_nTurbulence: usize = 0x8;
                pub const m_flOutputMin: usize = 0xC;
                pub const m_flOutputMax: usize = 0x10;
                pub const m_flScale: usize = 0x14;
                pub const m_vOffsetRate: usize = 0x18;
                pub const m_flOffset: usize = 0x24;
                pub const m_nOctaves: usize = 0x28;
                pub const m_flTurbulenceScale: usize = 0x2C;
                pub const m_flTurbulenceMix: usize = 0x30;
                pub const m_Oscillators: usize = 0x38;
            };





            pub const InfoForResourceTypeCTextureBase = struct {
            };


            pub const FuseVariableIndex_t = struct {
                pub const m_Value: usize = 0x0;
            };





            pub const InfoForResourceTypeIParticleSystemDefinition = struct {
            };





            pub const InfoForResourceTypeCSequenceGroupData = struct {
            };





            pub const ManifestTestResource_t = struct {
                pub const m_name: usize = 0x0;
                pub const m_child: usize = 0x8;
            };





            pub const InfoForResourceTypeCEntityLump = struct {
            };





            pub const InfoForResourceTypeCDOTAPatchNotesList = struct {
            };
        };
    };
};
