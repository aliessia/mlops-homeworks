import torch
import torchvision.models as models

def main():
    # Беремо модель з torchvision БЕЗ завантаження pretrained-ваг
    model = models.mobilenet_v2(weights=None)  # або просто models.mobilenet_v2()
    model.eval()

    # Створюємо фейковий вхід
    example_input = torch.randn(1, 3, 224, 224)

    # Конвертація в TorchScript через trace
    traced_model = torch.jit.trace(model, example_input)

    # Збереження в model.pt
    traced_model.save("model.pt")
    print("Saved TorchScript model as model.pt (no pretrained weights)")

if __name__ == "__main__":
    main()


