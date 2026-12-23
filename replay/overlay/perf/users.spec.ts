import { expect, test } from '@playwright/test';

test('users', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/config/users');
    await expect(page.getByText('Add user').first()).toBeVisible();
  });
  // The page shows nobody until you search.
  await test.step('search', async () => {
    const search = page.getByPlaceholder('Search user');
    await search.fill('Pairrun');
    await search.press('Enter');
    await expect(page.getByText('Pairrun User 05').first()).toBeVisible();
  });
});
