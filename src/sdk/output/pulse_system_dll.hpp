#pragma once

#include <cstddef>
#include <cstdint>

namespace cs2_dumper {
    namespace schemas {

        namespace pulse_system_dll {

            enum class PulseBestOutflowRules_t : uint32_t {
                SORT_BY_NUMBER_OF_VALID_CRITERIA = 0x0,
                SORT_BY_OUTFLOW_INDEX = 0x1
            };

            enum class PulseTestEnumFlags_t : uint32_t {
                NONE = 0x0,
                FIRST = 0x1,
                SECOND = 0x2,
                THIRD = 0x4
            };

            enum class PulseTestEnumShape_t : uint32_t {
                CIRCLE = 0x64,
                SQUARE = 0xC8,
                TRIANGLE = 0x12C
            };

            enum class PulseCursorCancelPriority_t : uint32_t {
                None = 0x0,
                CancelOnSucceeded = 0x1,
                SoftCancel = 0x2,
                HardCancel = 0x3
            };

            enum class PulseTestEnumFlagsAlt_t : uint32_t {
                NONE = 0x0,
                FIRST = 0x1
            };

            enum class PulseMethodCallMode_t : uint32_t {
                SYNC_WAIT_FOR_COMPLETION = 0x0,
                ASYNC_FIRE_AND_FORGET = 0x1
            };

            enum class PulseTestEnumColor_t : uint32_t {
                BLACK = 0x0,
                WHITE = 0x1,
                RED = 0x2,
                GREEN = 0x3,
                BLUE = 0x4
            };

            enum class PulseCursorWakePriority_t : uint32_t {
                WakeElegantly = 0x0,
                WakeImmediate = 0x1
            };

            namespace CPulseCell_Step_TestDomainDestroyFakeEntity {
            }

            namespace CPulseCell_WaitForCursorsWithTag {
                constexpr std::ptrdiff_t m_bTagSelfWhenComplete = 0x128;
                constexpr std::ptrdiff_t m_nDesiredKillPriority = 0x12C;
            }

            namespace CPulseCell_RaceCursors {
                constexpr std::ptrdiff_t m_Outflows = 0xD8;
                constexpr std::ptrdiff_t m_OnFinished = 0xF0;
            }

            namespace CPulseCell_Test_NoInflow {
            }

            namespace CPulseGraphInstance_TestDomain_FakeEntityOwner {
            }

            namespace CPulseCell_Base {
                constexpr std::ptrdiff_t m_nEditorNodeID = 0x8;
            }

            namespace CPulse_ResumePoint {
            }

            namespace CTestDomainDerived_Cursor {
                constexpr std::ptrdiff_t m_nCursorValueA = 0xD8;
                constexpr std::ptrdiff_t m_nCursorValueB = 0xDC;
            }

            namespace CPulseCell_PickBestOutflowSelector {
                constexpr std::ptrdiff_t m_nCheckType = 0x48;
                constexpr std::ptrdiff_t m_OutflowList = 0x50;
            }

            namespace CPulseCell_WaitForObservable {
                constexpr std::ptrdiff_t m_Condition = 0xD8;
                constexpr std::ptrdiff_t m_OnTrue = 0x168;
            }

            namespace CPulse_OutflowConnection {
                constexpr std::ptrdiff_t m_SourceOutflowName = 0x0;
                constexpr std::ptrdiff_t m_nDestChunk = 0x10;
                constexpr std::ptrdiff_t m_nInstruction = 0x14;
                constexpr std::ptrdiff_t m_OutflowRegisterMap = 0x18;
            }

            namespace CPulseGraphDef {
                constexpr std::ptrdiff_t m_DomainIdentifier = 0x8;
                constexpr std::ptrdiff_t m_DomainSubType = 0x18;
                constexpr std::ptrdiff_t m_ParentMapName = 0x30;
                constexpr std::ptrdiff_t m_ParentXmlName = 0x40;
                constexpr std::ptrdiff_t m_Chunks = 0x50;
                constexpr std::ptrdiff_t m_Cells = 0x68;
                constexpr std::ptrdiff_t m_Vars = 0x80;
                constexpr std::ptrdiff_t m_TempVarBanks = 0x98;
                constexpr std::ptrdiff_t m_PublicOutputs = 0xB0;
                constexpr std::ptrdiff_t m_InvokeBindings = 0xC8;
                constexpr std::ptrdiff_t m_CallInfos = 0xE0;
                constexpr std::ptrdiff_t m_Constants = 0xF8;
                constexpr std::ptrdiff_t m_DomainValues = 0x110;
                constexpr std::ptrdiff_t m_BlackboardReferences = 0x128;
                constexpr std::ptrdiff_t m_OutputConnections = 0x140;
            }

            namespace CPulseCell_TestYieldForever {
            }

            namespace CPulseGraphInstance_TestDomain_UseReadOnlyBlackboardView {
            }

            namespace CPulseCell_TestWaitWithCursorState__InstanceState_t {
                constexpr std::ptrdiff_t m_nDummy = 0x0;
            }

            namespace CPulseCell_FireCursors {
                constexpr std::ptrdiff_t m_Outflows = 0xD8;
                constexpr std::ptrdiff_t m_bWaitForChildOutflows = 0xF0;
                constexpr std::ptrdiff_t m_OnFinished = 0xF8;
            }

            namespace CPulseCell_Timeline__TimelineEvent_t {
                constexpr std::ptrdiff_t m_flTimeFromPrevious = 0x0;
                constexpr std::ptrdiff_t m_EventOutflow = 0x8;
            }

            namespace CPulseCell_IntervalTimer__CursorState_t {
                constexpr std::ptrdiff_t m_StartTime = 0x0;
                constexpr std::ptrdiff_t m_EndTime = 0x4;
                constexpr std::ptrdiff_t m_flWaitInterval = 0x8;
                constexpr std::ptrdiff_t m_flWaitIntervalHigh = 0xC;
                constexpr std::ptrdiff_t m_bCompleteOnNextWake = 0x10;
            }

            namespace CPulseCell_BaseRequirement {
            }

            namespace CPulseCell_BaseState {
            }

            namespace OutflowWithRequirements_t {
                constexpr std::ptrdiff_t m_Connection = 0x0;
                constexpr std::ptrdiff_t m_DestinationFlowNodeID = 0x48;
                constexpr std::ptrdiff_t m_RequirementNodeIDs = 0x50;
                constexpr std::ptrdiff_t m_nCursorStateBlockIndex = 0x68;
            }

            namespace CPulseCell_IsRequirementValid {
            }

            namespace CPulseCell_Value_Gradient {
                constexpr std::ptrdiff_t m_Gradient = 0x48;
            }

            namespace CPulseCell_TestWaitWithAutoTracepoints {
                constexpr std::ptrdiff_t m_TracePrefix = 0xD8;
                constexpr std::ptrdiff_t m_WakeResume = 0xE0;
            }

            namespace PulseNodeDynamicOutflows_t__DynamicOutflow_t {
                constexpr std::ptrdiff_t m_OutflowID = 0x0;
                constexpr std::ptrdiff_t m_Connection = 0x8;
            }

            namespace CPulseCell_Test_MultiOutflow_WithParams {
                constexpr std::ptrdiff_t m_Out1 = 0x48;
                constexpr std::ptrdiff_t m_Out2 = 0x90;
            }

            namespace CBasePulseGraphInstance {
            }

            namespace CPulseCell_Inflow_GraphHook {
                constexpr std::ptrdiff_t m_HookName = 0x80;
            }

            namespace SignatureOutflow_Resume {
            }

            namespace CPulseCell_Test_MultiOutflow_WithParams_Yielding__CursorState_t {
                constexpr std::ptrdiff_t nTestStep = 0x0;
            }

            namespace CPulseTurtleGraphicsCursor {
                constexpr std::ptrdiff_t m_Color = 0xD8;
                constexpr std::ptrdiff_t m_vPos = 0xDC;
                constexpr std::ptrdiff_t m_flHeadingDeg = 0xE4;
                constexpr std::ptrdiff_t m_bPenUp = 0xE8;
            }

            namespace CPulseCell_TestWaitWithCursorState__CursorState_t {
                constexpr std::ptrdiff_t flWaitValue = 0x0;
                constexpr std::ptrdiff_t bFail = 0x4;
                constexpr std::ptrdiff_t m_hSelfCursor = 0x8;
                constexpr std::ptrdiff_t m_hSelfCellInstanceUntyped = 0x14;
                constexpr std::ptrdiff_t m_hSelfCellInstance = 0x1C;
            }

            namespace CPulseCell_Inflow_BaseEntrypoint {
                constexpr std::ptrdiff_t m_EntryChunk = 0x48;
                constexpr std::ptrdiff_t m_RegisterMap = 0x50;
            }

            namespace CPulseCell_Test_MultiInflow_NoDefault {
            }

            namespace CPulseCell_WaitForCursorsWithTagBase {
                constexpr std::ptrdiff_t m_nCursorsAllowedToWait = 0xD8;
                constexpr std::ptrdiff_t m_WaitComplete = 0xE0;
            }

            namespace CPulse_InvokeBinding {
                constexpr std::ptrdiff_t m_RegisterMap = 0x0;
                constexpr std::ptrdiff_t m_FuncName = 0x30;
                constexpr std::ptrdiff_t m_nCellIndex = 0x40;
                constexpr std::ptrdiff_t m_nSrcChunk = 0x44;
                constexpr std::ptrdiff_t m_nSrcInstruction = 0x48;
            }

            namespace CPulseCell_IntervalTimer {
                constexpr std::ptrdiff_t m_Completed = 0xD8;
                constexpr std::ptrdiff_t m_OnInterval = 0x120;
            }

            namespace CPulseCell_BaseLerp {
                constexpr std::ptrdiff_t m_WakeResume = 0xD8;
            }

            namespace CPulseCell_Value_TestValue50 {
            }

            namespace CPulseCell_Test_MultiOutflow_WithParams_Yielding {
                constexpr std::ptrdiff_t m_Out1 = 0xD8;
                constexpr std::ptrdiff_t m_AsyncChild1 = 0x120;
                constexpr std::ptrdiff_t m_AsyncChild2 = 0x168;
                constexpr std::ptrdiff_t m_YieldResume1 = 0x1B0;
                constexpr std::ptrdiff_t m_YieldResume2 = 0x1F8;
            }

            namespace CPulseCell_Value_Curve {
                constexpr std::ptrdiff_t m_Curve = 0x48;
            }

            namespace CPulseCell_Inflow_EventHandler {
                constexpr std::ptrdiff_t m_EventName = 0x80;
            }

            namespace CPulseCell_BaseFlow {
            }

            namespace CPulseCell_Step_TestDomainTracepoint {
            }

            namespace CPulseCell_Outflow_CycleShuffled__InstanceState_t {
                constexpr std::ptrdiff_t m_Shuffle = 0x0;
                constexpr std::ptrdiff_t m_nNextShuffle = 0x20;
            }

            namespace CPulseCell_BaseLerp__CursorState_t {
                constexpr std::ptrdiff_t m_StartTime = 0x0;
                constexpr std::ptrdiff_t m_EndTime = 0x4;
            }

            namespace CPulseGraphInstance_TestDomain_Derived {
                constexpr std::ptrdiff_t m_nInstanceValueX = 0xD0;
            }

            namespace CPulseGraphInstance_TestDomain {
                constexpr std::ptrdiff_t m_bIsRunningUnitTests = 0xA0;
                constexpr std::ptrdiff_t m_bExplicitTimeStepping = 0xA1;
                constexpr std::ptrdiff_t m_bExpectingToDestroyWithYieldedCursors = 0xA2;
                constexpr std::ptrdiff_t m_bQuietTracepoints = 0xA3;
                constexpr std::ptrdiff_t m_bExpectingCursorTerminatedDueToMaxInstructions = 0xA4;
                constexpr std::ptrdiff_t m_nCursorsTerminatedDueToMaxInstructions = 0xA8;
                constexpr std::ptrdiff_t m_nNextValidateIndex = 0xAC;
                constexpr std::ptrdiff_t m_Tracepoints = 0xB0;
                constexpr std::ptrdiff_t m_bTestYesOrNoPath = 0xC8;
            }

            namespace SignatureOutflow_Continue {
            }

            namespace CPulseCell_Timeline {
                constexpr std::ptrdiff_t m_TimelineEvents = 0xD8;
                constexpr std::ptrdiff_t m_bWaitForChildOutflows = 0xF0;
                constexpr std::ptrdiff_t m_OnFinished = 0xF8;
            }

            namespace CPulseCell_Inflow_EntOutputHandler {
                constexpr std::ptrdiff_t m_SourceEntity = 0x80;
                constexpr std::ptrdiff_t m_SourceOutput = 0x90;
                constexpr std::ptrdiff_t m_ExpectedParamType = 0xA0;
            }

            namespace CPulseCell_Outflow_TestExplicitYesNo {
                constexpr std::ptrdiff_t m_Yes = 0x48;
                constexpr std::ptrdiff_t m_No = 0x90;
            }

            namespace CPulseCell_Outflow_TestRandomYesNo {
                constexpr std::ptrdiff_t m_Yes = 0x48;
                constexpr std::ptrdiff_t m_No = 0x90;
            }

            namespace CPulseCell_Outflow_CycleOrdered__InstanceState_t {
                constexpr std::ptrdiff_t m_nNextIndex = 0x0;
            }

            namespace CPulseCell_LimitCount__InstanceState_t {
                constexpr std::ptrdiff_t m_nCurrentCount = 0x0;
            }

            namespace CPulseCell_Test_MultiInflow_WithDefault {
            }

            namespace CPulseCell_Step_DebugLog {
            }

            namespace CPulseCell_BaseYieldingInflow {
                constexpr std::ptrdiff_t m_BaseFlow_OnAfterCancel = 0x48;
                constexpr std::ptrdiff_t m_BaseFlow_WhileActive = 0x90;
            }

            namespace PulseNodeDynamicOutflows_t {
                constexpr std::ptrdiff_t m_Outflows = 0x0;
            }

            namespace CPulseCell_IsRequirementValid__Criteria_t {
                constexpr std::ptrdiff_t m_bIsValid = 0x0;
            }

            namespace CPulseCell_Inflow_ObservableVariableListener {
                constexpr std::ptrdiff_t m_nBlackboardReference = 0x80;
                constexpr std::ptrdiff_t m_bSelfReference = 0x82;
            }

            namespace CPulseCell_Outflow_CycleOrdered {
                constexpr std::ptrdiff_t m_Outputs = 0x48;
            }

            namespace PulseSelectorOutflowList_t {
                constexpr std::ptrdiff_t m_Outflows = 0x0;
            }

            namespace CPulseGraphInstance_TurtleGraphics {
            }

            namespace CPulseCell_Val_TestDomainGetEntityName {
            }

            namespace CPulseCell_Inflow_Wait {
                constexpr std::ptrdiff_t m_WakeResume = 0xD8;
            }

            namespace CPulseCell_TestWaitWithCursorState {
                constexpr std::ptrdiff_t m_WakeResume = 0xD8;
                constexpr std::ptrdiff_t m_WakeFail = 0x120;
            }

            namespace CPulseCell_Outflow_CycleShuffled {
                constexpr std::ptrdiff_t m_Outputs = 0x48;
            }

            namespace CPulseCell_Inflow_Method {
                constexpr std::ptrdiff_t m_MethodName = 0x80;
                constexpr std::ptrdiff_t m_Description = 0x90;
                constexpr std::ptrdiff_t m_bIsPublic = 0x98;
                constexpr std::ptrdiff_t m_Args = 0xA0;
                constexpr std::ptrdiff_t m_ReturnValues = 0xB0;
            }

            namespace CPulseCell_BaseValue {
            }

            namespace CPulseCell_BooleanSwitchState {
                constexpr std::ptrdiff_t m_Condition = 0xD8;
                constexpr std::ptrdiff_t m_WhenTrue = 0x168;
                constexpr std::ptrdiff_t m_WhenFalse = 0x1B0;
            }

            namespace CPulseCell_Inflow_Yield {
                constexpr std::ptrdiff_t m_UnyieldResume = 0xD8;
            }

            namespace CPulseCell_Unknown {
                constexpr std::ptrdiff_t m_UnknownKeys = 0x48;
            }

            namespace CPulseCell_Outflow_CycleRandom {
                constexpr std::ptrdiff_t m_Outputs = 0x48;
            }

            namespace CPulseCell_Step_PublicOutput {
                constexpr std::ptrdiff_t m_OutputIndex = 0x48;
            }

            namespace CPulseCell_Val_TestDomainFindEntityByName {
            }

            namespace CPulse_BlackboardReference {
                constexpr std::ptrdiff_t m_hBlackboardResource = 0x0;
                constexpr std::ptrdiff_t m_BlackboardResource = 0x8;
                constexpr std::ptrdiff_t m_nNodeID = 0x18;
                constexpr std::ptrdiff_t m_NodeName = 0x20;
            }

            namespace CPulseCell_ReturnValues {
            }

            namespace CPulseCell_Value_RandomInt {
            }

            namespace CPulseCell_TestEnums {
                constexpr std::ptrdiff_t m_nReferenceColor = 0x48;
                constexpr std::ptrdiff_t m_nReferenceFlags = 0x4C;
            }

            namespace CPulseCell_Step_TestDomainEntFire {
                constexpr std::ptrdiff_t m_Input = 0x48;
            }

            namespace CPulseCell_ExampleSelector {
                constexpr std::ptrdiff_t m_OutflowList = 0x48;
            }

            namespace CPulse_CallInfo {
                constexpr std::ptrdiff_t m_PortName = 0x0;
                constexpr std::ptrdiff_t m_nEditorNodeID = 0x10;
                constexpr std::ptrdiff_t m_RegisterMap = 0x18;
                constexpr std::ptrdiff_t m_CallMethodID = 0x48;
                constexpr std::ptrdiff_t m_nSrcChunk = 0x4C;
                constexpr std::ptrdiff_t m_nSrcInstruction = 0x50;
                constexpr std::ptrdiff_t m_nBreakDestChunk = 0x54;
                constexpr std::ptrdiff_t m_nBreakDestInstruction = 0x58;
            }

            namespace CPulseCell_InlineNodeSkipSelector {
                constexpr std::ptrdiff_t m_nFlowNodeID = 0x48;
                constexpr std::ptrdiff_t m_bAnd = 0x4C;
                constexpr std::ptrdiff_t m_PassOutflow = 0x50;
                constexpr std::ptrdiff_t m_FailOutflow = 0x68;
            }

            namespace CPulseCell_ExampleCriteria__Criteria_t {
                constexpr std::ptrdiff_t m_flFloatValue1 = 0x0;
                constexpr std::ptrdiff_t m_flFloatValue2 = 0x4;
                constexpr std::ptrdiff_t m_bMyBool = 0x8;
            }

            namespace CPulseCell_ExampleCriteria {
            }

            namespace CPulseCell_LimitCount {
                constexpr std::ptrdiff_t m_nLimitCount = 0x48;
            }

            namespace CPulseCell_Step_CallExternalMethod {
                constexpr std::ptrdiff_t m_MethodName = 0xD8;
                constexpr std::ptrdiff_t m_nBlackboardIndex = 0xE8;
                constexpr std::ptrdiff_t m_ExpectedArgs = 0xF0;
                constexpr std::ptrdiff_t m_nAsyncCallMode = 0x100;
                constexpr std::ptrdiff_t m_OnFinished = 0x108;
            }

            namespace CPulseCell_LimitCount__Criteria_t {
                constexpr std::ptrdiff_t m_bLimitCountPasses = 0x0;
            }

            namespace CPulseCell_Step_TestDomainCreateFakeEntity {
            }

            namespace CPulseCell_TestYieldWithObservables {
                constexpr std::ptrdiff_t m_flWatchForFloatValue = 0xD8;
                constexpr std::ptrdiff_t m_LiveFloatValue = 0xE0;
                constexpr std::ptrdiff_t m_WatchForStringValue = 0x170;
                constexpr std::ptrdiff_t m_LiveStringValue = 0x178;
                constexpr std::ptrdiff_t m_WakeResume = 0x208;
            }

            namespace CPulseCell_CursorQueue {
                constexpr std::ptrdiff_t m_nCursorsAllowedToRunParallel = 0x128;
            }

            namespace CPulseCell_Value_RandomFloat {
            }

            namespace CPulseExecCursor {
            }

            namespace TestComponent_t {
                constexpr std::ptrdiff_t m_ComponentData = 0x8;
            }
        }
    }
}
