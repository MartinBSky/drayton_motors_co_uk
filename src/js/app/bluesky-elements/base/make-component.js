import { baseEl } from "./base-class.js";

export function makeComponent(tagName, templateId, state = {}) {
  const className = `${tagName.replace(/-([a-z])/, (v) => v[1].toUpperCase())}`;
  const obj = {};
  const definingAttr =
    Object.keys(state).length !== 0 ? "bsk-advanced" : "bsk-simple";

  obj[className] = class extends baseEl {
    constructor() {
      super();
      this.mountEl(templateId, state);
    }
    connectedCallback() {

      this.setAttribute(definingAttr, "");

      const componentChildren = Array.from(this.children);
      componentChildren.forEach(removeNullAttrsThatAreString);

      function removeNullAttrsThatAreString(el) {
        el.getAttributeNames().forEach((attr) => {
          const matchFalsy =
            el.getAttribute(attr).match(/null|undefined|false/) !== null;
          const shouldBeRemoved =
            matchFalsy && el.getAttribute(attr) !== "bsk-";
          shouldBeRemoved && el.removeAttribute(attr);
        });
      }

      if (Object.keys(state).includes("mounted")) {
        this.state.mounted(this);
      }
    }
    disconnectedCallback() {
      if (Object.keys(state).includes("unmounted")) {
        this.state.unmounted(this);
      }
    }
  };

  customElements.define(tagName, obj[className]);
}
