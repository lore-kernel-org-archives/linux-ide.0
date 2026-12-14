Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232109;
	b=chBHqBJCdu6orq4pr2nH4xPzKC1RGgY0ZzUq/AkkreLUH1xdl9EMdtN9eoCD3i5HOOlO
	 CM2dCQ9t07aE8CBwU1xsLcXSmDtIw7pK5vYvOvdXgCAQH58l5MG760JfY2R0HU9P5pmWL
	 7AMrRpU73delSWqQTIROOowRgerSz7jwEqlrDPrY3R8cphcQNUtGO3LRcTFvNw7lUoDor
	 m4YxOKU0eyApJsFeKOxqP7a4XfiF/7WLYQa45pHmB5W3EDEmmFGO5e/XH8dgM/eT/4a9+
	 v5E/uWKRxuD5ydWej1orYnMujGh0/1e5MPlfb0NOnnsMjMCxb7AhjD6QTiF6LC9J2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AhWb5FdHK0idO388++ROsQ/q4TpaMg7ubCXcLAT1f2U=;
	b=drSETJNtH2ZcOb+G4L4vln2exyFx/9Z7J3KQo9Z7EsjyA99HZBu4ntoqGL3/qgcjthwR
	 ghYNzg7GbNYdCRigxkR7gMVBhaNca3Y0qCf3tqzeHo+jvSPM9WTj5OfUbQUi7O08hcV/j
	 I5tjHzZsoIBwAlrwiV2pqFaAIjCh4jn6l8ZZOlXDYxrkR6Qzs7aoW0GlHslt7ewbambis
	 ykzGtiKznvHiKumqn/wuO1U7mRaWglsjbX/uGUcgyKK7vboqUSi7bXjyFb9K30R2MAaPi
	 eJiGkGxluOqlF1ZlTgFCaucI4REvrnw/1yDfOFUBQ2F3fkvqrB6rxATN70ZH2Js4/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyQ4mO1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CAD4606A327
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 07:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyQ4mO1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746C81F01563;
	Mon, 14 Dec 2026 07:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232108;
	bh=AhWb5FdHK0idO388++ROsQ/q4TpaMg7ubCXcLAT1f2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RyQ4mO1OhEW2KQf/KrmfiR3Dr7cf4LR8FwNyROmYksod/pcuOQu/5YB2lGCxCblNl
	 ZwL3JpzBxRAaVpZU1Pwy69K2BXhP/GBVNs9SPBZOzgLADkPVC8F46hfboN69DtVyO3
	 Sjml45CHHliAaS4gFAh3TeHubMBzVxU989UUfYH78yJH5sII2XlpmkakEDln7AZVcw
	 heHV323mX/UndeZnEw0WbeaJ6gmqqvPjx5q1FO2qhYIEU7pzsYq3uZtq2asgbz8a5D
	 7nQSGYtuSu22yoo9dbmVXGbTw6gkypX5ZDMT/qJfcREZ5a2K7RTu8V7TzSXQBPrP2d
	 1+/82RGAvExKQ==
Message-ID: <sashiko-outbox-267955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ata: pata_arasan_cf: delete
 include/linux/pata_arasan_cf_data.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damien Le Moal" <dlemoal@kernel.org>, linux-ide@vger.kernel.org
Cc: cassel@kernel.org
In-Reply-To: <20261214070138.102229-1-dlemoal@kernel.org>
References: <20261214070138.102229-1-dlemoal@kernel.org>
Content-Type: text/plain; charset=utf-8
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
Date: Mon, 14 Dec 2026 07:08:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ata: deleting pata_arasan_cf_data.h breaks
  arch/arm/mach-spear/spear1310.c
- [Low] ata: stale MAINTAINERS entry for deleted
  include/linux/pata_arasan_cf_data.h
- [Low] ata: pata_arasan_cf: private struct arasan_cf_pdata leaves dead
  pdata code
--

commit ab64688a04985af92baeaca5e796af457aad992b
Author: Damien Le Moal <dlemoal@kernel.org>

ata: pata_arasan_cf: delete include/linux/pata_arasan_cf_data.h

This commit moves struct arasan_cf_pdata and its clock and quirk macros
into drivers/ata/pata_arasan_cf.c and deletes
include/linux/pata_arasan_cf_data.h.

> diff --git a/drivers/ata/pata_arasan_cf.c b/drivers/ata/pata_arasan_cf.c
> index 23717a6fd9a1d..70af0997b7ba3 100644
> --- a/drivers/ata/pata_arasan_cf.c
> +++ b/drivers/ata/pata_arasan_cf.c

[ ... ]

> @@ -177,6 +176,29 @@
>  	#define GIRQ_CF		(1)
>  	#define GIRQ_XD		(1 << 1)
> =20
> +struct arasan_cf_pdata {
> +	u8 cf_if_clk;
> +	#define CF_IF_CLK_100M			(0x0)
> +	#define CF_IF_CLK_75M			(0x1)
> +	#define CF_IF_CLK_66M			(0x2)
> +	#define CF_IF_CLK_50M			(0x3)
> +	#define CF_IF_CLK_40M			(0x4)
> +	#define CF_IF_CLK_33M			(0x5)
> +	#define CF_IF_CLK_25M			(0x6)
> +	#define CF_IF_CLK_125M			(0x7)
> +	#define CF_IF_CLK_150M			(0x8)
> +	#define CF_IF_CLK_166M			(0x9)
> +	#define CF_IF_CLK_200M			(0xA)
> +	/*
> +	 * Platform specific incapabilities of CF controller is handled via
> +	 * quirks
> +	 */
> +	u32 quirk;
> +	#define CF_BROKEN_PIO			(1)
> +	#define CF_BROKEN_MWDMA			(1 << 1)
> +	#define CF_BROKEN_UDMA			(1 << 2)
> +};

[Severity: Low]
Now that struct arasan_cf_pdata is private to drivers/ata/pata_arasan_cf.c,
can any platform code still populate dev.platform_data with it?

Without external users, struct arasan_cf_pdata, the dev_get_platdata()
checks in cf_init() and arasan_cf_probe(), CF_BROKEN_PIO, and the unused
CF_IF_CLK_* macros become dead code.  Dropping struct arasan_cf_pdata and
its platform_data handling while keeping only the constants the driver
actually uses would be simpler.

> diff --git a/include/linux/pata_arasan_cf_data.h b/include/linux/pata_ara=
san_cf_data.h
> deleted file mode 100644
> index 9fade5dd2e869..0000000000000
> --- a/include/linux/pata_arasan_cf_data.h
> +++ /dev/null

[Severity: Low]
MAINTAINERS still lists include/linux/pata_arasan_cf_data.h under the
LIBATA PATA ARASAN COMPACT FLASH CONTROLLER section, which will trigger
get_maintainer.pl --self-test warnings.  Should that F: entry be removed
in this commit?

[ ... ]

> -#include <linux/platform_device.h>

[Severity: High]
Does deleting include/linux/pata_arasan_cf_data.h break builds with
CONFIG_MACH_SPEAR1310 enabled?

arch/arm/mach-spear/spear1310.c still includes this header, and
spear1310_dt_init() relies on it transitively including
linux/platform_device.h for platform_device_register_simple().  That
include should be replaced with linux/platform_device.h, matching
arch/arm/mach-spear/spear1340.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070138.1022=
29-1-dlemoal@kernel.org?part=3D1
