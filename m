Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108379;
	b=12oWxTMMm2sB+bFS5A50GnjUg8MqiwErpJ1dUGOpxMmtUeoHqIflNlG6pOtQZOsjskdk
	 I2tswtqbmoxiwJ2zoi14Wvh8nYzwhMt0lzhXuvnaBrGPJZkbsuUHhAfXw/ef8Zj0sFahp
	 G0wjIUSJU+mSxIFx4eCVywmFEH53xZqMg6WzEzsZHahku7cBqQ4yVOFN/miTkB8jZ1agg
	 XXgu4R8tk+V8j5BCEwD/jZQAAJhvs8uxELxAjgw7dgCrdBHNyP2gMIY7WmJb9MRM9/eZv
	 NWCnJnit5+sU+hANhVhZEBl9tCSa2pzgSO/s4NVkTDYTGRIlZ8JWnOT+n1zrNtH3U/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108379;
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
	bh=nQEFout95qb8s4RunC5RoaIJUUNOStE+ONpH8tWwCN8=;
	b=VAm46WINSDtmd5n8S07AuJ4yN4HGZR16OGW/qPmYPvsv6dYA8GOSxKBY65CHlsnehAfX
	 nIW4qaUQ7LCh5wGZqpcjYBU2xYzCVJpA+ujgZSGSrGO7Tjv+ujTNWAoCgW1T5CQwWL2HW
	 k3J9NI8SLpxGg+JGQY30xUdAhG0GPkXOG9AvmhA9LgT1y1Ahp8/fw6CX/e1+nAnQv0SHa
	 +hQTKXVWkZ2g4NPdjRtcukMXkWffeJEzqtM6trsZ9wOny4WuJ7o0Zuvvg+x18xG6Qd0tV
	 oFeCG/hxS2EhFC2ZOsazm72B3lqj2KkSnnlr2eaDno2H2ET+iFt8/iyWSo1QC/+QoWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=eVa+fOpm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.62
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011062.outbound.protection.outlook.com [52.101.65.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5543C606A325
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 06:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5543C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=eVa+fOpm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EJnB7Nb1VpqRpfFygCuRINZtD9eMi287hbwuxMFAujF0nGQlDtsb/bJYnCgcJDEvYEm2YOra1Akno9lnJpwvNrz1sE5qDV1KAgxw1zX+KjKV7jKXwdnlMaIW1u+oJWuFxzpt3J+wdUWG7kfTJhyDtNt7oFRTF3BhHFljY0DJcFIogMc2g7kqygCOhIObWR6iWQRLqApRtGyTHsgMmLW0rsXPzx5inbNGiMgXFxWwnha9KuUA4Ed46jONOtvhX9vcSJ7hVgpffSoT0NGAxbanWnUW7o71NGbWHDz6/mrHavKb3dK3PfA0ZGj11ZhC9mMjnjcXPhTucLBhhvUtcxGWWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nQEFout95qb8s4RunC5RoaIJUUNOStE+ONpH8tWwCN8=;
 b=N19L0T4MTOm66bX+SKpozX0uv9/deyVFxBZkeo71pVg6PoC4dVV1BiYqZ6WjFAjdAWb8N71LhT4nozVTK7f7gLlxLq6rKYhFvZxhydhHfZJqbWTMeHnpVpvhaXiXi9Pvf3kLo5sTqWX19ucZjuF1a8xUl3N9QcrGXmiR9Q0mNvt2okY7+AmH5WOwzfXXU/mRG5ZZOej9YeCDYSlTBZVXMjh6Nrrzs/m/7o0a7kskhBbnTnc5ArddfoJa+I44+EMj2C7duSZj2SZuoqJj9FnyZ+d6qLCYqGvdIVoKbleirABN3ueNuZ7QGHXTez5tkHxcr0if2XLUdjRrb1vjvMg+3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nQEFout95qb8s4RunC5RoaIJUUNOStE+ONpH8tWwCN8=;
 b=eVa+fOpmKue8hgAA2rVJDmNsfWvAc9x7Tc00/JmgJqGIDvSGSxhltoVMcqvofZ9A4l5xYx+08oHKt6aO/u34g94xPIZhXppk9S4CU+FO8R9urPVEeixApl0a/bwpehCctrznt57PyqkRLCYedk3+/j7zcThoo7jtIHnkpK2W93M5HkkO6N0P4fJI5VK3Z+6zDuBdyV3qUob0vR/tzqh7g087Uh8TNklLhuIPwHcbqBEurtTMuY8CgrkXIMf1AKduRXdNRZBrr9C66sG4ivSro1loKQOVKOX447QSPF3TA5YyLHHh6LD5QmNThEsGVXFo3IAef4s631q28JZSMFLErA==
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 (2603:10a6:150:30c::14) by GV2PR04MB11141.eurprd04.prod.outlook.com
 (2603:10a6:150:27c::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 06:59:34 +0000
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe]) by GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:59:34 +0000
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
Thread-Index: AQHdgLwy+WPBEA8bDEWQREKNvCQ9t7dHtXBg
Date: Tue, 1 Dec 2026 06:59:34 +0000
Message-ID:
 <GV2PR04MB120195FFA3DF35833BA8EB1058C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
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
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-01T06:16:09.0000000Z;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: GV2PR04MB12019:EE_|GV2PR04MB11141:EE_
x-ms-office365-filtering-correlation-id: 92394aa4-f293-4c67-5670-08df4f78a7e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|23010399003|1800799024|366016|376014|261028144727099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|261022115727099003|261022075727099003|261022105027099003|261022113327099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|38070700021|4143699003|11063799006|56012099006|10067099003|22082099003|18002099003|6133799003;
x-microsoft-antispam-message-info:
 qvhgX5NiMPB4ylRgj0H8DAwpLD2R3ibfA3M6vIfR3dhfrxTK7YPHEPcZEocwn8Ufs0rzVE3ITa1MrNSwI+1iliOHpfimBlwQU999/Lr3GaGovo3a2uOIq9EM+3jY4XWONy6pe20tVhDJKX1XYIDdNj2TkYcuc4xyXat4b89nB2DQrEnFT1kwMIiuEym7gYU/FLlPu7B6DjIVC0bQyHr26JNwFMMvywUk62IjbXcIM3TCtDA8oExhfy79TQFwtxT2Ae4Pk/0lt0Dzdr1btuQDyYH8n/UxqM6FHZxlWB7EcOprgu9301SqS8u8cG0SZ18H/Hj5aRVKumEa2rT22kk6XMVbCqGIcCCewwQo7sFbS+KTzc5oJUc75UycwKgz8aJjcDQ0JujSzoAtKk4OnKpjmcpOJflDcQdOA5+z0nT1k6x2prHHGttqhtyc26abmuvWCVh2xsoIp/zb7kNgvEqDPzUv9wJvY3+LBLwL3c2QIcST4giYCXcag6kdOxMEFoldehsjvpG+6i9Pcw+qYXAN85EzgWF46JGaRFSCDj8bDF+Cjh9+Ro4ISTPADdXH+dl57irC7MohZdA7+V+5btYh30odIiMMbsdIXfru0//kHesoQl24J+KvY+udR/NFENaihtW1EcJ8ELl3EsiSQYzxWZSNzogigQDm3pIxH0XYWD8Y7ouQGSbbgqSmY3E8IjaKg3TGIGywkQWfPiQRFl3+U1pxtmOG1I6Fm4rACh58/LQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12019.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(1800799024)(366016)(376014)(261028144727099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(38070700021)(4143699003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b3dmNmVENnJyS2ZmbFlHV2lrVGNxM3g4TGdVcjczaFZmVi8yZWtoeWVDYTho?=
 =?utf-8?B?UTFxNXF5VmNEMnVLVTc1YWo1dE53anBJV09MdForV015dHdyeWRiN0FSK1Zo?=
 =?utf-8?B?MDJXalNGOW0ya3UxTTVKNkhKM1A5MlNLL0lQWEpmbjE1RkF1c1F0NmZLbUlW?=
 =?utf-8?B?RUtKazBpcEZOL05JUGVqSWlpRUtYM3grYXRkRzFtc3pBQ29yU2wyOENta0x5?=
 =?utf-8?B?TGtzSGllWEtHRnZyNkdpMXlJNjRWUDJDRDk0NmQ2SzVXZ0N3UzVoTmJUTmU2?=
 =?utf-8?B?TGVOQXZMQzU5YVNTa2NSWHI3L2FlRUhiV0FRamc0SDNqVlVmVFFwT2NRS1U1?=
 =?utf-8?B?aDJnM0NNZUhvUGhJc2NWclRiazNwdmx4b0lEalNEVHV5QVdmR2tmVjFmcnNX?=
 =?utf-8?B?NWYvbEdYd3RyK3V0WDJjVTVlK3dwMXQrY0xQVTNGN3F6SjZnY0hudnVtVWJD?=
 =?utf-8?B?RXBYUkZqcnVraGN3eDR1Wk5xWVNBMHJ5ZTVubWloZUFFY04vdHFOWFBONWsy?=
 =?utf-8?B?TEg2VW9LQkFQN0VsTEVES0FaRjFrWUxpQkFZOEFvSHMybVJoa0ZyQU5ZYWd3?=
 =?utf-8?B?cVBsRFE2MzQwTDhxRFJ2WmxrRURDN2pVRWREaWx2MFQ3VGNoL05GaXNRUjdS?=
 =?utf-8?B?Zmc3eCtHT25sQ01DckNnWDc5OTRReTVnOVBKOUt0S2d1VktNNzYyaTE4T2s5?=
 =?utf-8?B?YmNsUUptYUFRU1AyVnVKdmRmSXRnNVVOL0FBQVhZV0NjM2VsYzhJN1RCTyt6?=
 =?utf-8?B?U203ZDBENjdzaCtjdVdvYm1GQXhWTjA1SThjZUwxTTdUdHF0OEVYQjJHR1R2?=
 =?utf-8?B?eTVhclRZMWUveGdnTmE3N0JmV0I1U0YxbEducmk2aFFjR3o4SmRFSm13YVJw?=
 =?utf-8?B?SnRnRTVTb2NPdVdGdWJNeVhhRFdiL0x4MC82cnBjMStJZDdYUHc4ZUtweDhQ?=
 =?utf-8?B?czJMNm5oVGRWV0dlL1B0MERyVDFLQXBicW9saVZhNm9lUFVkcHRqNzB1dm5y?=
 =?utf-8?B?VzhqOENTTWNMRUU3dWdFbnUzK2hWNUFVNHYxVG1LYmVPYldYNTB6c2d3MWhO?=
 =?utf-8?B?Z1V5L1Juc09SRi9TemxDMkxqSjZOb2Q2OG80dUw2UkdYMVVleHVtMEdUT3hB?=
 =?utf-8?B?bWl3WDg3bVpUZkVnUThERUY3WlpIVlIzRW1La2xRR2c2dlA5SmZhZ2pSMlpj?=
 =?utf-8?B?bFhFUFdHMURZZFlTSEVKZk1EblJiRmw0QzBEellnWXhZbmV1QXBiUHlrQ05x?=
 =?utf-8?B?ME5vaE1vNmtIMjZhT0VwV1FYeFlQMnYrcHI1YTkrNkJuUFA0MkJES2VRditw?=
 =?utf-8?B?UVU0Ulg5OWNnUHlyd080NnE3ZGFwQmpEMVh5cnVBcTcxNTl6SEplQWlub3JR?=
 =?utf-8?B?RXkyczM5Z1pjVkh6d2N3dGpNb25mTFg1dWQ1RVJrNFU4bTBIVlpWREtOMUVO?=
 =?utf-8?B?aHZyaHZoejNIS3Vta0JtWDRqamFCd04wRnBEdnREUVpTbHpCVHV3dHB5N2dL?=
 =?utf-8?B?bFFQWDhYOXRsbGpyUi9tZ3pxRlQ5c1NSdVV2SHAxRFl1ZEg5TE9qV2ljakxS?=
 =?utf-8?B?Z1o0MnQyc3AwaDAyTlZBUXRsd2I0cnFTTGFXcy9JV2VNVU84aFdJR1pZZlF1?=
 =?utf-8?B?LzhLbUI1aWdUTWNORDFDTkYzY0c4ekNPUUg2b3NrT20rbkVJOEg3Qkl3MjN0?=
 =?utf-8?B?cVcvczJGaXpmZlNuaWx5aTNoS2ZzemhQVHZMSDJka05xY3JnV0VYVlc4NXFl?=
 =?utf-8?B?SjJVLzl0d3JSbTYxUkJnMGhScnRib2RwcTZvbnF3Q3Q3VFdEbytUZVNISGRF?=
 =?utf-8?B?RmI0ZW5mUkp5dHYvOGZiS3FoZmZVMTRmU05MQ3pzbmw0R2Uvd2VVdERNUjBq?=
 =?utf-8?B?NGtRMXlXbitzY2lENVI4b1pjcyt3SWdWQjBFaUxDQ21DMVBrRVhjZHpIQTA5?=
 =?utf-8?B?dlNiRmJNSktSaDkvemY4MUVLVGp5OHd5Qk4ralNFZGpDTjVpb01JVThJTmsr?=
 =?utf-8?B?QnN3YUllR1lpblozcWpkVEpoYnc2WTFEMGx3eVNna0dMaGVTeGhpNTdkc0gz?=
 =?utf-8?B?ZHVFYVRiYzBoWjA4UXVTSHo4SEZtSVVHQzhHUjFvZlVNcno4SXlRaXFwTmhU?=
 =?utf-8?B?Q1Z1azlDTWdwRTY1N2swTXkra3EwNXVRYiswTkNtc2FNR0FEOXE1K3Rpcktx?=
 =?utf-8?B?NDZ0VldpUW9SVFhMdDJsMEZEUGp2WTNLS1BjcFFrMGZYTGtDZWZVS2lueG9m?=
 =?utf-8?B?Y1YrOXY5RW9uNUNXRlJ1WnlKVUNiQ3U5TlY3TldIbHZBQ0RnM1ZaaDRBTUZs?=
 =?utf-8?Q?5HpVhCYmo+GJZl6M2a?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 92394aa4-f293-4c67-5670-08df4f78a7e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 06:59:34.1023
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: mRLTVmwflkNgBOrPj/s+hRWth81vfxrrWIe88tvPAvbyTxVAsS8o1AJuoYVP7hEmH4BskDgwv79trwpFbyeDJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11141

DQpOWFAgQ29uZmlkZW50aWFsDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206
IE5pa2xhcyBDYXNzZWwgPGNhc3NlbEBrZXJuZWwub3JnPg0KPiBTZW50OiBNb25kYXksIE5vdmVt
YmVyIDMwLCAyMDI2IDc6MTYgUE0NCj4gVG86IEZyYW5rIExpIDxmcmFuay5saUBueHAuY29tPjsg
VmxhZGltaXIgT2x0ZWFuIDx2bGFkaW1pci5vbHRlYW5AbnhwLmNvbT47DQo+IEhvbmd4aW5nIFpo
dSA8aG9uZ3hpbmcuemh1QG54cC5jb20+DQo+IENjOiBEYW1pZW4gTGUgTW9hbCA8ZGxlbW9hbEBr
ZXJuZWwub3JnPjsgbGludXgtaWRlQHZnZXIua2VybmVsLm9yZzsNCj4gaW14QGxpc3RzLmxpbnV4
LmRldjsgSW5vY2hpIEFtYW90byA8aW5vY2hpYW1hQGdtYWlsLmNvbT4NCj4gU3ViamVjdDogUmU6
IFtQQVRDSCB2NiA4LzhdIGF0YTogYWhjaV9pbXg6IFVzZSBidWxrIFBIWSBBUElzIGZvciBjYWxp
YnJhdGlvbg0KPiBQSFlzDQo+DQo+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDAzOjQyOjU0UE0g
KzA4MDAsIElub2NoaSBBbWFvdG8gd3JvdGU6DQo+ID4gT24gTW9uLCBOb3YgMzAsIDIwMjYgYXQg
MDQ6MTQ6MTBQTSArMDkwMCwgRGFtaWVuIExlIE1vYWwgd3JvdGU6DQo+ID4gPiBPbiAxMS8zMC8y
NiAxNTozNiwgSW5vY2hpIEFtYW90byB3cm90ZToNCj4gPiA+ID4gQ3VycmVudGx5IHRoZSBpLk1Y
OFFNIFNBVEEgUEhZIHJlbGllcyBvbiB0aGUgZmlyc3QgdHdvIEhTSU8gbGFuZXMNCj4gPiA+ID4g
Zm9yIHNoYXJlZCBpbXBlZGFuY2UgY2FsaWJyYXRpb24uIFN0b3JlIHRoZXNlIGNhbGlicmF0aW9u
IFBIWXMgaW4NCj4gPiA+ID4gYSBidWxrIGFycmF5IGFuZCBhY3F1aXJlIHRoZW0gYnkgbmFtZSB3
aXRoIGRldm1fcGh5X2J1bGtfZ2V0KCkuDQo+ID4gPiA+IFRoZW4gcHJvY2VzcyBpdCBpbiB0aGUg
bGFuZSBpZCBvcmRlciBpbiB0aGUgaW14OF9zYXRhX2VuYWJsZSgpLg0KPiA+ID4gPg0KPiA+ID4g
PiBUaGUgZG9jdW1lbnQgb2YgdGhpcyBjb250cm9sbGVyIHNob3dzIHRoYXQgdGhlIFBIWSB3aWxs
IGVudGVyDQo+ID4gPiA+IGNhbGlicmF0aW9uIG1vZGUgb25seSBhZnRlciBpdCBpcyBkZWFzc2Vy
dGVkLiBBbmQgdGhpcyBkZWFzc2VydCBpcw0KPiA+ID4gPiBwZXJmb3JtZWQgaW4gdGhlIFBIWXMn
IHBvd2VyX29uKCkgY2FsbGJhY2suIEFzIHRoZSBpbml0KCkgY2FsbGJhY2sNCj4gPiA+ID4gb25s
eSBlbmFibGVkIHRoZSBjbG9ja3Mgb2YgdGhlIGNhbGlicmF0aW9uIFBIWS4gSXQgc2hvdWxkIGJl
IHNhZmUNCj4gPiA+ID4gdG8gdXNlIGJ1bGsgYXBpIHRvIGluaXQgYWxsIHRoZSBjYWxpYnJhdGlv
biBQSFlzDQo+ID4gPg0KPiA+ID4gInNob3VsZCBiZSBzYWZlIiA/IERpZCB5b3UgYWN0dWFsbHkg
dGVzdCB0aGlzIG9yIGFyZSB5b3UgYXNzdW1pbmcgaXQNCj4gPiA+IGlzIG9rIGFuZCB3b3Jrcz8N
Cj4gPiA+DQo+ID4NCj4gPiBJIGNoZWNrZWQgdGhlIGRvY3VtZW50IGFuZCBhc3N1bWVkIGl0IGlz
IE9LIGFzIHRoZSBkb2N1bWVudCBoYXMgbm8NCj4gPiB3b3JkcyBvbiB0aGUgcmVxdWlyZW1lbnQg
dGhhdCB0aGUgY2FsaWJyYXRpb24gUEhZcyBzaG91bGQgYmUgaW5pdA0KPiA+IGZ1bGx5IG9uZSBi
eSBvbmUuDQo+ID4NCj4gPiBJbiBmYWN0LCBJIGFscmVhZHkgc2FpZCBpdCBpcyB1bnRlc3RlZCBh
cyBJIGRvIG5vdCBoYXZlIGEgYm9yYWQgaW4gdGhlDQo+ID4gY292ZXIgbGV0dGVyLg0KPg0KPiBI
ZWxsbyBOWFAgcGVvcGxlLA0KPg0KPiBpdCB3b3VsZCBiZSBuaWNlIGlmIHdlIGNvdWxkIGdldCBh
IFRlc3RlZC1ieSBmcm9tIHNvbWVvbmUgd2l0aCBIVy4NCkhpIE5pa2xhczoNCkkgcnVuIHRoZSB0
ZXN0cyBvbiBpLk1YOFFNIE1FSyBib2FyZCBiYXNlZCBvbiB2Ny40LXJjMSBwbHVzIHRoaXMgcGF0
Y2gtc2V0Lg0KVGVzdGVkLWJ5OiBSaWNoYXJkIFpodSA8aG9uZ3hpbmcuemh1QG54cC5jb20+IG9u
IGkuTVg4UU0gTUVLIHdpdGggdjcuNC1yYzENCg0KQmVzdCBSZWdhcmRzDQpSaWNoYXJkIFpodQ0K
Pg0KPg0KPiBLaW5kIHJlZ2FyZHMsDQo+IE5pa2xhcw0K
