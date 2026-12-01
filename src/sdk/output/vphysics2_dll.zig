


pub const cs2_dumper = struct {
    pub const schemas = struct {



        pub const vphysics2_dll = struct {


            pub const JointMotion_t = enum(u32) {
                JOINT_MOTION_FREE = 0x0,
                JOINT_MOTION_LOCKED = 0x1,
                JOINT_MOTION_COUNT = 0x2
            };


            pub const JointAxis_t = enum(u32) {
                JOINT_AXIS_X = 0x0,
                JOINT_AXIS_Y = 0x1,
                JOINT_AXIS_Z = 0x2,
                JOINT_AXIS_COUNT = 0x3
            };


            pub const DynamicContinuousContactBehavior_t = enum(u8) {
                DYNAMIC_CONTINUOUS_ALLOW_IF_REQUESTED_BY_OTHER_BODY = 0x0,
                DYNAMIC_CONTINUOUS_ALWAYS = 0x1,
                DYNAMIC_CONTINUOUS_NEVER = 0x2
            };


            pub const PhysInterfaceId_t = enum(u32) {
                PIID_UNKNOWN = 0x0,
                PIID_IPHYSICSBODY = 0x1,
                PIID_IPHYSAGGREGATE = 0x2,
                PIID_IPHYSICSJOINT = 0x3,
                PIID_IPHYSICSMOTIONCONTROLLER = 0x4,
                PIID_IPHYSICSPARTICLEROPE = 0x5,
                PIID_IPHYSICSRAGDOLLCONTROL = 0x6,
                PIID_NUM_TYPES = 0x7
            };


            pub const PhysGenericShapeType_t = enum(u8) {
                GENERIC_SHAPE_POINT = 0x0,
                GENERIC_SHAPE_SPHERE = 0x1,
                GENERIC_SHAPE_AABB = 0x2,
                GENERIC_SHAPE_CAPSULE = 0x3,
                GENERIC_SHAPE_HULL = 0x4
            };





            pub const RnSphereDesc_t = struct {
                pub const m_Sphere: usize = 0x18;
            };





            pub const RnCompoundDesc_t = struct {
                pub const m_Compound: usize = 0x18;
            };





            pub const RnSoftbodyParticle_t = struct {
                pub const m_flMassInv: usize = 0x0;
            };





            pub const RnHullDesc_t = struct {
                pub const m_Hull: usize = 0x18;
            };





            pub const RnCapsuleDesc_t = struct {
                pub const m_Capsule: usize = 0x18;
            };





            pub const PhysFeModelDesc_t = struct {
                pub const m_CtrlHash: usize = 0x0;
                pub const m_CtrlName: usize = 0x18;
                pub const m_nStaticNodeFlags: usize = 0x30;
                pub const m_nDynamicNodeFlags: usize = 0x34;
                pub const m_flLocalForce: usize = 0x38;
                pub const m_flLocalRotation: usize = 0x3C;
                pub const m_nNodeCount: usize = 0x40;
                pub const m_nStaticNodes: usize = 0x42;
                pub const m_nRotLockStaticNodes: usize = 0x44;
                pub const m_nFirstPositionDrivenNode: usize = 0x46;
                pub const m_nSimdTriCount1: usize = 0x48;
                pub const m_nSimdTriCount2: usize = 0x4A;
                pub const m_nSimdQuadCount1: usize = 0x4C;
                pub const m_nSimdQuadCount2: usize = 0x4E;
                pub const m_nQuadCount1: usize = 0x50;
                pub const m_nQuadCount2: usize = 0x52;
                pub const m_nTreeDepth: usize = 0x54;
                pub const m_nNodeBaseJiggleboneDependsCount: usize = 0x56;
                pub const m_nRopeCount: usize = 0x58;
                pub const m_Ropes: usize = 0x60;
                pub const m_NodeBases: usize = 0x78;
                pub const m_SimdNodeBases: usize = 0x90;
                pub const m_Quads: usize = 0xA8;
                pub const m_SimdQuads: usize = 0xC0;
                pub const m_SimdTris: usize = 0xD8;
                pub const m_Prisms: usize = 0xF0;
                pub const m_SimdPrisms: usize = 0x108;
                pub const m_SimdRods: usize = 0x120;
                pub const m_SimdRodsAnim: usize = 0x138;
                pub const m_InitPose: usize = 0x150;
                pub const m_Rods: usize = 0x168;
                pub const m_Twists: usize = 0x180;
                pub const m_HingeLimits: usize = 0x198;
                pub const m_AntiTunnelBytecode: usize = 0x1B0;
                pub const m_DynKinLinks: usize = 0x1C8;
                pub const m_BoneMergeLinks: usize = 0x1E0;
                pub const m_AntiTunnelProbes: usize = 0x1F8;
                pub const m_AntiTunnelTargetNodes: usize = 0x210;
                pub const m_NodeStrayBoxes: usize = 0x228;
                pub const m_AxialEdges: usize = 0x240;
                pub const m_NodeInvMasses: usize = 0x258;
                pub const m_CtrlOffsets: usize = 0x270;
                pub const m_CtrlOsOffsets: usize = 0x288;
                pub const m_FollowNodes: usize = 0x2A0;
                pub const m_CollisionPlanes: usize = 0x2B8;
                pub const m_NodeIntegrator: usize = 0x2D0;
                pub const m_SpringIntegrator: usize = 0x2E8;
                pub const m_SimdSpringIntegrator: usize = 0x300;
                pub const m_WorldCollisionParams: usize = 0x318;
                pub const m_LegacyStretchForce: usize = 0x330;
                pub const m_NodeCollisionRadii: usize = 0x348;
                pub const m_DynNodeFriction: usize = 0x360;
                pub const m_LocalRotation: usize = 0x378;
                pub const m_LocalForce: usize = 0x390;
                pub const m_TaperedCapsuleStretches: usize = 0x3A8;
                pub const m_TaperedCapsuleRigids: usize = 0x3C0;
                pub const m_SphereRigids: usize = 0x3D8;
                pub const m_WorldCollisionNodes: usize = 0x3F0;
                pub const m_TreeParents: usize = 0x408;
                pub const m_TreeCollisionMasks: usize = 0x420;
                pub const m_TreeChildren: usize = 0x438;
                pub const m_FreeNodes: usize = 0x450;
                pub const m_FitMatrices: usize = 0x468;
                pub const m_FitWeights: usize = 0x480;
                pub const m_ReverseOffsets: usize = 0x498;
                pub const m_AnimStrayRadii: usize = 0x4B0;
                pub const m_SimdAnimStrayRadii: usize = 0x4C8;
                pub const m_KelagerBends: usize = 0x4E0;
                pub const m_CtrlSoftOffsets: usize = 0x4F8;
                pub const m_JiggleBones: usize = 0x510;
                pub const m_SourceElems: usize = 0x528;
                pub const m_GoalDampedSpringIntegrators: usize = 0x540;
                pub const m_Tris: usize = 0x558;
                pub const m_nTriCount1: usize = 0x570;
                pub const m_nTriCount2: usize = 0x572;
                pub const m_nReservedUint8: usize = 0x574;
                pub const m_nExtraPressureIterations: usize = 0x575;
                pub const m_nExtraGoalIterations: usize = 0x576;
                pub const m_nExtraIterations: usize = 0x577;
                pub const m_SDFRigids: usize = 0x578;
                pub const m_BoxRigids: usize = 0x590;
                pub const m_DynNodeVertexSet: usize = 0x5A8;
                pub const m_VertexSetNames: usize = 0x5C0;
                pub const m_RigidColliderPriorities: usize = 0x5D8;
                pub const m_MorphLayers: usize = 0x5F0;
                pub const m_MorphSetData: usize = 0x608;
                pub const m_VertexMaps: usize = 0x620;
                pub const m_VertexMapValues: usize = 0x638;
                pub const m_Effects: usize = 0x650;
                pub const m_LockToParent: usize = 0x668;
                pub const m_LockToGoal: usize = 0x680;
                pub const m_SkelParents: usize = 0x698;
                pub const m_DynNodeWindBases: usize = 0x6B0;
                pub const m_SelfCollisionLayers: usize = 0x6C8;
                pub const m_flInternalPressure: usize = 0x6E0;
                pub const m_flDefaultTimeDilation: usize = 0x6E4;
                pub const m_flWindage: usize = 0x6E8;
                pub const m_flWindDrag: usize = 0x6EC;
                pub const m_flDefaultSurfaceStretch: usize = 0x6F0;
                pub const m_flDefaultThreadStretch: usize = 0x6F4;
                pub const m_flDefaultGravityScale: usize = 0x6F8;
                pub const m_flDefaultVelAirDrag: usize = 0x6FC;
                pub const m_flDefaultExpAirDrag: usize = 0x700;
                pub const m_flDefaultVelQuadAirDrag: usize = 0x704;
                pub const m_flDefaultExpQuadAirDrag: usize = 0x708;
                pub const m_flRodVelocitySmoothRate: usize = 0x70C;
                pub const m_flQuadVelocitySmoothRate: usize = 0x710;
                pub const m_flAddWorldCollisionRadius: usize = 0x714;
                pub const m_flDefaultVolumetricSolveAmount: usize = 0x718;
                pub const m_flMotionSmoothCDT: usize = 0x71C;
                pub const m_flLocalDrag1: usize = 0x720;
                pub const m_nRodVelocitySmoothIterations: usize = 0x724;
                pub const m_nQuadVelocitySmoothIterations: usize = 0x726;
            };





            pub const RnMeshDesc_t = struct {
                pub const m_Mesh: usize = 0x18;
            };





            pub const RnSoftbodySpring_t = struct {
                pub const m_nParticle: usize = 0x0;
                pub const m_flLength: usize = 0x4;
            };





            pub const RnSoftbodyCapsule_t = struct {
                pub const m_vCenter: usize = 0x0;
                pub const m_flRadius: usize = 0x18;
                pub const m_nParticle: usize = 0x1C;
            };





            pub const vphysics_save_cphysicsbody_t = struct {
                pub const m_nOldPointer: usize = 0xE0;
            };





            pub const FeBuildBoxRigid_t = struct {
                pub const m_nPriority: usize = 0x40;
                pub const m_nVertexMapHash: usize = 0x44;
                pub const m_nAntitunnelGroupBits: usize = 0x48;
            };





            pub const CFeIndexedJiggleBone = struct {
                pub const m_nNode: usize = 0x0;
                pub const m_nJiggleParent: usize = 0x4;
                pub const m_jiggleBone: usize = 0x8;
            };





            pub const FeBoneMergeLink_t = struct {
                pub const m_nParentHash: usize = 0x0;
                pub const m_nChildNode: usize = 0x4;
            };


            pub const IPhysAggregateInstance = struct {
                pub const m_pSkeleton: usize = 0x8;
                pub const m_bIsAxisAligned: usize = 0x10;
            };





            pub const FeBandBendLimit_t = struct {
                pub const flDistMin: usize = 0x0;
                pub const flDistMax: usize = 0x4;
                pub const nNode: usize = 0x8;
            };





            pub const RnCompoundTree_t = struct {
                pub const m_Nodes: usize = 0x0;
                pub const m_nStartIterationIndex: usize = 0x10;
            };





            pub const FeTaperedCapsuleStretch_t = struct {
                pub const nNode: usize = 0x0;
                pub const nCollisionMask: usize = 0x4;
                pub const nDummy: usize = 0x6;
                pub const flRadius: usize = 0x8;
            };


            pub const constraint_axislimit_t = struct {
                pub const flMinRotation: usize = 0x0;
                pub const flMaxRotation: usize = 0x4;
                pub const flMotorTargetAngSpeed: usize = 0x8;
                pub const flMotorMaxTorque: usize = 0xC;
            };





            pub const FeSimdRodConstraintAnim_t = struct {
                pub const nNode: usize = 0x0;
                pub const f4Weight0: usize = 0x10;
                pub const f4RelaxationFactor: usize = 0x20;
            };





            pub const FeSimdRodConstraint_t = struct {
                pub const nNode: usize = 0x0;
                pub const f4MaxDist: usize = 0x10;
                pub const f4MinDist: usize = 0x20;
                pub const f4Weight0: usize = 0x30;
                pub const f4RelaxationFactor: usize = 0x40;
            };


            pub const IPhysicsParticleRope = struct {
            };





            pub const constraint_hingeparams_t = struct {
                pub const worldPosition: usize = 0x0;
                pub const worldAxisDirection: usize = 0xC;
                pub const hingeAxis: usize = 0x18;
                pub const constraint: usize = 0x28;
            };


            pub const IPhysicsBodyList = struct {
            };





            pub const FeBuildSphereRigid_t = struct {
                pub const m_nPriority: usize = 0x20;
                pub const m_nVertexMapHash: usize = 0x24;
                pub const m_nAntitunnelGroupBits: usize = 0x28;
            };





            pub const FeSimdAnimStrayRadius_t = struct {
                pub const nNode: usize = 0x0;
                pub const flMaxDist: usize = 0x10;
                pub const flRelaxationFactor: usize = 0x20;
            };





            pub const RnTriangle_t = struct {
                pub const m_nIndex: usize = 0x0;
            };





            pub const FeProxyVertexMap_t = struct {
                pub const m_Name: usize = 0x0;
                pub const m_flWeight: usize = 0x8;
            };





            pub const FeNodeIntegrator_t = struct {
                pub const flPointDamping: usize = 0x0;
                pub const flAnimationForceAttraction: usize = 0x4;
                pub const flAnimationVertexAttraction: usize = 0x8;
                pub const flGravity: usize = 0xC;
            };





            pub const RnCapsule_t = struct {
                pub const m_vCenter: usize = 0x0;
                pub const m_flRadius: usize = 0x18;
            };





            pub const CFeNamedJiggleBone = struct {
                pub const m_strParentBone: usize = 0x0;
                pub const m_transform: usize = 0x10;
                pub const m_nJiggleParent: usize = 0x30;
                pub const m_jiggleBone: usize = 0x34;
            };





            pub const FePrism_t = struct {
                pub const nNode: usize = 0x0;
                pub const flVolume: usize = 0xC;
            };





            pub const FeAntiTunnelProbeBuild_t = struct {
                pub const flWeight: usize = 0x0;
                pub const flActivationDistance: usize = 0x4;
                pub const flBias: usize = 0x8;
                pub const flCurvature: usize = 0xC;
                pub const nFlags: usize = 0x10;
                pub const nProbeNode: usize = 0x14;
                pub const targetNodes: usize = 0x18;
            };





            pub const RnBodyDesc_t = struct {
                pub const m_sDebugName: usize = 0x0;
                pub const m_vPosition: usize = 0x8;
                pub const m_qOrientation: usize = 0x14;
                pub const m_vLinearVelocity: usize = 0x24;
                pub const m_vAngularVelocity: usize = 0x30;
                pub const m_vLocalMassCenter: usize = 0x3C;
                pub const m_LocalInertiaInv: usize = 0x48;
                pub const m_flMassInv: usize = 0x6C;
                pub const m_flGameMass: usize = 0x70;
                pub const m_flMassScaleInv: usize = 0x74;
                pub const m_flInertiaScaleInv: usize = 0x78;
                pub const m_flLinearDamping: usize = 0x7C;
                pub const m_flAngularDamping: usize = 0x80;
                pub const m_flLinearDragScale: usize = 0x84;
                pub const m_flAngularDragScale: usize = 0x88;
                pub const m_flLinearFluidDragScale: usize = 0x8C;
                pub const m_flAngularFluidDragScale: usize = 0x90;
                pub const m_vLastAwakeForceAccum: usize = 0x94;
                pub const m_vLastAwakeTorqueAccum: usize = 0xA0;
                pub const m_flBuoyancyScale: usize = 0xAC;
                pub const m_flGravityScale: usize = 0xB0;
                pub const m_flTimeScale: usize = 0xB4;
                pub const m_nBodyType: usize = 0xB8;
                pub const m_nGameIndex: usize = 0xBC;
                pub const m_nGameFlags: usize = 0xC0;
                pub const m_nMinVelocityIterations: usize = 0xC4;
                pub const m_nMinPositionIterations: usize = 0xC5;
                pub const m_nMassPriority: usize = 0xC6;
                pub const m_bEnabled: usize = 0xC7;
                pub const m_bSleeping: usize = 0xC8;
                pub const m_bIsContinuousEnabled: usize = 0xC9;
                pub const m_bDragEnabled: usize = 0xCA;
                pub const m_vGravity: usize = 0xCC;
                pub const m_bSpeculativeEnabled: usize = 0xD8;
                pub const m_bHasShadowController: usize = 0xD9;
                pub const m_nDynamicContinuousContactBehavior: usize = 0xDA;
            };





            pub const OldFeEdge_t = struct {
                pub const m_flK: usize = 0x0;
                pub const invA: usize = 0xC;
                pub const t: usize = 0x10;
                pub const flThetaRelaxed: usize = 0x14;
                pub const flThetaFactor: usize = 0x18;
                pub const c01: usize = 0x1C;
                pub const c02: usize = 0x20;
                pub const c03: usize = 0x24;
                pub const c04: usize = 0x28;
                pub const flAxialModelDist: usize = 0x2C;
                pub const flAxialModelWeights: usize = 0x30;
                pub const m_nNode: usize = 0x40;
            };





            pub const FeFollowNode_t = struct {
                pub const nParentNode: usize = 0x0;
                pub const nChildNode: usize = 0x2;
                pub const flWeight: usize = 0x4;
            };





            pub const RnMesh_t = struct {
                pub const m_vMin: usize = 0x0;
                pub const m_vMax: usize = 0xC;
                pub const m_Nodes: usize = 0x18;
                pub const m_Vertices: usize = 0x30;
                pub const m_Triangles: usize = 0x48;
                pub const m_Wings: usize = 0x60;
                pub const m_TriangleEdgeFlags: usize = 0x78;
                pub const m_Materials: usize = 0x90;
                pub const m_vOrthographicAreas: usize = 0xA8;
                pub const m_nFlags: usize = 0xB4;
                pub const m_nDebugFlags: usize = 0xB8;
                pub const m_flSurfaceArea: usize = 0xBC;
            };


            pub const VertexPositionNormal_t = struct {
                pub const m_vPosition: usize = 0x0;
                pub const m_vNormal: usize = 0xC;
            };


            pub const IPhysicsRagdollControl = struct {
            };





            pub const RnCompoundTreeNode_t = struct {
                pub const m_vMin: usize = 0x0;
                pub const m_vMax: usize = 0xC;
                pub const m_nType: usize = 0x0;
                pub const m_nSubtreeEndOrCompoundId: usize = 0x0;
            };





            pub const FeBuildSDFRigid_t = struct {
                pub const m_nPriority: usize = 0x50;
                pub const m_nVertexMapHash: usize = 0x54;
                pub const m_nAntitunnelGroupBits: usize = 0x58;
            };





            pub const RnBlendVertex_t = struct {
                pub const m_nWeight0: usize = 0x0;
                pub const m_nIndex0: usize = 0x2;
                pub const m_nWeight1: usize = 0x4;
                pub const m_nIndex1: usize = 0x6;
                pub const m_nWeight2: usize = 0x8;
                pub const m_nIndex2: usize = 0xA;
                pub const m_nFlags: usize = 0xC;
                pub const m_nTargetIndex: usize = 0xE;
            };





            pub const CFeMorphLayer = struct {
                pub const m_Name: usize = 0x0;
                pub const m_nNameHash: usize = 0x8;
                pub const m_Nodes: usize = 0x10;
                pub const m_InitPos: usize = 0x28;
                pub const m_Gravity: usize = 0x40;
                pub const m_GoalStrength: usize = 0x58;
                pub const m_GoalDamping: usize = 0x70;
            };





            pub const FeCtrlSoftOffset_t = struct {
                pub const nCtrlParent: usize = 0x0;
                pub const nCtrlChild: usize = 0x2;
                pub const vOffset: usize = 0x4;
                pub const flAlpha: usize = 0x10;
            };





            pub const VPhysEntityId_t = struct {
                pub const m_Id: usize = 0x0;
            };





            pub const RnCompound_t = struct {
                pub const m_Tree: usize = 0x0;
                pub const m_nHullBaseIndex: usize = 0x18;
                pub const m_nMeshBaseIndex: usize = 0x1C;
                pub const m_nShapeCount: usize = 0x20;
                pub const m_Meshes: usize = 0x28;
                pub const m_Hulls: usize = 0xF0;
                pub const m_Capsules: usize = 0x100;
                pub const m_Spheres: usize = 0x110;
                pub const m_CompoundMaterialIndices: usize = 0x120;
                pub const m_Bounds: usize = 0x130;
                pub const m_vOrthographicAreas: usize = 0x148;
                pub const m_flSurfaceArea: usize = 0x154;
                pub const m_flVolume: usize = 0x158;
            };





            pub const FeVertexMapDesc_t = struct {
                pub const sName: usize = 0x0;
                pub const nNameHash: usize = 0x8;
                pub const nColor: usize = 0xC;
                pub const nFlags: usize = 0x10;
                pub const nVertexBase: usize = 0x14;
                pub const nVertexCount: usize = 0x16;
                pub const nMapOffset: usize = 0x18;
                pub const nNodeListOffset: usize = 0x1C;
                pub const vCenterOfMass: usize = 0x20;
                pub const flVolumetricSolveStrength: usize = 0x2C;
                pub const nScaleSourceNode: usize = 0x30;
                pub const nNodeListCount: usize = 0x32;
            };





            pub const FeTaperedCapsuleRigid_t = struct {
                pub const vSphere: usize = 0x0;
                pub const nNode: usize = 0x20;
                pub const nCollisionMask: usize = 0x22;
                pub const nVertexMapIndex: usize = 0x24;
                pub const nFlags: usize = 0x26;
            };





            pub const FeAnimStrayRadius_t = struct {
                pub const nNode: usize = 0x0;
                pub const flMaxDist: usize = 0x4;
                pub const flRelaxationFactor: usize = 0x8;
            };


            pub const IPhysicsJoint = struct {
            };





            pub const FeEdgeDesc_t = struct {
                pub const nEdge: usize = 0x0;
                pub const nSide: usize = 0x4;
                pub const nVirtElem: usize = 0xC;
            };





            pub const FeNodeStrayBox_t = struct {
                pub const vMin: usize = 0x0;
                pub const nFlags: usize = 0xC;
                pub const vMax: usize = 0x10;
                pub const nNode: usize = 0x1C;
            };





            pub const FeNodeReverseOffset_t = struct {
                pub const vOffset: usize = 0x0;
                pub const nBoneCtrl: usize = 0xC;
                pub const nTargetNode: usize = 0xE;
            };





            pub const RnPlane_t = struct {
                pub const m_vNormal: usize = 0x0;
                pub const m_flOffset: usize = 0xC;
            };





            pub const FeSDFRigid_t = struct {
                pub const vLocalMin: usize = 0x0;
                pub const vLocalMax: usize = 0xC;
                pub const flBounciness: usize = 0x18;
                pub const nNode: usize = 0x1C;
                pub const nCollisionMask: usize = 0x1E;
                pub const nVertexMapIndex: usize = 0x20;
                pub const nFlags: usize = 0x22;
                pub const m_Distances: usize = 0x28;
                pub const m_nWidth: usize = 0x40;
                pub const m_nHeight: usize = 0x44;
                pub const m_nDepth: usize = 0x48;
            };





            pub const CFeJiggleBone = struct {
                pub const m_nFlags: usize = 0x0;
                pub const m_flLength: usize = 0x4;
                pub const m_flTipMass: usize = 0x8;
                pub const m_flYawStiffness: usize = 0xC;
                pub const m_flYawDamping: usize = 0x10;
                pub const m_flPitchStiffness: usize = 0x14;
                pub const m_flPitchDamping: usize = 0x18;
                pub const m_flAlongStiffness: usize = 0x1C;
                pub const m_flAlongDamping: usize = 0x20;
                pub const m_flAngleLimit: usize = 0x24;
                pub const m_flMinYaw: usize = 0x28;
                pub const m_flMaxYaw: usize = 0x2C;
                pub const m_flYawFriction: usize = 0x30;
                pub const m_flYawBounce: usize = 0x34;
                pub const m_flMinPitch: usize = 0x38;
                pub const m_flMaxPitch: usize = 0x3C;
                pub const m_flPitchFriction: usize = 0x40;
                pub const m_flPitchBounce: usize = 0x44;
                pub const m_flBaseMass: usize = 0x48;
                pub const m_flBaseStiffness: usize = 0x4C;
                pub const m_flBaseDamping: usize = 0x50;
                pub const m_flBaseMinLeft: usize = 0x54;
                pub const m_flBaseMaxLeft: usize = 0x58;
                pub const m_flBaseLeftFriction: usize = 0x5C;
                pub const m_flBaseMinUp: usize = 0x60;
                pub const m_flBaseMaxUp: usize = 0x64;
                pub const m_flBaseUpFriction: usize = 0x68;
                pub const m_flBaseMinForward: usize = 0x6C;
                pub const m_flBaseMaxForward: usize = 0x70;
                pub const m_flBaseForwardFriction: usize = 0x74;
                pub const m_flRadius0: usize = 0x78;
                pub const m_flRadius1: usize = 0x7C;
                pub const m_vPoint0: usize = 0x80;
                pub const m_vPoint1: usize = 0x8C;
                pub const m_nCollisionMask: usize = 0x98;
            };





            pub const CRegionSVM = struct {
                pub const m_Planes: usize = 0x0;
                pub const m_Nodes: usize = 0x18;
            };





            pub const FeWorldCollisionParams_t = struct {
                pub const flWorldFriction: usize = 0x0;
                pub const flGroundFriction: usize = 0x4;
                pub const nListBegin: usize = 0x8;
                pub const nListEnd: usize = 0xA;
            };


            pub const CGenericShapeProxy = struct {
                pub const m_verts: usize = 0x30;
            };





            pub const RnNode_t = struct {
                pub const m_vMin: usize = 0x0;
                pub const m_nChildren: usize = 0xC;
                pub const m_vMax: usize = 0x10;
                pub const m_nTriangleOffset: usize = 0x1C;
            };





            pub const FeFitMatrix_t = struct {
                pub const bone: usize = 0x0;
                pub const vCenter: usize = 0x20;
                pub const nEnd: usize = 0x2C;
                pub const nNode: usize = 0x2E;
                pub const nBeginDynamic: usize = 0x30;
            };





            pub const FeSimdQuad_t = struct {
                pub const nNode: usize = 0x0;
                pub const f4Slack: usize = 0x20;
                pub const vShape: usize = 0x30;
                pub const f4Weights: usize = 0xF0;
            };





            pub const FeSimdSpringIntegrator_t = struct {
                pub const nNode: usize = 0x0;
                pub const flSpringRestLength: usize = 0x10;
                pub const flSpringConstant: usize = 0x20;
                pub const flSpringDamping: usize = 0x30;
                pub const flNodeWeight0: usize = 0x40;
            };





            pub const FeSimdNodeBase_t = struct {
                pub const nNode: usize = 0x0;
                pub const nNodeX0: usize = 0x8;
                pub const nNodeX1: usize = 0x10;
                pub const nNodeY0: usize = 0x18;
                pub const nNodeY1: usize = 0x20;
                pub const nDummy: usize = 0x28;
                pub const qAdjust: usize = 0x30;
            };





            pub const FeQuad_t = struct {
                pub const nNode: usize = 0x0;
                pub const flSlack: usize = 0x8;
                pub const vShape: usize = 0xC;
            };





            pub const FeHingeLimit_t = struct {
                pub const nNode: usize = 0x0;
                pub const nFlags: usize = 0xC;
                pub const flWeight4: usize = 0x10;
                pub const flWeight5: usize = 0x14;
                pub const flAngleCenter: usize = 0x18;
                pub const flAngleExtents: usize = 0x1C;
            };





            pub const RnWing_t = struct {
                pub const m_nIndex: usize = 0x0;
            };





            pub const FeWeightedNode_t = struct {
                pub const nNode: usize = 0x0;
                pub const nWeight: usize = 0x2;
            };






            pub const CollisionDetailLayerInfo_t = struct {
                pub const m_sDescription: usize = 0x0;
                pub const m_sFriendlyName: usize = 0x8;
                pub const m_bIsQueryOnly: usize = 0x10;
                pub const m_sParentDetailLayer: usize = 0x18;
                pub const m_vecSubtreeDetailLayers: usize = 0x20;
                pub const m_bNotPickable: usize = 0x38;
            };





            pub const FeEffectDesc_t = struct {
                pub const sName: usize = 0x0;
                pub const nNameHash: usize = 0x8;
                pub const nType: usize = 0xC;
                pub const m_Params: usize = 0x10;
            };





            pub const FeSpringIntegrator_t = struct {
                pub const nNode: usize = 0x0;
                pub const flSpringRestLength: usize = 0x4;
                pub const flSpringConstant: usize = 0x8;
                pub const flSpringDamping: usize = 0xC;
                pub const flNodeWeight0: usize = 0x10;
            };





            pub const FourVectors2D = struct {
                pub const x: usize = 0x0;
                pub const y: usize = 0x10;
            };





            pub const FeKelagerBend2_t = struct {
                pub const flWeight: usize = 0x0;
                pub const flHeight0: usize = 0xC;
                pub const nNode: usize = 0x10;
                pub const nReserved: usize = 0x16;
            };





            pub const vphysics_save_ragdoll_control_t = struct {
                pub const m_flMinSpringFrequency: usize = 0x0;
                pub const m_flMaxSpringFrequency: usize = 0x4;
                pub const m_flMaxStretch: usize = 0x8;
                pub const m_bSolidCollisionAtZeroWeight: usize = 0xC;
                pub const m_bRequiresDynamicBodies: usize = 0xD;
                pub const m_bIgnoreTeleport: usize = 0xE;
                pub const m_vLinearVelocityAccumulator: usize = 0x10;
                pub const m_vAngularVelocityAccumulator: usize = 0x1C;
                pub const m_vForceAccumulator: usize = 0x28;
                pub const m_nBodyCount: usize = 0x34;
            };





            pub const FeRigidColliderIndices_t = struct {
                pub const m_nTaperedCapsuleRigidIndex: usize = 0x0;
                pub const m_nSphereRigidIndex: usize = 0x2;
                pub const m_nBoxRigidIndex: usize = 0x4;
                pub const m_nSDFRigidIndex: usize = 0x6;
                pub const m_nCollisionPlaneIndex: usize = 0x8;
            };





            pub const FeCollisionPlane_t = struct {
                pub const nCtrlParent: usize = 0x0;
                pub const nChildNode: usize = 0x2;
                pub const m_Plane: usize = 0x4;
                pub const flStrength: usize = 0x14;
            };





            pub const FeStiffHingeBuild_t = struct {
                pub const flMaxAngle: usize = 0x0;
                pub const flStrength: usize = 0x4;
                pub const flMotionBias: usize = 0x8;
                pub const nNode: usize = 0x14;
            };





            pub const FeBoxRigid_t = struct {
                pub const tmFrame2: usize = 0x0;
                pub const nNode: usize = 0x20;
                pub const nCollisionMask: usize = 0x22;
                pub const vSize: usize = 0x24;
                pub const nVertexMapIndex: usize = 0x30;
                pub const nFlags: usize = 0x32;
            };





            pub const FeMorphLayerDepr_t = struct {
                pub const m_Name: usize = 0x0;
                pub const m_nNameHash: usize = 0x8;
                pub const m_Nodes: usize = 0x10;
                pub const m_InitPos: usize = 0x28;
                pub const m_Gravity: usize = 0x40;
                pub const m_GoalStrength: usize = 0x58;
                pub const m_GoalDamping: usize = 0x70;
                pub const m_nFlags: usize = 0x88;
            };





            pub const FeCtrlOffset_t = struct {
                pub const vOffset: usize = 0x0;
                pub const nCtrlParent: usize = 0xC;
                pub const nCtrlChild: usize = 0xE;
            };


            pub const IPhysicsPlayerController = struct {
            };





            pub const FeNodeBase_t = struct {
                pub const nNode: usize = 0x0;
                pub const nDummy: usize = 0x2;
                pub const nNodeX0: usize = 0x8;
                pub const nNodeX1: usize = 0xA;
                pub const nNodeY0: usize = 0xC;
                pub const nNodeY1: usize = 0xE;
                pub const qAdjust: usize = 0x10;
            };





            pub const FeVertexMapBuild_t = struct {
                pub const m_VertexMapName: usize = 0x0;
                pub const m_nNameHash: usize = 0x8;
                pub const m_Color: usize = 0xC;
                pub const m_flVolumetricSolveStrength: usize = 0x10;
                pub const m_nScaleSourceNode: usize = 0x14;
                pub const m_Weights: usize = 0x18;
            };





            pub const CFeVertexMapBuildArray = struct {
                pub const m_Array: usize = 0x0;
            };





            pub const FeTri_t = struct {
                pub const nNode: usize = 0x0;
                pub const w1: usize = 0x8;
                pub const w2: usize = 0xC;
                pub const v1x: usize = 0x10;
                pub const v2: usize = 0x14;
            };





            pub const RnHull_t = struct {
                pub const m_vCentroid: usize = 0x0;
                pub const m_flMaxAngularRadius: usize = 0xC;
                pub const m_flMinCentroidRadius: usize = 0x10;
                pub const m_Bounds: usize = 0x14;
                pub const m_vOrthographicAreas: usize = 0x2C;
                pub const m_MassProperties: usize = 0x38;
                pub const m_flVolume: usize = 0x68;
                pub const m_flSurfaceArea: usize = 0x6C;
                pub const m_VertexPositions: usize = 0x70;
                pub const m_FacePlanes: usize = 0x88;
                pub const m_nFlags: usize = 0xA0;
                pub const m_pRegionSVM: usize = 0xA8;
                pub const m_Vertices: usize = 0xB0;
                pub const m_Edges: usize = 0xC8;
                pub const m_Faces: usize = 0xE0;
            };





            pub const FeModelSelfCollisionLayer_t = struct {
                pub const m_Name: usize = 0x0;
                pub const m_Nodes: usize = 0x8;
                pub const m_flParentReaction: usize = 0x20;
                pub const m_nFlags: usize = 0x24;
                pub const m_nEndIdx: usize = 0x28;
            };





            pub const FeAntiTunnelGroupBuild_t = struct {
                pub const m_nVertexMapHash: usize = 0x0;
                pub const m_nCollisionMask: usize = 0x4;
            };





            pub const CovMatrix3 = struct {
                pub const m_vDiag: usize = 0x0;
                pub const m_flXY: usize = 0xC;
                pub const m_flXZ: usize = 0x10;
                pub const m_flYZ: usize = 0x14;
            };


            pub const PhysicsParticleId_t = struct {
                pub const m_Value: usize = 0x0;
            };





            pub const RnVertex_t = struct {
                pub const m_nEdge: usize = 0x0;
            };


            pub const IPhysicsMotionController = struct {
            };





            pub const Dop26_t = struct {
                pub const m_flSupport: usize = 0x0;
            };





            pub const FeDynKinLink_t = struct {
                pub const m_nParent: usize = 0x0;
                pub const m_nChild: usize = 0x2;
            };





            pub const RnFace_t = struct {
                pub const m_nEdge: usize = 0x0;
            };





            pub const FeSimdPrism_t = struct {
                pub const nNode: usize = 0x0;
                pub const flVolume: usize = 0x30;
            };





            pub const FeCtrlOsOffset_t = struct {
                pub const nCtrlParent: usize = 0x0;
                pub const nCtrlChild: usize = 0x2;
            };





            pub const FeAntiTunnelProbe_t = struct {
                pub const flWeight: usize = 0x0;
                pub const nFlags: usize = 0x4;
                pub const nProbeNode: usize = 0x8;
                pub const nCount: usize = 0xA;
                pub const nBegin: usize = 0xC;
                pub const flActivationDistance: usize = 0x10;
                pub const flCurvatureRadius: usize = 0x14;
                pub const flBias: usize = 0x18;
            };





            pub const FeSourceEdge_t = struct {
                pub const nNode: usize = 0x0;
            };





            pub const FeTwistConstraint_t = struct {
                pub const nNodeOrient: usize = 0x0;
                pub const nNodeEnd: usize = 0x2;
                pub const flTwistRelax: usize = 0x4;
                pub const flSwingRelax: usize = 0x8;
            };





            pub const FeNodeWindBase_t = struct {
                pub const nNodeX0: usize = 0x0;
                pub const nNodeX1: usize = 0x2;
                pub const nNodeY0: usize = 0x4;
                pub const nNodeY1: usize = 0x6;
            };





            pub const FeAxialEdgeBend_t = struct {
                pub const te: usize = 0x0;
                pub const tv: usize = 0x4;
                pub const flDist: usize = 0x8;
                pub const flWeight: usize = 0xC;
                pub const nNode: usize = 0x1C;
            };





            pub const FourCovMatrices3 = struct {
                pub const m_vDiag: usize = 0x0;
                pub const m_flXY: usize = 0x30;
                pub const m_flXZ: usize = 0x40;
                pub const m_flYZ: usize = 0x50;
            };


            pub const constraint_breakableparams_t = struct {
                pub const strength: usize = 0x0;
                pub const forceLimit: usize = 0x4;
                pub const torqueLimit: usize = 0x8;
                pub const bodyMassScale: usize = 0xC;
                pub const isActive: usize = 0x14;
            };





            pub const FeSphereRigid_t = struct {
                pub const vSphere: usize = 0x0;
                pub const nNode: usize = 0x10;
                pub const nCollisionMask: usize = 0x12;
                pub const nVertexMapIndex: usize = 0x14;
                pub const nFlags: usize = 0x16;
            };





            pub const CollisionDetailLayerInfo_t__Name_t = struct {
                pub const m_nNameToken: usize = 0x0;
                pub const m_sNameString: usize = 0x8;
            };





            pub const FeBuildTaperedCapsuleRigid_t = struct {
                pub const m_nPriority: usize = 0x30;
                pub const m_nVertexMapHash: usize = 0x34;
                pub const m_nAntitunnelGroupBits: usize = 0x38;
            };


            pub const IPhysicsBody = struct {
            };





            pub const FeSoftParent_t = struct {
                pub const nParent: usize = 0x0;
                pub const flAlpha: usize = 0x4;
            };





            pub const RnShapeDesc_t = struct {
                pub const m_nCollisionAttributeIndex: usize = 0x0;
                pub const m_nSurfacePropertyIndex: usize = 0x4;
                pub const m_UserFriendlyName: usize = 0x8;
                pub const m_bUserFriendlyNameSealed: usize = 0x10;
                pub const m_bUserFriendlyNameLong: usize = 0x11;
                pub const m_nToolMaterialHash: usize = 0x14;
            };





            pub const FeTreeChildren_t = struct {
                pub const nChild: usize = 0x0;
            };





            pub const FeRodConstraint_t = struct {
                pub const nNode: usize = 0x0;
                pub const flMaxDist: usize = 0x4;
                pub const flMinDist: usize = 0x8;
                pub const flWeight0: usize = 0xC;
                pub const flRelaxationFactor: usize = 0x10;
            };





            pub const FeFitWeight_t = struct {
                pub const flWeight: usize = 0x0;
                pub const nNode: usize = 0x4;
                pub const nDummy: usize = 0x6;
            };





            pub const RnHalfEdge_t = struct {
                pub const m_nNext: usize = 0x0;
                pub const m_nTwin: usize = 0x1;
                pub const m_nOrigin: usize = 0x2;
                pub const m_nFace: usize = 0x3;
            };





            pub const FeSimdTri_t = struct {
                pub const nNode: usize = 0x0;
                pub const w1: usize = 0x30;
                pub const w2: usize = 0x40;
                pub const v1x: usize = 0x50;
                pub const v2: usize = 0x60;
            };


            pub const VertexPositionColor_t = struct {
                pub const m_vPosition: usize = 0x0;
            };





            pub const FeFitInfluence_t = struct {
                pub const nVertexNode: usize = 0x0;
                pub const flWeight: usize = 0x4;
                pub const nMatrixNode: usize = 0x8;
            };





            pub const FeHingeLimitBuild_t = struct {
                pub const nNode: usize = 0x0;
                pub const nFlags: usize = 0xC;
                pub const flLimitCW: usize = 0x10;
                pub const flLimitCCW: usize = 0x14;
            };
        };
    };
};
