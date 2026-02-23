<style>
    .typography {
        & .d-grid {
            grid-template-columns: repeat(3, 1fr);
            grid-template-rows: repeat(2, minmax(150px, auto));
            column-gap: 4rem;
            row-gap: 4rem;

            &>* {
                grid-column: span 1;
            }
        }
    }
</style>
<section class="bg-white container-xxl">
    <h2>Typography</h2>
</section>

<section id="typography" class="typography bg-white container-xxl">

    <div class="d-grid">
        <bsk-ui-heading size="display-1"></bsk-ui-heading>
        <bsk-ui-heading size="display-2"></bsk-ui-heading>
        <bsk-ui-heading size="display-3"></bsk-ui-heading>
        <bsk-ui-heading size="display-4"></bsk-ui-heading>
        <bsk-ui-heading size="display-5"></bsk-ui-heading>
        <bsk-ui-heading size="display-6"></bsk-ui-heading>
        <bsk-ui-heading size="h1"></bsk-ui-heading>
        <bsk-ui-heading size="h2"></bsk-ui-heading>
        <bsk-ui-heading size="h3"></bsk-ui-heading>
        <bsk-ui-heading size="h4"></bsk-ui-heading>
        <bsk-ui-heading size="h5"></bsk-ui-heading>
        <bsk-ui-heading size="h6"></bsk-ui-heading>
    </div>
</section>
<template bsk-element="bsk-ui-heading">
    <style>
        bsk-ui-heading {
            & .type-details {
                display: grid;
                grid-template-columns: repeat(3, 1fr);

                &>span {
                    grid-column: span 1;
                    display: flex;
                    flex-direction: column;
                }
            }
        }
    </style>
    <span @vue:mounted="init($el)">
        <span class="type-details mb-2">
            <span class="font-size">
                <span class="text-primary">font size</span>
                <span>{{fontSizeRem}}rem / {{fontSizePx}}</span>
            </span>
            <span class="line-height">
                <span class="text-primary">line height</span>
                <span>{{lineHeightPercentage}} /{{lineHeightPx}}</span>
            </span>
            <span class="margin-bottom">
                <span class="text-primary">margin bottom</span>
                <span>{{marginBottomRem}}rem / {{marginBottomPx}}</span>
            </span>
        </span>

        <h1 v-if="size === 'h1'" class="this-font text-capitalize">{{title}}</h1>
        <h2 v-else-if="size === 'h2'" class="this-font text-capitalize">{{title}}</h2>
        <h3 v-else-if="size === 'h3'" class="this-font text-capitalize">{{title}}</h3>
        <h4 v-else-if="size === 'h4'" class="this-font text-capitalize">{{title}}</h4>
        <h5 v-else-if="size === 'h5'" class="this-font text-capitalize">{{title}}</h5>
        <h6 v-else-if="size === 'h6'" class="this-font text-capitalize">{{title}}</h6>
        <p v-else-if="size.includes('display')" class="this-font text-capitalize" :class="size">{{title}}</p>

        <span class="border-bottom w-100 d-block"></span>
    </span>
</template>