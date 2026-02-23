export const bskHeaderTopSocials = {
    facebook: null,
    twitter: null,
    linkedin: null,
    youtube: null,
    instagram: null,
    socials: [],
    init(el) {
        const socialsPropsKeys = [
            "facebook",
            "twitter",
            "linkedin",
            "youtube",
            "instagram",
        ];

        const arrOfSocialsObjs = Object.keys(this)
            .filter(
                (prop) => this[prop] !== null && socialsPropsKeys.includes(prop)
            )
            .map((prop) => {
                return {
                    name: prop,
                    link: this[prop],
                };
            });

        this.socials.splice(0, this.socials.length, ...arrOfSocialsObjs);
    },
};
