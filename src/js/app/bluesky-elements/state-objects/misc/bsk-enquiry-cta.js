export const bskEnquiryCta = {
    btnText: null,
    pageTags: null,
    pageInterest: null,
    href: '#',
    init(el) {
        const params = new URLSearchParams();
        
        if (this.pageInterest) {
            params.append('Interest', this.pageInterest);
        }
        
        if (this.pageTags) {
            const enquiryType = this.getEnquiryType(this.pageTags);
            if (enquiryType) {
                params.append('Enquiry_Type', enquiryType);
            }
        }
        
        const queryString = params.toString();
        this.href = queryString ? `${this.href}?${queryString}` : this.href;
    },
    getEnquiryType(tags) {
        const match = tags.toLowerCase().match(/enquirytype:([^,]+)/);
        return match?.[1] ?? "";
    }
};
