python deployment/model_server/run_real_eval_server.py \
    --ckpt_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLA-Base/checkpoints/pytorch_model.pt \
    --port 8000 \
    --unnorm_key g1_stack_block \
    --vlm_pretrained_path /home/ubuntu/VLA/models/unifolm-vla/Unifolm-VLM-Base