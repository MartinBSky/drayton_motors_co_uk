<% ' Main head include used to include all common head assets ' %>

<meta
    name="viewport"
    content="width=device-width, initial-scale=1, user-scalable=yes" />

<!-- Favicons -->
<link
    rel="apple-touch-icon"
    href="/assets/img/favicons/apple-touch-icon.png"
    sizes="180x180" />
<link
    rel="icon"
    href="/assets/img/favicons/favicon-32-32.png"
    sizes="32x32"
    type="image/png" />
<link
    rel="icon"
    href="/assets/img/favicons/favicon-16-16.png"
    sizes="16x16"
    type="image/png" />
<link rel="manifest" href="/assets/img/favicons/manifest.json" />
<link
    rel="mask-icon"
    href="/assets/img/favicons/safari-pinned-tab.svg"
    color="#2b6fad" />
<link rel="icon" href="/favicon.ico" />
<meta
    name="msapplication-config"
    content="/assets/img/favicons/browserconfig.xml" />
<meta name="theme-color" content="#2b6fad" />

<!-- DNS Prefetch -->
<link rel="dns-prefetch" href="https://ajax.googleapis.com/" />
<link rel="dns-prefetch" href="https://cdnjs.cloudflare.com/" />
<link rel="dns-prefetch" href="https://stackpath.bootstrapcdn.com/" />
<link rel="dns-prefetch" href="https://bluesky-cogstock.cdn.imgeng.in/" />

<!--#include file="/inc/js/js-head.aspx" -->

<!--#include file="/inc/css/css-head.aspx" -->

<!--#include file="/inc/head/webpack.aspx" -->

<!--#include file="/inc/tracking/tracking-head.aspx" -->

<% If Request.Url.AbsoluteUri.Contains("localhost") Or Request.Url.AbsoluteUri.Contains("cogplatform") Then %>
    <!--#include file="/inc/dev/info.aspx" -->
<% End If %>
