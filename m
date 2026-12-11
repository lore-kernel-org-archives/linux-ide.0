Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990430;
	b=Yool4YCswE0+EepfPYinnIHXUUNiFGPiQs+QGKXMjxp5HjkA2dmGtEoDvwtmpre60mKd
	 eTVfEsTG0ShR0i5rJMWICiZQutQp+xGPgj234FmJR6DGbZ1gTT0Az2FKMUZ71Qzt9eXFx
	 E0iTSmte912cf9IE8Olmr+4cb3XbD2uZJCcq/RcUznXQXfNUZ7A2JasuO0CuOJoA02HUs
	 OhjrYD1M31n7lq4fxl0RrHDn9wa8Jv0F+IR/IZER08puuqXr1mBQx5lcz6bpGGx5bl4mg
	 BEOg2JSWqJjAq88XQ3btc8y+Xq+Ju/Ic04ULzsLAU6bU6hiob5nAAZ65blmB2hIFP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990430;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DeZc0MOeXhVGbfyLiwnvZGfKbmSr7ZcgKxevURfOF/Q=;
	b=ITzcgZWg3aqKjE2C5ZaZQXIBdLKM7XljcwxRVxmUsD+rQhVKZL40owPDfmcpB7ew8ppV
	 KqMedSs4IJ+mWzUi87qCHPemhW4E7BRNIS/Lg5ZilEjaRUbl0zPCER0ApkRGSGMO8ytei
	 P1jnBa0ft9Mpt6Z2B3tvizsb0Jz+GsYGoAonSV7OtQVvMTmyj0K4oYVFYhjJh7Mm5zG+i
	 p3s/0owUoiAgXNVOMu23FiaugmdeBWSRtOnXg5+qlypCaqCJWLfRWNt80d1Xs+8HHrP34
	 FtGVSHN6RhBcqSCebqSHDtVqHOfN/1pRijKdu7bc6ewcWSGnt3NRdC23Y5X6X+L/zTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m+vo/F4Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B19606A325
	for <linux-ide@vger.kernel.org>; Fri, 11 Dec 2026 12:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+vo/F4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8867F1F0093B;
	Fri, 11 Dec 2026 12:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990429;
	bh=DeZc0MOeXhVGbfyLiwnvZGfKbmSr7ZcgKxevURfOF/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m+vo/F4ZDIE2Hy6rdTuA/Cta2zaKCafFS9hv+aMzQUmkSt1RarvFbSCjFPIV4Hai/
	 uR1siPDwC0cHAD8XU1rVeHLekOtY7PLpyHomK6W7g0f+fHU+biro73pro+Sdazk8ee
	 nsdA3CV5XfRDA47j/xglV08Z4hTym1OylS86H759oIoKIo+kaKuE211s1hRLKSiEr5
	 Q9xWEl5T7F+ProehICcXWmn/NFHIYTq4jx4sT/J84wEkxVasE+QgtT4HghpQ4vJEeB
	 diYpWA4cwsfzeSwl21zhaayP2YCoFv5Ycdd3Xngg2pnKS4zZzDgyVu0V91NaGyC3WS
	 i+fNF5yV1x0iA==
Message-ID: <sashiko-outbox-263324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] ata: libata-sff: Flush dcache page after ATAPI PIO
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261211114020.3542807-6-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-6-lee@kernel.org>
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
Date: Fri, 11 Dec 2026 12:00:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ata: per-slice flush_dcache_page() in __atapi_pio_bytes()
  re-flushes folios
--

commit 38b9a46693fb5e95e5afe5a2616c11748310dea5
Author: Lee Jones <lee@kernel.org>

ata: libata-sff: Flush dcache page after ATAPI PIO reads

This commit calls flush_dcache_page() for non-slab pages after
kunmap_local() on READ transfers in __atapi_pio_bytes().

> diff --git a/drivers/ata/libata-sff.c b/drivers/ata/libata-sff.c
> index cf2b49457456d..84ba6740fb69a 100644
> --- a/drivers/ata/libata-sff.c
> +++ b/drivers/ata/libata-sff.c
> @@ -767,6 +767,9 @@ static int __atapi_pio_bytes(struct ata_queued_cmd *q=
c, unsigned int bytes)
>  	consumed =3D ap->ops->sff_data_xfer(qc, buf + offset, count, rw);
>  	kunmap_local(buf);
> =20
> +	if (rw =3D=3D READ && !PageSlab(page))
> +		flush_dcache_page(page);
> +
>  	bytes -=3D min(bytes, consumed);
>  	qc->curbytes +=3D count;
>  	qc->cursg_ofs +=3D count;

[Severity: Medium]
Can calling flush_dcache_page() inside the next_sg loop repeatedly flush
multi-page folios on every transfer slice?

__atapi_pio_bytes() runs under ap->lock with IRQs disabled via
ata_sff_hsm_move() and executes per page slice and per ATAPI DRQ chunk.
On aliasing-cache architectures such as sparc64 sun4u, flush_dcache_page()
forwards to flush_dcache_folio(), which loops over every page in the folio.

An O_DIRECT read into an 8 MiB THP or hugetlb folio on sun4u therefore
flushes all 1024 pages on every 2 KiB DRQ chunk or 8 KiB page slice.
That turns the transfer into O(N^2) cache-flushing work and causes long
IRQ-off latency stalls while holding ap->lock.

Tracking the last flushed folio across iterations, or flushing each folio
once before ata_qc_complete(), would avoid the repeated full-folio flushes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211114020.3542=
807-1-lee@kernel.org?part=3D5
