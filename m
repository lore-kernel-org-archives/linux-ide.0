Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108530;
	b=Glvf6pHKgaNsAR5sxlaiU9bHKliPbfFz/WX0xeje2vGkdiON4QVqIpqb1O2pwUk8KWT0
	 SFudfFCtWorRHcmrSZ8nO4H8cNAy7sKAKdY065RNoryo/naV4kNzgpDjG/pz6GuoX6zUG
	 KB1NVbxYBzJlSg6+EiTKn6ZqqY5xajwDb7DI1A2QO55KrQwhNdgibnnMB2K6Ey6xmuel2
	 9dH4hrrrOBsy9W+TSo2Jo8Zb4ds2Wo+Ln5udzKCqOTYBwjuGSBubxbh2fCQ7Mt9/Otysu
	 B0FHDgC3/2yIdpZDvSn+Nz0Hl5QNHzk06iZIt5vbscGSb6zokcYX30RQpHQOPVOCpAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108530;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TgBFQe9S+v8cm2I64SB7KOnQiiKpXSI0TaStSNRt/l0=;
	b=H8WziT7mNhgVSgEl4EH+6qqq+fEXOEM0TVNEMLAtUCnlwBLdMfk5mptBL5Ih9edBCvt2
	 19aY6BJg3Ukfw4fDX360NBIZhdNkxfZ+idmCO/z5cecyM9nnHF3RKZpI/mCEeNn1zEZJO
	 1fjN514EmcpM78kcL9CWKgSycwVTiU2OCPwRDUVD2K/VCiaF5LuO3OAg7IR5H6fZnUiGe
	 J1wHM6xVCFAPbDT5mCcX6IKlfafvBQZxtZmg9i25y7Q9O6UfsQVlMzHGlM9pelBqq/c5a
	 7PUc9Pl3J2Q81sifoF0gE2gFZp2DW4Nfr7qvQ+X8GrhmoqOifpoXDT9FvK+BegE2hNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jacFRBTq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.21
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010021.outbound.protection.outlook.com [52.101.84.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978E9606A327
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 07:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=jacFRBTq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MIqSb+kYH3jIa0UvJIKBkc41ZYjPxXRi/5bHWTQC4QgSkh65ataCfC68GvEvG4Y6mko2YuMip+ITLkM/Cq8Y/RLYvxPPSI+JkiJohgUHNHpY6mAAx4I42paZy/m+5IAGbMvRRcodPAyFcDOJF4JgIZS9FXQ3wXFdL5m55CvIpVK7wqcfHi0l783AMveadomkJ937jOPD0xnl45QrvvnN0Jr7yr3dKJGccaLu+berKizSLpL6ORXQzSJYLVazt5tPEIIAhjgrwUpNMPNdKxvcrQnJKuIA6zXag3hgoBWWqDVhJg1a0OgQdGs0INKLqQ9fzwpEOWOKjaKjjJsky2jFkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgBFQe9S+v8cm2I64SB7KOnQiiKpXSI0TaStSNRt/l0=;
 b=fXML6ytMfSwPgaOHx+6P6cm4mvytzPboytursSArHL6Umoc3pQCOAFoPsreQzKFhc8Fw9XtoH4FLbeLJX8b4gKE0TdcS7JIP/OtQm6HUsyi0gjJA1pOXBUYuEPrMXebd/BRNmOiGtn4RB0bVeuk5Js/6WN+bKMu1A2D3j4GyjhtSZxiMZdTvwvu8Q4m1c5tRCsEWCkBXbuWsSQz5iekoUiOS5GSrfpWpCOL9LhM2HESoJISe/i1HOr8OqD/pj8IfhIofxapU+TrWaDYzR+Q1V9eWBuOmHiKUHbav0w+KXKkWg9YByhanT3Of9AdV/P60Z9uKBhewTbLXYb174lmHvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TgBFQe9S+v8cm2I64SB7KOnQiiKpXSI0TaStSNRt/l0=;
 b=jacFRBTqFXdl1/5pfql7vM0lhaC16tSk17wNrGei5/XIqza1Sfm/mgUIneIe3H1nNr3cAs8/GS3C/8cjbGqzi1eb0PoYXGPiVJLP/TwqY/4nCC4j4D3XOtjs3VlAw1kbQVfbewTre+rozY4Z5/DeRZRQggRavmkpBf0iwFs5HvY9iuwEUcbEG6oy7NsiyiJrDTqhCY1JyEfXH2t7DQRWmpKRoiClImXGRPFaxxltUug2PUZ6YA8CgFpCsuBNWi2kKj3ll1068BD0zRhupaYl2/P2ytrT1Ubxnu8/cm9RgMWBXm7LvGwlRSSf+rU1UG2zWheTQJQNcb2jxeC0GJqE5w==
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 (2603:10a6:150:30c::14) by MA6PR04MB069270.eurprd04.prod.outlook.com
 (2603:10a6:250:57::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:02:06 +0000
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe]) by GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 07:02:06 +0000
From: Hongxing Zhu <hongxing.zhu@nxp.com>
To: Niklas Cassel <cassel@kernel.org>, Frank Li <frank.li@nxp.com>, Vladimir
 Oltean <vladimir.oltean@nxp.com>
CC: Damien Le Moal <dlemoal@kernel.org>, "linux-ide@vger.kernel.org"
	<linux-ide@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>
Subject: RE: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Thread-Topic: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Thread-Index: AQHdgLwy+WPBEA8bDEWQREKNvCQ9t7dHwg+Q
Date: Tue, 1 Dec 2026 07:02:06 +0000
Message-ID:
 <GV2PR04MB1201951A2671E277C885BA5EF8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
 <20261130063607.294823-9-inochiama@gmail.com>
 <173fe224-6ec9-4f40-b63c-b2d88887901f@kernel.org>
 <aw0oMxRItHlSB_Da@inochi.infowork> <aw1a76ZPBh5EA8N2@ryzen>
In-Reply-To: <aw1a76ZPBh5EA8N2@ryzen>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: GV2PR04MB12019:EE_|MA6PR04MB069270:EE_
x-ms-office365-filtering-correlation-id: 8946b5cf-0a55-4294-8a9a-08df4f7902b1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|38070700021|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026130827099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|261021130227099003|261022075727099003|261022105027099003|261022115727099003|261022113327099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 Qas6uQTCA9Hcq99uBVypTuzhW6b3HwOx2mtusu3CmKToEklWsKwXISR9e1VaWteQfNWwKFdK/Rw80fkIk7PIii80nM8oZdd92bGUFzkFNMIbLxmToVR84PxbYukh/Wqc5wS0NR5yJTbXs9ahC4RUGGLnJyBGfnbgYRpJIdKh2UxeMS3omwJSVy7iSeKCGq7sHOH4CcLRO4K6ihqna8O3m6QYWLpD3FDY8SEtsRru83iv2eLCRTYbjmmqFKep3liWh3ff8jPVexhxt9v+edfrPE2fJjziKpUKC1EaE0NGFM3djtULrV7TrcVnITBH95slIwyrCXI9gjbqW7SiR77olzq+RrGpKNiTp68D3fFlyIHHtVQwOCO5rhiqVcmCQrZVNdmNJ/9hVKIpesubn8MTm/lHbYP/3LRakd1DnOw0RFTJBPhuGM/WhSEfLAuiKnOMFMPZ8T06N0zR8LqFowMIS50LTvBjVhP+5igyptHRRcKLzJgF6A0s4/TLtz+J3P3SvBPTF2HZ4jKkQ7Oz2S5L4bcFYr+A32HL+rPA/WKhS/hdtQWDLvXSSo/fzGye2TjxAUNEYaZE44g2ViCwH8o1EgfYTAjIRzDcxDPlTABM6+VuOVtqZ/eDiHwfDhoKP3zTKBx8ljapxnTP+xu97eut+Jrfu8nwv+JwjZugBxfYNZwyxMk6mGlUNM1riYOiUW4vgliSBZuubqhEzgSSJzD8Lsopye+TVuK+hx2faYyiDbQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12019.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026130827099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261021130227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261022113327099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?zu4vbjwV5E+I9gkmvvWGg4l3rGQJzhYRR7bCHkB6FSFoBDMJQq6jW62CSoel?=
 =?us-ascii?Q?eylMFUhiH+V4aimy0Z50DStpRv1ikOmEzm234dpJzx0snHjWbX7DAaHAgENC?=
 =?us-ascii?Q?omg2LZ17Y4yHSCYNjT2o8OLp7DqAGgWOJDvnZX4h9Ap5ahwP+Te+0ffBAdVQ?=
 =?us-ascii?Q?ahvx6oX0avoCGm2slRaVmOaVS0vyVC9dhJojxA2yjLhkPdyQ4EEXMkPL+8W9?=
 =?us-ascii?Q?N/MnTAETP0MwQ0eC9d2JMmOMCS4qZsK/hNDRWqkp1WpoQ/ai+X8vHcB+3w3E?=
 =?us-ascii?Q?4HnIVqbjVPyRe1FoOr+wmElgcqUOtILxwKI0PnusCTpvjZfBsibypktal4RM?=
 =?us-ascii?Q?zRGkN30Wak1sOzTVsaWntSvOkQpH1DPjwL8FRZm1WT/gGo36KNSibnhHlu5V?=
 =?us-ascii?Q?WQEMOdFMjSbx4b0dV62lwVdnUAC1VXSykMnju1WYDFY0YOzuDDiAS4JHKzCF?=
 =?us-ascii?Q?T/rZed6Fc6N5fxhxCztzK+p80WJqHso5VG78frvRdYF30oDYHJ0dTUcvEoir?=
 =?us-ascii?Q?VLLidWv1DQ00QS7mobXK6Lb0iWVAO8GbOGlHkAAWGq+4L1jGD/EfkS6lgSS6?=
 =?us-ascii?Q?jLeeO5WA4EzTUiUHTQwnZt+MXTih5xzo/1OleP9sHKZdBhSgsA65Uz+AZbM/?=
 =?us-ascii?Q?aF9nnyTWqSaNnDMd5Ns5pWXl04tIYiVY1XEPXkExQlvNWpzw1qbyTolfMzOn?=
 =?us-ascii?Q?lQyjmK/UQDS99zo0w4aWphs+2ltkCtRnc2bBOY1OiAJ4NNBkttIo6/+1nSES?=
 =?us-ascii?Q?A1+AUYB44SVOgXKU23F9MR+lsmtYfs/5eZ2D9sIiAQ9ZAlZTVgH0YJNEsbZ5?=
 =?us-ascii?Q?iLTZ57D9EntSE7VoGtzpfLOs81qTqeVRVV7ATJesU3ntrpf2/R6GuUJwF2Ks?=
 =?us-ascii?Q?kG/U4ndnsCuERuAqEa7jG0XQqBA7gl0m+AdFnbbkG0TMlPgTuK2sxiYt44u9?=
 =?us-ascii?Q?9xhfGfhw4s9JBjmTVk5KEA/5MIl8RBay/H09XpvInYDVU+Cpy9SO4ekvEpux?=
 =?us-ascii?Q?Sj9bG/Wwe44bZm/QZCZK5R0Ua3pp7ABbCwruVvjO7LwiMGn4eMeJugF5PAYZ?=
 =?us-ascii?Q?m1Sq45kfTIoll1LLzunP3bqNinCPa/UcG46IuSsDmqDZ2eVvzLV2D7kOuDC/?=
 =?us-ascii?Q?JyiJ9y5GGVAGTKwzNQjFTp/nGzWn1I+E+dfQmCEz31WPTgLSh2LNSh962ovB?=
 =?us-ascii?Q?lys6FgvI4hpK5v9sREYM8AuNTTQ740dwp05UlJMy8DbcHzblH46lcmZSVAKK?=
 =?us-ascii?Q?EVZGBt4Y8wBkHX0k4hxwMr/d6MruhQdgraBuZcC+NvQJaiYwj3MBuTQ7slFY?=
 =?us-ascii?Q?vsM9XpU+/bbgGCCxy7YvdtnX26Uk6Fc0F02LNKkqyrqltTjP+ixTH2ciWJSf?=
 =?us-ascii?Q?d6YUmgacH++MieXj9YEADUx6rvcRfRerocOH4QyNjEXrfkUlwp2eG0t0V2dV?=
 =?us-ascii?Q?LPsl/Wtpqn7jXSI4NA8CcSGo0o8ExHvbKD5ttz6N2XSYsYVN5+aktr4VWLYe?=
 =?us-ascii?Q?akACCP2hktr5xqsYmbFKZpb3Sw5Kyuv87wVEzwyeFhOd0YYQaKMga2nXnTVG?=
 =?us-ascii?Q?Kv2Cj4IT4LSnn38NayhImTeJAlqmELAuihzEb6EO3Yf4baW6rVuvIuA2OL/4?=
 =?us-ascii?Q?Dhi+vYj3D2GuGHMfpO6mF1YyKrw2zXzeqXVmt1zP6nbgq9xDqIfn2BeqxyRK?=
 =?us-ascii?Q?jB6N6aHYmtb9v8TCh8cOC2ys4nnykLtvPkulu8u+948pzTD4?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12019.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8946b5cf-0a55-4294-8a9a-08df4f7902b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:02:06.4607
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QXzm5p743lawIAcVg+pw+IWyoWz+M75VFLahXB9V1m2iURRjCb4pWdmNqvSR+YXmUcvt8wYnHk3F40wGEXMmLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB069270

> -----Original Message-----
> From: Niklas Cassel <cassel@kernel.org>
> Sent: Monday, November 30, 2026 7:16 PM
> To: Frank Li <frank.li@nxp.com>; Vladimir Oltean <vladimir.oltean@nxp.com=
>;
> Hongxing Zhu <hongxing.zhu@nxp.com>
> Cc: Damien Le Moal <dlemoal@kernel.org>; linux-ide@vger.kernel.org;
> imx@lists.linux.dev; Inochi Amaoto <inochiama@gmail.com>
> Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibrat=
ion
> PHYs
>=20
> On Mon, Nov 30, 2026 at 03:42:54PM +0800, Inochi Amaoto wrote:
> > On Mon, Nov 30, 2026 at 04:14:10PM +0900, Damien Le Moal wrote:
> > > On 11/30/26 15:36, Inochi Amaoto wrote:
> > > > Currently the i.MX8QM SATA PHY relies on the first two HSIO lanes
> > > > for shared impedance calibration. Store these calibration PHYs in
> > > > a bulk array and acquire them by name with devm_phy_bulk_get().
> > > > Then process it in the lane id order in the imx8_sata_enable().
> > > >
> > > > The document of this controller shows that the PHY will enter
> > > > calibration mode only after it is deasserted. And this deassert is
> > > > performed in the PHYs' power_on() callback. As the init() callback
> > > > only enabled the clocks of the calibration PHY. It should be safe
> > > > to use bulk api to init all the calibration PHYs
> > >
> > > "should be safe" ? Did you actually test this or are you assuming it
> > > is ok and works?
> > >
> >
> > I checked the document and assumed it is OK as the document has no
> > words on the requirement that the calibration PHYs should be init
> > fully one by one.
> >
> > In fact, I already said it is untested as I do not have a borad in the
> > cover letter.
>=20
> Hello NXP people,
>=20
> it would be nice if we could get a Tested-by from someone with HW.
Hi Niklas:
I run the tests on i.MX8QM MEK board based on v7.4-rc1 plus this patch-set.
Tested-by: Richard Zhu <hongxing.zhu@nxp.com> on i.MX8QM MEK with v7.4-rc1

Best Regards
Richard Zhu>=20
>=20
> Kind regards,
> Niklas
