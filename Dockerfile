FROM runpod/worker-comfyui:5.4.0-sdxl

USER root

# ffmpeg for video encoding
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg \        && rm -rf /var/lib/apt/lists/*

# Install Video Helper Suite (VHS) nodes
RUN git clone https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite \        /workspace/ComfyUI/custom_nodes/ComfyUI-VideoHelperSuite

# VHS + helpful libs
RUN pip install --no-cache-dir -r /workspace/ComfyUI/custom_nodes/ComfyUI-VideoHelperSuite/requirements.txt \        imageio[ffmpeg] opencv-python

# Sample audio for the demo workflow
RUN mkdir -p /workspace/ComfyUI/input/audio
COPY assets/sample.wav /workspace/ComfyUI/input/audio/sample.wav
