


#![allow(non_upper_case_globals, non_camel_case_types, non_snake_case, unused)]

pub mod cs2_dumper {
    pub mod schemas {



        pub mod steamaudio_dll {





            pub mod SteamAudioReverbClusteringSettings_t {
                pub const m_bEnableClustering: usize = 0x0;
                pub const m_nCubeMapResolution: usize = 0x4;
                pub const m_flDepthThreshold: usize = 0x8;
            }





            pub mod SteamAudioCustomDataDimensionsSettings_t {
                pub const m_nAmbisonicsOrderOutsideField: usize = 0x0;
                pub const m_nAmbisonicsOrderInsideSizeField: usize = 0x4;
                pub const m_flOutsideThreshold: usize = 0x8;
                pub const m_flSizeThreshold: usize = 0xC;
                pub const m_flInsideThreshold: usize = 0x10;
            }





            pub mod SteamAudioPathSettings_t {
                pub const m_nNumVisSamples: usize = 0x0;
                pub const m_flProbeVisRadius: usize = 0x4;
                pub const m_flProbeVisThreshold: usize = 0x8;
                pub const m_flProbePathRange: usize = 0xC;
            }





            pub mod CSteamAudioAmbisonicsField {
                pub const m_field: usize = 0x0;
            }





            pub mod CSteamAudioBakedPathingData {
                pub const m_nBands: usize = 0x0;
                pub const m_probes: usize = 0x8;
                pub const m_movables: usize = 0x10;
            }





            pub mod SteamAudioReverbSettings_t {
                pub const m_nNumRays: usize = 0x0;
                pub const m_nNumBounces: usize = 0x4;
                pub const m_flIRDuration: usize = 0x8;
                pub const m_nAmbisonicsOrder: usize = 0xC;
                pub const m_bExportScene: usize = 0x10;
            }





            pub mod CSteamAudioProbeData {
                pub const m_pProbeBatch: usize = 0x0;
            }





            pub mod SteamAudioReverbCompressionSettings_t {
                pub const m_bEnableCompression: usize = 0x0;
                pub const m_flQuality: usize = 0x4;
            }





            pub mod CSteamAudioBakedMaterialsData {
                pub const m_probes: usize = 0x0;
                pub const m_vecMaterialTokens: usize = 0x8;
                pub const m_vecMaterialWeights: usize = 0x20;
            }





            pub mod CSteamAudioBakedOcclusionData {
                pub const m_settings: usize = 0x0;
                pub const m_probes: usize = 0x10;
                pub const m_vecPathingRatio: usize = 0x18;
                pub const m_vecPathingDeviation: usize = 0x30;
                pub const m_vecReflectionEnergy: usize = 0x48;
            }





            pub mod CSteamAudioBakedReverbData {
                pub const m_nBands: usize = 0x0;
                pub const m_scene: usize = 0x8;
                pub const m_probes: usize = 0x18;
                pub const m_grid: usize = 0x20;
                pub const m_reverbSettings: usize = 0x78;
                pub const m_reverbClusteringSettings: usize = 0x8C;
                pub const m_reverbCompressionSettings: usize = 0x98;
                pub const m_clusteredProbes: usize = 0xA0;
                pub const m_vecClusterForProbe: usize = 0xA8;
                pub const m_compressedData: usize = 0xC0;
                pub const m_compressedClusteredData: usize = 0x120;
                pub const m_movables: usize = 0x180;
            }





            pub mod CSteamAudioProbeLineSegment {
                pub const m_vStart: usize = 0x0;
                pub const m_vEnd: usize = 0xC;
                pub const m_vecIntervals: usize = 0x18;
                pub const m_vecProbeIndices: usize = 0x30;
            }





            pub mod SteamAudioCustomDataOcclusionSettings_t {
                pub const m_bEnablePathing: usize = 0x0;
                pub const m_bEnableReflections: usize = 0x1;
                pub const m_nReflectionRays: usize = 0x4;
                pub const m_nReflectionBounces: usize = 0x8;
            }





            pub mod CSteamAudioBakedDimensionsData {
                pub const m_settings: usize = 0x0;
                pub const m_probes: usize = 0x18;
                pub const m_vecInOut: usize = 0x20;
                pub const m_vecSize: usize = 0x38;
                pub const m_vecOutsideField: usize = 0x50;
                pub const m_vecInsideSmallSizeField: usize = 0x68;
                pub const m_movables: usize = 0x80;
            }





            pub mod CSteamAudioSceneData {
                pub const m_pScene: usize = 0x0;
                pub const m_pStaticMesh: usize = 0x8;
            }





            pub mod CSteamAudioProbeGrid {
                pub const m_aabb: usize = 0x0;
                pub const m_flSpacing: usize = 0x18;
                pub const m_nx: usize = 0x1C;
                pub const m_ny: usize = 0x20;
                pub const m_nz: usize = 0x24;
                pub const m_vecLineSegments: usize = 0x28;
                pub const m_vecProbes: usize = 0x40;
            }





            pub mod CSteamAudioCompressedReverb {
                pub const m_nChannels: usize = 0x0;
                pub const m_nBands: usize = 0x4;
                pub const m_nBins: usize = 0x8;
                pub const m_nProbes: usize = 0xC;
                pub const m_vecNumSingularValues: usize = 0x10;
                pub const m_vecDictionary: usize = 0x28;
                pub const m_vecCompressedData: usize = 0x40;
                pub const m_pCompressedData: usize = 0x58;
            }
        }
    }
}
