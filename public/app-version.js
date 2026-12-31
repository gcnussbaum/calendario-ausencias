async function showAppVersion() {
  try {
    const response = await fetch('/api/version');
    if (!response.ok) return;
    const { version } = await response.json();
    const indicator = document.getElementById('app-version');
    if (indicator && typeof version === 'string') {
      indicator.textContent = `Versão ${version}`;
      indicator.hidden = false;
    }
  } catch (error) {
    console.warn('Versão do aplicativo indisponível', error);
  }
}

showAppVersion();
