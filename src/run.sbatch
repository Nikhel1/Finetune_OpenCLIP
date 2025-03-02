#!/bin/bash -l
#SBATCH --job-name=clip_finetune
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=80gb
#SBATCH --time=80:00:00
#SBATCH --cpus-per-task=1
#SBATCH --gres=gpu:1

echo 'Starting'

source .bashrc
conda activate openclip-v

python -m training.main \
    --name "run3_contrastive_loss" \
    --dataset-type "csv" \
    --train-data "./Images_5arcmV3_png/train.csv" \
    --csv-img-key "filepath" \
    --csv-caption-key "title" \
    --logs "./open_clip/models/finetune_v1/" \
    --log-local \
    --aug-cfg scale='(0.4, 1.0)' color_jitter='(0.32, 0.32, 0.32, 0.08)' color_jitter_prob=0.8 gray_scale_prob=0.2 \
    --workers 1 \
    --batch-size 4 \
    --epochs 100 \
    --warmup 1000 \
    --lr 1e-5 \
    --wd 0.1 \
    --beta1 0.9 \
    --beta2 0.95 \
    --lr-scheduler "cosine" \
    --save-frequency 1 \
    --save-most-recent \
    --model "ViT-B-32" \
    --pretrained "laion2b_s34b_b79k" \
    --cache_dir "./open_clip/true_catalog/" \
    --precision fp16 \
    --local-loss \
    --gather-with-grad \
    --force-image-size 224 \
    --grad-checkpointing \
    --log-every-n-steps 20 \
    --seed 0 \
    --copy-codebase \
    --coca-contrastive-loss-weight 1 \
    --coca-caption-loss-weight 0 \
