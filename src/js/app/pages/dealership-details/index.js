import { initMap, initDirections } from './map'
import { getDealership } from './getDealershipInfo'
import { getDirections } from './getDirections'
import { getPageType } from '../../utils'

if (getPageType === 'Dealership Details') {
  $(document).ready(function () {
    // Set map marker image
    const markerImage = 'https://bluesky.sirv.com/Global/Assets/Images/find-us/marker.png'
    $('#postcode_postcode').prop('disabled', false)

    let code
    $('#postcode_postcode').keypress(function (e) {
      code = (e.keyCode ? e.keyCode : e.which)
      if (code == 13) {
        getDirections()
        e.preventDefault()
      }
    })
    $('#get-directions').click(function () {
      getDirections()
    })

    const dealership = getDealership()
    const map = initMap()
    let directions
    
    if (myLocation.postCode) {
      directions = initDirections(map, myLocation.postcode, dealership)
    }
  })
}
