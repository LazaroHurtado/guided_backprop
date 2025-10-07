## Guided Backpropagation Visualizations (Caltech101 + ResNet50)

Guided Backpropagation is a simple gradient-based visualization technique for CNNs that modifies the standard backprop rules at ReLU layers: it blocks any gradient signal that is either (a) coming from a negative upstream gradient or (b) passed through a neuron whose forward activation was negative. Concretely, during the backward pass through a ReLU we keep only gradients where both the forward activation > 0 and the incoming gradient > 0. This “double gate” tends to produce sharper, less noisy saliency maps than raw vanilla gradients because it suppresses gradient contributions from features that were not actively used in the forward pass.

### What this repo does
This repository loads a pretrained `ResNet50` (ImageNet weights) and applies Guided Backprop to images from the Caltech101 dataset to highlight which pixels most influence the model’s predicted class. For each selected image:
1. Image is preprocessed into the ResNet50 expected tensor format.
2. A forward pass yields class logits; the top (or chosen) class score is selected.
3. A custom backward pass with Guided ReLU hooks collects modified gradients at the input.
4. Gradients are post-processed (channel-wise aggregation + normalization) into a saliency map.

### Why it’s useful
These visualizations help you quickly inspect whether the network is focusing on the object of interest (e.g., the accordion’s folds or a motorbike’s frame) versus background clutter. Because Guided Backprop is fast (single backward pass) and architecture-agnostic for ReLU-based CNNs, it’s a lightweight sanity-check tool before reaching for heavier attribution methods.

### Quick start
1. torchvision Caltech101 dataset is currently broken (version < 0.23.0) so download the dataset using `download_caltech101.sh`
2. Use `uv` for dependencies and virtual env management: `uv sync --locked && source .venv/bin/activate`
3. Run the notebook `playground.ipynb` to generate and display guided backprop saliency maps.
