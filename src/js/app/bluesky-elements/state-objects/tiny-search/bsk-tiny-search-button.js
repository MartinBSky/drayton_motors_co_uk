
export const bskTinySearchButton = {

    mode: 'search',
    buttonClass: 'btn btn-primary',

    init(el) {

    },

    handleClick() {
        if (this.mode === 'reset') {
            store.ts.clearAll();
            return
        } 
        
        store.ts.handleSubmit();
    },

};

    