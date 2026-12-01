


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const pulse_system_dll = struct {


            pub const PulseBestOutflowRules_t = enum(u32) {
                SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
                SORT_BY_OUTFLOW_INDEX = 0x1
            };


            pub const PulseTestEnumFlags_t = enum(u32) {
                NONE = 0x0,
                FIRST = 0x1,
                SECOND = 0x2,
                THIRD = 0x4
            };


            pub const PulseTestEnumShape_t = enum(u32) {
                CIRCLE = 0x64,
                SQUARE = 0xC8,
                TRIANGLE = 0x12C
            };


            pub const PulseCursorCancelPriority_t = enum(u32) {
                None = 0x0,
                CancelOnSucceeded = 0x1,
                SoftCancel = 0x2,
                HardCancel = 0x3
            };


            pub const PulseTestEnumFlagsAlt_t = enum(u32) {
                NONE = 0x0,
                FIRST = 0x1
            };


            pub const PulseMethodCallMode_t = enum(u32) {
                SYNC_WAIT_FOR_COMPLETION = 0x0,
                ASYNC_FIRE_AND_FORGET = 0x1
            };


            pub const PulseTestEnumColor_t = enum(u32) {
                BLACK = 0x0,
                WHITE = 0x1,
                RED = 0x2,
                GREEN = 0x3,
                BLUE = 0x4
            };


            pub const PulseCursorWakePriority_t = enum(u32) {
                WakeElegantly = 0x0,
                WakeImmediate = 0x1
            };






            pub const CPulseCell_Step_TestDomainDestroyFakeEntity = struct {
            };








            pub const CPulseCell_WaitForCursorsWithTag = struct {
                pub const m_bTagSelfWhenComplete: usize = 0x128;
                pub const m_nDesiredKillPriority: usize = 0x12C;
            };





            pub const CPulseCell_RaceCursors = struct {
                pub const m_Outflows: usize = 0xD8;
                pub const m_OnFinished: usize = 0xF0;
            };





            pub const CPulseCell_Test_NoInflow = struct {
            };


            pub const CPulseGraphInstance_TestDomain_FakeEntityOwner = struct {
            };





            pub const CPulseCell_Base = struct {
                pub const m_nEditorNodeID: usize = 0x8;
            };


            pub const CPulse_ResumePoint = struct {
            };


            pub const CTestDomainDerived_Cursor = struct {
                pub const m_nCursorValueA: usize = 0xD8;
                pub const m_nCursorValueB: usize = 0xDC;
            };









            pub const CPulseCell_PickBestOutflowSelector = struct {
                pub const m_nCheckType: usize = 0x48;
                pub const m_OutflowList: usize = 0x50;
            };








            pub const CPulseCell_WaitForObservable = struct {
                pub const m_Condition: usize = 0xD8;
                pub const m_OnTrue: usize = 0x168;
            };


            pub const CPulse_OutflowConnection = struct {
                pub const m_SourceOutflowName: usize = 0x0;
                pub const m_nDestChunk: usize = 0x10;
                pub const m_nInstruction: usize = 0x14;
                pub const m_OutflowRegisterMap: usize = 0x18;
            };





            pub const CPulseGraphDef = struct {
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
            };





            pub const CPulseCell_TestYieldForever = struct {
            };


            pub const CPulseGraphInstance_TestDomain_UseReadOnlyBlackboardView = struct {
            };





            pub const CPulseCell_TestWaitWithCursorState__InstanceState_t = struct {
                pub const m_nDummy: usize = 0x0;
            };





            pub const CPulseCell_FireCursors = struct {
                pub const m_Outflows: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            };





            pub const CPulseCell_Timeline__TimelineEvent_t = struct {
                pub const m_flTimeFromPrevious: usize = 0x0;
                pub const m_EventOutflow: usize = 0x8;
            };





            pub const CPulseCell_IntervalTimer__CursorState_t = struct {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
                pub const m_flWaitInterval: usize = 0x8;
                pub const m_flWaitIntervalHigh: usize = 0xC;
                pub const m_bCompleteOnNextWake: usize = 0x10;
            };





            pub const CPulseCell_BaseRequirement = struct {
            };






            pub const CPulseCell_BaseState = struct {
            };





            pub const OutflowWithRequirements_t = struct {
                pub const m_Connection: usize = 0x0;
                pub const m_DestinationFlowNodeID: usize = 0x48;
                pub const m_RequirementNodeIDs: usize = 0x50;
                pub const m_nCursorStateBlockIndex: usize = 0x68;
            };





            pub const CPulseCell_IsRequirementValid = struct {
            };






            pub const CPulseCell_Value_Gradient = struct {
                pub const m_Gradient: usize = 0x48;
            };






            pub const CPulseCell_TestWaitWithAutoTracepoints = struct {
                pub const m_TracePrefix: usize = 0xD8;
                pub const m_WakeResume: usize = 0xE0;
            };





            pub const PulseNodeDynamicOutflows_t__DynamicOutflow_t = struct {
                pub const m_OutflowID: usize = 0x0;
                pub const m_Connection: usize = 0x8;
            };





            pub const CPulseCell_Test_MultiOutflow_WithParams = struct {
                pub const m_Out1: usize = 0x48;
                pub const m_Out2: usize = 0x90;
            };


            pub const CBasePulseGraphInstance = struct {
            };





            pub const CPulseCell_Inflow_GraphHook = struct {
                pub const m_HookName: usize = 0x80;
            };


            pub const SignatureOutflow_Resume = struct {
            };





            pub const CPulseCell_Test_MultiOutflow_WithParams_Yielding__CursorState_t = struct {
                pub const nTestStep: usize = 0x0;
            };


            pub const CPulseTurtleGraphicsCursor = struct {
                pub const m_Color: usize = 0xD8;
                pub const m_vPos: usize = 0xDC;
                pub const m_flHeadingDeg: usize = 0xE4;
                pub const m_bPenUp: usize = 0xE8;
            };





            pub const CPulseCell_TestWaitWithCursorState__CursorState_t = struct {
                pub const flWaitValue: usize = 0x0;
                pub const bFail: usize = 0x4;
                pub const m_hSelfCursor: usize = 0x8;
                pub const m_hSelfCellInstanceUntyped: usize = 0x14;
                pub const m_hSelfCellInstance: usize = 0x1C;
            };





            pub const CPulseCell_Inflow_BaseEntrypoint = struct {
                pub const m_EntryChunk: usize = 0x48;
                pub const m_RegisterMap: usize = 0x50;
            };





            pub const CPulseCell_Test_MultiInflow_NoDefault = struct {
            };






            pub const CPulseCell_WaitForCursorsWithTagBase = struct {
                pub const m_nCursorsAllowedToWait: usize = 0xD8;
                pub const m_WaitComplete: usize = 0xE0;
            };





            pub const CPulse_InvokeBinding = struct {
                pub const m_RegisterMap: usize = 0x0;
                pub const m_FuncName: usize = 0x30;
                pub const m_nCellIndex: usize = 0x40;
                pub const m_nSrcChunk: usize = 0x44;
                pub const m_nSrcInstruction: usize = 0x48;
            };









            pub const CPulseCell_IntervalTimer = struct {
                pub const m_Completed: usize = 0xD8;
                pub const m_OnInterval: usize = 0x120;
            };





            pub const CPulseCell_BaseLerp = struct {
                pub const m_WakeResume: usize = 0xD8;
            };







            pub const CPulseCell_Value_TestValue50 = struct {
            };





            pub const CPulseCell_Test_MultiOutflow_WithParams_Yielding = struct {
                pub const m_Out1: usize = 0xD8;
                pub const m_AsyncChild1: usize = 0x120;
                pub const m_AsyncChild2: usize = 0x168;
                pub const m_YieldResume1: usize = 0x1B0;
                pub const m_YieldResume2: usize = 0x1F8;
            };






            pub const CPulseCell_Value_Curve = struct {
                pub const m_Curve: usize = 0x48;
            };





            pub const CPulseCell_Inflow_EventHandler = struct {
                pub const m_EventName: usize = 0x80;
            };





            pub const CPulseCell_BaseFlow = struct {
            };






            pub const CPulseCell_Step_TestDomainTracepoint = struct {
            };





            pub const CPulseCell_Outflow_CycleShuffled__InstanceState_t = struct {
                pub const m_Shuffle: usize = 0x0;
                pub const m_nNextShuffle: usize = 0x20;
            };





            pub const CPulseCell_BaseLerp__CursorState_t = struct {
                pub const m_StartTime: usize = 0x0;
                pub const m_EndTime: usize = 0x4;
            };


            pub const CPulseGraphInstance_TestDomain_Derived = struct {
                pub const m_nInstanceValueX: usize = 0xD0;
            };


            pub const CPulseGraphInstance_TestDomain = struct {
                pub const m_bIsRunningUnitTests: usize = 0xA0;
                pub const m_bExplicitTimeStepping: usize = 0xA1;
                pub const m_bExpectingToDestroyWithYieldedCursors: usize = 0xA2;
                pub const m_bQuietTracepoints: usize = 0xA3;
                pub const m_bExpectingCursorTerminatedDueToMaxInstructions: usize = 0xA4;
                pub const m_nCursorsTerminatedDueToMaxInstructions: usize = 0xA8;
                pub const m_nNextValidateIndex: usize = 0xAC;
                pub const m_Tracepoints: usize = 0xB0;
                pub const m_bTestYesOrNoPath: usize = 0xC8;
            };


            pub const SignatureOutflow_Continue = struct {
            };





            pub const CPulseCell_Timeline = struct {
                pub const m_TimelineEvents: usize = 0xD8;
                pub const m_bWaitForChildOutflows: usize = 0xF0;
                pub const m_OnFinished: usize = 0xF8;
            };





            pub const CPulseCell_Inflow_EntOutputHandler = struct {
                pub const m_SourceEntity: usize = 0x80;
                pub const m_SourceOutput: usize = 0x90;
                pub const m_ExpectedParamType: usize = 0xA0;
            };







            pub const CPulseCell_Outflow_TestExplicitYesNo = struct {
                pub const m_Yes: usize = 0x48;
                pub const m_No: usize = 0x90;
            };







            pub const CPulseCell_Outflow_TestRandomYesNo = struct {
                pub const m_Yes: usize = 0x48;
                pub const m_No: usize = 0x90;
            };





            pub const CPulseCell_Outflow_CycleOrdered__InstanceState_t = struct {
                pub const m_nNextIndex: usize = 0x0;
            };





            pub const CPulseCell_LimitCount__InstanceState_t = struct {
                pub const m_nCurrentCount: usize = 0x0;
            };





            pub const CPulseCell_Test_MultiInflow_WithDefault = struct {
            };





            pub const CPulseCell_Step_DebugLog = struct {
            };






            pub const CPulseCell_BaseYieldingInflow = struct {
                pub const m_BaseFlow_OnAfterCancel: usize = 0x48;
                pub const m_BaseFlow_WhileActive: usize = 0x90;
            };





            pub const PulseNodeDynamicOutflows_t = struct {
                pub const m_Outflows: usize = 0x0;
            };


            pub const CPulseCell_IsRequirementValid__Criteria_t = struct {
                pub const m_bIsValid: usize = 0x0;
            };





            pub const CPulseCell_Inflow_ObservableVariableListener = struct {
                pub const m_nBlackboardReference: usize = 0x80;
                pub const m_bSelfReference: usize = 0x82;
            };





            pub const CPulseCell_Outflow_CycleOrdered = struct {
                pub const m_Outputs: usize = 0x48;
            };





            pub const PulseSelectorOutflowList_t = struct {
                pub const m_Outflows: usize = 0x0;
            };


            pub const CPulseGraphInstance_TurtleGraphics = struct {
            };






            pub const CPulseCell_Val_TestDomainGetEntityName = struct {
            };









            pub const CPulseCell_Inflow_Wait = struct {
                pub const m_WakeResume: usize = 0xD8;
            };





            pub const CPulseCell_TestWaitWithCursorState = struct {
                pub const m_WakeResume: usize = 0xD8;
                pub const m_WakeFail: usize = 0x120;
            };





            pub const CPulseCell_Outflow_CycleShuffled = struct {
                pub const m_Outputs: usize = 0x48;
            };





            pub const CPulseCell_Inflow_Method = struct {
                pub const m_MethodName: usize = 0x80;
                pub const m_Description: usize = 0x90;
                pub const m_bIsPublic: usize = 0x98;
                pub const m_Args: usize = 0xA0;
                pub const m_ReturnValues: usize = 0xB0;
            };





            pub const CPulseCell_BaseValue = struct {
            };








            pub const CPulseCell_BooleanSwitchState = struct {
                pub const m_Condition: usize = 0xD8;
                pub const m_WhenTrue: usize = 0x168;
                pub const m_WhenFalse: usize = 0x1B0;
            };





            pub const CPulseCell_Inflow_Yield = struct {
                pub const m_UnyieldResume: usize = 0xD8;
            };


            pub const CPulseCell_Unknown = struct {
                pub const m_UnknownKeys: usize = 0x48;
            };





            pub const CPulseCell_Outflow_CycleRandom = struct {
                pub const m_Outputs: usize = 0x48;
            };





            pub const CPulseCell_Step_PublicOutput = struct {
                pub const m_OutputIndex: usize = 0x48;
            };






            pub const CPulseCell_Val_TestDomainFindEntityByName = struct {
            };





            pub const CPulse_BlackboardReference = struct {
                pub const m_hBlackboardResource: usize = 0x0;
                pub const m_BlackboardResource: usize = 0x8;
                pub const m_nNodeID: usize = 0x18;
                pub const m_NodeName: usize = 0x20;
            };





            pub const CPulseCell_ReturnValues = struct {
            };








            pub const CPulseCell_Value_RandomInt = struct {
            };






            pub const CPulseCell_TestEnums = struct {
                pub const m_nReferenceColor: usize = 0x48;
                pub const m_nReferenceFlags: usize = 0x4C;
            };







            pub const CPulseCell_Step_TestDomainEntFire = struct {
                pub const m_Input: usize = 0x48;
            };









            pub const CPulseCell_ExampleSelector = struct {
                pub const m_OutflowList: usize = 0x48;
            };





            pub const CPulse_CallInfo = struct {
                pub const m_PortName: usize = 0x0;
                pub const m_nEditorNodeID: usize = 0x10;
                pub const m_RegisterMap: usize = 0x18;
                pub const m_CallMethodID: usize = 0x48;
                pub const m_nSrcChunk: usize = 0x4C;
                pub const m_nSrcInstruction: usize = 0x50;
                pub const m_nBreakDestChunk: usize = 0x54;
                pub const m_nBreakDestInstruction: usize = 0x58;
            };





            pub const CPulseCell_InlineNodeSkipSelector = struct {
                pub const m_nFlowNodeID: usize = 0x48;
                pub const m_bAnd: usize = 0x4C;
                pub const m_PassOutflow: usize = 0x50;
                pub const m_FailOutflow: usize = 0x68;
            };


            pub const CPulseCell_ExampleCriteria__Criteria_t = struct {
                pub const m_flFloatValue1: usize = 0x0;
                pub const m_flFloatValue2: usize = 0x4;
                pub const m_bMyBool: usize = 0x8;
            };







            pub const CPulseCell_ExampleCriteria = struct {
            };







            pub const CPulseCell_LimitCount = struct {
                pub const m_nLimitCount: usize = 0x48;
            };





            pub const CPulseCell_Step_CallExternalMethod = struct {
                pub const m_MethodName: usize = 0xD8;
                pub const m_nBlackboardIndex: usize = 0xE8;
                pub const m_ExpectedArgs: usize = 0xF0;
                pub const m_nAsyncCallMode: usize = 0x100;
                pub const m_OnFinished: usize = 0x108;
            };


            pub const CPulseCell_LimitCount__Criteria_t = struct {
                pub const m_bLimitCountPasses: usize = 0x0;
            };






            pub const CPulseCell_Step_TestDomainCreateFakeEntity = struct {
            };





            pub const CPulseCell_TestYieldWithObservables = struct {
                pub const m_flWatchForFloatValue: usize = 0xD8;
                pub const m_LiveFloatValue: usize = 0xE0;
                pub const m_WatchForStringValue: usize = 0x170;
                pub const m_LiveStringValue: usize = 0x178;
                pub const m_WakeResume: usize = 0x208;
            };








            pub const CPulseCell_CursorQueue = struct {
                pub const m_nCursorsAllowedToRunParallel: usize = 0x128;
            };








            pub const CPulseCell_Value_RandomFloat = struct {
            };


            pub const CPulseExecCursor = struct {
            };


            pub const TestComponent_t = struct {
                pub const m_ComponentData: usize = 0x8;
            };
        };
    };
};
