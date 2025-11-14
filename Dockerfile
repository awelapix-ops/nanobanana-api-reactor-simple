# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.0-base

# install custom nodes into comfyui
RUN comfy node install --exit-on-fail ComfyUI-Save-Image-Callback

# download models into comfyui
RUN comfy model download --url https://huggingface.co/ezioruan/inswapper_128.onnx --relative-path models/upscale_models --filename inswapper_128.onnx
RUN comfy model download --url https://huggingface.co/martintomov/comfy/blob/6644701b147beb68645be82ff78e4fd0eddb3927/facerestore_models/GPEN-BFR-512.onnx --relative-path models/upscale_models --filename GPEN-BFR-512.onnx

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/
