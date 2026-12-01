#pragma once

#include <cstddef>
#include <cstdint>

namespace cs2_dumper {
    namespace interfaces {

        namespace animationsystem_dll {
            constexpr std::ptrdiff_t AnimationSystemUtils_001 = 0x83F6D8;
            constexpr std::ptrdiff_t AnimationSystem_001 = 0x8375F8;
        }

        namespace client_dll {
            constexpr std::ptrdiff_t ClientBugBugServic001_Client = 0x222E190;
            constexpr std::ptrdiff_t ClientToolsInfo_001 = 0x222E160;
            constexpr std::ptrdiff_t EmptyWorldService001_Client = 0x2211EA0;
            constexpr std::ptrdiff_t GameClientExports001 = 0x222AE08;
            constexpr std::ptrdiff_t LegacyGameUI001 = 0x223C1A0;
            constexpr std::ptrdiff_t Source2Client002 = 0x2558600;
            constexpr std::ptrdiff_t Source2ClientConfig001 = 0x24B5080;
            constexpr std::ptrdiff_t Source2ClientPrediction001 = 0x255E9C0;
            constexpr std::ptrdiff_t Source2ClientUI001 = 0x22392A0;
        }

        namespace engine2_dll {
            constexpr std::ptrdiff_t BenchmarkService001 = 0x6B89D0;
            constexpr std::ptrdiff_t BugBugService001 = 0x6B8AD0;
            constexpr std::ptrdiff_t BugService001 = 0x9703A0;
            constexpr std::ptrdiff_t ClientServerEngineLoopService_001 = 0x9B1DC0;
            constexpr std::ptrdiff_t ClientServerSharedHandleSystem001 = 0x9B13B0;
            constexpr std::ptrdiff_t EngineGameUI001 = 0x6B6430;
            constexpr std::ptrdiff_t EngineServiceMgr001 = 0x9B1660;
            constexpr std::ptrdiff_t GameEventSystemClientV001 = 0x9B1950;
            constexpr std::ptrdiff_t GameEventSystemServerV001 = 0x9B1A80;
            constexpr std::ptrdiff_t GameResourceServiceClientV001 = 0x6B8B10;
            constexpr std::ptrdiff_t GameResourceServiceServerV001 = 0x6B8B70;
            constexpr std::ptrdiff_t GameUIService_001 = 0x9707F0;
            constexpr std::ptrdiff_t HostStateMgr001 = 0x6B8FB0;
            constexpr std::ptrdiff_t INETSUPPORT_001 = 0x6B1980;
            constexpr std::ptrdiff_t InputService_001 = 0x970AD0;
            constexpr std::ptrdiff_t KeyValueCache001 = 0x6B9060;
            constexpr std::ptrdiff_t MapListService_001 = 0x9AF940;
            constexpr std::ptrdiff_t NetworkClientService_001 = 0x9AFAD0;
            constexpr std::ptrdiff_t NetworkP2PService_001 = 0x9AFE10;
            constexpr std::ptrdiff_t NetworkServerService_001 = 0x9AFFC0;
            constexpr std::ptrdiff_t NetworkService_001 = 0x6B8CE0;
            constexpr std::ptrdiff_t RenderService_001 = 0x9B0230;
            constexpr std::ptrdiff_t ScreenshotService001 = 0x9B0500;
            constexpr std::ptrdiff_t SimpleEngineLoopService_001 = 0x6B90C0;
            constexpr std::ptrdiff_t SoundService_001 = 0x9B06B0;
            constexpr std::ptrdiff_t Source2EngineToClient001 = 0x6B5D40;
            constexpr std::ptrdiff_t Source2EngineToClientStringTable001 = 0x6B5DA0;
            constexpr std::ptrdiff_t Source2EngineToServer001 = 0x6B5E18;
            constexpr std::ptrdiff_t Source2EngineToServerStringTable001 = 0x6B5E40;
            constexpr std::ptrdiff_t SplitScreenService_001 = 0x6B8D20;
            constexpr std::ptrdiff_t StatsService_001 = 0x9B0BF0;
            constexpr std::ptrdiff_t ToolService_001 = 0x6B8E20;
            constexpr std::ptrdiff_t VENGINE_GAMEUIFUNCS_VERSION005 = 0x6B64C0;
            constexpr std::ptrdiff_t VProfService_001 = 0x6B8E60;
        }

        namespace filesystem_stdio_dll {
            constexpr std::ptrdiff_t VAsyncFileSystem2_001 = 0x214610;
            constexpr std::ptrdiff_t VFileSystem017 = 0x2143D0;
        }

        namespace host_dll {
            constexpr std::ptrdiff_t DebugDrawQueueManager001 = 0x13FF70;
            constexpr std::ptrdiff_t GameModelInfo001 = 0x13FFB0;
            constexpr std::ptrdiff_t GameSystem2HostHook = 0x13FFF0;
            constexpr std::ptrdiff_t HostUtils001 = 0x14F900;
            constexpr std::ptrdiff_t PredictionDiffManager001 = 0x140100;
            constexpr std::ptrdiff_t SaveRestoreDataVersion001 = 0x140230;
            constexpr std::ptrdiff_t SinglePlayerSharedMemory001 = 0x140260;
            constexpr std::ptrdiff_t Source2Host001 = 0x1402D0;
        }

        namespace imemanager_dll {
            constexpr std::ptrdiff_t IMEManager001 = 0x37AA0;
        }

        namespace inputsystem_dll {
            constexpr std::ptrdiff_t InputStackSystemVersion001 = 0x44E90;
            constexpr std::ptrdiff_t InputSystemVersion001 = 0x46BC0;
        }

        namespace localize_dll {
            constexpr std::ptrdiff_t Localize_001 = 0x59120;
        }

        namespace matchmaking_dll {
            constexpr std::ptrdiff_t GameTypes001 = 0x1AEFC0;
            constexpr std::ptrdiff_t MATCHFRAMEWORK_001 = 0x1B7080;
        }

        namespace materialsystem2_dll {
            constexpr std::ptrdiff_t FontManager_001 = 0x1638E0;
            constexpr std::ptrdiff_t MaterialUtils_001 = 0x14BD30;
            constexpr std::ptrdiff_t PostProcessingSystem_001 = 0x14BC60;
            constexpr std::ptrdiff_t TextLayout_001 = 0x14BCC0;
            constexpr std::ptrdiff_t VMaterialSystem2_001 = 0x163530;
        }

        namespace meshsystem_dll {
            constexpr std::ptrdiff_t MeshSystem001 = 0x180AB0;
        }

        namespace navsystem_dll {
            constexpr std::ptrdiff_t NavSystem001 = 0x12C000;
        }

        namespace networksystem_dll {
            constexpr std::ptrdiff_t FlattenedSerializersVersion001 = 0x272A30;
            constexpr std::ptrdiff_t NetworkMessagesVersion001 = 0x29EE00;
            constexpr std::ptrdiff_t NetworkSystemVersion001 = 0x28C450;
            constexpr std::ptrdiff_t SerializedEntitiesVersion001 = 0x28C530;
        }

        namespace panorama_dll {
            constexpr std::ptrdiff_t PanoramaUIEngine001 = 0x5895F0;
        }

        namespace panorama_text_pango_dll {
            constexpr std::ptrdiff_t PanoramaTextServices001 = 0x2BA9D0;
        }

        namespace panoramauiclient_dll {
            constexpr std::ptrdiff_t PanoramaUIClient001 = 0x270710;
        }

        namespace particles_dll {
            constexpr std::ptrdiff_t ParticleSystemMgr003 = 0x65AEE0;
        }

        namespace pulse_system_dll {
            constexpr std::ptrdiff_t IPulseSystem_001 = 0x238120;
        }

        namespace rendersystemdx11_dll {
            constexpr std::ptrdiff_t RenderDeviceMgr001 = 0x4342F0;
            constexpr std::ptrdiff_t RenderUtils_001 = 0x434BD0;
            constexpr std::ptrdiff_t VRenderDeviceMgrBackdoor001 = 0x434390;
        }

        namespace resourcesystem_dll {
            constexpr std::ptrdiff_t ResourceSystem013 = 0x89230;
        }

        namespace scenefilecache_dll {
            constexpr std::ptrdiff_t ResponseRulesCache001 = 0x11D350;
            constexpr std::ptrdiff_t SceneFileCache002 = 0x11D478;
        }

        namespace scenesystem_dll {
            constexpr std::ptrdiff_t RenderingPipelines_001 = 0x675A00;
            constexpr std::ptrdiff_t SceneSystem_002 = 0x91FB20;
            constexpr std::ptrdiff_t SceneUtils_001 = 0x676760;
        }

        namespace schemasystem_dll {
            constexpr std::ptrdiff_t SchemaSystem_001 = 0x76710;
        }

        namespace server_dll {
            constexpr std::ptrdiff_t EmptyWorldService001_Server = 0x1DFAEA0;
            constexpr std::ptrdiff_t EntitySubclassUtilsV001 = 0x1DAAB50;
            constexpr std::ptrdiff_t NavGameTest001 = 0x1E42898;
            constexpr std::ptrdiff_t ServerToolsInfo_001 = 0x1E217B8;
            constexpr std::ptrdiff_t Source2GameClients001 = 0x1E20CE0;
            constexpr std::ptrdiff_t Source2GameDirector001 = 0x1F87A80;
            constexpr std::ptrdiff_t Source2GameEntities001 = 0x1E20F60;
            constexpr std::ptrdiff_t Source2Server001 = 0x1E20DA0;
            constexpr std::ptrdiff_t Source2ServerConfig001 = 0x21033E8;
            constexpr std::ptrdiff_t customnavsystem001 = 0x1D984A8;
        }

        namespace soundsystem_dll {
            constexpr std::ptrdiff_t SoundBugBugService001_Client = 0x532C90;
            constexpr std::ptrdiff_t SoundOpSystem001 = 0x532B70;
            constexpr std::ptrdiff_t SoundOpSystemEdit001 = 0x532A80;
            constexpr std::ptrdiff_t SoundSystem001 = 0x532470;
            constexpr std::ptrdiff_t VMixEditTool001 = 0x5941BBF;
        }

        namespace steamaudio_dll {
            constexpr std::ptrdiff_t SteamAudio001 = 0x35C1A0;
        }

        namespace tier0_dll {
            constexpr std::ptrdiff_t TestScriptMgr001 = 0x3A1960;
            constexpr std::ptrdiff_t VEngineCvar007 = 0x3AC670;
            constexpr std::ptrdiff_t VProcessUtils002 = 0x3A1820;
            constexpr std::ptrdiff_t VStringTokenSystem001 = 0x3D3300;
        }

        namespace v8system_dll {
            constexpr std::ptrdiff_t Source2V8System001 = 0x34790;
        }

        namespace vphysics2_dll {
            constexpr std::ptrdiff_t VPhysics2_Interface_001 = 0x460E60;
        }

        namespace vscript_dll {
            constexpr std::ptrdiff_t VScriptManager010 = 0x13E430;
        }

        namespace worldrenderer_dll {
            constexpr std::ptrdiff_t WorldRendererMgr001 = 0x236D40;
        }
    }
}
