export const bskShortlistSummary = {
   rmFromShortlist(car, el) {
      store.sl.rmFromSummary(car, el)
   },
   $template: /*html*/ `
   <div v-if="store.sl.cars == 0">
      <h3>Used Car Shortlist</h3>
      <p>Did you know you could add used cars to your shortlist? When viewing a car you like, simply click on
         the "Add to Shortlist" button, and it'll be saved here so you can access it later.</p>
   </div>
   <div v-else class="row">
      <div v-for="car in store.sl.cars" class="col-12 col-sm-6 col-md-4 col-lg-3 col-xxl-2">
         <div class="card">
            <a :href="car.url" :title="car.model" class="gtm-track--repeater_image position-relative">
                  <img :src="car.image" :alt="car.model" class="w-100 img-fluid">
                  <span class="position-absolute top-0 end-0 pe-3 pt-2" @click.prevent="rmFromShortlist(car, $el)"><i
                        class="fa-solid fa-heart fs-5 text-white"></i></span>
            </a>
            <div class="flex-c-col gap-1 px-3 py-2 text-center">
                  <h3 class="vehicle-card-titles__title card-title mb-0 text-capitalize fs-5">{{car.manufacturer}}
                     {{car.model}}</h3>
                  <h6 class="vehicle-card-titles__sub-title mb-0">{{car.version}}</h6>
            </div>
            <div class="card-body pt-0">
                  <div class="row row-cols-1 gap-1 px-3">
                     <a class="btn btn-primary btn-sm" :href="car.url">View Vehicle</a>
                  </div>
            </div>
         </div>
      </div>
   </div>
   `
}