


namespace CS2Dumper.Schemas {



    public static class PulseSystemDll {


        public enum PulseBestOutflowRules_t : uint {
            SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
            SORT_BY_OUTFLOW_INDEX = 0x1
        }


        public enum PulseTestEnumFlags_t : uint {
            NONE = 0x0,
            FIRST = 0x1,
            SECOND = 0x2,
            THIRD = 0x4
        }


        public enum PulseTestEnumShape_t : uint {
            CIRCLE = 0x64,
            SQUARE = 0xC8,
            TRIANGLE = 0x12C
        }


        public enum PulseCursorCancelPriority_t : uint {
            None = 0x0,
            CancelOnSucceeded = 0x1,
            SoftCancel = 0x2,
            HardCancel = 0x3
        }


        public enum PulseTestEnumFlagsAlt_t : uint {
            NONE = 0x0,
            FIRST = 0x1
        }


        public enum PulseMethodCallMode_t : uint {
            SYNC_WAIT_FOR_COMPLETION = 0x0,
            ASYNC_FIRE_AND_FORGET = 0x1
        }


        public enum PulseTestEnumColor_t : uint {
            BLACK = 0x0,
            WHITE = 0x1,
            RED = 0x2,
            GREEN = 0x3,
            BLUE = 0x4
        }


        public enum PulseCursorWakePriority_t : uint {
            WakeElegantly = 0x0,
            WakeImmediate = 0x1
        }






        public static class CPulseCell_Step_TestDomainDestroyFakeEntity {
        }








        public static class CPulseCell_WaitForCursorsWithTag {
            public const nint m_bTagSelfWhenComplete = 0x128;
            public const nint m_nDesiredKillPriority = 0x12C;
        }





        public static class CPulseCell_RaceCursors {
            public const nint m_Outflows = 0xD8;
            public const nint m_OnFinished = 0xF0;
        }





        public static class CPulseCell_Test_NoInflow {
        }


        public static class CPulseGraphInstance_TestDomain_FakeEntityOwner {
        }





        public static class CPulseCell_Base {
            public const nint m_nEditorNodeID = 0x8;
        }


        public static class CPulse_ResumePoint {
        }


        public static class CTestDomainDerived_Cursor {
            public const nint m_nCursorValueA = 0xD8;
            public const nint m_nCursorValueB = 0xDC;
        }









        public static class CPulseCell_PickBestOutflowSelector {
            public const nint m_nCheckType = 0x48;
            public const nint m_OutflowList = 0x50;
        }








        public static class CPulseCell_WaitForObservable {
            public const nint m_Condition = 0xD8;
            public const nint m_OnTrue = 0x168;
        }


        public static class CPulse_OutflowConnection {
            public const nint m_SourceOutflowName = 0x0;
            public const nint m_nDestChunk = 0x10;
            public const nint m_nInstruction = 0x14;
            public const nint m_OutflowRegisterMap = 0x18;
        }





        public static class CPulseGraphDef {
            public const nint m_DomainIdentifier = 0x8;
            public const nint m_DomainSubType = 0x18;
            public const nint m_ParentMapName = 0x30;
            public const nint m_ParentXmlName = 0x40;
            public const nint m_Chunks = 0x50;
            public const nint m_Cells = 0x68;
            public const nint m_Vars = 0x80;
            public const nint m_TempVarBanks = 0x98;
            public const nint m_PublicOutputs = 0xB0;
            public const nint m_InvokeBindings = 0xC8;
            public const nint m_CallInfos = 0xE0;
            public const nint m_Constants = 0xF8;
            public const nint m_DomainValues = 0x110;
            public const nint m_BlackboardReferences = 0x128;
            public const nint m_OutputConnections = 0x140;
        }





        public static class CPulseCell_TestYieldForever {
        }


        public static class CPulseGraphInstance_TestDomain_UseReadOnlyBlackboardView {
        }





        public static class CPulseCell_TestWaitWithCursorState__InstanceState_t {
            public const nint m_nDummy = 0x0;
        }





        public static class CPulseCell_FireCursors {
            public const nint m_Outflows = 0xD8;
            public const nint m_bWaitForChildOutflows = 0xF0;
            public const nint m_OnFinished = 0xF8;
        }





        public static class CPulseCell_Timeline__TimelineEvent_t {
            public const nint m_flTimeFromPrevious = 0x0;
            public const nint m_EventOutflow = 0x8;
        }





        public static class CPulseCell_IntervalTimer__CursorState_t {
            public const nint m_StartTime = 0x0;
            public const nint m_EndTime = 0x4;
            public const nint m_flWaitInterval = 0x8;
            public const nint m_flWaitIntervalHigh = 0xC;
            public const nint m_bCompleteOnNextWake = 0x10;
        }





        public static class CPulseCell_BaseRequirement {
        }






        public static class CPulseCell_BaseState {
        }





        public static class OutflowWithRequirements_t {
            public const nint m_Connection = 0x0;
            public const nint m_DestinationFlowNodeID = 0x48;
            public const nint m_RequirementNodeIDs = 0x50;
            public const nint m_nCursorStateBlockIndex = 0x68;
        }





        public static class CPulseCell_IsRequirementValid {
        }






        public static class CPulseCell_Value_Gradient {
            public const nint m_Gradient = 0x48;
        }






        public static class CPulseCell_TestWaitWithAutoTracepoints {
            public const nint m_TracePrefix = 0xD8;
            public const nint m_WakeResume = 0xE0;
        }





        public static class PulseNodeDynamicOutflows_t__DynamicOutflow_t {
            public const nint m_OutflowID = 0x0;
            public const nint m_Connection = 0x8;
        }





        public static class CPulseCell_Test_MultiOutflow_WithParams {
            public const nint m_Out1 = 0x48;
            public const nint m_Out2 = 0x90;
        }


        public static class CBasePulseGraphInstance {
        }





        public static class CPulseCell_Inflow_GraphHook {
            public const nint m_HookName = 0x80;
        }


        public static class SignatureOutflow_Resume {
        }





        public static class CPulseCell_Test_MultiOutflow_WithParams_Yielding__CursorState_t {
            public const nint nTestStep = 0x0;
        }


        public static class CPulseTurtleGraphicsCursor {
            public const nint m_Color = 0xD8;
            public const nint m_vPos = 0xDC;
            public const nint m_flHeadingDeg = 0xE4;
            public const nint m_bPenUp = 0xE8;
        }





        public static class CPulseCell_TestWaitWithCursorState__CursorState_t {
            public const nint flWaitValue = 0x0;
            public const nint bFail = 0x4;
            public const nint m_hSelfCursor = 0x8;
            public const nint m_hSelfCellInstanceUntyped = 0x14;
            public const nint m_hSelfCellInstance = 0x1C;
        }





        public static class CPulseCell_Inflow_BaseEntrypoint {
            public const nint m_EntryChunk = 0x48;
            public const nint m_RegisterMap = 0x50;
        }





        public static class CPulseCell_Test_MultiInflow_NoDefault {
        }






        public static class CPulseCell_WaitForCursorsWithTagBase {
            public const nint m_nCursorsAllowedToWait = 0xD8;
            public const nint m_WaitComplete = 0xE0;
        }





        public static class CPulse_InvokeBinding {
            public const nint m_RegisterMap = 0x0;
            public const nint m_FuncName = 0x30;
            public const nint m_nCellIndex = 0x40;
            public const nint m_nSrcChunk = 0x44;
            public const nint m_nSrcInstruction = 0x48;
        }









        public static class CPulseCell_IntervalTimer {
            public const nint m_Completed = 0xD8;
            public const nint m_OnInterval = 0x120;
        }





        public static class CPulseCell_BaseLerp {
            public const nint m_WakeResume = 0xD8;
        }







        public static class CPulseCell_Value_TestValue50 {
        }





        public static class CPulseCell_Test_MultiOutflow_WithParams_Yielding {
            public const nint m_Out1 = 0xD8;
            public const nint m_AsyncChild1 = 0x120;
            public const nint m_AsyncChild2 = 0x168;
            public const nint m_YieldResume1 = 0x1B0;
            public const nint m_YieldResume2 = 0x1F8;
        }






        public static class CPulseCell_Value_Curve {
            public const nint m_Curve = 0x48;
        }





        public static class CPulseCell_Inflow_EventHandler {
            public const nint m_EventName = 0x80;
        }





        public static class CPulseCell_BaseFlow {
        }






        public static class CPulseCell_Step_TestDomainTracepoint {
        }





        public static class CPulseCell_Outflow_CycleShuffled__InstanceState_t {
            public const nint m_Shuffle = 0x0;
            public const nint m_nNextShuffle = 0x20;
        }





        public static class CPulseCell_BaseLerp__CursorState_t {
            public const nint m_StartTime = 0x0;
            public const nint m_EndTime = 0x4;
        }


        public static class CPulseGraphInstance_TestDomain_Derived {
            public const nint m_nInstanceValueX = 0xD0;
        }


        public static class CPulseGraphInstance_TestDomain {
            public const nint m_bIsRunningUnitTests = 0xA0;
            public const nint m_bExplicitTimeStepping = 0xA1;
            public const nint m_bExpectingToDestroyWithYieldedCursors = 0xA2;
            public const nint m_bQuietTracepoints = 0xA3;
            public const nint m_bExpectingCursorTerminatedDueToMaxInstructions = 0xA4;
            public const nint m_nCursorsTerminatedDueToMaxInstructions = 0xA8;
            public const nint m_nNextValidateIndex = 0xAC;
            public const nint m_Tracepoints = 0xB0;
            public const nint m_bTestYesOrNoPath = 0xC8;
        }


        public static class SignatureOutflow_Continue {
        }





        public static class CPulseCell_Timeline {
            public const nint m_TimelineEvents = 0xD8;
            public const nint m_bWaitForChildOutflows = 0xF0;
            public const nint m_OnFinished = 0xF8;
        }





        public static class CPulseCell_Inflow_EntOutputHandler {
            public const nint m_SourceEntity = 0x80;
            public const nint m_SourceOutput = 0x90;
            public const nint m_ExpectedParamType = 0xA0;
        }







        public static class CPulseCell_Outflow_TestExplicitYesNo {
            public const nint m_Yes = 0x48;
            public const nint m_No = 0x90;
        }







        public static class CPulseCell_Outflow_TestRandomYesNo {
            public const nint m_Yes = 0x48;
            public const nint m_No = 0x90;
        }





        public static class CPulseCell_Outflow_CycleOrdered__InstanceState_t {
            public const nint m_nNextIndex = 0x0;
        }





        public static class CPulseCell_LimitCount__InstanceState_t {
            public const nint m_nCurrentCount = 0x0;
        }





        public static class CPulseCell_Test_MultiInflow_WithDefault {
        }





        public static class CPulseCell_Step_DebugLog {
        }






        public static class CPulseCell_BaseYieldingInflow {
            public const nint m_BaseFlow_OnAfterCancel = 0x48;
            public const nint m_BaseFlow_WhileActive = 0x90;
        }





        public static class PulseNodeDynamicOutflows_t {
            public const nint m_Outflows = 0x0;
        }


        public static class CPulseCell_IsRequirementValid__Criteria_t {
            public const nint m_bIsValid = 0x0;
        }





        public static class CPulseCell_Inflow_ObservableVariableListener {
            public const nint m_nBlackboardReference = 0x80;
            public const nint m_bSelfReference = 0x82;
        }





        public static class CPulseCell_Outflow_CycleOrdered {
            public const nint m_Outputs = 0x48;
        }





        public static class PulseSelectorOutflowList_t {
            public const nint m_Outflows = 0x0;
        }


        public static class CPulseGraphInstance_TurtleGraphics {
        }






        public static class CPulseCell_Val_TestDomainGetEntityName {
        }









        public static class CPulseCell_Inflow_Wait {
            public const nint m_WakeResume = 0xD8;
        }





        public static class CPulseCell_TestWaitWithCursorState {
            public const nint m_WakeResume = 0xD8;
            public const nint m_WakeFail = 0x120;
        }





        public static class CPulseCell_Outflow_CycleShuffled {
            public const nint m_Outputs = 0x48;
        }





        public static class CPulseCell_Inflow_Method {
            public const nint m_MethodName = 0x80;
            public const nint m_Description = 0x90;
            public const nint m_bIsPublic = 0x98;
            public const nint m_Args = 0xA0;
            public const nint m_ReturnValues = 0xB0;
        }





        public static class CPulseCell_BaseValue {
        }








        public static class CPulseCell_BooleanSwitchState {
            public const nint m_Condition = 0xD8;
            public const nint m_WhenTrue = 0x168;
            public const nint m_WhenFalse = 0x1B0;
        }





        public static class CPulseCell_Inflow_Yield {
            public const nint m_UnyieldResume = 0xD8;
        }


        public static class CPulseCell_Unknown {
            public const nint m_UnknownKeys = 0x48;
        }





        public static class CPulseCell_Outflow_CycleRandom {
            public const nint m_Outputs = 0x48;
        }





        public static class CPulseCell_Step_PublicOutput {
            public const nint m_OutputIndex = 0x48;
        }






        public static class CPulseCell_Val_TestDomainFindEntityByName {
        }





        public static class CPulse_BlackboardReference {
            public const nint m_hBlackboardResource = 0x0;
            public const nint m_BlackboardResource = 0x8;
            public const nint m_nNodeID = 0x18;
            public const nint m_NodeName = 0x20;
        }





        public static class CPulseCell_ReturnValues {
        }








        public static class CPulseCell_Value_RandomInt {
        }






        public static class CPulseCell_TestEnums {
            public const nint m_nReferenceColor = 0x48;
            public const nint m_nReferenceFlags = 0x4C;
        }







        public static class CPulseCell_Step_TestDomainEntFire {
            public const nint m_Input = 0x48;
        }









        public static class CPulseCell_ExampleSelector {
            public const nint m_OutflowList = 0x48;
        }





        public static class CPulse_CallInfo {
            public const nint m_PortName = 0x0;
            public const nint m_nEditorNodeID = 0x10;
            public const nint m_RegisterMap = 0x18;
            public const nint m_CallMethodID = 0x48;
            public const nint m_nSrcChunk = 0x4C;
            public const nint m_nSrcInstruction = 0x50;
            public const nint m_nBreakDestChunk = 0x54;
            public const nint m_nBreakDestInstruction = 0x58;
        }





        public static class CPulseCell_InlineNodeSkipSelector {
            public const nint m_nFlowNodeID = 0x48;
            public const nint m_bAnd = 0x4C;
            public const nint m_PassOutflow = 0x50;
            public const nint m_FailOutflow = 0x68;
        }


        public static class CPulseCell_ExampleCriteria__Criteria_t {
            public const nint m_flFloatValue1 = 0x0;
            public const nint m_flFloatValue2 = 0x4;
            public const nint m_bMyBool = 0x8;
        }







        public static class CPulseCell_ExampleCriteria {
        }







        public static class CPulseCell_LimitCount {
            public const nint m_nLimitCount = 0x48;
        }





        public static class CPulseCell_Step_CallExternalMethod {
            public const nint m_MethodName = 0xD8;
            public const nint m_nBlackboardIndex = 0xE8;
            public const nint m_ExpectedArgs = 0xF0;
            public const nint m_nAsyncCallMode = 0x100;
            public const nint m_OnFinished = 0x108;
        }


        public static class CPulseCell_LimitCount__Criteria_t {
            public const nint m_bLimitCountPasses = 0x0;
        }






        public static class CPulseCell_Step_TestDomainCreateFakeEntity {
        }





        public static class CPulseCell_TestYieldWithObservables {
            public const nint m_flWatchForFloatValue = 0xD8;
            public const nint m_LiveFloatValue = 0xE0;
            public const nint m_WatchForStringValue = 0x170;
            public const nint m_LiveStringValue = 0x178;
            public const nint m_WakeResume = 0x208;
        }








        public static class CPulseCell_CursorQueue {
            public const nint m_nCursorsAllowedToRunParallel = 0x128;
        }








        public static class CPulseCell_Value_RandomFloat {
        }


        public static class CPulseExecCursor {
        }


        public static class TestComponent_t {
            public const nint m_ComponentData = 0x8;
        }
    }
}
