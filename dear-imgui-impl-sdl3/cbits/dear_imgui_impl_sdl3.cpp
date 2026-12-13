#include "dear_imgui_impl_sdl3.h"

#include "imgui.h"
#include "imgui_impl_sdl3.h"
#include "imgui_impl_sdlrenderer3.h"
#include "imgui_impl_sdlgpu3.h"

/* Platform backend: imgui_impl_sdl3.h */

bool cImGui_ImplSDL3_InitForOpenGL(SDL_Window* window, void* sdl_gl_context)
{
    return ImGui_ImplSDL3_InitForOpenGL(window, sdl_gl_context);
}

bool cImGui_ImplSDL3_InitForVulkan(SDL_Window* window)
{
    return ImGui_ImplSDL3_InitForVulkan(window);
}

bool cImGui_ImplSDL3_InitForD3D(SDL_Window* window)
{
    return ImGui_ImplSDL3_InitForD3D(window);
}

bool cImGui_ImplSDL3_InitForMetal(SDL_Window* window)
{
    return ImGui_ImplSDL3_InitForMetal(window);
}

bool cImGui_ImplSDL3_InitForSDLRenderer(SDL_Window* window, SDL_Renderer* renderer)
{
    return ImGui_ImplSDL3_InitForSDLRenderer(window, renderer);
}

bool cImGui_ImplSDL3_InitForSDLGPU(SDL_Window* window)
{
    return ImGui_ImplSDL3_InitForSDLGPU(window);
}

bool cImGui_ImplSDL3_InitForOther(SDL_Window* window)
{
    return ImGui_ImplSDL3_InitForOther(window);
}

void cImGui_ImplSDL3_Shutdown(void)
{
    ImGui_ImplSDL3_Shutdown();
}

void cImGui_ImplSDL3_NewFrame(void)
{
    ImGui_ImplSDL3_NewFrame();
}

bool cImGui_ImplSDL3_ProcessEvent(const SDL_Event* event)
{
    return ImGui_ImplSDL3_ProcessEvent(event);
}

/* Renderer backend: imgui_impl_sdlrenderer3.h */

bool cImGui_ImplSDLRenderer3_Init(SDL_Renderer* renderer)
{
    return ImGui_ImplSDLRenderer3_Init(renderer);
}

void cImGui_ImplSDLRenderer3_Shutdown(void)
{
    ImGui_ImplSDLRenderer3_Shutdown();
}

void cImGui_ImplSDLRenderer3_NewFrame(void)
{
    ImGui_ImplSDLRenderer3_NewFrame();
}

void cImGui_ImplSDLRenderer3_RenderDrawData(void* draw_data, SDL_Renderer* renderer)
{
    ImGui_ImplSDLRenderer3_RenderDrawData(static_cast<ImDrawData*>(draw_data), renderer);
}

/* Renderer backend: imgui_impl_sdlgpu3.h */

bool cImGui_ImplSDLGPU3_Init(SDL_GPUDevice* device, int color_target_format, int msaa_samples)
{
    ImGui_ImplSDLGPU3_InitInfo info;
    info.Device = device;
    info.ColorTargetFormat = (SDL_GPUTextureFormat)color_target_format;
    info.MSAASamples = (SDL_GPUSampleCount)msaa_samples;
    return ImGui_ImplSDLGPU3_Init(&info);
}

void cImGui_ImplSDLGPU3_Shutdown(void)
{
    ImGui_ImplSDLGPU3_Shutdown();
}

void cImGui_ImplSDLGPU3_NewFrame(void)
{
    ImGui_ImplSDLGPU3_NewFrame();
}

void cImGui_ImplSDLGPU3_PrepareDrawData(void* draw_data, SDL_GPUCommandBuffer* command_buffer)
{
    ImGui_ImplSDLGPU3_PrepareDrawData(static_cast<ImDrawData*>(draw_data), command_buffer);
}

void cImGui_ImplSDLGPU3_RenderDrawData(void* draw_data, SDL_GPUCommandBuffer* command_buffer, SDL_GPURenderPass* render_pass, SDL_GPUGraphicsPipeline* pipeline)
{
    ImGui_ImplSDLGPU3_RenderDrawData(static_cast<ImDrawData*>(draw_data), command_buffer, render_pass, pipeline);
}

void cImGui_ImplSDLGPU3_CreateDeviceObjects(void)
{
    ImGui_ImplSDLGPU3_CreateDeviceObjects();
}

void cImGui_ImplSDLGPU3_DestroyDeviceObjects(void)
{
    ImGui_ImplSDLGPU3_DestroyDeviceObjects();
}
