import { getPageType } from '../../../utils/_getPageType';
import { onUpdatePanel } from '../../../utils';
import { validateRegPlate, validateBooking } from './validation';
import flatpickr from 'flatpickr'

if (getPageType() === "Service Booking - Step 2") {
	// Validation
	document.getElementById('regLookup')?.addEventListener('click', validateRegPlate)
	document.getElementById('book')?.addEventListener('click', validateBooking)

	// Initate flatpickr - for date input

	
	flatpickr('#preferredDate', {
		dateFormat: "Y-m-d",
		minDate: bssbStartDate,
		disable: bssbDisabledDates,
		allowInput: true,
disable: [
      ...bssbDisabledDates,
      function(date) {
         return (date.getDay() === 0 );  // disable weekends
      },
      {
        from: "2021-12-24",
        to: "2024-12-28"
      }
    ],
		"locale": {
			"firstDayOfWeek": 1 // set start day of week to Monday
		}
		
	})
	onUpdatePanel(() => flatpickr('#preferredDate', {
		dateFormat: "Y-m-d",
		minDate: bssbStartDate,
		disable: bssbDisabledDates,
disable: [
      ...bssbDisabledDates,
      function(date) {
         return (date.getDay() === 0 );  // disable weekends
      },
      {
        from: "2021-12-24",
        to: "2024-12-28"
      }
    ],
		"locale": {
			"firstDayOfWeek": 1 // set start day of week to Monday
		}
	}))


}