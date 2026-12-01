Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108474;
	b=ik/65FuLEhXxYV/9ofPEB9+sycZ128I6gTNR2H4h8o70YC5ejgQ5RF3nQKV7AzsGfVuQ
	 A5akoaS3RkxRauzJWrsf4ROXGHwUCcEx0Vj2WI23+FDyTqowG+PVXwbWHVF55l092q3Mw
	 aSSPvgE179v+dIuAU0IinRDHfvQjnHx1flq9KDl5kiWdKCCTKHEq4KCQiCA4ZulAS2xR9
	 Dmeq4nj8cC7+rleWOyOfqjLsiWXg9bCV7wjNWsv7ztt5kc49KnLe09lCUytiRGFitqVmS
	 35T1BxfdJsO0vJ2hL+zJ8fzb0WQ0ae/fHXlwpykEJdVFNblDcyQT6n4D5PCn/Dr640g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108474;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:X-CallingTelephoneNumber:
	 X-VoiceMessageDuration:X-FaxNumberOfPages:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-recallreportgenerated:
	 x-ms-exchange-recallreportcfmgenerated:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-transportrecall-originalinternetmessageid:
	 X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-CrossTenant-messagerecallsenderobjectid:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FNc12ygxINLpu9RkrPlge8mpB472uKnjnXDyh2tZqDw=;
	b=YSkRZX9QYyG2tOxuoPDg2Q0JmDxSXfWV4ifnYfNS9aV39CMZTEF38tHcT/fJ7SkQ+9H4
	 m9M+vvZDJNsa5AlnSeQlC7ZxIc7aeFraoxD1Gi16I5p4GVjvJDzURRglTomkEyvoDHKA8
	 qM4P9sTKn28ZLFaD/MZQ+1p5YZUUow+GRRRmMrpDgu3Nir73esxsX5OCGlKaR1YKNArs+
	 u3vR/EvoHa32RGBUOjszWR6R3BWeoi0JuVmg9S/qTuwHH7D0UiojTJxojqfJZC/DPN7XI
	 M63Eilm0vw3DoBGo/x9fqcrn1k3q5BPg9BbnC1eM2GddP6Z85OPU0NR3RYomQeQzIBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hRpGePt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.44
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012044.outbound.protection.outlook.com [52.101.66.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AEF606A320
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 07:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hRpGePt1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sc9x/zlB6/V9M7V2pruOhJ/8NREgysztsXJdy8JvvqOQdMCswF2h5TGAHNbov02c/bqCpWfLK8Nursk0NSZQMd5XZjiVvEYGzPszii2f609u92psGYrrJkBy1YMrrIkvSTl6FAzazX6IyLqx/TbivgBGP5gUFNA6B1o70N7jDmzxK4o2tHWUflYNGNt7mS+FKLI8OFrpCQHpcAGIraZcJ2YL5IGqKqCuHox0PxY2waqs2EHsYbRNHVUpISQdskJbUWdk4sp1gXy3SEKerAnoV6VLAdYvVuLNsvnRxwyCsEzV5FV5LsIm0ZbiehkFjVu82LvUfQuMCkt7u+8aIUjmbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FNc12ygxINLpu9RkrPlge8mpB472uKnjnXDyh2tZqDw=;
 b=ALkkGmHa+XEpGamvqOSDAY+IvKRVD2cE5l6cZmT8Qdm3NfysWLXVhQJXVOnssspM7Yxy+S+F//IZ7d6suaPynUg1CpxV9xpiwsFiEvFS/SlFSgSVh93AFCQX7kyjX0buMzF6wwLAivX8i5Utut+CAL9mnIL+3Zu4fndLzjEWBUOUCnhn50B/D/o/NLrBgWxbcCk8KEyNG3tBmYD/r6ZA3Knq9FqirWHJSCT4Qo7HrD54imeeRBi9CPlh0DheLFsWDe+5ZQhc+wcAI+C7zQglgjI4aRve0S/eKaiNXJyJmKFCTXqwlQGzvrwN45JBEVgcq9IGbyllRv/WHhBCZ2C4aQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FNc12ygxINLpu9RkrPlge8mpB472uKnjnXDyh2tZqDw=;
 b=hRpGePt1TB6Bpa/hhza311aaRRI471dQ+qp+jnk1SQj7BJHUpEap+wvzrqwHvJDNBcHW13Xscmk7SO40MSXEO7pHRoXEYiHvDFbCZJ/kxdWJTN+ekZnPCGiuYE8GYukHpt/VwdQVYneK/OoyJYRbbEIIA9+4V+xOirCk4xN3EDELR1x8sUIiqpcmhJQbTEAcfpe7wjhKmJh/9lLGtd8wACbNzD8I5+47h6DjnYRDypT42yHo8ky8tzmdibeJjiMvcnsQ8SwTNcZz7FEWJ/cK0JnAhx/uL4fK27WPqWcqry9qD/MnQakulhS1qrEOyD4xKJZlvRs5AHj9YAawon18Nw==
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 (2603:10a6:150:30c::14) by DU4PR04MB10936.eurprd04.prod.outlook.com
 (2603:10a6:10:588::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 07:01:11 +0000
Received: from GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe]) by GV2PR04MB12019.eurprd04.prod.outlook.com
 ([fe80::ed75:bac1:2554:5cbe%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 07:01:10 +0000
From: Hongxing Zhu <hongxing.zhu@nxp.com>
To: Niklas Cassel <cassel@kernel.org>, Frank Li <frank.li@nxp.com>, Vladimir
 Oltean <vladimir.oltean@nxp.com>
CC: Damien Le Moal <dlemoal@kernel.org>, "linux-ide@vger.kernel.org"
	<linux-ide@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>
Subject: Recall: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for
 calibration PHYs
Thread-Topic: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Thread-Index: AQHdgWG+zETcfB9jNUOxTLi6BaBhAg==
X-CallingTelephoneNumber: IPM.Note
X-VoiceMessageDuration: 1
X-FaxNumberOfPages: 0
Date: Tue, 1 Dec 2026 07:01:10 +0000
Message-ID:
 <GV2PR04MB120196DAE4BDBA0CE9AC8603E8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic:
 GV2PR04MB12019:EE_|DU4PR04MB10936:EE_LegacyOutlookRecall
x-ms-publictraffictype: Email
x-ms-office365-filtering-correlation-id: 8e607adb-94d7-4998-05b3-08df4f78e118
x-ms-exchange-recallreportgenerated: true
x-ms-exchange-recallreportcfmgenerated: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|19092799006|1800799024|366016|23010399003|11063799006|6133799003|18002099003|261026140227099003|10067099003|56012099006|261028144727099003|261026121527099003|261026130827099003|261022075727099003|261022115727099003|261022105027099003|261022113327099003|261021123027099003|261021135927099003|261102123227099003|261021121427099003|261021130227099003|38070700021;
x-microsoft-antispam-message-info:
 +v76Y7xedzEc+HElaQWAg449PkBRrgEYC6gULYNP0zv5AJU2thASA+ALCPrQg5CfkGBq5h2kQQiIGjXF/2OF0pTw15M/vn4HAeEajp0rbFIJsckcNE5dCjFXI5/NkllzgAx2tFScuCLR4/LCioSO2/UfPKh2Se9lKfiik4IErWf8DG/iA9D/C2OC6QxUKdqN/FF50cKa+db0+7vgcO6cLznE3+DW+o5OoeMso3Eu+7UI0T1xFVFEAis7mxqoDAwkqCcLAvys7kbGD8+sirkVS5nBM5CWnTZ895qbvwZKqaIzkJntvbDurtx0HhFoAHg02/t2ooBkV/2Ss+AyXiZtA2USwMTX3W1nyM6vWWDYVBJWUgrICaidKJOc7XrIAGKlg3Tg3LLIRyyLJewPcAoWIGdfto4XP4yBtrFqgeVCpop/seWuZU2y7ctpJ4o4rv4fsuEitrVv1xxyWaZDDP0hfkB0fVi5sVAgWy1LFmb8SsFHpomBRrmgz8XYa/WUquDeRZLo6gUw1O+qgpK0JTIQrT/ZdfCd7x7Ld6FMLLcfYCf2UwBldTEBnd6frY7SLKpOJZ2/+pzrLKrC7uLuQ3NnaSh/4KvwKYwOWjci7jqxAoaIXLsfKhGY2NnwrXQfNgNtTxNks4NXarLMT1JCXcWjd9q95HhilXg4MTlGgLEbC8jS21KtGCv1AP5pt8AnPXek8CfzSmzU/E398fs2PBXWWmNtc+g9760twkaH2mjHE50=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GV2PR04MB12019.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026130827099003)(261022075727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261021123027099003)(261021135927099003)(261102123227099003)(261021121427099003)(261021130227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Akiktoqkpe+Qxm/pGkIBtzZIreUURwfG18J49k4IWi9DAp+VQma6+P1VSNkR?=
 =?us-ascii?Q?edr+r3qZURbSBc0J+1NA+7skm5JymFpp+Ba8yy/HPOR1E8xEudeAfQd76lan?=
 =?us-ascii?Q?ixX6ngz7tdJTBf9ALAxQ80XPFzUVbA+27N8pRA16i5O1CfNsaoANW9mMCb06?=
 =?us-ascii?Q?ePsGXvsdeVTD5TEOffmAlBICjZuRcNQAbqt8XL3YGr9HbZ5EAdBJ/iBPo6Gb?=
 =?us-ascii?Q?PwwvlAgDh/eY1IDiNhfanFw+bcg8qCE+rl9rvH0BDaAFQ+OidDkmrOFCVxHh?=
 =?us-ascii?Q?IF+vbLCzudfuzHjw3xCe1QMCpuhGZNQZFkWZ6qP972oDjtxvnYwN8ZxqDFAv?=
 =?us-ascii?Q?kP6dhVyBbJtCxUbrAIwypf1nhKLZjlXzMxY7HquyBkF33MDoF0br84PbcAaa?=
 =?us-ascii?Q?wv2MiYwY1ehBdIfpMfnfTcgl2yurG72YhAWRQRjQL3lu6emA5kLu6455uocH?=
 =?us-ascii?Q?6OMb/NVZ7HmF9ra4CqoCF1Xhw1jdzQB9re6OFTlJXncHGudGNlYrxkvwd0NZ?=
 =?us-ascii?Q?FeYe2yifMBSU/cuPZ/eGa+dVZI1p123ZZaGskzNcxVGG/tuvMs34xLP0B3Yt?=
 =?us-ascii?Q?+H9HduGTJKzTssr0REp5DbHeOWpnnJMFiyTg04hhv+bdifx2eCbbRABq71nP?=
 =?us-ascii?Q?9R1Oo28eNVmttvscHmqr2DlIYXmnZzcmM8J9oJUwwYzwUH5mPOfk5fjIeOO0?=
 =?us-ascii?Q?vDq7m9VkQ6HvFNUzaRzrv40vN6T7znmFyw3LRm+mINtldS2/tncklu9UANYs?=
 =?us-ascii?Q?1+7mSgOETvyHzmNXEfDwuDJTje+RRrOQudCdl30glbifyouam8vqxHDUnCEx?=
 =?us-ascii?Q?AbAarZAphmb9UYHNSfLOWNp7LcusSCWH1E9zIwoHLECS4bVUqW/5/Kvx6BF1?=
 =?us-ascii?Q?pSNozhtSNQpReEZ7W186mIvuWVZ4kuhIP04dKDRDxwDAm+gp7yqW0JlL7WNq?=
 =?us-ascii?Q?rguAXayR1/+DxFThbg1t6P+43n1vJMq7NzAz30iPZ58kMRn+bb9VXI835Cqc?=
 =?us-ascii?Q?40N3OxaSf7JhjRZSVrkuin/esZdXLPawEQuFcXBpPSF0xsz+mYs4i3TswASR?=
 =?us-ascii?Q?/6vYPj+aZOMKf2HLZnWMZSzgN38JcEoqMT9yXmW7dw6ofkpejQzZtadIGEpV?=
 =?us-ascii?Q?OKPJevkceO4NKftMXMtlHsWi+ET+Y0nasxrKwlb1Ni6njIsu6B3Vj0yzrDbd?=
 =?us-ascii?Q?h6zeQLUQKT0szwXyTFAAXC9r19ABuCryiUBhewCapvj1ljE1t69xWA1tP9tc?=
 =?us-ascii?Q?osHgDUHeo85GCTWk223o+N353NrW0kfMCz9JCL1W7QEUZcdxjqM1N+ZX7aMV?=
 =?us-ascii?Q?pwAFdA4rr8LIHstPlQRT/u2vFgJB+F8VX+Q+rbZbOGFkit6bBb7A58aBBeGc?=
 =?us-ascii?Q?1OFvj//HWb+Qhl3R0qpSSNb0PuK+aRhpStLjZHzNekweExdlGoS+o9kdvJuv?=
 =?us-ascii?Q?OZSrzOtDBpkUMZf+Q+jm+Myl3Vpz0y76I2FSpx5P6+2aILDRLxFhC6LGv5UW?=
 =?us-ascii?Q?/vrFykFZbBjGHrK2htn8wpdDY6UJxUk3LlQQG5DvgVrDSY3eMQjuIbndZQKY?=
 =?us-ascii?Q?Z/vjJLCoEdNcFeDQ+5DeTPKMe9wybEsPAiyfUF67f/egEqkdEKJzOFZoBIef?=
 =?us-ascii?Q?G1qS0VMp+pjzoa7ghCBEArXtD7WE+gGofaFt+ntr3wYSJXzZ1482hdCvS8ZP?=
 =?us-ascii?Q?Yy8t+hY4uzq6y89DtCgqe+FrttXFgvZ6ArQDCO3dxjFaXym4?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e607adb-94d7-4998-05b3-08df4f78e118
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:01:10.0998
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-transportrecall-originalinternetmessageid: <GV2PR04MB120195FFA3DF35833BA8EB1058C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bq9CsY7ir3i4PGmqseKj/AE2LmtgHpcjL9/KfMQnelx8bs/q1PfXMXIYe1JaY2yk7hiCIVN78kZB/byjk6eHTw==
X-MS-Exchange-CrossTenant-messagerecallsenderobjectid: 948cd5e3-67b1-4945-b129-f9464f136ab4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB10936

Hongxing Zhu would like to recall the message, "[PATCH v6 8/8] ata: ahci_im=
x: Use bulk PHY APIs for calibration PHYs".=
