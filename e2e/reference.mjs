import fs from "node:fs";
import { PNG } from "pngjs";

// Keep quarter-scale Figma references in CI. Full exports stay local.
export function reduceFrame(image) {
  const output = new PNG({
    width: Math.floor(image.width / 4),
    height: Math.floor(image.height / 4),
  });
  for (let y = 0; y < output.height; y++)
    for (let x = 0; x < output.width; x++) {
      const index = 4 * (y * output.width + x);
      for (let c = 0; c < 3; c++) {
        let sum = 0;
        for (let j = 0; j < 4; j++)
          for (let i = 0; i < 4; i++)
            sum += image.data[4 * ((4 * y + j) * image.width + 4 * x + i) + c];
        output.data[index + c] = Math.round(sum / 16);
      }
      output.data[index + 3] = 255;
    }
  return output;
}
if (import.meta.main) {
  for (const file of fs
    .readdirSync(".dart_tool/figma")
    .filter((f) => /^ref_\d+\.png$/.test(f))) {
    const image = PNG.sync.read(fs.readFileSync(".dart_tool/figma/" + file));
    fs.writeFileSync("e2e/figma/" + file, PNG.sync.write(reduceFrame(image)));
  }
}
