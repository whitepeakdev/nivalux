from PIL import Image
path = r"c:\Users\carll\Documents\Development Folder\whitepeak\images\nivalux-logo.png"
img = Image.open(path).convert("RGBA")
pixels = img.load()
w, h = img.size
for y in range(h):
    for x in range(w):
        r, g, b, a = pixels[x, y]
        if r < 40 and g < 40 and b < 45:
            pixels[x, y] = (0, 0, 0, 0)
img.save(path)
corner = pixels[0, 0]
open(r"c:\Users\carll\Documents\Development Folder\whitepeak\images\nivalux_transparency_result.txt", "w").write(f"corner_alpha={corner[3]}")
print("done", corner, pixels[w//2, h//2])
