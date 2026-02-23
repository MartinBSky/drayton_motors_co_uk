export const repeater = {
    activeViewUrl : null,
    activeViewText : null,

   updateStore(state)  {

    const { viewAllUrl, viewAllText } = state;

    this.activeViewUrl = viewAllUrl;
    this.activeViewText = viewAllText;

   }

};
