export const bskHolidaySpecial = {
    holiday: null,
    auto: null,    
    intensity: null,
    logo: null,

    init(el) {
        console.log(this.holiday)

        if (this.holiday === 'christmas') {
            this.letItSnow();
        } else if (this.holiday === 'halloween') {
            this.flyingBats();
            if (this.logo) {
                this.addLogoDecoration();
            }
        } else if (this.holiday === 'valentines') {
            this.hearts();
        }

            
    },

    addLogoDecoration() {
      const navbarBrand = document.querySelector('a.navbar-brand');
      const header = document.querySelector('header');
      const web = document.createElement('span');
      
      if (navbarBrand) {
        if (!navbarBrand.querySelector('.decoration')) {
          const decorationSpan = document.createElement('span');
          decorationSpan.className = 'decoration';
          navbarBrand.classList.add('position-relative');
          
          const logoImage = navbarBrand.querySelector('img');
          if (logoImage) {
            
            logoImage.insertAdjacentElement('afterend', decorationSpan);
          } else {
            console.log('No logo image found inside navbar-brand.');
          }
        }
      }

      web.classList.add('web');
      header.prepend(web);

    },

    letItSnow(e) {
        const holidayWrap = document.querySelector('.holidayWrapper');
        for (let i = 0; i < 50; i++) {
            const fall_duration = Math.floor(Math.random() * (5000 - 1000 + 1)) + 1000; 
            const flake = document.createElement('span');
            flake.classList.add('flake');
            flake.style.left = Math.random() * 100 + 'vw';
            flake.style.animationDuration = fall_duration + 'ms';  
            flake.style.animationDelay = fall_duration + 'ms';  
            holidayWrap.appendChild(flake);
        }
    },

    flyingBats(e) {
        const holidayWrap = document.querySelector('.holidayWrapper');
        for (let i = 0; i < 6; i++) {
            const fall_duration = Math.floor(Math.random() * (12000 - 8000 + 1)) + 4000; // Slower movement
            const bat = document.createElement('span');
            bat.classList.add('bat');
            bat.style.left = (Math.random() * (90 - 10) + 10) + 'vw'; // Random position between 10vw and 90vw
            bat.style.animationDuration = fall_duration + 'ms';
            bat.style.animationDelay = (Math.random() * 2000) + 'ms'; // Random start time
            // Random starting scale and opacity for variety
            bat.style.scale = (0.4 + Math.random() * 0.6).toFixed(2); // Random size between 60% and 140%
            holidayWrap.appendChild(bat);
        }
    },

    
    hearts(e) {
        const holidayWrap = document.querySelector('.holidayWrapper');
        for (let i = 0; i < 10; i++) {
            const fall_duration = Math.floor(Math.random() * (8000 - 5000 + 1)) + 1000; 
            const heart = document.createElement('span');
            heart.classList.add('heart');
            heart.style.left = Math.random() * 100 + 'vw';
            heart.style.animationDuration = fall_duration + 'ms';  
            heart.style.animationDelay = '2000ms';  
            holidayWrap.appendChild(heart);
        }
    },
    
};
