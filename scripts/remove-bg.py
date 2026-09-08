from PIL import Image

path = r"c:\Users\carll\Documents\Development Folder\whitepeak\images\nivalux-logo.png"
img = Image.open(path).convert("RGBA")
pixels = img.load()
w, h = img.size

for y in range(h):
    for x in range(w):
        r, g, b, a = pixels[x, y]
        if r < 35 and g < 35 and b < 35:
            pixels[x, y] = (r, g, b, 0)

img.save(path)
print(f"Processed {path} ({w}x{h})")
print("corner:", pixels[0, 0])
print("center:", pixels[w // 2, h // 2])
