import { expect, test } from '@playwright/test';

test('users', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/config/users');
    await expect(page.getByText('Pairrun User 05').first()).toBeVisible();
  });
});
