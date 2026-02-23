<%@ Page Language="VB" AutoEventWireup="false" EnableEventValidation="false" CodeFile="~/COG/COGPageLoader/COGPageLoader.vb" Inherits="COGPageLoader" %>

<!doctype html>
<!--[if lt IE 7 ]><html class="ie ie6 no-js" lang="en"><![endif]-->
<!--[if IE 7 ]><html class="ie ie7 no-js" lang="en"><![endif]-->
<!--[if IE 8 ]><html class="ie ie8 no-js" lang="en"><![endif]-->
<!--[if IE 9 ]><html class="ie ie9 no-js" lang="en"><![endif]-->
<!--[if (gte IE 10)|!(IE)]><!--><html lang="en" class="no-js"><!--<![endif]-->
<head runat="server">
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <title>#pagetitle#</title>
  <meta name="description" content="#pagedescription#">
  <meta name="author" content="Bluesky Interactive">
  <meta name="robots" content="index,follow,noodp,noydir">
  <meta charset="utf-8">
  <asp:PlaceHolder runat="server"> 
    <COG:SEOCanonical runat="server" />
    <!--#include file="/inc/head/head.aspx" -->
  </asp:PlaceHolder>

  <script>
    window.dataLayer.push({
      'pageType': 'Privacy Legal' 
    });

    window.bsk = {pageType: 'Privacy Legal'}
  </script>
</head>
<body class="page">
  <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <!--#include file="/inc/components/header.aspx" -->
        
    <main class="main mb-5" id="main">        
            
      <div class="container"> 
        <div class="row">
          <div class="col">
          
            <h1>Website Privacy and Legal Information</h1>
            <p><%=Website_Name.Text %> has made every effort to ensure the accuracy of the information contained in this site.</p>
            
            <p>Whilst every effort is made to produce up to date products and specifications, 
            this site should not be regarded as an infallible guide to our vehicles 
            products and services, nor does it constitute an offer for the sale of 
            any particular vehicle. </p>

            <h2>Copyright</h2>
            <p>All rights, including copyright and database right, in the website and 
            its contents, are owned by or licensed to <%=Website_Name.Text %>, or otherwise used 
            by <%=Website_Name.Text %> as permitted by applicable law or the copyright holder. 
            You may not copy, reproduce, republish, download, post, broadcast or transmit 
            any text, images, graphic, logo, button, icon, image and their selection 
            and arrangement thereof, and any underlying source code and software, 
            for any commercial or public purpose without prior written permission 
            from <%=Website_Name.Text %> or the copyright holder.</p>
            <p>You may not adapt, alter or create any of the material or information 
            in this site or use it for any other purpose other than for your personal 
            non-commercial use. You agree to use this site only for lawful purposes.</p>
            <p><%=Website_Name.Text %> reserves the right to use for its own purposes any material 
            submitted to the site, including text and images, either on the site or 
            in any other form, including for publicity purposes. <%=Website_Name.Text %> reserves 
            the right to monitor submissions to the site and to edit or reject any 
            submissions.</p>
            
            <h2>Disclaimer</h2>
            <p>We try to ensure that information on our site is accurate, complete and 
            up-to-date. In using this site, however, you agree to be bound by the 
            Terms &amp; Conditions, which take effect on the date when you first use 
            the site.</p>
            <p>Without prejudice to your statutory rights, the site and all information, 
            text, names, images, pictures, logos, links and icons and other materials 
            (without limitation) are provided 'AS IS' and on an 'IS AVAILABLE' basis 
            without representation warranty or endorsement, express or implied. In 
            particular, we do not warrant or represent the accuracy or completeness 
            of information provided on this site nor do we guarantee that use of this 
            site will be uninterrupted or error-free, or that the site and its servers 
            are free of computer viruses or bugs. </p>
            <p>In no event will <%=Website_Name.Text %> be liable to any person for any damage or 
            loss that may arise from the use of any information contained in our site 
            or products displayed on our site, including, without limitation, indirect 
            or consequential damages, or any damages whatsoever arising from use or 
            loss of use, data, or profits, whether in action of contract, negligence 
            or other tortious action, arising out of or in connection with the use 
            of the site.</p>
            <p>Notwithstanding anything else in these Terms &amp; Conditions, we will 
            not be liable for claims relating to the functionality or availability 
            of this site.</p>

            <h2>Trademarks</h2>
            <p>All names, images, logos identifying <%=Website_Name.Text %> are proprietary marks 
            of <%=Website_Name.Text %>. All third party brand, product, service and company names 
            contained on this site are the trademarks, service marks and trade names 
            of their respective holders. <%=Website_Name.Text %> does not give permission for 
            their use by any person other than the holders. Any such use may constitute 
            an infringement of the holders' rights.</p>                

            <h2>External links</h2>
            <p><%=Website_Name.Text %> does not represent, warrant, endorse or hold responsibility
            over any external sites that may be linked to and from this site. Any                        
            external site that you visit by clicking through a link on this site
            is  outside the control of <%=Website_Name.Text %> and you visit entirely at your
            own 
            risk.</p>
            
            <h2>Software disclaimer</h2>
            <p>The software downloads from this site have been thoroughly scanned and 
            tested at all stages of production, but - as with all new software - we 
            still recommend that you run a virus checker before use. We also recommend 
            that you have an up-to-date backup of your hard disk before using the 
            software. <%=Website_Name.Text %> cannot accept responsibility for any disruption, 
            damage and/or loss of data on your data or computer system that may occur 
            while using the software. Consult your network administrator before installing 
            any software on a networked computer.</p>                

            <h2>Cookies</h2>
            <p>This web site uses cookies in a number of ways which are as follows:</p>
            <p><strong>Aggregated Site Usage Statistics</strong></p>
            <p>Cookies may be placed on your computer, phone or other Internet device to provide us with aggregated data of the usage of this site and the mediums which are driving traffic to the site. The data gathered by these is aggregated and therefore your individual usage of this site cannot be attributed to you.</p>
            <p><strong>Essential Site Features</strong></p>
            <p>Cookies may be placed upon your computer, phone or other Internet device in order to provide essential site features such as allowing you to compare different cars in stock and complete enquiry forms quickly.</p>
            <p><strong>Complimentary Site Features</strong></p>
            <p>The site may also use Cookies for certain complimentary purposes such as showing you the car that you last looked at on the home page. All these functions are designed to improve your experience of using the site.
            If you don't want this site to place Cookies on your device you can disable these using your Internet Browser settings.</p>
            
            <h2>Jurisdiction</h2>
            <p>These Terms &amp; Conditions shall be governed by and construed in accordance 
            with the laws of England and Wales. Disputes arising here shall be exclusively 
            subject to the jurisdiction of the courts of England and Wales.</p>
            <p>If any of these Terms should be determined to be illegal, invalid or 
            otherwise unenforceable by reason of the laws of any state or country 
            in which these Terms are intended to be effective, it shall be severed 
            and deleted from this clause. All other Terms of Use and Terms &amp; Conditions 
            shall remain in full force and continue to be binding and enforceable.</p>
            
            <p><%=Website_Name.Text %> reserves the right to change any of its terms and conditions 
            at any time by posting changes online.</p>
            <p>If you do not accept these Terms in full, you must stop using this website 
            immediately.</p>    
          
        </div><!-- Col End -->
      </div><!-- Row End -->
    </div><!-- Container End -->
      
  </main>
        
  <!--#include file="/inc/components/footer.aspx" -->

  </form>
  <!--#include file="/inc/js/js-foot.aspx" -->
</body>
</html>
