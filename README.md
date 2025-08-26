# ComfyUI Video (RunPod Serverless)

Extends **runpod/worker-comfyui:5.4.0-sdxl** with:
- `ffmpeg` for video encoding (MP4/H.264)
- **ComfyUI-VideoHelperSuite (VHS)** nodes
- A sample audio file at `/workspace/ComfyUI/input/audio/sample.wav`

## Deploy
1. Push this repo to GitHub.
2. RunPod → Serverless → New Endpoint → Source: GitHub (this repo), Runtime: Dockerfile.
3. Deploy.

## Test (sync)
```bash
curl -sS -X POST \      -H "Authorization: Bearer <API_KEY>" \      -H "Content-Type: application/json" \      "https://api.runpod.ai/v2/<ENDPOINT_ID>/runsync" \      -d @workflow_video_sdxl.json
```

Output MP4 is saved under `/workspace/ComfyUI/output/video/`.
To return URLs in the response, configure S3 on the worker.
