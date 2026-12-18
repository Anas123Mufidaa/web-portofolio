import { defineConfig } from "@playwright/test";
export default defineConfig({
  testDir: "e2e",
  timeout: 90000,
  workers: 1,
  fullyParallel: true,
  use: {
    baseURL: "http://127.0.0.1:4183",
    channel: process.env.PW_CHANNEL,
    deviceScaleFactor: 1,
    reducedMotion: "reduce",
  },
  webServer: {
    command: "python3 e2e/serve.py 4183",
    url: "http://127.0.0.1:4183",
    stderr: "ignore",
  },
});
