FROM nvcr.io/nvidia/tensorrt:23.10-py3

RUN apt-get update && apt-get install -y git python3-opencv libglib2.0-0 libsm6 libxrender1 libxext6
# PyTorch + torchvision（CUDA 11.6）
RUN pip install torch==1.12.1+cu116 torchvision==0.13.1+cu116 -f https://download.pytorch.org/whl/torch_stable.html

# install numpy / opencv
RUN pip install numpy opencv-python packaging

# install torch2trt
RUN git clone https://github.com/NVIDIA-AI-IOT/torch2trt.git /workspace/torch2trt
RUN cd /workspace/torch2trt && python setup.py install

# install trt_pose
RUN git clone https://github.com/NVIDIA-AI-IOT/trt_pose.git /workspace/trt_pose
RUN cd /workspace/trt_pose && pip install -e .


