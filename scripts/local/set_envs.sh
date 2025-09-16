#!/bin/bash

export PROJECT_ID="your-project-id"  # change to your project ID
export ZONE="us-central1-a"
# export ZONE="us-west1-a"
export INSTANCE_NAME="instance-1"
# export MACHINE_TYPE="g2-standard-4"      # 16GB RAM
# export MACHINE_TYPE="g2-custom-4-32768"  # 32GB RAM
export MACHINE_TYPE="g2-custom-8-55296"    # 54GB RAM
export SCOPES="default,storage-full"
export IMAGE_PROJECT="ubuntu-os-accelerator-images"
export IMAGE_FAMILY="ubuntu-accelerator-2404-amd64-with-nvidia-570"
export DISK_NAME="disk-1"
export DISK_SIZE="100GB"
export DISK_TYPE="pd-ssd"
export ACCELERATOR="nvidia-l4"
export PROVISIONING_MODEL="SPOT"
# export PROVISIONING_MODEL="STANDARD"
