import { getPageType } from "../../utils";
import { initLocationSearch, initPostcodeSearch } from "./search";

if (getPageType() === "Find Us") {
  initLocationSearch()
  initPostcodeSearch()
}
