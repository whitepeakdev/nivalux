const path = require("path");

async function main() {
  const { Jimp } = await import("jimp");
  const logoPath = path.join(__dirname, "..", "images", "nivalux-logo.png");
  const image = await Jimp.read(logoPath);

  image.scan(0, 0, image.bitmap.width, image.bitmap.height, function (x, y, idx) {
    const r = this.bitmap.data[idx];
    const g = this.bitmap.data[idx + 1];
    const b = this.bitmap.data[idx + 2];

    if (r < 40 && g < 40 && b < 45) {
      this.bitmap.data[idx + 3] = 0;
    }
  });

  await image.write(logoPath);
  const corner = Jimp.intToRGBA(image.getPixelColor(0, 0));
  console.log("done", corner);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
