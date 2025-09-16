#!/bin/bash

cd ComfyUI || exit

# https://comfyanonymous.github.io/ComfyUI_examples/qwen_image/
# https://comfyui-wiki.com/en/tutorial/advanced/image/qwen/qwen-image

aria2c -x 5 "https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/diffusion_models/qwen_image_fp8_e4m3fn.safetensors" -d "models/diffusion_models" -o "qwen_image_fp8_e4m3fn.safetensors"
aria2c -x 5 "https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors" -d "models/text_encoders" -o "qwen_2.5_vl_7b_fp8_scaled.safetensors"
aria2c -x 5 "https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/vae/qwen_image_vae.safetensors" -d "models/vae" -o "qwen_image_vae.safetensors"

aria2c -x 5 "https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/non_official/diffusion_models/qwen_image_distill_full_fp8_e4m3fn.safetensors" -d "models/diffusion_models" -o "qwen_image_distill_full_fp8_e4m3fn.safetensors"
aria2c -x 5 "https://huggingface.co/lightx2v/Qwen-Image-Lightning/resolve/main/Qwen-Image-Lightning-8steps-V1.0.safetensors" -d "models/loras" -o "Qwen-Image-Lightning-8steps-V1.0.safetensors"

cd ..
