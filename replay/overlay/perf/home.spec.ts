import { expect, test } from '@playwright/test';

test('home', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/');
    await expect(page.locator('#root, #app').first()).not.toBeEmpty();
    await expect(page).toHaveURL(/serverMap|serviceMap/);
  });
});
