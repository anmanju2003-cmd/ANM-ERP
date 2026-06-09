const themeButton = document.querySelector('[data-theme-toggle]');
const currentTheme = () => document.documentElement.dataset.theme || 'light';

function updateThemeButton() {
    if (!themeButton) {
        return;
    }

    themeButton.textContent = currentTheme() === 'dark' ? 'Light' : 'Dark';
}

themeButton?.addEventListener('click', () => {
    const nextTheme = currentTheme() === 'dark' ? 'light' : 'dark';
    document.documentElement.dataset.theme = nextTheme;
    localStorage.setItem('auk-theme', nextTheme);
    updateThemeButton();
});

updateThemeButton();
