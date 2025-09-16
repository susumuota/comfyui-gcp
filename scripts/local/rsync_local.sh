#!/bin/bash

# create a bucket before running this script
# gsutil mb -l "us-central1" -p "$PROJECT_ID" gs://comfyui-outputs-1

src="gs://comfyui-outputs-1/output"  # edit here
dst="output"
wait=180

mkdir -p "$dst"
while true ; do gsutil -m rsync -r "$src" "$dst" ; sleep $wait ; done
