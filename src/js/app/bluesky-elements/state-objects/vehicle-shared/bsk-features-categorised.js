import { watchAttributeUpdatesAndUpdateState } from "../../shared/watch-attribute-updates";
import { toKebabCase } from "../../shared/kebab-case-tab-name.js";

const bskFeaturesCategorised = {
    faIcon: null,
    rowCols: null,
    // The features string below is for testing and demoing the component only. It will be overwritten when the features attribute is added on to the instance of the custom element - eg features="<%= Options.Text %>", in the aspx file
    features: `[Exterior]Acoustic windscreen,Aluminium roof rails,Auto dimming door mirrors,Auto dimming frameless rear view mirror,Automatic headlight adjustment,Automatic headlights and windscreen wipers,Body colour bumpers,Body colour door mirrors,Body colour rear diffuser with matt aluminium silver surrounds,Body colour underbody protection,Chrome plated exhaust trims,Daytime running lights,Door sills in Selenite silver,Electric adjustable/heated/folding door mirrors,Front air inlet surrounds in aluminium,Front and rear electric windows,Front radiator grille in honeycomb design,LED 3rd brake light,LED headlights and LED tail lights,Lower bumpers painted in contrast Manhattan grey,Rear chrome trim strip below lights,Rear privacy glass and rear side windows,Rear side wing doors,Rear wiper,Roof bars,S Line badges on the front wing panels,S Line front and rear bumpers,S Line rear spoiler,[Interior]S Line side skirts2 x USB charging port with aux input socket,3 rear headrests,3 spoke leather multifunction steering wheel with S badging perforated leather grips,Black cloth headlining,Comfort front centre armrest,Contrast stitching on seats,steering wheel and gear lever gaiter,Deluxe 3 zone electronic climate control,Front head restraints,Front sport seats with S embossed logo,Front/rear floor mats,Gear lever in black leather,Heated front seats,Height/reach adjustable steering column,Illuminated door sill trims with S logo,Loading edge protection in stainless steel,Luggage compartment cover,Manual seat adjustment with 4-way electric lumbar support,Single front passenger seat,Stainless steel pedals,Sunvisors with vanity mirrors,Tool kit,[DriverConvenience]Top surface of the rear centre armrest in artificial leatherAcoustic front and rear parking sensor,Audi connect safety and service (e-call),Audi drive select,Audi virtual cockpit plus with 12.3" screen and three different layout designs,Audi wireless smartphone interface,Automatic start-stop system with coasting functionality and efficiency programme,Bluetooth interface,Camera based traffic sign recognition,Electro - mechanical power assisted steering,Lane departure warning,MMI navigation plus with 10.1" touch screen,Power tailgate,Reversing camera,Service interval indicator,[Safety]Voice control system with Audi hotword activation "Hey Audi"3 point seatbelts on all seats,6 airbags - Driver,front passenger,curtain and side airbags,Attention and drowsiness assist,Electrically operated child locks on rear doors,Electromechanical parking brake,Electronic stabilisation control including ABS,ASR and EDL,First aid kit with warning triangle and vests,Front passenger airbag deactivation,Hill descent control,Hill hold assist,ISOFIX child seat mounting for front passenger seat and ISOFIX child seat mounting with Top Tether for outer rear seats,Multi collision brake assist,Pop-up bonnet for pedestrian protection,Pre sense city,Seatbelt monitoring,[Security]Tyre pressure warningAnti theft alarm,Anti-theft wheel bolts,Remote central locking,Remote control key with SAFELOCK and keyless go`,
    featuresCategorised: {},
    categories: [
        "Exterior",
        "Interior",
        "DriverConvenience",
        "Safety",
        "Security",
    ],
    init(el) {
        this.setCategories()
        //
        this.categories.forEach((category) => {
            const featuresCsv = this.features.split(`[${category}]`);
            if (featuresCsv.length < 1) return;
            this.featuresCategorised[category] = featuresCsv[1]
                .split("[")[0]
                .split(",")
                .filter((feature) => feature.trim() !== "")
                .map((feature) => feature.trim());
        });
        //
        this.watchAttributeUpdatesAndUpdateState(el);
    },
    watchAttributeUpdatesAndUpdateState,
    setCategories() {
        this.categories = [...this.features.matchAll(/\[([^\]]+)\]/g)].map(match => match[1])
    },
    toKebabCase
};

export { bskFeaturesCategorised };