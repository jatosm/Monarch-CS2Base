


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const engine2_dll = struct {


            pub const EntityDormancyType_t = enum(u32) {
                ENTITY_NOT_DORMANT = 0x0,
                ENTITY_DORMANT = 0x1,
                ENTITY_SUSPENDED = 0x2
            };


            pub const EntityIOTargetType_t = enum(u32) {
                ENTITY_IO_TARGET_INVALID = 0xFFFFFFFF,
                ENTITY_IO_TARGET_ENTITYNAME = 0x2,
                ENTITY_IO_TARGET_EHANDLE = 0x6,
                ENTITY_IO_TARGET_ENTITYNAME_OR_CLASSNAME = 0x7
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


            pub const EventClientPostSimulate_t = struct {
            };


            pub const EventSimpleLoopFrameUpdate_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
            };


            pub const EventPostAdvanceTick_t = struct {
                pub const m_nCurrentTick: usize = 0x30;
                pub const m_nCurrentTickThisFrame: usize = 0x34;
                pub const m_nTotalTicksThisFrame: usize = 0x38;
                pub const m_nTotalTicks: usize = 0x3C;
            };


            pub const CEntityIOOutput = struct {
            };


            pub const EventClientSceneSystemThreadStateChange_t = struct {
                pub const m_bThreadsActive: usize = 0x0;
            };


            pub const EventClientOutput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRealTime: usize = 0x2C;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x30;
                pub const m_bRenderOnly: usize = 0x34;
            };


            pub const EventServerPostSimulate_t = struct {
                pub const m_bLastTickBeforeClientUpdate: usize = 0x30;
            };


            pub const CEntityComponentHelper = struct {
                pub const m_flags: usize = 0x8;
                pub const m_pInfo: usize = 0x10;
                pub const m_nPriority: usize = 0x18;
                pub const m_pNext: usize = 0x20;
            };


            pub const GameTime_t = struct {
                pub const m_Value: usize = 0x0;
            };


            pub const EventServerBeginSimulate_t = struct {
            };





            pub const EntityIOQueuePrioritizedEvent_t = struct {
                pub const m_flFireTime: usize = 0x4;
                pub const m_targetType: usize = 0x8;
                pub const m_pTarget: usize = 0x10;
                pub const m_pTargetInput: usize = 0x18;
                pub const m_hActivator: usize = 0x20;
                pub const m_hCaller: usize = 0x24;
                pub const m_hEntTarget: usize = 0x28;
                pub const m_variantValue: usize = 0x30;
                pub const m_PulseArguments: usize = 0x40;
                pub const m_paramMap: usize = 0xD0;
            };


            pub const EventServerEndAsyncPostTickWork_t = struct {
            };


            pub const EventClientAdvanceTick_t = struct {
            };


            pub const CNetworkVarChainer = struct {
                pub const m_PathIndex: usize = 0x20;
            };


            pub const EventClientSimulate_t = struct {
            };


            pub const EventClientPostOutput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRenderFrameTime: usize = 0x30;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x34;
                pub const m_bRenderOnly: usize = 0x38;
            };


            pub const GameTick_t = struct {
                pub const m_Value: usize = 0x0;
            };


            pub const EventClientPollInput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
            };


            pub const EventPreDataUpdate_t = struct {
                pub const m_nCount: usize = 0x0;
            };


            pub const EventClientProcessGameInput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
            };


            pub const EventFrameBoundary_t = struct {
                pub const m_flFrameTime: usize = 0x0;
            };


            pub const EventAppShutdown_t = struct {
                pub const m_nDummy0: usize = 0x0;
            };


            pub const EventServerPostAdvanceTick_t = struct {
                pub const m_bLastTickBeforeClientUpdate: usize = 0x40;
            };


            pub const EventProfileStorageAvailable_t = struct {
                pub const m_nSplitScreenSlot: usize = 0x0;
            };


            pub const EventPostDataUpdate_t = struct {
                pub const m_nCount: usize = 0x0;
            };


            pub const EventClientPreSimulate_t = struct {
            };


            pub const EventClientPauseSimulate_t = struct {
            };


            pub const EventClientProcessNetworking_t = struct {
                pub const m_nTickCount: usize = 0x0;
            };


            pub const CEntityAttributeTable = struct {
                pub const m_Attributes: usize = 0x0;
                pub const m_Names: usize = 0x28;
            };


            pub const EventClientPreOutputParallelWithServer_t = struct {
            };


            pub const EventAdvanceTick_t = struct {
                pub const m_nCurrentTick: usize = 0x30;
                pub const m_nCurrentTickThisFrame: usize = 0x34;
                pub const m_nTotalTicksThisFrame: usize = 0x38;
                pub const m_nTotalTicks: usize = 0x3C;
            };


            pub const EventSplitScreenStateChanged_t = struct {
            };


            pub const EventClientPostAdvanceTick_t = struct {
            };


            pub const EventBugBug_t = struct {
            };


            pub const CVariantDefaultAllocator = struct {
            };


            pub const EventBugBugComplete_t = struct {
                pub const m_pPayload: usize = 0x0;
            };


            pub const EventModInitialized_t = struct {
            };


            pub const EventClientPreOutput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRenderFrameTime: usize = 0x30;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x38;
                pub const m_flRealTime: usize = 0x40;
                pub const m_bRenderOnly: usize = 0x44;
            };


            pub const EventClientFrameSimulate_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
                pub const m_bScheduleSendTickPacket: usize = 0x30;
            };


            pub const EventServerAdvanceTick_t = struct {
            };


            pub const EventSetTime_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_nClientOutputFrames: usize = 0x28;
                pub const m_flRealTime: usize = 0x30;
                pub const m_flRenderTime: usize = 0x38;
                pub const m_flRenderFrameTime: usize = 0x40;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x48;
                pub const m_flRenderFrameTimeUnscaled: usize = 0x50;
                pub const m_flTickRemainder: usize = 0x58;
            };


            pub const EventSimulate_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_bFirstTick: usize = 0x28;
                pub const m_bLastTick: usize = 0x29;
            };


            pub const CEntityKeyValues = struct {
            };


            pub const EventClientAdvanceNonRenderedFrame_t = struct {
            };


            pub const EventServerProcessNetworking_t = struct {
            };


            pub const CEmptyEntityInstance = struct {
            };


            pub const EntComponentInfo_t = struct {
                pub const m_pName: usize = 0x0;
                pub const m_pCPPClassname: usize = 0x8;
                pub const m_pNetworkDataReferencedDescription: usize = 0x10;
                pub const m_pNetworkDataReferencedPtrPropDescription: usize = 0x18;
                pub const m_nRuntimeIndex: usize = 0x20;
                pub const m_nFlags: usize = 0x24;
                pub const m_pBaseClassComponentHelper: usize = 0x58;
            };


            pub const EngineLoopState_t = struct {
                pub const m_nPlatWindowWidth: usize = 0x18;
                pub const m_nPlatWindowHeight: usize = 0x1C;
                pub const m_nRenderWidth: usize = 0x20;
                pub const m_nRenderHeight: usize = 0x24;
            };


            pub const EventClientPollNetworking_t = struct {
                pub const m_nTickCount: usize = 0x0;
                pub const m_nTotalTicks: usize = 0x4;
            };


            pub const EventServerBeginAsyncPostTickWork_t = struct {
                pub const m_bIsOncePerFrameAsyncWorkPhase: usize = 0x0;
            };


            pub const EventClientProcessInput_t = struct {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flTickInterval: usize = 0x2C;
                pub const m_flTickStartTime: usize = 0x30;
            };


            pub const EventServerEndSimulate_t = struct {
                pub const m_bLastTick: usize = 0x0;
            };


            pub const EventServerPollNetworking_t = struct {
            };
        };
    };
};
