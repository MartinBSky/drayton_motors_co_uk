  <section class="container-xxl" id="typography" class="bg-white">
    <h2>Typography</h2>

    <div class="row">
      <div class="col-12 col-md-6 pe-4">




        <p class="mt-4">Body copy : <strong>Lorem, ipsum dolor</strong> sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi <a href="#">text link</a> repellendus error hic accusamus itaque veniam eveniet, quae explicabo placeat. Cum adipisci iste minima corporis?</p>
        <p class="mt-4">
            <small>Small text: Lorem, ipsum dolor sit amet consectetur adipisicing elit. Ipsum libero ipsam dolores perferendis animi commodi repellendus error hic accusamus itaque veniam eveniet</small>
        </p>
      </div>
      <div class="col-12 col-md-6">
        <p class="display-1 this-font">Display 1</p>
        <span class="border-bottom w-100 d-block"></span>
        <p class="display-2 this-font">Display 2</p>
        <span class="border-bottom w-100 d-block"></span>
        <p class="display-3 this-font">Display 3</p>
        <span class="border-bottom w-100 d-block"></span>
        <p class="display-4 this-font mb-4">Display 4</p>
        <span class="border-bottom w-100 d-block"></span>
        <p class="display-5 this-font mb-4">Display 5</p>
        <span class="border-bottom w-100 d-block"></span>
        <p class="display-6 this-font mb-4">Display 6</p>
        <span class="border-bottom w-100 d-block"></span>

      </div>
    </div>
  </section>

  <script>
    $( document ).ready(function() {

      $( ".this-font" ).each(function() {
        const fontSize = $(this).css('font-size');
        const fontSizeRem = parseFloat(fontSize) * 0.0625;
        const marginBottom = $(this).css('margin-bottom');
        const marginBottomRRem = parseFloat(marginBottom) * 0.0625;
        const str = /*html*/`
          <span class='this-font-details fw-normal float-end opacity-50 d-flex flex-column justify-content-end gap-1' style="font-size : 12px;">
            <span>font size : ${fontSizeRem}rem / ${fontSize}</span>
            <span>margin bottom : ${marginBottomRRem}rem /${marginBottom}</span>
          </span>`
        $(this).append(str)

      });
    });
    </script>