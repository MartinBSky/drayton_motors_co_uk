import { getPageType } from '../../../utils/_getPageType';
import { onUpdatePanel } from '../../../utils';
import { validateRegPlate, validateBooking } from './validation';
import flatpickr from 'flatpickr'

if (getPageType() === "Service Booking - Step 2") {

	// function to disable dates in flatpickr
	function tooltipStart() {
		$('[data-bs-toggle="tooltip"]').tooltip()
	};
	
	tooltipStart();

	// Validation
	document.getElementById('regLookup')?.addEventListener('click', validateRegPlate)
	document.getElementById('book')?.addEventListener('click', validateBooking)

	// Initate flatpickr - for date input
	
	flatpickr('#preferredDate', {
		dateFormat: "d-m-Y",
		minDate: bssbStartDate,
		disable: bssbDisabledDates,
		"disable": [
			function(date) {
			   return (date.getDay() === 0 );  // disable weekends
			},
			{
				from: "24-12-2021",
				to: "28-12-2021"
			}
		],
		"locale": {
			"firstDayOfWeek": 1 // set start day of week to Monday
		},
	})
	onUpdatePanel(() => flatpickr('#preferredDate', {
		dateFormat: "d-m-Y",
		minDate: bssbStartDate,
		disable: bssbDisabledDates,
		"disable": [
			function(date) {
			   return (date.getDay() === 0 );  // disable weekends
			},
			{
				from: "24-12-2021",
				to: "28-12-2021"
			}
		],
		"locale": {
			"firstDayOfWeek": 1 // set start day of week to Monday
		}
	},
	
	tooltipStart()

	))


}


