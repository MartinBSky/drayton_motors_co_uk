export const bskShortlistCompare = {
    confirmationModal(el,car) {
        const obj = car
        obj.outermostElement = el;
        store.sl.confirmationCheck(obj);
    },
    $template: /*html*/ `
    <div class="table-responsive">
    <table border="0" cellspacing="0" cellpadding="0" class="table">
        <tr>
            <th scope="col">Image</th>
            <th scope="col">Vehicle</th>
            <th scope="col">Price</th>
            <th scope="col">Mileage</th>
            <th scope="col">Registration Year</th>
            <th scope="col">Fuel Type</th>
            <th scope="col">Colour</th>
            <th scope="col">Transmission</th>
            <th scope="col"></th>
        </tr>
        <tr v-for="car in store.sl.cars">
            <td>
                <a :href="car.url" title="View this vehicle">
                    <img :src="car.image" :alt="car.model" class="w-100" style="max-width: 180px;" Width="80"
                        Border="0">
                </a>
            </td>
            <td>{{car.manufacturer}} {{car.model}} {{car.version}}</td>
            <td>&pound;{{car.price}}</td>
            <td>{{car.mileage}} miles</td>
            <td>{{car.reg}}</td>
            <td>{{car.fuelType}}</td>
            <td>{{car.colour}}</td>
            <td>{{car.transmission}}</td>
            <td>
                <div class="d-flex justify-content-center align-items-center p-3">
                    <span @click.prevent="confirmationModal($el, car)" style="cursor: pointer;">
                        <svg style="width: 1rem;height: 1rem;" class="svg-inline--fa fa-trash"
                            aria-hidden="true" focusable="false" data-prefix="fas" data-icon="trash" role="img"
                            xmlns="http://www.w3.org/2000/svg" viewBox="0 0 448 512" data-fa-i2svg="">
                            <path fill="#9b2743"
                                d="M135.2 17.7L128 32H32C14.3 32 0 46.3 0 64S14.3 96 32 96H416c17.7 0 32-14.3 32-32s-14.3-32-32-32H320l-7.2-14.3C307.4 6.8 296.3 0 284.2 0H163.8c-12.1 0-23.2 6.8-28.6 17.7zM416 128H32L53.2 467c1.6 25.3 22.6 45 47.9 45H346.9c25.3 0 46.3-19.7 47.9-45L416 128z">
                            </path>
                        </svg>
                    </span>
                </div>
            </td>
        </tr>
    </table>
</div>
`
}