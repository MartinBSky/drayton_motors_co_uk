import { docsAll } from "./docs/index.js";
import { miscAll } from "./misc/index.js";
import { vehicleCardAll } from "./vehicle-card/index.js";
import { vehicleSharedAll } from "./vehicle-shared/index.js";
import { bskUcrGrid } from "./used-list/ucr-grid.js";
import { offerCardAll } from "./offer-card/index.js";
import { carouselBannerAll } from "./hero/index.js";
import { bskGallery } from "./gallery/bsk-gallery.js";
import { spotlightsAll } from "./spotlights/index.js";
import { ctaSectionAll } from "./cta-section/index.js";
import { shortlistAll } from "./shortlist/index.js";
import { footerAll } from "./footer/index.js";

const stateObjects = {
  bskUcrGrid,
  bskGallery,
  ...vehicleCardAll,
  ...vehicleSharedAll,
  ...miscAll,
  ...docsAll,
  ...offerCardAll,
  ...carouselBannerAll,
  ...spotlightsAll,
  ...ctaSectionAll,
  ...shortlistAll,
  ...footerAll
};

export { stateObjects };
