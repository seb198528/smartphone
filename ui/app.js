let isOpen = false;
let darkMode = true;

window.addEventListener('message', function(event) {
    const data = event.data;

    if (data.action === "OPEN_PHONE") {
        document.getElementById('phone').classList.remove('hidden');
        document.body.className = data.darkMode ? 'dark' : 'light';
        isOpen = true;
        updateTime();
    } else if (data.action === "CLOSE_PHONE") {
        document.getElementById('phone').classList.add('hidden');
        isOpen = false;
    } else if (data.action === "SHOW_NOTIFICATION") {
        showNotification(data.title, data.text, data.duration || 5000);
    } else if (data.action === "INCOMING_CALL") {
        document.getElementById('caller-name').innerText = data.from || "Inconnu";
        document.getElementById('incoming-call').classList.remove('hidden');
    } else if (data.action === "END_CALL") {
        document.getElementById('incoming-call').classList.add('hidden');
    }
});

function updateTime() {
    if (!isOpen) return;
    const now = new Date();
    let h = now.getHours().toString().padStart(2, '0');
    let m = now.getMinutes().toString().padStart(2, '0');
    document.getElementById('time').innerText = `${h}:${m}`;
    setTimeout(updateTime, 60000);
}

function showNotification(title, text, duration) {
    const notif = document.createElement('div');
    notif.className = 'notification';
    notif.innerHTML = `<strong>${title}</strong><br>${text}`;
    document.getElementById('notifications').prepend(notif);
    setTimeout(() => {
        notif.style.opacity = '0';
        setTimeout(() => notif.remove(), 300);
    }, duration);
}

// Fermer avec Échap
document.onkeyup = function(e) {
    if (e.key === "Escape" && isOpen) {
        fetch('https://qb-smartphone/closePhone', { method: 'POST' });
    }
};

// Clics apps
document.querySelectorAll('.app').forEach(app => {
    app.addEventListener('click', () => {
        const appName = app.dataset.app;
        fetch(`https://qb-smartphone/openApp/${appName}`, { method: 'POST' });
    });
});

// Appel
document.getElementById('answer-btn').addEventListener('click', () => {
    fetch('https://qb-smartphone/answerCall', { method: 'POST' });
    document.getElementById('incoming-call').classList.add('hidden');
});

document.getElementById('decline-btn').addEventListener('click', () => {
    fetch('https://qb-smartphone/declineCall', { method: 'POST' });
    document.getElementById('incoming-call').classList.add('hidden');
});