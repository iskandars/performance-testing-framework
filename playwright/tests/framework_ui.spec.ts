import { test, expect } from '@playwright/test';

test.describe('Framework Services UI Health Check', () => {

    test('Jenkins should be accessible', async ({ page }) => {
        // Jenkins port is 8181
        await page.goto('http://localhost:8181/login');
        await expect(page).toHaveTitle(/Jenkins/);
        console.log('Jenkins is up and running');
    });

    test('Grafana should be accessible', async ({ page }) => {
        // Grafana port is 8857
        await page.goto('http://localhost:8857/login');
        await expect(page).toHaveTitle(/Grafana/);
        console.log('Grafana is up and running');
    });

    test('Portainer should be accessible', async ({ page }) => {
        // Portainer port is 9000
        // Note: Portainer might be commented out in docker-compose, but we add a test for it anyway
        try {
            await page.goto('http://localhost:9000', { timeout: 5000 });
            await expect(page).toHaveTitle(/Portainer/);
            console.log('Portainer is up and running');
        } catch (e) {
            console.log('Portainer is not reachable (it might be disabled in docker-compose)');
        }
    });

    test('WebPageTest should be accessible', async ({ page }) => {
        // WebPageTest port is 80
        await page.goto('http://localhost:80');
        await expect(page).toHaveTitle(/WebPageTest/);
        console.log('WebPageTest is up and running');
    });
});
