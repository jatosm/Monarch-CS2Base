


#![allow(non_upper_case_globals, non_camel_case_types, non_snake_case, unused)]

pub mod cs2_dumper {
    pub mod schemas {



        pub mod resourcesystem_dll {


            #[repr(u32)]
            pub enum NoiseStreamModifier_t {
                NOISE_STREAM_MODIFIER_NONE = 0x0,
                NOISE_STREAM_MODIFIER_LINES = 0x1,
                NOISE_STREAM_MODIFIER_CLUMPS = 0x2,
                NOISE_STREAM_MODIFIER_RINGS = 0x3
            }


            #[repr(u32)]
            pub enum NoiseStreamTurbulence_t {
                NOISE_STREAM_TURB_NONE = 0x0,
                NOISE_STREAM_TURB_HIGHLIGHT = 0x1,
                NOISE_STREAM_TURB_FEEDBACK = 0x2,
                NOISE_STREAM_TURB_LOOPY = 0x3,
                NOISE_STREAM_TURB_CONTRAST = 0x4,
                NOISE_STREAM_TURB_ALTERNATE = 0x5
            }


            #[repr(u32)]
            pub enum NoiseStreamType_t {
                NOISE_STREAM_TYPE_PERLIN = 0x0,
                NOISE_STREAM_TYPE_SIMPLEX = 0x1,
                NOISE_STREAM_TYPE_WORLEY = 0x2,
                NOISE_STREAM_TYPE_CURL = 0x3,
                NOISE_STREAM_TYPE_NONE = 0x4
            }


            #[repr(u8)]
            pub enum FuseVariableType_t {
                INVALID = 0x0,
                BOOL = 0x1,
                INT8 = 0x2,
                INT16 = 0x3,
                INT32 = 0x4,
                UINT8 = 0x5,
                UINT16 = 0x6,
                UINT32 = 0x7,
                FLOAT32 = 0x8
            }


            #[repr(u8)]
            pub enum FuseVariableAccess_t {
                WRITABLE = 0x0,
                READ_ONLY = 0x1
            }





            pub mod InfoForResourceTypeCResponseRulesList {
            }


            pub mod AABBWS_t {
                pub const m_vMinBounds: usize = 0x0;
                pub const m_vMaxBounds: usize = 0xC;
            }





            pub mod InfoForResourceTypeCDotaItemDefinitionResource {
            }





            pub mod InfoForResourceTypeCMorphSetData {
            }





            pub mod InfoForResourceTypeCVSoundStackScriptList {
            }


            pub mod PackedAABB_t {
                pub const m_nPackedMin: usize = 0x0;
                pub const m_nPackedMax: usize = 0x4;
            }





            pub mod InfoForResourceTypeCVPhysXSurfacePropertiesList {
            }





            pub mod InfoForResourceTypeManifestTestResource_t {
            }





            pub mod ConstantInfo_t {
                pub const m_name: usize = 0x0;
                pub const m_nameToken: usize = 0x8;
                pub const m_flValue: usize = 0xC;
            }


            pub mod FuseFunctionIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod InfoForResourceTypeCGcExportableExternalData {
            }





            pub mod InfoForResourceTypeIAnimGraphModelBinding {
            }





            pub mod InfoForResourceTypeCJavaScriptResource {
            }





            pub mod CFuseSymbolTable {
                pub const m_constants: usize = 0x0;
                pub const m_variables: usize = 0x18;
                pub const m_functions: usize = 0x30;
                pub const m_constantMap: usize = 0x48;
                pub const m_variableMap: usize = 0x68;
                pub const m_functionMap: usize = 0x88;
            }





            pub mod InfoForResourceTypeCRenderMesh {
            }





            pub mod InfoForResourceTypeCVoxelVisibility {
            }





            pub mod InfoForResourceTypeISmartProp {
            }





            pub mod InfoForResourceTypeCPhysAggregateData {
            }





            pub mod InfoForResourceTypeCNmClip {
            }





            pub mod InfoForResourceTypeWorld_t {
            }





            pub mod InfoForResourceTypeProceduralTestResource_t {
            }


            pub mod AABB_t {
                pub const m_vMinBounds: usize = 0x0;
                pub const m_vMaxBounds: usize = 0xC;
            }





            pub mod InfoForResourceTypeCPostProcessingResource {
            }





            pub mod VariableInfo_t {
                pub const m_name: usize = 0x0;
                pub const m_nameToken: usize = 0x8;
                pub const m_nIndex: usize = 0xC;
                pub const m_nNumComponents: usize = 0xE;
                pub const m_eVarType: usize = 0xF;
                pub const m_eAccess: usize = 0x10;
            }





            pub mod InfoForResourceTypeIParticleSnapshot {
            }


            pub mod FourQuaternions {
                pub const x: usize = 0x0;
                pub const y: usize = 0x10;
                pub const z: usize = 0x20;
                pub const w: usize = 0x30;
            }





            pub mod InfoForResourceTypeCPanoramaLayout {
            }





            pub mod InfoForResourceTypeCTypeScriptResource {
            }





            pub mod InfoForResourceTypeCChoreoSceneResource {
            }





            pub mod InfoForResourceTypeCNmSkeleton {
            }





            pub mod InfoForResourceTypeCTestResourceData {
            }





            pub mod InfoForResourceTypeCAnimationGroup {
            }





            pub mod InfoForResourceTypeCVSoundEventScriptList {
            }





            pub mod InfoForResourceTypeCVoiceContainerBase {
            }





            pub mod InfoForResourceTypeCPanoramaStyle {
            }





            pub mod InfoForResourceTypeCWorldNode {
            }





            pub mod InfoForResourceTypeCSurfaceGraph {
            }





            pub mod InfoForResourceTypeCCSGOEconItem {
            }





            pub mod InfoForResourceTypeCNmGraphDefinition {
            }





            pub mod CFuseProgram {
                pub const m_programBuffer: usize = 0x0;
                pub const m_variablesRead: usize = 0x18;
                pub const m_variablesWritten: usize = 0x30;
                pub const m_nMaxTempVarsUsed: usize = 0x48;
            }





            pub mod InfoForResourceTypeCCompositeMaterialKit {
            }





            pub mod InfoForResourceTypeCAnimData {
            }





            pub mod InfoForResourceTypeIMaterial2 {
            }





            pub mod InfoForResourceTypeCVDSPResource {
            }





            pub mod InfoForResourceTypeIVectorGraphic {
            }





            pub mod InfoForResourceTypeCPanoramaDynamicImages {
            }





            pub mod InfoForResourceTypeIPulseGraphDef {
            }





            pub mod InfoForResourceTypeCVDataItemDefs {
            }





            pub mod FunctionInfo_t {
                pub const m_name: usize = 0x8;
                pub const m_nameToken: usize = 0x10;
                pub const m_nParamCount: usize = 0x14;
                pub const m_nIndex: usize = 0x18;
                pub const m_bIsPure: usize = 0x1A;
            }





            pub mod InfoForResourceTypeCVDataResource {
            }





            pub mod NoiseOscillatorDef_t {
                pub const m_flPhase: usize = 0x0;
                pub const m_flFrequency: usize = 0x4;
                pub const m_flAmplitude: usize = 0x8;
            }





            pub mod InfoForResourceTypeCModel {
            }





            pub mod InfoForResourceTypeCDOTANovelsList {
            }





            pub mod NoiseStreamDef_t {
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
            }





            pub mod InfoForResourceTypeCTextureBase {
            }


            pub mod FuseVariableIndex_t {
                pub const m_Value: usize = 0x0;
            }





            pub mod InfoForResourceTypeIParticleSystemDefinition {
            }





            pub mod InfoForResourceTypeCSequenceGroupData {
            }





            pub mod ManifestTestResource_t {
                pub const m_name: usize = 0x0;
                pub const m_child: usize = 0x8;
            }





            pub mod InfoForResourceTypeCEntityLump {
            }





            pub mod InfoForResourceTypeCDOTAPatchNotesList {
            }
        }
    }
}
