import sys
import torch
from torchvision import transforms
from PIL import Image

def main():
    if len(sys.argv) < 2:
        print("Usage: python inference.py path_to_image.jpg")
        sys.exit(1)

    image_path = sys.argv[1]


    model = torch.jit.load("model.pt", map_location="cpu")
    model.eval()

    img = Image.open(image_path).convert("RGB")

    preprocess = transforms.Compose([
        transforms.Resize(256),
        transforms.CenterCrop(224),
        transforms.ToTensor(),
        transforms.Normalize(
            mean=[0.485, 0.456, 0.406],
            std=[0.229, 0.224, 0.225],
        ),
    ])

    input_tensor = preprocess(img)
    input_batch = input_tensor.unsqueeze(0)  


    with torch.no_grad():
        output = model(input_batch)

    probs = torch.nn.functional.softmax(output[0], dim=0)
    top3 = torch.topk(probs, 3)

    print("Top-3 predicted class indices:")
    for idx, value in zip(top3.indices, top3.values):
        print(f"class {idx.item()} - prob {value.item():.4f}")

if __name__ == "__main__":
    main()

