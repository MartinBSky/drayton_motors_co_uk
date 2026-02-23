window.autochart = window.autochart || [], window.autochart.methods = ['init', 'page', 'trackVehicleView', 'trackSearch', 'trackVisitIntent', 'tag', 'trackLead', 'trackLeadForm', 'trackVehicleAction', 'trackFinance', 'ready', 'trackLeadFormAspNet'], window.autochart.factory = function (a) { return function () { var b = Array.prototype.slice.call(arguments); return b.unshift(a), window.autochart.push(b), window.autochart } }; for (var i = 0; i < window.autochart.methods.length; i++) { var method = window.autochart.methods[i]; window.autochart[method] = window.autochart.factory(method) } window.autochart.load = function (a, b) { var c = document.createElement('script'); c.type = 'text/javascript', c.async = !0, c.src = 'https://az578655.vo.msecnd.net/tracker/' + b + '/autochart.track.min.js'; var d = document.getElementsByTagName('script')[0]; d.parentNode.insertBefore(c, d), window.autochart.init(a) }, window.autochart.SDK_VERSION = '0.10.4', window.autochart.load(acTrackingKey, window.autochart.SDK_VERSION);

function acGetText(id) {
    return $('#' + id).val() || '';
}
function acGetSelect(id) {
    var val = $('#' + id + ' option:selected').text();
    if (val == '-1') {
        return null;
    }
    else {
        return val;
    }
}
