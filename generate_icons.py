import os
from PIL import Image

# Path to the source image
source_path = r'C:\Users\minhp\.gemini\antigravity\brain\6eff3da7-cd06-4c17-8359-e5f7dcd2941e\pd_extension_logo_modern_1777355518803.png'
# Output directory
output_dir = r'c:\Users\minhp\OneDrive\Máy tính\flow_extension\public\icons'

sizes = [16, 32, 48, 128]

def resize_icon():
    if not os.path.exists(source_path):
        print(f"Error: Source image not found at {source_path}")
        return

    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    with Image.open(source_path) as img:
        for size in sizes:
            # Resize image
            resized_img = img.resize((size, size), Image.Resampling.LANCZOS)
            output_path = os.path.join(output_dir, f'icon{size}.png')
            resized_img.save(output_path)
            print(f"Created: {output_path}")

if __name__ == "__main__":
    try:
        resize_icon()
        print("\nSuccessfully created all icons!")
    except ImportError:
        print("Error: 'Pillow' library is required. Run: pip install Pillow")
    except Exception as e:
        print(f"An error occurred: {e}")
