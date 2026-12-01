


namespace CS2Dumper.Schemas {



    public static class SteamaudioDll {





        public static class SteamAudioReverbClusteringSettings_t {
            public const nint m_bEnableClustering = 0x0;
            public const nint m_nCubeMapResolution = 0x4;
            public const nint m_flDepthThreshold = 0x8;
        }





        public static class SteamAudioCustomDataDimensionsSettings_t {
            public const nint m_nAmbisonicsOrderOutsideField = 0x0;
            public const nint m_nAmbisonicsOrderInsideSizeField = 0x4;
            public const nint m_flOutsideThreshold = 0x8;
            public const nint m_flSizeThreshold = 0xC;
            public const nint m_flInsideThreshold = 0x10;
        }





        public static class SteamAudioPathSettings_t {
            public const nint m_nNumVisSamples = 0x0;
            public const nint m_flProbeVisRadius = 0x4;
            public const nint m_flProbeVisThreshold = 0x8;
            public const nint m_flProbePathRange = 0xC;
        }





        public static class CSteamAudioAmbisonicsField {
            public const nint m_field = 0x0;
        }





        public static class CSteamAudioBakedPathingData {
            public const nint m_nBands = 0x0;
            public const nint m_probes = 0x8;
            public const nint m_movables = 0x10;
        }





        public static class SteamAudioReverbSettings_t {
            public const nint m_nNumRays = 0x0;
            public const nint m_nNumBounces = 0x4;
            public const nint m_flIRDuration = 0x8;
            public const nint m_nAmbisonicsOrder = 0xC;
            public const nint m_bExportScene = 0x10;
        }





        public static class CSteamAudioProbeData {
            public const nint m_pProbeBatch = 0x0;
        }





        public static class SteamAudioReverbCompressionSettings_t {
            public const nint m_bEnableCompression = 0x0;
            public const nint m_flQuality = 0x4;
        }





        public static class CSteamAudioBakedMaterialsData {
            public const nint m_probes = 0x0;
            public const nint m_vecMaterialTokens = 0x8;
            public const nint m_vecMaterialWeights = 0x20;
        }





        public static class CSteamAudioBakedOcclusionData {
            public const nint m_settings = 0x0;
            public const nint m_probes = 0x10;
            public const nint m_vecPathingRatio = 0x18;
            public const nint m_vecPathingDeviation = 0x30;
            public const nint m_vecReflectionEnergy = 0x48;
        }





        public static class CSteamAudioBakedReverbData {
            public const nint m_nBands = 0x0;
            public const nint m_scene = 0x8;
            public const nint m_probes = 0x18;
            public const nint m_grid = 0x20;
            public const nint m_reverbSettings = 0x78;
            public const nint m_reverbClusteringSettings = 0x8C;
            public const nint m_reverbCompressionSettings = 0x98;
            public const nint m_clusteredProbes = 0xA0;
            public const nint m_vecClusterForProbe = 0xA8;
            public const nint m_compressedData = 0xC0;
            public const nint m_compressedClusteredData = 0x120;
            public const nint m_movables = 0x180;
        }





        public static class CSteamAudioProbeLineSegment {
            public const nint m_vStart = 0x0;
            public const nint m_vEnd = 0xC;
            public const nint m_vecIntervals = 0x18;
            public const nint m_vecProbeIndices = 0x30;
        }





        public static class SteamAudioCustomDataOcclusionSettings_t {
            public const nint m_bEnablePathing = 0x0;
            public const nint m_bEnableReflections = 0x1;
            public const nint m_nReflectionRays = 0x4;
            public const nint m_nReflectionBounces = 0x8;
        }





        public static class CSteamAudioBakedDimensionsData {
            public const nint m_settings = 0x0;
            public const nint m_probes = 0x18;
            public const nint m_vecInOut = 0x20;
            public const nint m_vecSize = 0x38;
            public const nint m_vecOutsideField = 0x50;
            public const nint m_vecInsideSmallSizeField = 0x68;
            public const nint m_movables = 0x80;
        }





        public static class CSteamAudioSceneData {
            public const nint m_pScene = 0x0;
            public const nint m_pStaticMesh = 0x8;
        }





        public static class CSteamAudioProbeGrid {
            public const nint m_aabb = 0x0;
            public const nint m_flSpacing = 0x18;
            public const nint m_nx = 0x1C;
            public const nint m_ny = 0x20;
            public const nint m_nz = 0x24;
            public const nint m_vecLineSegments = 0x28;
            public const nint m_vecProbes = 0x40;
        }





        public static class CSteamAudioCompressedReverb {
            public const nint m_nChannels = 0x0;
            public const nint m_nBands = 0x4;
            public const nint m_nBins = 0x8;
            public const nint m_nProbes = 0xC;
            public const nint m_vecNumSingularValues = 0x10;
            public const nint m_vecDictionary = 0x28;
            public const nint m_vecCompressedData = 0x40;
            public const nint m_pCompressedData = 0x58;
        }
    }
}
