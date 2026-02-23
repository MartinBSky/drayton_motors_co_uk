import { currentPageUrl } from '../../../utils'


export function initLocationSearch() {
  document.getElementById('find-us-search__current-location')
    .addEventListener('click', function (evt) {
      evt.preventDefault()

      if (navigator.geolocation) {
        const location = navigator.geolocation.getCurrentPosition(searchDealersByLatLong)
      }
      return false;
    });

  function searchDealersByLatLong(position) {
    const url = currentPageUrl + '?COGLat=' + position.coords.latitude + '&COGLon=' + position.coords.longitude
    window.location.href = url
  }
}
