


namespace CS2Dumper.Schemas {



    public static class WorldrendererDll {


        public enum RTProxyInstanceFlags_t : byte {
            RTPROXY_INSTANCE_FLAG_NONE = 0x0,
            RTPROXY_INSTANCE_UNIQUE_MESH = 0x1
        }


        public enum ObjectTypeFlags_t : uint {
            OBJECT_TYPE_NONE = 0x0,
            OBJECT_TYPE_MODEL = 0x8,
            OBJECT_TYPE_BLOCK_LIGHT = 0x10,
            OBJECT_TYPE_NO_SHADOWS = 0x20,
            OBJECT_TYPE_WORLDSPACE_TEXURE_BLEND = 0x40,
            OBJECT_TYPE_DISABLED_IN_LOW_QUALITY = 0x80,
            OBJECT_TYPE_RENDER_WITH_DYNAMIC = 0x200,
            OBJECT_TYPE_RENDER_TO_CUBEMAPS = 0x400,
            OBJECT_TYPE_MODEL_HAS_LODS = 0x800,
            OBJECT_TYPE_OVERLAY = 0x2000,
            OBJECT_TYPE_PRECOMPUTED_VISMEMBERS = 0x4000,
            OBJECT_TYPE_STATIC_CUBE_MAP = 0x8000,
            OBJECT_TYPE_DISABLE_VIS_CULLING = 0x10000,
            OBJECT_TYPE_BAKED_GEOMETRY = 0x20000,
            OBJECT_TYPE_NEEDS_DYNAMIC_SHADOWS = 0x40000,
            OBJECT_TYPE_HAS_AGGREGATE_RTPROXY = 0x80000,
            OBJECT_TYPE_HAS_EMISSIVE_GI = 0x100000
        }


        public enum AggregateInstanceStream_t : byte {
            AGGREGATE_INSTANCE_STREAM_NONE = 0x0,
            AGGREGATE_INSTANCE_STREAM_LIGHTMAPUV_UNORM16 = 0x1,
            AGGREGATE_INSTANCE_STREAM_VERTEXTINT_UNORM8 = 0x2,
            AGGREGATE_INSTANCE_STREAM_VERTEXBLEND_UNORM8 = 0x4
        }


        public static class CEntityInstance {
            public const nint m_iszPrivateVScripts = 0x8;
            public const nint m_pEntity = 0x10;
            public const nint m_CScriptComponent = 0x28;
        }


        public static class CEntityComponent {
        }





        public static class CScriptComponent {
            public const nint m_scriptClassName = 0x30;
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





        public static class RTProxyInstanceInfo_t {
            public const nint m_nFlags = 0x0;
            public const nint m_albedoFormat = 0x1;
            public const nint m_emissiveFormat = 0x2;
            public const nint m_nBLASCount = 0x4;
            public const nint m_nBLASIndex = 0x8;
            public const nint m_nVertexAlbedoByteOffset = 0xC;
            public const nint m_nVertexEmissiveByteOffset = 0x10;
            public const nint m_fEmissiveFactor = 0x14;
            public const nint m_mWorldFromLocal = 0x18;
            public const nint m_vTintColorSRGB = 0x48;
        }





        public static class AggregateVertexAlbedoStreamOnDiskData_t {
            public const nint m_BufferData = 0x0;
        }





        public static class SceneObject_t {
            public const nint m_nObjectID = 0x0;
            public const nint m_vTransform = 0x4;
            public const nint m_flFadeStartDistance = 0x34;
            public const nint m_flFadeEndDistance = 0x38;
            public const nint m_vTintColor = 0x3C;
            public const nint m_skin = 0x50;
            public const nint m_nObjectTypeFlags = 0x58;
            public const nint m_vLightingOrigin = 0x5C;
            public const nint m_nOverlayRenderOrder = 0x68;
            public const nint m_nLODOverride = 0x6A;
            public const nint m_nCubeMapPrecomputedHandshake = 0x6C;
            public const nint m_nLightProbeVolumePrecomputedHandshake = 0x70;
            public const nint m_flEmissiveLightingBoost = 0x74;
            public const nint m_renderableModel = 0x80;
            public const nint m_renderable = 0x88;
        }





        public static class AggregateLODSetup_t {
            public const nint m_vLODOrigin = 0x0;
            public const nint m_fMaxObjectScale = 0xC;
            public const nint m_fSwitchDistances = 0x10;
        }





        public static class ExtraVertexStreamOverride_t {
            public const nint m_nSubSceneObject = 0x4;
            public const nint m_nDrawCallIndex = 0x8;
            public const nint m_nAdditionalMeshDrawPrimitiveFlags = 0xC;
            public const nint m_extraBufferBinding = 0x10;
        }





        public static class ClutterTile_t {
            public const nint m_nFirstInstance = 0x0;
            public const nint m_nLastInstance = 0x4;
            public const nint m_BoundsWs = 0x8;
        }





        public static class AggregateSceneObject_t {
            public const nint m_allFlags = 0x0;
            public const nint m_anyFlags = 0x4;
            public const nint m_nLayer = 0x8;
            public const nint m_instanceStream = 0xA;
            public const nint m_vertexAlbedoStream = 0xC;
            public const nint m_vertexEmissiveStream = 0xE;
            public const nint m_aggregateMeshes = 0x10;
            public const nint m_lodSetups = 0x28;
            public const nint m_visClusterMembership = 0x40;
            public const nint m_fragmentTransforms = 0x58;
            public const nint m_renderableModel = 0x70;
        }





        public static class NodeData_t {
            public const nint m_vOrigin = 0x0;
            public const nint m_vMinBounds = 0xC;
            public const nint m_vMaxBounds = 0x18;
            public const nint m_worldNodePrefix = 0x28;
        }


        public static class VMapResourceData_t {
        }





        public static class AggregateInstanceStreamOnDiskData_t {
            public const nint m_DecodedSize = 0x0;
            public const nint m_BufferData = 0x8;
        }





        public static class RTProxyBLAS_t {
            public const nint m_nFirstIndex = 0x0;
            public const nint m_nIndexCount = 0x4;
            public const nint m_nVBByteOffset = 0x8;
            public const nint m_nBaseVertex = 0xC;
            public const nint m_nVertexCount = 0x10;
            public const nint m_albedoFormat = 0x12;
            public const nint m_boundLs = 0x14;
            public const nint m_vVertexOriginLs = 0x2C;
            public const nint m_vVertexExtentLs = 0x38;
        }





        public static class AggregateVertexEmissiveStreamOnDiskData_t {
            public const nint m_BufferData = 0x0;
        }





        public static class ClutterSceneObject_t {
            public const nint m_Bounds = 0x0;
            public const nint m_flags = 0x18;
            public const nint m_nLayer = 0x1C;
            public const nint m_instancePositions = 0x20;
            public const nint m_instanceScales = 0x50;
            public const nint m_instanceTintSrgb = 0x68;
            public const nint m_tiles = 0x80;
            public const nint m_renderableModel = 0x98;
            public const nint m_materialGroup = 0xA0;
            public const nint m_flBeginCullSize = 0xA4;
            public const nint m_flEndCullSize = 0xA8;
        }





        public static class WorldBuilderParams_t {
            public const nint m_flMinDrawVolumeSize = 0x0;
            public const nint m_bBuildBakedLighting = 0x4;
            public const nint m_bAggregateInstanceStreams = 0x5;
            public const nint m_bakedLightingInfo = 0x8;
            public const nint m_nCompileTimestamp = 0x50;
            public const nint m_nCompileFingerprint = 0x58;
        }





        public static class PermEntityLumpData_t {
            public const nint m_name = 0x8;
            public const nint m_childLumps = 0x10;
            public const nint m_entityKeyValues = 0x28;
        }





        public static class WorldNode_t {
            public const nint m_sceneObjects = 0x0;
            public const nint m_visClusterMembership = 0x18;
            public const nint m_aggregateSceneObjects = 0x30;
            public const nint m_clutterSceneObjects = 0x48;
            public const nint m_rtProxies = 0x60;
            public const nint m_extraVertexStreamOverrides = 0x78;
            public const nint m_materialOverrides = 0x90;
            public const nint m_extraVertexStreams = 0xA8;
            public const nint m_aggregateInstanceStreams = 0xC0;
            public const nint m_vertexAlbedoStreams = 0xD8;
            public const nint m_vertexEmissiveStreams = 0xF0;
            public const nint m_layerNames = 0x108;
            public const nint m_sceneObjectLayerIndices = 0x120;
            public const nint m_grassFileName = 0x138;
            public const nint m_nodeLightingInfo = 0x140;
            public const nint m_bHasBakedGeometryFlag = 0x188;
        }





        public static class BaseSceneObjectOverride_t {
            public const nint m_nSceneObjectIndex = 0x0;
        }





        public static class EntityIOConnectionData_t {
            public const nint m_outputName = 0x0;
            public const nint m_targetType = 0x8;
            public const nint m_targetName = 0x10;
            public const nint m_inputName = 0x18;
            public const nint m_overrideParam = 0x20;
            public const nint m_flDelay = 0x28;
            public const nint m_nTimesToFire = 0x2C;
            public const nint m_paramMap = 0x30;
        }





        public static class BakedLightingInfo_t {
            public const nint m_nLightmapVersionNumber = 0x0;
            public const nint m_nLightmapGameVersionNumber = 0x4;
            public const nint m_vLightmapUvScale = 0x8;
            public const nint m_bHasLightmaps = 0x10;
            public const nint m_bBakedShadowsGamma20 = 0x11;
            public const nint m_bCompressionEnabled = 0x12;
            public const nint m_nLPVEncoding = 0x13;
            public const nint m_nLightmapEncoding = 0x14;
            public const nint m_nChartPackIterations = 0x15;
            public const nint m_nVradQuality = 0x16;
            public const nint m_lightMaps = 0x18;
            public const nint m_bakedShadows = 0x30;
        }





        public static class VoxelVisBlockOffset_t {
            public const nint m_nOffset = 0x0;
            public const nint m_nElementCount = 0x4;
        }





        public static class InfoForResourceTypeVMapResourceData_t {
        }





        public static class WorldNodeOnDiskBufferData_t {
            public const nint m_nElementCount = 0x0;
            public const nint m_nElementSizeInBytes = 0x4;
            public const nint m_inputLayoutFields = 0x8;
            public const nint m_pData = 0x20;
        }





        public static class AggregateMeshInfo_t {
            public const nint m_nVisClusterMemberOffset = 0x0;
            public const nint m_nVisClusterMemberCount = 0x4;
            public const nint m_bHasTransform = 0x5;
            public const nint m_nLODGroupMask = 0x6;
            public const nint m_nDrawCallIndex = 0x8;
            public const nint m_nLODSetupIndex = 0xA;
            public const nint m_vTintColor = 0xC;
            public const nint m_objectFlags = 0x10;
            public const nint m_nLightProbeVolumePrecomputedHandshake = 0x14;
            public const nint m_nInstanceStreamOffset = 0x18;
            public const nint m_nVertexAlbedoStreamOffset = 0x1C;
            public const nint m_nVertexEmissiveStreamOffset = 0x20;
            public const nint m_instanceStreams = 0x24;
            public const nint m_fEmissiveFactor = 0x28;
        }





        public static class World_t {
            public const nint m_builderParams = 0x0;
            public const nint m_worldNodes = 0x60;
            public const nint m_worldLightingInfo = 0x78;
            public const nint m_entityLumps = 0xC0;
        }





        public static class BakedLightingInfo_t__BakedShadowAssignment_t {
            public const nint m_nLightHash = 0x0;
            public const nint m_nMapHash = 0x4;
            public const nint m_nShadowChannel = 0x8;
        }





        public static class MaterialOverride_t {
            public const nint m_nSubSceneObject = 0x4;
            public const nint m_nDrawCallIndex = 0x8;
            public const nint m_pMaterial = 0x10;
            public const nint m_vLinearTintColor = 0x18;
        }





        public static class AggregateRTProxySceneObject_t {
            public const nint m_nLayer = 0x0;
            public const nint m_BLASes = 0x8;
            public const nint m_Instances = 0x20;
            public const nint m_VBData = 0x38;
            public const nint m_IBData = 0x48;
            public const nint m_InstanceAlbedoData = 0x58;
            public const nint m_InstanceEmissiveData = 0x68;
        }





        public static class EntityKeyValueData_t {
            public const nint m_connections = 0x8;
            public const nint m_keyValuesData = 0x20;
        }





        public static class CVoxelVisibility {
            public const nint m_nBaseClusterCount = 0x40;
            public const nint m_nPVSBytesPerCluster = 0x44;
            public const nint m_vMinBounds = 0x48;
            public const nint m_vMaxBounds = 0x54;
            public const nint m_flGridSize = 0x60;
            public const nint m_nSkyVisibilityCluster = 0x64;
            public const nint m_nSunVisibilityCluster = 0x68;
            public const nint m_NodeBlock = 0x6C;
            public const nint m_RegionBlock = 0x74;
            public const nint m_EnclosedClusterListBlock = 0x7C;
            public const nint m_EnclosedClustersBlock = 0x84;
            public const nint m_MasksBlock = 0x8C;
            public const nint m_nVisBlocks = 0x94;
        }
    }
}
