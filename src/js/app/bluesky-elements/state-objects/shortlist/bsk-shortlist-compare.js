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
                        <div class="flex-c-col p-5">
                            <span @click.prevent="confirmationModal($el, car)" style="cursor: pointer;">
                                <i class="fa-regular fa-trash fs-5 text-danger"></i>
                            </span>
                        </div>
                    </td>
                </tr>
                </table>
            </div>
`
}