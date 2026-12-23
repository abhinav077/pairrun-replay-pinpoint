import { expect, test } from '@playwright/test';

test('group', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/config/userGroup');
    await expect(page.getByText('pairrun_group_01').first()).toBeVisible();
  });
  await test.step('members', async () => {
    await page.getByText('pairrun_group_01').first().click();
    await expect(page.getByText('Pairrun User 05').first()).toBeVisible();
  });
});
