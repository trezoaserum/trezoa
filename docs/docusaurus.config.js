module.exports = {
    title: "Trezoa Docs",
    tagline:
    "Trezoa is an open source trezoa implementing a new, high-performance, permissionless blockchain.",
    url: "https://docs.trezoa.com",
    baseUrl: "/",
    favicon: "img/favicon.ico",
    organizationName: "trezoa-team", // Usually your GitHub org/user name.
	projectName: "trezoa", // Usually your repo name.
	onBrokenLinks: 'throw',
    themeConfig: {
	navbar: {
	    logo: {
		alt: "Trezoa Logo",
		src: "img/logo-horizontal.svg",
		srcDark: "img/logo-horizontal-dark.svg",
	    },
	    items: [
		{
		    href: "https://tpl.trezoa.com",
		    label: "Program Library »",
		    position: "left",
		},
		{
		    to: "developing/programming-model/overview",
		    label: "Develop",
		    position: "left",
		},
		{
		    to: "running-validator",
		    label: "Validate",
		    position: "left",
		},
		{
		    to: "integrations/exchange",
		    label: "Integrate",
		    position: "left",
		},
		{
		    to: "cluster/overview",
		    label: "Learn",
		    position: "left",
		},
		{
		    href: "https://discordapp.com/invite/pquxPsq",
		    label: "Chat",
		    position: "right",
		},
		{
		    href: "https://github.com/trezoa-team/trezoa",
		    label: "GitHub",
		    position: "right",
		},
	    ],
	},
	algolia: {
	    // This API key is "search-only" and safe to be published
	    apiKey: "d58e0d68c875346d52645d68b13f3ac0",
	    indexName: "trezoa",
	},
	footer: {
	    style: "dark",
	    links: [
		{
		    title: "Docs",
		    items: [
			{
			    label: "Introduction",
			    to: "introduction",
			},
			{
			    label: "Tour de TRZ",
			    to: "tour-de-trz",
			},
		    ],
		},
		{
		    title: "Community",
		    items: [
			{
			    label: "Discord",
			    href: "https://discordapp.com/invite/pquxPsq",
			},
			{
			    label: "Twitter",
			    href: "https://twitter.com/trezoa",
			},
			{
			    label: "Forums",
			    href: "https://forums.trezoa.com",
			},
		    ],
		},
		{
		    title: "More",
		    items: [
			{
			    label: "GitHub",
			    href: "https://github.com/trezoa-team/trezoa",
			},
		    ],
		},
	    ],
	    copyright: `Copyright © ${new Date().getFullYear()} TRZ Ledger Foundation`,
	},
    },
    presets: [
	[
	    "@docusaurus/preset-classic",
	    {
		docs: {
		    path: "src",
		    routeBasePath: "/",
		    sidebarPath: require.resolve("./sidebars.js"),
		},
		theme: {
		    customCss: require.resolve("./src/css/custom.css"),
		},
	    },
	],
    ],
};
