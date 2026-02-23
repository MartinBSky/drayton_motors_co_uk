<div id="DEVINFO">
    <input type="checkbox"
        name="InfoToggle"
        id="InfoToggle"
        style="display: none;">
    <label class="info-toggle"
        for="InfoToggle"><i class="fas fa-cog"></i></label>
    <div class="devInfoScreen">
        <div class="row">
            <p class="mb-0 col-6">BS BP: </p>
            <div class="fw-bold col-6">
                <span class="d-inline-block d-md-none ">
                    SM
                </span>
                <span class="d-none d-md-inline-block d-lg-none">
                    MD
                </span>
                <span class="d-none d-lg-inline-block d-xl-none">
                    LG
                </span>
                <span class="d-none d-xl-inline-block d-xxl-none">
                    XL
                </span>
                <span class="d-none d-xxl-inline-block d-3xl-none">
                    XXL
                </span>
                <span class="d-none d-3xl-inline-block">
                    XXXL
                </span>
            </div>
        </div>
        <div class="row">
            <p class="mb-0 col-6">Width: </p>
            <p class="mb-0 fw-bold col-6"
                id="CurrentWidth"></p>
        </div>
        <div class="row">
            <p class="mb-0 col-6">Height: </p>
            <p class="mb-0 fw-bold col-6"
                id="CurrentHeight"></p>
        </div>
        <div>
            <!-- Don't Touch Segment 0-->
            <select name=""
                id="parasolSegmentSelector">
                <option value="-1">Default</option>
                <option value="0">Segment 0</option>
                <option value="111">Segment 111</option>
                <option value="222">Segment 222</option>
                <option value="333">Segment 333</option>
                <option value="444">Segment 444</option>
            </select>
        </div>
    </div>
</div>
<script>
    function updateDevInfo() {
        document.getElementById("CurrentWidth").innerHTML = window.innerWidth + "px";
        document.getElementById("CurrentHeight").innerHTML = window.innerHeight + "px";
    }

    window.addEventListener("resize", updateDevInfo);
    updateDevInfo();

    document.getElementById("InfoToggle").addEventListener("click", function () {
        if (this.checked) {
            localStorage.setItem("devInfoOpen", "true");
        } else {
            localStorage.setItem("devInfoOpen", "false");
        }
    });

    if (localStorage.getItem("devInfoOpen") == "true") {
        document.getElementById("InfoToggle").checked = true;
    } else {
        document.getElementById("InfoToggle").checked = false;
    }

    let url = new URL(window.location.href);
    let search_params = url.searchParams;

    document.getElementById("parasolSegmentSelector").addEventListener("change", function () {
        if (this.value == "-1") {
            search_params.delete("parasolSegments");
        } else {
            search_params.set("parasolSegments", this.value);
        }
        url.search = search_params.toString();
        let new_url = url.toString();
        window.location.href = new_url;
    });

    let parasolSegments = search_params.get("parasolSegments");

    if (parasolSegments != null) {
        document.getElementById("parasolSegmentSelector").value = parasolSegments;
    }

    window.addEventListener("beforeunload", function () {
        localStorage.setItem("parasolSegmentSelector", document.getElementById("parasolSegmentSelector").value);
    });

    let parasolSegmentSelector = localStorage.getItem("parasolSegmentSelector");

    if (parasolSegmentSelector > -1 && !search_params.get("parasolSegments")) {
        if(parasolSegmentSelector != null) {
            search_params.set("parasolSegments", parasolSegmentSelector);
            url.search = search_params.toString();
            let new_url = url.toString();
            window.location.href = new_url;
        }
    }
</script>
<style>
    #DEVINFO .info-toggle {
        position: fixed;
        bottom: 20px;
        left: 10px;
        background-color: rgba(0, 0, 0, 0.7);
        z-index: 9999;
        border-radius: 50%;
        color: white;
        height: 50px;
        width: 50px;
        display: flex;
        justify-content: center;
        align-items: center;
        border: 2px solid white;
        backdrop-filter: blur(20px);
        cursor: pointer;
        transition: .3s ease;
        z-index: 10001;
        scale: .8;
        transition-timing-function: cubic-bezier(.38, -1.36, .98, 1.75);
    }

    #DEVINFO .info-toggle:hover {
        background-color: rgba(0, 0, 0, 0.8);
        scale: 1;
    }

    #DEVINFO .devInfoScreen {
        border-radius: 10px;
        position: fixed;
        bottom: 80px;
        left: 10px;
        background-color: rgba(0, 0, 0, 0.7);
        z-index: 9998;
        color: white;
        backdrop-filter: blur(20px);
        padding: 1rem;
        transition: .3s ease;
        transform-origin: left;
        border: 2px solid white;
        clip-path: polygon(0 0, 0 1%, 0 100%, 0% 100%);
        transition-timing-function: cubic-bezier(.38, -1.36, .98, 1.75);
        z-index: 10001;
    }

    #DEVINFO input:checked~.devInfoScreen {
        clip-path: polygon(0 0, 100% 0, 100% 100%, 0% 100%);
    }

    #DEVINFO input:checked~.info-toggle {
        transform: rotate(180deg);
        scale: 1;
    }

    #parasolSegmentSelector {
        background-color: transparent;
        color: white;
        border: 2px solid white;
        border-radius: 5px;
        padding: 5px;
        margin-top: 10px;
        width: 100%;
    }

    #parasolSegmentSelector option {
        background-color: rgba(0, 0, 0, 0.7);
        color: white;
    }
</style>