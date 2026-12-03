Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301641;
	b=dhjA3s8zrA20Qg4cop5Wi1TDvfE01YS5DEZ7uGUeHosBjZnbjFoKGZHb6X1heU5TyIb1
	 kCvbd61zFA1uE0qGXE63u+a2WxeSBwWe7dZAKCe/Hv5NuZ68GB8SNZnHW6OLv13cRVjxz
	 0YwGK8V6Hbl0n3kt6/+AVfg7dPynCqkELHCWVWCNtsKY76Vv2m79WmLUG9CIC/2wLts0D
	 Ip5twsW1RumcosbJf+fJy8qSHhLTbirekZtjL5ZdzPWUOC0yWPw+WbvhIu2KGR19gbX4N
	 veOOY2zdlt+VwfdOT0jzRIvQ4b/Dkhb09PWpFf7ubS5/9BwThtXkPCpN4FVPoVpcjgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6t0jzXWs/ZVAZHrPj5Jz90LSKv0oDAWxWpiq+in8YLs=;
	b=IIkP1ua52wGPMK/1y7dAp9ltHMnXeewXWkF/0umPjpprPbT6VVJjOIdOI/yxEozunme/
	 Y3QERurjZC2aqhUWK4FfyaySatvB/uLxoIYlZrFlI6Bv0vpmugHyecHlJ4xyiJyQKt2+y
	 A7UgS+EDBeKdomZrm6jJfTZYgzBs4mK/yQVncoZnn1Umo4ovtrO3SndPeh+r1tif+5KUs
	 ahFfzUGRa8bysOmvy0xjp11vGV5e2lo+BEmbRiGiIEJtav83emeLLDKX7Dbz4/0Qo40DX
	 FkhLYR3FEM0gpOXgLbOYrKwEQGm9iz1wg4xKFXi0mkYrJjNRq0RYrwzqeHcr1Iql85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5hqYVCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46EA606A322;
	Thu,  3 Dec 2026 12:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5hqYVCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD29D1F00896;
	Thu,  3 Dec 2026 12:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301641;
	bh=6t0jzXWs/ZVAZHrPj5Jz90LSKv0oDAWxWpiq+in8YLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n5hqYVCdHaE/abmc8OqjrJtmLsKEVbyTb+VC0JJhS8MdGFpKJFWWcVWjV6Wa8xLnc
	 I5A0bQjovA2vAaBjlCXylktiesFoRWDhjv41ZzSJGfYSQxjI928wTCN+384ROb02iz
	 r7B3bDTh/eOGicegbAlHBRy9FyQFK/NRYqbAb4JZUX4HLlxo5vVNdNfksfZnTN2s98
	 lI8x7KYWgcOKQmtyEPqcedwK9qZM7WElHZpC6Gbuw5chLIVz6I3jLmXtzMXWf2TpzC
	 GEQATLRvgC2ihaJH/EDPk5xFfcrUvIFdeYNN6zGzKShbt3YXsfaDBUv90LwfRRbwHe
	 zmIWDJcw993yg==
Date: Thu, 3 Dec 2026 13:40:37 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Hongxing Zhu <hongxing.zhu@nxp.com>
Cc: Frank Li <frank.li@nxp.com>, Vladimir Oltean <vladimir.oltean@nxp.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	"linux-ide@vger.kernel.org" <linux-ide@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	Inochi Amaoto <inochiama@gmail.com>
Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
 PHYs
Message-ID: <axFjRdXuahpGEI3A@ryzen>
References: <20261130063607.294823-1-inochiama@gmail.com>
 <20261130063607.294823-9-inochiama@gmail.com>
 <173fe224-6ec9-4f40-b63c-b2d88887901f@kernel.org>
 <aw0oMxRItHlSB_Da@inochi.infowork>
 <aw1a76ZPBh5EA8N2@ryzen>
 <GV2PR04MB1201951A2671E277C885BA5EF8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <GV2PR04MB1201951A2671E277C885BA5EF8C4D2@GV2PR04MB12019.eurprd04.prod.outlook.com>

On Tue, Dec 01, 2026 at 07:02:06AM +0000, Hongxing Zhu wrote:
> > -----Original Message-----
> > From: Niklas Cassel <cassel@kernel.org>
> > Sent: Monday, November 30, 2026 7:16 PM
> > To: Frank Li <frank.li@nxp.com>; Vladimir Oltean <vladimir.oltean@nxp.com>;
> > Hongxing Zhu <hongxing.zhu@nxp.com>
> > Cc: Damien Le Moal <dlemoal@kernel.org>; linux-ide@vger.kernel.org;
> > imx@lists.linux.dev; Inochi Amaoto <inochiama@gmail.com>
> > Subject: Re: [PATCH v6 8/8] ata: ahci_imx: Use bulk PHY APIs for calibration
> > PHYs

(snip)

> > it would be nice if we could get a Tested-by from someone with HW.
> Hi Niklas:
> I run the tests on i.MX8QM MEK board based on v7.4-rc1 plus this patch-set.
> Tested-by: Richard Zhu <hongxing.zhu@nxp.com> on i.MX8QM MEK with v7.4-rc1

Thank you Richard!

Since we have confirmation that this does not break i.MX boards,
feel free to take this patch via the PHY tree, since it depends
on the bulk API addition:

Acked-by: Niklas Cassel <cassel@kernel.org>
