import { reduceFrame } from "./reference.mjs";
import { test, expect } from "@playwright/test";
import fs from "node:fs";
import pixelmatch from "pixelmatch";
import { PNG } from "pngjs";

const routes = {
  "/": [108, 1400],
  "/film/": [258, 1493],
  "/film/nada-senja/": [418, 1670],
  "/band/": [546, 1801],
  "/event/": [645, 1883],
  "/band/arunika/": [746, 1965],
  "/event/nada-senja/": [810, 2017],
  "/about/": [1112, 1732],
  "/contact/": [1192, 2080],
};
const widths = process.env.REF_ONLY
  ? [375, 1440]
  : [360, 375, 390, 768, 1024, 1280, 1440, 1920];
const dir = "test-results";
async function compare(page, id) {
  const file = ".dart_tool/figma/ref_" + id + ".png";
  if (id !== 2136)
    await page.evaluate(async () => {
      await document.fonts.ready;
      await Promise.all(
        [...document.images]
          .filter((i) => i.getAttribute("src"))
          .map((i) => i.decode()),
      );
      await new Promise((resolve) =>
        requestAnimationFrame(() => requestAnimationFrame(resolve)),
      );
    });
  const screen = await page.screenshot({
    fullPage: id !== 2136,
    path: dir + "/actual_" + id + ".png",
  });
  if (!fs.existsSync(file)) {
    const ref = PNG.sync.read(fs.readFileSync("e2e/figma/ref_" + id + ".png"));
    const actual = reduceFrame(PNG.sync.read(screen));
    expect(actual.width).toEqual(ref.width);
    expect(actual.height).toEqual(ref.height);
    const changed = pixelmatch(
      actual.data,
      ref.data,
      null,
      ref.width,
      ref.height,
      { threshold: 0.12 },
    );
    expect(changed / (ref.width * ref.height)).toBeLessThan(0.03);
    return;
  }
  const actual = PNG.sync.read(screen),
    ref = PNG.sync.read(fs.readFileSync(file));
  const { width, height } = ref;
  const aligned = new PNG({ width, height });
  PNG.bitblt(
    actual,
    aligned,
    0,
    0,
    width,
    Math.min(height, actual.height),
    0,
    0,
  );
  const diff = new PNG({ width, height });
  const count = pixelmatch(ref.data, aligned.data, diff.data, width, height, {
    threshold: 0.12,
  });
  fs.writeFileSync(dir + "/diff_" + id + ".png", PNG.sync.write(diff));
  const stats = {
    id,
    height,
    actual: actual.height,
    delta: actual.height - height,
    percent: +((100 * count) / width / height).toFixed(2),
  };
  fs.writeFileSync(dir + "/stats_" + id + ".json", JSON.stringify(stats));
  expect(stats.delta).toBe(0);
  expect(stats.percent).toBeLessThanOrEqual(3);
}
for (const [route, ids] of Object.entries(routes))
  test(route, async ({ page }) => {
    const errors = [];
    page.on("pageerror", (e) => errors.push(e.message));
    page.on("console", (msg) => {
      if (msg.type() === "error") errors.push(msg.text());
    });
    page.on("response", (r) => {
      if (r.status() >= 400) errors.push(r.url());
    });
    page.on("requestfailed", (r) => {
      if (!r.failure()?.errorText.includes("ERR_ABORTED")) errors.push(r.url());
    });
    await page.goto(route);
    await page.evaluate(async () => {
      await document.fonts.ready;
      await Promise.all(
        Array.from(document.querySelectorAll("img[src]"), (i) => {
          i.loading = "eager";
          return i.decode();
        }),
      );
    });
    for (const width of widths) {
      await page.setViewportSize({ width, height: 900 });
      const issues = await page.evaluate(() =>
        [...document.querySelectorAll("body *")]
          .filter(
            (el) =>
              el.checkVisibility() &&
              el.clientWidth &&
              el.scrollWidth > el.clientWidth + 2 &&
              !el.closest(".filters") &&
              el.getBoundingClientRect().width > 5 &&
              getComputedStyle(el).display !== "inline" &&
              !el.matches("input,textarea,.sr-only"),
          )
          .map((el) => [
            el.tagName,
            el.className,
            el.scrollWidth - el.clientWidth,
          ])
          .slice(0, 4),
      );
      expect.soft(issues, route + " " + width).toEqual([]);
      await expect.soft(page.locator("h1:visible")).toHaveCount(1);
      if (width === 375 || width === 1440) {
        if (route === "/band/" && width === 1440)
          await page
            .locator("header nav > div > details > summary:visible")
            .click();
        await compare(page, ids[width === 375 ? 1 : 0]);
        if (route === "/band/" && width === 1440) {
          await expect(
            page.locator("header details[open] div").first(),
          ).toBeInViewport({ ratio: 1 });
          await page.keyboard.press("Escape");
        }
      }
    }
    expect(errors).toEqual([]);
  });
test("mobile menu, history, keyboard", async ({ page }) => {
  await page.setViewportSize({ width: 375, height: 812 });
  await page.goto("/");
  const menu = page.locator(".mobile-menu > summary");
  await menu.click();
  await page.evaluate(() => document.fonts.ready);
  await compare(page, 2136);
  await page.keyboard.press("Escape");
  await expect(menu).toBeFocused();
  await menu.press("Enter");
  await page.locator('.mobile-menu a[href="/band"]').click();
  await expect(page).toHaveURL(/\/band\/?$/);
  await page.goBack();
  await expect(page).toHaveURL("/");
});
test("catalogue and gallery", async ({ page }) => {
  await page.goto("/film/");
  await page.getByRole("button", { name: "AFTERMOVIE", exact: true }).click();
  await expect(page.locator("article:visible")).toHaveCount(1);
  await expect(page.locator("[data-filter=AFTERMOVIE]")).toHaveAttribute(
    "aria-pressed",
    "true",
  );
  await page.getByRole("button", { name: "ALL", exact: true }).click();
  await expect(page.locator("article:visible")).toHaveCount(6);
  await page.goto("/band/arunika/");
  await page.locator(".gallery-photo:visible").first().click();
  await expect(page.getByRole("dialog")).toBeVisible();
  await page.keyboard.press("Escape");
  await expect(page.getByRole("dialog")).toHaveCount(0);
});
test("content without JavaScript", async ({ browser }) => {
  const page = await browser.newPage({ javaScriptEnabled: false });
  await page.goto("http://127.0.0.1:4183/film/");
  await expect(page.locator("article")).toHaveCount(6);
  await page.locator("article a").first().click();
  await expect(page.locator("h1:visible")).toContainText("Nada Senja");
  await page.close();
});
test("contact selection and unavailable submission", async ({ page }) => {
  await page.goto("/contact/");
  await page
    .locator("label:visible")
    .filter({ hasText: "Event Photography" })
    .click();
  await expect(
    page.locator("form:visible input[type=radio]:checked"),
  ).toHaveValue("Event Photography");
  await expect(
    page.getByRole("button", { name: /SEND MESSAGE/ }),
  ).toBeDisabled();
});
