


#![allow(non_upper_case_globals, non_camel_case_types, non_snake_case, unused)]

pub mod cs2_dumper {
    pub mod schemas {



        pub mod engine2_dll {


            #[repr(u32)]
            pub enum EntityDormancyType_t {
                ENTITY_NOT_DORMANT = 0x0,
                ENTITY_DORMANT = 0x1,
                ENTITY_SUSPENDED = 0x2
            }


            #[repr(u32)]
            pub enum EntityIOTargetType_t {
                ENTITY_IO_TARGET_INVALID = u32::MAX,
                ENTITY_IO_TARGET_ENTITYNAME = 0x2,
                ENTITY_IO_TARGET_EHANDLE = 0x6,
                ENTITY_IO_TARGET_ENTITYNAME_OR_CLASSNAME = 0x7
            }


            pub mod CEntityInstance {
                pub const m_iszPrivateVScripts: usize = 0x8;
                pub const m_pEntity: usize = 0x10;
                pub const m_CScriptComponent: usize = 0x28;
            }


            pub mod CEntityComponent {
            }





            pub mod CScriptComponent {
                pub const m_scriptClassName: usize = 0x30;
            }





            pub mod CEntityIdentity {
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
            }


            pub mod EventClientPostSimulate_t {
            }


            pub mod EventSimpleLoopFrameUpdate_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
            }


            pub mod EventPostAdvanceTick_t {
                pub const m_nCurrentTick: usize = 0x30;
                pub const m_nCurrentTickThisFrame: usize = 0x34;
                pub const m_nTotalTicksThisFrame: usize = 0x38;
                pub const m_nTotalTicks: usize = 0x3C;
            }


            pub mod CEntityIOOutput {
            }


            pub mod EventClientSceneSystemThreadStateChange_t {
                pub const m_bThreadsActive: usize = 0x0;
            }


            pub mod EventClientOutput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRealTime: usize = 0x2C;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x30;
                pub const m_bRenderOnly: usize = 0x34;
            }


            pub mod EventServerPostSimulate_t {
                pub const m_bLastTickBeforeClientUpdate: usize = 0x30;
            }


            pub mod CEntityComponentHelper {
                pub const m_flags: usize = 0x8;
                pub const m_pInfo: usize = 0x10;
                pub const m_nPriority: usize = 0x18;
                pub const m_pNext: usize = 0x20;
            }


            pub mod GameTime_t {
                pub const m_Value: usize = 0x0;
            }


            pub mod EventServerBeginSimulate_t {
            }





            pub mod EntityIOQueuePrioritizedEvent_t {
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
            }


            pub mod EventServerEndAsyncPostTickWork_t {
            }


            pub mod EventClientAdvanceTick_t {
            }


            pub mod CNetworkVarChainer {
                pub const m_PathIndex: usize = 0x20;
            }


            pub mod EventClientSimulate_t {
            }


            pub mod EventClientPostOutput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRenderFrameTime: usize = 0x30;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x34;
                pub const m_bRenderOnly: usize = 0x38;
            }


            pub mod GameTick_t {
                pub const m_Value: usize = 0x0;
            }


            pub mod EventClientPollInput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
            }


            pub mod EventPreDataUpdate_t {
                pub const m_nCount: usize = 0x0;
            }


            pub mod EventClientProcessGameInput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
            }


            pub mod EventFrameBoundary_t {
                pub const m_flFrameTime: usize = 0x0;
            }


            pub mod EventAppShutdown_t {
                pub const m_nDummy0: usize = 0x0;
            }


            pub mod EventServerPostAdvanceTick_t {
                pub const m_bLastTickBeforeClientUpdate: usize = 0x40;
            }


            pub mod EventProfileStorageAvailable_t {
                pub const m_nSplitScreenSlot: usize = 0x0;
            }


            pub mod EventPostDataUpdate_t {
                pub const m_nCount: usize = 0x0;
            }


            pub mod EventClientPreSimulate_t {
            }


            pub mod EventClientPauseSimulate_t {
            }


            pub mod EventClientProcessNetworking_t {
                pub const m_nTickCount: usize = 0x0;
            }


            pub mod CEntityAttributeTable {
                pub const m_Attributes: usize = 0x0;
                pub const m_Names: usize = 0x28;
            }


            pub mod EventClientPreOutputParallelWithServer_t {
            }


            pub mod EventAdvanceTick_t {
                pub const m_nCurrentTick: usize = 0x30;
                pub const m_nCurrentTickThisFrame: usize = 0x34;
                pub const m_nTotalTicksThisFrame: usize = 0x38;
                pub const m_nTotalTicks: usize = 0x3C;
            }


            pub mod EventSplitScreenStateChanged_t {
            }


            pub mod EventClientPostAdvanceTick_t {
            }


            pub mod EventBugBug_t {
            }


            pub mod CVariantDefaultAllocator {
            }


            pub mod EventBugBugComplete_t {
                pub const m_pPayload: usize = 0x0;
            }


            pub mod EventModInitialized_t {
            }


            pub mod EventClientPreOutput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRenderTime: usize = 0x28;
                pub const m_flRenderFrameTime: usize = 0x30;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x38;
                pub const m_flRealTime: usize = 0x40;
                pub const m_bRenderOnly: usize = 0x44;
            }


            pub mod EventClientFrameSimulate_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flFrameTime: usize = 0x2C;
                pub const m_bScheduleSendTickPacket: usize = 0x30;
            }


            pub mod EventServerAdvanceTick_t {
            }


            pub mod EventSetTime_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_nClientOutputFrames: usize = 0x28;
                pub const m_flRealTime: usize = 0x30;
                pub const m_flRenderTime: usize = 0x38;
                pub const m_flRenderFrameTime: usize = 0x40;
                pub const m_flRenderFrameTimeUnbounded: usize = 0x48;
                pub const m_flRenderFrameTimeUnscaled: usize = 0x50;
                pub const m_flTickRemainder: usize = 0x58;
            }


            pub mod EventSimulate_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_bFirstTick: usize = 0x28;
                pub const m_bLastTick: usize = 0x29;
            }


            pub mod CEntityKeyValues {
            }


            pub mod EventClientAdvanceNonRenderedFrame_t {
            }


            pub mod EventServerProcessNetworking_t {
            }


            pub mod CEmptyEntityInstance {
            }


            pub mod EntComponentInfo_t {
                pub const m_pName: usize = 0x0;
                pub const m_pCPPClassname: usize = 0x8;
                pub const m_pNetworkDataReferencedDescription: usize = 0x10;
                pub const m_pNetworkDataReferencedPtrPropDescription: usize = 0x18;
                pub const m_nRuntimeIndex: usize = 0x20;
                pub const m_nFlags: usize = 0x24;
                pub const m_pBaseClassComponentHelper: usize = 0x58;
            }


            pub mod EngineLoopState_t {
                pub const m_nPlatWindowWidth: usize = 0x18;
                pub const m_nPlatWindowHeight: usize = 0x1C;
                pub const m_nRenderWidth: usize = 0x20;
                pub const m_nRenderHeight: usize = 0x24;
            }


            pub mod EventClientPollNetworking_t {
                pub const m_nTickCount: usize = 0x0;
                pub const m_nTotalTicks: usize = 0x4;
            }


            pub mod EventServerBeginAsyncPostTickWork_t {
                pub const m_bIsOncePerFrameAsyncWorkPhase: usize = 0x0;
            }


            pub mod EventClientProcessInput_t {
                pub const m_LoopState: usize = 0x0;
                pub const m_flRealTime: usize = 0x28;
                pub const m_flTickInterval: usize = 0x2C;
                pub const m_flTickStartTime: usize = 0x30;
            }


            pub mod EventServerEndSimulate_t {
                pub const m_bLastTick: usize = 0x0;
            }


            pub mod EventServerPollNetworking_t {
            }
        }
    }
}
