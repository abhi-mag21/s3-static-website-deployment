document.addEventListener('DOMContentLoaded', function() {
    const clickBtn = document.getElementById('clickBtn');
    const message = document.getElementById('message');
    
    const messages = [
        'S3 Static Website is Working! 🚀',
        'Successfully deployed on AWS! ☁️',
        'JavaScript is running perfectly! ⚡',
        'Bucket: abhimag-staticweb-1 📦',
        'Region: eu-north-1 🌍'
    ];
    
    let messageIndex = 0;
    
    clickBtn.addEventListener('click', function() {
        message.textContent = messages[messageIndex];
        messageIndex = (messageIndex + 1) % messages.length;
        
        // Add animation effect
        message.style.opacity = '0';
        setTimeout(() => {
            message.style.opacity = '1';
        }, 100);
    });
    
    // Auto-display first message after 2 seconds
    setTimeout(() => {
        clickBtn.click();
    }, 2000);
});
