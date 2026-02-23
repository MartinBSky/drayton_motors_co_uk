export const repeater = {
    activeViewUrl : null,
    activeViewText : null,
   updateButtonState(state)  {

      const { btnText } = state;

        const bskRepeaterTabButtons = [...document.querySelectorAll('bsk-repeater-tab-button a')]

        const activeButton = document.querySelector(`bsk-repeater-tab-button[btn-text="${btnText}"]`);

        for (const button of bskRepeaterTabButtons) {

            button.classList.remove('active');

        }

        activeButton.querySelector('a').classList.add('active');

   },
   updateViewAll(state)  {

    const { viewAllUrl, viewAllText } = state;
    this.activeViewUrl = viewAllUrl;
    this.activeViewText = viewAllText;
   }

};
