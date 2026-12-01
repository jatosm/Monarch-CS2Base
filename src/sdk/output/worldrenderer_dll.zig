


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const worldrenderer_dll = struct {


            pub const RTProxyInstanceFlags_t = enum(u8) {
                RTPROXY_INSTANCE_FLAG_NONE = 0x0,
                RTPROXY_INSTANCE_UNIQUE_MESH = 0x1
            };


            pub const ObjectTypeFlags_t = enum(u32) {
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
            };


            pub const AggregateInstanceStream_t = enum(u8) {
                AGGREGATE_INSTANCE_STREAM_NONE = 0x0,
                AGGREGATE_INSTANCE_STREAM_LIGHTMAPUV_UNORM16 = 0x1,
                AGGREGATE_INSTANCE_STREAM_VERTEXTINT_UNORM8 = 0x2,
                AGGREGATE_INSTANCE_STREAM_VERTEXBLEND_UNORM8 = 0x4
            };


            pub const CEntityInstance = struct {
                pub const m_iszPrivateVScripts: usize = 0x8;
                pub const m_pEntity: usize = 0x10;
                pub const m_CScriptComponent: usize = 0x28;
            };


            pub const CEntityComponent = struct {
            };





            pub const CScriptComponent = struct {
                pub const m_scriptClassName: usize = 0x30;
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





            pub const RTProxyInstanceInfo_t = struct {
                pub const m_nFlags: usize = 0x0;
                pub const m_albedoFormat: usize = 0x1;
                pub const m_emissiveFormat: usize = 0x2;
                pub const m_nBLASCount: usize = 0x4;
                pub const m_nBLASIndex: usize = 0x8;
                pub const m_nVertexAlbedoByteOffset: usize = 0xC;
                pub const m_nVertexEmissiveByteOffset: usize = 0x10;
                pub const m_fEmissiveFactor: usize = 0x14;
                pub const m_mWorldFromLocal: usize = 0x18;
                pub const m_vTintColorSRGB: usize = 0x48;
            };





            pub const AggregateVertexAlbedoStreamOnDiskData_t = struct {
                pub const m_BufferData: usize = 0x0;
            };





            pub const SceneObject_t = struct {
                pub const m_nObjectID: usize = 0x0;
                pub const m_vTransform: usize = 0x4;
                pub const m_flFadeStartDistance: usize = 0x34;
                pub const m_flFadeEndDistance: usize = 0x38;
                pub const m_vTintColor: usize = 0x3C;
                pub const m_skin: usize = 0x50;
                pub const m_nObjectTypeFlags: usize = 0x58;
                pub const m_vLightingOrigin: usize = 0x5C;
                pub const m_nOverlayRenderOrder: usize = 0x68;
                pub const m_nLODOverride: usize = 0x6A;
                pub const m_nCubeMapPrecomputedHandshake: usize = 0x6C;
                pub const m_nLightProbeVolumePrecomputedHandshake: usize = 0x70;
                pub const m_flEmissiveLightingBoost: usize = 0x74;
                pub const m_renderableModel: usize = 0x80;
                pub const m_renderable: usize = 0x88;
            };





            pub const AggregateLODSetup_t = struct {
                pub const m_vLODOrigin: usize = 0x0;
                pub const m_fMaxObjectScale: usize = 0xC;
                pub const m_fSwitchDistances: usize = 0x10;
            };





            pub const ExtraVertexStreamOverride_t = struct {
                pub const m_nSubSceneObject: usize = 0x4;
                pub const m_nDrawCallIndex: usize = 0x8;
                pub const m_nAdditionalMeshDrawPrimitiveFlags: usize = 0xC;
                pub const m_extraBufferBinding: usize = 0x10;
            };





            pub const ClutterTile_t = struct {
                pub const m_nFirstInstance: usize = 0x0;
                pub const m_nLastInstance: usize = 0x4;
                pub const m_BoundsWs: usize = 0x8;
            };





            pub const AggregateSceneObject_t = struct {
                pub const m_allFlags: usize = 0x0;
                pub const m_anyFlags: usize = 0x4;
                pub const m_nLayer: usize = 0x8;
                pub const m_instanceStream: usize = 0xA;
                pub const m_vertexAlbedoStream: usize = 0xC;
                pub const m_vertexEmissiveStream: usize = 0xE;
                pub const m_aggregateMeshes: usize = 0x10;
                pub const m_lodSetups: usize = 0x28;
                pub const m_visClusterMembership: usize = 0x40;
                pub const m_fragmentTransforms: usize = 0x58;
                pub const m_renderableModel: usize = 0x70;
            };





            pub const NodeData_t = struct {
                pub const m_vOrigin: usize = 0x0;
                pub const m_vMinBounds: usize = 0xC;
                pub const m_vMaxBounds: usize = 0x18;
                pub const m_worldNodePrefix: usize = 0x28;
            };


            pub const VMapResourceData_t = struct {
            };





            pub const AggregateInstanceStreamOnDiskData_t = struct {
                pub const m_DecodedSize: usize = 0x0;
                pub const m_BufferData: usize = 0x8;
            };





            pub const RTProxyBLAS_t = struct {
                pub const m_nFirstIndex: usize = 0x0;
                pub const m_nIndexCount: usize = 0x4;
                pub const m_nVBByteOffset: usize = 0x8;
                pub const m_nBaseVertex: usize = 0xC;
                pub const m_nVertexCount: usize = 0x10;
                pub const m_albedoFormat: usize = 0x12;
                pub const m_boundLs: usize = 0x14;
                pub const m_vVertexOriginLs: usize = 0x2C;
                pub const m_vVertexExtentLs: usize = 0x38;
            };





            pub const AggregateVertexEmissiveStreamOnDiskData_t = struct {
                pub const m_BufferData: usize = 0x0;
            };





            pub const ClutterSceneObject_t = struct {
                pub const m_Bounds: usize = 0x0;
                pub const m_flags: usize = 0x18;
                pub const m_nLayer: usize = 0x1C;
                pub const m_instancePositions: usize = 0x20;
                pub const m_instanceScales: usize = 0x50;
                pub const m_instanceTintSrgb: usize = 0x68;
                pub const m_tiles: usize = 0x80;
                pub const m_renderableModel: usize = 0x98;
                pub const m_materialGroup: usize = 0xA0;
                pub const m_flBeginCullSize: usize = 0xA4;
                pub const m_flEndCullSize: usize = 0xA8;
            };





            pub const WorldBuilderParams_t = struct {
                pub const m_flMinDrawVolumeSize: usize = 0x0;
                pub const m_bBuildBakedLighting: usize = 0x4;
                pub const m_bAggregateInstanceStreams: usize = 0x5;
                pub const m_bakedLightingInfo: usize = 0x8;
                pub const m_nCompileTimestamp: usize = 0x50;
                pub const m_nCompileFingerprint: usize = 0x58;
            };





            pub const PermEntityLumpData_t = struct {
                pub const m_name: usize = 0x8;
                pub const m_childLumps: usize = 0x10;
                pub const m_entityKeyValues: usize = 0x28;
            };





            pub const WorldNode_t = struct {
                pub const m_sceneObjects: usize = 0x0;
                pub const m_visClusterMembership: usize = 0x18;
                pub const m_aggregateSceneObjects: usize = 0x30;
                pub const m_clutterSceneObjects: usize = 0x48;
                pub const m_rtProxies: usize = 0x60;
                pub const m_extraVertexStreamOverrides: usize = 0x78;
                pub const m_materialOverrides: usize = 0x90;
                pub const m_extraVertexStreams: usize = 0xA8;
                pub const m_aggregateInstanceStreams: usize = 0xC0;
                pub const m_vertexAlbedoStreams: usize = 0xD8;
                pub const m_vertexEmissiveStreams: usize = 0xF0;
                pub const m_layerNames: usize = 0x108;
                pub const m_sceneObjectLayerIndices: usize = 0x120;
                pub const m_grassFileName: usize = 0x138;
                pub const m_nodeLightingInfo: usize = 0x140;
                pub const m_bHasBakedGeometryFlag: usize = 0x188;
            };





            pub const BaseSceneObjectOverride_t = struct {
                pub const m_nSceneObjectIndex: usize = 0x0;
            };





            pub const EntityIOConnectionData_t = struct {
                pub const m_outputName: usize = 0x0;
                pub const m_targetType: usize = 0x8;
                pub const m_targetName: usize = 0x10;
                pub const m_inputName: usize = 0x18;
                pub const m_overrideParam: usize = 0x20;
                pub const m_flDelay: usize = 0x28;
                pub const m_nTimesToFire: usize = 0x2C;
                pub const m_paramMap: usize = 0x30;
            };





            pub const BakedLightingInfo_t = struct {
                pub const m_nLightmapVersionNumber: usize = 0x0;
                pub const m_nLightmapGameVersionNumber: usize = 0x4;
                pub const m_vLightmapUvScale: usize = 0x8;
                pub const m_bHasLightmaps: usize = 0x10;
                pub const m_bBakedShadowsGamma20: usize = 0x11;
                pub const m_bCompressionEnabled: usize = 0x12;
                pub const m_nLPVEncoding: usize = 0x13;
                pub const m_nLightmapEncoding: usize = 0x14;
                pub const m_nChartPackIterations: usize = 0x15;
                pub const m_nVradQuality: usize = 0x16;
                pub const m_lightMaps: usize = 0x18;
                pub const m_bakedShadows: usize = 0x30;
            };





            pub const VoxelVisBlockOffset_t = struct {
                pub const m_nOffset: usize = 0x0;
                pub const m_nElementCount: usize = 0x4;
            };





            pub const InfoForResourceTypeVMapResourceData_t = struct {
            };





            pub const WorldNodeOnDiskBufferData_t = struct {
                pub const m_nElementCount: usize = 0x0;
                pub const m_nElementSizeInBytes: usize = 0x4;
                pub const m_inputLayoutFields: usize = 0x8;
                pub const m_pData: usize = 0x20;
            };





            pub const AggregateMeshInfo_t = struct {
                pub const m_nVisClusterMemberOffset: usize = 0x0;
                pub const m_nVisClusterMemberCount: usize = 0x4;
                pub const m_bHasTransform: usize = 0x5;
                pub const m_nLODGroupMask: usize = 0x6;
                pub const m_nDrawCallIndex: usize = 0x8;
                pub const m_nLODSetupIndex: usize = 0xA;
                pub const m_vTintColor: usize = 0xC;
                pub const m_objectFlags: usize = 0x10;
                pub const m_nLightProbeVolumePrecomputedHandshake: usize = 0x14;
                pub const m_nInstanceStreamOffset: usize = 0x18;
                pub const m_nVertexAlbedoStreamOffset: usize = 0x1C;
                pub const m_nVertexEmissiveStreamOffset: usize = 0x20;
                pub const m_instanceStreams: usize = 0x24;
                pub const m_fEmissiveFactor: usize = 0x28;
            };





            pub const World_t = struct {
                pub const m_builderParams: usize = 0x0;
                pub const m_worldNodes: usize = 0x60;
                pub const m_worldLightingInfo: usize = 0x78;
                pub const m_entityLumps: usize = 0xC0;
            };





            pub const BakedLightingInfo_t__BakedShadowAssignment_t = struct {
                pub const m_nLightHash: usize = 0x0;
                pub const m_nMapHash: usize = 0x4;
                pub const m_nShadowChannel: usize = 0x8;
            };





            pub const MaterialOverride_t = struct {
                pub const m_nSubSceneObject: usize = 0x4;
                pub const m_nDrawCallIndex: usize = 0x8;
                pub const m_pMaterial: usize = 0x10;
                pub const m_vLinearTintColor: usize = 0x18;
            };





            pub const AggregateRTProxySceneObject_t = struct {
                pub const m_nLayer: usize = 0x0;
                pub const m_BLASes: usize = 0x8;
                pub const m_Instances: usize = 0x20;
                pub const m_VBData: usize = 0x38;
                pub const m_IBData: usize = 0x48;
                pub const m_InstanceAlbedoData: usize = 0x58;
                pub const m_InstanceEmissiveData: usize = 0x68;
            };





            pub const EntityKeyValueData_t = struct {
                pub const m_connections: usize = 0x8;
                pub const m_keyValuesData: usize = 0x20;
            };





            pub const CVoxelVisibility = struct {
                pub const m_nBaseClusterCount: usize = 0x40;
                pub const m_nPVSBytesPerCluster: usize = 0x44;
                pub const m_vMinBounds: usize = 0x48;
                pub const m_vMaxBounds: usize = 0x54;
                pub const m_flGridSize: usize = 0x60;
                pub const m_nSkyVisibilityCluster: usize = 0x64;
                pub const m_nSunVisibilityCluster: usize = 0x68;
                pub const m_NodeBlock: usize = 0x6C;
                pub const m_RegionBlock: usize = 0x74;
                pub const m_EnclosedClusterListBlock: usize = 0x7C;
                pub const m_EnclosedClustersBlock: usize = 0x84;
                pub const m_MasksBlock: usize = 0x8C;
                pub const m_nVisBlocks: usize = 0x94;
            };
        };
    };
};
