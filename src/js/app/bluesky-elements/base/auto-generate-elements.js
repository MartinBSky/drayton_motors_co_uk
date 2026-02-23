import { makeComponent } from "./make-component.js";
import { stateObjects } from "../state-objects/index.js";

export function autoGenerateBskElements() {
  const ts = ['bsk-shortlist-ajax', 'bsk-shortlist-global-heart', 'bsk-shortlist-item-count', 'bsk-shortlist-loading', 'bsk-shortlist-local-heart', 'bsk-shortlist-compare', 'bsk-shortlist-confirm', 'bsk-shortlist-modal']
  const camelCaseTagName = (t) => `${t.replace(/-([a-z])/g, (v) => v[1].toUpperCase())}`;
  const quickComponent = async (t) => {
    const state = !stateObjects[camelCaseTagName(t)]
      ? {}
      : stateObjects[camelCaseTagName(t)];

    makeComponent(
      `${t}`,
      `template[bsk-element="${t}"]`,
      state
    );
  };

  Promise.all(ts.map(quickComponent))
}
