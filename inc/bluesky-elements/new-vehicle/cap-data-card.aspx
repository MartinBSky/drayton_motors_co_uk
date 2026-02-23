<template bsk-element="bsk-cap-data-card">
    <!-- CAP Data Card : START  -->
    <div class="card align-items-center justify-content-evenly bg-light" style="width: 10rem;height : 9rem;"
        @vue:mounted="init($el)">
        <span class="flex-c-col text-center">
            <i class="fa-solid fa-clouds h1 mb-2 text-muted"></i>
            <h5 class="card-title mb-0 h6">{{dataTitle}}</h5>
        </span>
        <h6 class="card-subtitle mb-0"><span class="h4" ref="subtitle">{{dataValue}}</span> <span>{{dataUnit}}</span>
        </h6>
    </div>
    <!-- CAP Data Card : END  -->
</template>