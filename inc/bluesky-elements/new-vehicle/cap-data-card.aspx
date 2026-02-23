<template bsk-element="bsk-cap-data-card">

    <div v-if="is == 'cardless'" class="d-flex align-items-center gap-2">
        <span v-if="faIcon">
            <i class="h5 mb-0 text-muted" :class="faIcon"></i>
        </span>
        <span v-else>
            <img :src="imgSrc" :alt="dataTitle" width="30px" height="30px">
        </span>
        <h5 class="card-title mb-0 h6">{{dataValue}} <span>{{dataUnit}}</span></h5>
    </div>

    <!-- CAP Data Card : START  -->
    <div v-else class="card align-items-center justify-content-evenly bg-light" style="width: 10rem;height : 9rem;"
        @vue:mounted="init($el)">
        <span class="flex-c-col text-center">
            <span v-if="faIcon" class="mb-2">
                <i class="h1 mb-0 text-muted" :class="faIcon"></i>
            </span>
            <span v-else class="mb-2">
                <img :src="imgSrc" :alt="dataTitle" width="40px" height="40px">
            </span>
            <h5 class="card-title mb-0 h6">{{dataTitle}}</h5>
        </span>
        <h6 class="card-subtitle mb-0"><span class="h6" ref="subtitle">{{dataValue}}</span> <span>{{dataUnit}}</span>
        </h6>
    </div>
    <!-- CAP Data Card : END  -->

</template>