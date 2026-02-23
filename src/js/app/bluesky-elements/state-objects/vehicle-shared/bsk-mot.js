export const bskMot = {
    motData: null,
    hideFailed: false,
    showLatestOnly: false,
    tooltip: '#000',
    init(el) {

        this.motData = JSON.parse(this.motData);
        
        if (this.hideFailed) {
            this.motData = this.motData.filter((item) => item.TestResult !== 'FAILED');
        }

        if (this.showLatestOnly && this.motData.length > 1) {
            this.motData = [this.motData[0]];
        }
        
    },
    formatDateTime(date) {
        return new Date(date).toLocaleDateString('en-GB')
    },
    formatMileage(mileage) {
        return mileage.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ",");
    },
    calculateTimeRemaining(passedDate) {
        const now = new Date();
        const expiry = new Date(passedDate);
        const diff = expiry - now;
        const days = Math.floor(diff / (1000 * 60 * 60 * 24));
        const months = Math.floor(days / 30);
        if (days < 1) {
            return 'Expired';
        }
        if (months < 1) {
            return `${days} day${days == 1 ? '' : 's'}`;
        }
        return `${months} month${months == 1 ? '' : 's'}`;

    }
    
};